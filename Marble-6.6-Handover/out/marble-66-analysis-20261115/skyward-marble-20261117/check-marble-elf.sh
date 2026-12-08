#!/usr/bin/env bash
set -euo pipefail
archive=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
dump="$archive/erofs-tools/root/usr/bin/dump.erofs"
work=$(mktemp -d <WSL_HOME>/skyward-marble-elf.XXXXXX)
for path in /bin/hwservicemanager /etc/selinux/system_ext_service_contexts; do
    "$dump" --cat --path="$path" "$archive/stock/system_ext.img" > "$work/${path##*/}"
done
for name in android.hardware.security.keymint-service-qti android.hardware.gatekeeper@1.0-service-qti; do
    "$dump" --cat --path="/bin/hw/$name" "$archive/stock/vendor.img" > "$work/$name"
done
for file in "$work/hwservicemanager" "$work"/android.hardware.*; do
    printf '\n%s\n' "$file"
    readelf -l "$file" | grep interpreter
    readelf -d "$file" | grep -E 'NEEDED|RUNPATH'
done
