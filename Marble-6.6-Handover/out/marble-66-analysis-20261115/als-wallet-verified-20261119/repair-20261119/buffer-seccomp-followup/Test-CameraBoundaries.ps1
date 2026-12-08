param([ValidateSet('baseline','candidate')][string]$Stage='baseline',
      [ValidateSet('private','yuv')][string]$Format='private')
$ErrorActionPreference='Stop'
$dir='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup'
$opts=@('-d')
if((Test-Path -LiteralPath "$dir/volatile-transport.txt") -and ((& adb -d get-state 2>$null) -ne 'device')){
    $opts=@('-s',(Get-Content -LiteralPath "$dir/volatile-transport.txt" -Raw).Trim())
}
$log="$dir/camera-$Stage-$Format.log"
function Shell([string]$s) {
    $text=& adb @opts shell -T $s 2>&1
    if($LASTEXITCODE -ne 0){throw ($text -join ' ')}
    return $text
}
function Log($s){$s | Tee-Object -Append -FilePath $log}
Set-Content -LiteralPath $log -Value "$Stage $Format $([DateTime]::Now.ToString('o'))"
if((Shell 'getprop ro.product.device') -ne 'marble'){throw 'Unexpected phone'}
if((Shell 'getprop sys.user.0.ce_available') -ne 'true'){throw 'System still locked'}
if((Shell 'dumpsys -t 4 media.camera 2>/dev/null | grep -Ei "Device .* is open|Camera device .* active" | wc -l').Trim() -ne '0'){throw 'Camera in use'}
$hash=(Shell 'sha256sum /vendor/etc/camera/camxoverridesettings.txt') -split '\s+'
$expected=if($Stage -eq 'baseline'){'9452f87a668546c071d87630e76ccd95eda45de23d85541e881b765187844877'}else{'50908873f7608b863ddb2a90a8d0bcec44557ff054fd437cf382fd63ac2ce042'}
if($hash[0] -ne $expected){throw 'Unexpected active camera config'}
Log "camera_config_sha256=$expected"
$temp=(Shell 'mktemp -d /data/local/tmp/marble-camera-boundaries.XXXXXX').Trim()
if($temp -notmatch '^/data/local/tmp/marble-camera-boundaries\.[a-zA-Z0-9]{6}$'){throw 'Unexpected temporary directory'}
try{
   & adb @opts push "$dir/camera-boundaries" "$temp/probe" | Out-Null
   if($LASTEXITCODE -ne 0){throw 'Probe push failed'}
   Shell "chmod 700 '$temp/probe'"|Out-Null
   foreach($lens in @('front','back')){
      $time=Shell 'date "+%m-%d %H:%M:%S.000"'
      Log "lens=$lens started=$time"
      Log (Shell 'pidof cameraserver; pidof vendor.qti.camera.provider@2.7-service_64 || true')
      $cmd=@"
timeout 30 '$temp/probe' $lens $Format &
probe_pid=`$!
sleep 4
echo GRAPH_DURING_PREVIEW
dumpsys -t 4 media.camera 2>/dev/null | grep -Ei 'Device [0-9]+.*(open|active)|Current state:|Stream \[|Stream ID:|Format:|DataSpace:|Usage:|Buffers (produced|delivered|dequeued)|Outstanding buffers|In-flight|Frame number:|last frame|consumer name|Session configuration'
echo END_GRAPH_DURING_PREVIEW
wait `$probe_pid
echo probe_exit=`$?
"@
      Log (Shell $cmd.Replace([string][char]13,''))
      for($j=0;$j -lt 15;$j++){
          $ready=Shell 'dumpsys -t 4 media.camera 2>/dev/null | grep "^Number of camera devices:" || true'
          if($ready -match '^Number of camera devices: [1-9]'){break}
          Start-Sleep -Milliseconds 600
      }
      Log (Shell 'pidof cameraserver; pidof vendor.qti.camera.provider@2.7-service_64 || true')
      Log (Shell "logcat -d -T '$time' -b main -b system -b crash | grep -Ei 'buffer.*(fail|lost|error)|discard.*buffer|INVALID.*STREAM|Gralloc buffer|camera3.*(watchdog|timed out)|CamX.*fence|requestStreamBuffers|processCaptureResult|camera.*abort' | grep -v 'adbd.*logcat -d' | tail -65")
   }
}finally{
   Shell "rm -f '$temp/probe'; rmdir '$temp'; test ! -e '$temp'" | Out-Null
   Log 'temporary_files_removed=true'
}
