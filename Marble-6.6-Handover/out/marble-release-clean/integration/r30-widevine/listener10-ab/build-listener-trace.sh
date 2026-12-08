#!/usr/bin/env bash
set -euo pipefail
publish=$(cd "$(dirname "$0")" && pwd -P)
base=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
tc=<WSL_HOME>/marble66-toolchain-r510928/bin
modules=$base/modules/qcom/opensource
out=$base/out
test "$(findmnt -T "$modules" -no FSTYPE)" = ext4
scratch=$(mktemp -d "$modules/qsee-wire-ab.XXXXXXXX")
trap 'case "$scratch" in "$modules"/qsee-wire-ab.*) rm -rf --one-file-system -- "$scratch";; esac' EXIT
export PATH="$tc:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LC_ALL=C TZ=UTC SOURCE_DATE_EPOCH=1795089600 KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble
cp -a "$modules/securemsm-kernel/." "$scratch/"
driver="$scratch/qseecom/qseecom.c"
cp "$driver" "$scratch/original.c"
python3 -B "$publish/make-listener-trace.py" "$driver" "$publish/listener-wire-metadata.patch"
patch --fuzz=0 -s "$scratch/original.c" "$publish/listener-wire-metadata.patch"
cmp "$scratch/original.c" "$driver"
sed -i "s|^#define TRACE_INCLUDE_PATH .*|#define TRACE_INCLUDE_PATH $scratch/smcinvoke/compat|" \
    "$scratch/smcinvoke/compat/trace_smcinvoke.h"
build() {
    name=$(basename "$scratch")
    make -C "$base/src" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= \
        "CC=$tc/clang" "LD=$tc/ld.lld" -j2 \
        "M=../modules/qcom/opensource/$name" "KERNEL_SRC=$base/src" "SSG_MODULE_ROOT=$scratch" \
        CONFIG_DISABLE_TEST_MODULES=y CONFIG_CRYPTO_DEV_QCRYPTO=n CONFIG_HW_RANDOM_MSM_LEGACY=n \
        "KCFLAGS=-ffile-prefix-map=$base=/usr/src/marble -fdebug-prefix-map=$base=/usr/src/marble -ffile-prefix-map=../modules/qcom/opensource/$name=/usr/src/marble/modules/securemsm-kernel -fdebug-compilation-dir=/usr/src/marble" modules
    llvm-strip --strip-debug -o "$scratch/candidate.ko" "$scratch/qseecom_dlkm.ko"
    "$out/scripts/sign-file" sha1 "$out/certs/signing_key.pem" "$out/certs/signing_key.x509" "$scratch/candidate.ko"
    install -m 0644 "$scratch/candidate.ko" "$publish/$1"
}
build qseecom-listener-metadata.ko
sha256sum "$publish/qseecom-listener-metadata.ko"
