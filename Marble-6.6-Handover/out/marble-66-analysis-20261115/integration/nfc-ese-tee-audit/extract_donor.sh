#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
O=$R/integration/nfc-ese-tee-audit
M=/mnt/marble-ese-donor-readonly
mkdir -p "$M"
mountpoint -q "$M" && exit 90
mount -o loop,ro "$R/pixel/vendor.img" "$M"
trap 'umount "$M"' EXIT
cp "$M/lib64/libminkdescriptor.so" "$O/pixel-libminkdescriptor.so"
llvm-objdump-21 -d "$O/pixel-libminkdescriptor.so" > "$O/pixel-libminkdescriptor.so.asm"
llvm-readelf-21 -d -s --wide "$O/pixel-libminkdescriptor.so" > "$O/pixel-libminkdescriptor.so.elf.txt"
sha256sum "$O/pixel-libminkdescriptor.so"
