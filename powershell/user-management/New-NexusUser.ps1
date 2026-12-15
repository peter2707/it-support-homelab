
# New-NexusUser.ps1
# Creates a Nexus Technologies employee account.
# Assigns department, job title, email, OU and security group.
# Requires ActiveDirectory module and appropriate AD permissions.

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    Write-Host "`n=== Nexus Technologies - Employee Onboarding ===" -ForegroundColor Cyan

    # Retrieve domain information
    $domain = Get-ADDomain
    $domainDN = $domain.DistinguishedName
    $domainDNS = $domain.DNSRoot

    # Available departments
    $departments = @("IT", "HR", "Finance", "Sales", "Operations")

    Write-Host "`nAvailable departments: $($departments -join ', ')" -ForegroundColor Yellow

    # Collect employee information
    $firstName = (Read-Host "First name").Trim()
    $lastName = (Read-Host "Last name").Trim()
    $department = (Read-Host "Department").Trim()
    $title = (Read-Host "Job title").Trim()
    $username = (Read-Host "Username (example: first.last)").Trim().ToLower()

    # Validate required fields
    if ([string]::IsNullOrWhiteSpace($firstName) -or [string]::IsNullOrWhiteSpace($lastName) -or [string]::IsNullOrWhiteSpace($title) -or [string]::IsNullOrWhiteSpace($username)) {
        throw "First name, last name, job title and username are required."
    }

    if ($department -notin $departments) {
        throw "Invalid department. Choose: $($departments -join ', ')"
    }

    if ($username -notmatch '^[a-z0-9._-]{1,20}$') {
        throw "Invalid username. Use 1-20 characters: lowercase letters, numbers, dots, underscores or hyphens."
    }

    # Generate default company email address
    $defaultEmail = "$username@nexus.local"
    $email = (Read-Host "Email address (press Enter for $defaultEmail)").Trim()

    if ([string]::IsNullOrWhiteSpace($email)) {
        $email = $defaultEmail
    }

    if ($email -notmatch '^[^@\s]+@[^@\s]+\.[^@\s]+$') {
        throw "Invalid email address: $email"
    }

    # Check for duplicate username and email
    if (Get-ADUser -Filter "SamAccountName -eq '$username'" -ErrorAction Stop) {
        throw "Username '$username' already exists."
    }

    if (Get-ADUser -Filter "mail -eq '$email'" -ErrorAction Stop) {
        throw "Email address '$email' is already assigned to another AD user."
    }

    # Identify target OU and department group
    $targetOU = "OU=$department,OU=Users,OU=Nexus,$domainDN"
    $groupName = "GG-$department-Users"

    Get-ADOrganizationalUnit -Identity $targetOU -ErrorAction Stop | Out-Null
    Get-ADGroup -Identity $groupName -ErrorAction Stop | Out-Null

    # Display onboarding summary
    $displayName = "$firstName $lastName"
    $upn = "$username@$domainDNS"

    Write-Host "`n=== Employee Details ===" -ForegroundColor Cyan
    Write-Host "Name:       $displayName"
    Write-Host "Username:   $username"
    Write-Host "Department: $department"
    Write-Host "Job Title:  $title"
    Write-Host "Email:      $email"
    Write-Host "OU:         $targetOU"
    Write-Host "Group:      $groupName"

    $confirmation = Read-Host "`nType CREATE to create this employee account"

    if ($confirmation -cne "CREATE") {
        Write-Host "Onboarding cancelled. No changes made." -ForegroundColor Yellow
        return
    }

    # Request temporary password securely
    $password = Read-Host "Enter temporary password" -AsSecureString

    if ($password.Length -eq 0) {
        throw "Temporary password cannot be empty."
    }

    # Create employee account
    New-ADUser -Name $displayName -GivenName $firstName -Surname $lastName -DisplayName $displayName -SamAccountName $username -UserPrincipalName $upn -EmailAddress $email -Department $department -Title $title -Path $targetOU -AccountPassword $password -Enabled $true -ChangePasswordAtLogon $true -ErrorAction Stop

    try {
        # Assign department security group
        Add-ADGroupMember -Identity $groupName -Members $username -ErrorAction Stop
    }
    catch {
        # Roll back account creation if group assignment fails
        Remove-ADUser -Identity $username -Confirm:$false -ErrorAction Stop
        throw "Group assignment failed. The newly created user account was removed. Details: $($_.Exception.Message)"
    }

    # Verify account attributes
    $createdUser = Get-ADUser -Identity $username -Properties Department,Title,Mail,Enabled

    Write-Host "`nEmployee account successfully created!" -ForegroundColor Green
    $createdUser | Select-Object Name,SamAccountName,Department,Title,Mail,Enabled | Format-List
    Write-Host "Assigned group: $groupName" -ForegroundColor Green
}
catch {
    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
