"""Build an isolated r25 test ZIP with only the SELinux tar writer changed."""
from pathlib import Path
import hashlib
import shutil
import sys
import tempfile
from zipfile import ZipFile

source, recipe, output = map(Path, sys.argv[1:])
with source.open("rb") as stream:
    assert hashlib.file_digest(stream, "sha256").hexdigest() == \
        "9a568c05318974fb50cb15b4fdb7c18ae3d81017949d350c370ee586e4a242b8"
with tempfile.TemporaryDirectory(dir=output.parent, prefix=".r25-selinux-") as temp:
    staging = Path(temp) / output.name
    with ZipFile(source) as before, ZipFile(staging, "x", compresslevel=3, allowZip64=False) as after:
        for member in before.infolist():
            if member.filename == "stage/recipes.py":
                after.writestr(member, recipe.read_bytes().replace(b"\r\n", b"\n"))
            else:
                with before.open(member) as original, after.open(member, "w") as copy:
                    shutil.copyfileobj(original, copy, 4 << 20)
    with ZipFile(source) as before, ZipFile(staging) as after:
        assert after.testzip() is None
        assert before.namelist() == after.namelist()
        assert [x.filename for x, y in zip(before.infolist(), after.infolist())
                if (x.file_size, x.CRC) != (y.file_size, y.CRC)] == ["stage/recipes.py"]
    import os
    os.link(staging, output)
with output.open("rb") as stream:
    print(hashlib.file_digest(stream, "sha256").hexdigest(), output.name)
