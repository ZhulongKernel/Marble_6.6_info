#!/bin/sh
set -eu
cd "$(dirname "$0")"
sh build_touch_shim.sh
cp touchfeature-hal touchfeature-hal.compat
elf-tools/usr/bin/patchelf --add-needed libmarble_touch_compat.so touchfeature-hal.compat
python3 add_dynamic_relro.py touchfeature-hal.compat touchfeature-hal.compat-relro
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -fPIE -pie -O2 -DVERIFY_RELRO -Wl,--export-dynamic '-Wl,-rpath,$ORIGIN' -o android_relro_probe android_shim_probe.c -L. -lmarble_touch_compat
cp android_relro_probe android_relro_probe.moved
elf-tools/usr/bin/patchelf --add-needed libmarble_touch_compat.so android_relro_probe.moved
python3 add_dynamic_relro.py android_relro_probe.moved android_relro_probe.protected
python3 run_loader_tests.py
python3 verify_hal_artifacts.py
llvm-readelf -l -d -V touchfeature-hal.compat-relro > touchservice-relro-elf.txt
