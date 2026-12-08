import json, sys, os, subprocess, tempfile
from pathlib import Path
O=Path(__file__).resolve().parent
sys.path.insert(0,str(O))
from recovery_usb_diagnostic import make_loader,patch_init,patch_usb
audit=json.loads((O/'usb-early-audit.json').read_text())
mods=audit['closure_topological']
deps={}
stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
for line in (stage/'modules.dep').read_text().splitlines():
 k,v=line.split(':',1);deps[k]=v.split()
assert len(mods)==len(set(mods))
for i,name in enumerate(mods):
 for dep in deps[name]:assert dep in mods[:i], (name,dep)
loader=make_loader(mods)
assert 'ro.boot.hardware.sku' in loader and '6.6.144-4k-g225ffe72c6f3-dirty' in loader
assert loader.index('ro.boot.hardware.sku')<loader.index('insmod')
for mod in mods: assert mod in loader
generic=(O/'ramdisk-text/system/etc/init/hw/init.rc').read_text()
usb=(O/'ramdisk-text/init.recovery.usb.rc').read_text()
from usb_recovery_fix import apply
generic,usb=apply(generic,usb)
ng=patch_init(generic)
nu=patch_usb(usb)
assert ng.count('mount functionfs adb /dev/usb-ffs/adb')==0
assert nu.count('mount functionfs adb /dev/usb-ffs/adb')==1
assert 'mount pstore pstore /sys/fs/pstore' in ng
assert 'on property:init.svc.recovery=restarting' in ng
assert 'service recovery66-crash-capture' in ng
assert 'write /config/usb_gadget/g1/UDC ${sys.usb.controller}' in nu
with tempfile.TemporaryDirectory() as tmp:
 t=Path(tmp);bin=t/'bin';bin.mkdir();calls=t/'calls';modules=t/'modules';kmsg=t/'kmsg';modules.write_text('repeater 1 0 - Live 0\n')
 def tool(name,body):
  p=bin/name;p.write_text('#!/bin/sh\n'+body+'\n');p.chmod(0o755)
 tool('getprop','printf "%s\\n" "$TEST_SKU"')
 tool('uname','printf "%s\\n" "$TEST_RELEASE"')
 tool('insmod','printf "%s\\n" "$1" >> "$TEST_CALLS"; case "$1" in *redriver.ko) exit 1;; esac; exit 0')
 testloader=loader.replace('/proc/modules',str(modules)).replace('/dev/kmsg',str(kmsg)).replace('/recovery66-usb/',str(t)+'/')
 script=t/'loader.sh';script.write_text(testloader)
 env=os.environ.copy();env.update(PATH=str(bin)+':'+env['PATH'],TEST_SKU='marble',TEST_RELEASE='6.6.144-4k-g225ffe72c6f3-dirty',TEST_CALLS=str(calls))
 subprocess.run(['sh',str(script)],env=env,check=True)
 actual=[Path(x).name for x in calls.read_text().splitlines()]
 assert actual==mods[1:],(actual,mods)
 calls.unlink();env['TEST_RELEASE']='5.10.1';subprocess.run(['sh',str(script)],env=env,check=True);assert not calls.exists()
 env['TEST_RELEASE']='6.6.144-4k-g225ffe72c6f3-dirty';env['TEST_SKU']='other';subprocess.run(['sh',str(script)],env=env,check=True);assert not calls.exists()
print('PASS module order, failed-insmod continuation, loaded-module skip, ABI and device gates, init and crash hooks (mocked shell)')
