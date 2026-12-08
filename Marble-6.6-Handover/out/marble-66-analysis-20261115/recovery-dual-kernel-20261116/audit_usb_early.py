from pathlib import Path
import sys, json
O=Path(__file__).resolve().parent
R=O.parent
sys.path.insert(0,str(R/'final-kernel-pipeline'))
from image_layout import vendor_parts,raw_cpio,parse_cpio,boot_parts
stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
want=['dwc3-msm.ko','phy-msm-snps-eusb2.ko','phy-msm-ssusb-qmp.ko','repeater-i2c-eusb2.ko','ucsi_qti_glink.ko']
deps={}
for line in (stage/'modules.dep').read_text().splitlines():
 k,v=line.split(':',1); deps[k]=v.split()
ordered=[]; visited=set(); active=set()
def visit(name):
 if name in visited:return
 assert name not in active, name
 assert name in deps and (stage/name).is_file(),name
 active.add(name)
 for dep in deps[name]:visit(dep)
 active.remove(name);visited.add(name);ordered.append(name)
for name in want:visit(name)
_,ram,_,_,_=vendor_parts((O/'pretest-backup-20261116/vendor_boot_a.img').read_bytes())
e=parse_cpio(raw_cpio(ram))
load={n:v[1].decode(errors='replace') for n,v in e.items() if n.endswith('modules.load') or n.endswith('modules.load.recovery')}
bootmods=[n for n in e if n.endswith('.ko')]
h,k,ram=boot_parts((O/'recovery-6.6-touch-usb-v2-NOT-TESTED.img').read_bytes())
re=parse_cpio(raw_cpio(ram))
result={'requested':want,'closure_topological':ordered,'closure_count':len(ordered),'vendor_boot_module_names':[Path(x).name for x in bootmods], 'vendor_boot_load_files':load,'recovery_binaries':{x:x in re for x in ('system/bin/logcat','system/bin/crash_dump64','system/bin/recovery','system/bin/sh')},'module_sizes':{n:(stage/n).stat().st_size for n in ordered}}
(O/'usb-early-audit.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
