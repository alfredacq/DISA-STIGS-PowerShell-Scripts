<#
.SYNOPSIS
    This PowerShell script ensures the System Event Log has sufficient storage capacity 
    (at least 32 MB) to retain important security and system events, supporting effective monitoring, 
    auditing, and incident investigations.

.NOTES
    Author          : Alfred Acquah
    LinkedIn        : linkedin.com/in/alfredacquah
    GitHub          : github.com/alfredacq
    Date Created    : 2026-12-02
    Last Modified   : 2026-12-02
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000510
    Documentation   : https://stigaview.com/products/win11/v2r3/WN11-AU-000510/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\(STIG-ID-WN11-AU-000510).ps1 
#>

# Configure System Event Log Maximum Size

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\System"

# Create registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Set MaxSize to 32768 KB (32 MB)
New-ItemProperty -Path $RegistryPath `
    -Name "MaxSize" `
    -Value 32768 `
    -PropertyType DWord `
    -Force | Out-Null

# Verify configuration
Get-ItemProperty -Path $RegistryPath -Name "MaxSize"
