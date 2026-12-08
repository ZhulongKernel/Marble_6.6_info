set -e
T=<WSL_HOME>/skyward-target
stat -c '%y %n' $T/aarch64-linux-android/release/skyward
sha256sum $T/aarch64-linux-android/release/skyward
echo "=== the packed image's recovery binary ==="
export PATH=<WSL_HOME>/.cargo/bin:$PATH
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
$T/release/skyward-pack cat "$D" system/bin/recovery 2>/dev/null | sha256sum