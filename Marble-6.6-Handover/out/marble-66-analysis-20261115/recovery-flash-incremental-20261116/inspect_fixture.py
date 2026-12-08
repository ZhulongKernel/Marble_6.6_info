from pathlib import Path
import json,struct,sys
R=Path(__file__).resolve().parent;sys.path.insert(0,str(R.parent/'tools'))
from build_super_offline import parse,name
p=R/'synthetic-super.img'
with p.open('rb') as f: prefix=f.read(1048576)
_,slots,_,copies=parse(prefix);result=[]
for i,(_,t,d) in enumerate(copies):
 po,pn,_=d[0];eo,en,_=d[1];parts={}
 for j in range(pn):
  raw,attrs,ei,ec,gi=struct.unpack_from('<36sIIII',t,po+j*52)
  ranges=[]
  for x in range(ei,ei+ec):
   count,kind,start,dev=struct.unpack_from('<QIQI',t,eo+x*24);ranges.append([count*512,start*512])
  parts[name(raw)]={'bytes':sum(x[0] for x in ranges),'extents':ranges,'group':gi,'attributes':attrs}
 result.append({'copy_index':i,'slot':i%slots,'parts':parts})
for row in result:
 parts=row['parts'];active=row['slot'] in (0,1)
 assert parts['vendor_a']['bytes']==(6291456 if active else 8388608)
 assert parts['vendor_dlkm_a']['bytes']==(6291456 if active else 4194304)
 assert parts['system_a']['bytes']==4194304 and parts['system_b']['bytes']==0
 spans=sorted((start,start+length,n) for n,v in parts.items() for length,start in v['extents'])
 assert all(a[1]<=b[0] for a,b in zip(spans,spans[1:]))
(R/'lptools-fixture-result.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({'status':'PASS_ACTUAL_RECOVERY_LPTOOLS_FIXTURE_ONLY','slots_0_1_changed_and_2_untouched':True,'unchanged_partitions_preserved':True,'no_extent_overlap':True,'phone_tested':False}))
