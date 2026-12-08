#!/bin/sh
set -eu
cd "$(dirname "$0")"
cc -Wall -Wextra -Werror -O2 test_touch_shim.c -o test_touch_shim
./test_touch_shim
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -shared -fPIC -O2 -Wall -Wextra -Werror -Wl,-soname,libmarble_touch_compat.so -Wl,--version-script=touch-shim.map -Wl,-z,relro,-z,now,-z,noexecstack,-z,max-page-size=16384 -o libmarble_touch_compat.so touch_ioctl_shim.c
llvm-readelf -h -d -s libmarble_touch_compat.so > touch-shim-elf.txt
sha256sum libmarble_touch_compat.so > touch-shim-sha256.txt
