"""Rebuild the captured vendor_a with only the verified ssgtzd dependency change."""
from hashlib import file_digest, sha256
from io import BytesIO
import json
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile


HERE = Path(__file__).resolve().parent
BASE = HERE / "vendor_a-before-ssgtzd.img"
TARGET = HERE / "vendor_a-ssgtzd-continuation-ab.img"
WIDEVINE = HERE.parents[1]
PACKAGE = WIDEVINE / "ssgtzd-server-req/Marble-HyperOS-r30-Session128-ssgtzd-SERVER_REQ-AB.zip"
VBMETA = WIDEVINE / "device-test/rollback-a/vbmeta_a.img"
MKFS = HERE.parents[4] / "marble-66-analysis-20261115/erofs-tools/root/usr/bin/mkfs.erofs"
SERVICE = "bin/ssgtzd"
NATIVE = "lib64/libmink_marble_66.so"
OLD_LIBRARY = "lib64/libminkdescriptor.so"
BASE_SIZE = 1619030016
BASE_SHA = "e38aaea1fc6c97219bfd560afd760e3dbca0651332ac5fa89104bdefeca6b679"
VBMETA_SHA = "15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6"


def hash_file(path):
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest()


def dependencies(path):
    names = subprocess.check_output(["readelf", "-d", path], text=True)
    return {line.split("[", 1)[1].split("]", 1)[0] for line in names.splitlines() if "(NEEDED)" in line}


def main():
    assert BASE.stat().st_size == BASE_SIZE and hash_file(BASE) == BASE_SHA
    assert hash_file(VBMETA) == VBMETA_SHA
    assert hash_file(PACKAGE) == "fca202dc679fdcc529f01d90e41332fe25d81b30fc01d17b051da5f594680bcd"
    partial = TARGET.with_suffix(".img.partial")
    if TARGET.exists() or partial.exists():
        raise FileExistsError(TARGET)
    with TemporaryDirectory(prefix="marble-ssgtzd-exact-", dir="/var/tmp") as d, ZipFile(PACKAGE) as archive:
        work = Path(d)
        assert subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"], text=True).strip() == "ext4"
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(archive.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage
        stage.recipes.mounted = stage.mounted
        manifest = json.loads(archive.read("widevine-vendor.json"))
        changes = manifest["ssgtzd"]
        member = "files/" + changes["new"]
        with ZipFile(archive.open("components.zip")) as components:
            modified = components.read(member)
        assert sha256(modified).hexdigest() == changes["new"]
        assert MKFS.is_file()
        wrapper = work / "mkfs"
        wrapper.write_text(f'#!/bin/sh\nexec "{MKFS}" --workers=2 "$@"\n')
        wrapper.chmod(0o700)
        copied, candidate = work / "vendor-original.img", work / "vendor.img"
        shutil.copyfile(BASE, copied)
        assert hash_file(copied) == BASE_SHA

        signer, _, _ = stage.avb_info(VBMETA)
        assert signer.flags == 3
        captured_signer, captured_descriptors, _ = stage.avb_info(copied)
        captured_descriptor = stage.only_hash(captured_descriptors, "vendor")
        assert type(captured_descriptor).__name__ == "AvbHashDescriptor"
        assert captured_signer.algorithm_type == 0
        with stage.mounted(copied, work) as layout:
            before = layout / SERVICE
            assert not before.is_symlink() and before.is_file() and before.stat().st_nlink == 1
            assert hash_file(before) == changes["old"]
            assert hash_file(layout / NATIVE) == changes["provider"]
            assert hash_file(layout / OLD_LIBRARY) == manifest["mink"]
            old, new = Path(OLD_LIBRARY).name, Path(NATIVE).name
            assert modified.count(new.encode() + b"\0") == 1
            assert modified.replace(new.encode() + b"\0", old.encode() + b"\0") == before.read_bytes()
            replacement = work / "ssgtzd"
            replacement.write_bytes(modified)
            assert old in dependencies(before)
            assert dependencies(replacement) == (dependencies(before) - {old}) | {new}
            print("PASS identical captured ssgtzd except its Mink DT_NEEDED, matching native provider", flush=True)
            with ZipFile(BytesIO(), "w") as payload:
                payload.writestr(member, modified)
                fs = stage.recipes.fs_stage(payload, layout, {SERVICE: {"old": changes["old"], "payload": member}},
                                            work, str(wrapper), "vendor", candidate)
        assert fs["changes"] == 1
        stage.sign_image(candidate, "vendor", captured_descriptor, BASE_SIZE, use_hash_footer=True)
        print(stage.avb("verify_image", "--image", candidate), end="", flush=True)
        with stage.mounted(candidate, work) as layout:
            assert hash_file(layout / SERVICE) == changes["new"]
            assert hash_file(layout / NATIVE) == changes["provider"]
            assert hash_file(layout / OLD_LIBRARY) == manifest["mink"]
        record = {"target": "vendor_a", "image": TARGET.name, "bytes": BASE_SIZE,
                  "sha256": hash_file(candidate), "backup_sha256": BASE_SHA, "vbmeta_sha256": VBMETA_SHA,
                  "vbmeta_flags": signer.flags, "vendor_footer": "sha256 hash (matching backup)",
                  "only_changed_path": SERVICE,
                  "entries_verified": fs["entries_verified"], "ssgtzd": changes}
        try:
            with candidate.open("rb") as source, partial.open("xb") as dest:
                shutil.copyfileobj(source, dest, 1024 * 1024)
            assert hash_file(partial) == record["sha256"] and partial.stat().st_size == BASE_SIZE
            partial.rename(TARGET)
        finally:
            partial.unlink(missing_ok=True)
        (HERE / "verification.json").write_text(json.dumps(record, indent=2) + "\n")
        print(json.dumps(record, indent=2))


if __name__ == "__main__":
    main()
