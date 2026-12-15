# Disables an existing user after displaying the account and requesting confirmation.
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Identity
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$user = Get-ADUser -Identity $Identity -Properties Enabled,Department,DistinguishedName
$user | Select-Object Name, SamAccountName, Enabled, Department, DistinguishedName | Format-List

if (-not $user.Enabled) {
    Write-Host "Account is already disabled." -ForegroundColor Yellow
    return
}

$confirmation = Read-Host "Type DISABLE to disable this account"
if ($confirmation -cne "DISABLE") {
    Write-Host "No changes made."
    return
}

Disable-ADAccount -Identity $user.DistinguishedName
Write-Host "Disabled account: $($user.SamAccountName)" -ForegroundColor Green
