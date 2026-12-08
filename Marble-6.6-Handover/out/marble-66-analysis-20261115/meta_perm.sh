set -e
echo "=== can recovery write to metadata? ==="
sesearch -A -s recovery -t metadata_file /tmp/sepolicy.bin 2>&1 | head -5
echo ""
echo "=== what label does /metadata have ==="
grep -E '^/metadata' /tmp/plat_fc 2>/dev/null | head -3
echo ""
echo "=== recovery -> ota_metadata_file (metadata subdir) ==="
sesearch -A -s recovery -t ota_metadata_file /tmp/sepolicy.bin 2>&1 | head -5