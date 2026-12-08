"""Read-only verification of a LOCAL raw super, including every payload byte."""
from pathlib import Path
import argparse, hashlib, json, struct
from build_super_offline import parse, name

def verify(image, candidate):
    with image.open('rb') as f:
        prefix=f.read(1048576)
        maximum,slots,block,copies=parse(prefix)
        assert all((h,t)==copies[0][:2] for h,t,d in copies), 'LP copies differ'
        h,t,ds=copies[0]
        po,pn,_=ds[0];eo,en,_=ds[1];go,gn,_=ds[2];bo,bn,_=ds[3]
        assert bn==1 and struct.unpack_from('<I',h,128)[0]==1
        first,alignment,alignment_offset,device_size=struct.unpack_from('<QIIQ',t,bo)
        assert device_size==9663676416==image.stat().st_size
        assert first*512>=12288+maximum*slots*2
        assert name(t[bo+24:bo+60])=='super'
        groups=[struct.unpack_from('<36sIQ',t,go+i*48) for i in range(gn)]
        assert {name(n):limit for n,flags,limit in groups}=={
            'default':0,'qti_dynamic_partitions_a':8589934592,
            'qti_dynamic_partitions_b':8589934592}
        expected={'odm','product','system','system_ext','vendor','vendor_dlkm','mi_ext'}
        found=set();empty=set();ranges=[];usage=[0]*gn;results={};seen_extents=set()
        for i in range(pn):
            raw,attrs,ei,ec,gi=struct.unpack_from('<36sIIII',t,po+i*52)
            part=name(raw);assert attrs==1 and gi<gn and ei+ec<=en
            base=part[:-2];assert base in expected
            if part.endswith('_b'):
                assert ec==0 and name(groups[gi][0])=='qti_dynamic_partitions_b'
                assert base not in empty;empty.add(base);continue
            assert part.endswith('_a') and base not in found and ec>0
            assert name(groups[gi][0])=='qti_dynamic_partitions_a';found.add(base)
            actual=hashlib.sha256();total=0
            for j in range(ei,ei+ec):
                assert j not in seen_extents;seen_extents.add(j)
                sectors,kind,start,device=struct.unpack_from('<QIQI',t,eo+j*24)
                begin=start*512;size=sectors*512
                assert kind==0 and device==0 and size>0 and size%block==0
                assert begin>=first*512 and begin+size<=device_size
                assert (begin+alignment_offset)%alignment==0
                ranges.append((begin,begin+size,part));f.seek(begin);left=size
                while left:
                    b=f.read(min(left,8*1024*1024));assert b
                    actual.update(b);left-=len(b)
                total+=size
            src=candidate/(base+'.img');assert total==src.stat().st_size
            with src.open('rb') as g:expected_sha=hashlib.file_digest(g,'sha256').hexdigest()
            assert actual.hexdigest()==expected_sha,part
            usage[gi]+=total;results[part]={'bytes':total,'sha256':expected_sha}
        assert found==empty==expected and len(seen_extents)==en
        ranges.sort()
        for a,b in zip(ranges,ranges[1:]):assert a[1]<=b[0],(a,b)
        for i,(n,flags,limit) in enumerate(groups):assert flags==0 and (limit==0 or usage[i]<=limit)
    return {'status':'PASS','format':'raw LP 10.2','geometry_checksums':2,
            'metadata_header_and_table_checksums':6,'all_payloads_match':results,
            'nonoverlapping_aligned_extents':True,'group_usage_bytes':usage,
            'empty_b_partitions':sorted(empty),'device_boot_tested':False}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('image',type=Path);p.add_argument('candidate',type=Path)
    a=p.parse_args();r=verify(a.image,a.candidate)
    a.image.with_suffix('.verification.json').write_text(json.dumps(r,indent=2))
    print(json.dumps(r,indent=2))
