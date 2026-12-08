"""Reboot to the tested Android once and record the first reachable result."""
import json
from pathlib import Path
import subprocess
import time

here = Path(__file__).resolve().parent
adb = [r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]


def read(*args):
    return subprocess.check_output(adb + list(args), timeout=10, stderr=subprocess.DEVNULL).decode().strip()


targets = json.loads((here / "staged-targets.json").read_text())
after = json.loads((here / "after.json").read_text())
before = json.loads((here.parent / "r25-device-test-nova/before.json").read_text())
assert after == targets
assert after["vbmeta"] == [before["vbmeta"]["bytes"], before["vbmeta"]["sha256"]]
assert (here / "backup-sha256.txt").is_file()
assert read("get-state") == "recovery"
assert read("shell", "getprop ro.boot.slot_suffix") == "_a"
start_id = read("shell", "cat /proc/sys/kernel/random/boot_id")
subprocess.run(adb + ["reboot"], timeout=15, check=True)
print("Sent normal reboot to Android after the verified A-slot write", flush=True)

started = time.monotonic()
last = None
fields = """
printf 'slot='; getprop ro.boot.slot_suffix
printf 'completed='; getprop sys.boot_completed
printf 'kernel='; uname -r
printf 'id='; cat /proc/sys/kernel/random/boot_id
printf 'data='; awk '$2 == "/data" {print $3; ok=1; exit} END {if (!ok) print "absent"}' /proc/mounts
printf 'user='; am get-started-user-state 0 2>/dev/null || echo unavailable
"""
with (here / "android-boot.log").open("w", encoding="utf8", buffering=1) as log:
    while time.monotonic() - started < 220:
        try:
            mode = read("get-state")
            state = dict(line.split("=", 1) for line in read("shell", fields).splitlines() if "=" in line)
            state["transport"] = mode
        except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
            state = {}
        if state != last:
            message = f"+{round(time.monotonic() - started)}s {json.dumps(state) if state else 'Waiting for ADB'}"
            print(message, flush=True)
            log.write(message + "\n")
            last = state
        if state.get("id") and state["id"] != start_id:
            assert state["slot"] == "_a", "Unexpected boot slot"
            assert state["kernel"].startswith("6.6."), "Unexpected boot kernel"
            if state["transport"] == "recovery":
                (here / "recovery-after-android-attempt.log").write_text(
                    read("shell", "head -300 /dev/skyward-recovery.log"), encoding="utf8")
                raise SystemExit("Android handed control back to Recovery")
            if state["completed"] == "1" and state["data"] != "absent":
                (here / "android-boot.json").write_text(json.dumps(state, indent=2) + "\n")
                break
        time.sleep(3)
    else:
        raise SystemExit("Android boot completion not observed")
