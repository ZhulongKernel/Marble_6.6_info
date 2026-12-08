from pathlib import Path
import json,re
O=Path(__file__).resolve().parent
stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
deps={}
for line in (stage/'modules.dep').read_text().splitlines():
 n,d=line.split(':',1);deps[n]=d.split()
norm=lambda n:n.removesuffix('.ko').replace('-','_')
index={norm(n):n for n in deps};assert len(index)==len(deps)
builtin={norm(Path(x).name) for x in (stage/'modules.builtin').read_text().splitlines()}
soft={}
for line in (stage/'modules.softdep').read_text().splitlines():
 if not line.startswith('softdep '):continue
 words=line.split();name=words[1];assert words[2]=='pre:'
 soft[name]=[x for x in words[3:] if x!='post:']
roots=['msm_drm.ko','dwc3-msm.ko','phy-msm-snps-eusb2.ko','phy-msm-ssusb-qmp.ko','repeater-i2c-eusb2.ko','ucsi_qti_glink.ko']
# The device uses eUSB2; last run attempted the controller before its PHY.
# This is an explicit experiment, not a claim that probe dependencies are complete.
device_pre={'dwc3-msm.ko':['repeater-i2c-eusb2.ko','phy-msm-snps-eusb2.ko']}
seen=set();active=set();out=[];pre={};built=[]
def visit(n):
 if n in seen:return
 assert n not in active and n in deps,(n,'dependency missing or cycle')
 active.add(n);pre[n]=[]
 for raw in soft.get(norm(n),[]):
  key=norm(raw)
  if key in index:dep=index[key];pre[n].append(dep);visit(dep)
  elif key in builtin:built.append(raw)
  else:raise AssertionError(('unresolved softdep',n,raw))
 for dep in device_pre.get(n,[]):visit(dep)
 for dep in deps[n]:visit(dep)
 active.remove(n);seen.add(n);out.append(n)
for n in roots:visit(n)
report={'status':'STATIC_HARD_AND_PRE_SOFTDEP_CLOSURE','roots':roots,'ordered':out,'pre_softdeps':{k:v for k,v in pre.items() if v},'experimental_device_order':device_pre,'builtin_softdeps':sorted(set(built)),'warning':'Module dependency closure cannot prove hardware probe completion or correct load ordering for undeclared dependencies.'}
(O/'display-usb-softdep-audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({'count':len(out),'pre_softdeps':report['pre_softdeps'],'builtin':report['builtin_softdeps']},indent=2))
