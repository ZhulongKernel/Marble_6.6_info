"""Pair the original 5.10 boot set with the verified stock slot B userspace."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile


root, delivery, key = map(Path, sys.argv[1:])
sys.path.insert(0, str(root / "tools"))
import avbtool


stock = root / "stock"
backup = root / "device-readonly/boot-backups/20261115T114714Z"
expected = {
    "boot": "46e894b6145f6a59bf265020cf41661d68ef2a8265a5b93591ff03ef8f2bda6f",
    "vendor_boot": "f15e0c9c5a0115b9ecf64990f0fde924d67d298ec7caf7474585d5acdc0d4071",
    "dtbo": "004fa2f8afaa45b2e1702b913dd09627c6a01dbcad89c5513b2c385e8e50364f",
    "recovery": "5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724",
}


def sha(path):
    with path.open("rb") as file:
        return hashlib.file_digest(file, "sha256").hexdigest()


def parse(path):
    reader = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, header, descriptors, _ = avbtool.Avb()._parse_image(reader)
        reader.seek((footer.vbmeta_offset if footer else 0) + header.SIZE +
                    header.authentication_data_block_size + header.public_key_offset)
        return header, descriptors, reader.read(header.public_key_size)
    finally:
        reader._image.close()


images = {name: backup / f"{name}_a.img" for name in expected}
assert {name: sha(path) for name, path in images.items()} == expected
assert sha(backup / "vendor_dlkm_a.img") == sha(stock / "vendor_dlkm.img")
header, descriptors, _ = parse(stock / "vbmeta.img")
old_desc = [d.encode() for d in descriptors]
assert header.flags == 0
for name in ("boot", "vendor_boot", "dtbo"):
    i, = [i for i, d in enumerate(descriptors) if isinstance(d, avbtool.AvbHashDescriptor)
         and d.partition_name == name]
    _, replacement, _ = parse(images[name])
    leaf, = replacement
    assert isinstance(leaf, avbtool.AvbHashDescriptor) and leaf.partition_name == name
    descriptors[i] = leaf
recovery, = [d for d in descriptors if isinstance(d, avbtool.AvbChainPartitionDescriptor) and d.partition_name == "recovery"]
rec_header, _, recovery.public_key = parse(images["recovery"])
assert rec_header.flags == 0 and rec_header.rollback_index == recovery.rollback_index_location == 1
assert {d.partition_name for old, d in zip(old_desc, descriptors, strict=True) if old != d.encode()} == set(expected)
blob = avbtool.Avb()._generate_vbmeta_blob(
    algorithm_name="SHA256_RSA2048", key_path=str(key), public_key_metadata_path=None,
    descriptors=descriptors, chain_partitions=None, rollback_index=header.rollback_index,
    flags=header.flags, rollback_index_location=header.rollback_index_location,
    props=None, props_from_file=None, kernel_cmdlines=None, setup_rootfs_from_kernel=None,
    ht_desc_to_setup=None, include_descriptors_from_image=None, signing_helper=None,
    signing_helper_with_files=None, release_string=header.release_string,
    append_to_release_string=None, required_libavb_version_minor=header.required_libavb_version_minor,
)
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-510-twrp-") as folder:
    path = Path(folder)
    target = path / "vbmeta.img"
    target.write_bytes(blob.ljust(131072, b"\0"))
    for name in (*expected, "vendor", "vendor_dlkm", "mi_ext", "odm", "system", "system_ext", "product", "vbmeta_system"):
        (path / f"{name}.img").symlink_to(images.get(name, stock / f"{name}.img"))
    log = subprocess.check_output([sys.executable, str(root / "tools/avbtool.py"),
                                   "verify_image", "--image", str(target), "--follow_chain_partitions"], text=True)
    assert "recovery: Successfully verified" in log
    (delivery / "twrp-510-backup-avb.log").write_text(log)
    result = delivery / "vbmeta-b-twrp-510-matched-backup-OFFLINE.img"
    with result.open("xb") as file:
        file.write(target.read_bytes())
    assert sha(result) == sha(target)

print(json.dumps({
    "candidate_slot": "b",
    "intended_ota_target_slot": "a",
    "boot_set_sha256": expected,
    "companion_vbmeta_sha256": sha(result),
    "flags": 0,
    "stock_dynamic_images_and_vbmeta_system_preserved": True,
    "avb_verified_offline": True,
    "device_tested": False,
}, indent=2))
