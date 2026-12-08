#!/bin/bash
set -e
cd <WSL_HOME>/skyward-src
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH="$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH"
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
cargo test --workspace 2>&1 | tail -30
