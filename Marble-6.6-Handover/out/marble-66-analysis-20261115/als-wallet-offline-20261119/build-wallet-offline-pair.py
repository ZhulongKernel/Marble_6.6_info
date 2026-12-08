"""Build the offline qteeconnector/native Mink pair via same-length ELF names."""
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import sys

archive, stage, output, kernel_module = map(Path, sys.argv[1:])
audit = archive / "integration/nfc-ese-tee-audit"
old_name = b"libminkdescriptor.so"
private_name = b"libmink_marble_66.so"
assert len(old_name) == len(private_name)
stock = audit / "inputs/lib64/libminkdescriptor.so"
vendor = audit / "inputs/lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so"
native = audit / "pixel-libminkdescriptor.so"


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def rename_dynamic_string(src, dest, tag):
    data = src.read_bytes()
    assert data[:6] == b"\x7fELF\x02\x01"
    assert struct.unpack_from("<H", data, 18)[0] == 183
    headers, = struct.unpack_from("<Q", data, 40)
    size, count = struct.unpack_from("<HH", data, 58)
    sections = [struct.unpack_from("<IIQQQQIIQQ", data, headers + size * i) for i in range(count)]
    dynamic, = [section for section in sections if section[1] == 6]
    _, _, _, _, table, num_bytes, link, _, _, entry_size = dynamic
    strings = sections[link]
    positions = []
    for location in range(table, table + num_bytes, entry_size):
        kind, offset = struct.unpack_from("<qQ", data, location)
        if not kind:
            break
        if kind == tag:
            start = strings[4] + offset
            if data[start:start + len(old_name) + 1] == old_name + b"\0":
                positions.append(start)
    start, = positions
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_bytes(data[:start] + private_name + data[start + len(old_name):])
    assert dest.read_bytes()[:start] == data[:start]
    assert dest.read_bytes()[start + len(old_name):] == data[start + len(old_name):]
    return start


def ioctl_commands(path, function=None):
    args = ["llvm-objdump", "-d"]
    if function:
        args.append("--disassemble-symbols=" + function)
    disassembly = subprocess.check_output([*args, str(path)], text=True)
    result = set()
    pending = {}
    for num, line in enumerate(disassembly.splitlines()):
        low = re.search(r"\bmov\s+(w\d+), #0x(98[0-9a-f]{2})\b", line)
        high = re.search(r"\bmovk\s+(w\d+), #0x([a-f0-9]+), lsl #16\b", line)
        if low:
            pending[low[1]] = num, int(low[2], 16)
        if high and high[1] in pending:
            previous, value = pending[high[1]]
            if num - previous <= 4:
                result.add(value | int(high[2], 16) << 16)
    return result


assert digest(stock) == "b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63"
assert digest(vendor) == "19e280e1a9a496acf2bcda22a403f7cf2137e6c503c281b68ac239a591847ebb"
assert digest(native) == "3ff6e366a3fc38ce4b6133b2a9433ea5ae44e818aebb593fdb9ae723f1638ce0"
assert digest(kernel_module) == "edadf469d787b6bba3c3e7036eeab84f222d39367109a08832fcc9c1c254ce32"
legacy = {0xc0189801, 0xc0309802, 0xc0049803, 0xc0049804}
new = {0xc0209801, 0xc0389802, 0xc0109803, 0xc0089804}
active = ioctl_commands(kernel_module, "smcinvoke_ioctl")
assert legacy <= ioctl_commands(stock)
assert new <= active and not legacy & active
assert new <= ioctl_commands(native)
out_vendor = stage / "vendor/lib64/hw" / vendor.name
out_native = stage / "vendor/lib64" / private_name.decode()
vendor_offset = rename_dynamic_string(vendor, out_vendor, 1)
native_offset = rename_dynamic_string(native, out_native, 14)
for artifact in [out_vendor, out_native]:
    table = subprocess.check_output(["llvm-readelf", "-dW", artifact], text=True)
    assert f"[{private_name.decode()}]" in table and f"[{old_name.decode()}]" not in table, artifact
summary = {
    "live_driver_sha256": digest(kernel_module),
    "stock_user_commands": sorted(map(hex, legacy)),
    "active_driver_commands": sorted(map(hex, active)),
    "native_user_commands": sorted(map(hex, new)),
    "wallet_reported_result": "0xffff0000 (GPQeSE-HAL, TEEC_OpenSession)",
    "confirmed_offline_mechanism": "Stock legacy /dev/smcinvoke requests lack matching 6.6 dispatch entries. "
                                   "The unmodified stock user library converts ENOTTY into an Object error.",
    "isolated_vendor_pair": {str(p.relative_to(stage)): digest(p) for p in (out_vendor, out_native)},
    "modified_dynamic_string_offsets": {"connector_needed": hex(vendor_offset), "private_soname": hex(native_offset)},
    "secure_session_hardware_tested": False,
    "ready_for_device_install": False,
}
(output / "wallet-abi-verification.json").write_text(json.dumps(summary, indent=2) + "\n")
print(json.dumps(summary, indent=2))

