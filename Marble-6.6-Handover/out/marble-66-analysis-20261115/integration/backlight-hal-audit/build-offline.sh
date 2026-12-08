#!/bin/bash
set -euo pipefail
cd <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/backlight-hal-audit
clang --target=aarch64-linux-android35 -O2 -fPIC -shared -nostdlib -flto -fuse-ld=lld -fsanitize=cfi-icall -fsanitize-cfi-cross-dso -fsanitize-trap=cfi-icall -fvisibility=default -mbranch-protection=standard -Wl,-soname,libmb_blfix.so -Wl,--build-id=sha1 -Wl,-z,relro,-z,now,-z,noexecstack,-z,nodelete -Wl,--pack-dyn-relocs=none -Wl,--no-as-needed /mnt/marble-vendor-candidate/lib64/libhidltransport.so /mnt/marble-vendor-candidate/lib64/libsdmutils.so backlight_compat.c -o libmb_blfix.so
clang --target=aarch64-linux-gnu --gcc-toolchain=/usr -O2 -rdynamic -fuse-ld=lld native_harness.c -ldl -o native_harness
