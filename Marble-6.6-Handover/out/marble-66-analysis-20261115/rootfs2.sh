set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== init.rc: / remount or writable setup? ==="
"$T/release/skyward-pack" cat "$D" system/etc/init/hw/init.rc 2>/dev/null | sed -n '30,60p'