"""Verify that a rebuild differs from the tested modules only in build ID and signature."""
from pathlib import Path
import runpy
import struct
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
stage = runpy.run_path(str(HERE / "stage-group-e.py"))
check = stage["CHECK"]
cert = check["SOURCES"] / "rootless-cold01/out/certs/signing_key.x509"


def normalize(path):
    raw = path.read_bytes()
    end = len(raw) - len(check["MARKER"]) - 12
    assert raw.endswith(check["MARKER"])
    size = struct.unpack_from(">I", raw, end + 8)[0]
    image = bytearray(raw[:end - size])
    fields = struct.unpack_from("<16sHHIQQQIHHHHHH", image)
    assert fields[0].startswith(b"\x7fELF\x02\x01")
    table, step, count, index = fields[6], *fields[11:14]
    rows = [struct.unpack_from("<IIQQQQIIQQ", image, table + i * step) for i in range(count)]
    strings = rows[index]
    names = image[strings[4]:strings[4] + strings[5]]
    ids = [row for row in rows if names[row[0]:].split(b"\0", 1)[0] == b".note.gnu.build-id"]
    row, = ids
    start, length = row[4:6]
    image[start:start + length] = bytes(length)
    return bytes(image)


with TemporaryDirectory(prefix="marble-verify-git-e-", dir="/var/tmp") as tmp:
    for name in ("smcinvoke-server-E.ko", "qseecom-listener-E.ko"):
        tested, rebuilt = HERE / name, HERE / "git-rebuild" / name
        assert normalize(tested) == normalize(rebuilt), name
        stage["check_signature"](rebuilt, Path(tmp), cert)
        for key in ("imports", "exports"):
            assert stage["symbols"](tested, key) == stage["symbols"](rebuilt, key), (name, key)
        print(f"PASS {name}: same ELF after masking build ID, same CRCs, valid signature")
        print(f"  tested  {check['digest'](tested)}")
        print(f"  rebuilt {check['digest'](rebuilt)}")