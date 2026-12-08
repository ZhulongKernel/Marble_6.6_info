"""Rebuild only the supplied ROM's DLKM to measure real group capacity requirements."""
import hashlib
import io
import json
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
import zipfile

root=Path(__file__).resolve().parent
src=root/"offline-inputs"
sys.path.insert(0,str(src))
import stage, recipes
pkg=root.parent/"r31-group-e/Marble-HyperOS-r31-Group-E.zip"
mkfs=root.parents[2]/"marble-66-analysis-20261115/erofs-tools/root/usr/bin/mkfs.erofs"
with TemporaryDirectory(dir="/var/tmp",prefix="marble-port-dlkm-") as temp, zipfile.ZipFile(pkg) as z:
    work=Path(temp)
    base=work/"source.img"
    shutil.copyfile(src/"vendor_dlkm.img",base)
    output=work/"vendor_dlkm.img"
    wrapper=work/"mkfs.erofs"
    import shlex
    wrapper.write_text("#!/bin/sh\nexec "+shlex.quote(str(mkfs))+' --workers=2 "$@"\n')
    wrapper.chmod(0o700)
    with io.BufferedReader(stage.StoredMember(z,"components.zip")) as stream,zipfile.ZipFile(stream) as components:
        a=json.loads(components.read("recipe.json"))["filesystem"]["vendor_dlkm"]
        m=json.loads(z.read("module-layout.json"))["vendor_dlkm"]
        with recipes.mounted(base,work) as fs:
            results=recipes.fs_stage(components,fs,a,work,wrapper,"vendor_dlkm",output,module_metadata=m)
    plain=output.stat().st_size
    _, ds,_=stage.avb_info(src/"vbmeta.img")
    descriptor=stage.only_hash(ds,"vendor_dlkm")
    old=base.stat().st_size
    block=2**20
    target=max(old,(plain+block-1)//block*block)
    while plain>int(stage.avb("add_hashtree_footer","--calc_max_image_size","--do_not_generate_fec","--partition_size",target,"--partition_name","vendor_dlkm","--hash_algorithm",descriptor.hash_algorithm)):
        target+=block
    results.update(erofs_bytes=plain,old_bytes=old,target_bytes=target,required_growth=target-old)
    (root/"dlkm-sizing.json").write_text(json.dumps(results,indent=2))
    print(results)

