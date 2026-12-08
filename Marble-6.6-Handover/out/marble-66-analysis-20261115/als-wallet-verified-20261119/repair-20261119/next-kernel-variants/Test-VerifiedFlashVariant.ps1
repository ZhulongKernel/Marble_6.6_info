param([Parameter(Mandatory)][ValidateSet('rootless','nova')][string]$Variant,[switch]$ResumeFromFastboot,[switch]$ResumeAfterTemporarySmoke,[switch]$DiagnosticTemporaryOnly)
$ErrorActionPreference='Stop'
$fastbootExe=(Get-Command fastboot.exe -ErrorAction Stop).Source
$root='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/next-kernel-variants'
$repair='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119'
$log=if($DiagnosticTemporaryOnly){"$root/$Variant-diagnostic-temp.log"}else{"$root/$Variant-device-test.log"}
$plan=Get-Content -LiteralPath "$repair/future-one-click-inputs.json" -Raw | ConvertFrom-Json
$proof=Get-Content -LiteralPath "$root/$Variant-boot-offline/verification.json" -Raw | ConvertFrom-Json
if($proof.status -ne 'SIGNATURE_AND_PAYLOAD_VERIFIED_OFFLINE' -or !$proof.same_root_key_used_by_live_baseline -or $proof.root_flags -ne 0 -or ($proof.changed_descriptors -join ',') -ne 'boot'){throw 'Image verification is missing'}
$baseBoot=Join-Path $repair $plan.baseline.boot_a.backup
$baseVbmeta=Join-Path $repair $plan.baseline.vbmeta_a.backup
$recovery=Join-Path $repair $plan.baseline.recovery_a.backup
$boot="$root/$Variant-boot-offline/boot_a.img"
$vbmeta="$root/$Variant-boot-offline/vbmeta_a.img"
function Check-File([string]$Path, $Expected){
   if((Get-Item -LiteralPath $Path).Length -ne $Expected.bytes -or (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant() -ne $Expected.sha256){throw "File SHA-256 or length mismatch for $Path"}
}
Check-File $baseBoot $plan.baseline.boot_a
Check-File $baseVbmeta $plan.baseline.vbmeta_a
Check-File $recovery $plan.baseline.recovery_a
Check-File $boot $proof.outputs.'boot_a.img'
Check-File $vbmeta $proof.outputs.'vbmeta_a.img'
if($ResumeFromFastboot){
    $preflight=Get-Content -LiteralPath "$root/$Variant-first-fastboot-attempt.log" -Raw
    if($preflight -notmatch $plan.baseline.boot_a.sha256 -or $preflight -notmatch $plan.baseline.vbmeta_a.sha256 -or $preflight -notmatch $plan.baseline.recovery_a.sha256 -or $preflight -match 'Writing '){throw 'The previous readback does not qualify for Fastboot resume'}
    $connected=@(& $fastbootExe devices | Where-Object {$_ -match '^<DEVICE_SERIAL_1>\s+fastboot\s*$'})
    if($connected.Count -ne 1){throw 'Known Marble is unavailable in Fastboot'}
    $serial='<DEVICE_SERIAL_1>'
}else{
    $serial=(& adb -d get-serialno 2>$null).Trim()
}
if($serial -notmatch '^[a-zA-Z0-9]{6,32}$'){throw 'Physical USB unavailable'}
Set-Content -LiteralPath $log -Value "$Variant $([DateTime]::Now.ToString('o'))"
function Log($x){$x | Tee-Object -FilePath $log -Append}
function Android([string]$s){
   $out=& adb -s $serial shell -T $s 2>&1
   if($LASTEXITCODE -ne 0){throw 'Android command unsuccessful'}
   $out
}
function Root([string]$s){
   $enc=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($s+[char]10))
   Android "printf %s $enc | base64 -d | su -c /system/bin/sh"
}
function IsAndroid{ ((& adb -s $serial get-state 2>$null) -eq 'device') }
function IsFastboot{ [bool]((& $fastbootExe devices 2>$null) -match ('^'+[regex]::Escape($serial)+'\s+fastboot\s*$')) }
function WaitAndroid([int]$secs){
   $until=(Get-Date).AddSeconds($secs)
   do{
     if(IsAndroid){try{if((Android 'getprop sys.boot_completed') -eq '1'){return}}catch{}}
     if(IsFastboot){throw 'Returned to Fastboot before Android boot'}
     Start-Sleep -Seconds 1
   }while((Get-Date) -lt $until)
   throw 'Android USB or boot unavailable'
}
function Fastboot([string[]]$Arguments){
  $result=& $fastbootExe -s $serial @Arguments 2>&1
  $code=$LASTEXITCODE
  Log $result
  if($code -ne 0){throw "Fastboot command failed ($($Arguments[0]))"}
}
function EnsureFastboot {
   if(!(IsFastboot)){
     if(!(IsAndroid)){throw 'Physical access to Fastboot needed'}
     & adb -s $serial reboot bootloader
   }
   $until=(Get-Date).AddSeconds(29)
   do{if(IsFastboot){break}; Start-Sleep -Milliseconds 750}while((Get-Date) -lt $until)
   if(!(IsFastboot)){throw 'No Fastboot USB device'}
   foreach($check in @(@('product','marble'),@('current-slot','a'),@('is-userspace','no'))){
     $out=& $fastbootExe -s $serial getvar $check[0] 2>&1
     if($LASTEXITCODE -ne 0 -or ($out -join ' ') -notmatch ($check[0]+':\s*'+$check[1]+'\b')){throw 'Fastboot target identity check failed'}
     Log $out
   }
}
function ExpectedPartitions {
   $live=Root 'sha256sum /dev/block/by-name/boot_a /dev/block/by-name/vbmeta_a /dev/block/by-name/recovery_a /vendor/etc/camera/camxoverridesettings.txt'
   $wanted=@($plan.baseline.boot_a.sha256,$plan.baseline.vbmeta_a.sha256,$plan.baseline.recovery_a.sha256,'9452f87a668546c071d87630e76ccd95eda45de23d85541e881b765187844877')
   if($live.Count -ne $wanted.Count){throw 'Incomplete original partition readback'}
   for($i=0;$i -lt $wanted.Count;$i++){if(($live[$i] -split '\s+')[0] -ne $wanted[$i]){throw 'Original partitions or camera config differ'}}
   Log $live
}
function ExpectedBuild {
   $running=(Android 'cat /proc/version') -join ' '
   if($running -notmatch '\(build@marble\)' -or $running -notmatch '#3 SMP'){throw 'Running kernel version does not match new build metadata'}
   $expected=(Get-Content -LiteralPath "$root/$Variant-expected-proc-version.txt" -Raw).Trim()
   Log $running
   if($running.Trim() -cne $expected){Log ('expected_banner='+$expected);throw 'Kernel build banner does not match the specific candidate'}
}
if(!$ResumeFromFastboot){if((Android 'getprop ro.product.device') -ne 'marble' -or (Android 'getprop ro.boot.slot_suffix') -ne '_a'){throw 'Wrong device'}; ExpectedPartitions}

$planned="none"
try{
   if($ResumeAfterTemporarySmoke){
       if(!$ResumeFromFastboot){throw 'Expected Fastboot resume'}
       $smoke=Get-Content -LiteralPath "$root/$Variant-temp-smoke.log" -Raw
       $banner=(Get-Content -LiteralPath "$root/$Variant-expected-proc-version.txt" -Raw).Trim()
       if($smoke -notmatch 'temporary_boot_smoke_passed=true' -or !$smoke.Contains($banner) -or $smoke -match 'Writing '){throw 'Temporary smoke evidence does not match current candidate'}
       EnsureFastboot
       Log 'prior_temporary_boot_verified=true'
   }else{
   $planned="ram"
   EnsureFastboot
   Fastboot @('boot',$boot)
   Start-Sleep -Seconds 5
   WaitAndroid 110
   ExpectedBuild
   Log 'temporary_boot_smoke_passed=true'
   if(!$DiagnosticTemporaryOnly){EnsureFastboot}
   }
   if(!$DiagnosticTemporaryOnly){
   $planned="flash"
   Fastboot @('flash','boot_a',$boot)
   Fastboot @('flash','vbmeta_a',$vbmeta)
   Fastboot @('reboot')
   Start-Sleep -Seconds 5
   WaitAndroid 115
   ExpectedBuild
   }
   Log "awaiting_user_unlock=$Variant"
   $deadline=(Get-Date).AddSeconds(270)
   do{try{if((Android 'getprop sys.user.0.ce_available') -eq 'true'){break}}catch{};Start-Sleep -Seconds 2}while((Get-Date) -lt $deadline)
   if((Android 'getprop sys.user.0.ce_available') -ne 'true'){throw 'User storage unlock not available'}
   Log 'android_and_user_storage_ready=true'
   Log (Android 'service check media.camera; service check media.audio_flinger; service check sensorservice; service check nfc; getprop sys.boot_completed')
   if($Variant -eq 'rootless'){Log (Android 'if command -v su >/dev/null; then su -c id 2>/dev/null || true; else echo su_command_not_present; fi')}
   if($DiagnosticTemporaryOnly){
      try{
        & "$root/Test-VariantCameraMatrix.ps1" -Serial $serial -Variant $Variant -Diagnostic | ForEach-Object { Log $_ }
        Log 'temporary_diagnostic_camera_matrix_passed=true'
      }catch{Log ("temporary_camera_matrix_failure="+$_.Exception.Message)}
   }else{
      & "$root/Test-VariantCameraMatrix.ps1" -Serial $serial -Variant $Variant | ForEach-Object { Log $_ }
      Log 'disk_boot_camera_matrix_passed=true'
   }
   & "$root/Test-SilentHardware.ps1" -Serial $serial -Variant $Variant | ForEach-Object { Log $_ }
   Log 'audio_and_sensor_probe_passed=true'
   if($Variant -eq 'nova'){
      & "$root/Test-NovaManager.ps1" -Serial $serial | ForEach-Object { Log $_ }
      Log 'nova_manager_ui_status_captured=true'
   }
}finally{
   if($planned -eq "flash"){
      Log 'starting_original_flash_restore=true'
      EnsureFastboot
      Fastboot @('flash','boot_a',$baseBoot)
      Fastboot @('flash','vbmeta_a',$baseVbmeta)
   }
   if($planned -ne "none"){
      if(IsFastboot) {Fastboot @('reboot')}
      elseif(IsAndroid) {& adb -s $serial reboot}
      else {throw 'Original boot requires the user to expose FASTBOOT over USB'}
      Start-Sleep -Seconds 5
      WaitAndroid 115
      ExpectedPartitions
      Log 'original_boot_and_recovery_a_verified=true'
   }
}
