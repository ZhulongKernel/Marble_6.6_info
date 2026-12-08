#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
M=/mnt/marble-camera-pixel-audit
mkdir -p "$M"
mount -o loop,ro "$R/pixel/vendor.img" "$M"
trap 'umount "$M"' EXIT
for L in libcdsprpc libadsprpc; do
 cp "$M/lib64/$L.so" "$R/integration/camera-fastrpc-audit/pixel-$L.so"
 strings "$M/lib64/$L.so" | rg '(/dev/|fastrpc-|adsprpc-)' | head -30
 llvm-readelf-21 --dyn-syms "$M/lib64/$L.so" > "$R/integration/camera-fastrpc-audit/pixel-$L.symbols"
 llvm-readelf-21 -d "$M/lib64/$L.so" > "$R/integration/camera-fastrpc-audit/pixel-$L.dynamic"
 llvm-objdump-21 -d "$M/lib64/$L.so" > "$R/integration/camera-fastrpc-audit/pixel-$L.asm"
done
