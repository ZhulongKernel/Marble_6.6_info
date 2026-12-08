"""Independently verify the manual r31 Nova installation and restore ZIP."""
import hashlib
import json
import math
from pathlib import Path
import re
import shlex
import struct
import subprocess

HERE = Path(__file__).resolve().parent
OUT = HERE / "device-install"
ADB = [r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]
PARTS = ("vendor_dlkm", "vendor", "boot", "vendor_boot", "recovery", "vbmeta", "dtbo")
WRITES = {"vendor_dlkm", "vendor_boot", "boot", "recovery", "vbmeta"}
BACKUP_DIR = "/data/media/0/MarbleKernelBackups"
BACKUP_NAME = re.compile(r"Marble-restore-[A-Za-z0-9_.-]+\.zip")
SHA = re.compile(r"[0-9a-f]{64}")
SUPER = "/dev/block/by-name/super"
DLKM_RAW = OUT / "vendor-dlkm-readback.tmp"


def shell(command, timeout=45):
    result = subprocess.run([*ADB, "shell", "-T", command], check=True, capture_output=True,
                            timeout=timeout)
    return result.stdout.decode("utf-8").replace("\r", "")


def need(condition, message):
    if not condition:
        raise RuntimeError(message)


def dlkm_extents():
    data = subprocess.check_output([*ADB, "exec-out",
                                    f"dd if={SUPER} bs=4096 count=128 2>/dev/null"], timeout=15)
    need(len(data) == 524288, "Incomplete super metadata read")
    geometry = data[4096:4148]
    need(geometry[:8] == bytes.fromhex("67446c6134000000"), "Unsupported super geometry")
    need(hashlib.sha256(geometry[:8] + bytes(32) + geometry[40:]).digest() == geometry[8:40],
         "Invalid super geometry checksum")
    need(data[8192:8244] == geometry, "Super geometry copies differ")
    maximum, slots, block_size = struct.unpack_from("<III", geometry, 40)
    need(1 <= slots <= 3 and block_size == 4096 and 0 < maximum <= 65536, "Unexpected super geometry")
    primary = 12288
    backup = primary + slots * maximum
    need(data[primary:primary + maximum] == data[backup:backup + maximum],
         "Slot A super metadata copies differ")
    metadata = data[primary:primary + maximum]
    magic, major, _, header_size = struct.unpack_from("<IHHI", metadata)
    need(magic == 0x414C5030 and major == 10 and 128 <= header_size <= 256,
         "Unsupported super metadata header")
    header = metadata[:header_size]
    need(hashlib.sha256(header[:12] + bytes(32) + header[44:]).digest() == header[12:44],
         "Invalid super header checksum")
    table_size, = struct.unpack_from("<I", header, 44)
    tables = metadata[header_size:header_size + table_size]
    need(len(tables) == table_size and hashlib.sha256(tables).digest() == header[48:80],
         "Invalid super partition table checksum")
    partitions, extents, devices = (struct.unpack_from("<III", header, off) for off in (80, 92, 116))
    offsets = []
    for name, table, entry_size in (("partitions", partitions, 52), ("extents", extents, 24),
                                    ("devices", devices, 64)):
        offset, count, size = table
        need(size == entry_size and offset + count * size <= table_size, f"Invalid {name} descriptor")
        offsets.append([offset + i * size for i in range(count)])
    need(len(offsets[2]) == 1, "Expected a single super block device")
    first_sector, _, _, capacity, name, _ = struct.unpack_from("<QIIQ36sI", tables, offsets[2][0])
    need(name.rstrip(bytes(1)) == b"super" and capacity == int(shell(f"blockdev --getsize64 {SUPER}")),
         "Super block device identity mismatch")
    for offset in offsets[0]:
        name, _, first, count, _ = struct.unpack_from("<36sIIII", tables, offset)
        if name.rstrip(bytes(1)) == b"vendor_dlkm_a":
            need(count > 0 and first + count <= len(offsets[1]), "Invalid vendor_dlkm_a extent list")
            ranges = []
            for record in offsets[1][first:first + count]:
                sectors, kind, start, device = struct.unpack_from("<QIQI", tables, record)
                need(kind == device == 0 and sectors > 0 and first_sector <= start
                     and (start + sectors) * 512 <= capacity, "Invalid vendor_dlkm_a extent")
                ranges.append((start * 512, sectors * 512))
            ordered = sorted(ranges)
            need(all(start + size <= following for (start, size), (following, _) in
                     zip(ordered, ordered[1:])), "Overlapping vendor_dlkm_a extents")
            (OUT / "readback-super-extents.json").write_text(json.dumps(ranges) + "\n")
            return ranges
    raise RuntimeError("vendor_dlkm_a is missing from super metadata")


def read_dlkm():
    ranges = dlkm_extents()
    expected = sum(size for _, size in ranges)
    script = ["set -eu"]
    for start, size in ranges:
        block = math.gcd(start, size, 1024 * 1024)
        script.append(f"dd if={SUPER} bs={block} skip={start // block} count={size // block} 2>/dev/null")
    with DLKM_RAW.open("wb") as output:
        subprocess.run([*ADB, "exec-out", "; ".join(script)], stdout=output, check=True, timeout=120)
    need(DLKM_RAW.stat().st_size == expected, "Incomplete vendor_dlkm_a read")
    with DLKM_RAW.open("rb") as image:
        digest = hashlib.file_digest(image, "sha256").hexdigest()
    return f"{expected} {digest}  /dev/block/mapper/vendor_dlkm_a\n"


def collect_partitions():
    command = r'''set -eu
[ "$(id -u)" = 0 ]
[ "$(getprop ro.product.device)" = marble ]
[ "$(getprop ro.boot.slot_suffix)" = _a ]
[ "$(getprop init.svc.recovery)" = running ]
printf 'boot_id='; cat /proc/sys/kernel/random/boot_id
printf 'slot='; getprop ro.boot.slot_suffix
for p in vendor boot vendor_boot recovery vbmeta dtbo; do
    case "$p" in vendor) path=/dev/block/mapper/"$p"_a ;; *) path=/dev/block/by-name/"$p"_a ;; esac
    [ -b "$path" ]
    printf '%s ' "$(blockdev --getsize64 "$path")"
    sha256sum "$path"
done'''
    output = shell(command, timeout=120) + read_dlkm()
    (OUT / "after-partitions.txt").write_text(output)
    return output


def parse_partitions(text):
    values = {}
    for line in text.splitlines():
        if match := re.fullmatch(r"(\d+) ([0-9a-f]{64})\s+/dev/block/(?:mapper|by-name)/(\w+)_a", line):
            size, sha, name = match.groups()
            values[name] = {"bytes": int(size), "sha256": sha}
    need(set(values) == set(PARTS), "Partition hash set is incomplete")
    return values


def verify_backup(before, after):
    names = [Path(line).name for line in shell(
        f"find '{BACKUP_DIR}' -maxdepth 1 -type f -name 'Marble-restore-*.zip' -print").splitlines()]
    existing = set(BACKUP_NAME.findall((OUT / "before-backups.txt").read_text(encoding="utf-8-sig")))
    candidates = sorted(set(names) - existing)
    samples = (OUT / "samples.log").read_text(encoding="utf-8")
    stages = re.findall(r"^TARGETS /(?:tmp|dev)/(marble-install\.[A-Za-z0-9]+)$", samples, re.M)
    if stages:
        candidates = [name for name in candidates if name.endswith("-" + stages[-1] + ".zip")]
    need(len(candidates) == 1 and BACKUP_NAME.fullmatch(candidates[0]), "Could not identify this installation's restore ZIP")
    path = f"{BACKUP_DIR}/{candidates[0]}"
    quoted = shlex.quote(path)
    info = shell(f"stat -c '%a %u %g %s' {quoted}").split()
    need(len(info) == 4 and info[0] == "644", "Unexpected restore ZIP permissions")
    command = f"unzip -p {quoted}"
    manifest = shell(f"{command} restore.txt")
    (OUT / "restore-manifest.txt").write_text(manifest)
    header, *rows = manifest.splitlines()
    need(header == "MARBLE-DYNAMIC-RESTORE-1 <DEVICE_SERIAL_1> _a", "Restore manifest device/slot mismatch")
    prior = {}
    for row in rows:
        name, old_size, new_size, sha = row.split()
        need(name not in prior and name in before, f"Unexpected restore record: {name}")
        need(before[name] == {"bytes": int(old_size), "sha256": sha}, f"Backup original differs for {name}")
        need(after[name]["bytes"] == int(new_size), f"Backup target size differs for {name}")
        prior[name] = sha
    need(set(prior) == set(PARTS), "Restore manifest does not cover the seven installer partitions")
    sizes = {m[2]: int(m[1]) for m in re.finditer(
        r"^\s*(\d+)\s+[^\n]*?\s+images/(\w+)\.img\s*$", shell(f"unzip -l {quoted}"), re.M)}
    need(sizes == {key: row["bytes"] for key, row in before.items()}, "Backup ZIP member sizes differ")
    for name, sha in prior.items():
        output = shell(f"set -o pipefail; {command} images/{name}.img | sha256sum", timeout=120).split()
        need(output and output[0] == sha, f"Restore ZIP data readback failed: {name}")
        print("verified original in restore ZIP:", name, flush=True)
    digest = shell(f"sha256sum {quoted}", timeout=120).split()[0]
    need(SHA.fullmatch(digest), "Could not hash the complete restore ZIP")
    return {"path": path, "bytes": int(info[3]), "permissions": info[0], "sha256": digest,
            "verified_original_partitions": sorted(prior)}


def main():
    before = parse_partitions((OUT / "before-partitions.txt").read_text(encoding="utf-8-sig"))
    output = collect_partitions()
    after = parse_partitions(output)
    summary = {"slot": "_a", "boot_id": output.splitlines()[0].split("=", 1)[1],
               "partitions": after, "changed_partitions": [p for p in PARTS if before[p] != after[p]]}
    (OUT / "partition-readback.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(output, end="", flush=True)
    target = OUT / "staged-targets.txt"
    planned = {}
    if target.exists():
        for line in target.read_text().splitlines():
            name, size, sha = line.split()
            need(name not in planned and SHA.fullmatch(sha), "Malformed recovery staging report")
            planned[name] = {"bytes": int(size), "sha256": sha}
        need(set(planned) == WRITES, "Expected Nova overwrite plan on A")
    offline = json.loads((HERE / "installed-e/verified.json").read_text())["images"]["nova"]["writes"]
    for name in WRITES:
        expected = planned.get(name, offline[name])
        need(after[name] == expected, f"Partition readback differs for {name}")
        if name != "vendor_dlkm":
            need(after[name] == offline[name], f"Unexpected Nova overwrite result for {name}")
    for name in ("vendor", "dtbo", "vbmeta"):
        need(after[name] == before[name], f"Partition changed unexpectedly: {name}")
    summary["target_hash_source"] = "live staging report" if planned else "offline replay on archived E"
    summary["backup"] = verify_backup(before, after)
    summary["partition_and_backup_verification"] = "PASS"
    (OUT / "verified.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary["backup"], indent=2), flush=True)


if __name__ == "__main__":
    main()
