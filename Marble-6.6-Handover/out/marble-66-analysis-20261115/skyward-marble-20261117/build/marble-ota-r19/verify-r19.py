"""Compare r19 with r18 and verify the Recovery-only AVB chain offline."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile


root, r18, image, key = map(Path, sys.argv[1:])
sys.path[:0] = [str(root / "final-kernel-pipeline"), str(root / "tools")]
from image_layout import boot_parts, parse_cpio, raw_cpio
import avbtool


def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def parse(path):
    reader = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, header, descriptors, _ = avbtool.Avb()._parse_image(reader)
        reader.seek((footer.vbmeta_offset if footer else 0) + header.SIZE +
                    header.authentication_data_block_size + header.public_key_offset)
        return footer, header, descriptors, reader.read(header.public_key_size)
    finally:
        reader._image.close()


def avb(*args):
    return subprocess.check_output([sys.executable, str(root / "tools/avbtool.py"), *map(str, args)],
                                   text=True)


preflight = r18 / "recovery-only-preflight"
previous = preflight / "recovery-r18-aosp-chain.img"
vbmeta = preflight / "vbmeta_a.img"
assert sha(previous) == "9bfdac813aea4451ea713072c38af2443926816621b55dc4769abcabf310bd87"
assert sha(vbmeta) == "c67f1b0f32b4f814030b3c6746ea6a9789f57e48b27483f7bdb80a3bcb6743ca"
old, new = [boot_parts(path.read_bytes()) for path in (previous, image)]
assert (old[0][:12], old[0][16:], old[1]) == (new[0][:12], new[0][16:], new[1])
before, after = [parse_cpio(raw_cpio(parts[2])) for parts in (old, new)]
assert before.keys() == after.keys()
changed = sorted(name for name in before if before[name] != after[name])
assert changed == ["system/bin/recovery"], changed
binary = after[changed[0]][1]
assert binary[:20] == before[changed[0]][1][:20] and binary[:6] == bytes.fromhex("7f454c460201")
for tag in (b"/tmp/skyward-recovery.log", b"/tmp/skyward-update-engine.log",
            b"/metadata released to update_engine", b"/metadata mounted again; OTA result:"):
    assert tag in binary, tag

_, root_header, descriptors, _ = parse(vbmeta)
chain, = [d for d in descriptors if isinstance(d, avbtool.AvbChainPartitionDescriptor) and d.partition_name == "recovery"]
_, old_header, _, old_key = parse(previous)
assert root_header.flags == old_header.flags == 0
assert chain.rollback_index_location == 1 and old_header.rollback_index == 1
assert avbtool.RSAPublicKey(str(key)).encode() == chain.public_key == old_key
footer, draft, descriptors, _ = parse(image)
assert draft.algorithm_type == 0
leaf, = descriptors
assert leaf.partition_name == "recovery"
size = image.stat().st_size
assert size == previous.stat().st_size == 104857600
with image.open("rb") as file:
    payload = file.read(footer.original_image_size)
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="r19-avb-") as temp:
    target = Path(temp) / "recovery.img"
    target.write_bytes(payload)
    avb("add_hash_footer", "--image", target, "--partition_size", size, "--partition_name", "recovery",
        "--algorithm", "SHA256_RSA4096", "--key", key, "--rollback_index", old_header.rollback_index,
        "--hash_algorithm", leaf.hash_algorithm, "--salt", leaf.salt.hex())
    verification = avb("verify_image", "--image", target, "--key", key)
    out_footer, out_header, out_desc, out_key = parse(target)
    assert out_footer.original_image_size == len(payload) and out_desc[0].encode() == leaf.encode()
    assert out_key == chain.public_key and out_header.rollback_index == 1 and out_header.flags == 0
    with target.open("rb") as file:
        assert file.read(len(payload)) == payload
    output = image.with_name("recovery-skyward-marble-6.6-ota-r19-AOSP-CHAIN-OFFLINE.img")
    with output.open("xb") as file:
        file.write(target.read_bytes())
    assert sha(output) == sha(target)

print(json.dumps({
    "signed_candidate": output.name,
    "sha256": sha(output),
    "bytes": size,
    "changed_ramdisk_entries_vs_r18": changed,
    "recovery_key_matches_captured_vbmeta": True,
    "rollback_index": out_header.rollback_index,
    "unsigned_payload_bytes_preserved": True,
    "captured_vbmeta_sha256": sha(vbmeta),
    "exact_signed_r18_rollback_sha256": sha(previous),
    "avb_signature_and_hash_verified": "Successfully verified sha256 hash" in verification,
    "device_tested": False,
}, indent=2))
