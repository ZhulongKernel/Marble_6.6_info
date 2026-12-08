#!/usr/bin/env bash
set -euo pipefail
publish=$(cd "$(dirname "$0")" && pwd -P)
current="$publish/../session-continuation-control"
base=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
tools=<WSL_HOME>/marble66-toolchain-r510928/bin
modules=$base/modules/qcom/opensource
out=$base/out
test "$(findmnt -T "$modules" -no FSTYPE)" = ext4
scratch=$(mktemp -d "$modules/qsee-unlock.XXXXXXXX")
cleanup() {
    case "$scratch" in "$modules"/qsee-unlock.*) rm -rf --one-file-system -- "$scratch";; esac
}
trap cleanup EXIT
export PATH="$tools:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LC_ALL=C TZ=UTC SOURCE_DATE_EPOCH=1795089600 KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble
cp -a "$modules/securemsm-kernel/." "$scratch/"
driver="$scratch/qseecom/qseecom.c"
patch -s -d "$scratch" -p1 < "$publish/../tee-listener-fix/qsee-listener.patch"
patch -s "$driver" "$publish/../tee-listener-fix/session128-diag/qseecom-diagnostics.patch"
patch -s "$driver" "$publish/../listener-waiter-fix/wake-app-waiters.patch"
patch -s "$driver" "$current/continuation-control.patch"
python3 -B "$current/test-continuation.py" "$driver"
python3 -B "$publish/instrument-qsee.py" "$driver" "$publish/unlock-trace.patch"
python3 -B "$current/test-continuation.py" "$driver"
sed -i "s|^#define TRACE_INCLUDE_PATH .*|#define TRACE_INCLUDE_PATH $scratch/smcinvoke/compat|" \
    "$scratch/smcinvoke/compat/trace_smcinvoke.h"
name=$(basename "$scratch")
make -C "$base/src" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= \
    "CC=$tools/clang" "LD=$tools/ld.lld" -j2 \
    "M=../modules/qcom/opensource/$name" "KERNEL_SRC=$base/src" "SSG_MODULE_ROOT=$scratch" \
    CONFIG_DISABLE_TEST_MODULES=y CONFIG_CRYPTO_DEV_QCRYPTO=n CONFIG_HW_RANDOM_MSM_LEGACY=n \
    "KCFLAGS=-ffile-prefix-map=$base=/usr/src/marble -fdebug-prefix-map=$base=/usr/src/marble -ffile-prefix-map=../modules/qcom/opensource/$name=/usr/src/marble/modules/securemsm-kernel -fdebug-compilation-dir=/usr/src/marble" \
    modules
llvm-strip --strip-debug -o "$scratch/signed.ko" "$scratch/qseecom_dlkm.ko"
"$out/scripts/sign-file" sha1 "$out/certs/signing_key.pem" "$out/certs/signing_key.x509" "$scratch/signed.ko"
install -m 0644 "$scratch/signed.ko" "$publish/qseecom_dlkm.ko"
sha256sum "$publish/qseecom_dlkm.ko"

