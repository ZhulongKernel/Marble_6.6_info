"""Compare flattened trees by node and property, independently of binary offsets."""
import hashlib
import gzip
import struct
from pathlib import Path
import json
import sys

here=Path(__file__).resolve().parent
rom=here/"offline-inputs"
sys.path.insert(0,str(rom))
from image_layout import vendor_parts
stock=here.parents[2]/"marble-66-analysis-20261115/stock"
def props(blob):
    magic,size,off,strings,_,_,_,_,strsize,ssize=struct.unpack_from(">10I",blob)
    assert magic==0xd00dfeed and size<=len(blob)
    names=blob[strings:strings+strsize]
    end=off+ssize
    node=[]; values={}
    while off<end:
        token,=struct.unpack_from(">I",blob,off);off+=4
        if token==1:
            stop=blob.index(0,off,end);node.append(blob[off:stop].decode());off=(stop+4)&~3
            values["/".join(node)+"/"]=b""
        elif token==2:
            node.pop()
        elif token==3:
            length,index=struct.unpack_from(">II",blob,off);off+=8
            name=names[index:names.index(0,index)].decode()
            values["/".join(node)+"/"+name]=blob[off:off+length];off=(off+length+3)&~3
        elif token==9:
            assert not node
            return values
        elif token!=4:
            raise ValueError(token)
    raise ValueError("incomplete tree")
def trees(root,typ):
    if typ=="dtbo":
        b=(root/"dtbo.img").read_bytes()
        _,_,_,stride,count,off,_,_=struct.unpack_from(">8I",b)
        rows=[struct.unpack_from(">8I",b,off+i*stride) for i in range(count)]
        return [(sel,props(b[start:start+length])) for length,start,*sel in rows]
    data=vendor_parts((root/"vendor_boot.img").read_bytes())[2]; result=[]
    while data:
        n=struct.unpack_from(">I",data,4)[0]
        result.append(([],props(data[:n])));data=data[n:].lstrip(b"\0")
    return result
def short(value):
    if value is None:return None
    if len(value)<=24:return value.hex()
    return f"{len(value)}B sha256:{hashlib.sha256(value).hexdigest()}"
report={}
for typ in ("dtbo","dtb"):
    a,b=trees(stock,typ),trees(rom,typ);assert len(a)==len(b)
    results=[]
    for i,((selectors,old),(current,new)) in enumerate(zip(a,b)):
        delta={k:[short(old.get(k)),short(new.get(k))] for k in sorted(old.keys()|new.keys()) if old.get(k)!=new.get(k)}
        if delta or selectors!=current:
            results.append({"index":i,"selectors_equal":selectors==current,"changes":delta})
    print(typ,len(a),len(results),sorted({k for r in results for k in r["changes"]})[:24])
    report[typ]={"total":len(a),"changed":results}
(here/"device-trees.json.gz").write_bytes(gzip.compress(json.dumps(report,indent=2).encode(),mtime=0))

