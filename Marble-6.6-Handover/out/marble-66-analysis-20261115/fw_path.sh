set -e
echo "=== in recovery, where does the firmware loader look? ==="
echo "firmware_config/force_sysfs_fallback=1 means ueventd serves misses"
echo ""
echo "=== goodix_ts firmware names ==="
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
strings "$D/goodix_ts.ko" | grep -E "goodix_(firmware|cfg_group)" | sort -u
echo ""
echo "=== where are they on the device? ==="