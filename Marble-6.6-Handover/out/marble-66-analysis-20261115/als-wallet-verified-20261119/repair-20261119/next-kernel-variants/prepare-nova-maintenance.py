from pathlib import Path
import re
import sys

base, nova = map(Path, sys.argv[1:])
def edit(relative, transform):
    path = nova / relative
    source = path.read_text()
    patched = transform(source)
    if patched == source:
        raise ValueError(f"Could not locate expected code in {relative}")
    path.write_text(patched)

def drop(text, pattern, count=1):
    result, found = re.subn(pattern, "", text, flags=re.M | re.S)
    if found != count:
        raise ValueError(f"Expected {count}, found {found}: {pattern}")
    return result

objects = (
    "feature/mount_hide.o", "feature/selinux_hide.o", "feature/uts_spoof.o",
    "feature/avc_spoof.o", "extension/cpu_spoof.o", "extension/susfs_extension.o",
    "extension/version_spoof.o",
)
def patch_kbuild(s):
    for name in objects:
        s = drop(s, r"^kernelsu-objs \+= " + re.escape(name) + r"\n")
    s = drop(s, r"^\$\(shell cd \$\(KSU_SRC\).*?fetch --unshallow[^\n]*\n")
    s = drop(s, r"^KSU_RELEASE_VER\s*:= [^\n]*\n")
    s = drop(s, r"^RELEASE_COMMITS\s*:= [^\n]*\n")
    s = drop(s, r"^RELEASE_API_BASE\s*:= [^\n]*\n")
    return s
edit("Kbuild", patch_kbuild)

def patch_init(s):
    for name in ("selinux_hide", "avc_spoof", "uts_spoof"):
        s = drop(s, rf'^#include "feature/{name}\.h"\n')
    for name in ("spoof_release", "spoof_version"):
        s = drop(s, rf"^static char \*{name} = NULL;\nmodule_param\({name}, charp, 0\);\n")
    s = drop(s, r"^    if \(spoof_release \|\| spoof_version\) \{\n[^}]*^    \}\n")
    return drop(s, r"^[ \t]+ksu_(?:selinux_hide|avc_spoof)_\w+\(\);\n", 5)
edit("core/init.c", patch_init)

def patch_boot(s):
    s = drop(s, r'^#include "feature/(?:selinux_hide|avc_spoof)\.h"\n', 2)
    return drop(s, r"^[ \t]+ksu_(?:selinux_hide|avc_spoof)_\w+\(\);\n", 3)
edit("runtime/boot_event.c", patch_boot)
edit("runtime/ksud_integration.c", lambda s: drop(drop(drop(
    s, r'^#include "feature/selinux_hide\.h"\n'),
    r"^[ \t]+ksu_selinux_hide_handle_second_stage\(\);\n"),
    r"^[ \t]+// after apply_kernelsu_rules, so that selinux_hide has its sepolicy backup\n"))

def patch_dispatch(s):
    s = drop(s, r'^#include "(?:feature/uts_spoof|extension/version_spoof)\.h"\n', 2)
    s = drop(s, r"^[ \t]+ksu_version_spoof_apply_\w+\([^\n]*\);\n", 3)
    s = drop(s, r"^// do_set_spoof_cpu.*?^}\n\n")
    return drop(s, r"^    \{\n        \.cmd = KSU_IOCTL_SET_SPOOF_VERSION,\n.*?^    \},\n")
edit("supercall/dispatch.c", patch_dispatch)

def patch_extensions(s):
    for name in ("cpu_spoof", "susfs", "version_spoof"):
        include = "susfs_extension" if name == "susfs" else name
        s = drop(s, rf'^#include "{include}\.h"\n')
        s = drop(s, rf"^    static const struct ksu_extension_handler {name}_handler = \{{\n.*?^    \}};\n")
        s = drop(s, rf"^    if \(ksu_register_extension_handler\(&{name}_handler\)\)\n[^\n]*\n")
    return s
edit("extension/extension.c", patch_extensions)

source = (base / "KernelSU/kernel/policy/app_profile.c").read_text()
replacement = re.search(r"^void disable_seccomp\(void\)\n\{.*?^\}", source, re.S | re.M)[0]
def patch_seccomp(s):
    s, count = re.subn(r"^void seccomp_filter_release.*?^}\n", "static " + replacement + "\n", s,
                       flags=re.S | re.M)
    assert count == 1
    return drop(s, r"^#if NEED_BACKPORT_COMPAT.*?^#endif\n")
edit("policy/app_profile.c", patch_seccomp)


def patch_setuid_hook(source):
    source = drop(source, r'^#include "feature/mount_hide\.h"\n')
    return drop(source, r"^[ \t]+ksu_mount_hide_(?:init|exit)\(\);\n", 2)
edit("hook/setuid_hook.c", patch_setuid_hook)
