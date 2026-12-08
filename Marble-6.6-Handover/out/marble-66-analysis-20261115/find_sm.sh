#!/bin/bash
echo "=== find servicemanager ==="
find / -name 'servicemanager' -o -name 'service_manager' -o -name 'servicemanager*' 2>/dev/null
echo ""
echo "=== /system/bin/ listing (service-related) ==="
ls /system/bin/ 2>/dev/null | grep -i 'service\|manager\|binder'
echo ""
echo "=== /system/bin/ full listing ==="
ls /system/bin/ 2>/dev/null | head -50
echo ""
echo "=== init.rc servicemanager ==="
grep -r 'servicemanager' /system/etc/init/ /vendor/etc/init/ 2>/dev/null | head -10
echo ""
echo "=== init processes ==="
ps -A 2>/dev/null | grep -i 'init\|service\|manager\|binder' | head -10
echo ""
echo "=== /dev/binderfs/ ==="
ls -la /dev/binderfs/ 2>/dev/null
echo ""
echo "=== binder devices ==="
ls -la /dev/binder /dev/hwbinder /dev/vndbinder 2>/dev/null
