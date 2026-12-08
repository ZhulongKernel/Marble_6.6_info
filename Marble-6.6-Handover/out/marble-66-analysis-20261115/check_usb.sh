#!/bin/bash
echo "=== dwc3-msm deps ==="
grep 'dwc3-msm' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== usb_bam deps ==="
grep 'usb_bam' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== dwc3-msm loaded? ==="
lsmod | grep -i 'dwc3\|usb_bam\|eusb2\|qmp'
echo ""
echo "=== UDC devices ==="
ls /sys/class/udc/ 2>/dev/null
echo ""
echo "=== dwc3 platform devices ==="
ls /sys/bus/platform/devices/ | grep -i 'dwc3\|a600000\|usb' 2>/dev/null
echo ""
echo "=== dwc3 driver ==="
ls /sys/bus/platform/drivers/ | grep -i 'dwc3\|usb' 2>/dev/null
echo ""
echo "=== dwc3 DT node ==="
find /proc/device-tree -name '*dwc3*' -o -name '*usb*' 2>/dev/null | head -10
echo ""
echo "=== configfs usb ==="
ls /config/usb_gadget/ 2>/dev/null
echo ""
echo "=== /sys/kernel/config ==="
ls /sys/kernel/config/ 2>/dev/null
