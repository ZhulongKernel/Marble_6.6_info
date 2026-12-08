set -e
cd <WSL_HOME>/skyward-src
echo "=== mount.rs PARK ==="
grep -n 'PARK' crates/skyward-block/src/mount.rs | head -5
echo "=== settings.rs ==="
grep -n 'FOLDER\|FILE\|WRITING\|/metadata' crates/skyward/src/settings.rs | head -10