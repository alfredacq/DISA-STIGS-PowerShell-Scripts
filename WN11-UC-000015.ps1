<#
.SYNOPSIS
    This PowerShell script prevents application notifications from appearing on the lock screen, 
    reducing the risk of exposing sensitive information to unauthorized individuals

.NOTES
    Author          : Alfred Acquah
    LinkedIn        : linkedin.com/in/alfredacquah
    GitHub          : github.com/alfredacq
    Date Created    : 2026-12-01
    Last Modified   : 2026-12-01
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-UC-000015
    Documentation   : https://stigaview.com/products/win11/v2r3/WN11-UC-000015/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\(STIG-ID-WN11-UC-000015).ps1 
#>

# Disable Toast Notifications on Lock Screen

$RegistryPath = "HKCU:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications"

# Create registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Set NoToastApplicationNotificationOnLockScreen to 1
New-ItemProperty -Path $RegistryPath `
    -Name "NoToastApplicationNotificationOnLockScreen" `
    -Value 1 `
    -PropertyType DWord `
    -Force | Out-Null

# Verify configuration
Get-ItemProperty -Path $RegistryPath -Name "NoToastApplicationNotificationOnLockScreen"
