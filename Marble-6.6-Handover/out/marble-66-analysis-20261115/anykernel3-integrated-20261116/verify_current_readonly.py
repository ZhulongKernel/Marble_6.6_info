from pathlib import Path
import json,re
R=Path(__file__).resolve().parent
script=(R/'anykernel.sh').read_text();raw=(R/'current-source-readonly.txt').read_text(encoding='utf-8-sig')
names={'boot_a':'old_boot','vendor_boot_a':'old_vboot','dtbo_a':'old_dtbo','recovery_a':'old_rec','vbmeta_system_a':'old_vbs','vbmeta_a':'old_vb','vendor_a':'old_vendor','vendor_dlkm_a':'old_dlkm'}
actual={line.split()[-1].split('/')[-1]:line.split()[0].lower() for line in raw.splitlines() if len(line.split())==2}
out={}
for part,var in names.items():
 m=re.search(r'(?m)^'+var+r'=([0-9a-f]{64})$',script);assert m and actual.get(part)==m.group(1),part
 out[part]=actual[part]
result={'status':'PASS_CURRENT_SOURCE_8_PARTITIONS_READONLY','hashes':out,'source_may_change_before_any_future_test':True,'partition_write_performed':False}
(R/'current-source-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(result['status'])
