#!/usr/bin/env bash
set -Eeuo pipefail
cd /var/tmp
base=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
evidence="$base/archives-20261119"
targets=(
  marble-component.4DY3RC
  marble-cardlp.w4hnfc
  marble-cardlp.zpJFFv
  marble-dynamic-inputs.Bi7kJM
  marble-final-layout.f62qS8
  marble-recovery-cli-review-1kkunm_m
  marble-recovery-cli-review-j1n3rsks
  marble-r1-module-audit.BkQgji
)
if ps -eo comm= | grep -E '^(cargo|ninja|mkfs.erofs|make|qemu-aarch64)$'; then
  echo "A build or test process is active"
  exit 23
fi
for name in "${targets[@]}"; do
    path="/var/tmp/$name"
    test -d "$path" && test ! -L "$path" && test "$(realpath "$path")" = "$path"
    if findmnt -rn -o TARGET | awk -v p="$path" '$0==p || index($0,p"/")==1 {found=1} END{exit !found}'; then
        echo "Mounted directory: $path"
        exit 23
    fi
done
components="$base/marble-510-to-66-cardzip-r17/Marble-6.6-driver-components-OFFLINE.zip"
cmp -s marble-component.4DY3RC/Marble-6.6-driver-components-OFFLINE.zip "$components"
printf '%s  %s\n' bd688abde013087b612db067c10a6b39b2386f000870532ab325b1bd35d71622 "$components" | sha256sum -c -
cmp -s marble-component.4DY3RC/signed-v2/avb-verification.log "$base/marble-510-to-66-cardzip-r17/avb-verification.log"
cmp -s marble-component.4DY3RC/partition-stage-v2.json "$base/marble-510-to-66-cardzip-r17/partition-stage-v2.json"
cmp -s marble-component.4DY3RC/module-bundle-verification.json "$base/marble-510-to-66-cardzip-r17/module-bundle-verification.json"
files=(marble-dynamic-inputs.Bi7kJM/*.txt marble-recovery-cli-review-1kkunm_m/ramdisk-files.txt marble-recovery-cli-review-j1n3rsks/ramdisk-files.txt)
archive="$evidence/superseded-wsl-diagnostics-20261120.tar.zst"
test ! -e "$archive" && test ! -e "$archive.partial"
trap 'rm -f -- "$archive.partial"' EXIT
tar --zstd -cf "$archive.partial" -- "${files[@]}"
zstd -qt -- "$archive.partial"
zstd -dc -- "$archive.partial" | tar --compare -f -
mv -- "$archive.partial" "$archive"
(cd "$evidence" && sha256sum "$(basename "$archive")" > "$(basename "$archive").sha256")
freed=0
for name in "${targets[@]}"; do
    path="/var/tmp/$name"
    size=$(du -sx --block-size=1 -- "$path" | cut -f1)
    rm -rf --one-file-system -- "$path"
    test ! -e "$path"
    printf 'Removed %s bytes %s\n' "$size" "$path"
    freed=$((freed + size))
done
printf 'WSL freed bytes: %s\n' "$freed"
