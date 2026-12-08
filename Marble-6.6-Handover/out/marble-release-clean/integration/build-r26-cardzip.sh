#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
base=$(realpath "$checks/../../marble-66-analysis-20261115")
work=<WSL_HOME>/marble-release-clean
out="$work/integration-r26"
mkdir "$out"
trap 'rm -f -- "$out/marble-update-binary" "$out/marble-volume-menu" "$out/bootstrap-script.h"' EXIT
name=Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r26-OFFLINE.zip
python3 -B "$base/marble-dynamic-cardzip/build.py" "$base" "$out/$name" \
    --components "$work/integration/components.zip" --kernels "$work/integration/kernels" \
    --recovery "$work/recovery-r26/recovery-skyward-marble-6.6-r26-APEX-OFFLINE.img" \
    --release-audit "$checks/audit_release.py" --release 6.6.144-4k-marble-r1 --disable-avb \
    --rom-profile "$checks/r25-layout/hypert-profile" --rom-profile "$checks/r25-layout/os2-profile" \
    --module-layout "$checks/r25-layout/module-layout.json"
python3 -B "$checks/audit_release.py" "$out/$name" --base "$base" --release 6.6.144-4k-marble-r1 \
    --report "$checks/r26-audit.json"
