set -euo pipefail
project=<WORKSPACE_ROOT>
published="$project/out/marble-release-clean/integration/sleep-diag/ufs-resume-candidate-20261121"
home_build=<WSL_HOME>/marble-release-clean
base="$home_build/kernel/rootless-cold01"
toolchain=<WSL_HOME>/marble66-toolchain-r510928/bin
export PATH="$toolchain:$PATH"
work=$(mktemp -d "$home_build/ufs-resume.XXXXXX")
printf '%s\n' "$work" > "$published/wsl-build-path.txt"
mkdir "$work/pm-stock" "$work/pm-level2"
python3 "$published/prepare.py" "$base/src" "$work/pm-stock" "$published"
git -C "$base/src" apply --check "$published/ufs-resume.patch"
# External Kbuild retains exports normally trimmed by the original in-tree build.
# Match the published ABI after verifying both symbols were absent in r28's Module.symvers.
for sym in of_qcom_ice_get qcom_ice_hwkm_supported; do
  if awk -v symbol="$sym" '$2 == symbol { found=1 } END {exit !found}' "$base/out/Module.symvers"; then
    printf 'Expected trimmed symbol: %s\n' "$sym" >&2
    exit 1
  fi
  test "$(grep -cxF "EXPORT_SYMBOL_GPL($sym);" "$work/pm-stock/ice.c")" = 1
  sed -i "/^EXPORT_SYMBOL_GPL($sym);$/d" "$work/pm-stock/ice.c"
done
cp "$work/pm-stock/"*.c "$work/pm-level2/"
for variant in pm-stock pm-level2; do
  build="$work/$variant"
  cp "$base/src"/drivers/ufs/host/{ufs-qcom.h,ufs-qcom-trace.h,ufshcd-pltfrm.h} "$build/"
  cat > "$build/Makefile" <<'EOF'
obj-m := ufs-qcom.o qcom_ice.o
qcom_ice-y := ice.o
CFLAGS_ufs-qcom.o += -I$(src)
EOF
  flags="-ffile-prefix-map=$work=/usr/src/marble-ufs -fdebug-prefix-map=$base=/usr/src/marble -fdebug-compilation-dir=/usr/src/marble-ufs"
  if [ "$variant" = pm-level2 ]; then flags="$flags -DMARBLE_UFS_SPM_LEVEL2"; fi
  make -C "$base/src" O="$base/out" M="$build" ARCH=arm64 LLVM=1 LLVM_IAS=1 KCFLAGS="$flags" -j4 modules 2>&1 | tee "$published/$variant-build.log"
  for mod in ufs-qcom qcom_ice; do
    dst="$published/$variant/$mod.ko"
    mkdir -p "$published/$variant"
    llvm-strip --strip-debug -o "$build/$mod.stripped.ko" "$build/$mod.ko"
    "$base/out/scripts/sign-file" sha1 "$base/out/certs/signing_key.pem" "$base/out/certs/signing_key.x509" "$build/$mod.stripped.ko"
    cp "$build/$mod.stripped.ko" "$dst"
  done
done
# Keep exactly the same ICE binary in both suspend-policy test arms.
cp "$published/pm-stock/qcom_ice.ko" "$published/pm-level2/qcom_ice.ko"
sha256sum "$published"/pm-*/*.ko | sed "s|$published/||" | tee "$published/SHA256SUMS"

