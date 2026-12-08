set -e
cd <WSL_HOME>/skyward-src
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH=$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
cargo ndk -t arm64-v8a --platform 30 build --release -p skyward-sys 2>&1 | grep -A8 "error" | head -20