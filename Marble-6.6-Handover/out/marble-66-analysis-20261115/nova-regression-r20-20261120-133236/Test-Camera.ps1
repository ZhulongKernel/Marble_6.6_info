param([Parameter(Mandatory)][string]$Serial,[Parameter(Mandatory)][ValidateSet('rootless','nova')][string]$Variant,[switch]$Diagnostic)
$ErrorActionPreference='Stop'
$root='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/next-kernel-variants'
$inputs='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup'
function Invoke-Android([string]$Command) {
   $reply=& adb -s $Serial shell -T $Command 2>&1
   if($LASTEXITCODE -ne 0){throw ($reply -join ' ')}
   $reply
}
$busy=Invoke-Android 'dumpsys -t 4 media.camera 2>/dev/null | grep -Ei "Device .* is open|Camera device .* active" | wc -l'
if($busy.Trim() -ne '0'){throw 'Camera in use'}
$binary="$inputs/camera-boundaries-with-binder"
if((Get-FileHash -LiteralPath $binary).Hash.ToLowerInvariant() -ne '3039cf45dea4ea89b14298b1e9909d6d743ff7ef8f44f3d3784fbbec743cec60'){throw 'Corrected probe hash mismatch'}
$temp=(Invoke-Android 'mktemp -d /data/local/tmp/marble-seccomp-camera.XXXXXX').Trim()
if($temp -notmatch '^/data/local/tmp/marble-seccomp-camera\.[A-Za-z0-9]{6}$'){throw 'Unexpected temporary path'}
try{
   & adb -s $Serial push $binary "$temp/probe"
   if($LASTEXITCODE -ne 0){throw 'Probe upload failed'}
   $runner=if($Diagnostic){"$root/camera-boundaries-diagnostic.sh"}else{"$inputs/camera-boundaries-background.sh"}
   & adb -s $Serial push $runner "$temp/run.sh"
   if($LASTEXITCODE -ne 0){throw 'Probe runner upload failed'}
   Invoke-Android "chmod 700 '$temp/probe'; nohup sh -c 'sh $temp/run.sh $temp private > $temp/private.txt 2>&1; sh $temp/run.sh $temp yuv > $temp/yuv.txt 2>&1' </dev/null >'$temp/batch.log' 2>&1 &" | Out-Null
   $until=(Get-Date).AddSeconds(130)
   $complete=$false
   do{
      try{
        $state=Invoke-Android "grep '^measurement_complete=true$' '$temp/private.txt' '$temp/yuv.txt' 2>/dev/null || true"
        if(@($state).Count -eq 2){$complete=$true;break}
      }catch{}
      Start-Sleep -Seconds 3
   }while((Get-Date) -lt $until)
   $failures=@()
   foreach($format in @('private','yuv')){
      $report=Invoke-Android "cat '$temp/$format.txt'"
      $prefix=if($Diagnostic){"$Variant-diagnostic"}else{$Variant}
      $report | Set-Content -LiteralPath "<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/nova-regression-r20-20261120-133236/$prefix-camera-$format.txt" -Encoding utf8
      $report | Where-Object {$_ -match '^(==|configuration|binder|camera=|stages|probe_exit|measurement_complete)'}
      if(@($report | Where-Object {$_ -eq 'probe_exit=0'}).Count -ne 2){$failures += "$format preview failed"}
      if(@($report | Where-Object {$_ -match '^stages .*failed=0 lost=0 .*hardware_buffers=[1-9]'}).Count -ne 2){$failures += "$format frame counters failed"}
   }
   if(!$complete){throw 'Camera matrix did not complete'}
   if($failures.Count){throw ($failures -join ', ')}
}finally{
    Invoke-Android "rm -f '$temp/probe' '$temp/run.sh' '$temp/private.txt' '$temp/yuv.txt' '$temp/batch.log'; rmdir '$temp'; test ! -e '$temp'" | Out-Null
}
