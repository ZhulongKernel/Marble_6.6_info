#!/system/bin/sh
# Bounded trace for the stock panel brightness command. Uses a private trace instance.
set -eu
test "$(id -u)" = 0
root=/sys/kernel/tracing
group=marble_game_panel
instance=$root/instances/$group
created=
mkdir "$instance"
cleanup() {
    echo 0 > "$instance/tracing_on" 2>/dev/null || :
    for name in $created; do
        echo 0 > "$instance/events/$group/$name/enable" 2>/dev/null || :
    done
    rmdir "$instance" || :
    for name in $created; do
        printf '%s\n' "-:$group/$name" >> "$root/kprobe_events" || :
    done
}
trap cleanup EXIT
trap 'exit 130' INT HUP TERM
echo 0 > "$instance/tracing_on"
echo boot > "$instance/trace_clock"
echo 256 > "$instance/buffer_size_kb"

probe() {
    name=$1
    symbol=$2
    arg=$3
    kind=${4:-p}
    if printf '%s\n' "$kind:$group/$name $symbol $arg" >> "$root/kprobe_events"; then
        created="$created $name"
        if [ "$kind" = r ]; then
            printf '%s\n' 'status < 0' > "$instance/events/$group/$name/filter"
        fi
        echo 1 > "$instance/events/$group/$name/enable"
        printf 'enabled %s\n' "$name"
    else
        printf 'unavailable %s\n' "$name"
    fi
}

probe backlight dsi_panel_set_backlight 'level=%x1:u32'
probe panel_cmd dsi_panel_tx_cmd_set 'type=%x1:u32'
probe commit_fail drm_mode_atomic_ioctl 'status=$retval:s32' r
probe wb_fail sde_encoder_phys_wb_atomic_check 'status=$retval:s32' r
probe crtc_fail sde_crtc_atomic_check 'status=$retval:s32' r
probe color_fail sde_cp_crtc_set_property 'status=$retval:s32' r
probe connector_fail sde_connector_atomic_check 'status=$retval:s32' r
probe plane_fail sde_plane_atomic_check 'status=$retval:s32' r
if [ -w "$instance/events/sde/sde_encoder_underrun/enable" ]; then
    echo 1 > "$instance/events/sde/sde_encoder_underrun/enable"
fi
echo 1 > "$instance/tracing_on"
printf 'START wall=%s uptime=%s\n' "$(date +%s.%N)" "$(cat /proc/uptime)" > "$instance/trace_marker"
printf 'START wall=%s uptime=%s\n' "$(date +%s.%N)" "$(cat /proc/uptime)"
sleep 65
printf 'END wall=%s uptime=%s\n' "$(date +%s.%N)" "$(cat /proc/uptime)" > "$instance/trace_marker"
echo 0 > "$instance/tracing_on"
cat "$instance/trace"
