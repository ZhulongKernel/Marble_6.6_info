#!/usr/bin/env bash
set -euo pipefail

publish=$(cd "$(dirname "$0")" && pwd -P)
base=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
toolchain=<WSL_HOME>/marble66-toolchain-r510928/bin
modules=$base/modules/qcom/opensource
out=$base/out
build=$(mktemp -d "$modules/smcinvoke-ack.XXXXXXXX")
trap 'case "$build" in "$modules"/smcinvoke-ack.*) rm -rf --one-file-system -- "$build";; esac' EXIT
export PATH="$toolchain:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LC_ALL=C TZ=UTC SOURCE_DATE_EPOCH=1795089600 KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble

cp -a "$modules/securemsm-kernel/." "$build/"
sed -i "s|^#define TRACE_INCLUDE_PATH .*|#define TRACE_INCLUDE_PATH $build/smcinvoke/compat|" \
    "$build/smcinvoke/compat/trace_smcinvoke.h"
python3 -B - "$build" "$publish/native-ack.patch" <<'PY'
from difflib import unified_diff
from pathlib import Path
import sys

local = Path("smcinvoke/compat/smcinvoke.c")
driver = Path(sys.argv[1]) / local
before = driver.read_text()
start = before.index("static long process_ack_local_obj(")
end = before.index("static long process_server_req(", start)
function = before[start:end]
old = '''\tif (_IOC_SIZE(cmd) != sizeof(int32_t))
\t\treturn -EINVAL;

\tret = copy_from_user(&local_obj, (void __user *)(uintptr_t)arg,
\t\t\tsizeof(int32_t));
\tif (ret)
\t\treturn -EFAULT;
'''
new = '''\ts64 user_obj;

\tif (_IOC_SIZE(cmd) != sizeof(user_obj))
\t\treturn -EINVAL;

\tif (copy_from_user(&user_obj, (void __user *)(uintptr_t)arg,
\t\t\t   sizeof(user_obj)))
\t\treturn -EFAULT;
\tif ((s64)(s32)user_obj != user_obj)
\t\treturn -EOVERFLOW;
\tlocal_obj = (s32)user_obj;
'''
if function.count(old) != 1:
    raise ValueError("Unexpected SMCInvoke ACK decoder")
after = before[:start] + function.replace(old, new) + before[end:]
driver.write_text(after)
Path(sys.argv[2]).write_text("".join(unified_diff(before.splitlines(keepends=True),
    after.splitlines(keepends=True), f"a/{local}", f"b/{local}")))
PY
python3 -B "$publish/test_ack.py" "$build/smcinvoke/compat/smcinvoke.c"

make -C "$base/src" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= \
    CC="$toolchain/clang" LD="$toolchain/ld.lld" -j2 \
    "M=../modules/qcom/opensource/${build##*/}" KERNEL_SRC="$base/src" \
    SSG_MODULE_ROOT="$build" CONFIG_DISABLE_TEST_MODULES=y CONFIG_CRYPTO_DEV_QCRYPTO=n \
    CONFIG_HW_RANDOM_MSM_LEGACY=n \
    "KCFLAGS=-ffile-prefix-map=$base=/usr/src/marble -fdebug-prefix-map=$base=/usr/src/marble -fdebug-compilation-dir=/usr/src/marble" \
    modules
llvm-strip --strip-debug -o "$build/smcinvoke.stripped.ko" "$build/smcinvoke_dlkm.ko"
"$out/scripts/sign-file" sha1 "$out/certs/signing_key.pem" "$out/certs/signing_key.x509" \
    "$build/smcinvoke.stripped.ko"
install -m 0644 "$build/smcinvoke.stripped.ko" "$publish/smcinvoke_dlkm.ko"
sha256sum "$publish/smcinvoke_dlkm.ko"
