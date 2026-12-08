"""Round-trip the repaired vendor files on saved partition images in WSL."""

import argparse
import io
import json
from pathlib import Path
import sys
import tempfile
import zipfile


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2] / "marble-66-analysis-20261115/final-kernel-pipeline"))
sys.path.insert(0, str(HERE.parent / "r29-source"))
from recipes import add_payload, digest, file_hash, fs_stage, mounted


def check_vendor(source, mkfs, work):
    relative_path = "etc/pwr/StandbyFeature.xml"
    previous = (HERE / "StandbyFeature.original.xml").read_bytes()
    candidate = (HERE / "StandbyFeature.xml").read_bytes()
    with zipfile.ZipFile(io.BytesIO(), "w") as payloads, mounted(source, work) as base:
        path = base / relative_path
        assert path.is_file() and not path.is_symlink()
        assert path.read_bytes() == previous, "Different StandbyFeature baseline"
        payload = add_payload(payloads, "files", candidate)
        changes = {relative_path: {"old": digest(previous), "payload": payload}}
        result = fs_stage(payloads, base, changes, work, mkfs, "vendor", work / "vendor.img")
        assert result["changes"] == 1, result
        return result


def check_dlkm(source, package, mkfs, work):
    relative_path = "lib/modules/msm_drm.ko"
    module = (HERE / "msm_drm.ko").read_bytes()
    baseline = json.loads((HERE / "verified.json").read_text())["module"]
    assert digest(module) == baseline["candidate_sha256"]
    with zipfile.ZipFile(package) as release:
        with release.open("components.zip") as member, zipfile.ZipFile(member) as components:
            layout = json.loads(release.read("module-layout.json"))["vendor_dlkm"]
            recipe = json.loads(components.read("recipe.json"))["filesystem"]["vendor_dlkm"]
            previous_name = recipe[relative_path]["payload"]
            assert digest(components.read(previous_name)) == baseline["baseline_sha256"]
            original_output = work / "r30-vendor_dlkm.img"
            with mounted(source, work) as base:
                fs_stage(components, base, recipe, work, mkfs, "vendor_dlkm", original_output,
                         module_metadata=layout)
    with zipfile.ZipFile(io.BytesIO(), "w") as payloads, mounted(original_output, work) as base:
        assert file_hash(base / relative_path) == baseline["baseline_sha256"]
        payload = add_payload(payloads, "files", module)
        changes = {relative_path: {"old": baseline["baseline_sha256"], "payload": payload}}
        for path in (base / "lib/modules").rglob("*"):
            if path.is_file() and not path.is_symlink():
                name = path.relative_to(base).as_posix()
                if name != relative_path:
                    changes[name] = {"old": file_hash(path), "keep": True}
        result = fs_stage(payloads, base, changes, work, mkfs, "vendor_dlkm", work / "vendor_dlkm.img")
        assert result["changes"] == 1, result
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fixtures", type=Path, required=True)
    parser.add_argument("--package", type=Path, required=True)
    parser.add_argument("--mkfs", type=Path, required=True)
    args = parser.parse_args()
    assert __debug__
    with tempfile.TemporaryDirectory(prefix="marble-partition-verify-") as folder:
        work = Path(folder)
        report = {
            "fixture": args.fixtures.name,
            "vendor": check_vendor(args.fixtures / "vendor.img", args.mkfs, work),
            "vendor_dlkm": check_dlkm(args.fixtures / "vendor_dlkm.img", args.package, args.mkfs, work),
        }
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
