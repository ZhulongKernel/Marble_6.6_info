#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
M=/mnt/marble-camera-audit
mkdir -p "$M"
mount -t erofs -o loop,ro "$R/candidate-v7-module-loader/vendor.img" "$M"
trap 'umount "$M"' EXIT
find "$M/lib64" -maxdepth 1 -type f -iname '*rpc*.so' -printf '%f\n'
for L in libcdsprpc libadsprpc libSNPE; do
 cp "$M/lib64/$L.so" "$R/integration/camera-fastrpc-audit/stock-$L.so"
done
for L in libcdsprpc libadsprpc; do
 echo "$L"
 strings "$R/integration/camera-fastrpc-audit/stock-$L.so" | rg -i '(/dev/|fastrpc-|adsprpc-)' | head -30
done
