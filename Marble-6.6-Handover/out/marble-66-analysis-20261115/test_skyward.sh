#!/usr/bin/env bash
# Run the whole Rust workspace's tests, inside WSL.
#
#   wsl.exe -d Ubuntu-26.04 -- bash test_skyward.sh
set -euo pipefail

export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH="$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH"
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target

WORK=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115

# The workspace copy is where the configuration and tests are edited; the WSL
# tree is what compiles. Keep them in step, but never copy a target folder.
rsync -a --delete --exclude target "$WORK/skyward-sparse-20261117/" <WSL_HOME>/skyward-src/
cd <WSL_HOME>/skyward-src

cargo test --workspace --release 2>&1 | tee /tmp/ws_test.log | tail -5

echo "=== totals ==="
grep -oE '[0-9]+ passed' /tmp/ws_test.log | awk '{s+=$1} END {print "passed:", s}'
grep -oE '[0-9]+ failed' /tmp/ws_test.log | awk '{s+=$1} END {print "failed:", s}'
if grep -q 'FAILED' /tmp/ws_test.log; then
    echo "!!! there are failures, see /tmp/ws_test.log"
    exit 1
fi
echo "no failures"
