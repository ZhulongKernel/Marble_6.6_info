#!/usr/bin/env bash
# Run with WSL bash, from this directory in the Windows project copy. Creates no image.
set -euo pipefail
export LC_ALL=C
out=$(cd "$(dirname "$0")" && pwd -P)
orig=<WSL_HOME>
run=$orig/marble-release-clean/recovery/build-01
store=$out/components
[[ ! -e $run && ! -e $store ]] || { echo 'Refusing to overwrite an existing run'; exit 2; }
mkdir -p "$run" "$store"
export HOME=$run/home TMPDIR=$run/tmp CARGO_HOME=$run/cargo CARGO_TARGET_DIR=$run/target RUSTUP_HOME=$orig/.rustup
mkdir -p "$HOME" "$TMPDIR" "$run/source-r14" "$run/source-r20" "$CARGO_HOME"
export PATH="$orig/skyward-cargo/bin:$RUSTUP_HOME/toolchains/1.100.0-x86_64-unknown-linux-gnu/bin:/usr/bin:/bin"
export NDK_HOME=$orig/ndk-r29/android-ndk-r29 ANDROID_NDK_HOME=$orig/ndk-r29/android-ndk-r29
export CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=4 CARGO_INCREMENTAL=0
export GIT_OPTIONAL_LOCKS=0
for rev in r14 r20; do
  src=$orig/skyward-src; [[ $rev == r14 ]] || src=$orig/marble-skyward-r20.eZck8i/source
  [[ $(git -C "$src" rev-parse HEAD) == c5e09f6eb644e75e051b309f98d6745ccbc97d81 ]]
  (cd "$src"; tar --exclude=.git -cf - .) | (cd "$run/source-$rev"; tar -xf -)
  (cd "$src"; git rev-parse HEAD; git remote get-url origin) > "$out/$rev-origin.txt"
  (cd "$run/source-$rev"; python3 -c 'from pathlib import Path; import hashlib; root=Path("."); paths=sorted(p for p in root.rglob("*") if p.is_file()); print("\n".join(hashlib.sha256(p.read_bytes()).hexdigest()+"  "+p.as_posix() for p in paths))') > "$out/$rev-source-sha256.txt"
done
cp -a "$orig/skyward-cargo/registry" "$CARGO_HOME/"
{
 rustc -Vv; cargo -V; cargo ndk --version; "$NDK_HOME/toolchains/llvm/prebuilt/linux-x86_64/bin/clang" --version; uname -m
} > "$out/toolchain.txt"
flags="--remap-path-prefix=$orig=/build --remap-path-prefix=$RUSTUP_HOME=/src/rustup --remap-path-prefix=$CARGO_HOME=/src/cargo --remap-path-prefix=$run=/build/work --remap-path-prefix=$run/source-r14=/src/skyward --remap-path-prefix=$run/source-r20=/src/skyward --remap-path-prefix=$run/cargo=/src/cargo --remap-path-prefix=/mnt/c/Users=/build/users"
# Cargo.lock offline, project release, API 30, original static/dynamic distinction.
cd "$run/source-r14"
RUSTFLAGS="$flags -C target-feature=+crt-static" cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward-system-init > "$out/r14-release.log" 2>&1
cp -n "$CARGO_TARGET_DIR/aarch64-linux-android/release/system-init" "$store/system-init"
cd "$run/source-r20"
RUSTFLAGS="$flags" cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward > "$out/r20-release.log" 2>&1
cp -n "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" "$store/recovery"
RUSTFLAGS="$flags" cargo test --workspace --release --locked --offline > "$out/r20-tests.log" 2>&1
python3 - "$out/r20-tests.log" <<'PY'
import re,sys
from pathlib import Path
m=re.findall(r'^test result: .*?\. (\d+) passed; (\d+) failed;',Path(sys.argv[1]).read_text(),re.M)
a=sum(int(x) for x,y in m); b=sum(int(y) for x,y in m); print(f'{a} passed; {b} failed'); assert a>=881 and b==0
PY
(cd "$store"; sha256sum recovery system-init) > "$out/components.sha256"
