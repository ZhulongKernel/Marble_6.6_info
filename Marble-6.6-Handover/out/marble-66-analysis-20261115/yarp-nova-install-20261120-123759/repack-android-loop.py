
"""Update the YARP loop adapter in the verified bilingual volume-menu ZIP."""
import hashlib
from pathlib import Path
import shutil
import sys
import zipfile

base, output, source = map(Path, sys.argv[1:])
entry_name = "stage/stage.py"
patch = source.read_bytes().replace(b"\r\n", b"\n")
with base.open("rb") as stream:
    assert hashlib.file_digest(stream, "sha256").hexdigest() == "12730bcff40f78f62fc9219ed7eacdd3f30e1d975cf67354543ba320435b2af2"

with zipfile.ZipFile(base) as original, zipfile.ZipFile(output, "x", compression=zipfile.ZIP_DEFLATED,
                                                     compresslevel=3, allowZip64=False) as package:
    for entry in original.infolist():
        if entry.filename == entry_name:
            package.writestr(entry, patch)
        else:
            with original.open(entry) as reader, package.open(entry, "w") as writer:
                shutil.copyfileobj(reader, writer, 1024 * 1024)

def member_hash(archive, name):
    with archive.open(name) as stream:
        return hashlib.file_digest(stream, "sha256").digest()

with zipfile.ZipFile(base) as original, zipfile.ZipFile(output) as package:
    assert original.namelist() == package.namelist()
    changed = [name for name in package.namelist() if member_hash(original, name) != member_hash(package, name)]
    assert changed == [entry_name], changed
    assert package.read(entry_name) == patch and package.testzip() is None
    print("Only changed ZIP member:", entry_name)
with output.open("rb") as stream:
    print(hashlib.file_digest(stream, "sha256").hexdigest(), output.name)

