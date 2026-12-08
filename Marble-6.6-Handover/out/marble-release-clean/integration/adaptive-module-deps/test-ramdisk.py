"""Delete a provider and the dependency table in a RAM copy of a real Group E ramdisk."""
from pathlib import Path
import hashlib
import io
import json
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

here=Path(__file__).resolve().parent
image=here.parent/"r30-widevine/listener10-ab/vendor_boot_a-r30-listener10-early-log.img"
with TemporaryDirectory(dir="/var/tmp") as scratch, ZipFile(here/"Marble-r31-Group-E-AutoDeps-offline.zip") as z:
    work=Path(scratch)
    for path in z.namelist():
        if path.startswith("stage/") and path.endswith(".py"):
            (work/Path(path).name).write_bytes(z.read(path))
    sys.path.insert(0,str(work))
    import stage,recipes,module_deps,image_layout
    h,ram,dtb,table,config=image_layout.vendor_parts(image.read_bytes())
    original=recipes.parse_cpio(recipes.raw_cpio(ram))
    entries=original.copy()
    removed=["lib/modules/qcom-scm.ko","lib/modules/modules.dep"]
    for k in removed: del entries[k]
    broken=image_layout.rebuild_vendor(image.read_bytes(),entries)
    with io.BufferedReader(stage.StoredMember(z,"components.zip")) as s,ZipFile(s) as c:
        r=json.loads(c.read("recipe.json"));m=json.loads(z.read("module-layout.json"));manifest=json.loads(z.read("overwrite.json"))
        view=module_deps.resolve_components(c,r,m,manifest,recipes.payload)
        shas={p:hashlib.sha256(data).hexdigest() for p,(f,data) in entries.items()}
        changes=stage.update_actions(manifest["vendor_boot"],manifest["prior"]["vendor_boot"],r["vendor_boot"]["paths"],shas.get,m["vendor_boot"])
        changes={k:v for k,v in changes.items() if "payload" in v}
        assert set(changes)==set(removed)
        repaired=recipes.boot_stage(view,broken,{"dtb_sha256":hashlib.sha256(dtb).hexdigest(),"paths":changes},
                                    target_dtb=dtb,module_update_only=True)
    h2,ram2,dtb2,table2,config2=image_layout.vendor_parts(repaired)
    got=recipes.parse_cpio(recipes.raw_cpio(ram2))
    assert set(got)==set(original)
    for k,(f,data) in got.items():
        assert data==original[k][1] and f[1:]==original[k][0][1:],k
    assert len({got[k][0][0] for k in removed})==len(removed)
    assert dtb==dtb2 and table[4:]==table2[4:] and config2==recipes.quiet_vendor_bootconfig(config)
    result={"removed_and_restored":removed,"verified_cpio_entries":len(got),"other_file_contents_and_metadata":"match",
            "dtb_and_fragment_metadata":"match","bootconfig":"clean r31 policy"}
    (here/"ramdisk-repair.json").write_text(json.dumps(result,indent=2))
    print(result)

