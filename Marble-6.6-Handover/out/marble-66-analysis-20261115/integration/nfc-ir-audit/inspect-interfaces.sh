#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ir-audit
C=<WSL_HOME>/marble66-object-cache/kernel.git
H=225ffe72c6f3d2a285bb682b33157d9b85daf52b
export GIT_NO_LAZY_FETCH=1
git --git-dir="$C" cat-file -p 33281f2369ca5e887c674357f7ad3c55c2c61622 > "$O/new-ir-spi.c"
git --git-dir="$C" show "$H:drivers/media/rc/lirc_dev.c" > "$O/new-lirc_dev.c"
# Header was saved from the fixed raw source because this blob is absent in cache.
test "$(git hash-object "$O/new-lirc.h")" = 8d7ca7c6af42e955577894ac385187869bc94046
cp -r <WSL_HOME>/marble66-build-sources-20261115/modules/nxp/opensource/driver/include "$O/new-nfc-include"
llvm-readelf-21 --dyn-syms --wide "$O/stock/lib64/nfc_nci.nqx.default.hw.v1.so" > "$O/stock-nfc-symbols.txt"
llvm-objdump-21 -d --disassemble-symbols=_ZN16NfccI2cTransport5ResetEPvl "$O/stock/lib64/nfc_nci.nqx.default.hw.v1.so" > "$O/stock-nfc-reset.asm"
llvm-objdump-21 -d "$O/stock/lib64/nfc_nci.nqx.default.hw.v1.so" > "$O/stock-nfc.asm"
