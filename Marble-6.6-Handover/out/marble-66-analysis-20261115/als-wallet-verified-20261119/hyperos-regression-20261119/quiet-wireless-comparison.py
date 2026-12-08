"""Compare prior USB failures with a SHA-256 check over the already authorized TLS ADB."""
from datetime import datetime
import hashlib
import ipaddress
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile
import time

root = Path(sys.argv[1])
settings = json.loads((root / "wireless-adb-session.json").read_text(encoding="utf-8"))
endpoint = settings["endpoint"]
address, port = endpoint.rsplit(":", 1)
assert settings["transport"] == "android_wireless_debugging_tls" and settings["same_boot"]
assert ipaddress.IPv4Address(address).is_private and port.isdecimal()
adb = [shutil.which("adb.exe") or r"C:\adb\platform-tools\adb.exe", "-s", endpoint]


def execute(*args, timeout=35):
    return subprocess.run([*adb, *args], capture_output=True, check=True, timeout=timeout).stdout


if execute("get-state").strip() != b"device":
    raise RuntimeError("Wireless ADB is not authorized")
if execute("shell", "getprop", "ro.product.device").strip() != b"marble":
    raise RuntimeError("Unexpected handset")
before = execute("shell", "cat", "/proc/sys/kernel/random/boot_id").strip()
phone_path = execute("shell", "mktemp", "-d", "/data/local/tmp/marble-wifi-check.XXXXXX").decode().strip()
import re
if not re.fullmatch(r"/data/local/tmp/marble-wifi-check\.[A-Za-z0-9]{6}", phone_path):
    raise RuntimeError("unexpected temporary directory")

result = {"tested_at": datetime.now().astimezone().isoformat(), "transport": "wireless_debugging_tls",
          "rounds": [], "temporary_removed": False, "same_boot": False, "failure": None}
remote_file = f"{phone_path}/test.bin"
try:
    with tempfile.TemporaryDirectory(prefix="wifi-check-", dir=root) as tmp:
        source, copied = Path(tmp) / "source.bin", Path(tmp) / "copied.bin"
        volume = 32 << 20
        payload = os.urandom(volume)
        expected = hashlib.sha256(payload).hexdigest()
        source.write_bytes(payload)
        start = time.monotonic()
        execute("push", str(source), remote_file)
        pushed = time.monotonic() - start
        received_hash = execute("shell", f"sha256sum {shlex.quote(remote_file)}").split()[0].decode()
        start = time.monotonic()
        execute("pull", remote_file, str(copied))
        back = time.monotonic() - start
        with copied.open("rb") as file:
            copied_hash = hashlib.file_digest(file, "sha256").hexdigest()
        passed = copied.stat().st_size == volume and received_hash == copied_hash == expected
        result["rounds"].append({"bytes_each_direction": volume, "sha256_match": passed,
                                 "push_seconds": round(pushed, 3), "pull_seconds": round(back, 3)})
        if not passed:
            raise RuntimeError("Wireless ADB transfer did not match")
except Exception as failure:
    result["failure"] = type(failure).__name__
finally:
    try:
        p, name = shlex.quote(phone_path), shlex.quote(remote_file)
        execute("shell", f"rm -f {name} && rmdir {p} && test ! -e {p}")
        result["temporary_removed"] = True
        result["same_boot"] = before == execute("shell", "cat", "/proc/sys/kernel/random/boot_id").strip()
    except Exception as failure:
        if not result["failure"]:
            result["failure"] = type(failure).__name__

report = json.dumps(result, indent=2)
(root / "quiet-wireless-comparison.json").write_text(report + "\n", encoding="utf-8")
print(report)
if result["failure"] or not (result["same_boot"] and result["temporary_removed"]):
    sys.exit(1)

