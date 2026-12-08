$ErrorActionPreference='Stop'
$serial='<DEVICE_SERIAL_1>'
$binary='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/hyperos-regression-20261119/quiet-camera-private'
$log='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/hyperos-regression-20261119/private-camera-resumed.txt'
function Android([string]$line) {
 $text=adb -s $serial shell $line 2>&1
 if($LASTEXITCODE -ne 0){throw 'Android shell unavailable or command rejected'}
 return $text
}
if((Android 'getprop ro.product.device').Trim() -ne 'marble'){throw 'Unexpected device'}
if((Android 'getprop sys.user.0.ce_available').Trim() -ne 'true'){throw 'Android is waiting for unlock'}
$busy=Android 'dumpsys -t 4 media.camera | grep -Ei "Device .* is open|Camera device .* active" | wc -l'
if($busy.Trim() -ne '0'){throw 'Camera already in use'}
if((Get-FileHash -LiteralPath $binary -Algorithm SHA256).Hash.ToLowerInvariant() -ne '9fffe81c8e58012c34ef97dbd9e5558e8f641e0f679a9216d30309f502b51b22'){throw 'Native camera probe hash mismatch'}
$directory=(Android 'mktemp -d /data/local/tmp/marble-camera-private.XXXXXX').Trim()
if($directory -notmatch '^/data/local/tmp/marble-camera-private\.[A-Za-z0-9]{6}$'){throw 'Unexpected temporary directory'}
"temporary_path=$directory" | Tee-Object -FilePath $log
try{
 adb -s $serial push $binary "$directory/probe"
 if($LASTEXITCODE -ne 0){throw 'PRIVATE probe upload failed'}
 Android "chmod 700 '$directory/probe'" | Out-Null
 foreach($mode in @('front','back')){
   Android 'date "+%m-%d %H:%M:%S"; pidof cameraserver; pidof vendor.qti.camera.provider@2.7-service_64' | Tee-Object -Append -FilePath $log
   "requested=$mode" | Tee-Object -Append -FilePath $log
   adb -s $serial shell "timeout 27 '$directory/probe' $mode" 2>&1 | Tee-Object -Append -FilePath $log
   "result_exit=$LASTEXITCODE" | Tee-Object -Append -FilePath $log
   $until=(Get-Date).AddSeconds(13)
   do {
    $pids = Android 'pidof cameraserver; pidof vendor.qti.camera.provider@2.7-service_64 || true'
    if(@($pids | Where-Object {$_ -match '^\d+$'}).Count -eq 2){break}
    Start-Sleep -Milliseconds 750
   }while((Get-Date) -lt $until)
   $pids | Tee-Object -Append -FilePath $log
 }
} finally {
 Android "rm -f '$directory/probe' && rmdir '$directory' && test ! -e '$directory'"
}

