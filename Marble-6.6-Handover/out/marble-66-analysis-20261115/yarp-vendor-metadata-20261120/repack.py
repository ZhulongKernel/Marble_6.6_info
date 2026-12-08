"""Replace filesystem metadata verification in the previously transferred package."""
import hashlib
from pathlib import Path
import shutil
import sys
import zipfile

original, output, source = map(Path, sys.argv[1:])
entry_name = "stage/recipes.py"
patch = source.read_bytes().replace(b"\r\n", b"\n")
with original.open("rb") as stream:
    assert hashlib.file_digest(stream, "sha256").hexdigest() == "abe7360b17f6b69fa7b8f0dce1478c244d3429acbc9d21fd2605444e585d8a69"
with zipfile.ZipFile(original) as old, zipfile.ZipFile(output, "x", compression=zipfile.ZIP_DEFLATED,
                                                      compresslevel=3, allowZip64=False) as new:
    for item in old.infolist():
        if item.filename == entry_name:
            new.writestr(item, patch)
        else:
            with old.open(item) as reader, new.open(item, "w") as writer:
                shutil.copyfileobj(reader, writer, 1024 * 1024)

def checksum(archive, name):
    with archive.open(name) as stream:
        return hashlib.file_digest(stream, "sha256").digest()

with zipfile.ZipFile(original) as old, zipfile.ZipFile(output) as new:
    assert old.namelist() == new.namelist()
    assert [name for name in new.namelist() if checksum(old, name) != checksum(new, name)] == [entry_name]
    assert patch == new.read(entry_name) and new.testzip() is None
with output.open("rb") as stream:
    print(f"{hashlib.file_digest(stream, 'sha256').hexdigest()}  {output.name}")
