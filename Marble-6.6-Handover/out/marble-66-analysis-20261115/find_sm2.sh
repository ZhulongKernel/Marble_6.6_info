#!/bin/bash
echo "=== find servicemanager in system partition ==="
find /mnt/system -name 'servicemanager' -type f 2>/dev/null
echo ""
echo "=== find linker64 in system partition ==="
find /mnt/system -name 'linker64' -type f 2>/dev/null
echo ""
echo "=== /system/bin/servicemanager ==="
ls -la /system/bin/servicemanager 2>/dev/null
file /system/bin/servicemanager 2>/dev/null
echo ""
echo "=== /apex/ listing ==="
ls /apex/ 2>/dev/null | head -20
echo ""
echo "=== APEX runtime linker ==="
ls -la /apex/com.android.runtime/bin/ 2>/dev/null | head -10
echo ""
echo "=== APEX os ==="
ls -la /apex/com.android.os/bin/ 2>/dev/null | head -10
echo ""
echo "=== find servicemanager everywhere ==="
find / -name 'servicemanager' -not -path '/proc/*' -not -path '/sys/*' 2>/dev/null
echo ""
echo "=== ldd of servicemanager ==="
LD_LIBRARY_PATH=/mnt/system/system/lib64 /apex/com.android.runtime/bin/linker64 --list /system/bin/servicemanager 2>&1 | head -20
