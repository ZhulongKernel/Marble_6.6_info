#!/system/bin/sh
# Field offsets verified against DWARF for the original Android r30 display module.
set -eu
test "$(id -u)" = 0
expected=eb194a23816fe08ed74a62b9763260aac6085889d07b15daabe6b605bdccbf40
read -r actual _ <<EOF
$(sha256sum /vendor_dlkm/lib/modules/msm_drm.ko)
EOF
test "$actual" = "$expected"
trace=/sys/kernel/tracing
group=marble_cwb_context
instance=$trace/instances/$group
events=
mkdir "$instance"
cleanup() {
    echo 0 > "$instance/tracing_on" 2>/dev/null || :
    rmdir "$instance" || :
    for event in $events; do
        printf '%s\n' "-:$group/$event" >> "$trace/kprobe_events"
    done
}
trap cleanup EXIT
trap 'exit 130' INT HUP TERM
echo 0 > "$instance/tracing_on"
echo boot > "$instance/trace_clock"
echo 128 > "$instance/buffer_size_kb"

probe() {
    kind=$1
    event=$2
    symbol=$3
    args=$4
    filter=$5
    printf '%s\n' "$kind:$group/$event $symbol $args" >> "$trace/kprobe_events"
    events="$events $event"
    printf '%s\n' "$filter" > "$instance/events/$group/$event/filter"
    echo 1 > "$instance/events/$group/$event/enable"
}

probe p no_buffer sde_encoder_phys_wb_atomic_check \
    'clone=+1978(%x0):u8 enabled=+768(%x0):u32 encoders=+20(%x1):x32 fb=+160(%x2):x64' 'fb == 0'
probe r writeback_reject sde_encoder_phys_wb_atomic_check 'status=$retval:s32' 'status < 0'
probe r commit_reject drm_mode_atomic_ioctl 'status=$retval:s32' 'status < 0'

echo 1 > "$instance/tracing_on"
printf 'START wall=%s\n' "$(date +%s.%N)" > "$instance/trace_marker"
sleep 45
printf 'END wall=%s\n' "$(date +%s.%N)" > "$instance/trace_marker"
echo 0 > "$instance/tracing_on"
cat "$instance/trace"
