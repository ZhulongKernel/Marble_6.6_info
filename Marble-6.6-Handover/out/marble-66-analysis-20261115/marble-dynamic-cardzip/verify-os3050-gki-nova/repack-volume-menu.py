"""Replace only the volume menu and installer entry in the AVB-tested ZIP."""
import hashlib
from pathlib import Path
import shutil
import sys
import zipfile

base, candidate, shell, menu = map(Path, sys.argv[1:])
replacements = {
    "install.sh": shell.read_bytes().replace(b"\r\n", b"\n"),
    "tools/marble-tool": menu.read_bytes(),
}
with base.open("rb") as stream:
    assert hashlib.file_digest(stream, "sha256").hexdigest() == "5b4c0a3feac3fd69e1eaad2dfbb6a39852546f4708aa5664db1c6a740397db13"

with zipfile.ZipFile(base) as original, zipfile.ZipFile(candidate, "x", compression=zipfile.ZIP_DEFLATED,
                                                        compresslevel=3, allowZip64=False) as package:
    for entry in original.infolist():
        if entry.filename in replacements:
            package.writestr(entry, replacements[entry.filename])
        else:
            with original.open(entry) as source, package.open(entry, "w") as output:
                shutil.copyfileobj(source, output, 1024 * 1024)

def member_hash(package, name):
    with package.open(name) as stream:
        return hashlib.file_digest(stream, "sha256").digest()

with zipfile.ZipFile(base) as original, zipfile.ZipFile(candidate) as package:
    assert original.namelist() == package.namelist()
    changed = [name for name in package.namelist() if member_hash(original, name) != member_hash(package, name)]
    assert set(changed) == set(replacements), changed
    print("Changed ZIP members:", ", ".join(changed))
    assert package.read("tools/marble-tool") == replacements["tools/marble-tool"]
with candidate.open("rb") as stream:
    print(hashlib.file_digest(stream, "sha256").hexdigest(), candidate.name)

