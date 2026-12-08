"""Verify the running r26 A slot and the restore package after USB reconnect."""
import json
from pathlib import Path
import re
import shlex
import subprocess
import sys

here = Path(__file__).resolve().parent
adb = [r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]
before = json.loads((here.parent / "r25-device-test-nova/before.json").read_text())
expected = json.loads((here.parent / "r26-hypert-mixed/verified.json").read_text())["images"]["nova"]
backup = sys.argv[1]
if not re.fullmatch(r"/sdcard/MarbleKernelBackups/Marble-restore-[A-Za-z0-9_.-]+\.zip", backup):
    raise ValueError("Unexpected restore ZIP path")


def read(command, *, root=False, timeout=25):
    if root:
        command = "su -c " + shlex.quote(command)
    return subprocess.check_output(adb + ["shell", command], timeout=timeout).decode().strip()


state = read("""getprop ro.boot.slot_suffix
uname -r
getprop sys.boot_completed
am get-started-user-state 0
awk '$2 == "/data" {print $3; exit}' /proc/mounts""").splitlines()
if state != ["_a", "6.6.144-4k-marble-r1", "1", "RUNNING_UNLOCKED", "f2fs"]:
    raise ValueError(f"Android is not in the expected tested state: {state}")

partitions = {}
for name, reference in expected.items():
    directory = "mapper" if name in ("vendor", "vendor_dlkm") else "by-name"
    device = f"/dev/block/{directory}/{name}_a"
    count, digest, _ = read(f"blockdev --getsize64 {device}; sha256sum {device}", root=True, timeout=60).split()
    row = {"bytes": int(count), "sha256": digest}
    if row["bytes"] != reference["bytes"]:
        raise ValueError(f"Wrong partition length: {name}")
    if name not in ("vendor", "vendor_dlkm") and row != reference:
        raise ValueError(f"Partition differs from the offline r26 candidate: {name}")
    partitions[name] = row
    print("Read back", name + "_a", flush=True)
if partitions["vbmeta"]["sha256"] != before["vbmeta"]["sha256"]:
    raise ValueError("Original vbmeta changed")

# The Recovery ZIP is owned by root. Read the backing file rather than
# Android's emulated-storage FUSE view.
zip_arg = shlex.quote("/data/media/0/" + backup.removeprefix("/sdcard/"))
lines = read(f"unzip -p {zip_arg} restore.txt", root=True).splitlines()
if lines[0].split() != ["MARBLE-DYNAMIC-RESTORE-1", "<DEVICE_SERIAL_1>", "_a"]:
    raise ValueError("Wrong restore ZIP serial or slot")
manifest = {}
for line in lines[1:]:
    name, old_size, current_size, digest = line.split()
    if name in manifest or name not in before:
        raise ValueError(f"Unexpected restore entry: {name}")
    row = before[name]
    if (int(old_size), int(current_size), digest) != (row["bytes"], partitions[name]["bytes"], row["sha256"]):
        raise ValueError(f"Restore manifest differs from the original partition: {name}")
    actual = read(f"set -o pipefail; unzip -p {zip_arg} images/{name}.img | sha256sum",
                  root=True, timeout=120).split()[0]
    if actual != digest:
        raise ValueError(f"Restore ZIP entry is corrupt: {name}")
    manifest[name] = digest
    print("Verified restore ZIP entry", name, flush=True)
if set(manifest) != set(before):
    raise ValueError("Restore ZIP does not contain all originals")
digest = read(f"sha256sum {zip_arg}", root=True, timeout=90).split()[0]
result = {
    "slot": "_a", "kernel": state[1], "boot_completed": True, "user": state[3], "data": state[4],
    "vbmeta_preserved": True, "partitions": partitions,
    "restore_zip": backup, "restore_zip_sha256": digest, "restore_entries": manifest,
}
(here / "installed-r26.json").write_text(json.dumps(result, indent=2) + "\n")
print("PASS r26 Nova boot, user unlock, preserved vbmeta and complete restore ZIP", flush=True)
