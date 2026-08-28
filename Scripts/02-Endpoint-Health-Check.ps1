<#
.SYNOPSIS
    Performs a non-destructive Windows endpoint health check.

.DESCRIPTION
    Reviews common health indicators useful during Microsoft Intune
    and help-desk troubleshooting.

.NOTES
    Lab: Microsoft Intune Endpoint Management Lab
    Script: 02-Endpoint-Health-Check.ps1
#>

Write-Host "========================================="
Write-Host " ENDPOINT HEALTH CHECK"
Write-Host "========================================="
Write-Host ""

Write-Host "=== DEVICE ==="
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "Current User:  $env:USERNAME"
Write-Host ""

Write-Host "=== OPERATING SYSTEM ==="

Get-ComputerInfo |
    Select-Object CsName,
                  WindowsProductName,
                  WindowsVersion,
                  OsBuildNumber,
                  OsArchitecture |
    Format-List

Write-Host "=== DISK HEALTH ==="

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    ForEach-Object {

        $FreePercent = if ($_.Size -gt 0) {
            [math]::Round(($_.FreeSpace / $_.Size) * 100, 2)
        }
        else {
            0
        }

        [PSCustomObject]@{
            Drive       = $_.DeviceID
            SizeGB      = [math]::Round($_.Size / 1GB, 2)
            FreeGB      = [math]::Round($_.FreeSpace / 1GB, 2)
            FreePercent = $FreePercent
            Health      = if ($FreePercent -lt 15) { "WARNING" } else { "OK" }
        }
    } |
    Format-Table -AutoSize

Write-Host ""
Write-Host "=== NETWORK CONNECTIVITY ==="

$Targets = @(
    "login.microsoftonline.com",
    "manage.microsoft.com"
)

foreach ($Target in $Targets) {

    $Result = Test-NetConnection $Target -Port 443 -WarningAction SilentlyContinue

    [PSCustomObject]@{
        Target       = $Target
        Port         = 443
        TcpSucceeded = $Result.TcpTestSucceeded
    }
} | Format-Table -AutoSize

Write-Host ""
Write-Host "=== INTUNE MANAGEMENT EXTENSION ==="

$IME = Get-Service IntuneManagementExtension -ErrorAction SilentlyContinue

if ($IME) {
    $IME |
        Select-Object Name, DisplayName, Status, StartType |
        Format-Table -AutoSize
}
else {
    Write-Host "Intune Management Extension service not found."
}

Write-Host ""
Write-Host "=== MICROSOFT DEFENDER ==="

try {
    Get-MpComputerStatus |
        Select-Object AntivirusEnabled,
                      AntispywareEnabled,
                      RealTimeProtectionEnabled,
                      BehaviorMonitorEnabled |
        Format-List
}
catch {
    Write-Host "Microsoft Defender information unavailable."
}

Write-Host "=== FIREWALL ==="

Get-NetFirewallProfile |
    Select-Object Name, Enabled |
    Format-Table -AutoSize

Write-Host ""
Write-Host "=== BITLOCKER ==="

try {
    Get-BitLockerVolume |
        Select-Object MountPoint,
                      VolumeStatus,
                      ProtectionStatus,
                      EncryptionPercentage |
        Format-Table -AutoSize
}
catch {
    Write-Host "BitLocker information unavailable."
}

Write-Host ""
Write-Host "=== MICROSOFT ENTRA REGISTRATION ==="

$DsregOutput = dsregcmd /status

$DsregOutput |
    Select-String "AzureAdJoined|DomainJoined|DeviceAuthStatus"

Write-Host ""
Write-Host "=== RECENT MDM ERRORS ==="

$LogName = "Microsoft-Windows-DeviceManagement-Enterprise-Diagnostics-Provider/Admin"

try {
    Get-WinEvent -LogName $LogName -MaxEvents 50 |
        Where-Object { $_.LevelDisplayName -eq "Error" } |
        Select-Object -First 10 TimeCreated, Id, LevelDisplayName |
        Format-Table -AutoSize
}
catch {
    Write-Host "MDM event log could not be read."
}

Write-Host ""
Write-Host "========================================="
Write-Host " HEALTH CHECK COMPLETE"
Write-Host "========================================="
