#!/bin/bash
echo "=== modules.dep spi/geni ==="
grep -E 'spi|geni' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null | head -20
echo ""
echo "=== modules.dep goodix_ts full ==="
grep 'goodix_ts' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== modules.dep goodix_tee full ==="
grep 'goodix_tee' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== SPI controller DT ==="
find /proc/device-tree -maxdepth 3 -name '*spi*' -type d 2>/dev/null | head -10
echo ""
echo "=== SPI compatible ==="
for d in /proc/device-tree/soc/*spi*; do
  echo "DIR: $d"
  cat "$d/compatible" 2>/dev/null; echo ""
done
echo ""
echo "=== touch DT nodes ==="
find /proc/device-tree -name '*goodix*' -o -name '*gt9*' -o -name '*xiaomi*touch*' 2>/dev/null | head -20
echo ""
echo "=== loaded modules (touch/spi) ==="
lsmod 2>/dev/null | grep -iE 'goodix|spi|touch|geni|qts'
echo ""
echo "=== /dev/input ==="
ls -la /dev/input/ 2>/dev/null
echo ""
echo "=== /dev/input/event* ==="
ls /dev/input/event* 2>/dev/null
echo ""
echo "=== modules loaded order ==="
ls -la /sys/module/goodix_ts/ 2>/dev/null
echo ""
echo "=== goodix_ts params ==="
cat /sys/module/goodix_ts/parameters/* 2>/dev/null
echo ""
echo "=== /sys/bus/spi/devices ==="
ls /sys/bus/spi/devices/ 2>/dev/null
echo ""
echo "=== /sys/bus/spi/drivers ==="
ls /sys/bus/spi/drivers/ 2>/dev/null
