#!/usr/bin/env bash
# Builds only after complete-source/root preflight; never writes phone/candidates.
# External Qualcomm modules and final certificate/ABI acceptance remain separate.
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
kernel=${1:?usage: build_main_kernel.sh ISOLATED_KERNEL CLANG18_BIN EMPTY_BUILD_DIR DONOR_CONFIG}
clang_bin=${2:?official Android Clang18 r510928 bin directory}
build=${3:?new Linux build directory}
baseline=${4:?exact donor config}
kernel=$(realpath "$kernel")
clang_bin=$(realpath "$clang_bin")
baseline=$(realpath "$baseline")
[[ "$kernel" != /mnt/* && "$build" != /mnt/* ]] || { echo 'Use Linux filesystem' >&2; exit 1; }
[[ ! -e "$build/.config" ]] || { echo 'Refusing existing build configuration' >&2; exit 1; }
mkdir -p "$build"
build=$(realpath "$build")
[[ "$build" != /mnt/* ]] || { echo 'Build output must use Linux filesystem' >&2; exit 1; }
export PATH="$clang_bin:$PATH"
clang --version | tee "$build/toolchain-version.txt"
grep -q 'clang version 18.0.0' "$build/toolchain-version.txt"
grep -q 'r510928' "$build/toolchain-version.txt"
python3 "$here/integrate_root.py" --kernel "$kernel" --apply
ARCH=arm64 KCONFIG_CONFIG="$build/.config" bash "$kernel/scripts/kconfig/merge_config.sh" -m -O "$build" \
    "$baseline" "$here/root-support.config" "$here/debug.config" > "$build/config-merge.log" 2>&1
make -C "$kernel" O="$build" ARCH=arm64 LLVM=1 LLVM_IAS=1 olddefconfig > "$build/olddefconfig.log" 2>&1
python3 "$here/verify_effective_config.py" --baseline "$baseline" --effective "$build/.config" \
    --fragment "$here/root-support.config" --fragment "$here/debug.config" --report "$build/effective-config-check.json"
# SukiSU preinit runner requires generated UAPI headers before its Makefile is
# evaluated. Otherwise KSU_NO_PREINIT affects only KSU while fs/exec hooks remain.
make -C "$kernel" O="$build" ARCH=arm64 LLVM=1 LLVM_IAS=1 headers_install \
    INSTALL_HDR_PATH="$build/usr" > "$build/headers-install.log" 2>&1
test -f "$build/usr/include/linux/unistd.h"
make -C "$kernel" O="$build" ARCH=arm64 LLVM=1 LLVM_IAS=1 -j8 Image modules 2>&1 | tee "$build/build.log"
test -s "$build/arch/arm64/boot/Image"
test -s "$build/vmlinux"
test -s "$build/Module.symvers"
echo 'Main build commands completed; KPM postprocess, external modules, trust/ABI and device acceptance remain mandatory'
