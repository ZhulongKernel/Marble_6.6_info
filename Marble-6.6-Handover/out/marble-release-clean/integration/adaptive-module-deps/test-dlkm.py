"""Exercise overwrite recovery from an EROFS copy missing a real provider and index."""
import hashlib
import io
import json
from pathlib import Path
import shlex
import shutil
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

here=Path(__file__).resolve().parent
prior=here.parent/"r30-widevine/listener10-ab/vendor_dlkm_a-r30-listener10-E.img"
mkfs=here.parents[2]/"marble-66-analysis-20261115/erofs-tools/root/usr/bin/mkfs.erofs"
removed={"lib/modules/qseecom_dlkm.ko","lib/modules/modules.dep"}
with TemporaryDirectory(dir="/var/tmp") as scratch,ZipFile(here/"Marble-r31-Group-E-AutoDeps-offline.zip") as z:
    work=Path(scratch)
    for path in z.namelist():
        if path.startswith("stage/") and path.endswith(".py"):
            (work/Path(path).name).write_bytes(z.read(path))
    sys.path.insert(0,str(work))
    import stage,recipes,module_deps
    original=work/"original.img"
    shutil.copyfile(prior, original)
    wrapper=work/"mkfs.erofs"
    wrapper.write_text("#!/bin/sh\nexec "+shlex.quote(str(mkfs))+' --workers=2 "$@"\n')
    wrapper.chmod(0o700)
    with io.BufferedReader(stage.StoredMember(z,"components.zip")) as stream,ZipFile(stream) as c:
        r=json.loads(c.read("recipe.json"));m=json.loads(z.read("module-layout.json"));manifest=json.loads(z.read("overwrite.json"))
        view=module_deps.resolve_components(c,r,m,manifest,recipes.payload)
        hashes=manifest["vendor_dlkm"]
        with recipes.mounted(original,work) as fs:
            old=recipes.inventory(fs)
            drop={p:({"old":h} if p in removed else {"old":h,"keep":True}) for p,h in hashes.items()}
            recipes.fs_stage(view,fs,drop,work,wrapper,"vendor_dlkm",work/"missing.img")
        with recipes.mounted(work/"missing.img",work) as fs:
            def installed(path):
                file=fs/path
                return recipes.file_hash(file) if file.is_file() else None
            changes=stage.update_actions(hashes,manifest["prior"]["vendor_dlkm"],r["filesystem"]["vendor_dlkm"],installed,m["vendor_dlkm"])
            assert {p for p,action in changes.items() if "payload" in action}==removed
            recipes.fs_stage(view,fs,changes,work,wrapper,"vendor_dlkm",work/"fixed.img")
        with recipes.mounted(work/"fixed.img",work) as fs:
            actual=recipes.inventory(fs)
            assert actual.keys()==old.keys()
            for path in actual:
                assert not recipes.filesystem_differences(old[path],actual[path]),path
        report={"source_image":prior.name,"removed_and_restored":sorted(removed),"matched_filesystem_entries":len(actual)}
        (here/"dlkm-repair.json").write_text(json.dumps(report,indent=2))
        print(report)

