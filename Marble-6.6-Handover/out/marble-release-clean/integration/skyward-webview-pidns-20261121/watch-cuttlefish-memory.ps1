[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$EvidenceDirectory,
    [ValidateSet(4,6)][int]$GuestCores = 4
)

$ErrorActionPreference = 'Stop'
$wsl = Join-Path $env:windir 'System32/wsl.exe'
$linuxSupport = '<WORKSPACE_ROOT>/out/marble-release-clean/integration/skyward-webview-pidns-20261121'
$labUnit = 'skyward-webview-low-memory.service'
$evidence = [IO.Path]::GetFullPath($EvidenceDirectory)
New-Item -Path $evidence -ItemType Directory -ErrorAction Stop | Out-Null
$memoryLog = Join-Path $evidence 'host-memory.csv'
'time,available_mib,action' | Set-Content -LiteralPath $memoryLog -Encoding ascii

function Get-AvailableMiB {
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
    return [math]::Round($os.FreePhysicalMemory / 1024)
}

function Write-Sample($available, $action) {
    "{0},{1},{2}" -f ([DateTimeOffset]::Now.ToString('o')), $available, $action |
        Add-Content -LiteralPath $memoryLog -Encoding ascii
}

function Stop-Lab {
    & $wsl --exec sudo -n systemctl stop $labUnit
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Could not stop $labUnit using systemctl"
    }
}

$startAvailable = Get-AvailableMiB
if ($startAvailable -lt 10240) {
    Write-Sample $startAvailable 'insufficient-to-start'
    throw "Windows available memory is ${startAvailable} MiB"
}
Write-Sample $startAvailable 'start'
$arguments = @('--exec','sudo','-n','systemd-run','--quiet','--wait','--collect','--pipe',
    "--unit=$labUnit",'-p','MemoryAccounting=yes','-p','MemoryHigh=4096M','-p','MemoryMax=5120M',
    '-p','MemorySwapMax=0','-p','KillMode=control-group','-p','TimeoutStopSec=5s',
    '/usr/bin/unshare','-m','--propagation','private',
    'setpriv','--reuid=zeroarch','--regid=kvm','--clear-groups','--reset-env',
    'env','SKYWARD_CVD_MODE=product','SKYWARD_CVD_BROWSER_ONLY=1',"SKYWARD_CVD_CORES=$GuestCores",
    'bash',"$linuxSupport/replay-cuttlefish-baseline.sh")
$lab = Start-Process -FilePath $wsl -ArgumentList $arguments -WindowStyle Hidden -PassThru `
    -RedirectStandardOutput (Join-Path $evidence 'qemu.log') `
    -RedirectStandardError (Join-Path $evidence 'qemu.stderr.log')
$lastRecovery = [DateTimeOffset]::MinValue
try {
    while (!$lab.WaitForExit(2500)) {
        $free = Get-AvailableMiB
        if ($free -lt 8192) {
            Write-Sample $free 'stop-low-memory'
            Stop-Lab
            throw "Stopped test QEMU with ${free} MiB available"
        }
        if ($free -lt 9216 -and ([DateTimeOffset]::Now - $lastRecovery).TotalSeconds -ge 60) {
            Write-Sample $free 'reclaim-clean-wsl-cache'
            & $wsl --exec sudo -n sysctl -w vm.drop_caches=1 | Out-Null
            $lastRecovery = [DateTimeOffset]::Now
        } else {
            Write-Sample $free 'watch'
        }
    }
    Write-Sample (Get-AvailableMiB) "exit-$($lab.ExitCode)"
    exit $lab.ExitCode
} finally {
    if (!$lab.HasExited) { Stop-Lab }
}
