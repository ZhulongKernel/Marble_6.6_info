#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
audit=/tmp/marble-root-support-audit-20261115
mkdir -p "$audit"
cp -a "$here/kernel-audit-subset/." "$audit/"
python3 - "$here/kernel-audit-subset-verification.json" "$audit" <<'PY'
import json,os,pathlib,sys
for item in json.load(open(sys.argv[1]))['files']:
    os.chmod(pathlib.Path(sys.argv[2])/item['path'],int(item['mode'],8)&0o777)
PY
cd "$audit"
git apply --check --verbose "$here/susfs4ksu/kernel_patches/50_add_susfs_in_gki-android15-6.6.patch" 2>&1 | tee "$here/susfs-patch-fit.log"
git apply "$here/susfs4ksu/kernel_patches/50_add_susfs_in_gki-android15-6.6.patch"
