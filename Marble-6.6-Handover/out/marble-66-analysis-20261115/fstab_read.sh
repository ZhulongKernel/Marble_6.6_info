set -e
cd <WSL_HOME>/skyward-src
sed -n "1,80p" crates/skyward-block/src/fstab.rs