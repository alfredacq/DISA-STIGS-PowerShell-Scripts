<#
.SYNOPSIS
    This PowerShell script prevents users from accessing the Shared Access UI, 
    reducing the risk of unauthorized network connection sharing and unintended 
    exposure of the system to other devices

.NOTES
    Author          : Alfred Acquah
    LinkedIn        : linkedin.com/in/alfredacquah
    GitHub          : github.com/alfredacq
    Date Created    : 2026-11-29
    Last Modified   : 2026-11-29
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000044
    Documentation   : https://stigaview.com/products/win11/v2r2/WN11-CC-000044/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\(STIG-ID-WN11-CC-000044).ps1 
#>

# Disable Shared Access UI

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Network Connections"

# Create registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Set NC_ShowSharedAccessUI to 0
New-ItemProperty -Path $RegistryPath `
    -Name "NC_ShowSharedAccessUI" `
    -Value 0 `
    -PropertyType DWord `
    -Force | Out-Null

# Verify configuration
Get-ItemProperty -Path $RegistryPath -Name "NC_ShowSharedAccessUI"
