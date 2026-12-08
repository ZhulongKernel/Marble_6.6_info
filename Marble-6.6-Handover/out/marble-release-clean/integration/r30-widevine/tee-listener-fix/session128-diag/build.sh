#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0

publish=$(cd "$(dirname "$0")" && pwd -P)
base=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
toolchain=<WSL_HOME>/marble66-toolchain-r510928/bin
modules=$base/modules/qcom/opensource
out=$base/out
qsee=$(mktemp -d "$modules/qsee128-diag.XXXXXXXX")
watchdog=$(mktemp -d /var/tmp/marble-wdt-diag.XXXXXXXX)
cleanup() {
    case "$qsee" in "$modules"/qsee128-diag.*) rm -rf --one-file-system -- "$qsee" ;; esac
    case "$watchdog" in /var/tmp/marble-wdt-diag.*) rm -rf --one-file-system -- "$watchdog" ;; esac
}
trap cleanup EXIT
export PATH="$toolchain:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LC_ALL=C TZ=UTC SOURCE_DATE_EPOCH=1795089600 KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble

cp -a "$modules/securemsm-kernel/." "$qsee/"
patch -s -d "$qsee" -p1 < "$publish/../qsee-listener.patch"
cp "$base/src/drivers/soc/qcom/qcom_wdt_core.c" "$watchdog/"
if [[ ${1:-} == --negative ]]; then
    python3 -B "$publish/test-diagnostics.py" "$qsee/qseecom/qseecom.c" "$watchdog/qcom_wdt_core.c"
    exit
fi

sed -i "s|^#define TRACE_INCLUDE_PATH .*|#define TRACE_INCLUDE_PATH $qsee/smcinvoke/compat|" \
    "$qsee/smcinvoke/compat/trace_smcinvoke.h"
python3 -B "$publish/instrument.py" "$qsee/qseecom/qseecom.c" "$watchdog/qcom_wdt_core.c"
python3 -B "$publish/test-diagnostics.py" "$qsee/qseecom/qseecom.c" "$watchdog/qcom_wdt_core.c"

build() {
    make -C "$base/src" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= \
        CC="$toolchain/clang" LD="$toolchain/ld.lld" -j2 "$@" \
        "KCFLAGS=-ffile-prefix-map=$base=/usr/src/marble -fdebug-prefix-map=$base=/usr/src/marble -ffile-prefix-map=../modules/qcom/opensource/${qsee##*/}=/usr/src/marble/modules/securemsm-kernel -ffile-prefix-map=$watchdog=/usr/src/marble/drivers/soc/qcom -fdebug-compilation-dir=/usr/src/marble" \
        modules
}
build "M=../modules/qcom/opensource/${qsee##*/}" KERNEL_SRC="$base/src" \
    SSG_MODULE_ROOT="$qsee" CONFIG_DISABLE_TEST_MODULES=y CONFIG_CRYPTO_DEV_QCRYPTO=n \
    CONFIG_HW_RANDOM_MSM_LEGACY=n
printf 'obj-m := qcom_wdt_core.o\n' > "$watchdog/Makefile"
build M="$watchdog"

for module in "$qsee/qseecom_dlkm.ko" "$watchdog/qcom_wdt_core.ko"; do
    llvm-strip --strip-debug -o "$module.stripped" "$module"
    "$out/scripts/sign-file" sha1 "$out/certs/signing_key.pem" "$out/certs/signing_key.x509" "$module.stripped"
    install -m 0644 "$module.stripped" "$publish/${module##*/}"
done
sha256sum "$publish/qseecom_dlkm.ko" "$publish/qcom_wdt_core.ko"
