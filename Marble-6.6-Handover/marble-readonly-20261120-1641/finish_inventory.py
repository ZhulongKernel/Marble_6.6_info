from pathlib import Path
import subprocess as sp,json,re,collections
D=Path(__file__).parent
A=['adb','-s','<DEVICE_SERIAL_1>','shell','-T','su','-c','sh']
def run(s):return sp.run(A,input=s+'\n',encoding='utf8',errors='replace',capture_output=True,timeout=60,check=True).stdout
j=json.loads((D/'module-inventory.json').read_text(encoding='utf8'));ids={};out=run("for f in /sys/module/*/notes/.note.gnu.build-id; do printf '%s ' \"$f\"; od -An -v -tx1 \"$f\" | tr -d ' \\n'; echo; done")
for line in out.splitlines():
 p,_,v=line.strip().partition(' ')
 if len(v)==72 and v[24:32]=='474e5500':ids[p.split('/')[3]]=v[32:]
byid={v['notes'][-1].split()[-1]:p for p,v in j['disk'].items() if v['notes']};c=collections.Counter()
for n,v in j['loaded'].items():
 i=ids.get(n);v['live_build_id']=i;v['disk_file_matched_by_build_id']=byid.get(i);c['matched' if i in byid else ('different_or_absent' if i else 'no_sysfs_id')]+=1
(D/'module-inventory.json').write_text(json.dumps(j,ensure_ascii=False,indent=1),encoding='utf8');print(c)
x=run('dumpsys media.metrics');counts=collections.Counter()
for l in x.splitlines():
 if not re.search(r'mediadrm|media_drm',l,re.I):continue
 event=re.search(r'\{\s*(mediadrm[.\w]*|media_drm_\w+|mediametrics_mediadrm_reported)[:,]',l,re.I)
 if not event:continue
 vs=re.findall(r'\b(scheme|security_level|requested_security_level|opened_security_level|securityLevel|api|error_code|cdm_err|oem_err|version|description|vendor)\s*[:=]\s*([^,)}]*?)(?=\s+\w+:|[,)}])',l)
 counts[(event[1],tuple(vs))]+=1
text='\n'.join(f'{v} x {k}' for k,v in counts.items());(D/'drm-metrics-summary.txt').write_text(text,encoding='utf8');print(text[:5500]);print('kernel config flags:',[s for s in (D/'running-kernel.config').read_text().splitlines() if re.search(r'^(CONFIG_(BUILD_SALT|KSU|LTO_CLANG|MODULE_FORCE_LOAD)|# CONFIG_MODULE_FORCE_LOAD)',s)][:30])
