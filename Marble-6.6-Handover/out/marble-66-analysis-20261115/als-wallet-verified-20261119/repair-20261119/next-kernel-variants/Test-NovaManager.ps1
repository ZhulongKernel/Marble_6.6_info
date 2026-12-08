param([Parameter(Mandatory)][string]$Serial)
$ErrorActionPreference='Stop'
$root='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/next-kernel-variants'
$pkg='com.sukisu.nova'
$apk="$root/SukiSU_Nova_v3.0.0_35000-arm64-v8a-release.apk"
$cert="$root/public-signing-material/nova-manager-release-cert.der"
if((Get-FileHash -LiteralPath $apk).Hash.ToLowerInvariant() -ne '1202adb835a64d8b3df703da7884a2966f8728c131cffb29fb5f48d31d81ac85' -or (Get-FileHash -LiteralPath $cert).Hash.ToLowerInvariant() -ne '947ae944f3de4ed4c21a7e4f7953ecf351bfa2b36239da37a34111ad29993eef'){throw 'Official Nova APK or release certificate mismatch'}
$log="$root/nova-manager-device-test.txt"
$already=(& adb -s $Serial shell "pm path $pkg 2>/dev/null || true") -match '^package:'
$installedByTest=$false
try{
   if(!$already){
       $output=& adb -s $Serial install --no-streaming $apk 2>&1
       $code=$LASTEXITCODE
       $output | Tee-Object -FilePath $log
       if($code -ne 0 -or ($output -join ' ') -notmatch '\bSuccess\b'){throw 'Official Nova manager installation failed'}
       $installedByTest=$true
   }
   $exists=& adb -s $Serial shell "pm path --user 0 $pkg"
   if($exists -notmatch '^package:'){throw 'Manager was not installed for the active Android user'}
   $entry='com.sukisu.nova/com.sukisu.nova.ui.jtrncdxzsyqActivityAliasDefaultStatic'
   $output=& adb -s $Serial shell "am start -W --user 0 -n $entry" 2>&1
   $code=$LASTEXITCODE
   $output | Tee-Object -FilePath $log -Append
   if($code -ne 0 -or ($output -join ' ') -notmatch 'Status: ok'){
       $entry='com.sukisu.nova/com.sukisu.nova.ui.jtrncdxzsyqActivity'
       $output=& adb -s $Serial shell "am start -W --user 0 -n $entry" 2>&1
       $code=$LASTEXITCODE
       $output | Tee-Object -FilePath $log -Append
       if($code -ne 0 -or ($output -join ' ') -notmatch 'Status: ok'){throw 'Official manager could not launch'}
   }
   $pidText=& adb -s $Serial shell "pidof $pkg || true"
   if($pidText -notmatch '^\d+$'){throw 'Official manager process missing'}
   "nova_manager_pid=$pidText" | Tee-Object -FilePath $log -Append
   $dir=(& adb -s $Serial shell 'mktemp -d /data/local/tmp/marble-nova-manager.XXXXXX').Trim()
   if($dir -notmatch '^/data/local/tmp/marble-nova-manager\.[a-zA-Z0-9]{6}$'){throw 'Unexpected temporary path'}
   try {
      & adb -s $Serial shell "uiautomator dump '$dir/ui.xml'" | Out-Null
      if($LASTEXITCODE -eq 0) {
         [xml]$ui=((& adb -s $Serial shell "cat '$dir/ui.xml'") -join '')
         $nodes=$ui.SelectNodes("//node[@package='$pkg']")
         $strings=@($nodes | ForEach-Object { @($_.GetAttribute('text'),$_.GetAttribute('content-desc')) } |
               Where-Object {$_ -match 'KernelSU|SukiSU|Nova|运行|工作|版本|支持|Kernel|Working|running|supported'})
         $strings | Sort-Object -Unique | Tee-Object -FilePath $log -Append
      }
   }finally{& adb -s $Serial shell "rm -f '$dir/ui.xml'; rmdir '$dir'" | Out-Null}
}finally{
   if($installedByTest){
       & adb -s $Serial uninstall $pkg 2>&1 | Tee-Object -FilePath $log -Append
   }
}
