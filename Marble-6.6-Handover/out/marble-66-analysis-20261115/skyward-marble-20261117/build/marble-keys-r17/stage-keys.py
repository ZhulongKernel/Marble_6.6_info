"""Extend the r16 Fastbootd module set using the same vendor_dlkm."""
from pathlib import Path
import shutil
import sys


fastboot, vendor, output = map(Path, sys.argv[1:4])
extra = sys.argv[4:]
shutil.copytree(fastboot, output)

deps = {}
for line in (vendor / "modules.dep").read_text().splitlines():
    file, _, required = line.partition(":")
    deps[Path(file).name] = tuple(Path(path).name for path in required.split())

closure = set()


def stage(file):
    if file in closure:
        return
    closure.add(file)
    for dependency in deps[file]:
        stage(dependency)
    source = vendor / file
    destination = output / file
    if destination.exists():
        assert destination.read_bytes() == source.read_bytes(), file
    else:
        shutil.copyfile(source, destination)


load = (output / "modules.load").read_text().splitlines()
old = load.index("pinctrl-spmi-gpio")
roots = ["qcom-spmi-pmic", "pinctrl-spmi-gpio", "qcom-pon", "pm8941-pwrkey", *extra]
assert load.index("spmi-pmic-arb") < old
load[old:old + 1] = roots
for root in roots:
    stage(root + ".ko")
(output / "modules.load").write_text("\n".join(load) + "\n")
known = {}
for line in (output / "modules.dep").read_text().splitlines():
    file, _, required = line.partition(":")
    known[Path(file).name] = tuple(Path(path).name for path in required.split())
for file in sorted(closure):
    if file in known:
        assert known[file] == deps[file], file
    known[file] = deps[file]
(output / "modules.dep").write_text("".join(
    f"{file}: {' '.join(dependencies)}\n" for file, dependencies in known.items()
))
