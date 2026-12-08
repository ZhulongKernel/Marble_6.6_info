#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
M=/mnt/marble-rpc-system
mkdir -p "$M"
mount -o loop,ro "$R/candidate-v7-module-loader/system.img" "$M"
trap 'umount "$M"' EXIT
ls "$M"
ls "$M/system/apex" 2>/dev/null || ls "$M/apex"
ls "$M/system/lib64/libbinder_ndk.so" "$M/lib64/libbinder_ndk.so" 2>/dev/null || :
