#!/bin/bash
echo "=== spi4.0 device info ==="
ls -la /sys/bus/spi/devices/spi4.0/ 2>/dev/null
echo ""
echo "=== spi4.0 driver bound? ==="
ls -la /sys/bus/spi/devices/spi4.0/driver 2>/dev/null
echo ""
echo "=== spi4.0 modalias ==="
cat /sys/bus/spi/devices/spi4.0/modalias 2>/dev/null
echo ""
echo "=== spi4.0 compatible ==="
cat /sys/bus/spi/devices/spi4.0/of_node/compatible 2>/dev/null
echo ""
echo "=== spi4.0 uevent ==="
cat /sys/bus/spi/devices/spi4.0/uevent 2>/dev/null
echo ""
echo "=== spi4.0 of_node ==="
ls /sys/bus/spi/devices/spi4.0/of_node/ 2>/dev/null
echo ""
echo "=== gtx8_spi driver ==="
ls /sys/bus/spi/drivers/gtx8_spi/ 2>/dev/null
echo ""
echo "=== fts driver ==="
ls /sys/bus/spi/drivers/fts/ 2>/dev/null
echo ""
echo "=== spi4.0 DT parent ==="
cat /sys/bus/spi/devices/spi4.0/of_node/name 2>/dev/null
echo ""
echo "=== find goodix DT nodes ==="
find /proc/device-tree -name '*gt*' -o -name '*goodix*' -o -name '*touch*' 2>/dev/null | head -30
echo ""
echo "=== spi bus DT nodes ==="
find /proc/device-tree -path '*spi*' -name 'compatible' 2>/dev/null | while read f; do
  echo "$f:"
  cat "$f" 2>/dev/null | tr '\0' ' '
  echo ""
done
echo ""
echo "=== dmesg goodix ==="
dmesg 2>/dev/null | grep -iE 'goodix|gtx8|spi4|spi_geni' | tail -20
echo ""
echo "=== loaded module state ==="
cat /sys/module/goodix_ts/initstate 2>/dev/null
echo ""
echo "=== goodix_ts sections ==="
cat /sys/module/goodix_ts/sections/.* 2>/dev/null | head -5
