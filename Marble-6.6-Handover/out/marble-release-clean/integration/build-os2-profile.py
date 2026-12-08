"""Build the verified OS2 configuration for the measured Marble board."""
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
import tempfile
from zipfile import ZipFile

here = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("profile_builder", here / "build-hypert-profile.py")
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)


def main():
    capture, package, components_path, output = map(Path, sys.argv[1:])
    metadata = json.loads((here / "os2-ota-manifest.json").read_text())
    survey = json.loads((here / "os2-compatibility.json").read_text())
    assert metadata["incremental"] is False and all(survey[n]["signature_valid"] and survey[n]["flags"] == 0
                                                    for n in ("vbmeta", "vbmeta_system"))
    expected = {row["name"]: row for row in metadata["partitions"]}
    fingerprints = {}
    for n in ("boot", "dtbo", "vendor_boot", "vbmeta", "vbmeta_system", "vendor", "vendor_dlkm"):
        path = capture / f"{n}.img"
        with path.open("rb") as stream:
            digest = hashlib.file_digest(stream, "sha256").hexdigest()
        assert (path.stat().st_size, digest) == (expected[n]["size"], expected[n]["sha256"])
        fingerprints[n] = {"bytes": path.stat().st_size, "sha256": digest}
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-os2-profile-") as work, \
            ZipFile(package) as zip, ZipFile(components_path) as components:
        with zip.open("components.zip") as bundled, components_path.open("rb") as source:
            assert hashlib.file_digest(bundled, "sha256").digest() == hashlib.file_digest(source, "sha256").digest()
        recipe, dtb, dtbo = builder.archive_recipe(components, zip.read("hardware/dtbo"), capture, Path(work),
                                                   os2_selectors={"dtb": 7, "dtbo": (17, 26)})
    profile = {"id": "os2-215-marble", "source_kind": "signed-ota",
               "hardware": {"qcom,msm-id": "0000024f00010000", "qcom,board-id": "0001000800000000"},
               "source": fingerprints, "trees": {"dtb": builder.recipes.digest(dtb),
                                                  "dtbo": builder.recipes.digest(dtbo)},
               "recipe": recipe}
    output.mkdir()
    (output / "dtb").write_bytes(dtb)
    (output / "dtbo").write_bytes(dtbo)
    (output / "profile.json").write_text(json.dumps(profile, indent=2, sort_keys=True) + "\n")
    print(profile["id"], "ready for offline staging", len(fingerprints), "validated inputs")


if __name__ == "__main__":
    main()
