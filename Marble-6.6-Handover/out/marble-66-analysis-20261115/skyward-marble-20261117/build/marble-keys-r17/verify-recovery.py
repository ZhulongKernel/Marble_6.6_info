"""Verify the ramdisk diff, module dependency chain and release ABI offline."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tomllib


archive, baseline, candidate, staged, vendor = map(Path, sys.argv[1:])
sys.path.insert(0, str(archive / "final-kernel-pipeline"))
from image_layout import boot_parts, parse_cpio, raw_cpio


old_header, old_kernel, old_ramdisk = boot_parts(baseline.read_bytes())
new_header, new_kernel, new_ramdisk = boot_parts(candidate.read_bytes())
assert (old_header[:12], old_header[16:], old_kernel) == (new_header[:12], new_header[16:], new_kernel)
old, new = parse_cpio(raw_cpio(old_ramdisk)), parse_cpio(raw_cpio(new_ramdisk))
prefix = "lib/skyward-fastboot/modules/"
config = "skyward/device.toml"
if config not in new:
    config, = [name for name, (_, data) in new.items() if data.startswith(b"#") and b'kernel_series = "6.6"' in data]
changed = {name for name in old if (old[name][0][1:], old[name][1]) != (new[name][0][1:], new[name][1])}
assert changed == {"system/bin/recovery", config, prefix + "modules.load", prefix + "modules.dep"}, sorted(changed)
assert old.keys() <= new.keys()
assert new.keys() - old.keys() == {prefix + path.name for path in staged.iterdir()} - old.keys()
for path in staged.iterdir():
    assert new[prefix + path.name][1] == path.read_bytes(), path.name

cfg = tomllib.loads(new[config][1].decode())["modules"]
assert cfg.get("kernel_release") is None and cfg["kernel_series"] == "6.6"
sequence = ["spmi-pmic-arb", "qcom-spmi-pmic", "pinctrl-spmi-gpio", "qcom-pon", "pm8941-pwrkey"]
fastboot_load = new[prefix + "modules.load"][1].decode().splitlines()
for loads in (cfg["load"], fastboot_load):
    order = [loads.index(name) for name in sequence]
    assert order == sorted(order)


def resolve(directory, loads):
    dependencies = {}
    for line in (directory / "modules.dep").read_text().splitlines():
        name, _, required = line.partition(":")
        dependencies[Path(name).name] = [Path(path).name for path in required.split()]
    seen = set()

    def visit(name):
        if name in seen:
            return
        seen.add(name)
        assert (directory / name).is_file(), (directory, name)
        for dependency in dependencies[name]:
            visit(dependency)

    for name in loads:
        visit(name + ".ko")
    return seen


normal_closure = resolve(vendor, sequence)
fastboot_closure = resolve(staged, fastboot_load)
assert normal_closure <= fastboot_closure
for file in normal_closure:
    assert (staged / file).read_bytes() == (vendor / file).read_bytes(), file

for file, key in (("pm8941-pwrkey.ko", "qcom,pmk8350-pwrkey"), ("pm8941-pwrkey.ko", "qcom,pmk8350-resin"),
                  ("qcom-pon.ko", "qcom,pmk8350-pon"), ("pinctrl-spmi-gpio.ko", "qcom,pm8350-gpio"),
                  ("qcom-spmi-pmic.ko", "qcom,spmi-pmic")):
    aliases = subprocess.check_output(["modinfo", "-F", "alias", staged / file], text=True)
    assert key in aliases, (file, key)

releases = {}
for kind, directory in (("rootless", "marble-rootless.fTuEqW"), ("nova", "marble-nova.lsrday")):
    out = Path.home() / directory / "out"
    kernel_release = (out / "include/config/kernel.release").read_text().strip()
    assert kernel_release.startswith("6.6."), kernel_release
    config_lines = (out / ".config").read_text().splitlines()
    assert all(f"CONFIG_{name}=y" in config_lines for name in ("INPUT_EVDEV", "KEYBOARD_GPIO", "MODVERSIONS"))
    symvers = {symbol: int(crc, 16) for crc, symbol, *_ in (line.split() for line in (out / "Module.symvers").read_text().splitlines())}
    for file in sorted(normal_closure):
        wanted = subprocess.check_output(["modprobe", "--show-modversions", staged / file], text=True)
        assert wanted, file
        for line in wanted.splitlines():
            crc, symbol = line.split()
            assert symvers.get(symbol) == int(crc, 16), (kind, file, symbol, crc, symvers.get(symbol))
    releases[kind] = kernel_release

print(json.dumps({
    "image_sha256": hashlib.sha256(candidate.read_bytes()).hexdigest(),
    "size_bytes": candidate.stat().st_size,
    "kernel_series": cfg["kernel_series"],
    "required_load_order": sequence,
    "fastboot_module_count": len(fastboot_closure),
    "key_module_dependency_closure": sorted(normal_closure),
    "key_module_symbol_crc_verified_for": releases,
    "recovery_image_files_changed": sorted(changed),
    "recovery_files_added": sorted(new.keys() - old.keys()),
    "other_ramdisk_entries_and_header_match_r16": True,
    "physical_device_tested": False,
}, indent=2))
