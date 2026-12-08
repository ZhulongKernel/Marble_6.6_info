"""Compare the verified Android 15 OS2 full OTA with the existing Marble recipe."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import struct
import sys
import tempfile
import zipfile
import zlib

here = Path(__file__).resolve().parent
base = here.parents[1] / "marble-66-analysis-20261115"
sys.path[:0] = [str(base / name) for name in ("tools", "final-kernel-pipeline")]
import avbtool
from image_layout import parse_cpio, raw_cpio, vendor_parts

spec = importlib.util.spec_from_file_location("recipes", base / "marble-510-to-66-cardzip-r17/partition-recipes.py")
recipes = importlib.util.module_from_spec(spec)
spec.loader.exec_module(recipes)


def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def avb(path):
    reader = avbtool.ImageHandler(str(path), read_only=True)
    try:
        foot, hdr, descriptors, _ = avbtool.Avb()._parse_image(reader)
        reader.seek(foot.vbmeta_offset if foot else 0)
        signed = reader.read(hdr.SIZE + hdr.authentication_data_block_size + hdr.auxiliary_data_block_size)
        return {"flags": hdr.flags, "signature_valid": bool(avbtool.verify_vbmeta_signature(hdr, signed)),
                "descriptors": {d.partition_name: type(d).__name__ for d in descriptors if hasattr(d, "partition_name")}}
    finally:
        reader._image.close()


def status_for(entries, actions):
    return [name for name, action in actions.items() if entries.get(name) != action["old"]]


def inspect(args):
    archive = json.loads((here / "os2-ota-manifest.json").read_text())
    expected = {row["name"]: row for row in archive["partitions"]}
    assert archive["incremental"] is False
    names = ("boot", "dtbo", "vbmeta", "vbmeta_system", "vendor_boot", "vendor_dlkm", "vendor")
    images = {n: args.images / f"{n}.img" for n in names}
    available = {n: path for n, path in images.items() if path.is_file()}
    verified = {}
    for n, path in available.items():
        size = path.stat().st_size
        digest = sha(path)
        assert (size, digest) == (expected[n]["size"], expected[n]["sha256"]), n
        verified[n] = {"bytes": size, "sha256": digest}
    assert set(available) >= {"boot", "dtbo", "vbmeta", "vbmeta_system", "vendor_boot", "vendor_dlkm"}
    with zipfile.ZipFile(args.components) as pack:
        recipe = json.loads(pack.read("recipe.json"))
    result = {"source": "OS2.0.215.0.VMRCNXM full OTA", "verified_images": verified}
    for n in ("vbmeta", "vbmeta_system"):
        result[n] = avb(images[n])
        assert result[n]["signature_valid"], n
    boot = images["boot"].read_bytes()
    size, ramdisk_size = struct.unpack_from("<II", boot, 8)
    kernel = boot[4096:4096 + size]
    if kernel[:2] == b"\x1f\x8b":
        kernel = zlib.decompress(kernel, 31)
    result["boot"] = {"release": re.search(rb"Linux version ([456]\.[^ ()\x00]+) \(", kernel).group(1).decode(),
                      "header_version": struct.unpack_from("<I", boot, 40)[0],
                      "ramdisk_bytes": ramdisk_size}
    old_dtbo = (base / "stock/dtbo.img").read_bytes()
    dtbo = images["dtbo"].read_bytes()
    total = struct.unpack_from(">I", dtbo, 4)[0]
    result["dtbo"] = {"count": struct.unpack_from(">I", dtbo, 16)[0],
                      "equals_os3_table": dtbo[:total] == old_dtbo[:total] and dtbo[:8] == old_dtbo[:8]}
    _, ramdisk, dtb, table, config = vendor_parts(images["vendor_boot"].read_bytes())
    _, stock_ramdisk, _, stock_table, stock_config = vendor_parts((base / "stock/vendor_boot.img").read_bytes())
    rows, stock_rows = (parse_cpio(raw_cpio(value)) for value in (ramdisk, stock_ramdisk))
    diffs = sorted(rel for rel in rows.keys() | stock_rows.keys() if not rel.startswith("lib/modules/")
                   and (rows.get(rel) or (None, None))[1] != (stock_rows.get(rel) or (None, None))[1])
    expected_boot = recipe["vendor_boot"]
    result["vendor_boot"] = {"dtb_matches": recipes.digest(dtb) == expected_boot["dtb_sha256"],
                             "same_fragment_metadata": table[4:] == stock_table[4:],
                             "same_bootconfig": config == stock_config,
                             "changed_non_driver_files": diffs,
                             "recipe_entries": len(expected_boot["paths"]),
                             "changed_from_recipe_base": status_for(
                                 {n: recipes.digest(body) for n, (_, body) in rows.items()}, expected_boot["paths"])}
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-os2-survey-") as scratch:
        for n in ("vendor_dlkm", "vendor"):
            if n not in available:
                continue
            with recipes.mounted(images[n], Path(scratch)) as mount:
                inventory = recipes.inventory(mount)
            actions = recipe["filesystem"][n]
            result[n] = {"recipe_entries": len(actions),
                         "changed_from_recipe_base": status_for(
                             {name: row.get("sha256") for name, row in inventory.items()}, actions),
                         "extra_driver_files": sorted(name for name in inventory.keys() - actions.keys()
                                                      if n == "vendor_dlkm" and recipes.is_dlkm_driver(name))}
    args.report.write_text(json.dumps(result, indent=2) + "\n")
    for section in ("boot", "dtbo", "vendor_boot", "vendor_dlkm", "vendor"):
        if section in result:
            fields = {key: len(val) if isinstance(val, list) else val for key, val in result[section].items()}
            print(section, json.dumps(fields), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("images", type=Path)
    parser.add_argument("components", type=Path)
    parser.add_argument("report", type=Path)
    inspect(parser.parse_args())
