# Finds enabled accounts whose LastLogonDate is older than the selected threshold.
# LastLogonDate is replicated with a delay.
[CmdletBinding()]
param(
    [ValidateRange(1, 3650)]
    [int]$DaysInactive = 90,

    [string]$OutputPath = ".\AD-Inactive-Users.csv"
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$cutoff = (Get-Date).AddDays(-$DaysInactive)
$domainDN = (Get-ADDomain).DistinguishedName
$searchBase = "OU=Users,OU=Nexus,$domainDN"

$report = Get-ADUser -Filter 'Enabled -eq $true' -SearchBase $searchBase -SearchScope Subtree -Properties Department,LastLogonDate |
    Where-Object { -not $_.LastLogonDate -or $_.LastLogonDate -lt $cutoff } |
    Select-Object Name,SamAccountName,Department,Enabled,LastLogonDate

$report | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8
Write-Host "Found $($report.Count) enabled account(s) with no recorded logon or a logon older than $DaysInactive days."
Write-Host "Report saved to $((Resolve-Path $OutputPath).Path)"
