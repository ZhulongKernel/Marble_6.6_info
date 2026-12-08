"""Read only this ROM archive. Only the trusted r31 package supplies executable Python."""
import sys, json, struct, shutil, hashlib, zipfile, re
from compression import zstd
from pathlib import Path

root = Path(__file__).resolve().parent
tmp = root / "offline-inputs"
tmp.mkdir(exist_ok=False)
rom = Path(sys.argv[1])
r31 = root.parent / "r31-group-e/Marble-HyperOS-r31-Group-E.zip"
sha = lambda b: hashlib.sha256(b).hexdigest()
def digest(p):
    with p.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()
def txt(b):
    return b.partition(b"\0")[0].decode("ascii")
def save(x):
    (root / "findings.json").write_text(json.dumps(x, ensure_ascii=False, indent=2), encoding="utf-8")
r = {"archive": rom.name,"archive_bytes":rom.stat().st_size}
with zipfile.ZipFile(rom) as z, zipfile.ZipFile(r31) as release:
    r["entries"] = [{"path":f.filename,"bytes":f.file_size} for f in z.infolist() if not f.is_dir()]
    for name in release.namelist():
        if re.fullmatch(r"stage/[a-z_]+\.py", name):
            (tmp / Path(name).name).write_bytes(release.read(name))
    sys.path.insert(0, str(tmp))
    import stage, compat
    physical = ("boot","dtbo","vendor_boot","vbmeta","vbmeta_system","recovery")
    for name in physical:
        with z.open("images/"+name+".img") as inp, (tmp/(name+".img")).open("wb") as out:
            shutil.copyfileobj(inp,out,1024*1024)
    r["boot_hashes"] = {n:digest(tmp/(n+".img")) for n in physical}
    v = (tmp/"vendor_boot.img").read_bytes()
    r["vendor_boot_layout"] = [struct.unpack_from("<I",v,o)[0] for o in (8,12,24,2100,2112,2116,2120,2124)]
    h, ram, dtb, tbl, cfg = stage.vendor_parts(v)
    boot=(tmp/"boot.img").read_bytes()
    kern=boot[4096:4096+struct.unpack_from("<I",boot,8)[0]]
    r["kernel"] = stage.kernel_name(kern)
    r["kernel_sha256"] = sha(kern)
    r["source_pair"] = [compat.dtbo_fingerprint(tmp/"dtbo.img"),sha(dtb)]
    r["accepted_pairs"] = json.loads(release.read("source-trees.json"))
    r["avb"]={}
    for n in ("vbmeta","vbmeta_system"):
        header,ds,k=stage.avb_info(tmp/(n+".img"))
        r["avb"][n]={"flags":header.flags,"key_metadata_bytes":header.public_key_metadata_size,"algorithm_type":header.algorithm_type,
                     "descriptors":[[type(x).__name__,getattr(x,"partition_name","")] for x in ds]}
    save(r)
    with z.open("images/super.img.zst") as com, zstd.open(com) as f:
        meta=f.read(524288)
        max_size,slots,block=struct.unpack_from("<III",meta,4136)
        base=12288
        hsize=struct.unpack_from("<I",meta,base+8)[0]
        header=meta[base:base+hsize]
        assert sha(header[:12]+bytes(32)+header[44:])==header[12:44].hex()
        size,=struct.unpack_from("<I",header,44)
        table=meta[base+hsize:base+hsize+size]
        assert sha(table)==header[48:80].hex()
        assert meta[base:base+hsize+size]==meta[base+slots*max_size:base+slots*max_size+hsize+size]
        def records(off, fmt):
            start,count,unit=struct.unpack_from("<III",header,off)
            assert struct.calcsize(fmt)==unit and start+count*unit<=len(table)
            return [struct.unpack_from(fmt,table,start+i*unit) for i in range(count)]
        groups=records(104,"<36sIQ")
        devices=records(116,"<QIIQ36sI")
        extents=records(92,"<QIQI")
        assert len(devices)==1
        r["super_bytes"]=devices[0][3]
        r["group_limits"]={txt(n):s for n,_,s in groups}
        r["logical"]={}
        chunks=[]
        for name,attr,start,count,grp in records(80,"<36sIIII"):
            name=txt(name)
            assert re.fullmatch("[a-z_]+",name)
            ext=extents[start:start+count]
            total=0
            for num,kind,sector,dev in ext:
                assert kind==dev==0 and sector*512+num*512<=r["super_bytes"]
                if name.endswith("_a"):
                    chunks.append((sector*512,num*512,tmp/(name[:-2]+".img"),total))
                total+=num*512
            r["logical"][name]={"bytes":total,"group":txt(groups[grp][0]),"extents":len(ext)}
        used=sum(x["bytes"] for x in r["logical"].values() if x["group"]=="qti_dynamic_partitions_a")
        r["a_group_free_bytes"]=r["group_limits"]["qti_dynamic_partitions_a"]-used
        save(r)
        cursor=len(meta)
        for start,length,dest,offset in sorted(chunks):
            assert start>=cursor
            while cursor<start:
                buf=f.read(min(4*1024**2,start-cursor)); assert buf; cursor+=len(buf)
            with dest.open("ab") as output:
                assert output.tell()==offset
                end=start+length
                while cursor<end:
                    buf=f.read(min(4*1024**2,end-cursor)); assert buf
                    output.write(buf); cursor+=len(buf)
        while buf:=f.read(4*1024**2):
            cursor+=len(buf)
        r["super_decoded_bytes"]=cursor
        assert cursor==r["super_bytes"]
    r["logical_hashes"]={n:digest(tmp/(n+".img")) for n in ("vendor","vendor_dlkm")}
r["archive_sha256"]=digest(rom)
save(r)
print("Extraction complete.")

