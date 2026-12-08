#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
S=/mnt/marble-rpc-stock
P=/mnt/marble-rpc-pixel
mkdir -p "$S" "$P"
mount -o loop,ro "$R/candidate-v7-module-loader/vendor.img" "$S"
trap 'umount "$P" 2>/dev/null || :; umount "$S"' EXIT
mount -o loop,ro "$R/pixel/vendor.img" "$P"
python3 "$R/integration/camera-fastrpc-audit/compare-libraries.py"
