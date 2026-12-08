param([Parameter(Mandatory)] [ValidateSet('baseline','candidate')] [string]$Stage)
$ErrorActionPreference='Stop'
$root='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup'
$log="$root/seccomp-$Stage-runtime.txt"
$pkg='com.sukisu.ultra'
function Shell([string]$c){
    $r=& adb -d shell -T $c 2>&1
    if($LASTEXITCODE -ne 0){ throw ($r -join ' ') }
    return $r
}
function Root([string]$c) {
    $encoded=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($c+[char]10))
    Shell "printf %s $encoded | base64 -d | su -c /system/bin/sh"
}
function Log($s){ $s | Tee-Object -Append -FilePath $log }
Set-Content -LiteralPath $log -Value "$Stage $([DateTime]::Now.ToString('o'))"
if((Shell 'getprop ro.product.device') -ne 'marble'){throw 'Unexpected device'}
if((Shell 'getprop sys.user.0.ce_available') -ne 'true'){throw 'Unlock Android before performing the application-launch comparison'}
$note=((Root 'od -An -v -tx1 /sys/kernel/notes') -join '') -replace '\s',''
$candidate=$note.Contains('e64e318a5956de26bb688bc42218b1610c82c000')
if(($Stage -eq 'candidate') -ne $candidate){throw 'Unexpected loaded kernel'}
$component=(Shell "cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER $pkg" | Select-Object -Last 1).Trim()
if($component -notmatch '^com\.sukisu\.ultra/[A-Za-z0-9_.]+$'){throw 'Could not resolve manager launcher'}
Log "device_build_candidate=$candidate"
Log (Shell 'cmd package list packages --uid 10319')
Log (Shell 'getprop dalvik.vm.usap_pool_enabled')
Log (Shell 'cat /proc/sys/kernel/random/boot_id')
$kernelLog="dmesg | grep -E 'at kernel/seccomp.c:.*seccomp_filter_release|KernelSU:.*install fd for manager|Hardware name:.*marble' || true"
$before=@(Root $kernelLog)
$before | Set-Content -LiteralPath "$root/seccomp-$Stage-before.txt"
try {
    for($i=1;$i -le 3;$i++){
       Log "attempt=$i"
       Log (Shell "am start -W -S -n $component")
       Log (Shell "pidof $pkg || true")
       Start-Sleep -Milliseconds 750
    }
} finally {
    $focus=(Shell 'dumpsys activity activities | grep mResumedActivity || true') -join ' '
    if($focus -match [regex]::Escape($pkg)) { Shell 'input keyevent KEYCODE_BACK' | Out-Null }
}
$after=@(Root $kernelLog)
$after | Set-Content -LiteralPath "$root/seccomp-$Stage-after.txt"
$changes=@($after | Where-Object {$_ -notin $before})
Log $changes
Log "new_manager_spawns=$(@($changes | Where-Object {$_ -match 'install fd for manager'}).Count)"
Log "new_seccomp_warnings=$(@($changes | Where-Object {$_ -match 'WARNING:.*seccomp_filter_release'}).Count)"
