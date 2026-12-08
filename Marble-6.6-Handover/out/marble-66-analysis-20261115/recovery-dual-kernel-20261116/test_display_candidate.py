from pathlib import Path
import json,sys
O=Path(__file__).resolve().parent;sys.path.insert(0,str(O))
from recovery_display_candidate import load_plan
plan=load_plan()
assert len(plan)==len(set(plan)) and 'msm_drm.ko' in plan
assert all(x in plan for x in ('dwc3-msm.ko','phy-msm-snps-eusb2.ko','ucsi_qti_glink.ko'))
stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
deps={}
for l in (stage/'modules.dep').read_text().splitlines():
 n,d=l.split(':',1);deps[n]=d.split()
for i,n in enumerate(plan):
 for d in deps[n]:assert d in plan[:i],(n,d)
audit=json.loads((O/'display-usb-softdep-audit.json').read_text())
for section in ('pre_softdeps','experimental_device_order'):
 for n,items in audit[section].items():
  for dep in items:assert plan.index(dep)<plan.index(n),(n,dep)
print('PASS hard dependencies, pre-softdeps, experimental PHY ordering and ABI roots')
