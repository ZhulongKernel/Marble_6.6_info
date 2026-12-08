"""Measure stock camera preview frame timestamps without recording images or audio."""
from datetime import datetime
import json
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import sys
import time

root = Path(sys.argv[1])
adb = [shutil.which("adb.exe") or r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]


def command(*args, seconds=9):
    result = subprocess.run([*adb, *args], capture_output=True, text=True, timeout=seconds, check=True)
    return result.stdout


def top_is_camera():
    text = command("shell", "dumpsys activity activities")
    return bool(re.search(r"topResumedActivity[^\n]*com\.android\.camera/", text))


def provider():
    return command("shell", "pidof", "vendor.qti.camera.provider@2.7-service_64").strip()


def frame_data(name):
    output = command("shell", "dumpsys SurfaceFlinger --latency " + shlex.quote(name))
    timestamps = set()
    for line in output.splitlines():
        words = line.split()
        if len(words) != 3 or not all(word.isdecimal() for word in words):
            continue
        actual = int(words[1])
        if 0 < actual < 9223372036854775807:
            timestamps.add(actual)
    return timestamps


def sample():
    layers = command("shell", "dumpsys SurfaceFlinger --list").splitlines()
    camera_layers = [name for name in layers if "com.android.camera" in name and
                     re.search(r"SurfaceView|BLAST|TextureView", name, re.I)]
    # The view with camera buffers is usually a BLAST SurfaceView. Keep exact per-layer identities.
    return {name: frame_data(name) for name in camera_layers[:12]}


def state():
    text = command("shell", "dumpsys -t 5 media.camera")
    return {
        "device_active": bool(re.search(r"Device.*is open|Camera device.*active", text, re.I)),
        "preview_frame_markers": [
            {"time": stamp, "first": int(begin), "last": int(end)}
            for stamp, begin, end in re.findall(
                r"(\d\d-\d\d \d\d:\d\d:\d\d).*?cameraServer send preview frame[^\n]*?"
                r"first frame\s*=\s*(\d+),last frame\s*=\s*(\d+)", text
            )[-5:]
        ],
    }


if command("shell", "getprop", "sys.user.0.ce_available").strip() != "true":
    raise RuntimeError("Android is locked")
if top_is_camera() or state()["device_active"]:
    raise RuntimeError("camera already in use")
boot = command("shell", "cat", "/proc/sys/kernel/random/boot_id")
before_provider = provider()
start = datetime.now().astimezone().isoformat()
runs = []
aggregate = {}
launched = False
ended = False
error = None
after_provider = None
try:
    command("shell", "am", "start", "-W", "-n", "com.android.camera/.Camera")
    launched = True
    time.sleep(2)
    if not top_is_camera():
        raise RuntimeError("stock camera did not reach foreground")
    for _ in range(7):
        snap = sample()
        runs.append({"layers": len(snap), "counts": [len(stamps) for stamps in snap.values()]})
        for name, stamps in snap.items():
            aggregate.setdefault(name, set()).update(stamps)
        time.sleep(2)
    after_provider = provider()
    during = state()
except Exception as failure:
    error = type(failure).__name__
    during = {}
finally:
    if launched and top_is_camera():
        command("shell", "am", "force-stop", "com.android.camera")
        ended = not top_is_camera()

layers = []
for name, stamps in aggregate.items():
    times = sorted(stamps)
    if times:
        layers.append({"layer": name, "distinct_frames": len(times),
                       "span_seconds": round((times[-1] - times[0]) / 1e9, 3),
                       "max_gap_seconds": round(max((b - a for a, b in zip(times, times[1:])),
                                                        default=0) / 1e9, 4)})
good = [item for item in layers if item["distinct_frames"] >= 120 and item["span_seconds"] >= 10
        and item["max_gap_seconds"] <= 1.2 and "SurfaceView" in item["layer"]]
result = {"started_at": start, "stock_camera_launched": launched,
          "stock_camera_closed": ended, "provider_pid_unchanged": after_provider == before_provider,
          "preview_frames_continuously_presented": bool(good), "camera_service": during,
          "frame_samples": runs, "layers": layers, "error": error,
          "same_boot": command("shell", "cat", "/proc/sys/kernel/random/boot_id") == boot}
summary = json.dumps(result, indent=2)
(root / "quiet-camera-stock.json").write_text(summary + "\n", encoding="utf-8")
print(summary)
if not (good and ended and after_provider == before_provider) or error:
    sys.exit(1)

