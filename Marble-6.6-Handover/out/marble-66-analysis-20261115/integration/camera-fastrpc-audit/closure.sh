#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
for M in stock pixel system system-ext runtime vndk; do mkdir -p "/mnt/marble-rpc-$M"; done
cleanup() { for M in runtime vndk system-ext system pixel stock; do umount "/mnt/marble-rpc-$M" 2>/dev/null || :; done; }
trap cleanup EXIT
mount -o loop,ro "$R/candidate-v7-module-loader/vendor.img" /mnt/marble-rpc-stock
mount -o loop,ro "$R/pixel/vendor.img" /mnt/marble-rpc-pixel
mount -o loop,ro "$R/candidate-v7-module-loader/system.img" /mnt/marble-rpc-system
mount -o loop,ro "$R/candidate-v7-module-loader/system_ext.img" /mnt/marble-rpc-system-ext
mkdir -p /var/tmp/marble-rpc-loader
python3 - <<'PY'
import zipfile,pathlib
for name,src in [('runtime','/mnt/marble-rpc-system/system/apex/com.android.runtime.apex'),('vndk','/mnt/marble-rpc-system-ext/apex/com.android.vndk.v32.apex')]:
 with zipfile.ZipFile(src) as z:pathlib.Path('/var/tmp/marble-rpc-loader/'+name+'.img').write_bytes(z.read('apex_payload.img'))
PY
mount -o loop,ro /var/tmp/marble-rpc-loader/runtime.img /mnt/marble-rpc-runtime
mount -o loop,ro /var/tmp/marble-rpc-loader/vndk.img /mnt/marble-rpc-vndk
python3 "$R/integration/camera-fastrpc-audit/closure.py"
python3 "$R/integration/camera-fastrpc-audit/namespace-closure.py"
cp /mnt/marble-rpc-vndk/lib64/android.hardware.common-V2-ndk_platform.so "$R/integration/camera-fastrpc-audit/stock-vndk32-common-V2.so"
python3 "$R/integration/camera-fastrpc-audit/consumer-inventory.py"
