"""Run the already-built PixelCopy probe in the private Cuttlefish guest."""
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import time

build = Path(sys.argv[1]).resolve()
assert sys.argv[2:] == ["15037", "127.0.0.1:6595"]
out = build / "run/guest-product"
lab = build / "lab-tools"
assert (out / "namespace-routes.txt").read_bytes() == b""
spec = importlib.util.spec_from_file_location("probe", build / "offline-qemu/first-frame-smoke.py")
probe = importlib.util.module_from_spec(spec)
spec.loader.exec_module(probe)


def adb(*arguments, timeout=60):
    return subprocess.check_output(
        [str(build / "host/bin/adb"), "-P", sys.argv[2], "-s", sys.argv[3], *arguments],
        stderr=subprocess.STDOUT, timeout=timeout,
    )


def browser_smoke():
    adb("shell", "settings", "put", "system", "screen_off_timeout", "1800000")
    adb("shell", "input", "keyevent", "KEYCODE_WAKEUP")
    adb("shell", "wm", "dismiss-keyguard")
    adb("shell", "cmd", "statusbar", "collapse")
    try:
        with (out / "functional-smoke.txt").open("wb") as log:
            subprocess.run(
                [sys.executable, "-u", "-B", str(build / "offline-qemu/browser-smoke.py"), "--cuttlefish",
                 "--adb", str(build / "host/bin/adb"), "--adb-port", sys.argv[2], "--serial", sys.argv[3],
                 "--apk", str(lab / "Skyward-System-WebView-0.1.0-test.apk"),
                 "--video", str(lab / "sample-muted.webm"), "--screenshot", str(out / "browser.png")],
                stdout=log, stderr=subprocess.STDOUT, check=True, timeout=1100,
            )
    except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
        print("Browser probe failed in the isolated guest, collecting diagnostics", flush=True)
        for name, command in (
            ("functional-window.txt", ("shell", "dumpsys", "window", "windows")),
            ("functional-logcat.txt", ("logcat", "-d", "-s", "SkywardWebView", "PackageInstaller",
                                      "PackageInstallerSession", "DownloadManager", "DownloadThread",
                                      "AndroidRuntime", "WebViewFactory")),
        ):
            try:
                (out / name).write_bytes(adb(*command, timeout=45))
            except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
                continue
        if os.environ.get("SKYWARD_CVD_BROWSER_ONLY") == "1":
            print("Keeping the guarded guest available for a bounded diagnostic window", flush=True)
            time.sleep(180)
        raise


audit = json.loads((lab / "official-product.json").read_bytes())
provider_name = audit["webview"]["package"]
assert adb("shell", "getprop", "ro.boot.skyward_webview_guest").strip() == b"1"
assert adb("shell", "getprop", "ro.product.device").strip() == b"vsoc_arm64_only"
mountinfo = adb("shell", "cat", "/proc/self/mountinfo").decode()
(out / "guest-mountinfo.txt").write_text(mountinfo)
mounts = probe.read_mounts(mountinfo)
for component in ("webview", "trichrome"):
    package = audit[component]
    package_path = package["path"]
    mount = str(Path(package_path).parent)
    assert mounts[mount][0] == "erofs" and "ro" in mounts[mount][1]
    assert adb("shell", "sha256sum", package_path).decode().split()[0] == package["sha256"]
assert adb("shell", "pm", "path", provider_name).decode().strip() == "package:" + audit["webview"]["path"]
assert mounts["/data"][0] in {"ext4", "f2fs"} and "rw" in mounts["/data"][1]
instance = build / "run/instances/instances/cvd-76"
config = json.loads((instance / "cuttlefish_config.json").read_text())["instances"]["76"]
data_image = Path(config["new_data_image"])
assert data_image == instance / "userdata.img" and data_image.stat().st_size == 4096 * 1024**2
selection = adb("shell", "cmd", "webviewupdate", "set-webview-implementation", provider_name)
(out / "provider-selection.txt").write_bytes(selection)
assert b"Success" in selection
(out / "webviewupdate.txt").write_bytes(adb("shell", "dumpsys", "webviewupdate"))

if os.environ.get("SKYWARD_CVD_BROWSER_ONLY") == "1":
    browser_smoke()
    sys.exit(0)

apk = lab / "Skyward-Product-WebView-first-frame.apk"
adb("install", "-r", str(apk), timeout=160)
try:
    adb("shell", "settings", "put", "system", "screen_off_timeout", "1800000")
    adb("shell", "input", "keyevent", "KEYCODE_WAKEUP")
    adb("shell", "wm", "dismiss-keyguard")
    (out / "display-power.txt").write_bytes(adb("shell", "dumpsys", "power"))
    version = audit["webview"]["version_code"]
    launch = adb("shell", "am", "start", "-W", "-n", probe.ACTIVITY,
                 "--es", "version_code", str(version), timeout=150)
    (out / "launch.txt").write_bytes(launch)
    adb("shell", "input", "keyevent", "KEYCODE_WAKEUP")
    adb("shell", "wm", "dismiss-keyguard")
    deadline = time.monotonic() + 480
    while time.monotonic() < deadline:
        try:
            result = adb("exec-out", "run-as", probe.PACKAGE, "cat", "files/result.json", timeout=15)
            try:
                decoded = json.loads(result)
            except ValueError:
                (out / "probe-last-read.txt").write_bytes(result)
                raise
        except (subprocess.CalledProcessError, subprocess.TimeoutExpired, ValueError):
            time.sleep(2)
            continue
        (out / "result.json").write_bytes(result)
        image = (adb("exec-out", "run-as", probe.PACKAGE, "cat", "files/first-frame.png")
                 if decoded.get("pass") else b"")
        probe.verify_frame(decoded, image, version, [audit["webview"]["path"]])
        (out / "first-frame.png").write_bytes(image)
        print("PASS: PixelCopy captured official product WebView in Cuttlefish")
        break
    else:
        raise TimeoutError("WebView probe did not publish a result")
except (ValueError, TimeoutError):
    for name, command in (
        ("failure-window.txt", ("shell", "dumpsys", "window", "windows")),
        ("failure-display.txt", ("shell", "dumpsys", "SurfaceFlinger", "--display-id")),
        ("failure-power.txt", ("shell", "dumpsys", "power")),
        ("failure-screen.png", ("exec-out", "screencap", "-p")),
    ):
        try:
            diagnostic = adb(*command, timeout=45)
        except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
            continue
        if not name.endswith(".png") or diagnostic.startswith(b"\x89PNG\r\n\x1a\n"):
            (out / name).write_bytes(diagnostic)
    raise
finally:
    (out / "probe-log.txt").write_bytes(
        adb("logcat", "-d", "-s", "SkywardFirstFrame", "WebViewFactory", "AndroidRuntime"))

browser_smoke()
