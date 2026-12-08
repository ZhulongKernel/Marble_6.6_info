"""Drive the packaged ARM64 bilingual menu with real uinput/evdev events."""
import fcntl
import json
import os
from pathlib import Path
import select
import struct
import subprocess
import sys
import tempfile
import time

def ioctl_code(direction, command, size):
    return direction << 30 | size << 16 | ord("U") << 8 | command

def add_key(directory, name, code):
    fd = os.open("/dev/uinput", os.O_WRONLY | os.O_NONBLOCK)
    fcntl.ioctl(fd, ioctl_code(1, 100, 4), 1)
    fcntl.ioctl(fd, ioctl_code(1, 101, 4), code)
    description = struct.pack("=HHHH80sI", 6, 1, code, 1, f"Marble {name} fixture".encode(), 0)
    fcntl.ioctl(fd, ioctl_code(1, 3, len(description)), description)
    fcntl.ioctl(fd, ioctl_code(0, 1, 0))
    sysname = bytearray(80)
    fcntl.ioctl(fd, ioctl_code(2, 44, len(sysname)), sysname, True)
    node = Path("/sys/devices/virtual/input") / sysname.split(b"\0")[0].decode()
    deadline = time.monotonic() + 3
    while not (matches := list(node.glob("event*/dev"))):
        assert time.monotonic() < deadline
        time.sleep(0.01)
    item, = matches
    major, minor = map(int, item.read_text().strip().split(":"))
    os.mknod(directory / item.parent.name, 0o20600, os.makedev(major, minor))
    return fd, code

def emit(device, *values):
    fd, code = device
    for value in values:
        os.write(fd, struct.pack("=qqHHi", 0, 0, 1, code, value) +
                 struct.pack("=qqHHi", 0, 0, 0, 0, 0))

def wait_for(fd, needle):
    marker = needle.encode()
    output = b""
    deadline = time.monotonic() + 4
    while marker not in output:
        timeout = max(0, deadline - time.monotonic())
        assert select.select([fd], [], [], timeout)[0], (needle, output)
        data = os.read(fd, 4096)
        assert data, (needle, output)
        output += data
    return output.decode()

binary = Path(sys.argv[1]).resolve()
result = {}
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-volume-evdev-") as temp:
    directory = Path(temp)
    devices = {name: add_key(directory, name, code) for name, code in (("up", 115), ("down", 114), ("power", 116))}
    try:
        cases = [
            ("内核 / Kernel", "裸 GKI / Bare GKI", "SukiSU Nova", "up"),
            ("内核 / Kernel", "裸 GKI / Bare GKI", "SukiSU Nova", "down"),
            ("备份 / Backup", "备份并继续 / Back up and continue", "跳过备份并继续 / Skip backup and continue", "up"),
            ("备份 / Backup", "备份并继续 / Back up and continue", "跳过备份并继续 / Skip backup and continue", "down"),
            ("刷入 / Flash", "确认刷入 / Flash", "取消刷入 / Cancel", "up"),
            ("刷入 / Flash", "确认刷入 / Flash", "取消刷入 / Cancel", "down"),
        ]
        for title, up, down, choice in cases:
            # A key already held before the new prompt must not select when it is released.
            stale = devices["down" if choice == "up" else "up"]
            emit(stale, 1)
            read, write = os.pipe()
            proc = subprocess.Popen(["qemu-aarch64", binary, "volume", str(write), directory, title, up, down],
                                    stdout=subprocess.PIPE, pass_fds=(write,))
            os.close(write)
            try:
                shown = wait_for(read, "timeout after 90 seconds.")
                assert f"ui_print {title}" in shown
                assert f"音量上 / Volume Up: {up}" in shown and f"音量下 / Volume Down: {down}" in shown
                emit(devices["power"], 1, 2, 0)
                emit(stale, 2, 0)
                assert not select.select([read], [], [], 0.10)[0] and proc.poll() is None
                emit(devices[choice], 1, 2)
                assert not select.select([read], [], [], 0.10)[0] and proc.poll() is None
                emit(devices[choice], 0)
                expected = up if choice == "up" else down
                wait_for(read, f"已选择 / Selected: {expected}")
                output, _ = proc.communicate(timeout=3)
                assert proc.returncode == 0 and output == f"{choice}\n".encode()
                result[f"{title} ({choice})"] = expected
            finally:
                os.close(read)
                if proc.poll() is None:
                    proc.kill()
                    proc.wait()
    finally:
        for fd, _ in devices.values():
            os.close(fd)
print(json.dumps({"cases": result, "power_key_ignored": True, "held_and_repeat_events_ignored": True},
                 ensure_ascii=False, indent=2))

