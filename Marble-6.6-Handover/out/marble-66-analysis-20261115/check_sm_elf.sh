#!/bin/bash
echo "=== servicemanager ELF info ==="
SM="/mnt/system/system/bin/servicemanager"
ls -la "$SM" 2>/dev/null
echo ""
echo "=== interpreter (readelf) ==="
readelf -l "$SM" 2>/dev/null | grep -i 'interpreter\|interp'
echo ""
echo "=== hex dump interpreter path ==="
# The interpreter path is in the PT_INTERP segment
readelf -p .interp "$SM" 2>/dev/null
echo ""
echo "=== /system/bin/linker64 ==="
ls -la /system/bin/linker64 2>/dev/null
ls -la /mnt/system/system/bin/linker64 2>/dev/null
echo ""
echo "=== try running with explicit linker ==="
/mnt/system/system/bin/linker64 --version 2>&1 | head -3
echo ""
echo "=== try spawn servicemanager ==="
LD_LIBRARY_PATH=/mnt/system/system/lib64 /mnt/system/system/bin/linker64 "$SM" &
sleep 1
echo "exit code: $?"
echo ""
echo "=== ldd servicemanager ==="
LD_LIBRARY_PATH=/mnt/system/system/lib64 /mnt/system/system/bin/linker64 --list "$SM" 2>&1 | head -20
