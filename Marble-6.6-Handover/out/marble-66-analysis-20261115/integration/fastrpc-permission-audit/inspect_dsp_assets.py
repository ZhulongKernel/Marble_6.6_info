from pathlib import Path
import subprocess,re,json,os
r=Path('/mnt/marble-vendor-candidate');a=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit')
for n,p in [('old',r/'lib64/libcdsprpc.so'),('new',a/'prepared-rpc/libcdsprpc.so')]:
 strings=subprocess.check_output(['strings',str(p)],text=True).splitlines();short=[x for x in strings if len(x)<180 and any(y in x for y in ['fastrpc_shell','/vendor/','/dsp/','/system/','ADSP_LIBRARY_PATH','DSP_LIBRARY_PATH'])];print(n,json.dumps(short,indent=2))
for n in ['firmware','firmware_mnt','dsp','lib/rfsa/adsp','lib64/rfsa/adsp','etc/firmware']:
 p=r/n
 print(n,'exists',p.exists(),'link',os.readlink(p) if p.is_symlink() else None)
 if p.is_dir():
  files=list(p.rglob('*'));sel=[str(x.relative_to(r)) for x in files if any(y in x.name.lower() for y in ['fastrpc','shell','cdsp','adsp','slpi','snpe','qnnhtp'])];print(json.dumps(sel[:80]));print('entries',len(files),'selected',len(sel))
