#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0

publish=$(cd "$(dirname "$0")" && pwd -P)
base=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
toolchain=<WSL_HOME>/marble66-toolchain-r510928/bin
modules=$base/modules/qcom/opensource
out=$base/out
build=$(mktemp -d "$modules/qsee-listener.XXXXXXXX")
trap 'case "$build" in "$modules"/qsee-listener.*) rm -rf --one-file-system -- "$build";; esac' EXIT
export PATH="$toolchain:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LC_ALL=C TZ=UTC SOURCE_DATE_EPOCH=1795089600 KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble

cp -a "$modules/securemsm-kernel/." "$build/"
sed -i "s|^#define TRACE_INCLUDE_PATH .*|#define TRACE_INCLUDE_PATH $build/smcinvoke/compat|" \
    "$build/smcinvoke/compat/trace_smcinvoke.h"
python3 -B - "$build" "$publish/qsee-listener.patch" <<'PY'
from difflib import unified_diff
from pathlib import Path
import sys

path = Path("qseecom/qseecom.c")
target = Path(sys.argv[1]) / path
old = target.read_text()
start = old.index("static int __qseecom_process_reentrancy_blocked_on_listener(")
end = old.index("static int __qseecom_reentrancy_process_incomplete_cmd(", start)
handler = old[start:end]

def replace_one(text, before, after):
    if text.count(before) != 1:
        raise ValueError("Unexpected QSEECom listener source context")
    return text.replace(before, after)

handler = replace_one(handler, "\tunsigned int session_id;\n",
    "\tunsigned int session_id;\n\tunsigned int continuations = 0;\n")
handler = replace_one(handler, "\t\t\tmutex_unlock(&app_access_lock);\n",
    """\t\t\tmutex_unlock(&app_access_lock);
\t\t\t/* A repeated blocked response needs scheduling time for listeners. */
\t\t\tif (continuations)
\t\t\t\tmsleep(QSEECOM_LISTENER_CONTINUE_DELAY_MS);
""")
handler = replace_one(handler,
    """\t\t\tqseecom.smcinvoke_support = true;
\t\t\tif (ret) {
\t\t\t\tpr_err("unblock app %d or session %d fail\\n",
\t\t\t\t\tdata->client.app_id, session_id);
\t\t\t\tmutex_unlock(&listener_access_lock);
\t\t\t\tgoto exit;
\t\t\t}
\t\t}
\t\tmutex_unlock(&listener_access_lock);
""", """\t\t\tqseecom.smcinvoke_support = true;
\t\t}
\t\tmutex_unlock(&listener_access_lock);
\t\tif (ret) {
\t\t\tpr_err("unblock app %d or session %d failed: %d\\n",
\t\t\t       data->client.app_id, session_id, ret);
\t\t\tgoto exit;
\t\t}
""")
handler = replace_one(handler, '\t\tpr_err("unblock resp = %d\\n", resp->result);\n',
    """\t\tif (resp->result == QSEOS_RESULT_BLOCKED_ON_LISTENER &&
\t\t    ++continuations >= QSEECOM_LISTENER_CONTINUE_LIMIT) {
\t\t\tpr_err_ratelimited("app %u remains blocked on listener %u\\n",
\t\t\t\t\t   data->client.app_id, resp->data);
\t\t\tret = -ETIMEDOUT;
\t\t\tgoto exit;
\t\t}
""")
new = old[:start] + handler + old[end:]
new = replace_one(new, "#define QSEECOM_LOAD_APP_CRYPTO_TIMEOUT\t2000\n",
    "#define QSEECOM_LOAD_APP_CRYPTO_TIMEOUT\t2000\n"
    "#define QSEECOM_LISTENER_CONTINUE_LIMIT\t128\n"
    "#define QSEECOM_LISTENER_CONTINUE_DELAY_MS\t20\n")
target.write_text(new)
Path(sys.argv[2]).write_text("".join(unified_diff(old.splitlines(keepends=True),
    new.splitlines(keepends=True), f"a/{path}", f"b/{path}")))
PY
python3 -B "$publish/test_listener.py" "$build/qseecom/qseecom.c"

make -C "$base/src" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 LOCALVERSION= \
    CC="$toolchain/clang" LD="$toolchain/ld.lld" -j2 \
    "M=../modules/qcom/opensource/${build##*/}" KERNEL_SRC="$base/src" \
    SSG_MODULE_ROOT="$build" CONFIG_DISABLE_TEST_MODULES=y CONFIG_CRYPTO_DEV_QCRYPTO=n \
    CONFIG_HW_RANDOM_MSM_LEGACY=n \
    "KCFLAGS=-ffile-prefix-map=$base=/usr/src/marble -fdebug-prefix-map=$base=/usr/src/marble -fdebug-compilation-dir=/usr/src/marble" \
    modules
llvm-strip --strip-debug -o "$build/qseecom.stripped.ko" "$build/qseecom_dlkm.ko"
"$out/scripts/sign-file" sha1 "$out/certs/signing_key.pem" "$out/certs/signing_key.x509" \
    "$build/qseecom.stripped.ko"
install -m 0644 "$build/qseecom.stripped.ko" "$publish/qseecom_dlkm.ko"
sha256sum "$publish/qseecom_dlkm.ko"
