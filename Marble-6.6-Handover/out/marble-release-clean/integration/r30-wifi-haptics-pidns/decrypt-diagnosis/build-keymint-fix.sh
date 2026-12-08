#!/usr/bin/env bash
set -euo pipefail

base=<WSL_HOME>/marble-release-clean
baseline="$base/recovery-data-webkit-20261121"
cache="$base/recovery-r22"
out=$(cd "$(dirname "$0")" && pwd -P)
work=$(mktemp -d "$base/r30-keymint-build.XXXXXXXX")
printf '%s\n' "$work" > "$out/keymint-build-path.txt"
printf '%s  %s\n' 15da02545dc367a356c66c2b24a159d147084ff1620156ea8042a58a4c62199d "$baseline/recovery" | sha256sum -c
cp -a --reflink=auto "$baseline/source" "$work/source"
mkdir "$work/tmp"

export TMPDIR="$work/tmp"
export CARGO_HOME="$cache/cargo" CARGO_TARGET_DIR="$cache/target"
export RUSTUP_HOME=<WSL_HOME>/.rustup CARGO_INCREMENTAL=0 CARGO_BUILD_JOBS=5 CARGO_NET_OFFLINE=true
export PATH="<WSL_HOME>/skyward-cargo/bin:$RUSTUP_HOME/toolchains/1.100.0-x86_64-unknown-linux-gnu/bin:/usr/bin:/bin"
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
export ANDROID_NDK_HOME="$NDK_HOME"
export RUSTFLAGS="--remap-path-prefix=<WSL_HOME>=/build --remap-path-prefix=$RUSTUP_HOME=/src/rustup --remap-path-prefix=$cache=/build/work --remap-path-prefix=$CARGO_HOME=/src/cargo --remap-path-prefix=$work=/build/keymint --remap-path-prefix=$work/source=/src/skyward --remap-path-prefix=/mnt/c/Users=/build/users"

cd "$work/source"
patch --fuzz=0 -p1 < "$out/keymint-loader.patch"
cargo test --workspace --release --locked --offline > "$out/keymint-tests.log" 2>&1 &
tests=$!
cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward > "$out/keymint-build.log" 2>&1
cp "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" "$work/recovery"
wait "$tests"
sha256sum "$work/recovery"
