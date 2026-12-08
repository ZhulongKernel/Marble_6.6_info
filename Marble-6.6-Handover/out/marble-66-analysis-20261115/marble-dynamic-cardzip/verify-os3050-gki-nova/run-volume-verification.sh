#!/bin/bash
set -eo pipefail
p=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/marble-dynamic-cardzip
d="$p/verify-os3050-gki-nova"
w=/var/tmp/marble-os3050-verify.HCHkhJ
test "$(findmnt -n -o FSTYPE -T "$w")" = ext4
test "$(realpath "$w")" = "$w"
m=$(mktemp "$w/menu-arm64.XXXXXX")
trap 'rm -f -- "$m"' EXIT
bash -n "$p/install.sh"
<WSL_HOME>/ndk-r29/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android23-clang -static -Os -Wall -Wextra -Werror "$p/marble-tool.c" -o "$m"
file "$m"
systemd-inhibit --what=handle-power-key --mode=block --who=MarbleFixture --why="Isolated input fixture" timeout 25 python3 -Bu "$p/test-volume-menu.py" "$m" 2>&1 | tee "$d/volume-evdev.log"
python3 -Bu "$d/repack-volume-menu.py" "$w/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VERIFIED.zip" \
    "$w/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-VERIFIED.zip" "$p/install.sh" "$m" | tee "$d/repacked-volume.sha256"
python3 -Bu "$p/verify-installer.py" "$w/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-VERIFIED.zip" 2>&1 | tee "$d/installer-fixture-volume.log"

