#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd -P)
root=${SKYWARD_ARM64_ROOTFS:-<WSL_HOME>/ubuntu2604-rootfs}
work=$(mktemp -d -p /var/tmp skyward-webkit.XXXXXX)
trap 'test "$(realpath "$work")" = "$work" && rm -rf -- "$work"' EXIT
trap 'test ! -f "$work/http.log" || cat "$work/http.log"' ERR
mkdir -m 700 "$work/runtime" "$work/cache" "$work/downloads" "$work/home"
engine_sandbox=()
if [[ ${SKYWARD_NATIVE_SANDBOX:-0} == 0 ]]; then
    engine_sandbox=(--setenv WEBKIT_DISABLE_SANDBOX_THIS_IS_DANGEROUS 1)
fi
bwrap --clearenv --setenv PATH /usr/bin:/bin --ro-bind "$root" / --dev /dev --proc /proc --tmpfs /tmp --tmpfs /var/tmp \
    --ro-bind "$here" /tmp/source --bind "$work" /tmp/work \
    --setenv XDG_RUNTIME_DIR /tmp/work/runtime --setenv XDG_CACHE_HOME /tmp/work/cache \
    --setenv HOME /tmp/work/home --setenv XDG_DATA_HOME /tmp/work/home --setenv TMPDIR /tmp \
    --setenv WLR_BACKENDS headless --setenv WLR_HEADLESS_OUTPUTS 1 --setenv WLR_RENDERER pixman \
    --setenv GSK_RENDERER cairo --setenv GDK_BACKEND wayland --setenv LIBGL_ALWAYS_SOFTWARE 1 \
    --setenv JSC_useJIT false --setenv JSC_useWasm false --setenv GTK_A11Y none --setenv GIO_USE_PROXY_RESOLVER dummy --setenv WEBKIT_DISABLE_COMPOSITING_MODE 1 \
    --setenv GST_REGISTRY /tmp/work/cache/gstreamer-registry.bin \
    --setenv GST_DEBUG "${SKYWARD_GST_DEBUG:-1}" \
    "${engine_sandbox[@]}" \
    --unshare-net --unshare-pid --unshare-ipc --unshare-uts --die-with-parent --new-session \
    /usr/bin/dbus-run-session -- /bin/sh -ec '
        /usr/bin/python3 /tmp/source/test_fixture.py /tmp/work/site > /tmp/work/http.log 2>&1 &
        server=$!
        trap "kill $server 2>/dev/null || true" EXIT
        for i in $(seq 1 120); do
            [ -s /tmp/work/port ] && break
            kill -0 "$server"
            sleep 0.25
        done
        port=$(cat /tmp/work/port)
        # Sandbox assertions on the real Recovery require its physical kernel.
        /usr/bin/phoc --no-xwayland -E "sh -c \"timeout 80s /usr/bin/python3 -u /tmp/source/skyward_browser.py --offline-smoke --downloads /tmp/work/downloads --url http://127.0.0.1:$port/ && touch /tmp/work/browser-ok\""
    '
test -f "$work/browser-ok"
file=$(find "$work/downloads" -type f -name '*diagnostic.bin' -print -quit)
test -n "$file"
cmp "$file" "$work/site/diagnostic.bin"
printf '%s\n' 'PASS downloaded file exactly matches server content'


