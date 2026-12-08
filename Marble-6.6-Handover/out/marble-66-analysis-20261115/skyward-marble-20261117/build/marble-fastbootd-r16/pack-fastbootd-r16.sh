#!/usr/bin/env bash
set -euo pipefail

archive=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
delivery="$archive/skyward-marble-20261117/build/marble-fastbootd-r16"
job=<WSL_HOME>/marble-skyward-fastbootd-r16
drivers=<WSL_HOME>/marble-skyward-fastbootd-r15-drivers
r14="$archive/skyward-marble-20261117/build/marble-usb-data-r14/recovery-skyward-marble-6.6-APEX-OFFLINE.img"
packer="$job/skyward-pack"
stock="$job/stock-recovery.img"
candidate="$job/recovery.img"
cd "$job/source"
[[ $(findmnt -T . -no FSTYPE) == ext4 ]]
printf '%s  %s\n' 'a23664a0aab3199e8a2b8c6abc1643122c13a0e66f1037e7ea51c27cc0f67838' "$r14" | sha256sum --check
cp "$archive/stock/recovery.img" "$stock"
printf '%s  %s\n' '707cc936e55169fcfc208b4faa92bea27310067b1cfebd6d8965ba2ffe400303' "$stock" | sha256sum --check
"$packer" cat "$r14" skyward/system-init > "$job/system-init-r14"
"$packer" recovery \
    --stock "$stock" \
    --binary "$job/skyward" \
    --system-init "$job/system-init-r14" \
    --config devices/marble.toml \
    --font resources/fonts/MiSansVF.ttf \
    --mono resources/fonts/KirkMono-Regular.ttf \
    --mono-license resources/fonts/KirkMono-OFL.txt \
    --marble-fastboot-modules "$drivers/modules" \
    --out "$candidate"
test "$(stat -c %s "$candidate")" -eq 104857600
python3 "$archive/tools/avbtool.py" verify_image --image "$candidate" > "$job/avb.log"
PYTHONDONTWRITEBYTECODE=1 python3 "$delivery/verify-fastbootd-image.py" \
    "$archive/final-kernel-pipeline" "$r14" "$candidate" "$drivers/modules" "$job/linker-root" > "$job/image-verification.json"
"$packer" list "$candidate" > "$job/ramdisk.txt"
"$packer" cat "$candidate" system/etc/init/hw/init.rc > "$job/init.rc"
name=recovery-skyward-marble-6.6-fastbootd-r16-OFFLINE.img
cp "$candidate" "$delivery/$name"
cp "$job/"{avb.log,ramdisk.txt,init.rc,image-verification.json} "$delivery/"
(cd "$delivery" && sha256sum "$name" > SHA256SUMS)
cmp "$candidate" "$delivery/$name"
cat "$job/image-verification.json"

