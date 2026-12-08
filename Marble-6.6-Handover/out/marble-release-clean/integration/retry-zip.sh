#!/usr/bin/env bash
set -euo pipefail
base=$(realpath out/marble-66-analysis-20261115)
checks=$(realpath out/marble-release-clean/integration)
work=<WSL_HOME>/marble-release-clean/integration
zip="$work/Marble-5.10-to-6.6-Dynamic-Skyward-r20-SOURCE-REBUILT-CANDIDATE.zip"
test -f "$work/components.zip" && test -f "$work/recovery-pack-report.json" && test ! -e "$zip"
python3 -B "$base/marble-dynamic-cardzip/build.py" "$base" "$zip" \
  --kernels "$work/kernels" --components "$work/components.zip" \
  --recovery "$work/recovery/recovery-r20-clean-OFFLINE.img" \
  --release-audit "$checks/audit_release.py" --release 6.6.144-4k-marble-r1
python3 -B "$checks/compare_template.py" "$base" --candidate "$zip"
python3 -B "$checks/audit_release.py" "$zip" --base "$base" --release 6.6.144-4k-marble-r1 --report "$checks/candidate-audit.json"
