"""Compare the offline r21 ramdisk with the previously accepted r20."""
from pathlib import Path
import sys

delivery = Path(__file__).resolve().parent
sys.path.insert(0, str(delivery.parents[2] / "final-kernel-pipeline"))
from image_layout import boot_parts, parse_cpio, raw_cpio

previous = delivery.parent / "marble-ota-r20/recovery-skyward-marble-6.6-ota-r20-AOSP-CHAIN-OFFLINE.img"
current = delivery / "recovery-skyward-marble-6.6-logs-r21-OFFLINE.img"
assert previous.stat().st_size == current.stat().st_size == 104857600
old, new = (boot_parts(path.read_bytes()) for path in (previous, current))
assert old[0][:12] == new[0][:12] and old[0][16:] == new[0][16:] and old[1] == new[1]
before, after = (parse_cpio(raw_cpio(parts[2])) for parts in (old, new))
assert before.keys() == after.keys()
changed = [name for name in before if before[name][1] != after[name][1]]
assert changed == ["system/bin/recovery"], changed
for name in before:
    # c_ino and c_filesize can change when the archive is repacked.
    a, b = before[name][0], after[name][0]
    assert a[1:6] == b[1:6] and a[7:] == b[7:], name
binary = after[changed[0]][1]
for filename in (b"skyward-recovery.log", b"skyward-update-engine.log"):
    assert b"/dev/" + filename in binary and b"/tmp/" + filename not in binary
print("r20 -> r21: only system/bin/recovery changed; both live logs moved to /dev")
