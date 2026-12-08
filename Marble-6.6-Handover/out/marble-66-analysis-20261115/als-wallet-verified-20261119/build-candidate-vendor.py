"""Build a vendor EROFS candidate from the verified live baseline."""
from contextlib import contextmanager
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

out, work = map(Path, sys.argv[1:3])
variant = sys.argv[3] if len(sys.argv) == 4 else "wallet"
assert variant in {"wallet", "als-isolated"}
archive = out.parent
source = out / "rollback/vendor_a.img"
pair = archive / "als-wallet-offline-20261119/wallet-pair-OFFLINE/vendor"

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
assert sha(source) == "f0c3b531d76f41ee25eda07e31bed4cff44a16672d2bb285b53d07abf3419f60"
work.mkdir()
before_img = work / "vendor-baseline.img"
shutil.copyfile(source, before_img)
tree = work / "tree"
tree.mkdir()
with mount(before_img, work / "before") as before:
    original = inventory(before)
    run("cp", "-a", str(before) + "/.", str(tree) + "/")

if variant == "wallet":
    connector = "lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so"
    stock_mink = "lib64/libminkdescriptor.so"
    private_mink = "lib64/libmink_marble_66.so"
    assert original[connector]["sha256"] == "19e280e1a9a496acf2bcda22a403f7cf2137e6c503c281b68ac239a591847ebb"
    assert original[stock_mink]["sha256"] == "b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63"
    assert private_mink not in original
    assert original[connector]["nlink"] == original[stock_mink]["nlink"] == 1
    assert sha(pair / connector) == "71124334caffb630934692e823fd45af09326f69c7cc1c506d63b398c8084511"
    assert sha(pair / private_mink) == "c5b6624a779069dac5cc03e9b0de53b368e8bc585ffb9310f5fa6ee4476669f1"

    expected = copy.deepcopy(original)
    expected[private_mink] = copy.deepcopy(original[stock_mink])
    shutil.copy2(tree / stock_mink, tree / private_mink)
    for relative, meta in [(connector, original[connector]), (private_mink, original[stock_mink])]:
        target = tree / relative
        target.write_bytes((pair / relative).read_bytes())
        os.chown(target, meta["uid"], meta["gid"])
        os.chmod(target, meta["mode"] & 0o7777)
        os.utime(target, ns=(meta["mtime_ns"], meta["mtime_ns"]))
        expected[relative]["sha256"] = sha(target)
    stamp = original["lib64"]["mtime_ns"]
    os.utime(tree / "lib64", ns=(stamp, stamp))
else:
    old = b"/dev/mi_display/disp_feature"
    new = b"/dev/mi_display/light_events"
    assert len(old) == len(new)
    replacements = {}
    # The implementations are the only sensor-HAL files with this pathname.
    for libdir, elf_class in (("lib", 1), ("lib64", 2)):
        relative = f"{libdir}/hw/vendor.xiaomi.sensor.citsensorservice@2.0-impl.so"
        image = (tree / relative).read_bytes()
        assert image[:5] == b"\x7fELF" + bytes([elf_class])
        assert image.count(old + b"\0") == 1
        replacement = image.replace(old + b"\0", new + b"\0")
        assert len(image) == len(replacement)
        assert replacement.replace(new + b"\0", old + b"\0") == image
        replacements[relative] = replacement
    relative = "etc/selinux/vendor_file_contexts"
    context = (tree / relative).read_bytes()
    routes = [line for line in context.splitlines() if line.split()[:1] == [old]]
    assert len(routes) == 1
    route, = routes
    assert route.split()[1:] == [b"u:object_r:vendor_displayfeature_device:s0"]
    assert not any(line.split()[:1] == [new] for line in context.splitlines())
    replacements[relative] = context.replace(route + b"\n",
                                            route + b"\n" + route.replace(old, new, 1) + b"\n", 1)
    assert len(replacements[relative]) > len(context)
    expected = copy.deepcopy(original)
    for relative, content in replacements.items():
        target = tree / relative
        assert expected[relative]["nlink"] == 1
        target.write_bytes(content)
        stamp = expected[relative]["mtime_ns"]
        os.utime(target, ns=(stamp, stamp))
        expected[relative]["sha256"] = sha(target)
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
if variant == "wallet":
    result.update(replaced=connector, added=private_mink, stock_mink_sha256=original[stock_mink]["sha256"])
else:
    assert changes == sorted(replacements)
    result["original_display_node_path_not_exposed_by_candidate_driver"] = old.decode()
    result["sensor_event_path"] = new.decode()

filename = "wallet-vendor-verification.json" if variant == "wallet" else "als-isolated-vendor-verification.json"
(out / filename).write_text(json.dumps(result, indent=2) + "\n")
print(json.dumps(result, indent=2))
