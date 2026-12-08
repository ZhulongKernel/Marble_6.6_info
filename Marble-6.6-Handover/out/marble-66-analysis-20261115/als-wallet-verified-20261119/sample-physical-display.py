"""Read-only sampling of physical display state and Android automatic brightness."""
import argparse
import json
from pathlib import Path
import re
import subprocess
import time


parser = argparse.ArgumentParser()
parser.add_argument("output", type=Path)
parser.add_argument("--seconds", type=int, default=80, choices=range(5, 181), metavar="5..180")
args = parser.parse_args()
adb = ["adb.exe", "-s", "<DEVICE_SERIAL_1>", "exec-out"]
probe = r"""su -c 'p=/sys/devices/platform/soc/soc:qcom,dsi-display-primary
for attr in panel_power_state dbv dynamic_fps; do
    if [ -r "$p/$attr" ]; then printf "%s=" "$attr"; cat "$p/$attr"; fi
done
dumpsys display | grep -m 12 -E "mBrightnessReason=|mScreenState=|mScreenBrightness=|mLightSensorEnabled=|mAmbientLux=|mScreenAutoBrightness="'"""
number = {"dbv", "dynamic_fps", "panel_power_state", "mScreenBrightness",
          "mAmbientLux", "mScreenAutoBrightness"}
start = time.monotonic()
with args.output.open("x", encoding="utf-8", buffering=1) as stream:
    while (elapsed := time.monotonic() - start) < args.seconds:
        try:
            response = subprocess.run([*adb, probe], capture_output=True, text=True, timeout=7)
            fields = {"elapsed_sec": round(elapsed, 2), "adb_exit": response.returncode}
            for line in response.stdout.splitlines():
                key, sep, value = line.strip().partition("=")
                if not sep or key in fields:
                    continue
                value = value.strip()
                if key in number and re.fullmatch(r"-?\d+(?:\.\d+)?(?:[Ee][+-]?\d+)?", value):
                    fields[key] = float(value)
                elif key in {"mBrightnessReason", "mScreenState", "mLightSensorEnabled"}:
                    fields[key] = value
        except subprocess.TimeoutExpired:
            fields = {"elapsed_sec": round(elapsed, 2), "timeout": True}
        stream.write(json.dumps(fields) + "\n")
        time.sleep(0.8)

