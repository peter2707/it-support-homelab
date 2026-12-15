# Adds an existing AD user to an existing AD group.
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Username,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$GroupName
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$user = Get-ADUser -Identity $Username
$group = Get-ADGroup -Identity $GroupName

$currentMembers = Get-ADGroupMember -Identity $group -Recursive | Select-Object -ExpandProperty SamAccountName
if ($currentMembers -contains $user.SamAccountName) {
    Write-Host "$Username is already a member of $GroupName." -ForegroundColor Yellow
    return
}

Add-ADGroupMember -Identity $group -Members $user
Write-Host "Added $Username to $GroupName." -ForegroundColor Green
