"""Verify Nova install readbacks and the restore ZIP without writing the phone."""

import hashlib
import json
from pathlib import Path
import re
import shlex
import subprocess
import sys

base = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115")
evidence = base / "yarp-nova-install-20261120-123759"
baseline = json.loads((base / "yarp-cardzip-live-20261120-122151/partition-comparison.json").read_text(encoding="utf-8"))
adb = ["adb", "-s", "<DEVICE_SERIAL_1>"]
parts = ("vendor_dlkm", "vendor", "dtbo", "vendor_boot", "boot", "recovery", "vbmeta")
fixed = ("vbmeta_system", "system", "system_ext", "product", "odm", "mi_ext")
logical = {"vendor_dlkm", "vendor", "system", "system_ext", "product", "odm", "mi_ext"}

def cmd(statement):
    return subprocess.check_output([*adb, "shell", statement], text=True, encoding="utf-8").strip()

def partition_path(name):
    return f"/dev/block/{'mapper' if name in logical else 'by-name'}/{name}_a"

def size(path):
    return int(cmd(f"test -b {shlex.quote(path)} && blockdev --getsize64 {shlex.quote(path)}"))

def digest_output(text):
    digest = text.split()[0]
    assert re.fullmatch(r"[0-9a-f]{64}", digest)
    return digest

def read_partitions():
    report = {}
    for name in parts + fixed:
        path = partition_path(name)
        length = size(path)
        checksum = digest_output(cmd(f"sha256sum {shlex.quote(path)}"))
        original = baseline["hash_matches"][name + "_a"]
        report[name] = {
            "bytes": length,
            "sha256": checksum,
            "same_as_preinstall": length == original["size"] and checksum == original["sha256"],
        }
        print(f"{name}_a {length} {checksum}", flush=True)
    for name in fixed:
        assert report[name]["same_as_preinstall"], f"Unexpected change in {name}_a"
    return report

def verify_backup():
    report = {}
    content = (evidence / "recovery-live.log").read_bytes()
    backups = re.findall(rb"Verified restore ZIP:\s*(/data/media/0/MarbleKernelBackups/Marble-restore-[0-9]{8}-[0-9]{6}-marble-install\.[A-Za-z0-9]+\.zip)", content)
    assert backups, "Cannot locate the installer-confirmed restore ZIP in the live log"
    path = backups[-1].decode()
    archive = shlex.quote(path)
    manifest = cmd(f"unzip -p {archive} restore.txt").splitlines()
    serial = cmd("getprop ro.boot.serialno")
    assert manifest[0] == f"MARBLE-DYNAMIC-RESTORE-1 {serial} _a" and len(manifest) == 8
    print(f"Verifying restore ZIP {path.rsplit('/', 1)[1]}", flush=True)
    descriptions = {}
    for line in manifest[1:]:
        name, raw_old, raw_new, stored_hash = line.split()
        assert name in parts and name not in descriptions
        expected = baseline["hash_matches"][name + "_a"]
        old, new = int(raw_old), int(raw_new)
        assert old == expected["size"] and stored_hash == expected["sha256"], name
        raw_hash = digest_output(cmd(f"set -o pipefail; unzip -p {archive} images/{name}.img | sha256sum"))
        assert raw_hash == stored_hash, f"Backup payload mismatch: {name}"
        descriptions[name] = {"old_bytes": old, "new_bytes": new, "sha256": raw_hash}
        print(f"Backup {name}: original partition hash verified", flush=True)
    assert set(descriptions) == set(parts)
    package = "/sdcard/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-VERIFIED.zip"
    entries = ("META-INF/com/google/android/update-binary", "META-INF/com/google/android/updater-script",
               "install.sh", "tools/busybox", "tools/marble-tool", "tools/lptools", "tools/zipstore")
    for name in entries:
        observed = digest_output(cmd(f"set -o pipefail; unzip -p {archive} {name} | sha256sum"))
        expected = digest_output(cmd(f"set -o pipefail; unzip -p {package} {name} | sha256sum"))
        assert observed == expected, name
    report["path"] = path
    report["sha256"] = digest_output(cmd(f"sha256sum {archive}"))
    report["bytes"] = int(cmd(f"stat -c %s {archive}"))
    report["entrypoints_verified"] = list(entries)
    report["partitions"] = descriptions
    print(f"Restore ZIP verified. Size {report['bytes']}; SHA-256 {report['sha256']}", flush=True)
    return report

def pull_images(report):
    folder = evidence / "readback-a-temporary"
    folder.mkdir(exist_ok=False)
    for name in parts + ("vbmeta_system",):
        expected = report[name]
        path = folder / f"{name}.img"
        with path.open("xb") as output:
            subprocess.run([*adb, "exec-out", "cat", partition_path(name)], stdout=output, check=True)
        with path.open("rb") as stream:
            hashed = hashlib.file_digest(stream, "sha256").hexdigest()
        assert path.stat().st_size == expected["bytes"] and hashed == expected["sha256"], name
        print(f"AVB input {name}: readback copy verified", flush=True)

assert cmd("getprop ro.boot.slot_suffix") == "_a" and cmd("id -u") == "0"
sys.stdout.reconfigure(line_buffering=True)
if sys.argv[1] == "backup":
    backup = verify_backup()
    (evidence / "restore-zip-verification.json").write_text(json.dumps(backup, indent=2)+"\n")
elif sys.argv[1] == "partitions":
    values = read_partitions()
    (evidence / "postinstall-partitions.json").write_text(json.dumps(values, indent=2)+"\n")
elif sys.argv[1] == "complete":
    values = json.loads((evidence / "postinstall-partitions.json").read_text())
    backup = json.loads((evidence / "restore-zip-verification.json").read_text())
    for name in parts:
        assert values[name]["bytes"] == backup["partitions"][name]["new_bytes"], name
        assert not values[name]["same_as_preinstall"], f"Expected {name}_a to be updated"
    pull_images(values)
else:
    raise SystemExit("Invalid verification mode")

