set -e
find <WSL_HOME>/skyward-cargo/registry/src -name "raw_stream.rs" 2>/dev/null | head -3
D=$(find <WSL_HOME>/skyward-cargo/registry/src -type d -name "evdev-*" 2>/dev/null | head -1)
echo "evdev dir: $D"
ls $D/src/ 2>/dev/null
grep -n "fn enumerate" -A 20 $D/src/raw_stream.rs 2>/dev/null | head -25