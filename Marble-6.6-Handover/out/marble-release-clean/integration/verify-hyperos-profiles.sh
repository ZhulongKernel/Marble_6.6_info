#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
base=$(realpath "$checks/../../marble-66-analysis-20261115")
name=Marble-5.10-to-6.6-Skyward-r22-HyperOS-Profiles-AVB-OFF-OFFLINE.zip
zip=<WSL_HOME>/marble-release-clean/integration-r22-hyperos-profiles-verified/"$name"
for attempt in {1..120}; do
    if [[ -f "$zip" ]]; then break; fi
    sleep 2
done
test -f "$zip"
stock="$checks/hyperos-profiles-final-stock"
hypert="$checks/hyperos-profiles-final-hypert"
python3 -B "$checks/verify_candidate.py" "$base" "$zip" "$stock" &
stock_pid=$!
python3 -B "$checks/verify_candidate.py" "$base" "$zip" "$hypert" \
    --hypert-capture "$checks/hypert-readonly" &
hypert_pid=$!
ok=yes
wait "$stock_pid" || ok=no
wait "$hypert_pid" || ok=no
test "$ok" = yes

size=$(python3 - "$hypert/verified.json" <<'PY'
import json, sys
with open(sys.argv[1]) as file:
    report = json.load(file)
sizes = {parts["vendor_dlkm"]["bytes"] for parts in report["images"].values()}
size, = sizes
print(size)
PY
)
resize="$checks/hyperos-profiles-final-hypert/resize.log"
bash "$checks/verify-hypert-resize.sh" "$size" | tee "$resize"
python3 -B "$checks/publish_offline.py" "$zip" "$checks/hyperos-profiles-final-audit.json" \
    "$stock/verified.json" "$checks/$name" --disabled-source-verification "$hypert/verified.json" \
    --resize-report "$resize"
