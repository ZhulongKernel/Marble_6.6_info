from pathlib import Path
import sys
O=Path(__file__).resolve().parent;sys.path.insert(0,str(O))
from recovery_tombstone_diagnostic import patch_tombstoned,patch_init,CAPTURE
binary=(O/'diagnostics-offline/stock-system').read_bytes()
patched=patch_tombstoned(binary)
assert len(binary)==len(patched)
assert b'/data/tombstones\x00' not in patched and b'/data/anr\x00' not in patched
assert b'/tmp/tombstones\x00' in patched and b'/tmp/anr\x00' in patched
try:patch_tombstoned(patched)
except AssertionError:pass
else:raise AssertionError('unexpected double patch')
from recovery_usb_diagnostic import patch_init as usb_patch
from usb_recovery_fix import apply
g=(O/'ramdisk-text/system/etc/init/hw/init.rc').read_text()
u=(O/'ramdisk-text/init.recovery.usb.rc').read_text()
g,_=apply(g,u);g=usb_patch(g);g=patch_init(g)
assert g.index('mount tmpfs tmpfs /tmp') < g.index('mkdir /tmp/tombstones') < g.index('start tombstoned')
assert all(x in g for x in ('socket tombstoned_crash','socket tombstoned_intercept','socket tombstoned_java_trace'))
assert '/data/tombstones' not in g and '/data/anr' not in g
assert '/tmp/tombstones/tombstone_' in CAPTURE and '/data/' not in CAPTURE
print('PASS scoped tombstoned paths, order, sockets and capture assertions')
