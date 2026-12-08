#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0

publish=$(cd "$(dirname "$0")" && pwd -P)
base=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
toolchain=<WSL_HOME>/marble66-toolchain-r510928/bin
modules=$base/modules/qcom/opensource
out=$base/out
work=$(mktemp -d "$modules/qsee-waiters.XXXXXXXX")
trap 'case "$work" in "$modules"/qsee-waiters.*) rm -rf --one-file-system -- "$work" ;; esac' EXIT
export PATH="$toolchain:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LC_ALL=C TZ=UTC SOURCE_DATE_EPOCH=1795089600 KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble

cp -a "$modules/securemsm-kernel/." "$work/"
patch -s -d "$work" -p1 < "$publish/../tee-listener-fix/qsee-listener.patch"
patch -s "$work/qseecom/qseecom.c" "$publish/../tee-listener-fix/session128-diag/qseecom-diagnostics.patch"
sed -i "s|^#define TRACE_INCLUDE_PATH .*|#define TRACE_INCLUDE_PATH $work/smcinvoke/compat|" \
    "$work/smcinvoke/compat/trace_smcinvoke.h"
python3 -B "$publish/fix-waiters.py" "$work/qseecom/qseecom.c" "$publish/wake-app-waiters.patch"
python3 -B "$publish/test-waiters.py" "$work/qseecom/qseecom.c"

make -C "$base/src" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= \
    CC="$toolchain/clang" LD="$toolchain/ld.lld" -j2 \
    "M=../modules/qcom/opensource/${work##*/}" KERNEL_SRC="$base/src" \
    SSG_MODULE_ROOT="$work" CONFIG_DISABLE_TEST_MODULES=y CONFIG_CRYPTO_DEV_QCRYPTO=n \
    CONFIG_HW_RANDOM_MSM_LEGACY=n \
    "KCFLAGS=-ffile-prefix-map=$base=/usr/src/marble -fdebug-prefix-map=$base=/usr/src/marble -ffile-prefix-map=../modules/qcom/opensource/${work##*/}=/usr/src/marble/modules/securemsm-kernel -fdebug-compilation-dir=/usr/src/marble" \
    modules
llvm-strip --strip-debug -o "$work/qseecom.stripped.ko" "$work/qseecom_dlkm.ko"
"$out/scripts/sign-file" sha1 "$out/certs/signing_key.pem" "$out/certs/signing_key.x509" \
    "$work/qseecom.stripped.ko"
install -m 0644 "$work/qseecom.stripped.ko" "$publish/qseecom_dlkm.ko"
sha256sum "$publish/qseecom_dlkm.ko"
