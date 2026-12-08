#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
base=$(realpath "$checks/../../marble-66-analysis-20261115")
work=<WSL_HOME>/marble-release-clean
release=${1:-r26}
case "$release" in
    r26) name=Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r26-OFFLINE.zip ;;
    r27) name=Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r27.zip ;;
    *) echo "Unknown Marble package release: $release" >&2; exit 2 ;;
esac
zip="$work/integration-$release/$name"
test -f "$checks/$release-audit.json"
verify() {
    local label=$1
    shift
    python3 -B "$checks/verify_candidate.py" "$base" "$zip" "$checks/$release-$label" "$@"
}
wait_pair() {
    local status=0
    wait "$1" || status=1
    wait "$2" || status=1
    return "$status"
}
verify os3 &
first=$!
verify os2 --os2-images "$work/os2-source-check/images" &
wait_pair "$first" "$!"
verify hypert-mixed --hypert-capture "$checks/hypert-readonly" &
first=$!
verify hypert-clean --hypert-clean "$checks/hypert-clean" &
wait_pair "$first" "$!"
{
    python3 -B "$checks/verify-r25-layout.py" "$checks/$release-os2/verified.json"
    for profile in hypert-mixed hypert-clean; do
        size=$(python3 -c 'import json,sys; p=json.load(open(sys.argv[1])); s,={v["vendor_dlkm"]["bytes"] for v in p["images"].values()}; print(s)' "$checks/$release-$profile/verified.json")
        source="hypert-readonly"
        if [[ "$profile" = hypert-clean ]]; then source="$profile"; fi
        old=$(stat -c %s "$checks/$source/vendor_dlkm.img")
        bash "$checks/verify-hypert-resize.sh" "$size" "$checks/$source/super-metadata-prefix.bin" "$old"
    done
} | tee "$checks/$release-resize.log"
python3 -B "$checks/publish_offline.py" "$zip" "$checks/$release-audit.json" \
    "$checks/$release-os3/verified.json" "$checks/$name" \
    --disabled-source-verification "$checks/$release-os2/verified.json" \
    --disabled-source-verification "$checks/$release-hypert-mixed/verified.json" \
    --disabled-source-verification "$checks/$release-hypert-clean/verified.json" --resize-report "$checks/$release-resize.log"
