#!/usr/bin/env bash
set -euo pipefail
work=<WSL_HOME>/marble-release-clean/os2-source-check
mkdir -p "$work"
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export RUSTUP_HOME=<WSL_HOME>/.rustup
export PATH="$RUSTUP_HOME/toolchains/1.100.0-x86_64-unknown-linux-gnu/bin:/usr/bin:/bin"
export CARGO_TARGET_DIR="$work/target"
crate=("$CARGO_HOME"/registry/src/*/unpayload-0.1.2/Cargo.toml)
test "${#crate[@]}" = 1
cargo build --manifest-path "${crate[0]}" --offline --locked --release --bin unpayload -j 5
install -m 755 "$CARGO_TARGET_DIR/release/unpayload" "$work/unpayload"
"$work/unpayload" --version
