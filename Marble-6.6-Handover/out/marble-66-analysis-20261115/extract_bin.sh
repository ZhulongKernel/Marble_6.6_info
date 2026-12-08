set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
"$T/release/skyward-pack" cat "$D" system/bin/recovery 2>/dev/null > <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-smoke-test.bin
ls -l <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-smoke-test.bin