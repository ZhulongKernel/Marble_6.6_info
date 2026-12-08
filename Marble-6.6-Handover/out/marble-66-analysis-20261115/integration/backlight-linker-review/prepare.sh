#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
O=$R/integration/backlight-linker-review
T=/var/tmp/marble-backlight-loader
for d in system system-ext runtime vndk; do mkdir -p "/mnt/marble-bl-$d"; done
cleanup() { for d in vndk runtime system-ext system; do umount "/mnt/marble-bl-$d" 2>/dev/null || true; done; }
trap cleanup EXIT
mount -t erofs -o loop,ro "$R/candidate-v7-module-loader/system.img" /mnt/marble-bl-system
mount -t erofs -o loop,ro "$R/candidate-v7-module-loader/system_ext.img" /mnt/marble-bl-system-ext
mount -o loop,ro /var/tmp/marble-rpc-loader/runtime.img /mnt/marble-bl-runtime
mount -o loop,ro /var/tmp/marble-rpc-loader/vndk.img /mnt/marble-bl-vndk
mkdir -p "$T"
python3 "$O/namespace-closure.py"
cp /mnt/marble-bl-runtime/bin/linker64 "$T/linker64"
python3 "$O/prepare-rootfs.py"
