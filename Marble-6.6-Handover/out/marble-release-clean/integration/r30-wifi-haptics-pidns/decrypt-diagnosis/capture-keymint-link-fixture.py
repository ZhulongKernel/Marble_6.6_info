"""Collect only executable and ELF dependencies needed for an offline linker replay."""
import io
from pathlib import Path
import re
import subprocess
import sys
import tarfile

adb = ["/mnt/c/adb/platform-tools/adb.exe", "-s", sys.argv[1]]
root = Path(sys.argv[2]).resolve()
assert root.is_dir() and not any(root.iterdir())
services = [
    "vendor/bin/hw/android.hardware.security.keymint-service-qti",
    "vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti",
    "vendor/bin/ssgtzd",
    "system/bin/linker64",
    "apex/com.android.runtime/bin/linker64",
]
library_dirs = [
    f"{partition}/lib64{suffix}"
    for partition in ("odm", "vendor")
    for suffix in ("", "/hw", "/egl", "/vndk", "/vndk-sp")
] + [
    "system/lib64", "mnt/system/system/lib64", "mnt/system_ext/lib64",
    "apex/com.android.runtime/lib64/bionic", "apex/com.android.vndk.v32/lib64",
]

subprocess.run(adb + ["get-state"], check=True, stdout=subprocess.DEVNULL)
find = "find " + " ".join("/" + name for name in library_dirs)
find += " -maxdepth 1 -name '*.so' 2>/dev/null || true"
listed = subprocess.check_output(adb + ["shell", find], text=True)
by_name = {}
for filename in listed.splitlines():
    name = filename.removeprefix("/")
    path = Path(name)
    if str(path.parent) in library_dirs and re.fullmatch(r"[a-zA-Z0-9_@.+-]+\.so", path.name):
        by_name.setdefault(path.name, set()).add(name)

def transfer(paths):
    payload = subprocess.check_output(adb + ["exec-out", "toybox", "tar", "-chf", "-", "-C", "/", *paths])
    with tarfile.open(fileobj=io.BytesIO(payload)) as archive:
        assert {member.name for member in archive} == set(paths)
        for member in archive:
            assert member.isreg()
            output = root / member.name
            output.parent.mkdir(parents=True, exist_ok=True)
            with archive.extractfile(member) as source:
                output.write_bytes(source.read())
            output.chmod(0o755)

seen = set()
pending = set(services) | by_name.get("libc++.so", set())
while pending:
    entries = sorted(pending)
    pending.clear()
    for start in range(0, len(entries), 32):
        transfer(entries[start:start + 32])
    seen.update(entries)
    for name in entries:
        dynamic = subprocess.check_output(["readelf", "-dW", str(root / name)], text=True)
        for dependency in re.findall(r"\(NEEDED\).*?\[([^]]+)\]", dynamic):
            pending.update(by_name.get(dependency, ()))
    pending.difference_update(seen)
    print(f"Collected {len(seen)} ELF files, {len(pending)} pending", flush=True)

config = root / "linkerconfig/ld.config.txt"
config.parent.mkdir()
config.write_bytes(subprocess.check_output(adb + ["exec-out", "cat", "/linkerconfig/ld.config.txt"]))
