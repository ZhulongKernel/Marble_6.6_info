"""Verify the complete AVB chain of the A-slot read-back set."""

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

base, captured, evidence = map(Path, sys.argv[1:])
sys.path[:0] = [str(base / "tools"), str(base / "final-kernel-pipeline")]
import avbtool
from image_layout import boot_parts

def contents(path):
    reader = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, header, descriptors, _ = avbtool.Avb()._parse_image(reader)
        offset = footer.vbmeta_offset if footer else 0
        reader.seek(offset)
        binary = reader.read(header.SIZE + header.authentication_data_block_size + header.auxiliary_data_block_size)
        assert avbtool.verify_vbmeta_signature(header, binary), f"Invalid vbmeta signature: {path.name}"
        key_offset = header.SIZE + header.authentication_data_block_size + header.public_key_offset
        return header, descriptors, binary[key_offset:key_offset + header.public_key_size]
    finally:
        reader._image.close()

p = base / "marble-dynamic-cardzip/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip"
_, kernel, _ = boot_parts((captured / "boot.img").read_bytes())
with zipfile.ZipFile(p) as package:
    assert kernel == package.read("kernels/nova"), "Boot does not contain the selected Nova kernel"
    profile = json.loads(package.read("profile.json"))
with (captured / "recovery.img").open("rb") as stream:
    assert hashlib.file_digest(stream, "sha256").hexdigest() == profile["recovery_sha256"], "Skyward r20 mismatch"
original, reference, _ = contents(base / "stock/vbmeta.img")
signing, descriptors, installed_key = contents(captured / "vbmeta.img")
assert signing.flags == original.flags == 0
assert signing.rollback_index == original.rollback_index and signing.rollback_index_location == original.rollback_index_location
assert len(descriptors) == len(reference)
expected_changes = {"boot", "dtbo", "vendor_boot", "vendor", "vendor_dlkm", "recovery"}
changed = set()
for old, new in zip(reference, descriptors):
    assert type(old) == type(new)
    if old.encode() != new.encode():
        changed.add(getattr(new, "partition_name", None))
assert changed == expected_changes, changed
with tempfile.TemporaryDirectory(prefix="marble-readback-avb-") as temp:
    folder = Path(temp)
    args = []
    pins = {}
    for descriptor in descriptors:
        if not isinstance(descriptor, avbtool.AvbChainPartitionDescriptor):
            continue
        name = descriptor.partition_name
        assert name in {"recovery", "vbmeta_system"}
        child, _, child_key = contents(captured / f"{name}.img")
        assert descriptor.public_key == child_key, name
        assert descriptor.rollback_index_location == (1 if name == "recovery" else 2)
        key = folder / (name + ".avbpubkey")
        key.write_bytes(child_key)
        args += ["--expected_chain_partition", f"{name}:{descriptor.rollback_index_location}:{key}"]
        pins[name] = {"key_sha1": hashlib.sha1(child_key).hexdigest(), "rollback_index": child.rollback_index}
    assert set(pins) == {"recovery", "vbmeta_system"}
    partition_report = json.loads((evidence / "postinstall-partitions.json").read_text())
    for image in captured.glob("*.img"):
        (folder / image.name).symlink_to(image.resolve(strict=True))
    for name in ("system", "system_ext", "product", "odm", "mi_ext"):
        assert partition_report[name]["same_as_preinstall"], name
        (folder / f"{name}.img").symlink_to(base / "stock" / f"{name}.img")
    with (evidence / "a-slot-full-avb.log").open("w") as log:
        result = subprocess.run([sys.executable, base / "tools/avbtool.py", "verify_image", "--follow_chain_partitions",
                                 "--image", folder / "vbmeta.img", *args],
                                stdout=log, stderr=subprocess.STDOUT, check=False)
    assert result.returncode == 0, "AVB readback verification failed"
log = (evidence / "a-slot-full-avb.log").read_text()
verified = {line.split(":", 1)[0] for line in log.splitlines() if ": Successfully verified " in line}
assert expected_changes | {"system", "system_ext", "product", "odm", "mi_ext", "vbmeta_system"} <= verified, verified
(evidence / "a-slot-full-avb.json").write_text(json.dumps({
    "kernel": "SukiSU Nova", "recovery": "Skyward r20", "vbmeta_flags": signing.flags,
    "vbmeta_public_key_sha1": hashlib.sha1(installed_key).hexdigest(), "chains": pins,
    "verified": sorted(verified)
}, indent=2) + "\n")
print("A-slot readback: Nova kernel, exact Skyward r20, and complete pinned AVB chain verified", flush=True)

