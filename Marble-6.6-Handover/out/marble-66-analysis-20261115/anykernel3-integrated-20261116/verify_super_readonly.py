from pathlib import Path
import json
R=Path(__file__).resolve().parent
raw=(R/'current-super-readonly.json').read_text(encoding='utf-8-sig');m,end=json.JSONDecoder().raw_decode(raw)
parts=m['partitions'];groups=m['groups'];g=next(x for x in groups if x['name']=='qti_dynamic_partitions')
used=sum(int(x['size']) for x in parts if x['group_name']==g['name']);maximum=int(g['maximum_size']);target=next(x for x in parts if x['name']=='vendor_dlkm')
assert int(target['size'])==309940224 and maximum-used>=1048576
assert 'Update state: none' in raw[end:]
r={'status':'PASS_CURRENT_GROUP_CAPACITY_READONLY','used_bytes':used,'group_max_bytes':maximum,'free_bytes':maximum-used,'required_growth_bytes':1048576,'current_vendor_dlkm_bytes':int(target['size']),'snapshot_state':'none','partition_modified':False,'warning':'Snapshot and metadata must be rechecked immediately before any future test.'}
(R/'current-super-verification.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r))
