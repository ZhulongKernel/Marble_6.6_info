#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
M=/mnt/marble-rpc-system-ext
mkdir -p "$M"
mount -o loop,ro "$R/candidate-v7-module-loader/system_ext.img" "$M"
trap 'umount "$M"' EXIT
find "$M" -maxdepth 2 -iname '*vndk*' -o -iname '*runtime*'
ls "$M/apex" 2>/dev/null || :
