#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
work=/tmp/marble-kpm-host-build-20261115
mkdir -p "$work/source" "$here/kpm-host-artifacts"
git -C "$here/SukiSU_KernelPatch_patch" -c core.autocrlf=false archive 1c5b608916357ac86a94cc736e235db1fac4a29d | tar -x -C "$work/source"
cmake -S "$work/source/tools" -B "$work/build" -DCMAKE_BUILD_TYPE=Release > "$here/kpm-host-artifacts/configure.log" 2>&1
cmake --build "$work/build" -j8 > "$here/kpm-host-artifacts/build.log" 2>&1
cp "$work/build/kptools" "$here/kpm-host-artifacts/kptools"
"$work/build/kptools" --version > "$here/kpm-host-artifacts/version.txt"
"$work/build/kptools" --help > "$here/kpm-host-artifacts/help.txt"
sha256sum "$here/kpm-host-artifacts/kptools" > "$here/kpm-host-artifacts/SHA256SUMS"
echo 'Host kptools build PASS; kpimg/main kernel are not built by this script'
