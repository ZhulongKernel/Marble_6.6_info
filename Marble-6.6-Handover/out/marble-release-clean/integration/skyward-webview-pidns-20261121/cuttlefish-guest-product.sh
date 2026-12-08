#!/system/bin/sh
# This script is passed to the isolated userdebug guest over its private ADB.
set -eu
test "$(id -u)" = 0
test "$(getprop ro.boot.skyward_webview_guest)" = 1
test "$(getprop ro.product.device)" = vsoc_arm64_only

disk() {
    for item in /sys/class/block/vd*; do
        if [ -r "$item/serial" ] && [ "$(cat "$item/serial")" = "$1" ]; then
            test "$(cat "$item/ro")" = 1
            printf '/dev/block/%s\n' "${item##*/}"
            return
        fi
    done
    echo "Read-only disk $1 missing" >&2
    return 1
}

lab=/mnt/skyward-webview
mkdir -p "$lab/product" "$lab/fixture" "$lab/cvd-product"
mount -t erofs -o ro,nosuid,nodev "$(disk skyward-product)" "$lab/product"
mount -t ext4 -o ro,noload,nosuid,nodev "$(disk skyward-fixture)" "$lab/fixture"
test -f "$lab/product/app/WebViewGoogle64/WebViewGoogle64.apk"
test -f "$lab/product/app/TrichromeLibrary64/TrichromeLibrary64.apk"
test -f "$lab/fixture/framework-res.apk"
set -- $(awk '$5 == "/product" { for (i = 7; i <= NF; i++) if ($i == "-") print $(i+1), $(i+2) }' /proc/self/mountinfo)
test "$#" = 2
case "$2" in /dev/block/dm-*) ;; *) exit 1 ;; esac
case "$1" in erofs) options=ro,nosuid,nodev ;; ext4) options=ro,noload,nosuid,nodev ;; *) exit 1 ;; esac
mount -t "$1" -o "$options" "$2" "$lab/cvd-product"
test -f "$lab/cvd-product/app/ModuleMetadata/ModuleMetadata.apk"

# PackageManager must see both official APKs at system package paths.
stop
for ignored in 1 2 3 4 5 6 7 8 9 10; do
    [ "$(getprop init.svc.zygote)" = stopped ] && break
    sleep 1
done
test "$(getprop init.svc.zygote)" = stopped
mount --bind "$lab/fixture/apps" /product/app
for app in "$lab/cvd-product/app"/*; do
    test -d "$app" || continue
    test -d "/product/app/${app##*/}"
    mount --bind "$app" "/product/app/${app##*/}"
done
for app in WebViewGoogle64 TrichromeLibrary64; do
    test -d "/product/app/$app"
    mount --bind "$lab/product/app/$app" "/product/app/$app"
done
mount --bind "$lab/fixture/framework-res.apk" /system/framework/framework-res.apk
sha256sum /product/app/WebViewGoogle64/WebViewGoogle64.apk /product/app/TrichromeLibrary64/TrichromeLibrary64.apk
grep -E ' /product/app(/WebViewGoogle64|/TrichromeLibrary64)? | /data ' /proc/self/mountinfo
start
