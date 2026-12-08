#!/bin/bash
echo "=== keymint/keymaster/gatekeeper/weaver binaries ==="
find /vendor/bin /system/bin /odm/bin /system_ext/bin -name '*keymint*' -o -name '*keymaster*' -o -name '*gatekeeper*' -o -name '*weaver*' 2>/dev/null
echo ""
echo "=== init rc mentioning keymint/keymaster ==="
grep -rl 'keymint\|keymaster\|IKeyMint\|IKeymaster' /vendor/etc/init/ /odm/etc/init/ /system/etc/init/ /system_ext/etc/init/ 2>/dev/null
echo ""
echo "=== service definitions ==="
grep -r -B2 -A8 'keymint\|keymaster\|IKeyMint\|IKeymaster' /vendor/etc/init/*.rc 2>/dev/null | head -50
echo ""
echo "=== /vendor/bin/hw/ ==="
ls /vendor/bin/hw/ 2>/dev/null | head -30
echo ""
echo "=== /odm/bin/hw/ ==="
ls /odm/bin/hw/ 2>/dev/null | head -30
echo ""
echo "=== security related services ==="
grep -r 'service.*keymint\|service.*keymaster\|service.*gatekeeper\|service.*weaver' /vendor/etc/init/ /odm/etc/init/ 2>/dev/null | head -20
echo ""
echo "=== keymint interface declared ==="
grep -r 'android.hardware.security.keymint\|android.hardware.keymaster\|android.hardware.gatekeeper\|android.hardware.weaver' /vendor/etc/vintf/ /odm/etc/vintf/ 2>/dev/null | head -20
