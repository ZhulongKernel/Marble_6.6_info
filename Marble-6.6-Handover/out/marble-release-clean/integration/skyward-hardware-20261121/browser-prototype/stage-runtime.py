#!/usr/bin/env python3
"""Collect the ARM64 shared libraries and data used by the Skyward browser."""
import argparse
from collections import deque
from pathlib import Path
import re
import shutil
import stat
import subprocess

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("root", type=Path)
parser.add_argument("stage", type=Path)
args = parser.parse_args()
root = args.root.resolve(strict=True)
stage = args.stage.resolve()
stage.mkdir(mode=0o755, parents=True, exist_ok=False)

multiarch = "usr/lib/aarch64-linux-gnu"
interpreter = "lib/ld-linux-aarch64.so.1"
library_paths = (multiarch, "usr/lib", "lib/aarch64-linux-gnu", "lib")
queue = deque()
seen = set()


def copy(path, dest=None, scan=True):
    relative = Path(path)
    destination = stage / (dest or relative)
    source = (root / relative).resolve(strict=True)
    if not source.is_relative_to(root) or not source.is_file():
        raise ValueError(f"Invalid runtime input {relative}")
    if destination.exists():
        return
    destination.parent.mkdir(exist_ok=True, parents=True)
    shutil.copyfile(source, destination)
    destination.chmod(stat.S_IMODE(source.stat().st_mode) & 0o775)
    if scan:
        with source.open("rb") as fd:
            if fd.read(4) == b"\x7fELF":
                queue.append(source)


def tree(relative, excludes=()):
    for path in sorted((root / relative).rglob("*")):
        if path.is_file() and path.resolve().is_relative_to(root) and not any(
            excluded in path.relative_to(root).parts for excluded in excludes
        ):
            copy(path.relative_to(root))


for program in (
    "python3.14", "phoc", "squeekboard", "dbus-run-session", "dbus-daemon",
    "setpriv", "dash", "seq", "sleep", "cat", "touch", "timeout",
):
    copy(f"usr/bin/{program}")
copy("usr/bin/dash", "bin/sh")
(stage / "usr/bin/python3").symlink_to("python3.14")
copy(interpreter)

for library in (
    "libgtk-4.so.1", "libwebkitgtk-6.0.so.4",
    "libjavascriptcoregtk-6.0.so.1", "libgio-2.0.so.0", "libglib-2.0.so.0",
    "libgobject-2.0.so.0",
):
    copy(f"{multiarch}/{library}")

for component in (
    "WebKitWebProcess", "WebKitNetworkProcess", "WebKitGPUProcess",
):
    copy(f"{multiarch}/webkitgtk-6.0/{component}")
tree(f"{multiarch}/webkitgtk-6.0/injected-bundle")
copy(f"{multiarch}/libEGL_mesa.so.0")
copy(f"{multiarch}/dri/swrast_dri.so")
tree("usr/share/glvnd/egl_vendor.d")
copy(f"{multiarch}/gstreamer1.0/gstreamer-1.0/gst-plugin-scanner")

plugins = (
    "app", "coreelements", "playback", "typefindfunctions", "autodetect", "vpx",
    "matroska", "isomp4", "videoconvertscale", "videotestsrc", "soup",
    "opus", "audioconvert", "audioresample", "audioparsers", "volume",
)
for plugin in plugins:
    copy(f"{multiarch}/gstreamer-1.0/libgst{plugin}.so")
copy(f"{multiarch}/gio/modules/libgiognutls.so")
tree("usr/lib/python3.14", ("__pycache__", "test", "tests", "ensurepip", "tkinter", "idlelib"))
tree("usr/share/fontconfig")
tree("usr/share/X11/xkb")
tree("usr/share/dbus-1")
tree("usr/share/squeekboard")
tree("usr/share/phoc")
tree("usr/share/fonts/truetype/dejavu")
tree("usr/share/fonts/truetype/liberation")
for font in (root / "usr/share/fonts/opentype/noto").glob("NotoSansCJK-Regular.ttc"):
    copy(font.relative_to(root), scan=False)
tree("etc/fonts")
copy("etc/ssl/certs/ca-certificates.crt", scan=False)
copy("usr/share/glib-2.0/schemas/gschemas.compiled", scan=False)
copy("usr/share/mime/mime.cache", scan=False)
for notice in (root / "usr/share/doc").glob("*/copyright"):
    if notice.is_file() and notice.resolve().is_relative_to(root):
        copy(notice.relative_to(root), scan=False)

while queue:
    lib = queue.popleft()
    if lib in seen:
        continue
    seen.add(lib)
    dynamic = subprocess.check_output(["readelf", "-d", lib], text=True)
    for name in re.findall(r"\(NEEDED\).*\[([^]]+)\]", dynamic):
        if (stage / multiarch / name).exists() or name == Path(interpreter).name:
            continue
        matches = [f"{p}/{name}" for p in library_paths if (root / p / name).is_file()]
        if not matches:
            raise ValueError(f"Missing {name}, needed by {lib.relative_to(root)}")
        copy(matches[0], f"{multiarch}/{name}")

for folder in ("dev", "proc", "sys", "run", "tmp", "var/tmp", "downloads", "opt/skyward", "mnt"):
    (stage / folder).mkdir(parents=True, exist_ok=True)
for name, content in {
    "hosts": "127.0.0.1 localhost\n::1 localhost\n",
    "nsswitch.conf": "passwd: files\ngroup: files\nhosts: files dns\n",
    "passwd": "root:x:0:0:root:/root:/bin/sh\ntest:x:1000:1000:Offline test:/tmp:/bin/sh\nweb:x:29999:29999:Web:/tmp:/bin/sh\n",
    "group": "root:x:0:\ntest:x:1000:\nweb:x:29999:\n",
    "resolv.conf": "",
}.items():
    (stage / "etc" / name).write_text(content)
shutil.copyfile(Path(__file__).with_name("skyward_browser.py"), stage / "opt/skyward/skyward_browser.py")
print(f"Collected {len(seen)} ELF files")
