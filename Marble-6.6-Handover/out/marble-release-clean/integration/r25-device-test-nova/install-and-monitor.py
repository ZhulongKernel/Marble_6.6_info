"""Run an authorized TWRP installation and gate the final volume selection."""
import json
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
import time

root = Path(__file__).resolve().parent
work = Path(os.environ.get("MARBLE_TEST_LOGDIR", str(root / "retry")))
work.mkdir(exist_ok=True)
adb = ["adb", "-s", "<DEVICE_SERIAL_1>"]
filename, expected_zip, report = sys.argv[1:]
assert re.fullmatch(r"[A-Za-z0-9._-]+\.zip", filename)
assert re.fullmatch(r"[0-9a-f]{64}", expected_zip)
package_dir = os.environ.get("MARBLE_TEST_PACKAGE_DIR", "/sdcard/Download")
assert package_dir in ("/sdcard/Download", "/tmp")
package = package_dir + "/" + filename
before = json.loads((root / "before.json").read_text())
preserve_root = False
resume = os.environ.get("MARBLE_TEST_RESUME") == "1"


def command(*args, timeout=15):
    return subprocess.check_output(adb + list(args), timeout=timeout)


def shell(text):
    return command("shell", text).decode("utf-8", "replace")


def press(up):
    device, code = ("/dev/input/event0", 115) if up else ("/dev/input/event4", 114)
    shell(f"sendevent {device} 1 {code} 1 && sendevent {device} 0 0 0 && "
          f"sendevent {device} 1 {code} 0 && sendevent {device} 0 0 0")


def target_device(name):
    directory = "mapper" if name in ("vendor", "vendor_dlkm") else "by-name"
    return f"/dev/block/{directory}/{name}_a"


def confirm(text):
    global preserve_root
    evidence = Path(report)
    timeout = time.monotonic() + 40
    while not evidence.is_file() and time.monotonic() < timeout:
        time.sleep(1)
    accepted = json.loads(evidence.read_text())
    if accepted["package_sha256"] != expected_zip or accepted["rom_profile"] != "hypert-os406-marble":
        raise ValueError("Missing the matching offline Nova verification")
    offline = accepted["images"]["nova"]
    preserve_root = "nova" in accepted.get("retained_vbmeta", [])
    found = re.search(r"Verified restore ZIP:\s+([^\r\n]+)", text)
    if not found:
        raise ValueError("The installer did not report a verified restore ZIP")
    backup = found.group(1).strip()
    if not re.fullmatch(r"/data/media/0/MarbleKernelBackups/Marble-restore-[A-Za-z0-9_.-]+\.zip", backup):
        raise ValueError("Unexpected restore ZIP path")
    contents = shell(f"unzip -p {backup} restore.txt").splitlines()
    if not contents or contents[0].split() != ["MARBLE-DYNAMIC-RESTORE-1", "<DEVICE_SERIAL_1>", "_a"]:
        raise ValueError("Restore ZIP serial or slot mismatch")
    rows = {}
    for row in contents[1:]:
        part, old_size, new_size, sha = row.split()
        rows[part] = int(old_size), int(new_size), sha
    if set(rows) != set(before):
        raise ValueError("Restore ZIP misses an original partition")
    targets = {}
    for row in shell("cat /tmp/marble-install.*/targets").splitlines():
        name, size, sha = row.split()
        targets[name] = int(size), sha
    if set(targets) != set(offline):
        raise ValueError("Unexpected write set")
    for name, row in before.items():
        size, sha = targets[name]
        if rows[name] != (row["bytes"], size, row["sha256"]) or size != offline[name]["bytes"]:
            raise ValueError(f"Restore or target size mismatch for {name}")
        # EROFS output hashes can vary even across successful identical
        # offline rebuilds. The installer checks their complete metadata
        # and signed descriptors. Compare byte-stable targets against WSL.
        if name in ("boot", "dtbo", "vendor_boot", "recovery") and sha != offline[name]["sha256"]:
            raise ValueError(f"Staging differs from the validated HyperT profile: {name}")
    header = command("exec-out", "dd if=$(echo /data/media/0/.marble-stage.*/vbmeta.img) bs=256 count=1 2>/dev/null")
    if header[:4] != b"AVB0" or struct.unpack_from(">I", header, 120)[0] != 3:
        raise ValueError("Staged vbmeta flags differ from the validated policy")
    if preserve_root:
        if targets["vbmeta"] != (before["vbmeta"]["bytes"], before["vbmeta"]["sha256"]):
            raise ValueError("Staged vbmeta does not match the original partition")
        if shell("test -f /tmp/marble-install.*/preserve-vbmeta && echo preserved").strip() != "preserved":
            raise ValueError("The installer did not select the preserve-vbmeta branch")
    backup_sha = shell(f"sha256sum {backup}").split()[0]
    if not re.fullmatch(r"[0-9a-f]{64}", backup_sha):
        raise ValueError("Cannot hash the restore ZIP")
    (work / "staged-targets.json").write_text(json.dumps(targets, indent=2) + "\n")
    (work / "backup-path.txt").write_text(backup + "\n")
    (work / "backup-sha256.txt").write_text(f"{backup_sha}  {backup}\n")
    print("Restore ZIP manifest matches all seven original partitions", flush=True)


def main():
    if not shell("uname -r").strip().startswith("5.10.") or not shell("getprop ro.twrp.version").strip():
        raise ValueError("This test must run in the original 5.10 TWRP")
    if shell(f"sha256sum {package}").split()[0] != expected_zip:
        raise ValueError("Phone ZIP SHA-256 mismatch")
    if shell("getprop ro.boot.slot_suffix; bootctl get-snapshot-merge-status").split() != ["_a", "none"]:
        raise ValueError("Unexpected active slot or snapshot state")
    if shell("getprop twrp.user.0.decrypt").strip() != "1":
        raise ValueError("TWRP has not unlocked user storage for the restore ZIP")
    for name, data in before.items():
        device = target_device(name)
        if int(shell(f"blockdev --getsize64 {device}")) != data["bytes"] or \
                shell(f"sha256sum {device}").split()[0] != data["sha256"]:
            raise ValueError(f"Original partition changed between tests: {name}")
    initial = command("exec-out", "cat", "/tmp/recovery.log")
    initial_size = len(initial)
    markers = [
        ("Select the Marble 6.6 kernel", False),
        ("Create a one-click restore ZIP", True),
        ("Flash the verified kernel, drivers and Skyward", True),
    ]
    if resume:
        initial_size = initial.rfind(b"ROM compatibility profile: hypert-os406-marble")
        if initial_size < 0 or b"Writing and verifying " in initial[initial_size:]:
            raise ValueError("The live log does not show a pre-write HyperT staging operation")
        if "marble-install." not in shell("ls -d /tmp/marble-install.*"):
            raise ValueError("No installer is running to resume")
        markers = markers[-1:]
    with (work / "twrp-console.log").open("ab" if resume else "wb") as console:
        process = None if resume else subprocess.Popen(adb + ["shell", "twrp", "install", package],
                                                       stdout=console, stderr=subprocess.STDOUT)
        deadline = time.monotonic() + 1200
        observed = set()
        while time.monotonic() < deadline:
            try:
                content = command("exec-out", "cat", "/tmp/recovery.log")
            except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
                time.sleep(2)
                continue
            delta = content[initial_size:].decode("utf-8", "replace")
            (work / "recovery-live.log").write_text(delta, encoding="utf-8")
            for line in delta.splitlines():
                if line in observed:
                    continue
                if any(mark in line for mark in ("ERROR:", "Verified restore ZIP", "Rebuilding ", "Writing and verifying",
                                                 "ROM compatibility profile:", "Complete. All written")):
                    print(line, flush=True)
                    observed.add(line)
            if markers and markers[0][0] in delta:
                label, up = markers.pop(0)
                if not markers:
                    confirm(delta)
                press(up)
                print("Selected", "volume up" if up else "volume down", label, flush=True)
            if "Complete. All written partitions passed readback." in delta:
                if preserve_root and ("Leaving verified vbmeta unchanged: vbmeta_a" not in delta or
                                      "Writing and verifying vbmeta_a" in delta):
                    raise RuntimeError("The installer did not prove that it skipped writing vbmeta")
                break
            if "ERROR:" in delta or "Updater 过程结束，错误:" in delta:
                raise RuntimeError("TWRP reported an installation error")
            if process is not None and process.poll() is not None and process.returncode:
                raise RuntimeError(f"TWRP invocation failed: {process.returncode}")
            time.sleep(1.25)
        else:
            raise TimeoutError("TWRP did not report completion")
    targets = json.loads((work / "staged-targets.json").read_text())
    after = {}
    for name, (size, digest) in targets.items():
        device = target_device(name)
        after[name] = [int(shell(f"blockdev --getsize64 {device}")), shell(f"sha256sum {device}").split()[0]]
        if after[name] != [size, digest]:
            raise RuntimeError(f"Independent readback differs for {name}")
    (work / "after.json").write_text(json.dumps(after, indent=2) + "\n")
    print("PASS independent readback for all seven partitions", flush=True)


if __name__ == "__main__":
    main()
