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
        path.endswith((".ko", ".ko.gz", ".ko.xz", ".ko.zst")) or Path(path).name.startswith("modules."))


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


def selinux_context(hex_value):
    context = bytes.fromhex(hex_value).rstrip(b"\0")
    if not context or b"\0" in context:
        raise ValueError("Invalid SELinux label")
    return context


def filesystem_differences(expected, actual):
    """Compare individual fields and preserve raw values for diagnostics."""
    if expected is None or actual is None:
        return {"present": [expected is not None, actual is not None]} if expected != actual else {}

    differences = {}
    for key in sorted((expected.keys() | actual.keys()) - {"xattrs"}):
        old, new = expected.get(key), actual.get(key)
        if old != new:
            differences[key] = [old, new]

    expected_xattrs, actual_xattrs = expected["xattrs"], actual["xattrs"]
    for key in sorted(expected_xattrs.keys() | actual_xattrs.keys()):
        old, new = expected_xattrs.get(key), actual_xattrs.get(key)
        if old == new:
            continue
        if key == "security.selinux" and old is not None and new is not None:
            # A SELinux-enabled kernel includes the context's terminating NUL.
            if selinux_context(old) == selinux_context(new):
                continue
        differences[f"xattrs.{key}"] = [old, new]
    return differences


@contextmanager
def erofs_tar(mkfs, partition, output):
    args = [mkfs, "--quiet", "--tar=f", "-zlz4hc,level=12", "-T", "1230768000",
            "--mkfs-time", "--preserve-mtime", f"--mount-point=/{partition}", output, "/proc/self/fd/0"]
    with subprocess.Popen(args, stdin=subprocess.PIPE) as process:
        try:
            with process.stdin, tarfile.open(fileobj=process.stdin, mode="w|",
                                               format=tarfile.PAX_FORMAT, bufsize=65536) as bundle:
                yield bundle
        except BaseException:
            if process.poll() is None:
                process.kill()
            raise
        status = process.wait()
        if status:
            raise subprocess.CalledProcessError(status, args)


def fs_stage(package, base, recipe, work, mkfs, partition, output, *, module_metadata=None,
             local_updates=None):
    original = inventory(base)
    if module_metadata is not None:
        assert partition == "vendor_dlkm"
        wanted = {rel: action["payload"] for rel, action in recipe.items() if "payload" in action}
        assert set(module_metadata) == wanted.keys()
        recipe = {}
        for rel in wanted.keys() | {rel for rel in original if is_dlkm_driver(rel)}:
            prior = original.get(rel)
            if prior is not None and "sha256" not in prior:
                raise ValueError(f"Non-regular module path: {rel}")
            action = {"old": prior["sha256"] if prior else None}
            if rel in wanted:
                action["payload"] = wanted[rel]
                action["created_metadata"] = module_metadata[rel]
            recipe[rel] = action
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
        if existing == new_sha and module_metadata is None:
            continue
        raise_if(existing != action["old"], f"Unexpected contents in {partition}/{rel}")
        if data is None:
            del expected[rel]
        else:
            raise_if(record is not None and record["nlink"] != 1, f"Hard-linked replacement {rel}")
            if record is None or module_metadata is not None:
                raise_if(str(Path(rel).parent) not in original, f"Missing parent directory for {rel}")
                record = action["created_metadata"]
            expected[rel] = dict(record, sha256=new_sha)
            replaces[rel] = action["payload"]
    local_updates = local_updates or {}
    raise_if(recipe.keys() & local_updates.keys(), f"Conflicting changes to {partition}")
    for rel, data in local_updates.items():
        record = original.get(rel, {})
        raise_if("sha256" not in record or record["nlink"] != 1, f"Invalid local update: {rel}")
        expected[rel] = dict(record, sha256=digest(data))
    with erofs_tar(mkfs, partition, output) as bundle:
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
                value = selinux_context(hexdata) if name == "security.selinux" else bytes.fromhex(hexdata)
                info.pax_headers["SCHILY.xattr." + name] = value.decode("utf-8", "surrogateescape")
            if rel in local_updates:
                data = local_updates[rel]
                info.size = len(data)
                bundle.addfile(info, io.BytesIO(data))
            elif rel in replaces:
                item = package.getinfo(replaces[rel])
                info.size = item.file_size
                with package.open(item) as handle:
                    bundle.addfile(info, handle)
            elif info.isreg():
                with path.open("rb") as handle:
                    bundle.addfile(info, handle)
            else:
                bundle.addfile(info)
    with mounted(output, work) as verified:
        actual = inventory(verified)
        mismatch_count = 0
        for rel in sorted(actual.keys() | expected.keys()):
            differences = filesystem_differences(expected.get(rel), actual.get(rel))
            if differences:
                mismatch_count += 1
                if mismatch_count <= 20:
                    print(f"{partition}/{rel} differs (expected, actual): {json.dumps(differences)}", flush=True)
        raise_if(mismatch_count, f"{partition} filesystem verification failed for {mismatch_count} paths")
    return {"entries_verified": len(expected), "changes": sum(original.get(rel) != expected.get(rel)
            for rel in original.keys() | expected.keys()), "sha256": file_hash(output), "bytes": output.stat().st_size}


def raise_if(condition, explanation):
    if condition:
        raise ValueError(explanation)


def boot_stage(package, old, recipe, *, target_dtb=None, module_metadata=None, module_update_only=False):
    header, ram, dtb, table, bootconfig = vendor_parts(old)
    assert digest(dtb) == recipe["dtb_sha256"], "Unexpected vendor_boot DTB"
    before = parse_cpio(raw_cpio(ram))
    entries = before.copy()
    actions = recipe["paths"]
    if module_update_only and (
        module_metadata is not None or
        any(rel not in before or "payload" not in action for rel, action in actions.items())
    ):
        raise ValueError("An in-place vendor_boot module update must only replace existing files")
    if module_metadata is not None:
        wanted = {rel: action["payload"] for rel, action in actions.items() if "payload" in action}
        assert set(module_metadata) == wanted.keys()
        actions = {}
        for rel in wanted.keys() | {rel for rel in before if is_dlkm_driver(rel)}:
            prior = before.get(rel)
            if prior is not None and not stat.S_ISREG(prior[0][1]):
                raise ValueError(f"Non-regular boot ramdisk module: {rel}")
            action = {"old": digest(prior[1]) if prior else None}
            if rel in wanted:
                action.update(payload=wanted[rel], fields=module_metadata[rel])
            actions[rel] = action
    for rel, action in sorted(actions.items()):
        assert rel.startswith("lib/modules/") and len(rel.split("/")) == 3 and rel.split("/")[-1] not in (".", "..")
        prior = before.get(rel)
        assert (digest(prior[1]) if prior else None) == action["old"], (rel, "unknown ramdisk base")
        if "payload" in action:
            if module_metadata is not None and prior:
                fields = [prior[0][0], *action["fields"][1:]]
            else:
                fields = prior[0] if prior else action["fields"]
            entries[rel] = (fields, payload(package, action))
        else:
            del entries[rel]
    if not module_update_only:
        assert set(path for path in entries if path.startswith("lib/modules/") and path.endswith(".ko")) == {
            path for path, action in actions.items() if path.endswith(".ko") and "payload" in action}
    # New files inherit recorded CPIO metadata but need unique inode numbers
    # when an independently built port already used those inode numbers.
    next_ino = max((fields[0] for fields, _ in before.values()), default=0) + 1
    for rel in sorted(entries.keys() - before.keys()):
        fields, body = entries[rel]
        entries[rel] = ([next_ino, *fields[1:]], body)
        next_ino += 1
    dtb = payload(package, {"payload": recipe["dtb"]}) if target_dtb is None else target_dtb
    packed = subprocess.check_output(["lz4", "-l", "-9", "-c"], input=make_cpio(entries))
    header, table = bytearray(header), bytearray(table)
    struct.pack_into("<I", header, 24, len(packed))
    struct.pack_into("<I", header, 2100, len(dtb))
    struct.pack_into("<I", table, 0, len(packed))
    new = bytes(header) + pad(packed) + pad(dtb) + pad(bytes(table)) + pad(bootconfig)
    h2, ram2, dtb2, table2, bc2 = vendor_parts(new)
    got = parse_cpio(raw_cpio(ram2))
    assert dtb2 == dtb and bc2 == bootconfig and table2[4:] == table[4:]
    for rel in before.keys() - actions.keys():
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
