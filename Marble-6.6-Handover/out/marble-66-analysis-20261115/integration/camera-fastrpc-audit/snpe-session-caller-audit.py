from pathlib import Path
import subprocess,json,hashlib
O=Path(__file__).resolve().parent;V=Path('/mnt/marble-vendor-original/lib64');report={}
for name in ['libsnpe_dsp_domains_v3.so','libSnpeHtpV69Stub.so','libSnpeHtpV68Stub.so','libsnpe_dsp_domains_v2.so']:
 p=V/name;lines=subprocess.check_output(['llvm-objdump-21','-d','--no-show-raw-insn',str(p)],text=True).splitlines();chunks=[]
 for i,line in enumerate(lines):
  if '\tbl\t' in line and 'remote_session_control@plt' in line:chunks.append('\n'.join(lines[max(0,i-14):i+24]))
 (O/('session-callers-'+name+'.asm')).write_text('\n\n'.join(chunks)+'\n');report[name]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'direct_control_call_count':len(chunks),'excerpts':chunks}
(O/'snpe-session-callers.json').write_text(json.dumps(report,indent=2)+'\n')
print('\n\n'.join(name+'\n'+('\n\n'.join(v['excerpts'])) for name,v in report.items()))
