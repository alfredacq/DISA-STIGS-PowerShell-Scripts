<#
.SYNOPSIS
    This PowerShell script Disables Bluetooth connectivity to reduce the risk of 
unauthorized wireless connections, data leakage, and attacks through Bluetooth-enabled devices.

.NOTES
    Author          : Alfred Acquah
    LinkedIn        : linkedin.com/in/alfredacquah
    GitHub          : github.com/alfredacq
    Date Created    : 2026-12-02
    Last Modified   : 2026-12-02
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-00-000210
    Documentation   : https://stigaview.com/products/win11/v2r3/WN11-00-000210/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\(STIG-ID-WN11-00-000210).ps1 
#>

# Disable Bluetooth Connectivity

$RegistryPath = "HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\Connectivity"

# Create registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Set AllowBluetooth to 0
New-ItemProperty -Path $RegistryPath `
    -Name "AllowBluetooth" `
    -Value 0 `
    -PropertyType DWord `
    -Force | Out-Null

# Verify configuration
Get-ItemProperty -Path $RegistryPath -Name "AllowBluetooth"
