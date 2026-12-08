#!/bin/bash
echo "=== dwc3-msm deps ==="
grep 'dwc3-msm' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== usb_bam in load list? ==="
grep 'usb_bam\|usb-bam' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== USB PHY DT nodes ==="
find /proc/device-tree -path '*usb*' -name 'compatible' 2>/dev/null | while read f; do
  echo "$f:"
  cat "$f" 2>/dev/null | tr '\0' ' '
  echo ""
done
echo ""
echo "=== hsphy / eusb2 / qmp PHY DT ==="
find /proc/device-tree -name '*phy*' -name 'compatible' 2>/dev/null | while read f; do
  echo "$f:"
  cat "$f" 2>/dev/null | tr '\0' ' '
  echo ""
done
echo ""
echo "=== PHY devices in sysfs ==="
ls /sys/bus/platform/drivers/ | grep -i 'phy\|eusb\|qmp' 2>/dev/null
echo ""
echo "=== PHY bound devices ==="
for d in /sys/bus/platform/drivers/phy*; do
  echo "$d:"
  ls "$d" 2>/dev/null | grep -v '^bind$\|^unbind$\|^uevent$'
done
echo ""
echo "=== dwc3 driver bound ==="
ls /sys/bus/platform/drivers/msm-dwc3/ 2>/dev/null
echo ""
echo "=== /sys/class/udc ==="
ls /sys/class/udc/ 2>/dev/null
echo ""
echo "=== /sys/kernel/config ==="
ls /sys/kernel/config/ 2>/dev/null
