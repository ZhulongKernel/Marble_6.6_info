"""Assemble the tested hardware Recovery and both PID_NS kernels over the r29 installer."""
import hashlib
import json
from pathlib import Path
import struct
import sys
from zipfile import ZipFile


HERE = Path(__file__).resolve().parent
INTEGRATION = HERE.parent
sys.path.insert(0, str(INTEGRATION / "r28-source"))
from assemble import check_file, dump, repack


OLD_NAME = "Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r29.zip"
RECOVERY = INTEGRATION / "skyward-hardware-20261121"


def member_hash(archive, name):
    with archive.open(name) as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def assemble(destination, rootless, nova, audit):
    base = INTEGRATION / OLD_NAME
    check_file(base, base.with_suffix(".sha256").read_text().split()[0])
    evidence = json.loads((RECOVERY / "data-rw-zeroarch-verified.json").read_text())
    recovery_path = RECOVERY / evidence["image"]
    check_file(recovery_path, evidence["sha256"])
    recovery = recovery_path.read_bytes()
    assert evidence["bytes"] == len(recovery) == 104857600
    magic, major, _, original, offset, size = struct.unpack_from(">4sIIQQQ", recovery, len(recovery) - 64)
    end = offset + size
    assert magic == b"AVBf" and major == 1 and 4096 < original <= offset < end < len(recovery) - 64
    assert recovery[:8] == b"ANDROID!" and recovery[offset:offset + 4] == b"AVB0"
    assert recovery[8:12] == bytes(4) and not any(recovery[end:-64])

    kernels = {"kernels/rootless": rootless, "kernels/nova": nova}
    kernel_hashes = {}
    for name, path in kernels.items():
        with path.open("rb") as stream:
            assert stream.read(64)[56:60] == b"ARMd"
            stream.seek(0)
            kernel_hashes[name] = hashlib.file_digest(stream, "sha256").hexdigest()
    assert len(set(kernel_hashes.values())) == len(kernels)

    with ZipFile(base) as source:
        profile = json.loads(source.read("profile.json"))
        assert profile["release_revision"] == "r29"
        profile.update(release_revision="r30", recovery_sha256=evidence["sha256"])
        overwrite = json.loads(source.read("overwrite.json"))
        before_kernels = [member_hash(source, name) for name in kernels]
        assert set(overwrite["kernels"]) == set(before_kernels)
        overwrite["kernels"] += list(kernel_hashes.values())
        replaces = {
            **kernels,
            "profile.json": dump(profile).encode(),
            "overwrite.json": dump(overwrite).encode(),
            "recovery/skyward-v4": recovery[:end],
            "recovery/skyward-avb-footer": recovery[-64:],
        }
        repack(source, destination, replaces.copy())
        with ZipFile(destination) as target:
            assert target.testzip() is None
            assert source.namelist() == target.namelist()
            changed = {name for name in source.namelist()
                       if member_hash(source, name) != member_hash(target, name)}
            assert changed == replaces.keys()
            assert all(member_hash(target, name) == digest for name, digest in kernel_hashes.items())
            reconstructed = target.read("recovery/skyward-v4") + bytes(len(recovery) - end - 64)
            reconstructed += target.read("recovery/skyward-avb-footer")
            assert reconstructed == recovery

    with destination.open("rb") as stream:
        archive_sha = hashlib.file_digest(stream, "sha256").hexdigest()
    result = {
        "sha256": archive_sha,
        "recovery_sha256": evidence["sha256"],
        "images": kernel_hashes,
        "accepted_previous_kernel_hashes": before_kernels,
        "changed_members": sorted(changed),
        "issues": [],
    }
    audit.write_text(dump(result), encoding="utf-8")
    print(dump(result))


if __name__ == "__main__":
    assemble(*(Path(arg).resolve() for arg in sys.argv[1:]))
