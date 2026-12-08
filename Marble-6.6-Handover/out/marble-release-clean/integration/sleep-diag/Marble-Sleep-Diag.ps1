[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateSet('Before', 'After')]
    [string]$Phase,

    [string]$Adb = 'adb',
    [string]$Serial,
    [string]$OutputDir = (Join-Path $PSScriptRoot 'Marble-Sleep-Logs'),
    [switch]$UseRoot
)

$ErrorActionPreference = 'Stop'
if (-not (Get-Command $Adb -ErrorAction SilentlyContinue)) {
    throw 'ADB was not found. Add platform-tools to PATH or pass -Adb with the full path to adb.exe.'
}
if (!$Serial) {
    $online = @(& $Adb devices | ForEach-Object {
        if ($_ -match '^(\S+)\s+(device|recovery)\s*$') { $Matches[1] }
    })
    if ($LASTEXITCODE -ne 0 -or $online.Count -ne 1) {
        throw 'Connect one authorized device via ADB, or choose a device with -Serial.'
    }
    $Serial = $online[0]
}

New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
$dest = Join-Path $OutputDir (('{0}-{1}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'), $Phase.ToLowerInvariant()))

function Save-AdbSection([string]$Label, [string]$Body, [bool]$Root = $false) {
    $shell = "tr -d '\015' | sh"
    if ($Root) { $shell = 'tr -d ''\015'' | if [ $(id -u) = 0 ]; then sh; else su -c sh; fi' }
    "===== $Label =====" | Out-File -LiteralPath $dest -Append -Encoding utf8
    $oldPreference = $ErrorActionPreference
    try {
        # Preserve permission errors in the report and continue on to other sources.
        $ErrorActionPreference = 'Continue'
        $Body | & $Adb -s $Serial shell -T $shell 2>&1 |
            ForEach-Object { $_.ToString() } | Out-File -LiteralPath $dest -Append -Encoding utf8
        $result = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $oldPreference
    }
    "[adb exit $result]`n" | Out-File -LiteralPath $dest -Append -Encoding utf8
}

"Collected: $((Get-Date).ToString('o'))  Phase: $Phase" | Out-File -LiteralPath $dest -Encoding utf8

if ($Phase -eq 'After') {
    $previousBoot = @'
ls -ld /sys/fs/pstore
seen=no
for p in /sys/fs/pstore/console-ramoops* /sys/fs/pstore/dmesg-ramoops* /sys/fs/pstore/dmesg-pstore* /proc/last_kmsg; do
    [ -e "$p" ] || continue
    seen=yes
    echo "--- $p (last 2 MiB) ---"
    tail -c 2097152 "$p"
    echo
done
[ "$seen" = yes ] || echo "No matching previous-boot records visible to this shell."
'@
    Save-AdbSection 'Previous boot (pstore / last_kmsg)' $previousBoot $UseRoot.IsPresent
    if (!$UseRoot) {
        Save-AdbSection 'Android previous-boot export (if present)' 'dumpsys -t 8 dropbox --print SYSTEM_LAST_KMSG | tail -c 524288'
    }
}

Save-AdbSection 'Boot, time, battery and suspend counters' @'
date +%s
uname -r
for key in ro.product.device ro.boot.slot_suffix ro.build.version.incremental ro.build.version.release ro.boot.bootreason sys.boot.reason; do
    printf "%s=%s\n" "$key" "$(getprop "$key")"
done
for p in /proc/sys/kernel/random/boot_id /proc/uptime /sys/power/mem_sleep /sys/power/wakeup_count; do
    printf "%s: " "$p"
    cat "$p"
done
dumpsys -t 8 battery
dumpsys -t 8 suspend_control_internal --kernel_suspends --suspend_controls --wakeups --wakelocks
'@

Save-AdbSection 'Kernel sleep, wakeup and watchdog evidence' @'
id
grep " pstore " /proc/mounts
ls -la /sys/fs/pstore
for p in /sys/power/suspend_stats/* /sys/kernel/wakeup_reasons/last_resume_reason /sys/kernel/wakeup_reasons/last_suspend_time /sys/kernel/debug/wakeup_sources; do
    [ -r "$p" ] || continue
    echo "--- $p ---"
    cat "$p"
done
dmesg | grep -iE "ramoops|pstore|PM: suspend|PM: resume|suspend (entry|exit|abort)|wakeup reason|wakeup source|failed to suspend|failed to resume|watchdog|kernel panic|soft lockup|hard lockup|reboot:|SError|dpm_run_callback" | tail -n 300
'@ $UseRoot.IsPresent

Write-Output "Saved: $dest"
