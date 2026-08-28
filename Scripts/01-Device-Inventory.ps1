<#
.SYNOPSIS
    Collects basic inventory information from a Windows endpoint.

.DESCRIPTION
    Designed for the Microsoft Intune Endpoint Management Lab.
    Collects system, operating system, network, security, and
    Microsoft Entra registration information without making changes.

.NOTES
    Lab: Microsoft Intune Endpoint Management Lab
    Script: 01-Device-Inventory.ps1
#>

Write-Host "========================================="
Write-Host " INTUNE DEVICE INVENTORY"
Write-Host "========================================="
Write-Host ""

$ComputerInfo = Get-ComputerInfo

Write-Host "=== SYSTEM INFORMATION ==="
Write-Host "Computer Name:      $env:COMPUTERNAME"
Write-Host "Windows Product:    $($ComputerInfo.WindowsProductName)"
Write-Host "Windows Version:    $($ComputerInfo.WindowsVersion)"
Write-Host "OS Build:           $($ComputerInfo.OsBuildNumber)"
Write-Host "Architecture:       $($ComputerInfo.OsArchitecture)"
Write-Host ""

Write-Host "=== HARDWARE INFORMATION ==="

$System = Get-CimInstance Win32_ComputerSystem
$BIOS = Get-CimInstance Win32_BIOS

Write-Host "Manufacturer:       $($System.Manufacturer)"
Write-Host "Model:              $($System.Model)"
Write-Host "Memory (GB):        $([math]::Round($System.TotalPhysicalMemory / 1GB, 2))"
Write-Host "BIOS Version:       $($BIOS.SMBIOSBIOSVersion)"
Write-Host ""

Write-Host "=== DISK INFORMATION ==="

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{Name="SizeGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
        @{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}} |
    Format-Table -AutoSize

Write-Host ""
Write-Host "=== NETWORK INFORMATION ==="

Get-NetIPConfiguration |
    Where-Object { $_.IPv4Address } |
    Select-Object InterfaceAlias,
        @{Name="IPv4Address";Expression={$_.IPv4Address.IPAddress}},
        @{Name="Gateway";Expression={$_.IPv4DefaultGateway.NextHop}} |
    Format-Table -AutoSize

Write-Host ""
Write-Host "=== MICROSOFT DEFENDER STATUS ==="

try {
    Get-MpComputerStatus |
        Select-Object AntivirusEnabled,
                      RealTimeProtectionEnabled,
                      AntispywareEnabled,
                      AntivirusSignatureLastUpdated |
        Format-List
}
catch {
    Write-Host "Microsoft Defender status could not be retrieved."
}

Write-Host "=== FIREWALL STATUS ==="

Get-NetFirewallProfile |
    Select-Object Name, Enabled |
    Format-Table -AutoSize

Write-Host ""
Write-Host "=== BITLOCKER STATUS ==="

try {
    Get-BitLockerVolume |
        Select-Object MountPoint,
                      VolumeStatus,
                      ProtectionStatus,
                      EncryptionPercentage |
        Format-Table -AutoSize
}
catch {
    Write-Host "BitLocker status could not be retrieved."
}

Write-Host ""
Write-Host "=== TPM STATUS ==="

try {
    Get-Tpm |
        Select-Object TpmPresent,
                      TpmReady,
                      TpmEnabled,
                      TpmActivated |
        Format-List
}
catch {
    Write-Host "TPM information could not be retrieved."
}

Write-Host "=== MICROSOFT ENTRA DEVICE STATE ==="

$DsregOutput = dsregcmd /status

$DsregOutput |
    Select-String "AzureAdJoined|DomainJoined|Device Name|DeviceAuthStatus"

Write-Host ""
Write-Host "========================================="
Write-Host " INVENTORY COMPLETE"
Write-Host "========================================="
