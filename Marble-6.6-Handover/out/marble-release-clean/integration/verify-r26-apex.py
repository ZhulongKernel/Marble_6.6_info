"""Reproduce the old mount failure and validate the recovered APEX contents offline."""
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
from zipfile import ZipFile

here = Path(__file__).resolve().parent
evidence = here / "r25-device-test-nova/retry"
capsule = evidence / "runtime-hypert-apex.test"
files = ("bin/linker64", "lib64/bionic/libc.so", "lib64/bionic/libm.so", "lib64/bionic/libdl.so")

with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-apex-fs-") as temp:
    work = Path(temp)
    image = work / "runtime.img"
    root = work / "mount"
    root.mkdir()
    with ZipFile(capsule) as z, z.open("apex_payload.img") as source, image.open("xb") as target:
        assert z.getinfo("apex_payload.img").compress_type == 0
        shutil.copyfileobj(source, target)
    bad = subprocess.run(["mount", "-t", "ext4", "-o", "loop,ro,noload", image, root],
                         capture_output=True, text=True)
    if bad.returncode == 0:
        subprocess.run(["umount", root], check=True)
        raise AssertionError("HyperT payload unexpectedly accepted ext4")
    subprocess.run(["mount", "-t", "erofs", "-o", "loop,ro", image, root], check=True)
    try:
        assert all((root / path).is_file() for path in files)
        filesystem, options = subprocess.check_output(
            ["findmnt", "-n", "-o", "FSTYPE,OPTIONS", "--mountpoint", root], text=True).strip().split()
        assert filesystem == "erofs" and "ro" in options.split(",")
    finally:
        subprocess.run(["umount", root], check=True)
    report = {"old_ext4_mount_exit": bad.returncode, "new_erofs_mount": "read-only",
              "runtime_entries_present": list(files)}
    (evidence / "hypert-runtime-apex-test.json").write_text(json.dumps(report, indent=2) + "\n")
print("PASS exact HyperT runtime APEX reproduces the ext4 failure and mounts read-only as EROFS")
