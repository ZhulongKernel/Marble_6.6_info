"""Retain symbol trimming while describing the exact 441-module API contract."""
from concurrent.futures import ThreadPoolExecutor
import hashlib,json,re,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;K=Path('<WSL_HOME>/marble66-root-build-20261116/sm8450');B=K.parent/'build';D=K.parent/'baseline-modules'
paths=list(D.glob('*.ko'));assert len(paths)==441
def read(p):
 text=subprocess.check_output(['modprobe','--show-modversions',str(p)],text=True)
 syms=[line.split()[1] for line in text.splitlines() if line.strip()]
 assert all(re.fullmatch(r'[A-Za-z_][A-Za-z_0-9]*',x) for x in syms)
 return p.name,syms
with ThreadPoolExecutor(max_workers=8) as pool:imports=dict(pool.map(read,paths))
needed=set().union(*[set(x) for x in imports.values()]);p=K/'abi_symbollist.raw';before=p.read_bytes();original=set(before.decode().splitlines());merged=original|needed
assert 'qcom_clk_get_voltage' in needed
p.write_text('\n'.join(sorted(merged))+'\n')
report={'policy':'CONFIG_TRIM_UNUSED_KSYMS remains enabled; preserve exact imported ABI of all441 required baseline modules plus pinned qcom public list','baseline_modules':441,'distinct_baseline_imports':len(needed),'initial_qcom_list_symbols':len(original),'merged_symbols':len(merged),'added_symbols':sorted(merged-original),'imports_by_module':imports,'before_sha256':hashlib.sha256(before).hexdigest(),'after_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'security_flags_changed':False,'source_export_existence_and_final_generated_CRCs_still_required':True}
(R/'required-441-api-whitelist.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:v for k,v in report.items() if k not in ['added_symbols','imports_by_module']}))
