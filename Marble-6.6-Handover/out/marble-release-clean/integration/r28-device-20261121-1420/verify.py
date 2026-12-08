import hashlib
import json
import pathlib
import re
import struct
import sys
import zipfile

work, package, backup = map(pathlib.Path, sys.argv[1:])
parts = {"vendor_dlkm", "vendor", "dtbo", "vendor_boot", "boot", "recovery", "vbmeta"}
updated = {"vendor_dlkm", "boot", "recovery"}

def table(text):
    rows = {}
    for row in text.splitlines():
        name, size, digest = row.split()
        if name in rows or not re.fullmatch("[0-9a-f]{64}", digest):
            raise ValueError(f"Invalid partition table entry {name}")
        rows[name] = (int(size), digest)
    return rows

def require(ok, message):
    if not ok:
        raise ValueError(message)

current = table((work / "after.tsv").read_text(encoding="utf-8-sig"))
require(set(current) == parts, "Missing live readback")
slot = (work / "after-slot.txt").read_text(encoding="utf-8-sig").strip()
require(slot == "_a", f"Unexpected slot {slot}")
targets_path = work / "staged-targets.txt"
targets = table(targets_path.read_text(encoding="utf-8-sig")) if targets_path.is_file() else {}
if targets:
    require(set(targets) == updated | {"vbmeta"}, "Unexpected overwrite stage targets")
    require(all(current[name] == targets[name] for name in targets), "Staged target and block readback differ")

with zipfile.ZipFile(backup) as archive, zipfile.ZipFile(package) as source:
    names = archive.namelist()
    require(len(names) == len(set(names)), "Duplicate backup member")
    require({"META-INF/com/google/android/update-binary", "META-INF/com/google/android/updater-script", "install.sh", "restore.txt"} <= set(names), "Restore updater entries are missing")
    require(set(n[len("images/"):-4] for n in names if n.startswith("images/") and n.endswith(".img")) == parts, "Missing or extra backup images")
    header, *rows = archive.read("restore.txt").decode("ascii").splitlines()
    header_fields = header.split()
    require(len(header_fields) == 3 and header_fields[0] == "MARBLE-DYNAMIC-RESTORE-1" and header_fields[2] == slot, "Restore descriptor slot mismatch")
    require(len(rows) == len(parts), "Wrong number of restored partitions")
    old = {}
    for line in rows:
        name, oldsize, newsize, digest = line.split()
        require(name in parts and name not in old, f"Unexpected backup partition {name}")
        require(int(oldsize) == int(newsize) == current[name][0], f"Unexpected resize for {name}")
        entry = f"images/{name}.img"
        require(archive.getinfo(entry).file_size == int(oldsize), f"Wrong backup size for {name}")
        with archive.open(entry) as stream:
            require(hashlib.file_digest(stream, "sha256").hexdigest() == digest, f"Backup digest mismatch for {name}")
        old[name] = (int(oldsize), digest)
        print(f"Backup verified {name} {oldsize} {digest}", flush=True)
    require(all(old[name] == current[name] for name in parts - updated), "Untouched partition hashes changed")
    for name in names:
        if not name.startswith("images/"):
            require(archive.read(name), f"Empty backup member {name}")
    config = json.loads(source.read("profile.json"))
    require(current["recovery"][1] == config["recovery_sha256"], "Recovery differs from r28")
    with zipfile.ZipFile(package) as packed:
        expected_kernel = packed.read("kernels/nova")
    with (work / "boot-after.img").open("rb") as boot:
        require(hashlib.file_digest(boot, "sha256").hexdigest() == current["boot"][1], "Boot file transfer hash differs")
        boot.seek(0)
        header = boot.read(4096)
        require(header.startswith(b"ANDROID!") and struct.unpack_from("<I", header, 40)[0] == 4, "Wrong boot header")
        kernel_size = struct.unpack_from("<I", header, 8)[0]
        require(kernel_size == len(expected_kernel) and boot.read(kernel_size) == expected_kernel, "Installed kernel does not match r28 Nova")
    with backup.open("rb") as stream:
        zip_sha = hashlib.file_digest(stream, "sha256").hexdigest()
    print(f"Restore ZIP SHA-256 {zip_sha}", flush=True)
    report = {"slot": slot, "backup": backup.name, "backup_sha256": zip_sha, "before": old, "readback": current, "matched_staged_targets": bool(targets), "nova_kernel_matches": True}
    (work / "verified.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")

