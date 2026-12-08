#!/usr/bin/python3
"""Supply a valid, restricted SLIRP subnet for the disconnected CVD sandbox."""
import os
from pathlib import Path
import re
import sys

build = Path(__file__).resolve().parent.parent
qemu = build / "host/bin/x86_64-linux-gnu/qemu/qemu-system-aarch64"
arguments = sys.argv[1:]
for i, argument in enumerate(arguments):
    match = re.fullmatch(r"user,id=(hostnet[0-9]+),net=/255,host=,dns=127\.0\.0\.1", argument)
    if i and arguments[i - 1] == "-netdev" and match:
        index = int(match[1][7:])
        subnet = f"10.0.{2 + index}"
        arguments[i] = (
            f"user,id={match[1]},restrict=on,ipv6=off,net={subnet}.0/24,"
            f"host={subnet}.2,dns={subnet}.3"
        )
        print(f"Skyward offline SLIRP: {match[1]} {subnet}.0/24", file=sys.stderr, flush=True)
if os.environ.get("SKYWARD_CVD_MODE") == "product" and "-machine" in arguments:
    for image, name in (
        ("stock-product.img", "skyward-product"),
        ("framework-fixture.ext4", "skyward-fixture"),
    ):
        path = build / "lab-tools" / image
        assert path.is_file()
        arguments += [
            "-drive", f"file={path},format=raw,if=none,id={name},readonly=on",
            "-device", f"virtio-blk-pci,drive={name},serial={name}",
        ]
os.execv(qemu, [str(qemu), *arguments])
