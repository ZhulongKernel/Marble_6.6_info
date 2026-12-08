set -e
cd <WSL_HOME>/skyward-src
grep -rn "the_logs_the_recovery_saves_are_in_its_own_folder" -A 20 crates/skyward/tests/run.rs 2>/dev/null | head -25