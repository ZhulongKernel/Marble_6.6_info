#!/usr/bin/env bash
set -euo pipefail

image=$(realpath "$1")
packer=<WSL_HOME>/skyward-target/release/skyward-pack
work=$(mktemp -d <WSL_HOME>/skyward-linker-config-test.XXXXXX)
mkdir -p "$work/"{apex,system,system_ext/bin,root/linkerconfig}
mount -t ext4 -o loop,ro,noload <WSL_HOME>/skyward-apex-inspect.jbrGHw/runtime.img "$work/apex"
mount -t erofs -o loop,ro <WSL_HOME>/skyward-apex-build.2VYKYw/stock-system.img "$work/system"
cp <WSL_HOME>/skyward-marble-elf.sKHfJ2/hwservicemanager "$work/system_ext/bin/"
chmod 0755 "$work/system_ext/bin/hwservicemanager"
"$packer" cat "$image" system/etc/ld.config.txt > "$work/packed.conf"
grep -Fxq 'dir.skyward_services = /mnt/system/system/bin' "$work/packed.conf"
grep -Fxq 'dir.skyward_services = /mnt/system_ext/bin' "$work/packed.conf"
if sed -n '/^\[skyward_services\]/,$p' "$work/packed.conf" | grep -Fxq 'namespace.default.search.paths += /apex/com.android.runtime/${LIB}'; then
    echo 'runtime APEX top-level symlinks can select the Recovery libraries' >&2
    exit 1
fi
sed -e "s@/apex/com.android.runtime@${work}/apex@g" \
    -e "s@/mnt/system/system@${work}/system/system@g" \
    -e "s@/mnt/system_ext@${work}/system_ext@g" "$work/packed.conf" > "$work/root/linkerconfig/ld.config.txt"
for binary in "$work/system/system/bin/servicemanager" "$work/system_ext/bin/hwservicemanager"; do
    output="$work/${binary##*/}.log"
    env -u LD_LIBRARY_PATH -u LD_PRELOAD qemu-aarch64 -L "$work/root" \
        "$work/apex/bin/linker64" --list "$binary" > "$output" 2>&1 || { cat "$output"; exit 1; }
    grep -Fq "$work/apex/lib64/bionic/libc.so" "$output"
    grep -Fq "$work/system/system/lib64/libvintf.so" "$output"
    grep -Fq "$work/system/system/lib64/libc++.so" "$output"
    printf '%s: %s libraries resolved using the packed configuration without LD_LIBRARY_PATH\n' \
        "${binary##*/}" "$(grep -c ' => ' "$output")"
done

if "$packer" cat "$image" system/etc/skyward-launch-service.sh > "$work/packed-launcher.sh"; then
    # Translate only fixture paths. Exercise the packed shell's export and
    # selection while QEMU adds --list to keep the services from running.
    printf '#!/usr/bin/env bash\nexec qemu-aarch64 %q --list "$@"\n' "$work/apex/bin/linker64" > "$work/list-linker"
    chmod 0755 "$work/list-linker"
    sed -e "s@exec /apex/com.android.runtime/bin/linker64@exec ${work}/list-linker@" \
        -e "s@/dev/kmsg@${work}/no-kmsg@g" \
        -e "s@/apex/com.android.runtime@${work}/apex@g" \
        -e "s@/mnt/system/system@${work}/system/system@g" \
        -e "s@/mnt/system_ext@${work}/system_ext@g" "$work/packed-launcher.sh" > "$work/fixture-launcher.sh"
    bash -n "$work/packed-launcher.sh"
    for binary in "$work/system/system/bin/servicemanager" "$work/system_ext/bin/hwservicemanager"; do
        output="$work/${binary##*/}-launcher.log"
        env -u LD_LIBRARY_PATH -u LD_PRELOAD bash "$work/fixture-launcher.sh" "$binary" > "$output" 2>&1 || { cat "$output"; exit 1; }
        grep -Fq "$work/apex/lib64/bionic/libc.so" "$output"
        grep -Fq "$work/system/system/lib64/libvintf.so" "$output"
        grep -Fq "$work/system/system/lib64/libc++.so" "$output"
        printf '%s: packed launcher resolves installed dependencies without generated linker configuration\n' "${binary##*/}"
    done
fi
printf 'Logs: %s\n' "$work"
