set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== does xiaomi_touch expose enable_touch_raw? ==="
strings "$D/xiaomi_touch.ko" 2>/dev/null | grep -iE 'enable_touch_raw|touch_raw|raw_enable' | head -10
echo ""
echo "=== all sysfs attrs xiaomi_touch creates ==="
strings "$D/xiaomi_touch.ko" 2>/dev/null | grep -E '^[a-z_]+_(raw|mode|state|rate|report)' | sort -u | head -20