#!/usr/bin/env bash
set -euo pipefail

work_dir=$(realpath "$1")
packer=<WSL_HOME>/skyward-target/release/skyward-pack
policy="$work_dir/stock-recovery.sepolicy"
"$packer" cat "$work_dir/stock-recovery.img" sepolicy > "$policy"
seinfo "$policy" --permissive
for name in recovery servicemanager hwservicemanager; do
    printf '\n%s: context manager and binder device\n' "$name"
    sesearch --allow -s "$name" -t "$name" -c binder -p set_context_mgr "$policy"
    sesearch --allow -s "$name" -c chr_file -p ioctl "$policy" | grep binder || true
done
printf '\nRecovery to servicemanager: binder calls\n'
sesearch --allow -s recovery -t servicemanager -c binder -p call "$policy"
printf '\nServicemanager: executable entrypoints\n'
sesearch --allow -s servicemanager -c file -p entrypoint "$policy"
printf '\nRecovery: set service control properties\n'
sesearch --allow -s recovery -c property_service -p set "$policy"
printf '\nStock context labels\n'
"$packer" cat "$work_dir/stock-recovery.img" plat_file_contexts | grep -E 'binder|/apex|servicemanager'
