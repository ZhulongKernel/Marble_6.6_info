$ErrorActionPreference='Stop'
$d='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119'
$archive="$d/repair-20261119"
$adb=(Get-Command adb).Source
$connection=Get-Content -LiteralPath "$d/hyperos-regression-20261119/wireless-adb-session.json" -Raw | ConvertFrom-Json
$endpoint=$connection.endpoint
$log="$archive/camera-live-canary.log"
$source="$archive/camxoverridesettings-trial.txt"
$probe="$d/hyperos-regression-20261119/quiet-camera-private"
$stock='9452f87a668546c071d87630e76ccd95eda45de23d85541e881b765187844877'
$candidate='50908873f7608b863ddb2a90a8d0bcec44557ff054fd437cf382fd63ac2ce042'
$cfg='/vendor/etc/camera/camxoverridesettings.txt'
function Save([object[]]$Lines) { $Lines | Tee-Object -FilePath $log -Append }
function Android([string] $Command) {
    $lines=& $adb -s $endpoint shell -T $Command 2>&1
    if($LASTEXITCODE -ne 0){ throw ('Android command failed: ' + ($lines -join ' ')) }
    return $lines
}
function Root([string] $Command) {
    $enc=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($Command.Replace([string][char]13,'')+[char]10))
    Android "printf %s $enc | base64 -d | su -M -c /system/bin/sh"
}
function Wait-Provider([string]$Previous) {
    for($attempt=0;$attempt -lt 20;$attempt++){
        $new=(Android 'pidof vendor.qti.camera.provider@2.7-service_64 || true') -join ''
        if($new -match '^\d+$' -and $new -ne $Previous) { return $new }
        Start-Sleep -Milliseconds 500
    }
    throw 'Camera provider did not come back with a new PID'
}
function Wait-CameraRegistration {
    for($attempt=0;$attempt -lt 18;$attempt++){
        $line=Android 'dumpsys -t 4 media.camera 2>/dev/null | grep "^Number of camera devices:" || true'
        if($line -match '^Number of camera devices: (\d+)' -and [int]$Matches[1] -ge 7) { return $line }
        Start-Sleep -Milliseconds 650
    }
    throw 'Camera provider did not finish enumerating its devices'
}
function Read-Hash([string]$Output){return ($Output.Trim() -split '\s+')[0]}
Set-Content -LiteralPath $log -Value ('Temporary camera A/B canary ' + [DateTime]::UtcNow.ToString('o')) -Encoding utf8
if((Android 'getprop ro.product.device') -ne 'marble'){throw 'Unexpected device'}
if((Android 'getprop sys.user.0.ce_available') -ne 'true'){throw 'User storage unavailable'}
if((Android 'dumpsys -t 4 media.camera | grep -Ei "Device .* is open|Camera device .* active" | wc -l').Trim() -ne '0'){throw 'Camera currently in use'}
if((Read-Hash (Root "sha256sum '$cfg'")) -ne $stock){throw 'Stock config mismatch'}
if((Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash.ToLowerInvariant() -ne $candidate){throw 'Candidate config mismatch'}
if((Get-FileHash -LiteralPath $probe -Algorithm SHA256).Hash.ToLowerInvariant() -ne '9fffe81c8e58012c34ef97dbd9e5558e8f641e0f679a9216d30309f502b51b22'){throw 'Camera test program hash mismatch'}
$remote=(Android 'mktemp -d /data/local/tmp/marble-camx-canary.XXXXXX').Trim()
if ($remote -notmatch '^/data/local/tmp/marble-camx-canary\.[A-Za-z0-9]{6}$'){throw 'Invalid temporary path'}
$attempted=$false
try {
    & $adb -s $endpoint push $source "$remote/settings" | Out-Null
    if($LASTEXITCODE -ne 0){throw 'Upload of candidate settings failed'}
    & $adb -s $endpoint push $probe "$remote/probe" | Out-Null
    if($LASTEXITCODE -ne 0){throw 'Upload of camera test program failed'}
    Android "chmod 700 '$remote/probe'" | Out-Null
    $attempted=$true
    Root "set -e; chown 0:0 '$remote/settings'; chmod 644 '$remote/settings'; chcon u:object_r:vendor_configs_file:s0 '$remote/settings'; mount -o bind '$remote/settings' '$cfg'; sha256sum '$cfg'; grep -F ' $cfg ' /proc/self/mountinfo" | ForEach-Object { Save $_ }
    if((Read-Hash (Root "sha256sum '$cfg'")) -ne $candidate){throw 'Runtime candidate hash mismatch'}
    $initialStamp=Android 'date "+%m-%d %H:%M:%S.000"'
    $old=Android 'pidof vendor.qti.camera.provider@2.7-service_64'
    Root 'setprop ctl.restart vendor.camera-provider-2-7' | Out-Null
    $new=Wait-Provider $old
    if((Read-Hash (Root ("nsenter -t " + $new + " -m -- sha256sum '$cfg'"))) -ne $candidate){throw 'Provider namespace cannot see candidate'}
    Save "provider_before=$old provider_after=$new visible_candidate=$candidate"
    Save (Wait-CameraRegistration)
    Start-Sleep -Seconds 5
    Save (Wait-CameraRegistration)
    Save (Android "logcat -d -T '$initialStamp' -b main | grep -Ei 'DumpData.* halBufferMgrMode \(' | tail -5")
    $stamp=Android 'date "+%m-%d %H:%M:%S.000"'
    foreach($facing in @('front','back')){
        Save "lens=$facing"
        Save (Wait-CameraRegistration)
        Save (Android 'pidof cameraserver; pidof vendor.qti.camera.provider@2.7-service_64 || true')
        $observed=& $adb -s $endpoint shell -T "timeout 27 '$remote/probe' $facing" 2>&1
        $status=$LASTEXITCODE
        Save $observed
        Save "probe_exit=$status"
        for($i=0;$i -lt 18;$i++){
            $services=Android 'pidof cameraserver; pidof vendor.qti.camera.provider@2.7-service_64 || true'
            if(@($services | Where-Object { $_ -match '^\d+$' }).Count -eq 2){break}
            Start-Sleep -Milliseconds 700
        }
        Save $services
    }
    Save (Android "logcat -d -T '$stamp' -b main -b system -b crash | grep -Ei 'Failed to get buffer from stream buffer manager|Invalid Gralloc buffer|IPE.*fence|watchdog.*flush|Camera3.*watchdog|buffer.management' | tail -25")
} finally {
    if($attempted){
        $now=Root "sha256sum '$cfg'"
        if((Read-Hash $now) -eq $candidate){
            $old=(Android 'pidof vendor.qti.camera.provider@2.7-service_64 || true') -join ''
            Root "set -e; umount '$cfg'; sha256sum '$cfg'; setprop ctl.restart vendor.camera-provider-2-7" | ForEach-Object { Save $_ }
            Save ('restored_provider=' + (Wait-Provider $old))
        }
        if((Read-Hash (Root "sha256sum '$cfg'")) -ne $stock){throw 'Stock camera configuration has not been verified after cleanup'}
        Save (Wait-CameraRegistration)
    Save "restored_stock_sha256=$stock"
    }
    Root "rm -f '$remote/settings' '$remote/probe'; rmdir '$remote'; test ! -e '$remote'" | Out-Null
    Save 'temporary_files_removed=true'
}
