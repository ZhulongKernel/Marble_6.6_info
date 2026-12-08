set -e
rsync -a --delete --exclude target <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-sparse-20261117/ <WSL_HOME>/skyward-src/
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH=$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
cd <WSL_HOME>/skyward-src
cargo build --release -p skyward 2>&1 | tail -20