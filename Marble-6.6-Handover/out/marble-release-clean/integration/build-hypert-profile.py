"""Produce the exact HyperT profile from read-only captures and audited components."""
from copy import deepcopy
from pathlib import Path
import hashlib
import importlib.util
import json
import shutil
import stat
import struct
import sys
import tempfile
import zipfile

here = Path(__file__).resolve().parent
base = here.parents[1] / "marble-66-analysis-20261115"
sys.path.insert(0, str(base / "final-kernel-pipeline"))
from image_layout import parse_cpio, raw_cpio


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


recipes = load("recipes", base / "marble-510-to-66-cardzip-r17/partition-recipes.py")
survey = load("survey", here / "survey-hypert-ramdisk.py")


def dtbo_entries(data):
    magic, size, header, stride, count, start, page, version = struct.unpack_from(">8I", data)
    if magic != 0xd7b7ab1e or (header, stride, start, version) != (32, 32, 32, 0) or size > len(data):
        raise ValueError("Unsupported DTBO table")
    entries = []
    for index in range(count):
        length, offset, *selector = struct.unpack_from(">8I", data, start + stride * index)
        blob = data[offset:offset + length]
        if (len(blob) != length or offset < start + stride * count or offset + length > size or
                struct.unpack_from(">II", blob) != (0xd00dfeed, length)):
            raise ValueError("Malformed DTBO entry")
        entries.append((selector, blob))
    return page, entries


def select_tree(source, candidates, tmp):
    tmp.write_bytes(source)
    selector = survey.dt_selector(tmp)
    matches = []
    for item in candidates:
        tmp.write_bytes(item)
        if survey.dt_selector(tmp) == selector:
            matches.append(item)
    if len(matches) != 1:
        raise ValueError(f"Expected one 6.6 tree for {selector}, found {len(matches)}")
    return matches[0]


def archive_recipe(components, target_dtbo, capture, scratch, *, os2_selectors=None):
    recipe = json.loads(components.read("recipe.json"))
    hyper, source_dtb, src_table, src_cfg = survey.vendor_contents((capture / "vendor_boot.img").read_bytes())
    stock, _, stock_table, stock_cfg = survey.vendor_contents((base / "stock/vendor_boot.img").read_bytes())
    outside_modules = lambda entries: {n: body for n, (_, body) in entries.items() if not n.startswith("lib/modules/")}
    if outside_modules(hyper) != outside_modules(stock) or src_cfg != stock_cfg or src_table[4:] != stock_table[4:]:
        raise ValueError("Unreviewed HyperT vendor ramdisk or bootconfig changes")

    boot = recipe["vendor_boot"]
    dtb_input = source_dtb if os2_selectors is None else list(survey.trees(source_dtb))[os2_selectors["dtb"]]
    dtb = select_tree(dtb_input, survey.trees(components.read(boot["dtb"])), scratch / "tree.dtb")
    boot["dtb_sha256"] = recipes.digest(source_dtb)
    wanted = {name: action for name, action in boot["paths"].items() if "payload" in action}
    for name, action in wanted.items():
        original = hyper.get(name)
        action["old"] = recipes.digest(original[1]) if original else None
        if original is None and "fields" not in action:
            action["fields"] = stock[name][0]
    for name, (fields, body) in hyper.items():
        if name not in wanted and recipes.is_dlkm_driver(name):
            if not stat.S_ISREG(fields[1]):
                raise ValueError(f"Unexpected module entry type: {name}")
            wanted[name] = {"old": recipes.digest(body)}
    boot["paths"] = wanted

    page, entries = dtbo_entries((capture / "dtbo.img").read_bytes())
    source_entries = entries if os2_selectors is None else [entries[index] for index in os2_selectors["dtbo"]]
    original_selector, _ = source_entries[0]
    _, target_entries = dtbo_entries(target_dtbo)
    overlays = {select_tree(body, (b for ident, b in target_entries if ident == selector), scratch / "tree.dtb")
                for selector, body in source_entries}
    overlay, = overlays
    dtbo = struct.pack(">8I", 0xd7b7ab1e, 64 + len(overlay), 32, 32, 1, 32, page, 0)
    dtbo += struct.pack(">8I", len(overlay), 64, *original_selector) + overlay
    assert dtbo_entries(dtbo) == (page, [(original_selector, overlay)])

    for rom, source in (("hypert", capture / "vendor_dlkm.img"), ("stock", base / "stock/vendor_dlkm.img")):
        shutil.copyfile(source, scratch / rom)
    with recipes.mounted(scratch / "hypert", scratch) as mount:
        actual = recipes.inventory(mount)
    with recipes.mounted(scratch / "stock", scratch) as mount:
        original = recipes.inventory(mount)
    dlkm = {}
    for name, action in recipe["filesystem"]["vendor_dlkm"].items():
        if "payload" not in action:
            continue
        wanted = deepcopy(action)
        prior = actual.get(name)
        wanted["old"] = prior["sha256"] if prior else None
        if prior is None and "created_metadata" not in wanted:
            wanted["created_metadata"] = original[name]
        dlkm[name] = wanted
    for name, record in actual.items():
        if name not in dlkm and recipes.is_dlkm_driver(name):
            dlkm[name] = {"old": record["sha256"]}
    recipe["filesystem"]["vendor_dlkm"] = dlkm
    return recipe, dtb, dtbo


def main():
    package, components_path, destination = map(Path, sys.argv[1:])
    capture = here / "hypert-readonly"
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-hypert-profile-") as work, \
            zipfile.ZipFile(package) as source, zipfile.ZipFile(components_path) as components:
        with source.open("components.zip") as packaged, components_path.open("rb") as local:
            assert hashlib.file_digest(packaged, "sha256").digest() == hashlib.file_digest(local, "sha256").digest()
        recipe, dtb, dtbo = archive_recipe(components, source.read("hardware/dtbo"), capture, Path(work))
    expected = {}
    for name in ("boot", "dtbo", "vendor_boot", "vbmeta", "vbmeta_system", "vendor", "vendor_dlkm"):
        image = capture / f"{name}.img"
        with image.open("rb") as stream:
            expected[name] = {"bytes": image.stat().st_size, "sha256": hashlib.file_digest(stream, "sha256").hexdigest()}
    manifest = {"id": "hypert-os406-marble", "source": expected,
                "trees": {"dtb": recipes.digest(dtb), "dtbo": recipes.digest(dtbo)}, "recipe": recipe}
    destination.mkdir()
    (destination / "dtb").write_bytes(dtb)
    (destination / "dtbo").write_bytes(dtbo)
    (destination / "profile.json").write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
    print(f"Generated {manifest['id']} with explicit hashes for {len(expected)} partitions")


if __name__ == "__main__":
    main()
