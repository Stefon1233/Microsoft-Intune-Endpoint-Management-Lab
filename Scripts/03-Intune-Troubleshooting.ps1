<#
.SYNOPSIS
    Collects Microsoft Intune and Windows MDM troubleshooting information.

.DESCRIPTION
    Non-destructive diagnostic script designed to collect information
    useful when investigating enrollment, synchronization, policy,
    application, or remote-action problems.

.NOTES
    Lab: Microsoft Intune Endpoint Management Lab
    Script: 03-Intune-Troubleshooting.ps1
#>

Write-Host "========================================="
Write-Host " INTUNE TROUBLESHOOTING TOOLKIT"
Write-Host "========================================="
Write-Host ""

Write-Host "=== DEVICE INFORMATION ==="

Get-ComputerInfo |
    Select-Object CsName,
                  WindowsProductName,
                  WindowsVersion,
                  OsBuildNumber,
                  OsArchitecture |
    Format-List

Write-Host "=== MICROSOFT ENTRA DEVICE STATUS ==="

dsregcmd /status |
    Select-String "AzureAdJoined|EnterpriseJoined|DomainJoined|Device Name|DeviceAuthStatus"

Write-Host ""
Write-Host "=== INTUNE MANAGEMENT EXTENSION ==="

$IME = Get-Service IntuneManagementExtension -ErrorAction SilentlyContinue

if ($IME) {

    $IME |
        Select-Object Name,
                      DisplayName,
                      Status,
                      StartType |
        Format-Table -AutoSize

}
else {

    Write-Host "Intune Management Extension service was not found."

}

Write-Host ""
Write-Host "=== ENTERPRISE MANAGEMENT TASK PATHS ==="

Get-ScheduledTask |
    Where-Object { $_.TaskPath -like "*EnterpriseMgmt*" } |
    Select-Object -ExpandProperty TaskPath -Unique

Write-Host ""
Write-Host "=== ENTERPRISE MANAGEMENT TASKS ==="

Get-ScheduledTask |
    Where-Object { $_.TaskPath -like "*EnterpriseMgmt*" } |
    Select-Object TaskName, TaskPath, State |
    Format-Table -AutoSize

Write-Host ""
Write-Host "=== MDM ENROLLMENT REGISTRY IDS ==="

$EnrollmentPath = "HKLM:\SOFTWARE\Microsoft\Enrollments"

if (Test-Path $EnrollmentPath) {

    Get-ChildItem $EnrollmentPath |
        Where-Object {
            $_.PSChildName -match '^[0-9A-Fa-f-]{36}$'
        } |
        Select-Object PSChildName |
        Format-Table -AutoSize

}
else {

    Write-Host "Enrollment registry path was not found."

}

Write-Host ""
Write-Host "=== RECENT MDM EVENTS ==="

$LogName = "Microsoft-Windows-DeviceManagement-Enterprise-Diagnostics-Provider/Admin"

try {

    Get-WinEvent -LogName $LogName -MaxEvents 30 |
        Select-Object TimeCreated,
                      Id,
                      LevelDisplayName |
        Format-Table -AutoSize

}
catch {

    Write-Host "Unable to retrieve Device Management event log."

}

Write-Host ""
Write-Host "=== RECENT MDM ERRORS ==="

try {

    Get-WinEvent -LogName $LogName -MaxEvents 100 |
        Where-Object {
            $_.LevelDisplayName -eq "Error"
        } |
        Select-Object -First 10 TimeCreated,
                                Id,
                                LevelDisplayName |
        Format-Table -AutoSize

}
catch {

    Write-Host "Unable to retrieve MDM error events."

}

Write-Host ""
Write-Host "=== MICROSOFT CLOUD CONNECTIVITY ==="

$CloudTargets = @(
    "login.microsoftonline.com",
    "enrollment.manage.microsoft.com",
    "manage.microsoft.com"
)

foreach ($Target in $CloudTargets) {

    $Test = Test-NetConnection $Target -Port 443 -WarningAction SilentlyContinue

    [PSCustomObject]@{
        Target       = $Target
        Port         = 443
        TcpSucceeded = $Test.TcpTestSucceeded
    }

} | Format-Table -AutoSize

Write-Host ""
Write-Host "=== TROUBLESHOOTING SUMMARY ==="

Write-Host "Review the sections above for:"
Write-Host "- Microsoft Entra join status"
Write-Host "- Device authentication"
Write-Host "- Intune Management Extension health"
Write-Host "- Enterprise Management scheduled tasks"
Write-Host "- MDM enrollment registry entries"
Write-Host "- Device Management event-log errors"
Write-Host "- Microsoft cloud connectivity"

Write-Host ""
Write-Host "No configuration changes were made by this script."

Write-Host ""
Write-Host "========================================="
Write-Host " TROUBLESHOOTING COLLECTION COMPLETE"
Write-Host "========================================="
