#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
base=$(realpath "$checks/../../marble-66-analysis-20261115")
name=Marble-5.10-to-6.6-Dynamic-Skyward-r22-SOURCE-REBUILT-OFFLINE.zip
archive=<WSL_HOME>/marble-release-clean/integration-r22/"$name"
exec python3 -B "$checks/verify_candidate.py" "$base" "$archive" "$checks/r22-final-verification"
