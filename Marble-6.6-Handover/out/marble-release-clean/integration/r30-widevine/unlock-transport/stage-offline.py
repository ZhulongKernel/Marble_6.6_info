"""Rebuild only vendor_a to test the proven ssgtzd runtime loader correction."""
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from fix_provider import DLOPEN_OFFSET, OLD, NEW, SOURCE_SHA, fix_provider

HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / "session-continuation-control/ssgtzd-ab"
helpers = runpy.run_path(str(PREVIOUS / "stage-offline.py"))
hash_file, dependencies, mkfs, package, vbmeta, service = (
    helpers[k] for k in ("hash_file", "dependencies", "MKFS", "PACKAGE", "VBMETA", "SERVICE"))
BASE = PREVIOUS / "vendor_a-ssgtzd-continuation-ab.img"
BASE_SHA = "403661cbcb23a0a3ef6a8ed5df252b8a7175f4d08ea4295ed0db63fd831c61b6"
OUTPUT = HERE / "vendor_a-ssgtzd-runtime-provider-ab.img"
PART_SIZE = 1619030016
VENDOR_LIBS = {
    helpers["NATIVE"]: "c5b6624a779069dac5cc03e9b0de53b368e8bc585ffb9310f5fa6ee4476669f1",
    helpers["OLD_LIBRARY"]: "b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63",
}


def main():
    evidence = (HERE / "ssgtzd-syscall.log").read_text()
    assert all(line in evidence for line in (
        "before emitted SERVER_REQ: 0xc0049803",
        "after emitted SERVER_REQ: 0xc0049803",
        "fixed emitted SERVER_REQ: 0xc0109803",
    ))
    assert BASE.stat().st_size == PART_SIZE and hash_file(BASE) == BASE_SHA
    assert hash_file(vbmeta) == helpers["VBMETA_SHA"]
    assert hash_file(package) == "fca202dc679fdcc529f01d90e41332fe25d81b30fc01d17b051da5f594680bcd"
    partial = OUTPUT.with_suffix(".img.partial")
    if OUTPUT.exists() or partial.exists():
        raise FileExistsError(OUTPUT)
    with TemporaryDirectory(prefix="marble-ssgtzd-runtime-stage-", dir="/var/tmp") as temp, ZipFile(package) as archive:
        work = Path(temp)
        fstype = subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"], text=True)
        assert fstype.strip() == "ext4"
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(archive.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage

        wrapper = work / "mkfs"
        wrapper.write_text(f'#!/bin/sh\nexec "{mkfs}" --workers=2 "$@"\n')
        wrapper.chmod(0o700)
        stage.recipes.mounted = stage.mounted
        before, candidate = work / "before.img", work / "vendor.img"
        shutil.copyfile(BASE, before)
        assert hash_file(before) == BASE_SHA
        top, _, _ = stage.avb_info(vbmeta)
        original, descriptors, _ = stage.avb_info(before)
        descriptor = stage.only_hash(descriptors, "vendor")
        assert top.flags == 3 and original.algorithm_type == 0
        assert type(descriptor).__name__ == "AvbHashDescriptor"

        with stage.mounted(before, work) as layout:
            path = layout / service
            source = path.read_bytes()
            payload = fix_provider(source)
            assert len(payload) == len(source)
            assert payload[:DLOPEN_OFFSET] == source[:DLOPEN_OFFSET]
            assert payload[DLOPEN_OFFSET + len(NEW):] == source[DLOPEN_OFFSET + len(OLD):]
            replacement = work / "ssgtzd"
            replacement.write_bytes(payload)
            assert dependencies(replacement) == dependencies(path)
            assert all(hash_file(layout / name) == digest for name, digest in VENDOR_LIBS.items())
            digest = sha256(payload).hexdigest()
            member = "files/" + digest
            with ZipFile(BytesIO(), "w") as blob:
                blob.writestr(member, payload)
                result = stage.recipes.fs_stage(blob, layout, {
                    service: {"old": SOURCE_SHA, "payload": member}
                }, work, str(wrapper), "vendor", candidate)
        assert result["changes"] == 1
        stage.sign_image(candidate, "vendor", descriptor, PART_SIZE, use_hash_footer=True)
        print(stage.avb("verify_image", "--image", candidate), end="", flush=True)
        with stage.mounted(candidate, work) as layout:
            assert hash_file(layout / service) == digest
            assert all(hash_file(layout / name) == value for name, value in VENDOR_LIBS.items())
        assert candidate.stat().st_size == PART_SIZE
        report = {
            "target": "vendor_a", "file": OUTPUT.name, "size": PART_SIZE,
            "sha256": hash_file(candidate), "previous_sha256": BASE_SHA,
            "backup_sha256": helpers["BASE_SHA"], "vbmeta_sha256": helpers["VBMETA_SHA"],
            "unchanged_vbmeta_flags": top.flags, "changed_paths": [service],
            "entries_verified": result["entries_verified"], "ssgtzd_sha256": digest,
            "expected_ioctl": "0xc0109803", "device_tested": False,
        }
        try:
            with candidate.open("rb") as source, partial.open("xb") as target:
                shutil.copyfileobj(source, target, 1024 * 1024)
            assert hash_file(partial) == report["sha256"]
            partial.rename(OUTPUT)
        finally:
            partial.unlink(missing_ok=True)
        data = json.dumps(report, indent=2) + "\n"
        (HERE / "verification.json").write_text(data)
        print(data, end="")


if __name__ == "__main__":
    main()

