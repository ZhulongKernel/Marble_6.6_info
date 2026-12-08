
"""Exercise the installer loop path adapter in an isolated Recovery-like /dev."""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

from stage import mounted

root = Path(sys.argv[1])
image = root / "sample.img"
expected = (root / "expected.txt").read_bytes()
tests = root / "mounts"
tests.mkdir(exist_ok=True)
assert not Path("/dev/loop0").exists()
assert Path("/dev/block/loop0").is_block_device()
original = hashlib.sha256(image.read_bytes()).digest()

with tempfile.TemporaryDirectory(dir=tests) as check:
    legacy = subprocess.run(["mount", "-t", "erofs", "-o", "loop,ro", image, check], capture_output=True)
    assert legacy.returncode != 0, "Old mount helper unexpectedly worked without /dev/loopN"
    print("Legacy BusyBox loop autodetection failed in the Android layout as expected.")

attached = None
with mounted(image, tests) as folder:
    assert (folder / "expected.txt").read_bytes() == expected
    mount_path = str(folder)
    candidates = [line.split() for line in Path("/proc/mounts").read_text().splitlines()]
    attached, = [record[0] for record in candidates if record[1] == mount_path]
    assert attached.startswith("/dev/block/loop"), attached
    flags, = [record[3].split(",") for record in candidates if record[1] == mount_path]
    assert {"ro", "nosuid", "nodev", "noexec"} <= set(flags), flags
print("Android-style read-only EROFS loop mount and content matched.")
assert hashlib.sha256(image.read_bytes()).digest() == original
assert attached not in [line.split()[0] for line in Path("/proc/mounts").read_text().splitlines()]
assert Path("/sys/class/block", Path(attached).name, "size").read_text().strip() == "0"

# Verify release even if the mounted-filesystem test raises.
try:
    with mounted(image, tests) as folder:
        assert (folder / "expected.txt").is_file()
        raise LookupError("Simulated inventory error")
except LookupError:
    pass
with mounted(image, tests) as folder:
    assert (folder / "expected.txt").read_bytes() == expected
assert not list(tests.iterdir())
print("Loop autoclear and failed-inventory cleanup passed.")

