"""Exercise OS2 profile matching with partition padding and a wrong board."""
from pathlib import Path
import importlib.util
import json
import sys
import tempfile
from zipfile import ZipFile

here = Path(__file__).resolve().parent
base = here.parents[1] / "marble-66-analysis-20261115"
sys.path[:0] = [str(base / n) for n in ("tools", "final-kernel-pipeline", "marble-dynamic-cardzip")]
spec = importlib.util.spec_from_file_location("recipes", base / "marble-510-to-66-cardzip-r17/partition-recipes.py")
sys.modules["recipes"] = recipes = importlib.util.module_from_spec(spec)
spec.loader.exec_module(recipes)
import stage

package, images = map(Path, sys.argv[1:])
with ZipFile(package) as z, tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-r25-select-") as temp:
    hardware = Path(temp)
    cfg = json.loads(z.read("profile.json"))
    record = json.loads(z.read("profiles/os2-215-marble/profile.json"))
    inputs = {name: images / (name + ".img") for name in stage.PROFILE_INPUTS}
    limits = {name: path.stat().st_size for name, path in inputs.items()}
    limits.update(dtbo=25165824, vbmeta=131072, vbmeta_system=131072)
    for n, value in record["hardware"].items():
        (hardware / n).write_bytes(bytes.fromhex(value))
    assert stage.select_rom_profile(z, inputs, limits, cfg, hardware)["id"] == record["id"]
    print("PASS OS2 matches full OTA images with physical partition capacity")
    if cfg.get("replace_module_sets") is True:
        for name in ("boot", "vendor_dlkm", "vbmeta", "vbmeta_system"):
            inputs[name] = hardware / "not-read-during-profile-selection"
        assert stage.select_rom_profile(z, inputs, limits, cfg, hardware)["id"] == record["id"]
        print("PASS OS2 selection does not read old kernel, drivers or AVB image fingerprints")
    prop = hardware / "qcom,board-id"
    prop.write_bytes(prop.read_bytes()[:-1] + b"\x03")
    try:
        stage.select_rom_profile(z, inputs, limits, cfg, hardware)
    except ValueError as error:
        assert "unsupported device-tree selector qcom,board-id" in str(error)
    else:
        raise AssertionError("Unsupported OS2 board accepted")
    print("PASS OS2 rejects an unverified board")
