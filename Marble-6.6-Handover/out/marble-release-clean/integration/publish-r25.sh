#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
name=Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r25.zip
zip=<WSL_HOME>/marble-release-clean/integration-r25-flex/"$name"
for source in os3 os2 hypert hypert-clean; do
    test -f "$checks/r25-flex-$source/verified.json"
done
resize="$checks/r25-resize.log"
hypert_size=$(python3 -c 'import json,sys; r=json.load(open(sys.argv[1])); s,={p["vendor_dlkm"]["bytes"] for p in r["images"].values()}; print(s)' \
    "$checks/r25-flex-hypert/verified.json")
clean_size=$(python3 -c 'import json,sys; r=json.load(open(sys.argv[1])); s,={p["vendor_dlkm"]["bytes"] for p in r["images"].values()}; print(s)' \
    "$checks/r25-flex-hypert-clean/verified.json")
{
    python3 -B "$checks/verify-r25-layout.py" "$checks/r25-flex-os2/verified.json"
    bash "$checks/verify-hypert-resize.sh" "$hypert_size"
    clean_old=$(stat -c %s "$checks/hypert-clean/vendor_dlkm.img")
    bash "$checks/verify-hypert-resize.sh" "$clean_size" "$checks/hypert-clean/super-metadata-prefix.bin" "$clean_old"
} | tee "$resize"
python3 -B "$checks/publish_offline.py" "$zip" "$checks/r25-flex-audit.json" \
    "$checks/r25-flex-os3/verified.json" "$checks/$name" \
    --disabled-source-verification "$checks/r25-flex-os2/verified.json" \
    --disabled-source-verification "$checks/r25-flex-hypert/verified.json" \
    --disabled-source-verification "$checks/r25-flex-hypert-clean/verified.json" \
    --resize-report "$resize"
