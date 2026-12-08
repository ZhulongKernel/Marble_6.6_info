#!/usr/bin/env bash
set -euo pipefail
work=<WSL_HOME>/marble-release-clean/os2-source-check
tool="$work/target/release/unpayload"
read -r ota
ota=${ota%$'\r'}
case "$ota" in
    https://ultimateota.d.miui.com/OS2.0.215.0.VMRCNXM/marble-ota_full-OS2.0.215.0.VMRCNXM-user-15.0-d937d7f146.zip\?*) ;;
    *) exit 2 ;;
esac
case ${1:?} in
    list) "$tool" "$ota" --list --json > "$(dirname "$0")/os2-ota-manifest.json" ;;
    extract)
        mkdir -p "$work/images"
        exec "$tool" "$ota" --jobs 10 --quiet --json -p "${2:?}" -o "$work/images"
        ;;
    *) exit 2 ;;
esac
