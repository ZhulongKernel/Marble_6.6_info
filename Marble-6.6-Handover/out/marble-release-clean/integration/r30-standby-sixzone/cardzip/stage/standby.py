"""Update the Marble UFS knob in the installed vendor configuration."""

import re
import xml.etree.ElementTree as ET

STANDBY_PATH = "etc/pwr/StandbyFeature.xml"
UFS_NODE = "/sys/devices/platform/soc/1d84000.ufshc/spm_lvl"


def field(parent, name):
    entries = parent.findall(name)
    if len(entries) != 1 or len(entries[0]) or entries[0].text is None:
        raise ValueError(f"Unexpected StandbyFeature {name} field")
    return entries[0].text.strip()


def prepare(data):
    root = ET.fromstring(data)
    sections = root.findall("Configs")
    if (root.tag != "Feature" or len(sections) != 1
            or field(root, "Name") != "StandbyFeature"
            or field(root, "Libname") != "libstandbyfeature.so"
            or field(sections[0], "UFS_node") != UFS_NODE):
        raise ValueError("Unrecognised Marble StandbyFeature format or UFS node")
    for name in ("DefaultLevel", "PowersaveLevel"):
        level = field(sections[0], name)
        if not re.fullmatch("[0-6]", level):
            raise ValueError(f"Unrecognised StandbyFeature {name}: {level}")
        key = name.encode("ascii")
        pattern = rb"(<" + key + rb">\s*)" + level.encode("ascii") + rb"(\s*</" + key + rb">)"
        data, count = re.subn(pattern, rb"\g<1>2\g<2>", data)
        if count != 1:
            raise ValueError(f"Ambiguous StandbyFeature {name}")
    updated = ET.fromstring(data).find("Configs")
    if any(field(updated, name) != "2" for name in ("DefaultLevel", "PowersaveLevel")):
        raise ValueError("StandbyFeature update did not set both UFS levels")
    return data


def updates(base):
    path = base / STANDBY_PATH
    if path.resolve() != path or (path.exists() and not path.is_file()):
        raise ValueError("StandbyFeature.xml must be a regular vendor file")
    if not path.exists():
        return {}
    if path.stat().st_size > 65536:
        raise ValueError("StandbyFeature.xml exceeds the supported size")
    data = path.read_bytes()
    new = prepare(data)
    return {STANDBY_PATH: new} if data != new else {}
