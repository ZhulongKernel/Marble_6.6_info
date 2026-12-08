set -e
cd <WSL_HOME>/skyward-src
grep -rn 'FILES\b' crates/skyward-block/src/fstab.rs | head -10
echo "=== tests referencing FILES? ==="
grep -rn 'fstab::FILES\|FILES' crates/ --include=*.rs | grep -v fstab.rs | head -5