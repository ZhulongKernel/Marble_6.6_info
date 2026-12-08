#!/usr/bin/env bash
# Run in an isolated Linux copy of the pinned KPM repo. No downloads/clean deletes.
set -euo pipefail
repo=${1:?usage: build_kpm.sh KPM_LINUX_COPY BAREMETAL_CROSS_PREFIX OUTPUT_DIR}
cross_prefix=${2:?official Arm GNU12.2.rel1 aarch64-none-elf- prefix required}
output_dir=${3:?output directory required}
repo=$(realpath "$repo")
mkdir -p "$output_dir"
output_dir=$(realpath "$output_dir")
[[ "$repo" != /mnt/* ]] || { echo 'Use Linux filesystem' >&2; exit 1; }
[[ $(git -C "$repo" rev-parse HEAD) == 1c5b608916357ac86a94cc736e235db1fac4a29d ]]
"${cross_prefix}gcc" --version | tee "$output_dir/payload-compiler-version.txt"
grep -q '12.2.1' "$output_dir/payload-compiler-version.txt"
cmake -S "$repo/tools" -B "$output_dir/kptools-build" -DCMAKE_BUILD_TYPE=Release
cmake --build "$output_dir/kptools-build" -j8
make -C "$repo/kernel" -j8 TARGET_COMPILE="$cross_prefix"
cp "$repo/kernel/kpimg" "$repo/kernel/kpimg.elf" "$output_dir/"
cp "$output_dir/kptools-build/kptools" "$output_dir/kptools"
test $(stat -c %s "$output_dir/kpimg") -gt 4096
"$output_dir/kptools" -v -k "$output_dir/kpimg" > "$output_dir/kpimg-version.txt"
sha256sum "$output_dir/kpimg" "$output_dir/kpimg.elf" "$output_dir/kptools" > "$output_dir/SHA256SUMS"
