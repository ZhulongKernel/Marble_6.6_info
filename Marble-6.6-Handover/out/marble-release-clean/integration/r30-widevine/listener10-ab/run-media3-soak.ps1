$ErrorActionPreference='Stop'
$a='C:/adb/platform-tools/adb.exe'
$serial='<DEVICE_SERIAL_1>'
$pkg='org.zeroarch.marble.soak'
$component="$pkg/.PlaybackActivity"
$out=Join-Path $PSScriptRoot 'device-E-followup'
$apk=Join-Path $PSScriptRoot 'media3-soak/build/outputs/apk/debug/MarbleWidevineSoak-debug.apk'
$tunnel=Join-Path $PSScriptRoot 'drm-hw-probe/tls-test-tunnel.py'
$port='tcp:38427'
$sample=@'
set -eu
printf 'uptime '; cut -d' ' -f1 /proc/uptime
for f in /sys/kernel/dmabuf/buffers/*; do
    read -r name < "$f/exporter_name" 2>/dev/null || continue
    case "$name" in
        *secure*|*qtee*)
            read -r size < "$f/size" 2>/dev/null || continue
            printf '%s %s\n' "$name" "$size"
            ;;
    esac
done | awk '{ n[$1]++; b[$1]+=$2 } END { for (name in n) print name, n[name], b[name]; }' | sort
'@
function SaveDma($phase) {
    Add-Content -Encoding utf8 "$out/soak-dmabuf.txt" $phase
    $sample | & $a -s $serial shell "su -c 'sh -s'" | Add-Content -Encoding utf8 "$out/soak-dmabuf.txt"
    if ($LASTEXITCODE) { throw 'DMA-BUF sample failed' }
}
function InvokeAdb([string[]]$arguments) {
    & $a -s $serial @arguments
    if ($LASTEXITCODE) { throw "ADB failed on $($arguments[0])" }
}
if (-not (Test-Path -LiteralPath $apk)) { throw "Missing $apk" }
if ((& $a -s $serial shell pm path $pkg) -match '^package:') { throw 'Test package already installed' }
if ((InvokeAdb @('reverse','--list')) -match 'tcp:38427') { throw 'Test port already configured' }
$proxy=Start-Process -FilePath '<WIN_HOME>/AppData/Local/Programs/Python/Python314/python.exe' -ArgumentList @('-B',('"' + $tunnel + '"'),'--port','38427') -RedirectStandardOutput "$out/soak-tunnel.log" -RedirectStandardError "$out/soak-tunnel-errors.log" -WindowStyle Hidden -PassThru
$mapped=$false
$installed=$false
try {
    for ($i=0; $i -lt 25; $i++) {
        if ($proxy.HasExited) { throw 'TLS tunnel exited' }
        if (Select-String -Quiet -LiteralPath "$out/soak-tunnel.log" -Pattern 'tunnel ready') { break }
        Start-Sleep -Milliseconds 200
    }
    if (-not (Select-String -Quiet -LiteralPath "$out/soak-tunnel.log" -Pattern 'tunnel ready')) { throw 'TLS tunnel not ready' }
    InvokeAdb @('reverse',$port,$port)
    $mapped=$true
    InvokeAdb @('install','--user','0',$apk)
    $installed=$true
    Set-Content -Encoding utf8 "$out/soak-dmabuf.txt" 'Group E secure DMA-BUF samples'
    SaveDma 'before'
    $uptime=[double]((InvokeAdb @('shell','cat','/proc/uptime')).Split(' ')[0])
    $epoch=[double](InvokeAdb @('shell','date','+%s'))
    $launch=InvokeAdb @('shell','am','start','-W','-n',$component)
    $launch
    if (-not ($launch -match '^Status: ok\s*$')) { throw 'Activity failed to start' }
    $cycles=0
    $result=$null
    $nextDma=0
    $seen=[Collections.Generic.HashSet[string]]::new()
    Set-Content -Encoding utf8 "$out/soak-player.log" @()
    $timer=[Diagnostics.Stopwatch]::StartNew()
    do {
        $seconds=$timer.Elapsed.TotalSeconds
        $lines=@(InvokeAdb @('logcat','-b','main','-d','-v','epoch','-s','MarbleL1Soak:V') | Where-Object {
            $_ -match '^\s*(?<ts>\d+\.\d+)\s+' -and [double]$Matches.ts -ge $epoch
        })
        $lines | Where-Object { $seen.Add($_) } | Add-Content -Encoding utf8 "$out/soak-player.log"
        $result=$lines | Select-String 'done play_ms=' | Select-Object -Last 1
        if ($result) { break }
        if ($seconds -ge $nextDma) {
            SaveDma ("running wall_sec={0:N0}" -f $seconds)
            $nextDma=$seconds+27
        }
        $playing=$lines | Select-String 'progress play_ms=(\d+)' | Select-Object -Last 1
        if ($cycles -lt 2 -and $playing) {
            $ms=[int]$playing.Matches[0].Groups[1].Value
            if (($cycles -eq 0 -and $ms -ge 65000) -or ($cycles -eq 1 -and $ms -ge 160000)) {
                InvokeAdb @('shell','input','keyevent','KEYCODE_HOME') | Out-Null
                Start-Sleep -Seconds 5
                InvokeAdb @('shell','am','start','-W','-n',$component) | Out-Null
                $cycles++
            }
        }
        Start-Sleep -Seconds 5
    } while ($timer.Elapsed.TotalSeconds -lt 390)
    if ($result) { $result.Line } else { 'Timed out waiting for playback completion' }
    InvokeAdb @('shell','am','force-stop',$pkg)
    Start-Sleep -Seconds 7
    SaveDma 'after_stop'
    Start-Sleep -Seconds 18
    SaveDma 'after_idle'
    & $a -s $serial shell "su -c 'dmesg'" | ForEach-Object { $_ -replace '\x1b\[[0-9;]*m','' } | Where-Object {
        $_ -match '^\[\s*(?<ts>\d+\.\d+)\]' -and [double]$Matches.ts -ge $uptime -and
        $_ -match 'widevine|dma[_ -]?(buf|heap)|secure[-_ ](?:pixel|non.pixel)|smcinvoke|qseecom|vidc|codec|EBUSY'
    } | Set-Content -Encoding utf8 "$out/soak-kernel.log"
    InvokeAdb @('logcat','-b','all','-d','-v','epoch') | Where-Object {
        $_ -match '^\s*(?<ts>\d+\.\d+)\s+' -and [double]$Matches.ts -ge $epoch -and
        $_ -match 'MarbleL1Soak|WVCdm|QCOM-OEMCrypto|qseecom|smcinvoke|CCodec|ACodec|MediaDrm|dma_heap'
    } | Set-Content -Encoding utf8 "$out/soak-android.log"
    if (-not $result -or $result.Line -notmatch 'done play_ms=(2[1-9]\d{4}|[3-9]\d{5}) seeks=3 secure=true hd=true .* errors=0' -or $cycles -ne 2) {
        throw 'Long playback acceptance criteria not met'
    }
} finally {
    if ($installed) { & $a -s $serial uninstall $pkg }
    if ($mapped) { & $a -s $serial reverse --remove $port }
    if (-not $proxy.HasExited) { Stop-Process -Id $proxy.Id }
}