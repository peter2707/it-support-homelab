# Exports a basic report of users under the Nexus Users OU.
[CmdletBinding()]
param(
    [string]$OutputPath = ".\AD-User-Report.csv"
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$domainDN = (Get-ADDomain).DistinguishedName
$searchBase = "OU=Users,OU=Nexus,$domainDN"

$report = Get-ADUser -Filter * -SearchBase $searchBase -SearchScope Subtree -Properties Department, Title, Mail, Enabled, LastLogonDate |
    Select-Object Name, SamAccountName, UserPrincipalName, Department, Title, Mail, Enabled, LastLogonDate

$report | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8
Write-Host "Exported $($report.Count) user record(s) to $((Resolve-Path $OutputPath).Path)" -ForegroundColor Green
