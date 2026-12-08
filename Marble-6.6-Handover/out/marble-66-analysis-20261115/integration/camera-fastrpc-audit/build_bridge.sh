#!/bin/bash
set -euo pipefail
cd <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit
cc -O2 -Wall -Wextra -Werror rpc_heap_bridge.c test_rpc_heap_bridge.c -o test_rpc_heap_bridge
./test_rpc_heap_bridge | tee bridge-host-test.log
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -shared -fPIC -O2 -Wall -Wextra -Werror \
 -Wl,-soname,libmrpc_heap.so -Wl,--version-script=bridge.map -Wl,-z,relro,-z,now,-z,noexecstack,-z,max-page-size=16384 \
 -Wl,--no-as-needed -L/var/tmp/marble-rpc-loader/namespaces/system -lc \
 -L/var/tmp/marble-rpc-loader/namespaces/vndk -ldmabufheap \
 -Wl,--no-undefined -o libmrpc_heap.so rpc_heap_bridge.c
llvm-readelf-21 -h -l -d -s libmrpc_heap.so > bridge-elf.txt
