<#
.SYNOPSIS
    This PowerShell script restricts remote access to the Security Account Manager (SAM) database to authorized administrators, 
    reducing the risk of unauthorized users remotely enumerating local accounts and groups.

.NOTES
    Author          : Alfred Acquah
    LinkedIn        : linkedin.com/in/alfredacquah
    GitHub          : github.com/alfredacq
    Date Created    : 2026-11-29
    Last Modified   : 2026-11-29
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-SO-000167
    Documentation   : https://stigaview.com/products/win11/v2r2/WN11-SO-000167/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\(STIG-ID-WN11-SO-000167).ps1 
#>

# Restrict Remote SAM Access

$RegistryPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa"

# Set RestrictRemoteSAM to the specified security descriptor
New-ItemProperty -Path $RegistryPath `
    -Name "RestrictRemoteSAM" `
    -Value "O:BAG:BAD:(A;;RC;;;BA)" `
    -PropertyType String `
    -Force | Out-Null

# Verify configuration
Get-ItemProperty -Path $RegistryPath -Name "RestrictRemoteSAM"

Write-Host "Remote SAM access restriction configured successfully." -ForegroundColor Green
