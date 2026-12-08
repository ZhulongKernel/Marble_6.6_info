"""Observe actual Camera3 output buffer counts in the stock camera's silent preview."""
from datetime import datetime
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

out = Path(sys.argv[1])
adb = [shutil.which("adb.exe") or r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]


def shell(text, timeout=9):
    return subprocess.check_output([*adb, "shell", text], text=True, timeout=timeout)


def top_camera():
    return bool(re.search(r"topResumedActivity[^\n]*com\.android\.camera/", shell("dumpsys activity activities")))


def camera_dump():
    return shell("dumpsys -t 5 media.camera")


def providers():
    return shell("pidof cameraserver; pidof vendor.qti.camera.provider@2.7-service_64").split()


if top_camera() or re.search(r"^.*Device .* is open", camera_dump(), re.M | re.I):
    raise RuntimeError("Camera already in use")
if shell("getprop sys.user.0.ce_available").strip() != "true":
    raise RuntimeError("Device data is locked")
before = providers()
if len(before) != 2:
    raise RuntimeError("Camera services are not ready")
start = datetime.now().astimezone().isoformat()
samples = []
opened = False
try:
    shell("am start -W -n com.android.camera/.Camera")
    opened = top_camera()
    if not opened:
        raise RuntimeError("Stock camera did not open")
    time.sleep(2)
    for number in range(6):
        dump = camera_dump()
        frames = [{"count": int(count), "timestamp_ns": int(stamp)}
                  for count, stamp in re.findall(r"Frames produced:\s*(\d+),\s*last timestamp:\s*(\d+)\s*ns", dump)]
        samples.append({"at": round(time.monotonic(), 3), "streams": frames})
        if number < 5:
            time.sleep(2.6)
    after = providers()
finally:
    if opened and top_camera():
        shell("am force-stop com.android.camera")

continuous = []
for position in range(min(len(item["streams"]) for item in samples)):
    stream = [item["streams"][position] for item in samples]
    rising = all(b["count"] > a["count"] and b["timestamp_ns"] > a["timestamp_ns"]
                 for a, b in zip(stream, stream[1:]))
    span = (stream[-1]["timestamp_ns"] - stream[0]["timestamp_ns"]) / 1e9
    frames = stream[-1]["count"] - stream[0]["count"]
    if rising and span >= 10 and frames >= 60:
        continuous.append({"output_stream_index": position, "additional_frames": frames,
                           "camera_timestamp_span_seconds": round(span, 3)})
result = {"started_at": start, "source": "Camera3 output-stream counters",
          "samples": samples, "continuous_streams": continuous,
          "both_camera_service_pids_unchanged": after == before,
          "camera_closed": not top_camera()}
report = json.dumps(result, indent=2)
(out / "quiet-camera-stock-output-counters.json").write_text(report + "\n", encoding="utf-8")
print(report)
if not continuous or not result["both_camera_service_pids_unchanged"] or not result["camera_closed"]:
    sys.exit(1)

