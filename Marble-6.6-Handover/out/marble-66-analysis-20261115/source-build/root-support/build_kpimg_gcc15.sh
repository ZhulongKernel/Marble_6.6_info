#!/usr/bin/env bash
# Existing local cross-GCC alternative. Keep all upstream linker assertions.
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
work=/tmp/marble-kpm-gcc15-build-20261115
gcc_root=<WORKSPACE_ROOT>/uboot-build-20261108/deps/root/usr
gcc="$gcc_root/bin/aarch64-linux-gnu-gcc-15"
mkdir -p "$work/source" "$here/kpm-gcc15-artifacts"
git -C "$here/SukiSU_KernelPatch_patch" -c core.autocrlf=false archive 1c5b608916357ac86a94cc736e235db1fac4a29d | tar -x -C "$work/source"
"$gcc" --version > "$here/kpm-gcc15-artifacts/compiler-version.txt"
# Ubuntu cross-GCC defaults to PIE; freestanding absolute-address kpimg forbids
# GOT/PLT and deliberately enforces that in its unchanged upstream linker script.
make -C "$work/source/kernel" -j8 TARGET_COMPILE=unused- \
    CC="$gcc -B/usr/bin/aarch64-linux-gnu- -fno-pie -fno-pic -fno-stack-protector" \
    LD=aarch64-linux-gnu-ld OBJCOPY=aarch64-linux-gnu-objcopy \
    > "$here/kpm-gcc15-artifacts/build.log" 2>&1
cp "$work/source/kernel/kpimg" "$work/source/kernel/kpimg.elf" "$here/kpm-gcc15-artifacts/"
"$here/kpm-host-artifacts/kptools" -v -k "$work/source/kernel/kpimg" > "$here/kpm-gcc15-artifacts/kpimg-version.txt"
sha256sum "$here/kpm-gcc15-artifacts/kpimg" "$here/kpm-gcc15-artifacts/kpimg.elf" > "$here/kpm-gcc15-artifacts/SHA256SUMS"
printf '%s\n' 'GCC15_ALTERNATE_PAYLOAD: actual build with unchanged upstream linker assertions. Production kernel build remains Android Clang18; this payload still needs target-Image patch and runtime validation.' > "$here/kpm-gcc15-artifacts/SCOPE.txt"
echo 'Independent KPM payload build PASS with existing GCC15; main kernel remains unbuilt'
