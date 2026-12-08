#!/usr/bin/env bash
set -euo pipefail
source_dir=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
work_dir=$(mktemp -d <WSL_HOME>/skyward-apex-inspect.XXXXXX)
cd "$work_dir"
dump="$source_dir/erofs-tools/root/usr/bin/dump.erofs"
system="$source_dir/stock/system.img"
"$dump" --cat --path=/system/apex/com.android.runtime.apex "$system" > runtime.apex
"$dump" --cat --path=/system/bin/servicemanager "$system" > servicemanager
"$dump" --cat --path=/system/bin/bootstrap/linker64 "$system" > bootstrap-linker64
unzip -p runtime.apex apex_payload.img > runtime.img
unzip -lv runtime.apex | grep apex_payload.img
file runtime.img
debugfs -R 'ls -l /bin' runtime.img 2>/dev/null
debugfs -R 'ls -l /lib64/bionic' runtime.img 2>/dev/null
readelf -l servicemanager | grep interpreter
readelf -d servicemanager | grep NEEDED
printf 'Inspected files: %s\n' "$work_dir"
