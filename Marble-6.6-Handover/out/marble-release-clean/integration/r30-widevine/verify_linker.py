"""Check actual Bionic symbol resolution without calling OEMCrypto or a TA."""
import json
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from zipfile import ZipFile

from build import ANALYSIS, HERE, CRYPTO, MINK, MINK_NATIVE, TAL, TAL_PRIVATE

PROBE = r"""
#include <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include <sys/auxv.h>

int main(int argc, char **argv) {
    if (argc != 3 || getauxval(AT_SECURE) != 1) return 2;
    void *oem = dlopen("/vendor/lib64/liboemcrypto.so", RTLD_NOW);
    if (!oem) { fprintf(stderr, "%s\n", dlerror()); return 3; }
    void *loader = dlopen(argv[1], RTLD_NOW | RTLD_NOLOAD);
    if (!loader) { fprintf(stderr, "%s\n", dlerror()); return 4; }
    const char *names[] = {"TZCom_getClientEnvObject", "TZCom_getFdObject", "TZCom_getClientEnvObject"};
    for (size_t i = 0; i < sizeof(names) / sizeof(names[0]); ++i) {
        void *symbol = dlsym(i == 2 ? loader : oem, names[i]);
        Dl_info info;
        if (!symbol || !dladdr(symbol, &info) || !strstr(info.dli_fname, argv[2])) return 5;
        printf("AT_SECURE=1 %s -> %s\n", names[i], info.dli_fname);
    }
    return 0;
}
"""


def run():
    stock = ANALYSIS / "stock/vendor.img"
    dump = ANALYSIS / "erofs-tools/root/usr/bin/dump.erofs"
    fixture = Path("/var/tmp/marble-mink-probe/rootfs")
    ndk = ANALYSIS / "skyward-toolchain/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/sysroot"
    package = HERE / "Marble-HyperOS-r30-Widevine-OFFLINE-TEST.zip"
    with tempfile.TemporaryDirectory(prefix="marble-widevine-link-", dir="/var/tmp") as folder, ZipFile(package) as archive:
        work = Path(folder)
        root = work / "root"
        shutil.copytree(fixture, root, symlinks=True)
        (root / "proc").mkdir(exist_ok=True)
        vendor = root / "vendor/lib64"
        (root / "vendor/bin").mkdir(exist_ok=True)
        fixture_libs = {p.name for p in root.rglob("*.so")}

        def extract(name):
            return subprocess.run([dump, "--cat", f"--path=/lib64/{name}", stock],
                                  capture_output=True, check=True).stdout

        def populate(names):
            visited = set()
            while names:
                name = names.pop()
                if name in visited:
                    continue
                visited.add(name)
                if not re.fullmatch(r"[a-zA-Z0-9_.+@-]+\.so", name):
                    raise ValueError(f"Unexpected ELF dependency name: {name}")
                path = vendor / name
                if not path.exists() and name in fixture_libs:
                    continue
                if not path.exists():
                    path.write_bytes(extract(name))
                table = subprocess.check_output(["llvm-readelf", "-dW", path], text=True)
                names.extend(re.findall(r"\(NEEDED\).*?\[([^\]]+)\]", table))

        payloads = json.loads(archive.read("widevine-vendor.json"))
        with archive.open("components.zip") as member, ZipFile(member) as components:
            recipe = json.loads(components.read("recipe.json"))
            native_file = recipe["filesystem"]["vendor"]["lib64/" + MINK_NATIVE]["payload"]
            (vendor / MINK_NATIVE).write_bytes(components.read(native_file))
            patched_crypto = components.read("files/" + payloads["crypto_new"])
            patched_tal = components.read("files/" + payloads["tal_new"])

        (vendor / CRYPTO).write_bytes(extract(CRYPTO))
        (vendor / TAL).write_bytes(extract(TAL))
        populate([CRYPTO, TAL, MINK])
        source = work / "probe.c"
        source.write_text(PROBE)
        subprocess.run(["clang", "--target=aarch64-linux-android28", f"--sysroot={ndk}", "-fuse-ld=lld",
                        "-fno-stack-protector", "-Wall", "-Wextra", "-Werror", "-O2", "-nodefaultlibs", source,
                        "-lc", "-ldl", "-o", root / "vendor/bin/widevine-link-probe"], check=True)
        subprocess.run(["setcap", "cap_net_bind_service=ep", root / "qemu"], check=True)
        subprocess.run(["mount", "--bind", "/proc", root / "proc"], check=True)
        try:
            for label, loader, mink in (("stock", TAL, MINK), ("candidate", TAL_PRIVATE, MINK_NATIVE)):
                if label == "candidate":
                    (vendor / CRYPTO).write_bytes(patched_crypto)
                    (vendor / TAL_PRIVATE).write_bytes(patched_tal)
                    populate([CRYPTO, TAL_PRIVATE, MINK_NATIVE])
                print(label, flush=True)
                subprocess.run(["chroot", "--userspec=65534:65534", root, "/qemu",
                                "/apex/com.android.runtime/bin/linker64", "/vendor/bin/widevine-link-probe",
                                "/vendor/lib64/" + loader, mink], check=True, timeout=20)
        finally:
            subprocess.run(["umount", root / "proc"], check=True)


if __name__ == "__main__":
    run()
