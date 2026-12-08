"""Verify each byte using the actual Recovery unzip executable under QEMU."""
from pathlib import Path
import hashlib,json,subprocess
R=Path(__file__).resolve().parent;root=R/'recovery-fixture';M=json.loads((R.parent/'stable-20261116-brightness-camera/manifest.json').read_text());final=R/'Marble_OS3.0.5.0_6.6_Stable_A_Recovery_Candidate.zip';zipfile=final if final.exists() else R/'payload.partial.zip';report=[]
for n in ['boot_a','vendor_boot_a','dtbo_a','vendor_a','vendor_dlkm_a','vbmeta_system_a','vbmeta_a']:
 cmd=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={root}/system/lib64',str(root/'system/bin/linker64'),str(root/'system/bin/ziptool'),'unzip','-p',str(zipfile),'images/'+n+'.img']
 with subprocess.Popen(cmd,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL) as p:
  h=hashlib.sha256();size=0
  for b in iter(lambda:p.stdout.read(1024*1024),b''):h.update(b);size+=len(b)
  p.stdout.close();rc=p.wait(timeout=30)
 v=M['images']['stable/'+n+'.img'];assert rc==0 and h.hexdigest()==v['sha256'] and size==v['bytes'],n
 report.append({'name':n,'bytes':size,'sha256':h.hexdigest()});print('RECOVERY_UNZIP_PASS',n,flush=True)
name='final-recovery-ziptool-readback.json' if zipfile==final else 'recovery-ziptool-readback.json'
(R/name).write_text(json.dumps({'status':'PASS_EXACT_RECOVERY_ZIPTOOL_QEMU','archive':zipfile.name,'files':report,'device_tested':False},indent=2)+'\n')
