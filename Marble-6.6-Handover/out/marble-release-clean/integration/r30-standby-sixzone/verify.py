"""Verify the Marble StandbyFeature and Sixzone fixes without a device."""

import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import zipfile

from importlib import import_module


HERE = Path(__file__).resolve().parent
KERNEL = Path("<WSL_HOME>/marble-release-clean/kernel")
ROOTLESS = KERNEL / "rootless-cold01"
DISPLAY = ROOTLESS / "modules/qcom/opensource/display-als"


def run(*args):
    return subprocess.check_output(args, stderr=subprocess.PIPE)


def unique_match(pattern, source):
    (match,) = re.findall(pattern, source, re.M | re.S)
    return match


def check_layout(work):
    uapi = (DISPLAY / "include/uapi/display/drm/msm_drm_pp.h").read_text()
    catalog = (DISPLAY / "msm/sde/sde_hw_catalog.h").read_text()
    patch = (HERE / "sixzone-v17.patch").read_text()
    added = "\n".join(line[1:] for line in patch.splitlines() if line.startswith("+"))
    definitions = [
        unique_match(r"^#define SIXZONE_LUT_SIZE [0-9]+$", uapi),
        unique_match(r"^struct drm_msm_sixzone_curve \{.*?^\};", uapi),
        unique_match(r"^struct drm_msm_sixzone \{.*?^\};", uapi),
        unique_match(r"^#define SDE_COLOR_PROCESS_VER\(.*?\n[^\n]+", catalog),
        unique_match(r"^#define SDE_SIXZONE_V17_BLOB_SIZE .*?^\}", added),
    ]
    source = work / "sixzone.c"
    source.write_text("""
#include <assert.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
typedef uint64_t __u64;
typedef uint32_t __u32, u32;
#define ALIGN(value, alignment) (((value) + (alignment) - 1) & ~((alignment) - 1))
#define static_assert _Static_assert
""" + "\n".join(definitions) + """
int main(void)
{
    static_assert(offsetof(struct drm_msm_sixzone, curve) == 28);
    static_assert(offsetof(struct drm_msm_sixzone, sat_adjust_p0) == 3100);
    const u32 versions[] = {SDE_COLOR_PROCESS_VER(1, 6),
        SDE_COLOR_PROCESS_VER(1, 7), SDE_COLOR_PROCESS_VER(2, 0)};
    const size_t lengths[] = {0, 3100, 3103, 3104, 3105, 4647, 4648, 4649};
    for (size_t v = 0; v < sizeof(versions) / sizeof(*versions); ++v) {
        for (size_t l = 0; l < sizeof(lengths) / sizeof(*lengths); ++l) {
            bool expected = lengths[l] == 4648 || (v == 1 && lengths[l] == 3104);
            assert(sde_sixzone_blob_len_valid(versions[v], lengths[l]) == expected);
        }
    }
}
""")
    run("cc", "-std=gnu11", "-Wall", "-Wextra", "-Werror", source, "-o", work / "sixzone")
    run(work / "sixzone")
    return {"tested_combinations": 24, "legacy_size": 3104, "current_size": 4648}


def check_standby():
    prepare = import_module("prepare-standby-config").prepare
    original = (HERE / "StandbyFeature.original.xml").read_bytes()
    candidate = (HERE / "StandbyFeature.xml").read_bytes()
    assert prepare(original) == candidate == prepare(candidate)
    differences = [(before, after) for before, after in zip(original, candidate) if before != after]
    assert len(original) == len(candidate)
    assert sorted(differences) == [(ord("3"), ord("2")), (ord("5"), ord("2"))]
    invalid = [
        original.replace(b"<DefaultLevel>3", b"<DefaultLevel>6"),
        original.replace(b"<PowersaveLevel>5", b"<DefaultLevel>3</DefaultLevel><PowersaveLevel>5"),
        original.replace(b"1d84000.ufshc", b"ffffffff.ufshc"),
    ]
    for data in invalid:
        try:
            prepare(data)
        except ValueError:
            continue
        raise AssertionError("Accepted an ambiguous or unknown UFS configuration")
    return {"byte_changes": len(differences), "idempotent": True, "invalid_cases_rejected": len(invalid)}


def check_module(package, work):
    sys.path.insert(0, str(HERE.parents[1] / "kernel"))
    from verify_drivers import (
        LOCAL_PATH, certificate_in_vmlinux, exp, meta, module_exports,
        split_signature, unpack_sections, verify_module, versions,
    )
    built = HERE / "msm_drm.ko"
    old = work / "msm_drm.ko"
    certificate = ROOTLESS / "out/certs/signing_key.x509"
    der = certificate.read_bytes()
    image_hashes = {}
    with zipfile.ZipFile(package) as release:
        for variant in ("rootless", "nova"):
            image = release.read(f"kernels/{variant}")
            assert image[56:60] == b"ARM\x64", f"Expected raw arm64 Image for {variant}"
            assert der in image, f"Signer certificate absent from packaged {variant}"
            image_hashes[variant] = hashlib.sha256(image).hexdigest()
        del image
        with zipfile.ZipFile(io.BytesIO(release.read("components.zip"))) as components:
            recipe = json.loads(components.read("recipe.json"))
            payload = recipe["filesystem"]["vendor_dlkm"]["lib/modules/msm_drm.ko"]["payload"]
            old.write_bytes(components.read(payload))
    original_sha = hashlib.sha256(old.read_bytes()).hexdigest()
    assert original_sha == "eb194a23816fe08ed74a62b9763260aac6085889d07b15daabe6b605bdccbf40"
    imports = versions(built)
    assert imports == versions(old), "Imported ABI changed"
    assert module_exports(built) == module_exports(old), "Exported ABI changed"
    fields = ("name", "depends", "softdep", "alias", "firmware", "parm", "license", "vermagic")
    for field in fields:
        assert meta(built, field) == meta(old, field), field
    strong = {
        fields[-1] for line in run("llvm-nm", "--undefined-only", built).decode().splitlines()
        if len(fields := line.split()) >= 2 and fields[-2] == "U"
    }
    assert not strong - imports.keys(), "Unversioned strong imports"
    sidecars = json.loads((ROOTLESS / "driver-build-map.json").read_text())["symvers"]
    sidecars = [ROOTLESS / relative for relative in sidecars if relative != "out/Module.symvers"]
    for variant in ("rootless", "nova"):
        out = KERNEL / f"{variant}-cold01/out"
        assert (out / "certs/signing_key.x509").read_bytes() == certificate.read_bytes()
        certificate_in_vmlinux(out / "vmlinux", certificate)
        providers = exp([out / "Module.symvers", *sidecars])
        assert all(providers.get(symbol, (None,))[0] == crc for symbol, crc in imports.items()), variant
    cfi = verify_module(built)
    body, signature = split_signature(built.read_bytes())
    assert signature and not LOCAL_PATH.search(body)
    for name, data in unpack_sections(body):
        assert not LOCAL_PATH.search(data), name
    pem = work / "certificate.pem"
    pem.write_bytes(run("openssl", "x509", "-in", certificate, "-inform", "DER", "-outform", "PEM"))
    (work / "body").write_bytes(body)
    (work / "signature").write_bytes(signature)
    run("openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", work / "signature",
        "-content", work / "body", "-certfile", pem, "-nointern", "-noverify", "-out", os.devnull)
    return {
        "baseline_sha256": original_sha,
        "candidate_sha256": hashlib.sha256(built.read_bytes()).hexdigest(),
        "imports_verified": len(imports),
        "strong_imports_verified": len(strong),
        "kcfi_functions": cfi["typed_functions"],
        "verified_against": ["rootless-cold01", "nova-cold01"],
        "packaged_kernels_containing_signer": image_hashes,
        "signer_verified": True,
    }


def main():
    assert __debug__
    toolchain = "<WSL_HOME>/marble66-toolchain-r510928/bin"
    os.environ["PATH"] = toolchain + os.pathsep + os.environ["PATH"]
    with tempfile.TemporaryDirectory(prefix="marble-sixzone-") as temporary:
        work = Path(temporary)
        report = {"standby": check_standby(), "sixzone": check_layout(work)}
        if len(sys.argv) > 1:
            report["module"] = check_module(Path(sys.argv[1]), work)
        print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
