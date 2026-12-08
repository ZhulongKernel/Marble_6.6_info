#!/usr/bin/env bash
# Independent freestanding-payload probe, NOT the production Clang18 build.
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
work=/tmp/marble-kpm-host-build-20261115
mkdir -p "$here/kpm-probe-artifacts"
clang --version > "$here/kpm-probe-artifacts/compiler-version.txt"
make -C "$work/source/kernel" -j8 TARGET_COMPILE=unused- \
    CC='clang --target=aarch64-linux-gnu' LD=ld.lld OBJCOPY=llvm-objcopy \
    > "$here/kpm-probe-artifacts/build.log" 2>&1
cp "$work/source/kernel/kpimg" "$work/source/kernel/kpimg.elf" "$here/kpm-probe-artifacts/"
"$work/build/kptools" -v -k "$work/source/kernel/kpimg" > "$here/kpm-probe-artifacts/kpimg-version.txt"
sha256sum "$here/kpm-probe-artifacts/kpimg" "$here/kpm-probe-artifacts/kpimg.elf" > "$here/kpm-probe-artifacts/SHA256SUMS"
printf '%s\n' 'FREESTANDING_KPM_PROBE_ONLY: distro compiler, not production Android Clang18; do not package this payload.' > "$here/kpm-probe-artifacts/SCOPE.txt"
echo 'Freestanding KPM probe compiled; Android Clang18 production build remains required'
