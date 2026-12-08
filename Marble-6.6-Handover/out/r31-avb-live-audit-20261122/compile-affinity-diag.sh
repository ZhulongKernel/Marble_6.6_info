#!/usr/bin/env bash
set -euo pipefail
base=<WSL_HOME>/marble-release-clean/kernel
toolchain=<WSL_HOME>/marble66-toolchain-r510928/bin
parent=$(cd "$(dirname "$0")" && pwd)
repo=$(realpath "$parent/../../../Marble_Hyper_6.6_Kernel/integration")
work=$(mktemp -d /var/tmp/marble-sched-diag-XXXXXXXX)
trap 'case "$work" in /var/tmp/marble-sched-diag-*) rm -rf --one-file-system -- "$work" ;; esac' EXIT
test "$(findmnt -T "$work" -no FSTYPE)" = ext4
export PATH="$toolchain:$PATH" GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0 LC_ALL=C
python3 -B "$parent/make-affinity-patch.py" "$base/rootless-cold01/src" "$parent/affinity-einval-diagnostics.patch"
for mode in rootless nova; do
    source="$work/src-$mode"
    mkdir "$source"
    tar -C "$base/$mode-cold01/src" --exclude=.git --exclude=signing_key.pem -cf - . | tar -C "$source" -xf -
    git -C "$source" apply --check "$parent/affinity-einval-diagnostics.patch"
    git -C "$source" apply "$parent/affinity-einval-diagnostics.patch"
    output="$work/out-$mode"
    mkdir "$output"
    cp "$repo/config/kernels/$mode.config" "$output/.config"
    make -C "$source" O="$output" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= olddefconfig \
        >"$parent/$mode-affinity-compile.log" 2>&1
    make -C "$source" O="$output" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= -j6 kernel/sched/core.o \
        >>"$parent/$mode-affinity-compile.log" 2>&1
    strings "$output/kernel/sched/core.o" | grep -F 'marble-affinity:' > "$parent/$mode-affinity-strings.txt"
    printf 'PASS %s: patches cleanly and core.o contains the diagnostic format\n' "$mode"
done
