"""Independent final-image semantic diff for the first-stage dependency repair."""
from pathlib import Path
import json,struct
R=Path(__file__).resolve().parent.parent;old=R/'candidate-v5-pstore';new=R/'candidate-v6-recovery-node'
def decode(b):
 assert b[:4]==bytes.fromhex('d00dfeed')
 pos,strings=struct.unpack_from('>II',b,8);stack=[];props={};nodes=set()
 while True:
  token=struct.unpack_from('>I',b,pos)[0];pos+=4
  if token==1:
   end=b.index(0,pos);stack.append(b[pos:end].decode());pos=(end+4)&~3;nodes.add('/'.join(stack) or '/')
  elif token==2:stack.pop()
  elif token==3:
   length,name=struct.unpack_from('>II',b,pos);pos+=8;start=strings+name;end=b.index(0,start)
   props['/'.join(stack)+'/'+b[start:end].decode()]=b[pos:pos+length];pos=(pos+length+3)&~3
  elif token==4:continue
  elif token==9:break
  else:raise AssertionError(token)
 return props,nodes
def parts(p):
 data=p.read_bytes();u=lambda off:struct.unpack_from('<I',data,off)[0];al=lambda n:(n+4095)//4096*4096
 assert data[:8]==b'VNDRBOOT' and u(8)==4 and u(12)==4096
 rs,ds,ts,bs=[u(n) for n in [24,2100,2112,2124]];do=4096+al(rs);to=do+al(ds);bo=to+al(ts)
 bundle=data[do:do+ds];dts=[];offset=0
 while offset<len(bundle):
  length=struct.unpack_from('>I',bundle,offset+4)[0];assert length>=40
  dts.append(bundle[offset:offset+length]);offset+=length
 assert offset==len(bundle)
 return data[4096:4096+rs],data[to:to+ts],data[bo:bo+bs],dts
a=parts(old/'vendor_boot.img');b=parts(new/'vendor_boot.img');assert a[:3]==b[:3] and len(a[3])==len(b[3])==4
rows=[];target='/firmware/android/vbmeta/parts'
for i,(before,after) in enumerate(zip(a[3],b[3])):
 p,n=decode(before);q,m=decode(after);assert target not in p and q[target]==b'recovery\0'
 assert {k:v for k,v in q.items() if k!=target}==p
 assert not n-m and m-n<={'/firmware','/firmware/android','/firmware/android/vbmeta'}
 rows.append({'base':i,'only_new_property':target,'value':'recovery','new_nodes':sorted(m-n),'other_properties_preserved':True})
assert (old/'boot.img').samefile(new/'boot.img') and (old/'dtbo.img').samefile(new/'dtbo.img') and (old/'recovery.img').samefile(new/'recovery.img')
report={'status':'PASS','actual_vendor_boot_images_decoded':True,'compressed_ramdisk_table_bootconfig_identical':True,'boot_dtbo_recovery_same_files':True,'DTBs':rows}
(R/'integration/v6-independent-dt-check.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))
