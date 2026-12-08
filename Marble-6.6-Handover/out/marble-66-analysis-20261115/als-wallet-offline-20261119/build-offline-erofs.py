"""Repack and verify the ALS-only EROFS change in an isolated WSL ext4 directory."""
from contextlib import contextmanager
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

archive, job, output = map(Path, sys.argv[1:])
previous = archive / "audio-camera-marble-v2-20261116"
baseline = archive / "android-audio-camera-20261119/candidate/vendor_dlkm_a.img"
baseline_vbmeta = baseline.parent / "vbmeta_a.img"
r16 = archive / "skyward-marble-20261117/build/marble-fastbootd-r16/recovery-skyward-marble-6.6-fastbootd-r16-OFFLINE.img"
sys.path.insert(0, str(archive / "tools"))
import avbtool


def run(*args):
    subprocess.run([str(arg) for arg in args], check=True)


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


@contextmanager
def mount(image, target):
    target.mkdir(exist_ok=True)
    run("mount", "-t", "erofs", "-o", "loop,ro", image, target)
    try:
        yield target
    finally:
        run("umount", target)


def inventory(directory):
    result = {}
    for path in [directory, *sorted(directory.rglob("*"))]:
        info = path.lstat()
        item = {"mode": info.st_mode, "uid": info.st_uid, "gid": info.st_gid,
                "mtime_ns": info.st_mtime_ns, "nlink": info.st_nlink, "rdev": info.st_rdev}
        item["xattrs"] = {name: os.getxattr(path, name, follow_symlinks=False).hex()
                         for name in os.listxattr(path, follow_symlinks=False)}
        if path.is_symlink():
            item["link"] = os.readlink(path)
        elif path.is_file():
            item["sha256"] = digest(path)
        result[str(path.relative_to(directory))] = item
    return result


def describe(img):
    image = avbtool.ImageHandler(str(img), read_only=True)
    try:
        _, header, entries, _ = avbtool.Avb()._parse_image(image)
        return header, entries
    finally:
        image._image.close()


assert subprocess.check_output(
    ["findmnt", "-T", str(job), "-no", "FSTYPE"], text=True).strip() == "ext4"
assert digest(baseline) == "853c6348dc15ce2c88000086121cc48041e2f07f57962dbc403fb44cbdc52719"
assert digest(baseline_vbmeta) == "732decdd6cabc5dd76cda7759704631f6a21b3cd096cc21125faddfa3a09c9e3"
assert digest(r16) == "f76aa2536903699d864394a938e4b0ace799d2fdfa098a7555ea8bd03a7fc5dc"
module = job / "msm_drm.ko"
gate = json.loads((output / "display-module-verification.json").read_text())
assert digest(module) == gate["candidate_sha256"]

work = job / "als-erofs"
work.mkdir()
local_base = work / "base.img"
shutil.copyfile(baseline, local_base)
staging = work / "staging"
staging.mkdir()
with mount(local_base, work / "old") as old_fs:
    original = inventory(old_fs)
    assert original == json.loads((previous / "expected-inventory.json").read_text())
    run("cp", "-a", str(old_fs) + "/.", str(staging) + "/")
relative = "lib/modules/msm_drm.ko"
replacement = staging / relative
assert original[relative]["sha256"] == gate["original_sha256"]
replacement.write_bytes(module.read_bytes())
timestamp = original[relative]["mtime_ns"]
os.utime(replacement, ns=(timestamp, timestamp))
expected = original.copy()
expected[relative] = original[relative] | {"sha256": digest(module)}
assert inventory(staging) == expected

image_name = "vendor_dlkm-als-OFFLINE-UNSIGNED.img"
image = work / "vendor_dlkm.img"
run(archive / "erofs-tools/root/usr/bin/mkfs.erofs", "--quiet", "-zlz4hc",
    "-T", "1778252730", "-U", "6ddab144-c30e-4b51-9187-c0f6a5707ab8",
    "--mount-point=/vendor_dlkm", "--file-contexts=" + str(previous / "file-contexts"),
    image, staging)
payload_size = image.stat().st_size
_, descriptors = describe(local_base)
assert len(descriptors) == 1
before_tree = descriptors[0]
assert isinstance(before_tree, avbtool.AvbHashtreeDescriptor)
assert before_tree.partition_name == "vendor_dlkm" and before_tree.flags == 0
partition_size = baseline.stat().st_size
while payload_size > int(subprocess.check_output([
    sys.executable, str(archive / "tools/avbtool.py"), "add_hashtree_footer", "--calc_max_image_size",
    "--partition_size", str(partition_size), "--block_size", str(before_tree.data_block_size),
    "--hash_algorithm", before_tree.hash_algorithm, "--do_not_generate_fec",
], text=True)):
    partition_size += 1048576
assert partition_size - baseline.stat().st_size <= 10485760

run(sys.executable, archive / "tools/avbtool.py", "add_hashtree_footer",
    "--image", image, "--partition_size", partition_size, "--partition_name", "vendor_dlkm",
    "--salt", before_tree.salt.hex(), "--hash_algorithm", before_tree.hash_algorithm,
    "--block_size", before_tree.data_block_size, "--do_not_generate_fec", "--algorithm", "NONE")
run(sys.executable, archive / "tools/avbtool.py", "verify_image", "--image", image)
with mount(image, work / "new") as new_fs:
    assert inventory(new_fs) == expected
header, descriptors = describe(image)
assert header.algorithm_type == 0 and len(descriptors) == 1
shutil.copyfile(image, output / image_name)
assert digest(output / image_name) == digest(image)
print(json.dumps({
    "image": image_name,
    "sha256": digest(image),
    "partition_size_bytes": image.stat().st_size,
    "diff_from_baseline": [relative],
    "camera_sha256": expected["lib/modules/camera.ko"]["sha256"],
    "audio_machine_sha256": expected["lib/modules/machine_dlkm.ko"]["sha256"],
    "original_recovery_and_vbmeta_verified_before_build": True,
    "hashtree_verified": True,
    "image_avb_authentication": "NONE, offline only",
    "avb_root_replaced": False,
    "device_writes": False,
}, indent=2))

