from pathlib import Path
import hashlib,json,re,subprocess
O=Path(__file__).resolve().parent;R=O.parents[1]
files={'stock':R/'stock/dlkm-files/smcinvoke_dlkm.ko','donor':R/'pixel/vendor_dlkm/lib/modules/smcinvoke_dlkm.ko','new-native':Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/securemsm-kernel/smcinvoke_dlkm.ko')}
out={}
for key,p in files.items():
 if not p.exists():continue
 syms=subprocess.check_output(['readelf','-sW',str(p)],text=True);chosen=[l for l in syms.splitlines() if l.split() and l.split()[-1] in ['smcinvoke_ioctl','process_invoke_req']]
 names=['smcinvoke_ioctl']
 asm=subprocess.check_output(['llvm-objdump-21','-d','--disassemble-symbols='+','.join(names),str(p)],text=True);(O/f'{key}-smcinvoke-ioctl.asm').write_text(asm)
 out[key]={'file':str(p),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'symbols':chosen,'ioctl_dispatch':asm}
 print(key,out[key]['sha256']);print('\n'.join(chosen));print('\n'.join(asm.splitlines()[:100]))
(O/'smci-module-dispatch.json').write_text(json.dumps(out,indent=2)+'\n')
