set -e
echo "=== can recovery write /metadata directly (settings.json)? ==="
sesearch -A -s recovery -t metadata_file -p create /tmp/sepolicy.bin 2>&1 || echo ">>> NO: cannot create under /metadata itself <<<"
echo ""
echo "=== /metadata/ota is ota_metadata_file, has create ==="
sesearch -A -s recovery -t ota_metadata_file -p create /tmp/sepolicy.bin 2>&1 | head -2
echo ""
echo "=== /metadata/gsi is gsi_metadata_file ==="
sesearch -A -s recovery -t gsi_metadata_file /tmp/sepolicy.bin 2>&1 | head -3