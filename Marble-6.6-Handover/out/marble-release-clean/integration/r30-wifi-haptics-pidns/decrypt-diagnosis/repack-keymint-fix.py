"""Re-sign r30 Recovery and replace only its payload in the r30 installer."""
import importlib.util
import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile
from zipfile import ZipFile

diagnosis = Path(__file__).resolve().parent
release = diagnosis.parents[2]
integration = release / "integration"
hardware = integration / "skyward-hardware-20261121"
packer_spec = importlib.util.spec_from_file_location("r22_packer", release / "recovery-r22/r22.py")
packer = importlib.util.module_from_spec(packer_spec)
packer_spec.loader.exec_module(packer)
sys.path.insert(0, str(integration / "r28-source"))
from assemble import check_file, dump, repack


def make_recovery(binary, work, output):
    manifest = json.loads((hardware / "data-rw-zeroarch-verified.json").read_text())
    original = hardware / manifest["image"]
    check_file(original, manifest["sha256"])
    _, vbmeta, descriptors, signer = packer.avinfo(original)
    old_hash, = descriptors
    public = release / "recovery/aosp-fixture-public.pem"
    fixture = Path("<WSL_HOME>/marble-release-clean/integration/upstream-avb-test-fixture.pem")
    assert packer.av.RSAPublicKey(str(fixture)).encode() == packer.av.RSAPublicKey(str(public)).encode() == signer
    header, entries = packer.parts(original)
    program = "system/bin/recovery"
    assert "skyward-platform-binder" in entries and "skyward-data-readonly" not in entries
    before = entries[program][1]
    assert packer.sha(before) == "15da02545dc367a356c66c2b24a159d147084ff1620156ea8042a58a4c62199d"
    after = binary.read_bytes()
    assert before != after and packer.elflayout(before) == packer.elflayout(after)
    hits = packer.scan(after.replace(b"ZeroArch", b"PortName"))
    assert not hits, hits
    for marker in (b"ZeroArch", "© 2026 Kirk Lin".encode(), b"/dev/skyward-wlan", b"skyward-platform-binder"):
        assert marker in after
    files = entries.copy()
    files[program] = (entries[program][0], after)
    ramdisk = subprocess.check_output(["lz4", "-l", "-9", "-c"], input=packer.make_cpio(files))
    updated_header = bytearray(header)
    struct.pack_into("<I", updated_header, 12, len(ramdisk))
    payload = bytes(updated_header) + packer.pad(ramdisk)
    assert len(payload) <= packer.SIZE - 131072
    with tempfile.TemporaryDirectory(dir=work, prefix="sign-recovery-") as temporary:
        image = Path(temporary) / "recovery.img"
        image.write_bytes(payload)
        packer.avcmd("add_hash_footer", "--image", image, "--partition_size", packer.SIZE,
                      "--partition_name", old_hash.partition_name, "--algorithm", "SHA256_RSA4096",
                      "--key", fixture, "--rollback_index", vbmeta.rollback_index,
                      "--rollback_index_location", vbmeta.rollback_index_location, "--flags", vbmeta.flags,
                      "--hash_algorithm", old_hash.hash_algorithm, "--salt", old_hash.salt.hex(),
                      "--internal_release_string", vbmeta.release_string)
        verification = packer.avcmd("verify_image", "--image", image, "--key", public)
        assert b"Successfully verified sha256 hash" in verification
        (output.parent / "recovery-avb.log").write_bytes(verification)
        _, new_vbmeta, hashes, new_signer = packer.avinfo(image)
        new_hash, = hashes
        for field in ("algorithm_type", "flags", "rollback_index", "rollback_index_location", "release_string"):
            assert getattr(vbmeta, field) == getattr(new_vbmeta, field)
        for field in ("partition_name", "hash_algorithm", "flags", "salt"):
            assert getattr(old_hash, field) == getattr(new_hash, field)
        assert new_signer == signer and image.stat().st_size == packer.SIZE
        rebuilt_header, rebuilt_entries = packer.parts(image)
        assert rebuilt_header == updated_header and list(rebuilt_entries) == list(entries)
        assert all(rebuilt_entries[name] == entries[name] for name in entries.keys() - {program})
        old_fields, _ = entries[program]
        expected_fields = list(old_fields)
        expected_fields[6] = len(after)
        assert rebuilt_entries[program] == (expected_fields, after)
        with image.open("rb") as source, output.open("xb") as destination:
            shutil.copyfileobj(source, destination)
    return packer.dig(output)


def replace_recovery(image, image_sha, output):
    original, = diagnosis.parent.glob("Marble-*-r30-WIFI-HAPTICS-PIDNS.zip")
    check_file(original, original.with_suffix(".sha256").read_text().split()[0])
    recovery = image.read_bytes()
    magic, _, _, _, offset, size = struct.unpack_from(">4sIIQQQ", recovery, len(recovery) - 64)
    end = offset + size
    assert magic == b"AVBf" and recovery[offset:offset + 4] == b"AVB0" and not any(recovery[end:-64])
    with ZipFile(original) as before:
        profile = json.loads(before.read("profile.json"))
        assert profile["release_revision"] == "r30"
        profile["recovery_sha256"] = image_sha
        changed = {
            "profile.json": dump(profile).encode(),
            "recovery/skyward-v4": recovery[:end],
            "recovery/skyward-avb-footer": recovery[-64:],
        }
        repack(before, output, changed.copy())
        with ZipFile(output) as after:
            assert after.testzip() is None and before.namelist() == after.namelist()
            audited = {name for name in before.namelist() if packer.sha(before.read(name)) != packer.sha(after.read(name))}
            # AVB footer offset and size can match when the packed ramdisk remains
            # within the same alignment page.
            assert {"profile.json", "recovery/skyward-v4"} <= audited <= changed.keys()
            full = after.read("recovery/skyward-v4") + bytes(len(recovery) - end - 64)
            assert full + after.read("recovery/skyward-avb-footer") == recovery
    return sorted(audited)


def main():
    binary, work, out = (Path(value).resolve() for value in sys.argv[1:])
    image = out / "recovery-skyward-marble-6.6-r30-KEYMINT-FIX.img"
    package = out / "Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r30-KEYMINT-FIX.zip"
    image_sha = make_recovery(binary, work, image)
    changed = replace_recovery(image, image_sha, package)
    package_sha = packer.dig(package)
    for artifact, sha in ((image, image_sha), (package, package_sha)):
        artifact.with_suffix(artifact.suffix + ".sha256").write_text(f"{sha}  {artifact.name}\n", encoding="ascii")
    print(dump({"release": "r30", "recovery_sha256": image_sha, "package_sha256": package_sha,
                "zip_changes": changed, "ramdisk_changes": ["system/bin/recovery"]}))


if __name__ == "__main__":
    main()
