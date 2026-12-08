from pathlib import Path
import subprocess,json,hashlib,re
o=Path(__file__).resolve().parent;out={}
for name in ['libSnpeHtpV68Stub.so','libSnpeHtpV69Stub.so']:
 p=Path('/mnt/marble-vendor-original/lib64')/name
 rel=subprocess.check_output(['readelf','-rW',str(p)],text=True)
 syms=subprocess.check_output(['readelf','-sW',str(p)],text=True)
 dyn=subprocess.check_output(['readelf','-dW',str(p)],text=True)
 out[name]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'relocations':[l for l in rel.splitlines() if 'remote_session_control' in l or 'remote_handle_control' in l],'anchor':[l for l in syms.splitlines() if 'stubLoadMemAllocFuncs' in l],'needed':re.findall(r'\(NEEDED\).*\[(.*?)\]',dyn)}
(o/'snpe-inputs.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
