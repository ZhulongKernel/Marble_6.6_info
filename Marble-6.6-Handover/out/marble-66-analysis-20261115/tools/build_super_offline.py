"""Reallocate a read-only captured LP template into a LOCAL raw super image.

Format references: adjacent AOSP android15-release lp_metadata_format.h,
lp_writer.cpp and lp_utility.cpp. No adb, fastboot, or block-device access.
"""
from pathlib import Path
import argparse, hashlib, json, struct

def sha(b): return hashlib.sha256(b).digest()
def name(b): return b.split(b'\0', 1)[0].decode('ascii')
def checked(data, offset, checksum_offset, size):
    b = bytearray(data[offset:offset+size])
    assert len(b) == size
    expected = bytes(b[checksum_offset:checksum_offset+32])
    b[checksum_offset:checksum_offset+32] = bytes(32)
    assert sha(b) == expected, ('checksum', offset)
    return bytearray(data[offset:offset+size])

def parse(prefix):
    magic, size = struct.unpack_from('<II', prefix, 4096)
    assert (magic, size) == (0x616c4467, 52)
    geom = checked(prefix,4096,8,size)
    assert prefix[4096:8192] == prefix[8192:12288]
    maximum, slots, block = struct.unpack_from('<III',geom,40)
    assert (maximum,slots,block)==(65536,3,4096)
    copies=[]
    for index in range(2*slots):
        off=12288+index*maximum
        magic,major,minor,hs=struct.unpack_from('<IHHI',prefix,off)
        assert (magic,major,minor,hs)==(0x414c5030,10,2,256)
        header=checked(prefix,off,12,hs)
        ts=struct.unpack_from('<I',header,44)[0]
        assert hs+ts<=maximum
        tables=bytearray(prefix[off+hs:off+hs+ts])
        assert sha(tables)==header[48:80]
        descriptors=[struct.unpack_from('<III',header,p) for p in (80,92,104,116)]
        assert [d[2] for d in descriptors]==[52,24,48,64]
        for start,count,entry in descriptors: assert start+count*entry<=ts
        copies.append((header,tables,descriptors))
    return maximum,slots,block,copies

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--candidate',type=Path,required=True)
    ap.add_argument('--template',type=Path,required=True);ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--metadata-only',action='store_true');a=ap.parse_args()
    assert a.output.suffix=='.img' and not a.output.exists(), 'Refuse overwrite'
    prefix=a.template.read_bytes();maximum,slots,block,copies=parse(prefix)
    h,t,ds=copies[0];po,pn,_=ds[0];eo,en,_=ds[1];go,gn,_=ds[2];bo,bn,_=ds[3]
    assert bn==1 and struct.unpack_from('<I',h,128)[0]==1
    first,align,alignoff,device_size=struct.unpack_from('<QIIQ',t,bo)
    assert (first,align,alignoff,device_size)==(2048,1048576,0,9663676416)
    groups=[struct.unpack_from('<36sIQ',t,go+i*48) for i in range(gn)]
    usage=[0]*gn; cursor=first*512; images=[]; used_extents=set()
    for i in range(pn):
        loc=po+i*52;raw,attrs,ei,ec,gi=struct.unpack_from('<36sIIII',t,loc);part=name(raw)
        assert attrs==1 and gi<gn
        if part.endswith('_b'):
            assert ec==0
            continue
        assert part.endswith('_a') and ec==1 and ei<en and ei not in used_extents
        used_extents.add(ei);p=a.candidate/(part[:-2]+'.img');size=p.stat().st_size
        assert size%block==0
        cursor=(cursor+align-1)//align*align
        assert cursor+size<=device_size
        struct.pack_into('<QIQI',t,eo+ei*24,size//512,0,cursor//512,0)
        images.append({'partition':part,'file':p.name,'offset':cursor,'bytes':size})
        usage[gi]+=size;cursor+=size
    assert len(used_extents)==en and len(images)==7
    for i,(raw,flags,limit) in enumerate(groups):
        assert flags==0 and (not limit or usage[i]<=limit),name(raw)
    h[48:80]=sha(t);h[12:44]=bytes(32);h[12:44]=sha(h)
    out=bytearray(prefix[:first*512]);metadata=h+t
    for i in range(2*slots):
        start=12288+i*maximum;out[start:start+maximum]=metadata+bytes(maximum-len(metadata))
    parse(out)
    with a.output.open('xb') as f:
        f.write(out)
        if not a.metadata_only:
            for item in images:
                f.seek(item['offset']);digest=hashlib.sha256()
                with (a.candidate/item['file']).open('rb') as src:
                    while b:=src.read(8*1024*1024):f.write(b);digest.update(b)
                item['sha256']=digest.hexdigest()
            f.truncate(device_size)
    report={'format':'AOSP LP 10.2 raw','metadata_copies':6,'geometry_copies':2,
            'device_bytes':device_size,'images':images,'group_usage':usage,
            'metadata_only':a.metadata_only,'scope':'offline candidate; no device boot validation'}
    a.output.with_suffix('.layout.json').write_text(json.dumps(report,indent=2))
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
