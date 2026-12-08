#!/bin/bash
set -euo pipefail
cd <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit
llvm-objdump-21 -d stock-libcdsprpc.so > stock-libcdsprpc.asm
llvm-readelf-21 --dyn-syms stock-libcdsprpc.so > stock-libcdsprpc.symbols
llvm-readelf-21 --notes stock-libcdsprpc.so > stock-libcdsprpc.notes
