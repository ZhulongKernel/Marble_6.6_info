set -e
echo "=== can recovery write/read vendor_fingerprint_data_file (persist/goodix)? ==="
sesearch -A -s recovery -t vendor_fingerprint_data_file /tmp/sepolicy.bin 2>&1 | head -5 || echo "NO RULE"
echo ""
echo "=== what label is /mnt/vendor/persist/goodix ? ==="
grep -E 'persist/goodix' /tmp/vend_fc 2>/dev/null | head -3
echo ""
echo "=== recovery -> vendor_persist_file ==="
sesearch -A -s recovery -t vendor_persist_file /tmp/sepolicy.bin 2>&1 | head -5 || echo "NO RULE"