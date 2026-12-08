#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
base=$(realpath "$checks/../../marble-66-analysis-20261115")
work=<WSL_HOME>/marble-release-clean
name=Marble-5.10-to-6.6-Dynamic-Skyward-r22-SOURCE-REBUILT-OFFLINE.zip
assembly="$work/integration-r22"
recovery=recovery-skyward-r22-clean-OFFLINE.img
mkdir "$assembly"
trap 'rm -f -- "$assembly/marble-update-binary" "$assembly/marble-volume-menu" "$assembly/bootstrap-script.h"' EXIT
cp "$work/recovery-r22/$recovery" "$assembly/"
(cd "$assembly" && sha256sum "$recovery" > SHA256SUMS)
python3 -B "$base/marble-dynamic-cardzip/build.py" "$base" "$assembly/$name" \
  --components "$work/integration/components.zip" --kernels "$work/integration/kernels" \
  --recovery "$assembly/$recovery" --release-audit "$checks/audit_release.py" --release 6.6.144-4k-marble-r1
python3 -B "$checks/compare_template.py" "$base" --candidate "$assembly/$name"
python3 -B "$checks/audit_release.py" "$assembly/$name" --base "$base" --release 6.6.144-4k-marble-r1 \
  --report "$checks/r22-final-audit.json"
python3 -B "$checks/test_rebuild_components.py"
