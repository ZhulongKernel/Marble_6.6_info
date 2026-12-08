set -e
echo "=== does the binary contain the diag strings? ==="
strings <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-smoke-test.bin | grep -iE 'skyward-diag|diagnostic log|metadata/ota' | head -10
echo ""
echo "=== metadata mount + ota path present? ==="
strings <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-smoke-test.bin | grep -E '/metadata' | head -10