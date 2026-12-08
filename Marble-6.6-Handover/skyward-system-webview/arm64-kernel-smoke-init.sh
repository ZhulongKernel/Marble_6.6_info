#!/bin/busybox sh
# PID 1 of the offline kernel smoke VM.
set -eu
export PATH=/bin

if [ "$$" -ne 1 ]; then
    echo "This init must be started as PID 1 by the offline ARM64 smoke VM"
    exit 1
fi

/bin/busybox --install -s /bin
mknod /dev/ttyAMA0 c 204 64
exec >/dev/ttyAMA0 2>&1
mount -t proc proc /proc
grep -qw skyward_webview_kernel_smoke=1 /proc/cmdline

finish() {
    status=$?
    trap - EXIT
    if [ "$status" -ne 0 ]; then
        echo "SKYWARD_ARM64_KERNEL_SMOKE_FAILED: $status"
    fi
    poweroff -f
}
trap finish EXIT

mount -t sysfs sysfs /sys
mount -t tmpfs -o size=256m,nosuid,nodev tmpfs /data
mkdir -m 0700 /data/probe
test -z "$(ls -A /data/probe)"
grep -F ' /data tmpfs ' /proc/mounts
zcat /proc/config.gz | grep -x CONFIG_PID_NS=y

while IFS= read -r module; do
    insmod "/modules/$module.ko"
done < /modules/load-order

count=0
while [ ! -r /sys/class/block/vda/dev ]; do
    count=$((count + 1))
    [ "$count" -lt 20 ]
    sleep 1
done
IFS=: read -r major minor < /sys/class/block/vda/dev
test "$(cat /sys/class/block/vda/ro)" = 1
mknod /dev/vda b "$major" "$minor"
mount -t erofs -o ro,nosuid,nodev /dev/vda /product
grep -F ' /product erofs ro,' /proc/mounts
(cd / && sha256sum -c /official-product.sha256)

/bin/namespace-probe --exercise > /data/probe/namespaces.txt 2>&1 || {
    cat /data/probe/namespaces.txt
    exit 1
}
cat /data/probe/namespaces.txt
grep -Fx 'Private PID namespace: a test child became PID 1' /data/probe/namespaces.txt
echo "SKYWARD_ARM64_KERNEL_SMOKE_PASS"
