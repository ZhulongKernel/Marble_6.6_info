
import hashlib, shutil, sys, zipfile
from pathlib import Path
base, candidate, fixed, runtime = map(Path, sys.argv[1:])
member = "stage/stage.py"
patch = fixed.read_bytes().replace(b"\r\n", b"\n")
assert b'expected_root_key' in patch and b'--expected_chain_partition' in patch
with zipfile.ZipFile(base) as old, zipfile.ZipFile(candidate, "x", compression=zipfile.ZIP_DEFLATED,
                                                 compresslevel=3, allowZip64=False) as new:
    assert old.read(member) != patch
    for item in old.infolist():
        if item.filename == member:
            new.writestr(item, patch)
        else:
            with old.open(item) as inp, new.open(item, "w") as out:
                shutil.copyfileobj(inp, out, 1024*1024)
with zipfile.ZipFile(base) as old, zipfile.ZipFile(candidate) as new:
    def verify_entry(archive, name):
        with archive.open(name) as stream:
            return hashlib.file_digest(stream,"sha256").digest()
    assert old.namelist() == new.namelist()
    assert [n for n in old.namelist() if verify_entry(old, n) != verify_entry(new, n)] == [member]
    runtime.write_bytes(new.read(member))
with candidate.open("rb") as stream:
    print(hashlib.file_digest(stream,"sha256").hexdigest(), candidate.name)

