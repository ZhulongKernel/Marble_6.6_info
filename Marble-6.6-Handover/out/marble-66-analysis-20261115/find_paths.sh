set -e
cd <WSL_HOME>/skyward-src
grep -rn '/skyward/' crates/ --include=*.rs | grep -vE '^crates/skyward-sys/src/lib.rs:1[89]' | head -20