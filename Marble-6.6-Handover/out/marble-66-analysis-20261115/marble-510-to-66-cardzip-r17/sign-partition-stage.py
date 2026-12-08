"""Verify newly generated driver images with the current base's AVB layout."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys


here = Path(__file__).resolve().parent
sys.path.insert(0, str(here.parent / "tools"))
import avbtool


def parse(path):
    image = avbtool.ImageHandler(str(path), read_only=True)
    try:
        return avbtool.Avb()._parse_image(image)
    finally:
        image._image.close()


def command(*args, quiet=False):
    return subprocess.run([str(arg) for arg in args], check=True, stdout=subprocess.PIPE if quiet else None,
                          text=True).stdout


def avb(*args, quiet=False):
    return command(sys.executable, here.parent / "tools/avbtool.py", *args, quiet=quiet)


def replace(descriptors, new):
    matches = [i for i, item in enumerate(descriptors) if type(item) is type(new) and item.partition_name == new.partition_name]
    index, = matches
    descriptors[index] = new


def embedded_key(path):
    footer, header, _, _ = parse(path)
    offset = (footer.vbmeta_offset if footer else 0) + header.SIZE
    with path.open("rb") as stream:
        stream.seek(offset + header.authentication_data_block_size + header.public_key_offset)
        return stream.read(header.public_key_size)


parser = argparse.ArgumentParser()
parser.add_argument("stock", type=Path)
parser.add_argument("staged", type=Path)
parser.add_argument("out", type=Path)
parser.add_argument("--key", type=Path, required=True)
parser.add_argument("--dlkm-limit", type=int, required=True)
args = parser.parse_args()
base, stage, out = (path.resolve() for path in (args.stock, args.staged, args.out))
assert command("findmnt", "-T", out.parent, "-no", "FSTYPE", quiet=True).strip() == "ext4"
out.mkdir()
_, header, descriptors, _ = parse(base / "vbmeta.img")
assert header.flags == 0 and header.public_key_metadata_size == 0
assert {d.partition_name for d in descriptors if isinstance(d, avbtool.AvbChainPartitionDescriptor)} == {
    "recovery", "vbmeta_system"}
root_blob = out / "vbmeta.img"
report = {}
for name in ("vendor_boot", "vendor", "vendor_dlkm"):
    source = base / f"{name}.img"
    dest = out / source.name
    old, = [item for item in descriptors if getattr(item, "partition_name", None) == name]
    limit = args.dlkm_limit if name == "vendor_dlkm" else source.stat().st_size
    assert limit > 0 and limit % 4096 == 0 and old.flags == 0
    shutil.copyfile(stage / source.name, dest)
    common = ("--partition_size", limit, "--partition_name", name,
              "--hash_algorithm", old.hash_algorithm, "--salt", old.salt.hex())
    if name == "vendor_boot":
        avb("add_hash_footer", "--image", dest, *common)
    else:
        assert old.data_block_size == old.hash_block_size == 4096
        size = avb("add_hashtree_footer", "--calc_max_image_size", "--do_not_generate_fec", *common, quiet=True)
        assert dest.stat().st_size <= int(size.strip()), (name, dest.stat().st_size, limit)
        avb("add_hashtree_footer", "--image", dest, "--do_not_generate_fec", *common)
    new, = parse(dest)[2]
    replace(descriptors, new)
    with dest.open("rb") as opened:
        report[name] = {"bytes": dest.stat().st_size, "sha256": hashlib.file_digest(opened, "sha256").hexdigest()}

packed = avbtool.Avb()._generate_vbmeta_blob(
    algorithm_name="SHA256_RSA2048", key_path=str(args.key.resolve()), public_key_metadata_path=None,
    descriptors=descriptors, chain_partitions=None, rollback_index=header.rollback_index,
    flags=header.flags, rollback_index_location=header.rollback_index_location, props=None, props_from_file=None,
    kernel_cmdlines=None, setup_rootfs_from_kernel=None, ht_desc_to_setup=None, include_descriptors_from_image=None,
    signing_helper=None, signing_helper_with_files=None, release_string=header.release_string,
    append_to_release_string=None, required_libavb_version_minor=header.required_libavb_version_minor,
)
root_blob.write_bytes(packed.ljust(max(131072, (base / "vbmeta.img").stat().st_size), b"\0"))
for name in ("boot", "dtbo", "recovery", "system", "system_ext", "product", "odm", "mi_ext", "vbmeta_system"):
    target = base / f"{name}.img"
    assert target.is_file(), target
    (out / target.name).symlink_to(target)
assert embedded_key(root_blob) == avbtool.RSAPublicKey(str(args.key.resolve())).encode()
for item in descriptors:
    if isinstance(item, avbtool.AvbChainPartitionDescriptor):
        assert embedded_key(out / f"{item.partition_name}.img") == item.public_key, item.partition_name
verification = avb("verify_image", "--image", root_blob, "--follow_chain_partitions", quiet=True)
assert all(f"{name}:" in verification for name in report)
(out / "avb-verification.log").write_text(verification)
(out / "driver-stage.json").write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report, indent=2))
