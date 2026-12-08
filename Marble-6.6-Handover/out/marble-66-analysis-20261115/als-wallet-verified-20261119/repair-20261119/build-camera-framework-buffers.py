"""Build a vendor EROFS candidate from the verified live baseline."""
from contextlib import contextmanager
from difflib import diff_bytes, unified_diff
import copy
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tarfile

out, work = map(Path, sys.argv[1:])
variant = "camera-framework-buffers"
archive = out.parent.parent
source = out.parent / "wallet-on-isolated-als-signed/vendor_a.img"

def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()

def run(*cmd):
    subprocess.run([str(x) for x in cmd], check=True)

@contextmanager
def mount(img, target):
    target.mkdir()
    run("mount", "-t", "erofs", "-o", "loop,ro", img, target)
    try:
        yield target
    finally:
        run("umount", target)

def inventory(root):
    items = {}
    for path in [root, *sorted(root.rglob("*"))]:
        s = path.lstat()
        item = {"uid": s.st_uid, "gid": s.st_gid, "mtime_ns": s.st_mtime_ns,
                "mode": s.st_mode, "rdev": s.st_rdev, "nlink": s.st_nlink,
                "xattrs": {x: os.getxattr(path, x, follow_symlinks=False).hex()
                           for x in os.listxattr(path, follow_symlinks=False)}}
        if path.is_symlink():
            item["link"] = os.readlink(path)
        elif path.is_file():
            item["sha256"] = sha(path)
        items[str(path.relative_to(root))] = item
    return items

assert subprocess.check_output(["findmnt", "-T", work.parent, "-no", "FSTYPE"], text=True).strip() == "ext4"
assert source.stat().st_size == 1615413248
assert sha(source) == "55a9aa17524c573a27ae7427a61b36854700cbd07a87f34a72b89f9619b1367e"
work.mkdir()
before_img = work / "vendor-baseline.img"
shutil.copyfile(source, before_img)
tree = work / "tree"
tree.mkdir()
with mount(before_img, work / "before") as before:
    original = inventory(before)
    run("cp", "-a", str(before) + "/.", str(tree) + "/")


settings = "etc/camera/camxoverridesettings.txt"
mode_file = tree / settings
before_settings = mode_file.read_bytes()
assert original[settings]["sha256"] == "9452f87a668546c071d87630e76ccd95eda45de23d85541e881b765187844877"
pattern = re.compile(rb"(?m)^#halBufferMgrMode=0(?=\r?$)")
modified, replacements = pattern.subn(b"halBufferMgrMode=0", before_settings)
assert replacements == 1 and len(before_settings) - len(modified) == 1
mode_file.write_bytes(modified)
stamp = original[settings]["mtime_ns"]
os.utime(mode_file, ns=(stamp, stamp))
expected = copy.deepcopy(original)
expected[settings]["sha256"] = sha(mode_file)
patch = diff_bytes(
    unified_diff,
    before_settings.splitlines(keepends=True),
    modified.splitlines(keepends=True),
    fromfile=f"a/vendor/{settings}".encode(),
    tofile=f"b/vendor/{settings}".encode(),
)
(out / "camera-framework-buffers.patch").write_bytes(b"".join(patch))

observed = inventory(tree)
# ext4 hard codes symlink mode; retain the original permissions in the tar header.
for relative, item in observed.items():
    if 'link' in item:
        item["mode"] = expected[relative]["mode"]
assert observed == expected, [p for p in observed.keys() | expected.keys() if observed.get(p) != expected.get(p)][:25]
tar_path = work / "vendor.tar"
with tarfile.open(tar_path, "w", format=tarfile.PAX_FORMAT) as bundle:
    for relative, item in expected.items():
        path = tree if relative == "." else tree / relative
        info = bundle.gettarinfo(path, arcname=relative)
        info.mode = item["mode"] & 0o7777
        info.uid, info.gid = item["uid"], item["gid"]
        seconds, fraction = divmod(item["mtime_ns"], 1_000_000_000)
        info.mtime = seconds
        if fraction:
            info.pax_headers["mtime"] = f"{seconds}.{fraction:09d}"
        for name, encoded in item["xattrs"].items():
            info.pax_headers["SCHILY.xattr." + name] = bytes.fromhex(encoded).decode("utf-8", "surrogateescape")
        if info.isreg():
            with path.open("rb") as stream:
                bundle.addfile(info, stream)
        else:
            bundle.addfile(info)
dest = work / "vendor.payload.img"
tool = archive / "erofs-tools/root/usr/bin/mkfs.erofs"
run(tool, "--quiet", "--tar=f", "-zlz4hc,level=12", "-T", "1230768000", "-U", "157236e0-a257-4f2b-8235-b5a31ced1884",
    "--mount-point=/vendor", dest, tar_path)
with mount(dest, work / "after") as after:
    actual = inventory(after)
    mismatches = [p for p in actual.keys() | expected.keys() if actual.get(p) != expected.get(p)]
    assert actual == expected, mismatches[:25]

changes = sorted(p for p in original.keys() | expected.keys() if original.get(p) != expected.get(p))
result = {
    "variant": variant,
    "baseline_sha256": sha(source),
    "unsigned_payload_sha256": sha(dest),
    "unsigned_payload_bytes": dest.stat().st_size,
    "entries_checked": len(expected),
    "changed_paths": changes,
    "stock_file_metadata_and_selinux_preserved": True,
}


assert changes == [settings]
assert actual[settings]["sha256"] == sha(mode_file)
result["camx_mode"] = 0
result["first_failures_on_both_lenses_preceded_by_null_gralloc_buffer"] = True
result["device_tested"] = False
(out / "camera-framework-buffers-vendor-verification.json").write_text(json.dumps(result, indent=2) + "\n")
print(json.dumps(result, indent=2))
