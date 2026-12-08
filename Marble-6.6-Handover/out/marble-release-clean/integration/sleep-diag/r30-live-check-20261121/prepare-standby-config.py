"""Produce an offline Marble UFS PM level 2 test configuration."""

import argparse
from pathlib import Path
import re
import xml.etree.ElementTree as ET


def only(parent, tag):
    entries = parent.findall(tag)
    if len(entries) != 1:
        raise ValueError(f"Expected exactly one {tag}")
    return entries[0]


def replace_level(config, data, tag, stock_level):
    value = (only(config, tag).text or "").strip()
    if value not in {"2", stock_level}:
        raise ValueError(f"Unrecognized {tag}: {value}")
    field = tag.encode("ascii")
    pattern = rb"(<" + field + rb">\s*)" + value.encode("ascii") + rb"(\s*</" + field + rb">)"
    data, count = re.subn(pattern, rb"\g<1>2\g<2>", data)
    if count != 1:
        raise ValueError(f"Ambiguous {tag} in original XML")
    return data


def prepare(data):
    root = ET.fromstring(data)
    config = only(root, "Configs")
    if (root.tag != "Feature" or only(root, "Name").text.strip() != "StandbyFeature"
            or only(root, "Libname").text.strip() != "libstandbyfeature.so"
            or only(config, "UFS_node").text.strip()
            != "/sys/devices/platform/soc/1d84000.ufshc/spm_lvl"):
        raise ValueError("Unexpected Marble StandbyFeature format")
    data = replace_level(config, data, "DefaultLevel", "3")
    data = replace_level(config, data, "PowersaveLevel", "5")
    updated = only(ET.fromstring(data), "Configs")
    if any(only(updated, tag).text.strip() != "2" for tag in ("DefaultLevel", "PowersaveLevel")):
        raise ValueError("UFS level read-back failed")
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original", type=Path)
    parser.add_argument("candidate", type=Path)
    args = parser.parse_args()
    prepared = prepare(args.original.read_bytes())
    with args.candidate.open("xb") as output:
        output.write(prepared)


if __name__ == "__main__":
    main()
