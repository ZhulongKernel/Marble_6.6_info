param([Parameter(Mandatory)][string]$Serial,[Parameter(Mandatory)][ValidateSet('baseline','rootless','nova')][string]$Variant)
$ErrorActionPreference='Stop'
$base='<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/next-kernel-variants'
$file="$base/silent-hardware-probe"
if((Get-FileHash -LiteralPath $file).Hash.ToLowerInvariant() -ne '40e78a9e283d8d9c635d6ecd989a9ed6c9e50a49b1145f0a9a24715c885d5c3a'){throw 'Quiet hardware probe hash mismatch'}
$tmp=(& adb -s $Serial shell 'mktemp -d /data/local/tmp/marble-hardware-check.XXXXXX').Trim()
if($tmp -notmatch '^/data/local/tmp/marble-hardware-check\.[a-zA-Z0-9]{6}$'){throw 'Unexpected temporary directory'}
try{
   & adb -s $Serial push $file "$tmp/probe" | Out-Null
   if($LASTEXITCODE -ne 0){throw 'Hardware probe transfer failed'}
   $captured=& adb -s $Serial shell "chmod 700 '$tmp/probe'; timeout 18 '$tmp/probe'" 2>&1
   $code=$LASTEXITCODE
   $captured | Tee-Object -FilePath "$base/$Variant-hardware-probe.txt"
   if($code -ne 0){throw 'Hardware probe failed'}
}
finally{
   & adb -s $Serial shell "rm -f '$tmp/probe'; rmdir '$tmp'; test ! -e '$tmp'" | Out-Null
}
