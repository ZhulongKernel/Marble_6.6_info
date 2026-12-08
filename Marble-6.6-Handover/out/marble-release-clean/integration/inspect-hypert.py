"""Report independent AVB and 5.10 profile failures from read-only captures."""
import hashlib
import json
from pathlib import Path
import struct
import sys
import zlib

root = Path(__file__).resolve().parents[2]
reference = root / "marble-66-analysis-20261115"
captures = Path(__file__).resolve().parent / "hypert-readonly"
sys.path.insert(0, str(reference / "tools"))
import avbtool

# Capacities recorded using blockdev --getsize64 in the current recovery.
sizes = {"mi_ext": 52584448, "odm": 22876160, "product": 3744129024,
         "system": 972640256, "system_ext": 927154176, "vendor": 1619030016,
         "vendor_dlkm": 28925952}
result = {}
descriptors = {}
for name in ("vbmeta", "vbmeta_system"):
    data = (captures / f"{name}.img").read_bytes()
    hdr = avbtool.AvbVBMetaHeader(data[:avbtool.AvbVBMetaHeader.SIZE])
    reader = avbtool.ImageHandler(str(captures / f"{name}.img"), read_only=True)
    try:
        _, _, ds, _ = avbtool.Avb()._parse_image(reader)
    finally:
        reader._image.close()
    signed_size = hdr.SIZE + hdr.authentication_data_block_size + hdr.auxiliary_data_block_size
    # Only a scratch copy of the header is tested here. No image is generated.
    flags_zero = bytearray(data[:signed_size])
    struct.pack_into(">I", flags_zero, 120, 0)
    result[name] = {"flags": hdr.flags, "public_key_metadata_size": hdr.public_key_metadata_size,
                    "signature_valid": bool(avbtool.verify_vbmeta_signature(hdr, data[:signed_size])),
                    "signature_valid_if_only_flags_restored_to_zero":
                        bool(avbtool.verify_vbmeta_signature(
                            avbtool.AvbVBMetaHeader(flags_zero[:hdr.SIZE]), bytes(flags_zero)))}
    descriptors.update({d.partition_name: d for d in ds if hasattr(d, "partition_name")})

for name in ("boot", "vendor_boot", "dtbo"):
    path = captures / f"{name}.img"
    data = path.read_bytes()
    d = descriptors[name]
    expected = (reference / "stock" / path.name).read_bytes()
    result[name] = {"matches_stock_payload": data[:d.image_size] == expected[:d.image_size],
                    "matches_installed_descriptor": hashlib.new(d.hash_algorithm, d.salt + data[:d.image_size]).digest() == d.digest,
                    "partition_bytes": len(data), "descriptor_image_bytes": d.image_size}
    if name == "boot":
        import re
        size = struct.unpack_from("<I", data, 8)[0]
        kernel = data[4096:4096 + size]
        if kernel[:2] == b"\x1f\x8b":
            kernel = zlib.decompress(kernel, 31)
        releases = re.findall(rb"Linux version ([^ ()\x00]+) \(", kernel)
        result[name]["kernel_releases"] = sorted({version.decode("ascii", "replace") for version in releases})

for name, capacity in sizes.items():
    d = descriptors[name]
    required = max(d.image_size, d.tree_offset + d.tree_size,
                   d.fec_offset + d.fec_size if d.fec_size else 0)
    result[name] = {"descriptor_payload_bytes": d.image_size, "required_bytes": required,
                    "partition_bytes": capacity, "descriptor_fits": required <= capacity}
print(json.dumps(result, indent=2))
