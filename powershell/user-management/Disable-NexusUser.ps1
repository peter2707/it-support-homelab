
# Disable-NexusUser.ps1
# Disables an existing Nexus Technologies employee account.
# Requires ActiveDirectory module and appropriate AD permissions.

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Identity
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    Write-Host "`n=== Nexus Technologies - Employee Offboarding ===" -ForegroundColor Cyan

    # Retrieve employee account
    $user = Get-ADUser -Identity $Identity -Properties Enabled,Department,DistinguishedName,UserPrincipalName,MemberOf -ErrorAction Stop

    # Display employee information
    Write-Host "`nEmployee details:" -ForegroundColor Yellow

    $user | Select-Object Name,SamAccountName,UserPrincipalName,Department,Enabled,DistinguishedName | Format-List

    # Display group memberships
    Write-Host "Group memberships:" -ForegroundColor Yellow

    Get-ADPrincipalGroupMembership -Identity $user | Select-Object -ExpandProperty Name

    # Check whether account is already disabled
    if (-not $user.Enabled) {
        Write-Host "`nAccount is already disabled. No changes made." -ForegroundColor Yellow
        return
    }

    # Request explicit confirmation
    $confirmation = Read-Host "`nType DISABLE to confirm employee offboarding"

    if ($confirmation -cne "DISABLE") {
        Write-Host "Operation cancelled. No changes made." -ForegroundColor Yellow
        return
    }

    # Record offboarding timestamp
    $offboardingDate = Get-Date

    # Disable account
    Disable-ADAccount -Identity $user.DistinguishedName -ErrorAction Stop

    # Store offboarding date in the AD description
    $description = "Disabled during offboarding on $($offboardingDate.ToString('yyyy-MM-dd HH:mm:ss'))"

    Set-ADUser -Identity $user.DistinguishedName -Description $description -ErrorAction Stop

    # Verify account status
    $updatedUser = Get-ADUser -Identity $user.DistinguishedName -Properties Enabled,Description

    if (-not $updatedUser.Enabled) {
        Write-Host "`nEmployee account successfully disabled." -ForegroundColor Green
        Write-Host "Username: $($updatedUser.SamAccountName)"
        Write-Host "Offboarding date: $offboardingDate"
        Write-Host "Description: $($updatedUser.Description)"
    }
    else {
        throw "Account disable operation could not be verified."
    }
}
catch {
    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
