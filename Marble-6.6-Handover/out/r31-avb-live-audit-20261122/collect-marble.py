"""Read-only preflight and mount provenance capture for an attached Marble."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import subprocess
import sys

ROOT_READ = r"""
printf '[root]\n'
id
printf '[init namespace]\n'
readlink /proc/1/ns/mnt
printf '[init mountinfo]\n'
cat /proc/1/mountinfo
printf '[root boot mode]\n'
grep -E '^androidboot\.(verifiedbootstate|flash.locked|vbmeta.device_state|slot_suffix)[[:space:]]' /proc/bootconfig
printf '[vbmeta flags and hashes]\n'
for suffix in _a _b; do
    path=/dev/block/by-name/vbmeta$suffix
    if [ -b "$path" ]; then
        printf '%s=' "$suffix"
        od -An -tx1 -j120 -N4 "$path" | tr -d ' \n'
        printf '\n'
        sha256sum "$path"
    fi
done
printf '[bootctl]\n'
if command -v bootctl >/dev/null; then
    bootctl get-current-slot
    for slot in 0 1; do
        bootctl is-slot-bootable "$slot"
        printf 'slot %s bootable rc=%s\n' "$slot" "$?"
        bootctl is-slot-marked-successful "$slot"
        printf 'slot %s successful rc=%s\n' "$slot" "$?"
    done
fi
printf '[affinity baseline]\n'
for path in /sys/devices/system/cpu/online /sys/devices/system/cpu/aarch32_el0 /proc/sys/kernel/tainted; do
    printf '%s: ' "$path"
    cat "$path"
done
printf '[scheduler diagnostics]\n'
dmesg | grep -Ei 'marble-affinity|WARNING:.*relax_compatible_cpus_allowed_ptr|Call trace:|arch_setup_new_exec|SANITY CHECK:.*AA64MMFR1' | tail -30
printf '[lp tools availability]\n'
command -v lpdump || :
"""
SHELL_READ = r"""
printf '[shell namespace]\n'
readlink /proc/self/ns/mnt
printf '[shell mountinfo]\n'
cat /proc/self/mountinfo
printf '[properties]\n'
for key in ro.product.vendor.device ro.boot.slot_suffix ro.boot.verifiedbootstate ro.boot.flash.locked ro.boot.vbmeta.device_state ro.boot.veritymode sys.boot_completed; do
    printf '%s=' "$key"
    getprop "$key"
done
uname -r
getenforce
"""
ESCAPE = re.compile(r"\\([0-7]{3})")


def decode(value):
    return ESCAPE.sub(lambda match: chr(int(match[1], 8)), value)


def mount_records(output, kind):
    body = output.partition(f"[{kind} mountinfo]\n")[2].split("\n[", 1)[0]
    records = []
    for row in body.splitlines():
        front, sep, back = row.partition(" - ")
        if not sep:
            continue
        mount_id, parent, dev, root, path, options, *_ = front.split()
        fs, source, super_options = back.split(maxsplit=2)
        if fs not in ("overlay", "debugfs") and decode(path) not in (
                "/vendor", "/vendor_dlkm", "/system", "/system_ext", "/product", "/odm"):
            continue
        option_map = {}
        for option in super_options.split(","):
            key, separator, value = option.partition("=")
            if not separator:
                continue
            if key == "lowerdir":
                option_map[key] = [decode(part) for part in re.split(r"(?<!\\):", value)]
            elif key in ("upperdir", "workdir"):
                option_map[key] = decode(value)
        records.append({"id": int(mount_id), "parent": int(parent), "device": dev, "root": decode(root),
                        "target": decode(path), "type": fs, "source": decode(source),
                        "options": options, "super_options": super_options, "layers": option_map})
    return records


def adb_run(command, timeout=12, script=None):
    try:
        return subprocess.run(["adb", *command], input=script.encode() if script else None,
                              capture_output=True, timeout=timeout, text=False)
    except subprocess.TimeoutExpired:
        raise RuntimeError(f"ADB operation timed out: {command[-1]}") from None


def marble_serial():
    result = adb_run(["devices"])
    if result.returncode:
        raise RuntimeError("ADB host unavailable")
    ids = re.findall(r"(?m)^(\S+)\s+device\s*$", result.stdout.decode(errors="replace"))
    found = []
    for serial in ids:
        model = adb_run(["-s", serial, "shell", "getprop ro.product.vendor.device"])
        if model.stdout.strip().lower() == b"marble":
            found.append(serial)
    if len(found) != 1:
        raise RuntimeError(f"Expected one authorized Marble, found {len(found)}")
    return found[0]


def collect(serial, command, script):
    r = adb_run(["-s", serial, "shell", command], timeout=30, script=script)
    return (r.stdout + r.stderr).decode("utf-8", "replace").replace("\r\n", "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    try:
        serial = marble_serial()
    except RuntimeError as error:
        print(error, file=sys.stderr)
        return 2
    shell = collect(serial, "sh -s", SHELL_READ)
    privileged = collect(serial, "su -c 'sh -s'", ROOT_READ)
    mountinfo = {kind: mount_records(raw, kind)
                 for kind, raw in (("shell", shell), ("init", privileged))}
    report = {"properties": shell.partition("[properties]\n")[2].strip(),
              "privileged_summary": privileged.partition("[root boot mode]\n")[2].strip(),
              "mounts": mountinfo,
              "mount_counts": {name: dict(Counter(row["type"] for row in rows)) for name, rows in mountinfo.items()},
              "root_available": "uid=0(" in privileged}
    with args.output.open("x", encoding="utf-8") as sink:
        json.dump(report, sink, ensure_ascii=False, indent=2)
        sink.write("\n")
    print(json.dumps({k: v for k, v in report.items() if k != "mounts"}, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
