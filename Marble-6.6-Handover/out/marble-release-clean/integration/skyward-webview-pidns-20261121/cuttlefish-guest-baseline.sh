#!/bin/bash
# Runs inside the same disconnected namespace as QEMU.
set -euo pipefail

build=$PWD
adb="$build/host/bin/adb"
port=15037
serial=127.0.0.1:6595
probe="$build/run/guest-baseline"
mode=${SKYWARD_CVD_MODE:-baseline}
if [ "$mode" = product ]; then probe="$build/run/guest-product"; fi
mkdir -p "$probe"
unset ADB_SERVER_SOCKET ANDROID_SERIAL
adbc() { timeout 10s "$adb" -P "$port" "$@"; }

launcher=
cleanup() {
    adbc kill-server || true
    if [ -n "$launcher" ]; then kill "$launcher" 2>/dev/null || true; fi
}
trap cleanup EXIT
ip -br link > "$probe/namespace-links.txt"
ip route > "$probe/namespace-routes.txt"
test ! -s "$probe/namespace-routes.txt"
adbc start-server > "$probe/adb-server.log" 2>&1
timeout -k 10s 2400s "$@" &
launcher=$!
prepared=false
for ((attempt=0; attempt<400; attempt++)); do
    kill -0 "$launcher" 2>/dev/null || { wait "$launcher"; exit 1; }
    if ! adbc -s "$serial" get-state 2>/dev/null | grep -qx device; then
        adbc connect "$serial" >> "$probe/adb-connect.log" 2>&1 || true
    elif [ "$mode" = product ] && [ "$prepared" = false ]; then
        test "$(adbc -s "$serial" shell getprop ro.boot.skyward_webview_guest | tr -d '\r')" = 1
        test "$(adbc -s "$serial" shell getprop ro.product.device | tr -d '\r')" = vsoc_arm64_only
        adbc -s "$serial" root
        for ((reconnect=0; reconnect<12; reconnect++)); do
            adbc connect "$serial" >> "$probe/adb-connect.log" 2>&1 || true
            if adbc -s "$serial" shell id -u 2>/dev/null | tr -d '\r' | grep -qx 0; then break; fi
            sleep 2
        done
        timeout 100s "$adb" -P "$port" -s "$serial" shell sh -x < "$build/offline-qemu/guest-product" \
            > "$probe/mounts.log" 2>&1
        prepared=true
        echo 'Official product mounted in isolated Android guest'
    elif [ "$(adbc -s "$serial" shell getprop sys.boot_completed | tr -d '\r')" = 1 ]; then
        test "$(adbc -s "$serial" shell getprop ro.boot.skyward_webview_guest | tr -d '\r')" = 1
        if [ "$mode" = product ]; then
            if ! adbc -s "$serial" shell pm path com.google.android.webview | grep -q '^package:/product/app/WebViewGoogle64/'; then
                adbc -s "$serial" shell dumpsys webviewupdate > "$probe/webviewupdate.txt" || true
                adbc -s "$serial" shell pm list packages -f | grep -i webview > "$probe/webview-packages.txt" || true
                echo 'PackageManager did not select the mounted product provider' >&2
                exit 1
            fi
            python3 -B "$build/offline-qemu/product-first-frame" "$build" "$port" "$serial"
            exit 0
        fi
        adbc -s "$serial" shell getprop ro.system.build.version.sdk > "$probe/api.txt"
        adbc -s "$serial" shell dumpsys webviewupdate > "$probe/webviewupdate.txt"
        adbc -s "$serial" shell dumpsys SurfaceFlinger --display-id > "$probe/display.txt"
        timeout 60s "$adb" -P "$port" -s "$serial" exec-out screencap -p > "$probe/desktop.png"
        echo 'Cuttlefish Android and display online'
        exit 0
    fi
    sleep 3
done
echo 'Cuttlefish private ADB did not report boot completion' >&2
exit 1
