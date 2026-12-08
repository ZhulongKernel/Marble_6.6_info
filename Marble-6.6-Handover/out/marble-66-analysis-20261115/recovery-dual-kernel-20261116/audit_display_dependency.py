from pathlib import Path
import json
O=Path(__file__).resolve().parent
stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
deps={}
for line in (stage/'modules.dep').read_text().splitlines():
 k,v=line.split(':',1);deps[k]=v.split()
roots=['msm_drm.ko','dwc3-msm.ko','phy-msm-snps-eusb2.ko','phy-msm-ssusb-qmp.ko','repeater-i2c-eusb2.ko','ucsi_qti_glink.ko']
prior=json.loads((O/'usb-early-audit.json').read_text());early=set(prior['vendor_boot_module_names'])
seen=set();stack=set();order=[]
def visit(n):
 if n in seen:return
 assert n in deps and n not in stack,n
 stack.add(n)
 for d in deps[n]:visit(d)
 stack.remove(n);seen.add(n);order.append(n)
for n in roots:visit(n)
log=(O/'failed-test-20261117/minidump/20261117T043316Z/kernel-log.txt').read_text(errors='replace')
def logged(n):
 name=n[:-3].replace('-','_')
 return ('['+name+']') in log or ('loaded '+n) in log
rows=[{'module':n,'in_vendor_boot':n in early,'explicit_log_evidence':logged(n),'dependencies':deps[n]} for n in order]
report={'roots':roots,'closure_count':len(rows),'ordered':rows,'softdeps':(stage/'modules.softdep').read_text(),'limits':'Symbol dependencies are not all probe/DT dependencies; missing log evidence is not proof of absent module. No runtime changes.'}
(O/'display-usb-dependency-audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({'closure_count':len(rows),'extra_not_in_vendor_boot':[r['module'] for r in rows if not r['in_vendor_boot']],'msm_drm_explicit_log_evidence':logged('msm_drm.ko')},indent=2))
