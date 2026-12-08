"""Exercise the signed app on an explicitly selected test target through ADB loopback."""
from argparse import ArgumentParser
from contextlib import contextmanager
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import re
import subprocess
from threading import Thread
import time
from uuid import uuid4
import xml.etree.ElementTree as ElementTree

PACKAGE = "org.skyward.webview"
PROVIDER_LOG = "SkywardWebView"
PAGE = b"""<!doctype html><meta charset="utf-8">
<h1 id="ready">Waiting for script</h1>
<p><a href="/fixture.bin">Backup fixture</a></p>
<script>document.getElementById('ready').textContent='SKYWARD WEBVIEW JS OK';</script>"""
VIDEO_PAGE = b"""<video id="movie" src="/sample.webm" muted playsinline width="200"></video>
<button onclick="playFixture()">Play fixture video</button>
<output id="result"></output>
<script>
async function playFixture() {
    const video = document.getElementById('movie');
    const result = document.getElementById('result');
    try {
        await video.play();
        video.requestVideoFrameCallback(() => {
            result.textContent = 'SKYWARD VIDEO FRAME OK';
        });
    } catch (error) {
        result.textContent = 'SKYWARD VIDEO ERROR: ' + error.name;
    }
}
</script>"""
FILE = b"skyward-webview-verified-download\n"


class Fixture(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/fixture.bin":
            data = FILE
            content_type = "application/octet-stream"
        elif self.path == "/sample.webm" and self.server.video:
            data = self.server.video
            content_type = "video/webm"
        elif self.path == "/":
            data = PAGE + (VIDEO_PAGE if self.server.video else b"")
            content_type = "text/html; charset=utf-8"
        else:
            self.send_error(404)
            return
        total = len(data)
        wanted = re.fullmatch(r"bytes=(\d+)-(\d*)", self.headers.get("Range", ""))
        if wanted and self.path == "/sample.webm":
            first = int(wanted[1])
            last = min(int(wanted[2]), total - 1) if wanted[2] else total - 1
            if first > last:
                self.send_error(416)
                return
            self.send_response(206)
            self.send_header("Content-Range", f"bytes {first}-{last}/{total}")
            data = data[first:last + 1]
        else:
            self.send_response(200)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        if self.path == "/sample.webm":
            self.send_header("Accept-Ranges", "bytes")
        if self.path == "/fixture.bin":
            self.send_header("Content-Disposition", f'attachment; filename="{self.server.file_name}"')
        self.end_headers()
        self.wfile.write(data)

    def log_message(self, *_args):
        pass


@contextmanager
def fixture(file_name, video):
    with ThreadingHTTPServer(("127.0.0.1", 0), Fixture) as server:
        server.file_name = file_name
        server.video = video
        thread = Thread(target=server.serve_forever, daemon=True)
        thread.start()
        try:
            yield server.server_port
        finally:
            server.shutdown()
            thread.join()


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--adb", default="adb")
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    parser.add_argument("--screenshot", type=Path)
    parser.add_argument("--video", type=Path)
    target = parser.add_mutually_exclusive_group()
    target.add_argument("--marble-android", action="store_true")
    target.add_argument("--cuttlefish", action="store_true")
    parser.add_argument("--adb-port", type=int, default=5037)
    args = parser.parse_args()
    is_emulator = re.fullmatch(r"emulator-\d+", args.serial)
    if not is_emulator and not args.marble_android and not args.cuttlefish:
        parser.error("Use an explicitly selected Android emulator")
    if args.marble_android and (is_emulator or not re.fullmatch(r"[a-zA-Z0-9_-]+", args.serial)):
        parser.error("Use the USB serial of a booted Marble Android")
    if args.cuttlefish and (args.serial != "127.0.0.1:6595" or args.adb_port != 15037):
        parser.error("Cuttlefish requires the private Skyward ADB socket")

    token = uuid4().hex[:10]
    file_name = f"skyward-webview-{token}.bin"
    remote = f"/data/local/tmp/skyward-webview-{token}.xml"
    downloaded = "/sdcard/Download/" + file_name
    video = args.video.read_bytes() if args.video else None

    def adb(*command, timeout=20):
        if args.cuttlefish:
            timeout = max(timeout, 75)
        return subprocess.check_output(
            [args.adb, "-P", str(args.adb_port), "-s", args.serial, *map(str, command)],
            timeout=timeout, stderr=subprocess.STDOUT,
        )

    def screen():
        adb("shell", "uiautomator", "dump", remote)
        return ElementTree.fromstring(adb("exec-out", "cat", remote))

    def wait_for_node(predicate, limit=45):
        until = time.monotonic() + (max(limit, 240) if args.cuttlefish else limit)
        while time.monotonic() < until:
            try:
                match = next((node for node in screen().iter("node") if predicate(node)), None)
                if match is not None:
                    return match
            except (subprocess.CalledProcessError, subprocess.TimeoutExpired, ElementTree.ParseError):
                pass
            time.sleep(1)
        raise RuntimeError("Expected WebView content did not appear")

    def tap(node):
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", node.attrib["bounds"]))
        adb("shell", "input", "tap", (x1 + x2) // 2, (y1 + y2) // 2)

    if args.marble_android:
        if (adb("shell", "getprop", "ro.product.device").strip() != b"marble"
                or adb("shell", "getprop", "sys.boot_completed").strip() != b"1"):
            raise RuntimeError("The selected target is not a booted Marble Android system")
    elif args.cuttlefish:
        if (adb("shell", "getprop", "ro.product.device").strip() != b"vsoc_arm64_only"
                or adb("shell", "getprop", "ro.boot.skyward_webview_guest").strip() != b"1"
                or adb("shell", "getprop", "sys.boot_completed").strip() != b"1"
                or b"package:/product/app/WebViewGoogle64/" not in
                adb("shell", "pm", "path", "com.google.android.webview")):
            raise RuntimeError("The selected target is not the product WebView guest")
    elif adb("shell", "getprop", "ro.kernel.qemu").strip() != b"1":
        raise RuntimeError("The selected target did not identify itself as an emulator")
    if adb("shell", f"pm path {PACKAGE}; true").strip().startswith(b"package:"):
        raise RuntimeError("Test package already exists; refusing to overwrite an installed app")
    if args.cuttlefish:
        adb("install", "--no-streaming", args.apk.resolve(), timeout=240)
    else:
        adb("install", args.apk.resolve(), timeout=35)
    print("Installed browser test app")
    try:
        run_smoke(adb, wait_for_node, tap, args, file_name, video, downloaded)
    finally:
        adb("shell", "rm", "-f", remote, downloaded)
        adb("uninstall", PACKAGE)


def run_smoke(adb, wait_for_node, tap, args, file_name, video, downloaded):
    with fixture(file_name, video) as port:
        connection = f"tcp:{port}"
        adb("reverse", connection, connection)
        try:
            adb("shell", "am", "start", "-W", "-n", f"{PACKAGE}/.BrowserActivity",
                "-d", f"http://127.0.0.1:{port}/", timeout=180 if args.cuttlefish else 20)
            wait_for_node(lambda n: "SKYWARD WEBVIEW JS OK" in str(n.attrib))
            print("PASS Android WebView rendered the page and executed JavaScript")
            log = adb("logcat", "-d", "-b", "main", "-s", f"{PROVIDER_LOG}:I").decode(errors="replace")
            providers = [line for line in log.splitlines() if "provider=" in line]
            if not providers:
                service = adb("shell", "dumpsys", "webviewupdate").decode(errors="replace")
                providers = [line.strip() for line in service.splitlines() if "Current WebView package" in line]
            print(providers[-1] if providers else "Provider package details were unavailable")
            if video:
                tap(wait_for_node(lambda n: n.attrib.get("text") == "Play fixture video"))
                wait_for_node(lambda n: "SKYWARD VIDEO FRAME OK" in str(n.attrib))
                print("PASS Android WebView presented a muted video frame")
            if args.screenshot:
                image = adb("exec-out", "screencap", "-p")
                if not image.startswith(b"\x89PNG\r\n\x1a\n"):
                    raise RuntimeError("Emulator did not return a PNG screenshot")
                args.screenshot.write_bytes(image)
            tap(wait_for_node(lambda n: "Backup fixture" in str(n.attrib)))
            tap(wait_for_node(lambda n: n.attrib.get("resource-id") == "android:id/button1"))
            for _ in range(60 if args.cuttlefish else 20):
                try:
                    data = adb("exec-out", "cat", downloaded)
                except subprocess.CalledProcessError:
                    data = b""
                if data == FILE:
                    print("PASS downloaded file exactly matches fixture")
                    break
                time.sleep(1)
            else:
                raise RuntimeError("Android DownloadManager did not finish the fixture download")
        finally:
            adb("reverse", "--remove", connection)


if __name__ == "__main__":
    main()
