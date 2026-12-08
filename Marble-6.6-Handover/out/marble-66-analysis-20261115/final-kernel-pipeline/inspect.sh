#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
O=$R/final-kernel-pipeline
T=$(mktemp -d /var/tmp/marble-final-layout.XXXXXX)
export VENDOR=$T/vendor DLKM=$T/dlkm SYSTEM=$T/system
mkdir -p "$VENDOR" "$DLKM" "$SYSTEM"
cleanup(){ for d in "$SYSTEM" "$DLKM" "$VENDOR"; do mountpoint -q "$d" && umount "$d" || true; done; }
trap cleanup EXIT
mount -t erofs -o loop,ro "$R/candidate-v7-combined-hal/vendor.img" "$VENDOR"
mount -t erofs -o loop,ro "$R/candidate-v7-combined-hal/vendor_dlkm.img" "$DLKM"
mount -t erofs -o loop,ro "$R/candidate-v7-combined-hal/system.img" "$SYSTEM"
python3 "$O/inspect_layout.py"
