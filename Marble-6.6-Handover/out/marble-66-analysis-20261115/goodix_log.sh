set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== our diag log: did ueventd run / were input nodes seen? ==="
grep -n "device nodes" <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/recovery-diag-20261117.log | head -5
echo ""
echo "=== does the log mention goodix binding? ==="
grep -niE "goodix|touch|xm_touch" <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/recovery-diag-20261117.log | head -10