#!/usr/bin/env bash
set -euo pipefail

publish=$(cd "$(dirname "$0")" && pwd -P)
base=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
toolchain=<WSL_HOME>/marble66-toolchain-r510928/bin
modules=$base/modules/qcom/opensource
source=$base/src
out=$base/out
build=$(mktemp -d "$modules/display-cwb.XXXXXXXX")
trap 'case "$build" in "$modules"/display-cwb.*) rm -rf --one-file-system -- "$build";; esac' EXIT
export PATH="$toolchain:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LC_ALL=C TZ=UTC SOURCE_DATE_EPOCH=1795089600 KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble

cp -a "$modules/display-als/." "$build/"
python3 -B "$publish/../r30-standby-sixzone/patch-sixzone.py" "$build" "$publish/sixzone-v17.patch"
python3 -B "$publish/patch-cwb.py" "$build" "$publish/cwb-idle.patch"
dependencies=(
    "$modules/mmrm-driver/Module.symvers"
    "$modules/securemsm-kernel/Module.symvers"
    "$modules/synx-kernel-v1/Module.symvers"
    "$modules/mm-drivers/sync_fence/Module.symvers"
    "$modules/mm-drivers/msm_ext_display/Module.symvers"
)
for symvers in "${dependencies[@]}"; do test -s "$symvers"; done
make -C "$source" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= \
    CC="$toolchain/clang" LD="$toolchain/ld.lld" -j2 \
    "M=../modules/qcom/opensource/${build##*/}" KERNEL_SRC="$source" \
    "KBUILD_EXTRA_SYMBOLS=${dependencies[*]}" DISPLAY_ROOT="$build" \
    CONFIG_DRM_MSM=m MARBLE_LEGACY_ALS=y \
    "KCFLAGS=-ffile-prefix-map=$base=/usr/src/marble -fdebug-prefix-map=$base=/usr/src/marble -fdebug-compilation-dir=/usr/src/marble" \
    modules 2>&1 | tee "$publish/display-build.log"

llvm-strip --strip-debug -o "$build/msm_drm.stripped.ko" "$build/msm/msm_drm.ko"
"$out/scripts/sign-file" sha1 "$out/certs/signing_key.pem" "$out/certs/signing_key.x509" \
    "$build/msm_drm.stripped.ko"
install -m 0644 "$build/msm_drm.stripped.ko" "$publish/msm_drm.ko"
sha256sum "$publish/msm_drm.ko"
