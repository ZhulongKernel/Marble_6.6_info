"""Restore the seven verified original partitions from Recovery RAM."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
from zipfile import ZipFile

work = Path(__file__).resolve().parent
adb = ["adb", "-s", "<DEVICE_SERIAL_1>"]
known = json.loads((work / "before.json").read_text())
parts = ("vendor_dlkm", "vendor", "dtbo", "vendor_boot", "boot", "recovery", "vbmeta")
assert set(known) == set(parts)


def push(path, dest):
    subprocess.run(adb + ["push", str(path), dest], check=True)


def shell(cmd, timeout=40):
    return subprocess.check_output(adb + ["shell", cmd], text=True, timeout=timeout)


def device(name):
    kind = "mapper" if name in ("vendor", "vendor_dlkm") else "by-name"
    return f"/dev/block/{kind}/{name}_a"


assert shell("getprop ro.boot.slot_suffix").strip() == "_a"
before_misc = subprocess.check_output(adb + ["exec-out",
    "dd if=/dev/block/by-name/misc bs=1088 count=1 2>/dev/null"])
assert b"--prompt_and_wipe_data" in before_misc and b"fs_mgr_mount_all" in before_misc
(work / "retry/bcb-before-rollback.bin").write_bytes(before_misc)
if len(sys.argv) > 2:
    raise ValueError("provide at most one existing Recovery RAM directory")
resume = len(sys.argv) == 2
temp = sys.argv[1] if resume else shell("mktemp -d /tmp/marble-r25-rollback.XXXXXX").strip()
assert re.fullmatch(r"/tmp/marble-r25-rollback\.[A-Za-z0-9]+", temp)
lp = temp + "/lptools"
archive = work.parent / "Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-SELinux-FIX-r25.zip"
with ZipFile(archive) as zip:
    tool = zip.read("tools/lptools")
if not resume:
    local_tool = work / "retry/lptools-rollback.tmp"
    local_tool.write_bytes(tool)
    try:
        push(local_tool, lp)
    finally:
        local_tool.unlink()
    shell(f"chmod 700 {lp}")
assert shell(f"sha256sum {lp}").split()[0] == hashlib.sha256(tool).hexdigest()
for name in parts:
    row = known[name]
    if not resume:
        path = Path(row["image"])
        with path.open("rb") as f:
            assert path.stat().st_size == row["bytes"] and hashlib.file_digest(f, "sha256").hexdigest() == row["sha256"]
        push(path, f"{temp}/{name}.img")
    dims = shell(f"wc -c < {temp}/{name}.img; sha256sum {temp}/{name}.img").split()
    assert dims[:2] == [str(row["bytes"]), row["sha256"]], name
print("Verified all seven original images in Recovery RAM before any write", flush=True)
assert shell("getprop ro.boot.slot_suffix").strip() == "_a"
for mount in ("/vendor/firmware", "/vendor/firmware_mnt", "/vendor", "/vendor_dlkm"):
    shell(f"if grep -q ' {mount} ' /proc/mounts; then umount {mount}; fi")
print("Unmounted vendor and vendor_dlkm", flush=True)
if shell(f"blockdev --getsize64 {device('vendor_dlkm')}").strip() != str(known["vendor_dlkm"]["bytes"]):
    shell(f"{lp} unmap vendor_dlkm_a && {lp} resize vendor_dlkm_a {known['vendor_dlkm']['bytes']} && {lp} map vendor_dlkm_a")
for name in parts:
    target = device(name)
    if name in ("vendor", "vendor_dlkm") and shell(f"blockdev --getro {target}").strip() != "0":
        shell(f"{lp} unmap {name}_a && {lp} map {name}_a")
    assert shell(f"blockdev --getsize64 {target}; blockdev --getro {target}").split() == [
        str(known[name]["bytes"]), "0"], name
for name in parts:
    target = device(name)
    output = shell(f"dd if={temp}/{name}.img of={target} bs=1048576 conv=fsync && sha256sum {target}", timeout=75)
    assert output.strip().splitlines()[-1].split()[0] == known[name]["sha256"], name
    print("Restored and verified", name + "_a", flush=True)
after_misc = subprocess.check_output(adb + ["exec-out",
    "dd if=/dev/block/by-name/misc bs=1088 count=1 2>/dev/null"])
assert after_misc == before_misc
(work / "retry/rollback.json").write_text(json.dumps(known, indent=2) + "\n")
for name in parts:
    shell(f"rm -f {temp}/{name}.img")
shell(f"rm -f {lp} && rmdir {temp}")
print("Original images restored; the Recovery request was not altered", flush=True)
