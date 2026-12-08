#!/bin/bash
echo "=== configfs mount ==="
mount | grep config
echo ""
echo "=== /config/usb_gadget ==="
ls /config/usb_gadget/ 2>/dev/null
echo ""
echo "=== /config/ contents ==="
ls /config/ 2>/dev/null
echo ""
echo "=== /sys/kernel/config ==="
mount | grep 'configfs\|sys/kernel/config'
ls /sys/kernel/config/ 2>/dev/null
echo ""
echo "=== UDC state ==="
ls -la /sys/class/udc/a600000.dwc3/ 2>/dev/null
echo ""
echo "=== sys.usb properties ==="
getprop sys.usb.config 2>/dev/null
getprop sys.usb.state 2>/dev/null
getprop sys.usb.configfs 2>/dev/null
getprop sys.usb.ffs.ready 2>/dev/null
getprop init.svc.adbd 2>/dev/null
echo ""
echo "=== adbd running? ==="
ps -A | grep adbd
echo ""
echo "=== functionfs mount ==="
mount | grep functionfs
ls /dev/usb-ffs/ 2>/dev/null
echo ""
echo "=== init USB services ==="
grep -r 'usb\|adbd\|gadget' /system/etc/init/hw/init.recovery*.rc 2>/dev/null | head -20
