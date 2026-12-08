"""Assemble the r30 maintenance ZIP from the verified r30 release and fixes."""

import argparse
from copy import copy
from difflib import SequenceMatcher
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import zipfile


HERE = Path(__file__).resolve().parent
FIXES = HERE.parent
INTEGRATION = FIXES.parent
ANALYSIS = INTEGRATION.parents[1] / "marble-66-analysis-20261115"
sys.path.insert(0, str(HERE / "stage"))
sys.path.insert(0, str(ANALYSIS / "final-kernel-pipeline"))
from compat import TEXT_RULES, dtbo_fingerprint
from image_layout import vendor_parts


def sha(data):
    return hashlib.sha256(data).hexdigest()


def encode(data):
    return json.dumps(data, indent=2, sort_keys=True).encode("ascii") + b"\n"


def transfer(source, destination, info, replacement=None):
    with destination.open(copy(info), "w", force_zip64=info.file_size >= 2**31) as target:
        if isinstance(replacement, bytes):
            target.write(replacement)
        else:
            with replacement.open("rb") if replacement else source.open(info) as incoming:
                shutil.copyfileobj(incoming, target, 1024 * 1024)


def source_trees(original, os2):
    profiles = (
        (None, ANALYSIS / "stock"),
        ("os2-215-marble", os2),
        ("hypert-os406-marble", INTEGRATION / "hypert-readonly"),
    )
    rows = []
    for profile, source in profiles:
        dtb = sha(vendor_parts((source / "vendor_boot.img").read_bytes())[2])
        if profile is not None:
            row = json.loads(original.read(f"profiles/{profile}/profile.json"))
            assert dtb == row["vendor_boot_dtb_sha256"]
            reference = row["dtbo_source"]
        else:
            config = json.loads(original.read("profile.json"))
            reference = {"bytes": config["dtbo_base_size"], "sha256": config["dtbo_base_sha256"]}
        with (source / "dtbo.img").open("rb") as stream:
            assert sha(stream.read(reference["bytes"])) == reference["sha256"]
        rows.append({"profile": profile, "dtbo": dtbo_fingerprint(source / "dtbo.img"), "dtb": dtb})
    assert len({(row["dtbo"], row["dtb"]) for row in rows}) == len(rows)
    return rows


def extract_rules(components, vendor):
    tool = ANALYSIS / "erofs-tools/root/usr/bin/dump.erofs"
    rules = {}
    for path in TEXT_RULES:
        action = vendor[path]
        before = subprocess.check_output([tool, "--cat", f"--path=/{path}", ANALYSIS / "stock/vendor.img"])
        after = components.read(action["payload"])
        assert sha(before) == action["old"] and action["payload"] == "files/" + sha(after)
        a, b = before.decode().splitlines(), after.decode().splitlines()
        modifications = SequenceMatcher(None, a, b, autojunk=False).get_opcodes()
        assert all(tag in ("equal", "insert") for tag, *_ in modifications), path
        rules[path] = [
            line for tag, _, _, start, end in modifications if tag == "insert"
            for line in b[start:end] if line.strip() and not line.lstrip().startswith("#")
        ]
    return rules


def assemble(original_path, output, os2, scratch, fixes):
    verified = json.loads((fixes / "verified.json").read_text())["module"]
    module = (fixes / "msm_drm.ko").read_bytes()
    old_sha, new_sha = verified["baseline_sha256"], verified["candidate_sha256"]
    assert sha(module) == new_sha
    module_path = "lib/modules/msm_drm.ko"
    with zipfile.ZipFile(original_path) as original:
        nested = scratch / "components.zip"
        with original.open("components.zip") as member, zipfile.ZipFile(member) as components:
            recipe = json.loads(components.read("recipe.json"))
            actions = recipe["filesystem"]["vendor_dlkm"]
            assert actions[module_path]["payload"] == "files/" + old_sha
            assert sha(components.read("files/" + old_sha)) == old_sha
            actions[module_path]["payload"] = "files/" + new_sha
            rules = extract_rules(components, recipe["filesystem"]["vendor"])
            for path in ("vendor", "vendor_dlkm"):
                assert all(action.get("payload") != "files/" + old_sha for action in
                           recipe["filesystem"][path].values())
            with zipfile.ZipFile(nested, "x") as rebuilt:
                for info in components.infolist():
                    if info.filename == "files/" + old_sha:
                        new_info = copy(info)
                        new_info.filename = new_info.orig_filename = "files/" + new_sha
                        transfer(components, rebuilt, new_info, module)
                    else:
                        data = encode(recipe) if info.filename == "recipe.json" else None
                        transfer(components, rebuilt, info, data)
        overwrite = json.loads(original.read("overwrite.json"))
        assert overwrite["vendor_dlkm"][module_path] == old_sha
        overwrite["vendor_dlkm"][module_path] = new_sha
        prior = overwrite["prior"]["vendor_dlkm"].setdefault(module_path, [])
        if old_sha not in prior:
            prior.append(old_sha)
        config = json.loads(original.read("profile.json"))
        config["adaptive_source_trees"] = True
        layout = json.loads(original.read("module-layout.json"))
        assert module_path in layout["vendor_dlkm"]
        changes = {
            "profile.json": encode(config),
            "overwrite.json": encode(overwrite),
            "components.zip": nested,
            "install.sh": (HERE / "install.sh").read_bytes(),
            **{f"stage/{name}.py": (HERE / "stage" / f"{name}.py").read_bytes()
               for name in ("stage", "recipes")},
        }
        additions = {
            "source-trees.json": encode(source_trees(original, os2)),
            "vendor-rules.json": encode(rules),
            **{f"stage/{name}.py": (HERE / "stage" / f"{name}.py").read_bytes()
               for name in ("standby", "compat")},
        }
        with zipfile.ZipFile(output, "x") as release:
            for info in original.infolist():
                transfer(original, release, info, changes.get(info.filename))
            for name, content in additions.items():
                release.writestr(name, content, compress_type=zipfile.ZIP_DEFLATED)
        with zipfile.ZipFile(output) as release:
            assert release.testzip() is None
            untouched = set(original.namelist()) - changes.keys()
            assert all((original.getinfo(name).CRC, original.getinfo(name).file_size) ==
                       (release.getinfo(name).CRC, release.getinfo(name).file_size) for name in untouched)
            for name in ("kernels/rootless", "kernels/nova", "recovery/skyward-v4", "recovery/skyward-avb-footer"):
                assert sha(original.read(name)) == sha(release.read(name))
            assert release.getinfo("components.zip").compress_type == zipfile.ZIP_STORED
            assert not any(name.startswith("images/") or name.endswith(".img") for name in release.namelist())
        with output.open("rb") as stream:
            print(hashlib.file_digest(stream, "sha256").hexdigest(), output.name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--os2", type=Path, required=True)
    parser.add_argument("--fixes", type=Path, default=FIXES)
    options = parser.parse_args()
    assert __debug__
    with tempfile.TemporaryDirectory(dir=options.output.parent, prefix="marble-r30-components-") as directory:
        assemble(options.original, options.output, options.os2, Path(directory), options.fixes)
