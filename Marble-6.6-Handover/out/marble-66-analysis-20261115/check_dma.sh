#!/bin/bash
echo "=== modules.dep msm_gpi ==="
grep 'msm_gpi' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== modules.dep msm_gpi dependencies ==="
grep '^/vendor_dlkm/lib/modules/msm_gpi.ko' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== is msm_gpi loaded? ==="
lsmod | grep msm_gpi
echo ""
echo "=== is msm_gpi in load list? ==="
grep -n 'msm_gpi\|msm-gpi' /vendor_dlkm/lib/modules/modules.load 2>/dev/null | head -5
echo ""
echo "=== spi-msm-geni deps ==="
grep 'spi-msm-geni' /vendor_dlkm/lib/modules/modules.dep 2>/dev/null
echo ""
echo "=== spi_geni DMA related ==="
ls /sys/bus/platform/drivers/spi_geni/ 2>/dev/null
echo ""
echo "=== GPI DMA engine ==="
ls /sys/bus/platform/drivers/msm_gpi/ 2>/dev/null
echo ""
echo "=== qcom,geni-se devices ==="
ls /sys/bus/platform/devices/ | grep -i geni 2>/dev/null
echo ""
echo "=== 990000.spi resources ==="
cat /sys/bus/platform/devices/990000.spi/resources 2>/dev/null
echo ""
echo "=== 990000.spi DMA ==="
ls /sys/bus/platform/devices/990000.spi/ 2>/dev/null
