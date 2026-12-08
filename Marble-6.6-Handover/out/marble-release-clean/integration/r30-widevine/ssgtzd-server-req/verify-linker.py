"""Resolve the exact executable in Bionic without executing the service."""
from contextlib import ExitStack
from importlib.machinery import SourceFileLoader
from importlib.util import module_from_spec, spec_from_loader
import io
import json
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
spec = spec_from_loader("control", SourceFileLoader("control", str(HERE / "assemble-control.py")))
control = module_from_spec(spec)
spec.loader.exec_module(control)
IMAGE = control.ANALYSIS / "stock/vendor.img"
FIXTURE = Path("/var/tmp/marble-mink-probe/rootfs")
SYSROOT = control.ANALYSIS / "skyward-toolchain/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/sysroot"
PROBE = r"""
#include <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include <sys/auxv.h>
int main(int argc, char **argv) {
    if (argc != 2 || getauxval(AT_SECURE) != 1) return 2;
    void *lib = dlopen(argv[1], RTLD_NOW);
    if (!lib) { fprintf(stderr, "%s\n", dlerror()); return 3; }
    const char *symbols[] = {"TZCom_getClientEnvObject", "TZCom_getRootEnvObject"};
    for (unsigned i = 0; i < sizeof(symbols)/sizeof(*symbols); ++i) {
        void *sym = dlsym(lib, symbols[i]);
        Dl_info addr;
        if (!sym || !dladdr(sym, &addr) || strcmp(addr.dli_fname, argv[1])) return 4;
        printf("AT_SECURE=1 %s -> %s\n", symbols[i], addr.dli_fname);
    }
    return 0;
}
"""


def run(*args, timeout=20):
    return subprocess.check_output(args, text=True, stderr=subprocess.STDOUT, timeout=timeout)


with TemporaryDirectory(prefix="marble-ssgtzd-bionic-", dir="/var/tmp") as temp, ExitStack() as cleanup:
    work = Path(temp)
    root = work / "root"
    shutil.copytree(FIXTURE, root, symlinks=True)
    vendor = root / "vendor"
    for name in ("bin", "lib64"):
        (vendor / name).mkdir(parents=True, exist_ok=True)
    (root / "proc").mkdir(exist_ok=True)
    system_ext = control.ANALYSIS / "stock/system_ext.img"
    vndk = control.extract(system_ext, "apex/com.android.vndk.v32.apex")
    vndk_image = work / "vndk.img"
    with ZipFile(io.BytesIO(vndk)) as apex, apex.open("apex_payload.img") as source, \
            vndk_image.open("xb") as target:
        shutil.copyfileobj(source, target)
    vndk_root = root / "apex/com.android.vndk.v32"
    vndk_root.mkdir(parents=True, exist_ok=True)
    run("mount", "-t", "ext4", "-o", "loop,ro,noload", vndk_image, vndk_root)
    cleanup.callback(run, "umount", vndk_root)
    fixture_libs = {p.name for p in root.rglob("*.so") if p.is_file()}
    executable = vendor / "bin/ssgtzd"
    executable.write_bytes(control.extract(IMAGE, control.SERVICE))
    executable.chmod(0o755)
    with ZipFile(control.PACKAGE) as zip, ZipFile(zip.open("components.zip")) as components:
        manifest = json.loads(zip.read("widevine-vendor.json"))["ssgtzd"]
        native = components.read("files/" + manifest["provider"])
        patched = components.read("files/" + manifest["new"])
    (vendor / control.NATIVE_PATH).write_bytes(native)

    names = [*control.needed(executable), control.MINK_NATIVE]
    seen = set()
    while names:
        name = names.pop()
        if name in seen:
            continue
        seen.add(name)
        if not re.fullmatch(r"[\w.+@-]+\.so", name, re.ASCII):
            raise ValueError(f"Malformed library dependency: {name}")
        lib = vendor / "lib64" / name
        if not lib.exists():
            if name in fixture_libs:
                continue
            lib.write_bytes(control.extract(IMAGE, "lib64/" + name))
        names.extend(control.needed(lib))

    source = work / "probe.c"
    source.write_text(PROBE)
    subprocess.run(["clang", "--target=aarch64-linux-android28", f"--sysroot={SYSROOT}", "-fuse-ld=lld",
                    "-fno-stack-protector", "-Wall", "-Wextra", "-Werror", "-O2", "-nodefaultlibs",
                    source, "-lc", "-ldl", "-o", vendor / "bin/mink-symbol-probe"], check=True)
    run("setcap", "cap_net_bind_service=ep", root / "qemu")
    run("mount", "--bind", "/proc", root / "proc")
    qemu = ("chroot", "--userspec=65534:65534", root, "/qemu", "/apex/com.android.runtime/bin/linker64")
    try:
        for tag, wanted, excluded in (("stock", control.MINK, control.MINK_NATIVE),
                                      ("candidate", control.MINK_NATIVE, control.MINK)):
            if tag == "candidate":
                executable.write_bytes(patched)
            listing = run(*qemu, "--list", "/vendor/bin/ssgtzd")
            assert f"/vendor/lib64/{wanted}" in listing and f"/vendor/lib64/{excluded}" not in listing
            print(f"{tag}: Bionic --list resolves /vendor/bin/ssgtzd to {wanted}")
            print(run(*qemu, "/vendor/bin/mink-symbol-probe", "/vendor/lib64/" + wanted), end="")
    finally:
        run("umount", root / "proc")
print("PASS exact executable dependency graph and Bionic symbol providers")
