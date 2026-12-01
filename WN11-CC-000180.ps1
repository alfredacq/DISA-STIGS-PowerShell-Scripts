<#
.SYNOPSIS
    This PowerShell script prevents AutoPlay from automatically launching content on non-volume devices, 
    reducing the risk of malicious code executing through connected peripherals.
.NOTES
    Author          : Alfred Acquah
    LinkedIn        : linkedin.com/in/alfredacquah
    GitHub          : github.com/alfredacq
    Date Created    : 2026-12-01
    Last Modified   : 2026-12-01
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000180
    Documentation   : https://stigaview.com/products/win11/v2r3/WN11-CC-000180/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\(STIG-ID-WN11-CC-000180).ps1 
#>

# Disable AutoPlay for Non-Volume Devices

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer"

# Create registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Set NoAutoplayfornonVolume to 1
New-ItemProperty -Path $RegistryPath `
    -Name "NoAutoplayfornonVolume" `
    -Value 1 `
    -PropertyType DWord `
    -Force | Out-Null

# Verify configuration
Get-ItemProperty -Path $RegistryPath -Name "NoAutoplayfornonVolume"
