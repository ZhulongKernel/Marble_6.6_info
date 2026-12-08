"""Build and verify file-level Marble vendor recipes, using only local images."""
import argparse
from contextlib import contextmanager
import hashlib
import io
import json
import os
from pathlib import Path
import stat
import struct
import subprocess
import sys
import tarfile
import tempfile
import zipfile


here = Path(__file__).resolve().parent
sys.path.insert(0, str(here.parent / "final-kernel-pipeline"))
from image_layout import make_cpio, pad, parse_cpio, raw_cpio, vendor_parts


def digest(data):
    return hashlib.sha256(data).hexdigest()


def file_hash(path):
    with path.open("rb") as handle:
        return hashlib.file_digest(handle, "sha256").hexdigest()


def run(*args):
    subprocess.run(args, check=True)


@contextmanager
def mounted(image, work):
    assert image.is_file() and not image.is_symlink(), image
    with tempfile.TemporaryDirectory(dir=work, prefix="mount-") as folder:
        run("mount", "-t", "erofs", "-o", "loop,ro,nosuid,nodev,noexec", image, folder)
        try:
            yield Path(folder)
        finally:
            run("umount", folder)


def inventory(root):
    records = {}
    for path in [root, *sorted(root.rglob("*"))]:
        s = path.lstat()
        rel = path.relative_to(root).as_posix()
        records[rel] = {
            "mode": s.st_mode, "uid": s.st_uid, "gid": s.st_gid, "nlink": s.st_nlink,
            "rdev": s.st_rdev, "mtime_ns": s.st_mtime_ns,
            "xattrs": {x: os.getxattr(path, x, follow_symlinks=False).hex()
                       for x in os.listxattr(path, follow_symlinks=False)},
        }
        if stat.S_ISREG(s.st_mode):
            records[rel]["sha256"] = file_hash(path)
        if stat.S_ISLNK(s.st_mode):
            records[rel]["link"] = os.readlink(path)
    return records


def add_payload(archive, prefix, data):
    name = prefix + "/" + digest(data)
    if name not in archive.NameToInfo:
        archive.writestr(name, data)
    return name


def is_dlkm_driver(path):
    return path.startswith("lib/modules/") and (
        path.endswith(".ko") or Path(path).name.startswith("modules."))


def fs_recipe(archive, partition, source, target):
    original, tuned = inventory(source), inventory(target)
    paths = original.keys() | tuned.keys()
    if partition == "vendor_dlkm":
        paths = set(filter(is_dlkm_driver, paths))
    result = {}
    for rel in sorted(paths):
        before, after = original.get(rel), tuned.get(rel)
        if before == after and partition != "vendor_dlkm":
            continue
        if before is not None and after is not None and before.get("sha256") == after.get("sha256"):
            if before.get("link") == after.get("link"):
                if partition == "vendor_dlkm":
                    assert "sha256" in before, rel
                    result[rel] = {"old": before["sha256"], "keep": True}
                continue
        for entry in (before, after):
            assert entry is None or ("sha256" in entry and entry["nlink"] == 1), (partition, rel, entry)
        action = {"old": None if before is None else before["sha256"]}
        if after:
            action["payload"] = add_payload(archive, "files", (target / rel).read_bytes())
            if before is None:
                action["created_metadata"] = after
        result[rel] = action
    return result


def ramdisk_recipe(archive, source, target):
    old_parts, new_parts = map(vendor_parts, (source.read_bytes(), target.read_bytes()))
    old_entries, new_entries = [parse_cpio(raw_cpio(parts[1])) for parts in (old_parts, new_parts)]
    assert old_parts[3][4:] == new_parts[3][4:] and old_parts[4] == new_parts[4]
    manifest = {"dtb_sha256": digest(old_parts[2]), "dtb": add_payload(archive, "dtb", new_parts[2]), "paths": {}}
    for path in old_entries.keys() | new_entries.keys():
        old, new = old_entries.get(path), new_entries.get(path)
        if old is not None and new is not None and old[1] == new[1]:
            continue
        assert path.startswith("lib/modules/"), path
        action = {"old": None if old is None else digest(old[1])}
        if new is not None:
            action["payload"] = add_payload(archive, "files", new[1])
            if old is None:
                action["fields"] = new[0]
        manifest["paths"][path] = action
    return manifest


def capture(archive, sources, targets, work):
    with zipfile.ZipFile(archive, "x", zipfile.ZIP_DEFLATED, compresslevel=1) as package:
        manifest = {"format": 1, "filesystem": {}}
        for partition in ("vendor", "vendor_dlkm"):
            with mounted(sources[partition], work) as source, mounted(targets[partition], work) as target:
                manifest["filesystem"][partition] = fs_recipe(package, partition, source, target)
        manifest["vendor_boot"] = ramdisk_recipe(package, sources["vendor_boot"], targets["vendor_boot"])
        package.writestr("recipe.json", json.dumps(manifest, sort_keys=True, indent=2) + "\n")


def payload(package, action):
    name = action["payload"]
    directory, sep, expected = name.partition("/")
    assert directory in ("files", "dtb") and sep and len(expected) == 64
    data = package.read(name)
    assert digest(data) == expected
    return data


def fs_stage(package, base, recipe, work, mkfs, partition, output):
    original = inventory(base)
    expected = dict(original)
    replaces = {}
    if partition == "vendor_dlkm":
        unknown = {rel for rel in original if is_dlkm_driver(rel) and rel not in recipe}
        raise_if(unknown, f"Incompatible unrecognised driver metadata: {', '.join(sorted(unknown))}")
    for rel, action in recipe.items():
        assert rel and not Path(rel).is_absolute() and all(part not in ("", ".", "..") for part in rel.split("/"))
        record = original.get(rel)
        existing = None if record is None else record.get("sha256", "not a regular file")
        if action.get("keep"):
            raise_if(existing != action["old"], f"Unexpected contents in {partition}/{rel}")
            continue
        data = payload(package, action) if "payload" in action else None
        new_sha = digest(data) if data is not None else None
        if existing == new_sha:
            continue
        raise_if(existing != action["old"], f"Unexpected contents in {partition}/{rel}")
        if data is None:
            del expected[rel]
        else:
            raise_if(record is not None and record["nlink"] != 1, f"Hard-linked replacement {rel}")
            if record is None:
                raise_if(str(Path(rel).parent) not in original, f"Missing parent directory for {rel}")
                record = action["created_metadata"]
            expected[rel] = dict(record, sha256=new_sha)
            replaces[rel] = data
    tarpath = work / f"{partition}.tar"
    with tarfile.open(tarpath, "w", format=tarfile.PAX_FORMAT) as bundle:
        for rel, record in sorted(expected.items()):
            path = base / rel
            info = bundle.gettarinfo(path, arcname=rel) if rel in original else tarfile.TarInfo(rel)
            info.mode, info.uid, info.gid = stat.S_IMODE(record["mode"]), record["uid"], record["gid"]
            info.uname = info.gname = ""
            seconds, fraction = divmod(record["mtime_ns"], 10**9)
            info.mtime = seconds
            if fraction:
                info.pax_headers["mtime"] = f"{seconds}.{fraction:09d}"
            for name, hexdata in record["xattrs"].items():
                info.pax_headers["SCHILY.xattr." + name] = bytes.fromhex(hexdata).decode("utf-8", "surrogateescape")
            if rel in replaces:
                info.size = len(replaces[rel])
                bundle.addfile(info, io.BytesIO(replaces[rel]))
            elif info.isreg():
                with path.open("rb") as handle:
                    bundle.addfile(info, handle)
            else:
                bundle.addfile(info)
    run(mkfs, "--quiet", "--tar=f", "-zlz4hc,level=12", "-T", "1230768000", "--mkfs-time", "--preserve-mtime",
        f"--mount-point=/{partition}", output, tarpath)
    with mounted(output, work) as verified:
        actual = inventory(verified)
        mismatch = [rel for rel in actual.keys() | expected.keys() if actual.get(rel) != expected.get(rel)]
        raise_if(mismatch, f"Filesystem verification failed: {sorted(mismatch)[:20]}")
    return {"entries_verified": len(expected), "changes": sum(original.get(rel) != expected.get(rel)
            for rel in original.keys() | expected.keys()), "sha256": file_hash(output), "bytes": output.stat().st_size}


def raise_if(condition, explanation):
    if condition:
        raise ValueError(explanation)


def boot_stage(package, old, recipe):
    header, ram, dtb, table, bootconfig = vendor_parts(old)
    assert digest(dtb) == recipe["dtb_sha256"], "Unexpected vendor_boot DTB"
    before = parse_cpio(raw_cpio(ram))
    entries = before.copy()
    for rel, action in sorted(recipe["paths"].items()):
        assert rel.startswith("lib/modules/") and len(rel.split("/")) == 3 and rel.split("/")[-1] not in (".", "..")
        prior = before.get(rel)
        assert (digest(prior[1]) if prior else None) == action["old"], (rel, "unknown ramdisk base")
        if "payload" in action:
            entries[rel] = (prior[0] if prior else action["fields"], payload(package, action))
        else:
            del entries[rel]
    assert set(path for path in entries if path.startswith("lib/modules/") and path.endswith(".ko")) == {
        path for path, action in recipe["paths"].items() if path.endswith(".ko") and "payload" in action}
    # New files inherit recorded CPIO metadata but need unique inode numbers
    # when an independently built port already used those inode numbers.
    next_ino = max((fields[0] for fields, _ in before.values()), default=0) + 1
    for rel in sorted(entries.keys() - before.keys()):
        fields, body = entries[rel]
        entries[rel] = ([next_ino, *fields[1:]], body)
        next_ino += 1
    dtb = payload(package, {"payload": recipe["dtb"]})
    packed = subprocess.check_output(["lz4", "-l", "-9", "-c"], input=make_cpio(entries))
    header, table = bytearray(header), bytearray(table)
    struct.pack_into("<I", header, 24, len(packed))
    struct.pack_into("<I", header, 2100, len(dtb))
    struct.pack_into("<I", table, 0, len(packed))
    new = bytes(header) + pad(packed) + pad(dtb) + pad(bytes(table)) + pad(bootconfig)
    h2, ram2, dtb2, table2, bc2 = vendor_parts(new)
    got = parse_cpio(raw_cpio(ram2))
    assert dtb2 == dtb and bc2 == bootconfig and table2[4:] == table[4:]
    for rel in before.keys() - recipe["paths"].keys():
        assert got[rel] == before[rel], rel
    assert {rel: data for rel, (_, data) in got.items()} == {rel: data for rel, (_, data) in entries.items()}
    return new


def paths(folder):
    return {part: folder / f"{part}.img" for part in ("vendor", "vendor_dlkm", "vendor_boot")}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", choices=("capture", "stage"))
    parser.add_argument("recipes", type=Path)
    parser.add_argument("base", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--mkfs", type=Path, default=here.parent / "erofs-tools/root/usr/bin/mkfs.erofs")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-repack-") as work:
        assert subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"], text=True).strip() == "ext4"
        work = Path(work)
        if args.mode == "capture":
            capture(args.recipes, paths(args.base), paths(args.output), work)
        else:
            args.output.mkdir()
            report = {}
            with zipfile.ZipFile(args.recipes) as package:
                assert package.testzip() is None
                recipe = json.loads(package.read("recipe.json"))
                assert recipe["format"] == 1
                assert set(recipe["filesystem"]) == {"vendor", "vendor_dlkm"}
                for part, plan in recipe["filesystem"].items():
                    with mounted(paths(args.base)[part], work) as base:
                        report[part] = fs_stage(package, base, plan, work, args.mkfs, part, paths(args.output)[part])
                raw = boot_stage(package, paths(args.base)["vendor_boot"].read_bytes(), recipe["vendor_boot"])
                paths(args.output)["vendor_boot"].write_bytes(raw)
                report["vendor_boot"] = {"sha256": digest(raw), "bytes": len(raw), "cpio_changes": len(recipe["vendor_boot"]["paths"])}
            print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
