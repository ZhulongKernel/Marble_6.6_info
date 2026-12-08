from pathlib import Path
import json
from usb_recovery_fix import apply
r=Path(__file__).resolve().parent
g=(r/'ramdisk-text/system/etc/init/hw/init.rc').read_text();u=(r/'ramdisk-text/init.recovery.usb.rc').read_text()
ng,nu=apply(g,u)
assert 'on property:sys.usb.config=fastboot\n    start fastbootd' in ng
assert 'on property:sys.usb.config=adb\n    start adbd' in ng
assert 'on property:sys.usb.config=mtp && property:sys.usb.configfs=1' in nu
assert 'stop fastbootd' in nu and 'functions/ffs.fastboot' in nu
for mode in ('none','adb','sideload','fastboot'):
 assert '# Configfs '+mode+' handled by init.recovery.usb.rc.' in ng
try:apply(ng,nu)
except AssertionError:pass
else:raise AssertionError('double patch must fail')
(r/'usb-fix-test.json').write_text(json.dumps({'status':'PASS_STATIC_ACTION_TESTS','real_usb_tested':False,'modes':['none','adb','sideload','fastboot','mtp'],'double_apply_rejected':True},indent=2)+'\n')
print('PASS USB action static checks')
