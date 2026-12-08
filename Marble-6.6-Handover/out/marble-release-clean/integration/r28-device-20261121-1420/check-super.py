import hashlib
import json
import pathlib
import struct
import subprocess
import sys
import zipfile

work, package = map(pathlib.Path, sys.argv[1:])
adb = [r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]
super_path = "/dev/block/by-name/super"
expected = dict((name, (int(size), sha)) for name, size, sha in (line.split() for line in (work / "staged-targets.txt").read_text().splitlines()))

def read_block(path, bs, skip, count):
    return subprocess.check_output(adb + ["exec-out", f"dd if={path} bs={bs} skip={skip} count={count} 2>/dev/null"], timeout=100)

def checked_hash(blob, begin, end):
    return hashlib.sha256(blob[:begin] + bytes(end - begin) + blob[end:]).digest() == blob[begin:end]

def require(match, message):
    if not match:
        raise ValueError(message)

slot = subprocess.check_output(adb + ["shell", "getprop", "ro.boot.slot_suffix"], timeout=8).decode().strip()
require(slot == "_a", f"Unexpected slot {slot}")
meta = read_block(super_path, 4096, 0, 1024)
geometry = meta[4096:8192]
magic, size, digest, slot_size, slots, alignment = struct.unpack_from("<II32sIII", geometry)
require(magic == 0x616C4467 and size == 52 and checked_hash(geometry[:size], 8, 40), "Invalid super geometry")
require(0 < slots <= 4 and 0 < slot_size <= 1024**2, "Unexpected super layout")
header_offset = 12288

def partition_at(offset):
    blob = meta[offset:offset + slot_size]
    require(len(blob) >= 128, "Missing super header")
    magic, major, minor, header_size = struct.unpack_from("<IHHI", blob)
    require(magic == 0x414C5030 and major == 10 and 128 <= header_size <= 256, "Invalid super header")
    require(checked_hash(blob[:header_size], 12, 44), "Invalid super header checksum")
    size = struct.unpack_from("<I", blob, 44)[0]
    tables = blob[header_size:header_size + size]
    require(len(tables) == size and hashlib.sha256(tables).digest() == blob[48:80], "Invalid super tables checksum")

    def rows(index, fmt):
        offset, count, width = struct.unpack_from("<III", blob, 80 + 12 * index)
        require(struct.calcsize(fmt) <= width and offset + count * width <= size, "Invalid super table layout")
        return [struct.unpack_from(fmt, tables, offset + idx * width) for idx in range(count)]

    partitions = rows(0, "<36sIIII")
    extents = rows(1, "<QIQI")
    devices = rows(3, "<QIIQ36sI")
    matches = [row for row in partitions if row[0].split(b"\0")[0] == b"vendor_dlkm_a"]
    require(len(matches) == 1, "vendor_dlkm_a not unique")
    _, _, first, count, _ = matches[0]
    require(0 < count and first + count <= len(extents), "Invalid partition extents")
    result = []
    for sectors, kind, start, source in extents[first:first + count]:
        require(kind == 0 and source == 0 and len(devices) == 1, "Unsupported super extents")
        first_sector, _, _, dev_size, dev_name, _ = devices[source]
        require(dev_name.split(b"\0")[0] == b"super" and first_sector <= start and (start + sectors) * 512 <= dev_size, "Invalid super extent range")
        result.append((start, sectors))
    return result

extents = partition_at(header_offset)
require(extents == partition_at(header_offset + slots * slot_size), "Primary and backup active super metadata differ")
sha = hashlib.sha256()
for start, sectors in extents:
    unit = 8 if start % 8 == 0 and sectors % 8 == 0 else 1
    chunk = read_block(super_path, 512 * unit, start // unit, sectors // unit)
    require(len(chunk) == sectors * 512, "Incomplete super extent read")
    sha.update(chunk)
    del chunk
actual_dlkm = (sum(length * 512 for _, length in extents), sha.hexdigest())
require(actual_dlkm == expected["vendor_dlkm"], f"Driver readback mismatch {actual_dlkm}")
print("vendor_dlkm_a", *actual_dlkm, "matches staging", flush=True)
print("super extents", extents, flush=True)
boot_path = "/dev/block/by-name/boot_a"
with zipfile.ZipFile(package) as source:
    kernel = source.read("kernels/nova")
    config = json.loads(source.read("profile.json"))
boot_head = read_block(boot_path, 4096, 0, 1)
require(boot_head.startswith(b"ANDROID!") and struct.unpack_from("<I", boot_head, 40)[0] == 4, "Unexpected boot header")
require(struct.unpack_from("<I", boot_head, 8)[0] == len(kernel), "Kernel length mismatch")
boot_kernel = read_block(boot_path, 4096, 1, (len(kernel) + 4095) // 4096)
require(boot_kernel[:len(kernel)] == kernel, "Nova kernel does not match the package")
print("boot_a Nova kernel SHA-256", hashlib.sha256(kernel).hexdigest(), flush=True)
def table(file):
    values = {}
    for line in (work / file).read_text(encoding="utf-8-sig").splitlines():
        fields = line.split()
        if len(fields) == 3:
            name, size, digest = fields
            values[name] = (int(size), digest)
    return values
live = table("after.tsv")
live["vendor_dlkm"] = actual_dlkm
before = table("preflight-partitions.tsv")
require(set(live) == set(before) == {"boot", "vendor_dlkm", "recovery", "vbmeta", "vendor", "vendor_boot", "dtbo"}, "Incomplete live comparison")
require(all(live[name] == target for name, target in expected.items()), "Staged image hash mismatch")
require(live["recovery"][1] == config["recovery_sha256"], "Recovery does not match package")
require(all(live[name] == before[name] for name in ("vendor", "vendor_boot", "dtbo", "vbmeta")), "An untouched partition differs")
require(live["vendor_dlkm"][0] == before["vendor_dlkm"][0], "Driver partition resized")
result = {"slot": slot, "boot": "Nova", "new_recovery_matches": True, "before": before, "after": live, "staged": expected, "backup": None, "backup_note": "Only pre-existing archives were listed in read-only shared storage."}
(work / "verified.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
print("PASS seven partition hashes, matching staged images, Nova, and unchanged slot", flush=True)


