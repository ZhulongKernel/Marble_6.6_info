"""Stage the USB and DRM module closure from the verified Marble vendor_dlkm."""
import hashlib
import json
import re
import shutil
import subprocess
import sys
import tomllib
from pathlib import Path

source, config, dest, modinfo = map(Path, sys.argv[1:])
module_config = tomllib.loads(config.read_text())["modules"]
configured = module_config["load"]
requested = configured[:configured.index("msm_drm") + 1]
required_order = [
    "pinctrl-spmi-gpio", "i2c-msm-geni", "repeater-i2c-eusb2",
    "phy-msm-snps-eusb2", "dwc3-msm", "msm_drm",
]
order = [requested.index(name) for name in required_order]
assert order == sorted(order)
assert requested[-1] == "msm_drm" and len(set(requested)) == len(requested)

deps = {}
for line in (source / "modules.dep").read_text().splitlines():
    name, children = line.split(":", 1)
    name = Path(name).name
    assert name not in deps, name
    deps[name] = [Path(item).name for item in children.split()]
closure = set()
pending = [name + ".ko" for name in requested]
while pending:
    name = pending.pop()
    if name in closure:
        continue
    assert re.fullmatch(r"[\w.-]+\.ko", name), name
    assert (source / name).is_file(), name
    closure.add(name)
    pending.extend(deps[name])
assert set(name for name in closure if name.startswith("goodix")) == set()

dest.mkdir()
hashes = {}
for name in sorted(closure):
    module = source / name
    vermagic = subprocess.check_output([modinfo, "-F", "vermagic", module], text=True)
    assert vermagic.split()[0] == module_config["kernel_release"], (name, vermagic)
    signer = subprocess.check_output([modinfo, "-F", "signer", module], text=True).strip()
    assert signer, name
    shutil.copyfile(module, dest / name)
    hashes[name] = hashlib.sha256(module.read_bytes()).hexdigest()
(dest / "modules.dep").write_text("".join(
    f"{name}: {' '.join(deps[name])}\n" for name in sorted(closure)
))
(dest / "modules.load").write_text("\n".join(requested) + "\n")
if (source / "modules.options").is_file():
    shutil.copyfile(source / "modules.options", dest / "modules.options")
print(json.dumps({"abi": module_config["kernel_release"], "explicit_load": requested,
                  "module_sha256": hashes}, indent=2))

