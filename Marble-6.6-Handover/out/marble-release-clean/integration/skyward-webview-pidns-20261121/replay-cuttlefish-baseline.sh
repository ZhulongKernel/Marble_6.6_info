#!/usr/bin/env bash
# Launch the official virtual-device baseline without changing the host.
set -euo pipefail

build=<WSL_HOME>/marble-release-clean/skyward-cuttlefish-ci/16968706
support=$(cd "$(dirname "$0")" && pwd -P)
cd "$build"
launch="$build/host/bin/launch_cvd"
test -x "$launch"
test -x "$build/capability_query.py"
test -s "$build/images/super.img"
mkdir -p run
mkdir -p offline-qemu
install -m 0755 "$support/cuttlefish-qemu-offline.py" offline-qemu/qemu-system-aarch64
install -m 0755 "$support/cuttlefish-guest-baseline.sh" offline-qemu/guest-baseline
install -m 0644 "$support/cuttlefish-guest-product.sh" offline-qemu/guest-product
install -m 0644 "$support/cuttlefish-product-first-frame.py" offline-qemu/product-first-frame

# Add the official capability helper at the path expected by the host tools.
# A tmpfs with read-only bindings avoids an overlayfs dependency on WSL.
args=(--die-with-parent --unshare-user --unshare-net --unshare-pid
      --ro-bind / / --proc /proc --dev /dev
      --dev-bind /dev/vhost-vsock /dev/vhost-vsock --tmpfs /tmp --tmpfs /usr/lib)
for lib in /usr/lib/*; do
    if test -L "$lib"; then
        args+=(--symlink "$(readlink "$lib")" "$lib")
    else
        args+=(--ro-bind "$lib" "$lib")
    fi
done
args+=(--dir /usr/lib/cuttlefish-common/bin
       --ro-bind "$build/capability_query.py" /usr/lib/cuttlefish-common/bin/capability_query.py
       --tmpfs <WSL_HOME> --bind "$build" "$build" --chdir "$build")
if ! getent group cvdnetwork >/dev/null; then
    # The test has no TAP devices. Give its private instance directories
    # the current group while keeping the host group database untouched.
    cat /etc/group > "$build/run/group"
    printf 'cvdnetwork:x:%s:\n' "$(id -g)" >> "$build/run/group"
    args+=(--ro-bind "$build/run/group" /etc/group)
fi

export ANDROID_HOST_OUT="$build/host"
export ANDROID_PRODUCT_OUT="$build/images"
export CUTTLEFISH_CONFIG_FILE="$build/run/assembly/cuttlefish_config.json"
mode=${SKYWARD_CVD_MODE:-baseline}
cores=${SKYWARD_CVD_CORES:-4}
case "$cores" in 4|6) ;; *) exit 2 ;; esac
export SKYWARD_CVD_MODE="$mode"
if [[ "$mode" == product ]]; then
    official="$(realpath "$support/../../../marble-66-analysis-20261115/stock/product.img")"
    touch "$build/lab-tools/stock-product.img"
    test -s "$build/lab-tools/framework-fixture.ext4"
    install -m 0644 "$support/../../../../skyward-system-webview/first-frame-smoke.py" offline-qemu/first-frame-smoke.py
    install -m 0644 "$support/../skyward-webview-firstframe-20261121/official-product.json" lab-tools/official-product.json
    install -m 0644 "$support/cuttlefish-lab/frame-probe/Skyward-Product-WebView-first-frame.apk" \
        lab-tools/Skyward-Product-WebView-first-frame.apk
    install -m 0644 "$support/../../../../skyward-system-webview/adb-smoke.py" offline-qemu/browser-smoke.py
    for fixture in Skyward-System-WebView-0.1.0-test.apk sample-muted.webm; do
        install -m 0644 "$support/../skyward-system-webview-20261121/$fixture" "lab-tools/$fixture"
    done
    args+=(--ro-bind "$official" "$build/lab-tools/stock-product.img")
fi

bwrap "${args[@]}" "$build/offline-qemu/guest-baseline" "$launch" \
    --system_image_dir="$build/images" --assembly_dir="$build/run/assembly" \
    --instance_dir="$build/run/instances" --vm_manager=qemu_cli \
    --qemu_binary_dir="$build/offline-qemu" \
    --gpu_mode=guest_swiftshader --base_instance_num=76 \
    --cpus="$cores" --memory_mb=3072 --enable_bootanimation=false \
    --display0=width=576,height=1024,dpi=240,refresh_rate_hz=30 \
    --enable_tap_devices=false --device_external_network=slirp \
    --enable_wifi=false --enable_audio=false --enable_modem_simulator=false \
    --enable_virtiofs=false --report_anonymous_usage_stats=n \
    --resume=false --data_policy=always_create --blank_data_image_mb=4096 \
    --extra_bootconfig_args=androidboot.skyward_webview_guest=1 \
    --run_adb_connector=false --console=true --fail_fast=false \
    --start_webrtc=false --daemon=false
