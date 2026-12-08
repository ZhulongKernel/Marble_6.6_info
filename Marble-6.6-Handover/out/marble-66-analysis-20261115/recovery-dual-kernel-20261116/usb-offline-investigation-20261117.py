"""Create and check an offline-only USB init experiment; never modify an image."""
from pathlib import Path
import difflib
import hashlib
import json

root = Path(__file__).resolve().parent
src = root / 'ramdisk-text/system/etc/init/hw/init.rc'
recovery = root / 'ramdisk-text/init.recovery.usb.rc'
out = root / 'usb-offline-investigation-20261117'
out.mkdir(exist_ok=True)
original = src.read_text(encoding='utf-8')
device = recovery.read_text(encoding='utf-8')
old = '''    mkdir /dev/usb-ffs 0770 shell shell
    mkdir /dev/usb-ffs/adb 0770 shell shell
    mount functionfs adb /dev/usb-ffs/adb uid=2000,gid=2000
    mkdir /dev/usb-ffs/fastboot 0770 system system
    mount functionfs fastboot /dev/usb-ffs/fastboot rmode=0770,fmode=0660,uid=1000,gid=1000
'''
assert original.count(old) == 1
for f in ('adb', 'fastboot'):
    assert f'mkdir /config/usb_gadget/g1/functions/ffs.{f}' in device
    assert f'mount functionfs {f} /dev/usb-ffs/{f} ' in device
modified = original.replace(old, '    # FunctionFS is initialized by init.recovery.usb.rc after gadget functions exist.\n')
assert '    mount pstore pstore /sys/fs/pstore\n' in modified
assert modified.count('mount functionfs adb /dev/usb-ffs/adb') == 0
assert modified.count('mount functionfs fastboot /dev/usb-ffs/fastboot') == 0
assert original.replace(old, '') == modified.replace('    # FunctionFS is initialized by init.recovery.usb.rc after gadget functions exist.\n', '')
(out / 'init.rc').write_text(modified, encoding='utf-8', newline='\n')
(out / 'early-ffs.patch').write_text(''.join(difflib.unified_diff(original.splitlines(True), modified.splitlines(True), fromfile='original/init.rc', tofile='offline-experiment/init.rc')), encoding='utf-8', newline='\n')
result = {'status':'OFFLINE_CONFIG_EXPERIMENT_DO_NOT_FLASH', 'original_sha256':hashlib.sha256(src.read_bytes()).hexdigest(), 'modified_sha256':hashlib.sha256(modified.encode()).hexdigest(), 'test':{'duplicate_early_mounts_removed':True,'device_rc_still_creates_and_mounts_both_functions':True,'pstore_mount_preserved':True,'other_text_unchanged':True}, 'limitations':['No Android init execution, no USB hardware test, no kernel module load test.', 'Does not resolve missing USB controller availability or repeated property triggers.', 'Does not diagnose or fix recovery SIGSEGV.', 'No boot image or flashable package created.']}
(out/'verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result,ensure_ascii=False,indent=2))
