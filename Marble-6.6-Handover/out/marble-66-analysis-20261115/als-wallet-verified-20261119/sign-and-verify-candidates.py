"""Sign one Marble candidate partition and its exact active-slot AVB descriptions."""
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys

out, work, key = map(Path, sys.argv[1:4])
category = sys.argv[4]
override = Path(sys.argv[5]) if len(sys.argv) > 5 else None
variant = "als-v2" if category == "als" and override else category
assert category in ("als", "wallet")
archive = out.parent
sys.path.insert(0, str(archive / "tools"))
import avbtool

avb = avbtool.Avb()
tool = archive / "tools/avbtool.py"
rollback = out / "rollback"
base_root = rollback / "vbmeta_a.img"
base_vendor = rollback / "vendor_a.img"
base_dlkm = rollback / "vendor_dlkm_a.img"
base_recovery = rollback / "recovery-skyward-marble-6.6-fastbootd-r16-OFFLINE.img"
base_system = rollback / "vbmeta_system_a.img"

BASELINE = {
    base_root: "732decdd6cabc5dd76cda7759704631f6a21b3cd096cc21125faddfa3a09c9e3",
    base_vendor: "f0c3b531d76f41ee25eda07e31bed4cff44a16672d2bb285b53d07abf3419f60",
    base_dlkm: "853c6348dc15ce2c88000086121cc48041e2f07f57962dbc403fb44cbdc52719",
    base_recovery: "f76aa2536903699d864394a938e4b0ace799d2fdfa098a7555ea8bd03a7fc5dc",
    base_system: "19257a52de8eafe1af783e2ca9e3a98e1a643533e567521bb5721939f9d0dcd5",
}

def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()

def run(*args):
    subprocess.run([str(a) for a in args], check=True)

def parse(path):
    image = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, h, ds, _ = avb._parse_image(image)
        image.seek(footer.vbmeta_offset if footer else 0)
        auth_end = h.SIZE + h.authentication_data_block_size
        blob = image.read(auth_end + h.auxiliary_data_block_size)
        start = auth_end + h.public_key_offset
        assert avbtool.verify_vbmeta_signature(h, blob), path
        return h, ds, blob[start:start+h.public_key_size]
    finally:
        image._image.close()

def descriptor(items, name, kind):
    match, = [x for x in items if isinstance(x, kind) and x.partition_name == name]
    return match

def check_payload(desc, directory, image):
    reader = avbtool.ImageHandler(str(image), read_only=True)
    try:
        assert desc.verify(str(directory), ".img", {}, reader, False)
    finally:
        reader._image.close()

assert subprocess.check_output(["findmnt", "-T", work.parent, "-no", "FSTYPE"],
                               text=True).strip() == "ext4"
for image, digest in BASELINE.items():
    assert sha(image) == digest, image
work.mkdir()
verified_key = avbtool.RSAPublicKey(str(key)).encode()
old_root, old_items, old_key = parse(base_root)
assert old_root.algorithm_type == 1 and old_root.flags == 0
assert old_root.public_key_metadata_size == 0
chain_cls = avbtool.AvbChainPartitionDescriptor
sys_chain = descriptor(old_items, "vbmeta_system", chain_cls)
assert parse(base_system)[2] == sys_chain.public_key
recovery_chain = descriptor(old_items, "recovery", chain_cls)
rec_header, rec_desc, _ = parse(base_recovery)
assert rec_header.algorithm_type == 0
(work / "recovery.img").symlink_to(base_recovery)
check_payload(descriptor(rec_desc, "recovery", avbtool.AvbHashDescriptor), work, base_recovery)

tree_cls = avbtool.AvbHashtreeDescriptor
base = base_dlkm if category == "als" else base_vendor
partition = "vendor_dlkm" if category == "als" else "vendor"
prev, prev_items, prev_key = parse(base)
prior_tree, = prev_items
assert prev_key == old_key and prev.flags == prior_tree.flags == 0
assert prior_tree.encode() == descriptor(old_items, partition, tree_cls).encode()
assert prior_tree.fec_size == 0 and prior_tree.hash_block_size == prior_tree.data_block_size
payload = work / (partition + ".img")
if category == "als":
    if override:
        unsigned = override
        log = (unsigned.parent / "erofs-verification.log").read_text()
        assert sha(unsigned) == json.loads(log[log.index("\n{"):])["sha256"]
    else:
        unsigned = archive / "als-wallet-offline-20261119/vendor_dlkm-als-OFFLINE-UNSIGNED.img"
        assert sha(unsigned) == "dffc434862417aedd498842da07e0dbdd2233d27c153c3d458d82f46ea55644a"
    shutil.copyfile(unsigned, payload)
    run(sys.executable, tool, "erase_footer", "--image", payload)
else:
    manifest = json.loads((out / "wallet-vendor-verification.json").read_text())
    unsigned = work.parent / "wallet" / manifest.get("repacked_filename", "vendor.payload.img")
    assert sha(unsigned) == manifest["unsigned_payload_sha256"]
    shutil.copyfile(unsigned, payload)

size = base.stat().st_size
base_size = size
while True:
    maximum = subprocess.check_output([
        sys.executable, str(tool), "add_hashtree_footer", "--calc_max_image_size",
        "--partition_size", str(size), "--block_size", str(prior_tree.data_block_size),
        "--hash_algorithm", prior_tree.hash_algorithm, "--do_not_generate_fec",
    ], text=True)
    if payload.stat().st_size <= int(maximum):
        break
    size += 1048576
    assert size - base_size <= 10485760
layout = (out / "lpdump-and-boot-state.txt").read_text()
limit = int(re.search(r"Name: qti_dynamic_partitions_a\s+Maximum size: (\d+) bytes", layout)[1])
active = sum((int(last) - int(first)) * 512 for first, last, name in
             re.findall(r"^super: (\d+) \.\. (\d+): (\w+)", layout, re.M) if name.endswith("_a"))
assert 0 <= size - base_size <= limit - active
run(sys.executable, tool, "add_hashtree_footer", "--image", payload, "--partition_size", size,
    "--partition_name", partition, "--hash_algorithm", prior_tree.hash_algorithm,
    "--salt", prior_tree.salt.hex(), "--block_size", prior_tree.data_block_size,
    "--do_not_generate_fec", "--algorithm", "SHA256_RSA2048", "--key", key,
    "--rollback_index", prev.rollback_index, "--rollback_index_location", prev.rollback_index_location,
    "--flags", prev.flags, "--internal_release_string", prev.release_string)
run(sys.executable, tool, "verify_image", "--image", payload, "--key", key)
header, new_items, payload_key = parse(payload)
new_tree, = new_items
assert payload_key == verified_key and header.flags == new_tree.flags == 0
assert new_tree.root_digest != prior_tree.root_digest
assert new_tree.salt == prior_tree.salt and new_tree.hash_algorithm == prior_tree.hash_algorithm

destination = out / (variant + "-signed")
destination.mkdir()
target_image = destination / (partition + "_a.img")
shutil.copyfile(payload, target_image)
assert sha(target_image) == sha(payload)
variants = {"vbmeta_a.img": {partition: new_tree}}
if category == "wallet":
    als_image = out / "als-v2-signed/vendor_dlkm_a.img"
    assert parse(als_image)[2] == verified_key
    als_tree = descriptor(parse(als_image)[1], "vendor_dlkm", tree_cls)
    (work / "vendor_dlkm.img").symlink_to(als_image)
    variants["vbmeta_after_als_a.img"] = {**variants["vbmeta_a.img"], "vendor_dlkm": als_tree}
verified_variants = {}
for filename, substitutions in variants.items():
    descriptors = [
        substitutions.get(d.partition_name, d) if isinstance(d, tree_cls) else d
        for d in old_items
    ]
    data = avb._generate_vbmeta_blob(
        algorithm_name="SHA256_RSA2048", key_path=str(key), public_key_metadata_path=None,
        descriptors=descriptors, chain_partitions=None, rollback_index=old_root.rollback_index,
        flags=old_root.flags, rollback_index_location=old_root.rollback_index_location,
        props=None, props_from_file=None, kernel_cmdlines=None, setup_rootfs_from_kernel=None,
        ht_desc_to_setup=None, include_descriptors_from_image=None, signing_helper=None,
        signing_helper_with_files=None, release_string=old_root.release_string,
        append_to_release_string=None, required_libavb_version_minor=old_root.required_libavb_version_minor,
    )
    assert len(data) <= base_root.stat().st_size
    signed_root = destination / filename
    signed_root.write_bytes(data + bytes(base_root.stat().st_size - len(data)))
    candidate_root, candidate_items, root_key = parse(signed_root)
    assert root_key == verified_key
    for field in ("algorithm_type", "flags", "required_libavb_version_major", "required_libavb_version_minor",
                  "rollback_index", "rollback_index_location", "release_string", "public_key_metadata_size"):
        assert getattr(candidate_root, field) == getattr(old_root, field), field
    assert len(candidate_items) == len(old_items)
    changed = {c.partition_name for b, c in zip(old_items, candidate_items) if b.encode() != c.encode()}
    assert changed == substitutions.keys()
    for p in changed:
        check_payload(descriptor(candidate_items, p, tree_cls), work, signed_root)
    verified_variants[filename] = {"sha256": sha(signed_root), "changed_descriptors": sorted(changed)}

report = {
    "category": category,
    "payload": {"file": target_image.name, "sha256": sha(target_image), "size": size, "original_size": base_size},
    "roots": verified_variants,
    "baseline_root_public_key_sha1": hashlib.sha1(old_key).hexdigest(),
    "candidate_root_public_key_sha1": hashlib.sha1(verified_key).hexdigest(),
    "same_root_key": verified_key == old_key,
    "root_flags": 0,
    "changed_hash_trees_fully_verified": True,
    "unmodified_root_descriptors_preserved": True,
    "existing_vbmeta_system_signer_verified": True,
    "existing_r16_payload_hash_verified": True,
    "existing_r16_unsigned_chain_preserved": True,
    "dynamic_group_free_before_bytes": limit - active,
    "bootloader_acceptance_tested": False,
}
(destination / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report, indent=2))


