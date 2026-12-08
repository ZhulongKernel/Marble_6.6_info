[CmdletBinding()]
param (
    [Parameter(Mandatory)][string]$Sdk,
    [Parameter(Mandatory)][string]$OutputDir,
    [Parameter(Mandatory)][string]$DebugKeystore,
    [string]$Aapt2,
    [switch]$FirstFrame
)

$ErrorActionPreference = 'Stop'
$tools = Join-Path $Sdk 'build-tools/35.0.0'
$android = Join-Path $Sdk 'platforms/android-35/android.jar'
$source = $PSScriptRoot
$java = (Get-Command java.exe).Source
$jdk = Split-Path -Parent $java
$javac = Join-Path $jdk 'javac.exe'
$jar = Join-Path $jdk 'jar.exe'
$aapt = if ($Aapt2) { $Aapt2 } else { Join-Path $tools 'aapt2.exe' }
$align = Join-Path $tools 'zipalign.exe'
$d8 = Join-Path $tools 'lib/d8.jar'
$signer = Join-Path $tools 'lib/apksigner.jar'
foreach ($file in @($android, $javac, $jar, $aapt, $align, $d8, $signer, $DebugKeystore)) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing file: $file" }
}

function Invoke-Tool([string]$Command, [string[]]$Arguments) {
    & $Command @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$([IO.Path]::GetFileName($Command)) exited with $LASTEXITCODE" }
}

New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
$output = (Resolve-Path -LiteralPath $OutputDir).Path
$apkName = if ($FirstFrame) { 'Skyward-Product-WebView-first-frame.apk' } else { 'Skyward-System-WebView-0.1.0-test.apk' }
$final = Join-Path $output $apkName
if (Test-Path -LiteralPath $final) { throw "Already exists: $final" }
$work = Join-Path $output ('.build-webview-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
try {
    $apk = Join-Path $work 'resources.apk'
    $resources = Join-Path $work 'res'
    $classes = Join-Path $work 'classes'
    $dex = Join-Path $work 'dex'
    New-Item -ItemType Directory -Path $classes, $dex, $resources | Out-Null
    $strings = Join-Path $source 'res/values/strings.xml'
    Invoke-Tool $aapt @('compile',$strings,'-o',$resources)
    $manifest = if ($FirstFrame) { 'FirstFrameManifest.xml' } else { 'AndroidManifest.xml' }
    Invoke-Tool $aapt @('link','-I',$android,'--manifest',(Join-Path $source $manifest),
        '-o',$apk,(Join-Path $resources 'values_strings.arsc.flat'))
    $activity = if ($FirstFrame) { 'FrameProbeActivity.java' } else { 'BrowserActivity.java' }
    $sources = @(Join-Path $source "src/org/skyward/webview/$activity")
    Invoke-Tool $javac (@('-encoding','UTF-8','--release','8','-classpath',$android,'-d',$classes) + $sources)
    $classJar = Join-Path $work 'classes.jar'
    Invoke-Tool $jar @('cf',$classJar,'-C',$classes,'.')
    Invoke-Tool $java @('-cp',$d8,'com.android.tools.r8.D8','--min-api','29','--lib',$android,'--output',$dex,$classJar)
    Invoke-Tool $jar @('uf',$apk,'-C',$dex,'classes.dex')
    $aligned = Join-Path $work 'aligned.apk'
    $signed = Join-Path $work 'signed.apk'
    Invoke-Tool $align @('-f','4',$apk,$aligned)
    Invoke-Tool $java @('-jar',$signer,'sign','--ks',$DebugKeystore,'--ks-key-alias','androiddebugkey',
        '--ks-pass','pass:android','--out',$signed,$aligned)
    Invoke-Tool $align @('-c','4',$signed)
    Invoke-Tool $java @('-jar',$signer,'verify','--verbose',$signed)
    Invoke-Tool $aapt @('dump','badging',$signed)
    Move-Item -LiteralPath $signed -Destination $final
    Get-FileHash -LiteralPath $final -Algorithm SHA256
} finally {
    $resolved = (Resolve-Path -LiteralPath $work).Path
    if ([IO.Path]::GetDirectoryName($resolved) -eq $output -and
        [IO.Path]::GetFileName($resolved).StartsWith('.build-webview-')) {
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}
