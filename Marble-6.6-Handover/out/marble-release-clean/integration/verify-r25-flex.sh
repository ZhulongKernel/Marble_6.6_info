#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
base=$(realpath "$checks/../../marble-66-analysis-20261115")
work=<WSL_HOME>/marble-release-clean
zip="$work/integration-r25-flex/Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r25.zip"
for attempt in {1..120}; do
    if [[ -f "$zip" ]]; then break; fi
    sleep 2
done
test -f "$zip"

verify() {
    label=$1
    shift
    python3 -B "$checks/verify_candidate.py" "$base" "$zip" "$checks/r25-flex-$label" "$@"
}
case ${1:?} in
    stock)
        verify os3 &
        a=$!
        verify os2 --os2-images "$work/os2-source-check/images" &
        b=$!
        ;;
    hypert)
        verify hypert --hypert-capture "$checks/hypert-readonly" &
        a=$!
        verify hypert-clean --hypert-clean "$checks/hypert-clean" &
        b=$!
        ;;
    *) exit 2 ;;
esac
status=0
wait "$a" || status=1
wait "$b" || status=1
exit "$status"
