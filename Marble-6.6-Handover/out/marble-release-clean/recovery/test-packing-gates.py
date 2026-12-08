"""Offline gate tests only. Neither test gets to packing or signing."""
from pathlib import Path
import os,sys,subprocess,json
D=Path(__file__).resolve().parent; root=Path('<WSL_HOME>/marble-release-clean/recovery'); dest=root/'recovery-r20-clean-OFFLINE.img';assert not dest.exists(); env=dict(os.environ,TMPDIR=str(root)); cases=[(['--write-candidate'],'explicit 70-module directory'),(['--modules',str(D),'--recovery-msm-drm',str(D/'not-a-module'),'--recovery',str(D/'components/recovery'),'--system-init',str(D/'components/system-init'),'--manifest',str(D/'recovery-modules.TEMPLATE.json'),'--write-candidate'],'external kernel acceptance missing')];checks=[]
for args,why in cases:
 proc=subprocess.run([sys.executable,'-B',str(D/'prepare-recovery.py'),*args],env=env,capture_output=True,text=True);assert proc.returncode!=0 and why in proc.stderr and not dest.exists(),(proc.returncode,proc.stderr);checks.append(why)
print(json.dumps({'write_blocked_when':checks,'no_new_image':True},indent=2))
