"""Reboot the verified A slot to Android and record read-only boot status."""
import json
from pathlib import Path
import subprocess
import sys
import time

out = Path(sys.argv[1])
adb = ["adb", "-s", "<DEVICE_SERIAL_1>"]

def shell(command):
    return subprocess.check_output([*adb, "shell", command], text=True, encoding="utf-8",
                                   stderr=subprocess.STDOUT, timeout=8).strip()

assert (out / "a-slot-full-avb.json").is_file() and (out / "restore-zip-verification.json").is_file()
assert shell("getprop ro.twrp.boot") == "1"
assert shell("getprop ro.boot.slot_suffix") == "_a" and shell("timeout 5 bootctl get-active-boot-slot") == "0"
boot_id_before = shell("cat /proc/sys/kernel/random/boot_id")
subprocess.run([*adb, "reboot"], check=True, timeout=15)
print("YARP accepted normal reboot to Android", flush=True)

check = """printf 'recovery=%s\\nslot=%s\\ncompleted=%s\\nce=%s\\n' "$(getprop ro.twrp.boot)" "$(getprop ro.boot.slot_suffix)" "$(getprop sys.boot_completed)" "$(getprop sys.user.0.ce_available)"
printf 'kernel='; uname -r
printf 'boot_id='; cat /proc/sys/kernel/random/boot_id"""
started = time.monotonic()
last = None
with (out / "android-boot.log").open("w", encoding="utf-8", buffering=1) as log:
    while time.monotonic() - started < 210:
        try:
            raw = shell(check)
            state = dict(line.split("=", 1) for line in raw.splitlines() if "=" in line)
        except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
            state = {}
        if state != last:
            last = state
            line = f"+{round(time.monotonic() - started)}s {json.dumps(state) if state else 'waiting for Android ADB'}"
            log.write(line + "\n")
            print(line, flush=True)
        if state.get("boot_id") and state["boot_id"] != boot_id_before:
            if state.get("recovery") == "1":
                raise SystemExit("Device booted into Recovery")
            if state.get("slot") and state["slot"] != "_a":
                raise SystemExit(f"Unexpected boot slot {state['slot']}")
            if state.get("completed") == "1":
                assert state.get("slot") == "_a" and state.get("kernel", "").startswith("6.6."), state
                state["elapsed_seconds"] = round(time.monotonic() - started)
                (out / "android-boot.json").write_text(json.dumps(state, indent=2)+"\n", encoding="utf-8")
                break
        time.sleep(4)
    else:
        raise SystemExit("Android boot completion not confirmed over ADB yet")
