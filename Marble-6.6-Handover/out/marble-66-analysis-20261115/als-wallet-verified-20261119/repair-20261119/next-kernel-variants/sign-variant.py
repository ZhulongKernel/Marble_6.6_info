"""Repack a single repaired partition and bind it to the live Marble AVB baseline."""
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys

archive, stage, key = map(Path, sys.argv[1:4])
partition = sys.argv[4]
variant = sys.argv[5]
assert variant in {"rootless", "nova"}
assert partition in {"boot", "vendor"}
workspace = archive.parent.parent
repository = workspace.parent
sys.path[:0] = [str(repository / "tools"), str(repository / "final-kernel-pipeline")]
import avbtool
from image_layout import boot_parts, rebuild_boot

avb = avbtool.Avb()
tool = repository / "tools/avbtool.py"
base_root = workspace / "wallet-on-isolated-als-signed/vbmeta_a.img"
base_boot = repository / "kpm-comparison-20261116/control-no-kpm-v2/boot.img"
base_vendor = workspace / "wallet-on-isolated-als-signed/vendor_a.img"
base_dlkm = workspace / "als-isolated-signed/vendor_dlkm_a.img"
verify_hash = {
    base_root: "c67f1b0f32b4f814030b3c6746ea6a9789f57e48b27483f7bdb80a3bcb6743ca",
    base_boot: "a5cabaccd441e3a20712c8bdae99ce64bd9f476a48d0ca075c6ba52869945dda",
    base_vendor: "55a9aa17524c573a27ae7427a61b36854700cbd07a87f34a72b89f9619b1367e",
    base_dlkm: "4c4ab139c1cd0227ac388274997e177a775b51198a2479babfede845c023245e",
}


def digest(path):
    with path.open("rb") as handle:
        return hashlib.file_digest(handle, "sha256").hexdigest()


def run(*args):
    subprocess.run([str(item) for item in args], check=True)


def read_avb(path):
    image = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, header, entries, _ = avb._parse_image(image)
        image.seek(footer.vbmeta_offset if footer else 0)
        data = image.read(header.SIZE + header.authentication_data_block_size + header.auxiliary_data_block_size)
        assert avbtool.verify_vbmeta_signature(header, data), path
        offset = header.SIZE + header.authentication_data_block_size + header.public_key_offset
        return header, entries, data[offset:offset + header.public_key_size]
    finally:
        image._image.close()


def one(entries, name, kind):
    value, = [item for item in entries if isinstance(item, kind) and item.partition_name == name]
    return value


assert subprocess.check_output(["findmnt", "-T", stage.parent, "-no", "FSTYPE"], text=True).strip() == "ext4"
for path, sha in verify_hash.items():
    assert digest(path) == sha, path
stage.mkdir()
parent, original_entries, parent_key = read_avb(base_root)
public_key = avbtool.RSAPublicKey(str(key)).encode()
assert public_key == parent_key and parent.flags == 0 and parent.public_key_metadata_size == 0

base = base_boot if partition == "boot" else base_vendor
kind = avbtool.AvbHashDescriptor if partition == "boot" else avbtool.AvbHashtreeDescriptor
old_header, leaf_entries, _ = read_avb(base)
original = one(leaf_entries, partition, kind)
assert original.encode() == one(original_entries, partition, kind).encode()
assert old_header.flags == original.flags == 0
payload = stage / (partition + ".img")
common = [
    "--image", payload, "--partition_size", base.stat().st_size,
    "--partition_name", partition, "--hash_algorithm", original.hash_algorithm,
    "--salt", original.salt.hex(), "--algorithm", "SHA256_RSA2048", "--key", key,
    "--rollback_index", old_header.rollback_index, "--rollback_index_location", old_header.rollback_index_location,
    "--flags", old_header.flags, "--internal_release_string", old_header.release_string,
]
if partition == "boot":
    proof = json.loads((archive / f"{variant}-offline-verification.json").read_text())
    replacement = archive / f"Image-{variant}-OFFLINE"
    assert proof["status"] == "offline_verified" and digest(replacement) == proof["compiled_image_sha256"]
    kernel = replacement.read_bytes()
    old_image = base_boot.read_bytes()
    old_header_bytes, _, old_ramdisk = boot_parts(old_image)
    payload.write_bytes(rebuild_boot(old_image, kernel))
    run(sys.executable, tool, "add_hash_footer", *common)
    new_header_bytes, built, new_ramdisk = boot_parts(payload.read_bytes())
    expected_header = bytearray(old_header_bytes)
    struct.pack_into("<I", expected_header, 8, len(kernel))
    assert built == kernel and new_header_bytes == expected_header and new_ramdisk == old_ramdisk
else:
    proof = json.loads((archive / "camera-framework-buffers-vendor-verification.json").read_text())
    replacement = stage.parent / "camera-framework-buffers/vendor.payload.img"
    assert proof["baseline_sha256"] == verify_hash[base_vendor]
    assert proof["changed_paths"] == ["etc/camera/camxoverridesettings.txt"]
    assert digest(replacement) == proof["unsigned_payload_sha256"]
    shutil.copyfile(replacement, payload)
    assert not original.fec_size and original.hash_block_size == original.data_block_size
    maximum = int(subprocess.check_output([
        sys.executable, str(tool), "add_hashtree_footer", "--calc_max_image_size",
        "--partition_size", str(base.stat().st_size), "--block_size", str(original.data_block_size),
        "--hash_algorithm", original.hash_algorithm, "--do_not_generate_fec",
    ], text=True))
    assert payload.stat().st_size <= maximum
    run(sys.executable, tool, "add_hashtree_footer", *common,
        "--block_size", original.data_block_size, "--do_not_generate_fec")

assert payload.stat().st_size == base.stat().st_size
run(sys.executable, tool, "verify_image", "--image", payload, "--key", key)
built_header, entries, built_key = read_avb(payload)
updated = one(entries, partition, kind)
assert built_key == parent_key and built_header.flags == old_header.flags and original.encode() != updated.encode()

root_descriptors = [updated if item is one(original_entries, partition, kind) else item for item in original_entries]
blob = avb._generate_vbmeta_blob(
    algorithm_name="SHA256_RSA2048", key_path=str(key), public_key_metadata_path=None,
    descriptors=root_descriptors, chain_partitions=None, rollback_index=parent.rollback_index,
    flags=parent.flags, rollback_index_location=parent.rollback_index_location, props=None,
    props_from_file=None, kernel_cmdlines=None, setup_rootfs_from_kernel=None,
    ht_desc_to_setup=None, include_descriptors_from_image=None, signing_helper=None,
    signing_helper_with_files=None, release_string=parent.release_string,
    append_to_release_string=None, required_libavb_version_minor=parent.required_libavb_version_minor,
)
head_file = stage / "vbmeta.img"
assert len(blob) <= base_root.stat().st_size
head_file.write_bytes(blob + bytes(base_root.stat().st_size - len(blob)))
candidate, new_entries, candidate_key = read_avb(head_file)
assert candidate_key == parent_key
for attr in ("algorithm_type", "flags", "rollback_index", "rollback_index_location",
             "required_libavb_version_major", "required_libavb_version_minor", "release_string"):
    assert getattr(candidate, attr) == getattr(parent, attr), attr
assert len(new_entries) == len(original_entries)
changed = [b.partition_name for a, b in zip(original_entries, new_entries) if a.encode() != b.encode()]
assert changed == [partition]
assert one(new_entries, partition, kind).encode() == updated.encode()
image = avbtool.ImageHandler(str(head_file), read_only=True)
try:
    assert updated.verify(str(stage), ".img", {}, image, False)
finally:
    image._image.close()

destination = archive / (f"{variant}-boot-offline")
destination.mkdir()
outputs = {}
for obj in (payload, head_file):
    target = destination / (obj.stem + "_a.img")
    shutil.copyfile(obj, target)
    assert digest(target) == digest(obj)
    outputs[target.name] = {"sha256": digest(target), "bytes": target.stat().st_size}
report = {"scope": partition, "status": "SIGNATURE_AND_PAYLOAD_VERIFIED_OFFLINE",
          "outputs": outputs, "same_root_key_used_by_live_baseline": True, "root_flags": 0,
          "changed_descriptors": changed, "device_tested": False,
          "rollback": {base.name if partition == "vendor" else "boot_a.img": verify_hash[base],
                       "vbmeta_a.img": verify_hash[base_root]}}
if partition == "boot":
    report["ramdisk_and_other_boot_header_fields_preserved"] = True
(destination / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report, indent=2))

