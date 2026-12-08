$ErrorActionPreference = 'Stop'
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class MarbleFinalDiskFree {
 [DllImport("kernel32.dll", CharSet=CharSet.Unicode, SetLastError=true)]
 [return:MarshalAs(UnmanagedType.Bool)]
 public static extern bool GetDiskFreeSpaceEx(string path, out ulong available, out ulong total, out ulong totalFree);
}
'@
[UInt64]$marbleAvailable=0
[UInt64]$marbleTotal=0
[UInt64]$marbleTotalFree=0
if (-not [MarbleFinalDiskFree]::GetDiskFreeSpaceEx('C:\', [ref]$marbleAvailable, [ref]$marbleTotal, [ref]$marbleTotalFree)) { throw 'GetDiskFreeSpaceEx failed' }
$marbleIdentity=[Security.Principal.WindowsIdentity]::GetCurrent()
$marblePrincipal=[Security.Principal.WindowsPrincipal]::new($marbleIdentity)
$marbleDrive=[System.IO.DriveInfo]::new('C:\')
[ordered]@{
 utc=[DateTime]::UtcNow.ToString('o')
 user=$marbleIdentity.Name
 administrator_token=$marblePrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
 get_psdrive_free=[UInt64](Get-PSDrive C).Free
 win32_caller_available=$marbleAvailable
 win32_total_free=$marbleTotalFree
 driveinfo_available=[UInt64]$marbleDrive.AvailableFreeSpace
 driveinfo_total_free=[UInt64]$marbleDrive.TotalFreeSpace
} | ConvertTo-Json -Compress
