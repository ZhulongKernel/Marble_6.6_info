#!/usr/bin/env bash
# Diagnostic: boots official read-only images with an isolated tmpfs Data.
set -euo pipefail
root=<WSL_HOME>/marble-release-clean
vm="$root/skyward-arm64-vm.ZR92IkVL"
runtime="$vm/runtime"
project=<WORKSPACE_ROOT>
publish="$project/out/marble-release-clean/integration/skyward-webview-pidns-20261121"
stock="$project/out/marble-66-analysis-20261115/stock"
capture_vold=${SKYWARD_CAPTURE_VOLD:-0}
boot_timeout=${SKYWARD_VM_BOOT_TIMEOUT:-240}
cpu=${SKYWARD_VM_CPU:-max}
capture_name=stock-android-vm-replay.log
logcat_name=stock-android-vm-logcat-ptmx-$cpu.txt
if [ "$capture_vold" = 1 ]; then capture_name=stock-android-vm-ptmx-$cpu.log; fi
stage=$(mktemp -d "$vm/android-boot.XXXXXXXX")
printf '%s\n' "$stage"
mkdir "$stage/root" "$stage/fixture"
printf '%s\n' 'tmpfs /data tmpfs rw,nosuid,nodev,mode=0771 defaults' > "$stage/fixture/fstab.qcom"
if [ "$capture_vold" = 1 ]; then
    tools=/var/tmp/marble-runtime-arm64-20261119/root
    arm64_sysroot=<WSL_HOME>/ubuntu2604-rootfs
    qemu-aarch64 -L "$arm64_sysroot" \
        -E "LD_LIBRARY_PATH=$tools/usr/lib:$arm64_sysroot/usr/lib/aarch64-linux-gnu" \
        "$tools/usr/bin/dump.erofs" --cat --path=/system/etc/init/logd.rc "$stock/system.img" \
        > "$stage/fixture/logd.rc"
    cat >> "$stage/fixture/logd.rc" <<'RC'

on early-fs
    start skyward-vold-logcat

service skyward-vold-logcat /system/bin/sh -c "cat /linkerconfig/ld.config.txt > /data/local/tmp/ld.config.txt; exec /system/bin/logcat -b all -v threadtime -f /data/local/tmp/boot-logcat.txt"
    disabled
    oneshot
    user shell
    group shell log
    seclabel u:r:shell:s0
RC
    mkdir -m 0777 "$stage/logs"
    touch "$stage/logs/boot-logcat.txt" "$stage/logs/ld.config.txt"
    chmod 0666 "$stage/logs/boot-logcat.txt" "$stage/logs/ld.config.txt"
    truncate -s 32M "$stage/logdisk.ext4"
    mkfs.ext4 -q -F -d "$stage/logs" "$stage/logdisk.ext4"
    for entry in / /boot-logcat.txt /ld.config.txt; do
        debugfs -w -R "ea_set $entry security.selinux u:object_r:shell_data_file:s0" "$stage/logdisk.ext4" >/dev/null 2>&1
    done
fi
truncate -s 8M "$stage/fixture.ext4"
mkfs.ext4 -q -F -d "$stage/fixture" "$stage/fixture.ext4"
debugfs -w -R 'ea_set /fstab.qcom security.selinux u:object_r:vendor_configs_file:s0' "$stage/fixture.ext4" >/dev/null 2>&1
debugfs -R 'ea_get /fstab.qcom security.selinux' "$stage/fixture.ext4" 2>&1
if [ "$capture_vold" = 1 ]; then
    debugfs -w -R 'ea_set /logd.rc security.selinux u:object_r:system_file:s0' "$stage/fixture.ext4" >/dev/null 2>&1
fi
(cd "$stage/root" && gzip -dc "$publish/arm64-kernel-smoke-initramfs.cpio.gz" | cpio -id --quiet)
mkdir "$stage/root/android"
cat > "$stage/root/init" <<'INIT'
#!/bin/busybox sh
set -eu
export PATH=/bin
[ "$$" -eq 1 ]
/bin/busybox --install -s /bin
mknod /dev/ttyAMA0 c 204 64
exec >/dev/ttyAMA0 2>&1
trap 'echo "STOCK_ANDROID_BOOT_PROBE_SHELL_EXITED"; poweroff -f' EXIT
mount -t proc proc /proc
grep -qw skyward_android_boot_probe=1 /proc/cmdline
mount -t sysfs sysfs /sys
while IFS= read -r module; do
    insmod "/modules/$module.ko"
done < /modules/load-order
for serial in system product system_ext vendor odm mi_ext; do
    dev=
    for try in 1 2 3 4 5; do
        for disk in /sys/class/block/vd*; do
            [ -r "$disk/serial" ] || continue
            if [ "$(cat "$disk/serial")" = "marble-$serial" ]; then
                dev="/dev/${disk##*/}"
                break
            fi
        done
        [ -z "$dev" ] || break
        sleep 1
    done
    if [ -z "$dev" ]; then
        echo "Unable to locate read-only image: $serial"
        exit 1
    fi
    test "$(cat "$disk/ro")" = 1
    IFS=: read -r major minor < "$disk/dev"
    mknod "$dev" b "$major" "$minor"
    target=/android
    [ "$serial" = system ] || target="/android/$serial"
    mount -t erofs -o ro "$dev" "$target"
    echo "Stock partition mounted read-only: $serial"
done
for dir in data metadata dev apex bootstrap-apex linkerconfig mnt storage; do
    mount -t tmpfs -o mode=0755 tmpfs "/android/$dir"
done
mkdir /android/mnt/skyward-fixtures
for disk in /sys/class/block/vd*; do
    [ -r "$disk/serial" ] || continue
    if [ "$(cat "$disk/serial")" = marble-fixture ]; then
        test "$(cat "$disk/ro")" = 1
        IFS=: read -r major minor < "$disk/dev"
        mknod /dev/fixture b "$major" "$minor"
        break
    fi
done
mount -t ext4 -o ro,noload /dev/fixture /android/mnt/skyward-fixtures
mount -o bind /android/mnt/skyward-fixtures/fstab.qcom /android/vendor/etc/fstab.qcom
if [ -f /android/mnt/skyward-fixtures/logd.rc ]; then
    mount -o bind /android/mnt/skyward-fixtures/logd.rc /android/system/etc/init/logd.rc
    mkdir -p /android/data/local/tmp
    for disk in /sys/class/block/vd*; do
        [ -r "$disk/serial" ] || continue
        if [ "$(cat "$disk/serial")" = marble-logdisk ]; then
            IFS=: read -r major minor < "$disk/dev"
            mknod /dev/logdisk b "$major" "$minor"
            break
        fi
    done
    mount -t ext4 -o rw,nosuid,nodev,noexec,sync /dev/logdisk /android/data/local/tmp
fi
echo "VM vendor fstab points only to temporary Data"
mount -t proc proc /android/proc
mount -t sysfs sysfs /android/sys
mount -t selinuxfs selinuxfs /android/sys/fs/selinux
mkdir /android/dev/block /android/dev/socket /android/dev/pts
mknod /android/dev/ttyAMA0 c 204 64
mknod /android/dev/console c 5 1
mknod -m 0666 /android/dev/null c 1 3
mknod -m 0666 /android/dev/zero c 1 5
mknod -m 0666 /android/dev/random c 1 8
mknod -m 0666 /android/dev/urandom c 1 9
mknod /android/dev/kmsg c 1 11
mount -t devpts -o ptmxmode=0666 devpts /android/dev/pts
# Match Android first-stage init so SELinux can label the ptmx inode separately from devpts.
mknod -m 0666 /android/dev/ptmx c 5 2
echo "Starting stock Android init SELinux setup with temporary Data"
exec switch_root /android /system/bin/init selinux_setup
INIT
sed -i 's@mkdir /android/dev/{block,socket,binderfs,pts}@mkdir /android/dev/block /android/dev/socket /android/dev/pts@' "$stage/root/init"
chmod 0755 "$stage/root/init"
(cd "$stage/root" && find . -print0 | sort -z | cpio --null -o -H newc --owner=0:0 --quiet) | gzip -n > "$stage/guest.cpio.gz"
args=()
for partition in system product system_ext vendor odm mi_ext; do
  args+=(-drive "file=$stock/$partition.img,format=raw,if=none,id=$partition,readonly=on"
         -device "virtio-blk-pci,drive=$partition,serial=marble-$partition")
done
args+=(-drive "file=$stage/fixture.ext4,format=raw,if=none,id=fixture,readonly=on"
       -device virtio-blk-pci,drive=fixture,serial=marble-fixture)
if [ "$capture_vold" = 1 ]; then
    args+=(-drive "file=$stage/logdisk.ext4,format=raw,if=none,id=logdisk"
           -device virtio-blk-pci,drive=logdisk,serial=marble-logdisk)
fi
export LD_LIBRARY_PATH="$runtime/usr/lib/x86_64-linux-gnu:$runtime/lib/x86_64-linux-gnu"
"$runtime/usr/bin/qemu-system-aarch64" -nodefaults -display none -machine "virt,accel=tcg,gic-version=3,dumpdtb=$stage/qemu.dtb" -cpu "$cpu" -smp 4 -m 4096 -nic none >/dev/null 2>&1
fdtput -cp "$stage/qemu.dtb" /firmware/android/fstab/data
fdtput -t s "$stage/qemu.dtb" /firmware/android compatible android,firmware
fdtput -t s "$stage/qemu.dtb" /firmware/android/fstab compatible android,fstab
fdtput -t s "$stage/qemu.dtb" /firmware/android/fstab/data dev tmpfs
fdtput -t s "$stage/qemu.dtb" /firmware/android/fstab/data type tmpfs
fdtput -t s "$stage/qemu.dtb" /firmware/android/fstab/data mnt_point /data
fdtput -t s "$stage/qemu.dtb" /firmware/android/fstab/data mnt_flags mode=0771,nosuid,nodev
fdtput -t s "$stage/qemu.dtb" /firmware/android/fstab/data fsmgr_flags defaults
fdtget -t s "$stage/qemu.dtb" /firmware/android/fstab/data dev
set +e
timeout -k 5s "${boot_timeout}s" "$runtime/usr/bin/qemu-system-aarch64" -nodefaults -machine virt,accel=tcg,gic-version=3 -cpu "$cpu" -smp 4 -m 4096 -display none -serial stdio -monitor none -no-reboot -nic none -kernel "$publish/Image-marble-6.6-PIDNS" -initrd "$stage/guest.cpio.gz" -dtb "$stage/qemu.dtb" -append 'console=ttyAMA0 rdinit=/init panic=5 skyward_android_boot_probe=1 androidboot.hardware=skyward_vm androidboot.fstab_suffix=qcom androidboot.skyward_webview_guest=1 loglevel=8 ignore_loglevel printk.devkmsg=on' "${args[@]}" </dev/null 2>&1 | tr -d '\r' > "$publish/$capture_name"
status=${PIPESTATUS[0]}
if [ "$capture_vold" = 1 ]; then
    debugfs -R 'cat /boot-logcat.txt' "$stage/logdisk.ext4" > "$publish/$logcat_name"
    debugfs -R 'cat /ld.config.txt' "$stage/logdisk.ext4" > "$publish/${logcat_name%.txt}-linker.txt"
    grep -Ei ' [EWF] (vold|VoldNativeService|NetlinkManager|VolumeManager)|CANNOT LINK EXECUTABLE "/system/bin/vold"' "$publish/$logcat_name"
fi
tail -30 "$publish/$capture_name"
printf 'QEMU exit: %s\n' "$status"
exit "$status"
