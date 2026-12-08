#!/bin/bash
# Offline independent build of the r21 Rust source actually used by r22.
set -eu -o pipefail
D=$(cd "$(dirname "$0")" && pwd -P); H=<WSL_HOME>; W=$H/marble-release-clean/recovery-r22; A=$D/../../marble-66-analysis-20261115; B=$A/skyward-marble-20261117/build
mode=${1:-build}
case "$mode" in build|test) ;; *) exit 2;; esac
export TMPDIR=$W/tmp CARGO_HOME=$W/cargo CARGO_TARGET_DIR=$W/target RUSTUP_HOME=$H/.rustup GIT_OPTIONAL_LOCKS=0 CARGO_INCREMENTAL=0 CARGO_BUILD_JOBS=5 CARGO_NET_OFFLINE=true
export PATH="$H/skyward-cargo/bin:$RUSTUP_HOME/toolchains/1.100.0-x86_64-unknown-linux-gnu/bin:/usr/bin:/bin" NDK_HOME=$H/ndk-r29/android-ndk-r29
export ANDROID_NDK_HOME=$NDK_HOME
flags="--remap-path-prefix=$H=/build --remap-path-prefix=$RUSTUP_HOME=/src/rustup --remap-path-prefix=$W=/build/work --remap-path-prefix=$CARGO_HOME=/src/cargo --remap-path-prefix=$W/source-r14=/src/skyward --remap-path-prefix=$W/source-r21=/src/skyward --remap-path-prefix=/mnt/c/Users=/build/users"
if [[ $mode = build ]]; then
 [[ ! -e $W && ! -e $D/components ]] || exit 2
 mkdir -p "$W/tmp" "$W/cargo" "$W/source-r21" "$W/source-r14" "$D/components"
 for rev in r21 r14; do
  src=$H/skyward-src; if [[ $rev = r21 ]]; then read -r job < "$B/marble-logs-r21/wsl-job.txt"; src=$job/source; fi
  [[ $(git -C "$src" rev-parse HEAD) == c5e09f6eb644e75e051b309f98d6745ccbc97d81 ]]
  (cd "$src" && tar --exclude=.git -cf - .) | (cd "$W/source-$rev" && tar -xf -)
 done
 cp -a "$H/skyward-cargo/registry" "$CARGO_HOME/"
 cd "$W/source-r14"
 RUSTFLAGS="$flags -C target-feature=+crt-static" cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward-system-init > "$D/system-init-build.log" 2>&1
 cp "$CARGO_TARGET_DIR/aarch64-linux-android/release/system-init" "$D/components/system-init"
 cd "$W/source-r21"
 RUSTFLAGS="$flags" cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward > "$D/recovery-build.log" 2>&1
 cp "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" "$D/components/recovery"
fi
cd "$W/source-r21"
test_log=$(mktemp "$D/tests.XXXXXX")
RUSTFLAGS="$flags" cargo test --workspace --release --locked --offline > "$test_log" 2>&1
mv "$test_log" "$D/tests.log"
python3 -c 'import sys,re; from pathlib import Path; m=re.findall(r"^test result: ok\. (\d+) passed; (\d+) failed; (\d+) ignored;",Path(sys.argv[1]).read_text(),re.M);s=tuple(sum(int(x[i]) for x in m) for i in range(3));print(s);assert s[0]>=881 and s[1:]==(0,0)' "$D/tests.log"
