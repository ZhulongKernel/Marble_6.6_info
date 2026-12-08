"""Capture short-lived scheduler tracepoints in a private tracefs instance."""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import re
import secrets
import sys

here = Path(__file__).resolve().parent
spec = spec_from_file_location("marble", here / "collect-marble.py")
device = module_from_spec(spec)
spec.loader.exec_module(device)
serial = device.marble_serial()
layout = (here / "trace-capabilities.txt").read_text()
if not re.search(r"'new_mask'.*bits_offset=0", layout):
    raise SystemExit("Current BTF does not prove the new_mask field at offset zero")
group = "marble_aff_" + secrets.token_hex(4)
synthetic = "--cpuset-control" in sys.argv[1:]
script = r"""
set -eu
trace=/sys/kernel/tracing
group=@GROUP@
inst="$trace/instances/$group"
mkdir "$inst"
have=""
testdir=""
setpath=""
child=""
cleanup() {
    if [ -n "$child" ] && grep -Eq "^PPid:[[:space:]]*$$$" "/proc/$child/status"; then
        kill "$child" 2>/dev/null || :
        wait "$child" 2>/dev/null || :
    fi
    if [ -n "$setpath" ] && [ -d "$setpath" ]; then rmdir "$setpath" || :; fi
    if [ -n "$testdir" ] && [ -d "$testdir" ]; then rm -f "$testdir/gate" || :; rmdir "$testdir" || :; fi
    if [ -d "$inst" ]; then
        printf '0\n' > "$inst/tracing_on" || :
        if [ -e "$inst/events/$group/enable" ]; then printf '0\n' > "$inst/events/$group/enable" || :; fi
        rmdir "$inst" || :
    fi
    for event in $have; do
        printf -- '-:%s/%s\n' "$group" "$event" >> "$trace/kprobe_events" || :
    done
}
trap cleanup EXIT
trap 'exit 130' HUP INT TERM
add() {
    type=$1
    name=$2
    shift 2
    printf '%s:%s/%s %s\n' "$type" "$group" "$name" "$*" >> "$trace/kprobe_events"
    have="$have $name"
}
printf '0\n' > "$inst/tracing_on"
printf '128\n' > "$inst/buffer_size_kb"
add p relax relax_compatible_cpus_allowed_ptr
add p request __sched_setaffinity 'req=+0(+0(%x1)):x64 active=@__cpu_active_mask:x64 online=@__cpu_online_mask:x64'
add p target __set_cpus_allowed_ptr 'target=+0(+0(%x1)):x64 active=@__cpu_active_mask:x64 online=@__cpu_online_mask:x64'
add r result __sched_setaffinity 'ret=$retval:s32'
add r relax_return relax_compatible_cpus_allowed_ptr
printf '1\n' > "$inst/events/$group/enable"
printf '1\n' > "$inst/tracing_on"
if [ "@CONTROL@" = yes ]; then
    [ "$(cat /proc/self/cpuset)" = "/" ]
    testdir=$(mktemp -d /dev/marble-aff.XXXXXX)
    mkfifo "$testdir/gate"
    mkdir "/dev/cpuset/$group"
    setpath="/dev/cpuset/$group"
    cat /dev/cpuset/mems > "$setpath/mems"
    printf '4\n' > "$setpath/cpus"
    sh -c 'IFS= read -r marker < "$1"; [ "$marker" = go ] && exec /system/bin/getprop ro.product.vendor.device' \
        marble-control "$testdir/gate" &
    child=$!
    grep -Eq "^PPid:[[:space:]]*$$$" "/proc/$child/status"
    taskset -p 01 "$child"
    printf '%s\n' "$child" > "$setpath/tasks"
    printf 'isolated_worker_pid=%s\n' "$child"
    grep '^Cpus_allowed_list:' "/proc/$child/status"
    timeout 3s sh -c 'printf "go\n" > "$1"' unblock "$testdir/gate"
    wait "$child"
    child=""
else
n=0
while [ "$n" -lt 16 ]; do
    /system/bin/getprop ro.product.vendor.device >/dev/null
    n=$((n+1))
done
sleep 9
fi
printf '0\n' > "$inst/tracing_on"
cat "$inst/trace"
cleanup
trap - EXIT
printf '[cleanup]\n'
test ! -e "$inst"
test -z "$setpath" || test ! -e "$setpath"
test -z "$testdir" || test ! -e "$testdir"
grep -F "$group/" "$trace/kprobe_events" && exit 2
printf 'trace instance and events removed\n'
""".replace("@GROUP@", group).replace("@CONTROL@", "yes" if synthetic else "no")
out = device.collect(serial, "su -c 'sh -s'", script)
(here / ("affinity-cpuset-control.txt" if synthetic else "affinity-ftrace.txt")).write_text(out, encoding="utf-8")
print("\n".join(out.splitlines()[:9]))
print("\n".join(out.splitlines()[-25:]))
if "trace instance and events removed" not in out:
    raise SystemExit("Trace setup or cleanup did not complete")
