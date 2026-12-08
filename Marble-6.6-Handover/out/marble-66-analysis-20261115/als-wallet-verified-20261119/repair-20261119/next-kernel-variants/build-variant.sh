#!/usr/bin/env bash
set -euo pipefail
variant=$1
archive=$2
release=${3:-}
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
base=<WSL_HOME>/marble-repair-xFkjqa
llvm=<WSL_HOME>/marble66-toolchain-r510928/bin
test "$variant" = rootless || test "$variant" = nova
test -z "$release" || test "$release" = marble-r1
job=$(mktemp -d "<WSL_HOME>/marble-$variant.XXXXXX")
test "$(findmnt -T "$job" -no FSTYPE)" = ext4
printf '%s\n' "$job" >"$archive/$variant-wsl-path.txt"
src=$job/src
out=$job/out
cp -a --reflink=auto "$base/src" "$src"
install -m 700 -d "$out" "$out/certs"
cp "$base/out/.config" "$out/.config"
cp -p "$base/out/certs/x509.genkey" "$base/out/certs/.signing_key.pem.cmd" "$out/certs/"
install -m 600 "$base/out/certs/signing_key.pem" "$out/certs/signing_key.pem"
cfg="$src/scripts/config"
if test "$variant" = nova; then
  nova=$(cat "$script_dir/nova-source-path.txt")/nova
  if ! test "$script_dir" -ef "$archive"; then
    cp "$script_dir/nova-source-path.txt" "$archive/"
  fi
  git -C "$nova" rev-parse HEAD >"$archive/nova-revision.txt"
  test "$(git -C "$nova" rev-parse HEAD)" = 1439545f12bffe0263690ba862139b70ee5f20cf
  test -L "$src/drivers/kernelsu"
  unlink "$src/drivers/kernelsu"
  mkdir "$src/Nova"
  cp -a "$nova/kernel" "$nova/uapi" "$nova/.git" "$src/Nova/"
  ln -s ../Nova/kernel "$src/drivers/kernelsu"
  python3 "$script_dir/prepare-nova-maintenance.py" "$src" "$src/Nova/kernel"
  git -C "$src/Nova" diff -- kernel >"$archive/nova-maintenance-source.patch"
  "$cfg" --file "$out/.config" --enable KSU --disable KSU_MANUAL_SU --disable KPM
else
  "$cfg" --file "$out/.config" --disable KSU
fi
"$cfg" --file "$out/.config" --disable KSU_SUSFS --disable KSU_FEATURE_ADBROOT --disable KSU_KPM --disable KPM --disable KSU_DEBUG
export PATH="$llvm:$PATH"
export KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=marble KBUILD_BUILD_VERSION=3
export KCFLAGS="${KCFLAGS:+$KCFLAGS }-ffile-prefix-map=$src=/src/kernel -ffile-prefix-map=$out=/build/kernel -ffile-prefix-map=$HOME=/build"
export KAFLAGS="${KAFLAGS:+$KAFLAGS }-ffile-prefix-map=$src=/src/kernel -ffile-prefix-map=$out=/build/kernel -ffile-prefix-map=$HOME=/build"
args=(-C "$src" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 CC="$llvm/clang" LD="$llvm/ld.lld")
expected_release=$(cat "$base/out/include/config/kernel.release")
if test -n "$release"; then
  "$cfg" --file "$out/.config" --set-str LOCALVERSION "-4k-$release" --disable LOCALVERSION_AUTO
  args+=(LOCALVERSION=)
  expected_release=6.6.144-4k-$release
  git -C "$src" rev-parse HEAD >"$archive/$variant-kernel-source-revision.txt"
fi
make "${args[@]}" olddefconfig
if test "$variant" = nova; then
  grep -qx 'CONFIG_KSU=y' "$out/.config"
  grep -qx '# CONFIG_KSU_MANUAL_SU is not set' "$out/.config"
else
  grep -qx '# CONFIG_KSU is not set' "$out/.config"
fi
if grep -E '^CONFIG_(KSU_SUSFS|KSU_KPM|KPM)=' "$out/.config"; then exit 9; fi
cp "$out/.config" "$archive/$variant.config"
make "${args[@]}" -j7 Image modules
cmp "$base/out/certs/signing_key.x509" "$out/certs/signing_key.x509"
printf '%s\n' "$expected_release" | diff -u - "$out/include/config/kernel.release"
cp "$out/arch/arm64/boot/Image" "$archive/Image-$variant-OFFLINE"
readelf -n "$out/vmlinux" | grep -i 'Build ID' | tee "$archive/$variant-build-id.txt"
sha256sum "$archive/Image-$variant-OFFLINE" | tee "$archive/$variant-image.sha256"

