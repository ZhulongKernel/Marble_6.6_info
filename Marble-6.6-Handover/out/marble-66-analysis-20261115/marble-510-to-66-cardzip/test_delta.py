import hashlib
from pathlib import Path
import struct
import subprocess
import sys
import tempfile

tool = Path(sys.argv[1]).resolve()
command = [*sys.argv[2:], str(tool)]
with tempfile.TemporaryDirectory() as directory:
    source = Path(directory) / "source"
    target = Path(directory) / "target"
    source.write_bytes(b"a" * 4096 + b"b" * 4096)
    expected = b"a" * 4096 + b"x" * 4096 + b"\0" * 4096
    patch = b"MBDLT001" + struct.pack("<Q", len(expected))
    patch += b"C" + struct.pack("<I", 4096)
    patch += b"D" + struct.pack("<I", 4096) + b"x" * 4096
    patch += b"Z" + struct.pack("<I", 4096)
    for data, success in ((patch, True), (patch[:-1], False), (patch+b"x", False),
                          (patch[:16]+b"C"+struct.pack("<I", 12288), False)):
        result = subprocess.run([*command, "delta", str(source), str(target), str(len(expected))],
                                input=data, capture_output=True)
        assert (result.returncode == 0) == success, result
        if success:
            assert hashlib.sha256(target.read_bytes()).digest() == hashlib.sha256(expected).digest()
        target.unlink(missing_ok=True)
print("PASS 4 delta cases")
