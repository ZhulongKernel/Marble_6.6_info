import re
from pathlib import Path
from importlib.util import module_from_spec, spec_from_file_location

here = Path(__file__).resolve().parent
spec = spec_from_file_location("marble", here / "collect-marble.py")
mod = module_from_spec(spec)
spec.loader.exec_module(mod)
serial = mod.marble_serial()

script = r"""
echo '[logical slot B]'
lpdump --slot 1 /dev/block/by-name/super | awk '
/^ *Name:/ { p = /Name: (vendor_dlkm|vendor|system|product)_b$/ }
p && /^[[:space:]]*(Name:|Group:|Attributes:|Extents:|[0-9]+[[:space:]])/ { print }'
echo '[relevant ROM init scripts]'
for dir in /system/etc/init /product/etc/init /vendor/etc/init /odm/etc/init; do
    [ -d "$dir" ] && grep -r -n -E '/mnt/vendor/mi_ext|/product/pangu/|mount debugfs' "$dir" 2>/dev/null | head -45
done
echo '[mi_ext, product, scratch and kernel fs mounts]'
grep -E ' /mnt/vendor/mi_ext | /product | /mnt/scratch | - (debugfs|tracefs) ' /proc/1/mountinfo
echo '[trace support]'
zcat /proc/config.gz | grep -E '^CONFIG_(KPROBES|KPROBE_EVENTS|FPROBE|TRACING|DEBUG_INFO_BTF|BPF_SYSCALL)='
for path in /sys/kernel/tracing/kprobe_events /sys/kernel/debug/tracing/kprobe_events; do
    [ -r "$path" ] && ls -ld "$path"
done
for bin in bpftrace bpftool trace-cmd perf; do command -v "$bin" || :; done
"""
result = mod.collect(serial, "su -c 'sh -s'", script)
with (here / "marble-provenance.txt").open("x", encoding="utf-8") as out:
    out.write(result)
print(result)
