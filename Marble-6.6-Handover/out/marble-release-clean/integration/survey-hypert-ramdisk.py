"""Compare non-driver vendor_boot contents before adapting the captured base."""
from pathlib import Path
import hashlib
import io
import json
import os
import stat
import struct
import subprocess
import sys
import tempfile
import zipfile

here = Path(__file__).resolve().parent
reference = here.parents[1] / "marble-66-analysis-20261115"
sys.path.insert(0, str(reference / "final-kernel-pipeline"))
from image_layout import parse_cpio, raw_cpio, vendor_parts


def dt_selector(path):
    args = ("compatible", "qcom,board-id", "qcom,msm-id")
    return {name: subprocess.check_output(["fdtget", "-t", "s" if name == "compatible" else "x",
                                          path, "/", name], text=True).strip() for name in args}


def trees(bundle):
    offset = 0
    while offset < len(bundle):
        start = bundle.find(b"\xd0\x0d\xfe\xed", offset)
        if start < 0:
            return
        _, size = struct.unpack_from(">II", bundle, start)
        if size < 40 or start + size > len(bundle):
            raise ValueError("truncated tree")
        yield bundle[start:start + size]
        offset = start + size


def vendor_contents(image):
    header, ram, dtb, table, config = vendor_parts(image)
    entries = parse_cpio(raw_cpio(ram))
    return entries, dtb, table, config


def report(candidate):
    source = here / "hypert-readonly"
    hyper, hdtb, htable, hcfg = vendor_contents((source / "vendor_boot.img").read_bytes())
    stock, _, stable_table, stable_config = vendor_contents((reference / "stock/vendor_boot.img").read_bytes())
    changeable = lambda path: path.startswith("lib/modules/")
    names = set(hyper) | set(stock)
    changed_system = [p for p in sorted(names) if not changeable(p)
                      and (hyper.get(p) or (None, None))[1] != (stock.get(p) or (None, None))[1]]
    with zipfile.ZipFile(candidate) as z, zipfile.ZipFile(io.BytesIO(z.read("components.zip"))) as archive:
        recipe = json.loads(archive.read("recipe.json"))
        target_dtb = archive.read(recipe["vendor_boot"]["dtb"])
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-dtb-match-") as temp:
        blob = Path(temp) / "tree.dtb"
        blob.write_bytes(hdtb)
        selector = dt_selector(blob)
        matched = []
        for idx, dtb in enumerate(trees(target_dtb)):
            blob.write_bytes(dtb)
            if dt_selector(blob) == selector:
                matched.append(idx)
    return {"non_driver_changes": changed_system, "same_vendor_bootconfig": hcfg == stable_config,
            "same_fragment_metadata": htable[4:] == stable_table[4:], "source_selector": selector,
            "target_dtb_matching_indices": matched}


if __name__ == "__main__":
    print(json.dumps(report(Path(sys.argv[1])), indent=2))
