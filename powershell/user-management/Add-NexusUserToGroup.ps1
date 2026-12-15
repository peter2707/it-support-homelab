
# Add-NexusUserToGroup.ps1
# Adds an existing Nexus AD user to an existing security group.
# Requires ActiveDirectory module and appropriate AD permissions.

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

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    Write-Host "`n=== Nexus Technologies - Group Membership Management ===" -ForegroundColor Cyan

    # Retrieve and validate user
    $user = Get-ADUser -Identity $Username -Properties Enabled -ErrorAction Stop

    if (-not $user.Enabled) {
        throw "User '$Username' is disabled. Membership changes are not permitted."
    }

    # Retrieve and validate group
    $group = Get-ADGroup -Identity $GroupName -Properties GroupCategory,GroupScope -ErrorAction Stop

    # Display details
    Write-Host "`nUser:" -ForegroundColor Yellow
    $user | Select-Object Name,SamAccountName,Enabled | Format-List

    Write-Host "Group:" -ForegroundColor Yellow
    $group | Select-Object Name,GroupCategory,GroupScope | Format-List

    # Check current membership, including nested membership
    $currentMembers = Get-ADGroupMember -Identity $group -Recursive -ErrorAction Stop

    if ($currentMembers.DistinguishedName -contains $user.DistinguishedName) {
        Write-Host "User is already a direct or nested member of this group." -ForegroundColor Yellow
        return
    }

    # Request confirmation
    $confirmation = Read-Host "Type ADD to confirm group membership change"

    if ($confirmation -cne "ADD") {
        Write-Host "Operation cancelled. No changes made." -ForegroundColor Yellow
        return
    }

    # Add user to group
    Add-ADGroupMember -Identity $group -Members $user -ErrorAction Stop

    # Verify direct membership
    $updatedMembers = Get-ADGroupMember -Identity $group -ErrorAction Stop

    if ($updatedMembers.DistinguishedName -contains $user.DistinguishedName) {
        Write-Host "`nGroup membership successfully updated!" -ForegroundColor Green
        Write-Host "User:  $($user.SamAccountName)"
        Write-Host "Group: $($group.Name)"
    }
    else {
        throw "Group membership change could not be verified."
    }
}
catch {
    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
