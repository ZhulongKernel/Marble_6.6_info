"""Replay the published entry point on ordinary files. Read ROM files as data only."""
from pathlib import Path
from tempfile import TemporaryDirectory
import hashlib, io, json, os, subprocess, sys, zipfile
base=Path(__file__).resolve().parent
tmp=base/"offline-inputs"
sys.path.insert(0,str(tmp))
import stage
release=base.parent/"r31-group-e/Marble-HyperOS-r31-Group-E.zip"
parts={n:tmp/(n+".img") for n in stage.PARTS+stage.FIXED}
sizes={n:x.stat().st_size for n,x in parts.items()}
sizes.update(dtbo=25165824,vbmeta=131072,vbmeta_system=131072)
dump=base.parents[2]/"marble-66-analysis-20261115/erofs-tools/root/usr/bin/dump.erofs"
def read(part,path):
    parent,_,name=path.rpartition("/")
    listing=subprocess.run([dump,"--ls","--path=/"+parent,parts[part]],capture_output=True,check=True)
    if b"<E>" in listing.stderr:
        raise RuntimeError(listing.stderr)
    if not any(row.split(None,2)[-1:] == [name.encode()] for row in listing.stdout.splitlines()):
        return None
    r=subprocess.run([dump,"--cat","--path=/"+path,parts[part]],capture_output=True)
    if r.returncode or b"<E>" in r.stderr:
        raise RuntimeError(r.stderr)
    return r.stdout if r.returncode==0 else None
def sha(b):
    return hashlib.sha256(b).hexdigest() if b is not None else None
with TemporaryDirectory(dir="/var/tmp") as work,zipfile.ZipFile(release) as z:
    out=Path(work); cfg=json.loads(z.read("profile.json"))
    mapping=out/"partitions";mapping.write_text("".join(f"{n} {sizes[n]} {p}\n" for n,p in parts.items()))
    results={}
    for v in ("rootless","nova"):
        cmd=[sys.executable,"-B",tmp/"stage.py",release,v,mapping,out,out]
        for phase,args in [("inspect",["--inspect"]),("stage",["--expect","full"])]:
            r=subprocess.run(cmd+args,text=True,capture_output=True)
            results[v+"_"+phase]={"exit":r.returncode,"stdout":r.stdout,"stderr":r.stderr.replace(work,"<scratch>")}
    try:
        stage.check_installed_rom(parts,sizes,cfg)
    except Exception as e:
        results["independent_avb_check"]=str(e)
    r=stage.recipes.parse_cpio(stage.recipes.raw_cpio(stage.vendor_parts(parts["vendor_boot"].read_bytes())[1]))
    results["boot_load"]={k:v[1].decode().splitlines() for k,v in r.items() if Path(k).name.startswith("modules.load")}
    results["dlkm_load"]={k:b.decode().splitlines() for k in ("modules.load","modules.load.gki") if (b:=read("vendor_dlkm","lib/modules/"+k)) is not None}
    with io.BufferedReader(stage.StoredMember(z,"components.zip")) as member,zipfile.ZipFile(member) as c:
        recipe=json.loads(c.read("recipe.json"))
        rules=json.loads(z.read("vendor-rules.json"))
        result={}
        for key,a in recipe["filesystem"]["vendor"].items():
            current=read("vendor",key)
            cur=sha(current)
            new=sha(c.read(a["payload"])) if "payload" in a else None
            if cur in (a["old"],new):
                state="accepted"
            elif key in rules:
                try:
                    stage.compat.merge_rules(current,rules[key],key);state="mergeable"
                except Exception as e:
                    state=str(e)
            else:
                state="unexpected contents"
            result[key]={"current":cur,"baseline":a["old"],"target":new,"result":state}
        results["vendor_actions"]=result
        targetmodules={Path(k).stem.replace("-","_") for a in (recipe["vendor_boot"]["paths"],recipe["filesystem"]["vendor_dlkm"]) for k,act in a.items() if k.endswith(".ko") and "payload" in act}
        results["source_module_names_without_same_name_6_6_payload"]={}
        for name,lines in {**results["boot_load"],**results["dlkm_load"]}.items():
            results["source_module_names_without_same_name_6_6_payload"][name]=[x for x in lines if x.strip() and Path(x.strip()).stem.replace("-","_") not in targetmodules]
    (base/"replay.json").write_text(json.dumps(results,indent=2))
    print({k: (v["exit"],(v["stderr"] or v["stdout"]).strip().splitlines()[-1]) for k,v in results.items() if k.endswith(("_stage","_inspect"))})
    print(results["independent_avb_check"])
    print([(k,v["result"]) for k,v in result.items() if v["result"]!="accepted"])

