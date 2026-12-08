"""Exercise the actual Recovery resolver on the package's modules and on missing files."""
import hashlib
import io
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

here=Path(__file__).resolve().parent
base=here.parent/"r31-group-e/Marble-HyperOS-r31-Group-E.zip"
package=here/"Marble-r31-Group-E-AutoDeps-offline.zip"
def check(condition, message):
    if not condition:
        raise AssertionError(message)
def fails(fn, text):
    try:
        fn()
    except ValueError as error:
        check(text in str(error), str(error))
    else:
        raise AssertionError(text)
with TemporaryDirectory(dir="/var/tmp") as scratch, ZipFile(package) as z, ZipFile(base) as old:
    temp=Path(scratch)
    for name in z.namelist():
        if name.startswith("stage/") and name.endswith(".py"):
            (temp/Path(name).name).write_bytes(z.read(name))
    sys.path.insert(0,str(temp))
    import stage, module_deps as deps
    with io.BufferedReader(stage.StoredMember(z,"components.zip")) as stream, ZipFile(stream) as c:
        def data(): return json.loads(c.read("recipe.json")), json.loads(z.read("module-layout.json")), json.loads(z.read("overwrite.json"))
        r,m,manifest=data()
        view=deps.resolve_components(c,r,m,manifest,stage.recipes.payload)
        counts={};extra={}
        for label,actions in [("vendor_boot",r["vendor_boot"]["paths"]),("vendor_dlkm",r["filesystem"]["vendor_dlkm"])]:
            path="lib/modules/modules.dep"
            target=stage.recipes.payload(view,actions[path])
            counts[label]=len(target.splitlines())
            extra[label]=sorted(set(manifest[label])-set(json.loads(z.read("overwrite.json"))[label]))
            check(target==stage.recipes.payload(c,data()[0]["vendor_boot"]["paths"][path] if label=="vendor_boot" else data()[0]["filesystem"]["vendor_dlkm"][path]),"Unexpected changes to previously verified index")
        check(counts=={"vendor_boot":86,"vendor_dlkm":441},counts)
        # Simulate missing early provider and missing dependency tables at assembly.
        r,m,manifest=data()
        early=r["vendor_boot"]["paths"]
        missing="lib/modules/qcom-scm.ko"
        del early[missing],m["vendor_boot"][missing],manifest["vendor_boot"][missing]
        for actions in (early,r["filesystem"]["vendor_dlkm"]):
            del actions["lib/modules/modules.dep"]
        view=deps.resolve_components(c,r,m,manifest,stage.recipes.payload)
        check(stage.recipes.payload(view,early[missing])==stage.recipes.payload(c,r["filesystem"]["vendor_dlkm"][missing]),"Missing early provider recovery")
        for label,actions in [("vendor_boot",early),("vendor_dlkm",r["filesystem"]["vendor_dlkm"])]:
            table=stage.recipes.payload(view,actions["lib/modules/modules.dep"]).decode()
            original=data()[0]
            orig_actions=original["vendor_boot"]["paths"] if label=="vendor_boot" else original["filesystem"]["vendor_dlkm"]
            reference=stage.recipes.payload(c,orig_actions["lib/modules/modules.dep"]).decode()
            def rows(s): return {p:set(ds.split()) for p,ds in (l.split(":") for l in s.splitlines())}
            check(rows(table)==rows(reference),"Synthesized dependency closure mismatch")
        # Simulate missing module and dependency table in an installed compatible slot.
        paths=manifest["vendor_dlkm"]
        keys=["lib/modules/qseecom_dlkm.ko","lib/modules/modules.dep"]
        changes=stage.update_actions(paths,manifest["prior"]["vendor_dlkm"],r["filesystem"]["vendor_dlkm"],lambda p:None if p in keys else paths[p],m["vendor_dlkm"])
        check(all("created_metadata" in changes[k] for k in keys),"Missing installed files")
        fails(lambda:stage.update_actions(paths,{},r["filesystem"]["vendor_dlkm"],lambda p:"f"*64,m["vendor_dlkm"]),"outside the verified")
        fails(lambda:deps.dependency_table({"a":"a.ko"},{"a":("absent",)},"/"),"Missing provider")
        fails(lambda:deps.dependency_table({"a":"a.ko","b":"b.ko"},{"a":("b",),"b":("a",)},"/"),"Cyclic")
        result={"regular_module_rows":counts,"promoted_on_r31":extra,"deleted_indexes_rebuilt":2,
                "removed_early_provider_restored":missing,"missing_overwrite_files":keys,
                "unexpected_hash_rejected":True,"cyclic_and_missing_dependencies_rejected":True}
    for name in ("kernels/rootless","kernels/nova","components.zip","recovery/skyward-v4","recovery/skyward-avb-footer"):
        with z.open(name) as a,old.open(name) as b:
            check(hashlib.file_digest(a,"sha256").digest()==hashlib.file_digest(b,"sha256").digest(),name)
    result["validated_payload_identity_with_r31"]=True
(here/"resolver-tests.json").write_text(json.dumps(result,indent=2)+"\n")
print(result)

