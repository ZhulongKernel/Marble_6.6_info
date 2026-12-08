#!/usr/bin/env bash
set -euo pipefail
out="out/marble-release-clean/integration/sleep-diag/live-20261121-1127"
mkdir -p "$out"
export MSYS2_ARG_CONV_EXCL='*'
adb -s <DEVICE_SERIAL_1> shell -T '/system/bin/su -c sh' >"$out/current.txt" 2>"$out/current.stderr.txt" <<'ADB'
echo '=== IDENTITY ==='
date -Iseconds
cat /proc/sys/kernel/random/boot_id
cat /proc/uptime
cat /proc/version
for key in ro.build.version.incremental ro.vendor.build.fingerprint ro.build.fingerprint ro.boot.bootreason sys.boot.reason ro.boot.slot_suffix ro.boot.verifiedbootstate ro.boot.flash.locked ro.boot.vbmeta.device_state; do printf '%s=' "$key"; getprop "$key"; done
echo '=== SUSPEND COUNTERS ==='
for p in /sys/power/mem_sleep /sys/power/wakeup_count /sys/power/pm_async /sys/power/pm_print_times /sys/power/pm_debug_messages /sys/power/pm_freeze_timeout /sys/power/pm_wakeup_irq /sys/power/suspend_stats/*; do
  if test -r "$p"; then printf '\n--- %s ---\n' "$p"; cat "$p"; fi
done
echo '=== DEBUGFS MOUNT AND STATS ==='
ls -la /sys/power/suspend_stats
cat /proc/mounts
echo '=== WAKEUP REASONS ==='
ls -la /sys/kernel/wakeup_reasons /sys/class/wakeup 2>&1
for p in /sys/kernel/wakeup_reasons/last_resume_reason /sys/kernel/wakeup_reasons/last_suspend_time /sys/kernel/debug/wakeup_sources; do
  if test -r "$p"; then printf '\n--- %s ---\n' "$p"; cat "$p"; fi
done
echo '=== PSTORE ==='
ls -la /sys/fs/pstore /proc/last_kmsg /proc/sys/kernel/panic /proc/sys/kernel/hung_task_timeout_secs
for p in /sys/fs/pstore/console-ramoops* /sys/fs/pstore/dmesg-ramoops* /sys/fs/pstore/dmesg-pstore* /proc/last_kmsg; do
  test ! -e "$p" || { echo "--- $p ---"; tail -c 2097152 "$p"; }
done
echo '=== SUSPEND CONTROL ==='
dumpsys -t 8 suspend_control_internal --kernel_suspends --suspend_controls --wakeups --wakelocks 2>&1
dumpsys -t 8 suspend_control --kernel_suspends --suspend_controls --wakeups --wakelocks 2>&1
echo '=== SELINUX ==='
dmesg | grep 'system_suspend' | tail -120
echo '=== PM CHRONOLOGY ==='
dmesg | grep -Ei 'PM: suspend|Freezing user|Restarting tasks|suspend (entry|exit)|Pending Wakeup|PM: resume|wakeup_reason|resume reason|dpm_run_callback|failed to (suspend|resume)|watchdog|hung task|hard lockup|soft lockup|rcu.*stall|Kernel panic|AHB bus' | tail -650
echo '=== LOADED MODULE BUILD IDS ==='
cat /proc/modules
for n in ipam rmnet_core rmnet_ctl rmnet_mem qcom_lpm pinctrl_waipio msm_drm msm_kgsl machine_dlkm camera pmic_pon_log pm8941_pwrkey qcom_pon; do
  d=/sys/module/$n
  test ! -d "$d" || { printf '\n--- %s ---\n' "$n"; for f in taint version srcversion; do test ! -r "$d/$f" || cat "$d/$f"; done; test ! -r "$d/notes/.note.gnu.build-id" || od -An -v -tx1 "$d/notes/.note.gnu.build-id"; }
done
echo '=== POWER DEVICES ==='
for p in /sys/devices/platform/soc/*qcom*pon*/power/wakeup /sys/devices/platform/soc/*pm8941*pwrkey*/power/wakeup /sys/devices/platform/soc/*qcom,spmi*/spmi-0/0-00/*pon_hlos*/*/power/wakeup /sys/devices/platform/soc/*gpu*/power/runtime_status /sys/devices/platform/soc/*kgsl*/power/runtime_status /sys/devices/platform/soc/*drm*/power/runtime_status; do
  test ! -r "$p" || printf '%s=%s\n' "$p" "$(cat "$p")"
done
ADB
sha256sum "$out/current.txt"
