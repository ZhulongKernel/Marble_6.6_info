"""Draft Skyward config from this phone's read-only 6.6 module inventory."""
from pathlib import Path
import json,tomllib
O=Path(__file__).resolve().parent;R=O.parent
raw=(R/'skyward-modules-dep-live-20261117.txt').read_text(encoding='utf-8-sig')
deps={}
for line in raw.splitlines():
 if ':' not in line:continue
 left,right=line.split(':',1);deps[Path(left).name]=[Path(x).name for x in right.split()]
norm=lambda x:x.removesuffix('.ko').replace('-','_')
index={norm(x):x for x in deps};assert len(index)==len(deps)
audit=json.loads((R/'recovery-dual-kernel-20261116/display-usb-softdep-audit.json').read_text())
soft=audit['pre_softdeps'];extra=audit['experimental_device_order']
roots=['msm_drm.ko','goodix_ts.ko','dwc3-msm.ko','phy-msm-snps-eusb2.ko','phy-msm-ssusb-qmp.ko','repeater-i2c-eusb2.ko','ucsi_qti_glink.ko']
seen=set();active=set();order=[]
def visit(n):
 if n in seen:return
 assert n in deps and n not in active,('missing/cycle',n)
 active.add(n)
 for x in soft.get(n,[])+extra.get(n,[]):visit(x)
 for x in deps[n]:visit(x)
 active.remove(n);seen.add(n);order.append(n)
for root in roots:visit(root)
for n in order:
 for d in deps[n]+soft.get(n,[])+extra.get(n,[]):assert order.index(d)<order.index(n),(n,d)
names=[n.removesuffix('.ko') for n in order]
assert 'goodix_ts' in names and 'msm_drm' in names and 'fts_touch_spi' not in names
text='''# Draft for this phone only; generated from its live 6.6 module graph.
# Requires stock OS3.0.5.0 recovery and the currently installed 6.6 vendor_dlkm.
# Not a supported or device-tested configuration; do not flash.
[device]
codename = "marble"
brand = "Redmi"
model = "23049RAD8C"
ab = true
os_version_prop = "ro.mi.os.version.incremental"

[display]
width = 1080
height = 2400
density = 440

[modules]
kernel_release = "6.6.144-4k-g225ffe72c6f3-dirty"
# The full current vendor_dlkm holds the dependencies in the same directory.
sources = ["vendor_dlkm"]
# Skyward's load() handles hard dependencies; the explicit order also supplies
# known pre-softdeps and the experimental eUSB2-before-controller constraint.
load = [
'''+''.join('    '+json.dumps(n)+',\n' for n in names)+''']
'''
cfg=tomllib.loads(text);assert cfg['device']['codename']=='marble' and cfg['modules']['load']==names
(O/'marble-6.6-DRAFT.toml').write_text(text,encoding='utf-8')
result={'status':'DRAFT_NOT_DEVICE_TESTED','module_count':len(order),'roots':roots,'ordered_modules':order,'derived_from':'live /vendor_dlkm/lib/modules/modules.dep plus 6.6 softdep audit','limits':['Not validated by Skyward parser or packer yet.','Device-specific USB probe, display, touch, AVB and userdata decryption untested.','Only this phone and current 6.6 release; not a universal config.']}
(O/'module-plan.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'count':len(order),'config':str(O/'marble-6.6-DRAFT.toml')},indent=2))
