[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Sdk,
    [Parameter(Mandatory)][string]$Jdk,
    [Parameter(Mandatory)][string]$OutputDir,
    [Parameter(Mandatory)][string]$SigningDir
)

$ErrorActionPreference = 'Stop'
$source = $PSScriptRoot
$tools = Join-Path $Sdk 'build-tools/35.0.0'
$android = Join-Path $Sdk 'platforms/android-35/android.jar'
$java = Join-Path $Jdk 'bin/java.exe'
$javac = Join-Path $Jdk 'bin/javac.exe'
$jar = Join-Path $Jdk 'bin/jar.exe'
$keytool = Join-Path $Jdk 'bin/keytool.exe'
$aapt = Join-Path $tools 'aapt2.exe'
$align = Join-Path $tools 'zipalign.exe'
$d8 = Join-Path $tools 'lib/d8.jar'
$signer = Join-Path $tools 'lib/apksigner.jar'
foreach ($dependency in @($android, $java, $javac, $jar, $keytool, $aapt, $align, $d8, $signer)) {
    if (!(Test-Path -LiteralPath $dependency -PathType Leaf)) { throw "Missing tool: $dependency" }
}

function Invoke-Tool([string]$Command, [string[]]$Arguments) {
    & $Command @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$([IO.Path]::GetFileName($Command)) exited with code $LASTEXITCODE" }
}

New-Item -ItemType Directory -Path $OutputDir, $SigningDir -Force | Out-Null
$output = (Resolve-Path -LiteralPath $OutputDir).Path
$signing = (Resolve-Path -LiteralPath $SigningDir).Path
$apk = Join-Path $output 'Marble-Sleep-Logger-v1.0.0.apk'
if (Test-Path -LiteralPath $apk) { throw "APK already exists: $apk" }
$work = Join-Path $output ('.build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$keystore = Join-Path $signing 'marble-sleep-logger.p12'
$secret = Join-Path $signing 'marble-sleep-logger.dpapi'

try {
    if ((Test-Path -LiteralPath $keystore) -ne (Test-Path -LiteralPath $secret)) {
        throw 'Incomplete APK signing credentials'
    }
    if (!(Test-Path -LiteralPath $keystore)) {
        $bytes = [byte[]]::new(32)
        $generator = [Security.Cryptography.RandomNumberGenerator]::Create()
        try { $generator.GetBytes($bytes) } finally { $generator.Dispose() }
        $env:MARBLE_SLEEP_APK_PASS = [Convert]::ToBase64String($bytes)
        Invoke-Tool $keytool @('-genkeypair','-storetype','PKCS12','-keyalg','RSA','-keysize','3072',
            '-validity','9125','-alias','marble-sleep-logger','-dname','CN=Marble Sleep Logger',
            '-keystore',$keystore,'-storepass:env','MARBLE_SLEEP_APK_PASS','-noprompt')
        ConvertTo-SecureString $env:MARBLE_SLEEP_APK_PASS -AsPlainText -Force |
            ConvertFrom-SecureString | Set-Content -LiteralPath $secret -NoNewline
    } else {
        $protected = ConvertTo-SecureString (Get-Content -LiteralPath $secret -Raw)
        $env:MARBLE_SLEEP_APK_PASS = [System.Net.NetworkCredential]::new('', $protected).Password
    }

    $compiled = Join-Path $work 'res.zip'
    $resources = Join-Path $work 'resources.apk'
    $generated = Join-Path $work 'generated'
    $classes = Join-Path $work 'classes'
    $dex = Join-Path $work 'dex'
    New-Item -ItemType Directory -Path $generated,$classes,$dex | Out-Null
    Invoke-Tool $aapt @('compile','--dir',(Join-Path $source 'res'),'-o',$compiled)
    Invoke-Tool $aapt @('link','-I',$android,'--manifest',(Join-Path $source 'AndroidManifest.xml'),
        '--java',$generated,'-o',$resources,$compiled)
    $sources = @(Get-ChildItem (Join-Path $source 'src'),$generated -Recurse -Filter '*.java' -File |
        ForEach-Object FullName)
    Invoke-Tool $javac (@('-encoding','UTF-8','--release','8','-classpath',$android,'-d',$classes) + $sources)
    $classJar = Join-Path $work 'classes.jar'
    Invoke-Tool $jar @('cf',$classJar,'-C',$classes,'.')
    Invoke-Tool $java @('-cp',$d8,'com.android.tools.r8.D8','--min-api','28','--lib',$android,'--output',$dex,$classJar)
    Invoke-Tool $jar @('uf',$resources,'-C',$dex,'classes.dex')
    $aligned = Join-Path $work 'aligned.apk'
    $signed = Join-Path $work 'signed.apk'
    Invoke-Tool $align @('-f','4',$resources,$aligned)
    Invoke-Tool $java @('-jar',$signer,'sign','--ks',$keystore,'--ks-key-alias','marble-sleep-logger',
        '--ks-pass','env:MARBLE_SLEEP_APK_PASS','--out',$signed,$aligned)
    Invoke-Tool $align @('-c','4',$signed)
    Invoke-Tool $java @('-jar',$signer,'verify','--verbose','--print-certs',$signed)
    Invoke-Tool $aapt @('dump','badging',$signed)
    Move-Item -LiteralPath $signed -Destination $apk
    Get-FileHash -LiteralPath $apk -Algorithm SHA256
} finally {
    Remove-Item Env:MARBLE_SLEEP_APK_PASS -ErrorAction SilentlyContinue
    $resolved = (Resolve-Path -LiteralPath $work).Path
    if ([IO.Path]::GetDirectoryName($resolved) -eq $output -and [IO.Path]::GetFileName($resolved).StartsWith('.build-')) {
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}
