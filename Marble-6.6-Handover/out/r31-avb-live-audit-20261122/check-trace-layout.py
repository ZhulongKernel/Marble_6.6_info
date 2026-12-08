from pathlib import Path
from importlib.util import module_from_spec, spec_from_file_location
here = Path(__file__).resolve().parent
spec = spec_from_file_location("marble", here / "collect-marble.py")
mod = module_from_spec(spec)
spec.loader.exec_module(mod)
serial = mod.marble_serial()
script = r"""
echo '[btf affinity layout]'
bpftool btf dump file /sys/kernel/btf/vmlinux format raw 2>/dev/null | awk '
/^\[/ { active = /STRUCT .affinity_context./ }
active { print }'
echo '[symbol names]'
awk '$3 ~ /^(__sched_setaffinity|relax_compatible_cpus_allowed_ptr|__set_cpus_allowed_ptr|__cpu_active_mask|__cpu_online_mask)(\.|$)/ {print $2,$3}' /proc/kallsyms
echo '[trace instances]'
ls -d /sys/kernel/tracing/instances
"""
r = mod.collect(serial, "su -c 'sh -s'", script)
(here / "trace-capabilities.txt").write_text(r, encoding="utf-8")
print(r)
