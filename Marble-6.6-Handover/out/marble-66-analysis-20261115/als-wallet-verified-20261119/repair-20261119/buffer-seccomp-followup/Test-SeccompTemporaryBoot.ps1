$ErrorActionPreference='Stop'
$w='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119'
$log="<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup/seccomp-temporary-boot-and-restore.log"
$serial=(& adb -d get-serialno 2>$null).Trim()
if($serial -notmatch '^[a-zA-Z0-9]{6,32}$'){throw 'Physical USB unavailable'}
$expected='e64e318a5956de26bb688bc42218b1610c82c000'
$image="$w/seccomp-boot-offline/boot_a.img"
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
function Notes{ ((Root 'od -An -v -tx1 /sys/kernel/notes') -join '') -replace '\s','' }
function IsAndroid{ ((& adb -s $serial get-state 2>$null) -eq 'device') }
function IsFastboot{ [bool]((& fastboot devices 2>$null) -match ('^'+[regex]::Escape($serial)+'\s+fastboot\s*$')) }
function WaitBoot([int]$seconds){
   $until=(Get-Date).AddSeconds($seconds)
   do{
      if(IsAndroid){try{if((Android 'getprop sys.boot_completed') -eq '1'){return $true}}catch{}}
      if(IsFastboot){return $false}
      Start-Sleep -Milliseconds 950
   }while((Get-Date) -lt $until)
   $false
}
function CheckPartitions{
   $results=Root 'sha256sum /dev/block/by-name/boot_a /dev/block/by-name/vbmeta_a'
   if($results.Count -ne 2 -or $results[0] -notmatch '^a5cabaccd441e3a20712c8bdae99ce64bd9f476a48d0ca075c6ba52869945dda' -or $results[1] -notmatch '^c67f1b0f32b4f814030b3c6746ea6a9789f57e48b27483f7bdb80a3bcb6743ca'){throw 'Boot chain hashes no longer match baselines'}
   Log $results
}
function Snapshot([string]$name){
   $report=Root "echo ANDROID_BOOTED; getprop sys.boot_completed; echo USER_STORAGE_UNLOCKED; getprop sys.user.0.ce_available; echo KERNEL; uname -a; echo SECCOMP_WARNING_COUNT; dmesg | grep -c 'at kernel/seccomp.c:.*seccomp_filter_release' || true; echo MANAGER_SPAWNS; dmesg | grep 'KernelSU:.*install fd for manager' | tail -12; echo STORED_CRASH_LOGS; ls /sys/fs/pstore"
   $report | Set-Content -LiteralPath "<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup/$name" -Encoding utf8
   Log $report
}
Set-Content -LiteralPath $log -Value ('Temporary boot only ' + [DateTime]::UtcNow.ToString('o')) -Encoding utf8
if((Android 'getprop ro.product.device') -ne 'marble' -or (Android 'getprop ro.boot.slot_suffix') -ne '_a'){throw 'Unexpected Android device'}
if((Get-FileHash -LiteralPath $image).Hash.ToLowerInvariant() -ne '561e3d5b2a26241852937165ba2481c0cd29393d66d02585b37b9d539f61eb5c'){throw 'Candidate SHA256 mismatch'}
if((Root "sha256sum /vendor/etc/camera/camxoverridesettings.txt") -notmatch '^9452f87a668546c071d87630e76ccd95eda45de23d85541e881b765187844877'){throw 'Camera pre-test baseline is not restored'}
CheckPartitions
$before=Notes
if($before.Length -lt 80 -or $before.Contains($expected)){throw 'Running kernel identity could not be distinguished'}
$sent=$false
try{
   & adb -s $serial reboot bootloader
   if($LASTEXITCODE -ne 0){throw 'Reboot command failed'}
   $until=(Get-Date).AddSeconds(30)
   do{if(IsFastboot){break}; Start-Sleep -Milliseconds 750}while((Get-Date) -lt $until)
   if(!(IsFastboot)){throw 'No Fastboot USB device'}
   foreach($check in @(@('product','marble'),@('current-slot','a'),@('is-userspace','no'))){
     $out=& fastboot -s $serial getvar $check[0] 2>&1
     if($LASTEXITCODE -ne 0 -or ($out -join ' ') -notmatch ($check[0]+':\s*'+$check[1]+'\b')){throw 'Fastboot target identity check failed'}
     Log $out
   }
   $sent=$true
   $out=& fastboot -s $serial boot $image 2>&1
   $status=$LASTEXITCODE
   Log $out
   if($status -ne 0){throw 'Fastboot did not accept temporary image'}
   Start-Sleep -Seconds 5
   if(!(WaitBoot 100)){throw 'Temporary Android did not finish booting'}
   if(!(Notes).Contains($expected)){throw 'Temporary kernel Build ID mismatch'}
   Log "temporary_build_id=$expected"
   CheckPartitions
   $comparison='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup'
   $baseline=Get-Content -LiteralPath "$comparison/seccomp-baseline-runtime.txt" -Raw
   if(($baseline -notmatch '(?m)^new_manager_spawns=3\r?$') -or ($baseline -notmatch '(?m)^new_seccomp_warnings=3\r?$')){throw 'Baseline reproduction missing'}
   Snapshot 'seccomp-live-candidate.txt'
   Log 'awaiting_candidate_user_unlock=true'
   $lockedUntil=(Get-Date).AddSeconds(125)
   do { if((Android 'getprop sys.user.0.ce_available') -eq 'true'){break}; Start-Sleep -Seconds 2 }while((Get-Date) -lt $lockedUntil)
   if((Android 'getprop sys.user.0.ce_available') -ne 'true'){throw 'Candidate was not unlocked in the test window'}
   & "$comparison/Test-SeccompManager.ps1" -Stage candidate
   $evidence=Get-Content -LiteralPath "$comparison/seccomp-candidate-runtime.txt" -Raw
   if(($evidence -notmatch '(?m)^new_manager_spawns=3\r?$') -or ($evidence -notmatch '(?m)^new_seccomp_warnings=0\r?$')){throw 'Candidate did not pass the matched comparison'}
   Log 'matched_manager_launch_test_passed=true'
   Snapshot 'seccomp-live-candidate-after-observation.txt'
}finally{
   if($sent -and (IsAndroid)){
     try{Root "dmesg | grep -Ei 'seccomp_filter_release|Kernel panic|Oops:|KernelSU:.*install fd for manager' | tail -40" | Set-Content -LiteralPath "<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup/seccomp-live-kernel-events.txt" -Encoding utf8}catch{}
   }
   $reboot=$false
   if(IsFastboot){
      $out=& fastboot -s $serial reboot 2>&1
      $reboot=($LASTEXITCODE -eq 0)
      Log $out
   }elseif($sent -and (IsAndroid)){
      & adb -s $serial reboot
      $reboot=($LASTEXITCODE -eq 0)
   }
   if($reboot){
     Start-Sleep -Seconds 5
     if(!(WaitBoot 100)){throw 'Original boot needs device access'}
     if((Notes) -ne $before){throw 'Original kernel identity not recovered'}
     CheckPartitions
     Snapshot 'seccomp-live-restored.txt'
     Log 'original_boot_recovered=true'
   }elseif($sent){throw 'Device connection needed to restore original boot'}
}
