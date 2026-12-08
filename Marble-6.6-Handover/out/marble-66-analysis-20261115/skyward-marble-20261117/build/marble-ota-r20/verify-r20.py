"""Verify the packaged sg driver, preserve the r19 payload and sign r20."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import tomllib


root, recovery_builds, image, key, drivers = map(Path, sys.argv[1:])
sys.path[:0] = [str(root / "final-kernel-pipeline"), str(root / "tools")]
from image_layout import boot_parts, parse_cpio, raw_cpio
import avbtool


def sha(path):
    with path.open("rb") as file:
        return hashlib.file_digest(file, "sha256").hexdigest()


def parse(path):
    reader = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, header, descriptors, _ = avbtool.Avb()._parse_image(reader)
        reader.seek((footer.vbmeta_offset if footer else 0) + header.SIZE +
                    header.authentication_data_block_size + header.public_key_offset)
        return footer, header, descriptors, reader.read(header.public_key_size)
    finally:
        reader._image.close()


previous = recovery_builds / "marble-ota-r19/recovery-skyward-marble-6.6-ota-r19-AOSP-CHAIN-OFFLINE.img"
vbmeta = recovery_builds / "marble-ota-r18/recovery-only-preflight/vbmeta_a.img"
assert sha(previous) == "809662205528f46b1602d5989eab65355e072da01b4a195f1a149e0f0d0cb72e"
assert sha(vbmeta) == "c67f1b0f32b4f814030b3c6746ea6a9789f57e48b27483f7bdb80a3bcb6743ca"
old, new = [boot_parts(file.read_bytes()) for file in (previous, image)]
assert (old[0][:12], old[0][16:], old[1]) == (new[0][:12], new[0][16:], new[1])
before, after = [parse_cpio(raw_cpio(parts[2])) for parts in (old, new)]
prefix = "lib/skyward-fastboot/modules/"
normalize = lambda entry: (entry[0][1:], entry[1])
changed = sorted(name for name in before if normalize(before[name]) != normalize(after[name]))
assert set(changed) == {"system/bin/recovery", "skyward/device.toml", prefix + "modules.dep", prefix + "modules.load"}
assert after.keys() - before.keys() == {prefix + "sg.ko"} and before.keys() <= after.keys()
assert b"overall progress " in after["system/bin/recovery"][1]
assert b"/tmp/skyward-update-engine.log" in after["system/bin/recovery"][1]
cfg = tomllib.loads(after["skyward/device.toml"][1].decode())["modules"]
assert cfg["kernel_series"] == "6.6" and cfg["load"].count("sg") == 1
assert after[prefix + "modules.load"][1].decode().splitlines().count("sg") == 1
assert "sg.ko:" in [line.strip() for line in after[prefix + "modules.dep"][1].decode().splitlines()]
module = drivers / "sg.ko"
assert after[prefix + "sg.ko"][1] == module.read_bytes()
assert subprocess.check_output(["modinfo", "-F", "depends", module], text=True).strip() == ""
assert subprocess.check_output(["modinfo", "-F", "alias", module], text=True).strip() == "char-major-21-*"
required = dict((name, int(crc, 16)) for crc, name in
                (line.split() for line in subprocess.check_output(["modprobe", "--show-modversions", module],
                                                                  text=True).splitlines()))
assert "scsi_register_interface" in required
abi = {}
for directory in ("marble-als-wallet-20261119/kernel-out", "marble-rootless.fTuEqW/out", "marble-nova.lsrday/out"):
    out = Path("<WSL_HOME>") / directory
    symvers = {name: int(crc, 16) for crc, name, *_ in (line.split() for line in (out / "Module.symvers").read_text().splitlines())}
    assert all(symvers.get(sym) == crc for sym, crc in required.items()), directory
    assert "CONFIG_CHR_DEV_SG=m" in (out / ".config").read_text().splitlines()
    abi[directory] = len(required)

_, root_header, descriptors, _ = parse(vbmeta)
chain, = [d for d in descriptors if isinstance(d, avbtool.AvbChainPartitionDescriptor) and d.partition_name == "recovery"]
_, old_header, _, old_key = parse(previous)
assert root_header.flags == old_header.flags == 0
assert chain.rollback_index_location == old_header.rollback_index == 1
assert avbtool.RSAPublicKey(str(key)).encode() == chain.public_key == old_key
footer, draft, descriptors, _ = parse(image)
leaf, = descriptors
assert draft.algorithm_type == 0 and leaf.partition_name == "recovery"
assert image.stat().st_size == previous.stat().st_size == 104857600
with image.open("rb") as file:
    payload = file.read(footer.original_image_size)
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="r20-avb-") as temp:
    candidate = Path(temp) / "recovery.img"
    candidate.write_bytes(payload)
    tool = [sys.executable, str(root / "tools/avbtool.py")]
    subprocess.run([*tool, "add_hash_footer", "--image", str(candidate), "--partition_size", str(image.stat().st_size),
                    "--partition_name", "recovery", "--algorithm", "SHA256_RSA4096", "--key", str(key),
                    "--rollback_index", "1", "--hash_algorithm", leaf.hash_algorithm, "--salt", leaf.salt.hex()], check=True)
    verification = subprocess.check_output([*tool, "verify_image", "--image", str(candidate), "--key", str(key)], text=True)
    assert "Successfully verified sha256 hash" in verification
    out_footer, out_header, out_desc, embedded = parse(candidate)
    assert out_footer.original_image_size == len(payload) and out_desc[0].encode() == leaf.encode()
    assert embedded == chain.public_key and out_header.rollback_index == 1 and out_header.flags == 0
    with candidate.open("rb") as file:
        assert file.read(len(payload)) == payload
    signed = image.with_name("recovery-skyward-marble-6.6-ota-r20-AOSP-CHAIN-OFFLINE.img")
    with signed.open("xb") as file:
        file.write(candidate.read_bytes())
    assert sha(signed) == sha(candidate)

print(json.dumps({
    "signed_candidate": signed.name,
    "sha256": sha(signed),
    "changed_existing_ramdisk_entries": changed,
    "added_ramdisk_entries": [prefix + "sg.ko"],
    "sg_module_sha256": sha(module),
    "sg_symbol_crcs_verified": abi,
    "recovery_signature_and_payload_verified": True,
    "captured_recovery_avb_chain_matches": True,
    "rollback_r19_sha256": sha(previous),
    "device_tested": False,
}, indent=2))
