#!/system/bin/sh
# Feed over adb shell -T 'su -c sh' with "set -- arm", "set -- watch", or "set -- read" prepended.
set -eu
test "$(id -u)" = 0
root=/sys/kernel/tracing
instance=$root/instances/marble_r30_sleep
group=marble_r30_sleep
host=
for candidate in /sys/bus/platform/drivers/ufshcd-qcom/*.ufshc; do
    if [ -d "$candidate" ]; then host=$candidate; break; fi
done

marker() {
    printf '%s\n' "$*" > "$instance/trace_marker"
}

snapshot() {
    label=$1
    marker "MARBLE $label wall=$(date +%s.%N) uptime=$(cat /proc/uptime) boot=$(cat /proc/sys/kernel/random/boot_id)"
    {
        for f in /sys/class/power_supply/{usb,pc_port,ac,wireless}/online \
            /sys/class/power_supply/usb/{present,voltage_now,current_now,usb_type} \
            /sys/class/power_supply/battery/{status,current_now} \
            /sys/class/typec/port[0-9]/{power_role,data_role} \
            /sys/power/suspend_stats/{success,fail,last_failed_errno,last_failed_step} \
            /sys/kernel/wakeup_reasons/last_resume_reason \
            "$host"/power/{runtime_status,runtime_suspended_time} "$host"/{rpm_lvl,spm_lvl}; do
            if [ -r "$f" ]; then
                if value=$(/system/bin/timeout 3 /system/bin/cat "$f" 2>/dev/null); then
                    printf '%s=%s\n' "$f" "$value"
                else
                    printf '%s=unavailable\n' "$f"
                fi
            fi
        done
        for f in /sys/class/typec/port[0-9]-partner; do
            [ ! -e "$f" ] || printf '%s=present\n' "$f"
        done
        /system/bin/timeout 4 /system/bin/dumpsys battery |
            grep -E '(^| )([A-Za-z]+ powered:|status:|Charge counter:|voltage:)' || :
        /system/bin/timeout 4 /system/bin/dumpsys power | awk '
            /mWakefulness=|mStayOn=|mIsPowered=|mHolding.*SuspendBlocker=|mProximityPositive=/ {print}
            /^Wake Locks:|^Suspend Blockers:/ {section=1; print; next}
            section && /^  [^ ]/ {print; next}
            section && /^$/ {section=0}'
        /system/bin/timeout 4 /system/bin/dumpsys suspend_control_internal --suspend_controls |
            grep -E 'suspend attempts:|failed suspends:|total suspend time:' || :
        /system/bin/timeout 4 /system/bin/dumpsys suspend_control_internal --wakelocks |
            awk -F '|' '$5 ~ /^ *Active *$/ { print "active suspend lock:" $2 $3 $4 }'
        awk 'NR==1 || $6 > 0' /sys/kernel/debug/wakeup_sources 2>/dev/null || :
    } | while IFS= read -r line; do
        marker "MARBLE $label $line"
    done
}

enable_probe() {
    kind=$1
    name=$2
    symbol=$3
    fields=$4
    if printf '%s:%s/%s %s %s\n' "$kind" "$group" "$name" "$symbol" "$fields" >> "$root/kprobe_events"; then
        echo 1 > "$instance/events/$group/$name/enable"
        printf 'enabled %s probe %s\n' "$kind" "$symbol"
    else
        printf 'probe unavailable: %s\n' "$symbol" >&2
    fi
}

cleanup() {
    if [ -d "$instance" ]; then
        echo 0 > "$instance/tracing_on"
        trigger=$instance/events/block/block_rq_error/trigger
        if [ -r "$trigger" ] && grep -q '^snapshot:' "$trigger"; then
            echo '!snapshot' > "$trigger"
        fi
        rmdir "$instance"
    fi
    if [ -r "$root/kprobe_events" ]; then
        awk -v group="$group" '$1 ~ ("^[pr][0-9]*:" group "/") {
            sub(/^[pr][0-9]*:/, "", $1); print $1
        }' "$root/kprobe_events" | while IFS= read -r event; do
            printf '%s\n' "-:$event" >> "$root/kprobe_events"
        done
    fi
}

case "${1:-}" in
arm)
    [ ! -e "$instance" ]
    mkdir "$instance"
    trap 'cleanup' EXIT
    echo 0 > "$instance/tracing_on"
    echo boot > "$instance/trace_clock"
    echo 1024 > "$instance/buffer_size_kb"
    for event in power/{suspend_resume,wakeup_source_activate,wakeup_source_deactivate} \
        ufs/{ufshcd_system_suspend,ufshcd_system_resume,ufshcd_runtime_suspend,ufshcd_runtime_resume,ufshcd_wl_suspend,ufshcd_wl_resume,ufshcd_wl_runtime_suspend,ufshcd_wl_runtime_resume,ufshcd_exception_event,ufshcd_profile_hibern8,ufshcd_uic_command} \
        block/block_rq_error scsi/{scsi_dispatch_cmd_timeout,scsi_dispatch_cmd_error}; do
        if [ -w "$instance/events/$event/enable" ]; then
            echo 1 > "$instance/events/$event/enable"
            printf 'enabled %s\n' "$event"
        fi
    done
    enable_probe p spm_store spm_lvl_store 'requested=+0(%x2):string'
    enable_probe r ice qcom_ice_resume 'rc=$retval:s32'
    enable_probe r qcom ufs_qcom_resume 'rc=$retval:s32'
    enable_probe r hibern8 ufshcd_uic_hibern8_exit 'rc=$retval:s32'
    # The r27 ARM64 binaries keep the GLINK enum in x1 and the uevent
    # action and path pointers in x2/x3. Only their decoded values are recorded.
    if [ "$(uname -m)" = aarch64 ]; then
        enable_probe p glink_state battery_chg_state_cb 'state=%x1:s32'
        enable_probe p xm_notify generate_xm_charge_uvent ''
        enable_probe p uevent kobject_uevent_net_broadcast 'action=+0(%x2):string path=+0(%x3):string'
    fi
    trigger=$instance/events/block/block_rq_error/trigger
    if [ -w "$trigger" ] && grep -qw snapshot "$trigger"; then
        if echo 'snapshot:1' > "$trigger"; then
            printf 'enabled first block error snapshot\n'
        fi
    fi
    echo 1 > "$instance/tracing_on"
    snapshot BASELINE
    trap - EXIT
    printf 'armed\n'
    ;;
watch)
    test -d "$instance"
    marker "MARBLE WINDOW_START wall=$(date +%s.%N)"
    (
        trap '' HUP
        # Do not wait for ONLINE=0. A stale ONLINE value is itself evidence.
        # Ordinary sleep timers do not wake a device in kernel suspend.
        for spec in '15:WINDOW_15' '30:WINDOW_45' '75:WINDOW_120'; do
            sleep "${spec%%:*}"
            [ -d "$instance" ] || exit 0
            snapshot "${spec#*:}"
        done
    ) </dev/null >/dev/null 2>&1 &
    printf 'timed snapshots armed; capture physical unplug time separately\n'
    ;;
read)
    test -d "$instance"
    trap 'cleanup' EXIT
    snapshot RECONNECTED
    echo 0 > "$instance/tracing_on"
    printf '\n--- trace buffer ---\n'
    cat "$instance/trace"
    if [ -r "$instance/snapshot" ]; then
        printf '\n--- first-error snapshot buffer ---\n'
        cat "$instance/snapshot"
    fi
    ;;
clean)
    cleanup
    ;;
*)
    exit 64
    ;;
esac

