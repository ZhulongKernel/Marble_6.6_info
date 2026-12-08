"""Inject real Linux evdev events through WSL uinput to the ARM64 menu."""
import fcntl
import json
import os
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import time


def ioc(mode, group, command, size):
    return mode << 30 | size << 16 | ord(group) << 8 | command


def initialise(stack):
    keys = {"up": 115, "down": 114, "power": 116}
    devices = {}
    directory = Path(stack)
    for name, code in keys.items():  # Marble reports these on three different nodes.
        fd = os.open("/dev/uinput", os.O_WRONLY | os.O_NONBLOCK)
        devices[name] = (fd, code)
        fcntl.ioctl(fd, ioc(1, "U", 100, 4), 1)
        fcntl.ioctl(fd, ioc(1, "U", 101, 4), code)
        desc = struct.pack("=HHHH80sI", 6, 1, code, 1, f"Marble {name} fixture".encode(), 0)
        fcntl.ioctl(fd, ioc(1, "U", 3, len(desc)), desc)
        fcntl.ioctl(fd, ioc(0, "U", 1, 0))
        sysname = bytearray(80)
        fcntl.ioctl(fd, ioc(2, "U", 44, len(sysname)), sysname, True)
        path = Path("/sys/devices/virtual/input") / sysname.split(b"\0")[0].decode()
        deadline = time.monotonic() + 3
        while not (nodes := list(path.glob("event*/dev"))):
            assert time.monotonic() < deadline, path
            time.sleep(0.01)
        node, = nodes
        major, minor = map(int, node.read_text().strip().split(":"))
        os.mknod(directory / node.parent.name, 0o20600, os.makedev(major, minor))
    return devices


def emit(device, *values):
    fd, code = device
    for value in values:
        os.write(fd, struct.pack("=qqHHi", 0, 0, 1, code, value) +
                 struct.pack("=qqHHi", 0, 0, 0, 0, 0))


binary = Path(sys.argv[1]).resolve()
case_results = {}
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-keys-") as temp:
    devices = initialise(temp)
    try:
        for events, expected in ((["down"], 1), (["up"], 2), (["down", "up"], 0), (["down", "down", "up"], 1)):
            read, write = os.pipe()
            command = ["qemu-aarch64", str(binary), "keys", str(write), temp, "Cancel", "Rootless", "Nova"]
            with subprocess.Popen(command, stdout=subprocess.PIPE, pass_fds=(write,)) as proc:
                os.close(write)
                with os.fdopen(read, "rb") as ui:
                    assert ui.readline() == b"ui_print Selected: Cancel\n"
                    assert ui.readline() == b"ui_print\n"
                    choices = [b"Cancel", b"Rootless", b"Nova"]
                    index = 0
                    for key in events:
                        emit(devices[key], 1, 2, 0)
                        index = (index + (1 if key == "down" else -1)) % len(choices)
                        assert ui.readline() == b"ui_print Selected: " + choices[index] + b"\n"
                        assert ui.readline() == b"ui_print\n"
                    emit(devices["power"], 1, 0)
                    assert proc.communicate(timeout=3)[0] == f"{expected}\n".encode()
                    assert proc.returncode == 0
                    case_results[" ".join(events + ["power"])] = choices[expected].decode()
    finally:
        for fd, _ in devices.values():
            os.close(fd)
print(json.dumps({"status": "PASS", "input": "WSL uinput / evdev", "menu_executable": "ARM64 qemu",
                  "cases": case_results, "physical_marble": False}, indent=2))
