"""Capture a product WebView frame from a dedicated, offline Skyward guest."""

import argparse
import json
from pathlib import Path
import re
import struct
import subprocess
import time


PACKAGE = "org.skyward.webview.firstframe"
ACTIVITY = PACKAGE + "/org.skyward.webview.FrameProbeActivity"
PROVIDER = "com.google.android.webview"


def read_mounts(data):
    mounts = {}
    for line in data.splitlines():
        left, right = line.split(" - ", 1)
        fields = left.split()
        mounts[fields[4]] = (right.split()[0], set(fields[5].split(",")))
    return mounts


def verify_guest_mounts(data, provider_path):
    mounts = read_mounts(data)
    if mounts.get("/data", (None,))[0] != "tmpfs":
        raise ValueError("guest /data must be mounted as tmpfs")
    for path in ("/data", "/metadata"):
        for mount, (kind, _) in mounts.items():
            if (mount == path or mount.startswith(path + "/")) and kind != "tmpfs":
                raise ValueError(f"guest exposes persistent storage at {mount}")
    parents = (mount for mount in mounts if provider_path.startswith(mount.rstrip("/") + "/"))
    parent = max(parents, key=len, default="/")
    if "ro" not in mounts.get(parent, ("", set()))[1]:
        raise ValueError(f"guest provider backing mount {parent} must be read-only")


def verify_frame(result, image, version, provider_paths):
    if result.get("pass") is not True:
        raise ValueError(f"first-frame test failed: {result.get('error', 'no result')}")
    if (result.get("provider") != PROVIDER or result.get("version_code") != version
            or result.get("source") not in provider_paths):
        raise ValueError("first frame did not come from the audited product provider")
    if (len(image) < 45 or image[:16] != b"\x89PNG\r\n\x1a\n\x00\x00\x00\x0dIHDR"
            or struct.unpack(">II", image[16:24]) != (240, 120)
            or image[-12:] != b"\x00\x00\x00\x00IEND\xaeB\x60\x82"):
        raise ValueError("missing or invalid first-frame PNG")


def inspect_guest(adb, audit):
    def shell(*command):
        return adb("shell", *command).decode().strip()

    if shell("getprop", "ro.kernel.qemu") != "1":
        raise ValueError("the ADB target is not an emulator")
    if shell("getprop", "ro.boot.skyward_webview_guest") != "1":
        raise ValueError("the emulator did not boot the dedicated Skyward WebView guest")
    if shell("getprop", "sys.boot_completed") != "1":
        raise ValueError("the guest Android framework has not started")
    if not shell("getprop", "ro.product.cpu.abi").startswith("arm64"):
        raise ValueError("an ARM64 guest is required for the official Marble provider")
    package_paths = shell("pm", "path", PROVIDER).splitlines()
    provider = audit["webview"]
    paths = (provider["path"], "/system" + provider["path"])
    if len(package_paths) != 1 or package_paths[0] not in {f"package:{path}" for path in paths}:
        raise ValueError("package manager did not select the official product APK")
    mountinfo = shell("cat", "/proc/self/mountinfo")
    for part in ("webview", "trichrome"):
        entry = audit[part]
        path = ("/system" if package_paths[0].startswith("package:/system/") else "") + entry["path"]
        verify_guest_mounts(mountinfo, path)
        if not re.fullmatch(r"/(?:system/)?product/app/[\w.-]+/[\w.-]+\.apk", path, flags=re.ASCII):
            raise ValueError(f"invalid audited {part} APK path")
        checksum = shell("sha256sum", path).split()
        if not checksum or checksum[0] != entry["sha256"]:
            raise ValueError(f"{part} does not match the official product APK")
    return paths


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adb", default="adb")
    parser.add_argument("--adb-port", type=int, required=True, help="port of the local guest ADB server")
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    parser.add_argument("--audit", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True, help="new evidence directory")
    args = parser.parse_args()
    if not re.fullmatch(r"emulator-[0-9]+", args.serial):
        parser.error("the target must be an explicitly selected emulator")
    if not 1024 <= args.adb_port <= 65535 or args.adb_port == 5037:
        parser.error("use a dedicated guest ADB server port")
    audit = json.loads(args.audit.read_text(encoding="utf-8-sig"))
    if not args.apk.is_file():
        parser.error("the test APK is missing")

    def adb(*command, timeout=15):
        return subprocess.check_output(
            [args.adb, "-H", "127.0.0.1", "-P", str(args.adb_port), "-s", args.serial, *command],
            stderr=subprocess.STDOUT, timeout=timeout,
        )

    paths = inspect_guest(adb, audit)
    if f"package:{PACKAGE}".encode() in adb("shell", "pm", "list", "packages", PACKAGE).splitlines():
        raise ValueError("the guest already contains the probe package")
    args.output.mkdir()
    adb("install", str(args.apk.resolve()), timeout=60)
    try:
        version = audit["webview"]["version_code"]
        launch = adb("shell", "am", "start", "-W", "-n", ACTIVITY, "--es", "version_code", str(version))
        (args.output / "launch.txt").write_bytes(launch)
        deadline = time.monotonic() + 25
        while time.monotonic() < deadline:
            try:
                adb("shell", "run-as", PACKAGE, "test", "-s", "files/result.json", timeout=5)
            except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
                time.sleep(0.5)
                continue
            payload = adb("exec-out", "run-as", PACKAGE, "cat", "files/result.json")
            result = json.loads(payload)
            (args.output / "result.json").write_bytes(payload)
            image = b""
            if result.get("pass") is True:
                image = adb("exec-out", "run-as", PACKAGE, "cat", "files/first-frame.png")
            verify_frame(result, image, version, paths)
            (args.output / "first-frame.png").write_bytes(image)
            print("PASS: official product WebView rendered the fixture in the Skyward guest")
            return
        raise TimeoutError("the probe did not publish a result")
    finally:
        try:
            (args.output / "probe-log.txt").write_bytes(
                adb("logcat", "-d", "-s", "SkywardFirstFrame", "WebViewFactory", "AndroidRuntime")
            )
        finally:
            adb("uninstall", PACKAGE)


if __name__ == "__main__":
    main()
