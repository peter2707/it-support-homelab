# Creates a single Nexus lab user. Run with appropriate AD permissions.
[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$domain = Get-ADDomain
$domainDN = $domain.DistinguishedName
$baseOU = "OU=Users, OU=Nexus, $domainDN"

$departments = @("IT", "HR", "Finance", "Sales", "Operations")
Write-Host "Departments: $($departments -join ', ')"

$firstName = Read-Host "First name"
$lastName = Read-Host "Last name"
$department = Read-Host "Department (IT, HR, Finance, Sales, Operations)"
$username = Read-Host "Username (example: first.last)"

if ([string]::IsNullOrWhiteSpace($firstName) -or [string]::IsNullOrWhiteSpace($lastName) -or [string]::IsNullOrWhiteSpace($username)) {
    throw "First name, last name and username are required."
}

if ($department -notin $departments) {
    throw "Department must be one of: $($departments -join ', ')."
}

if (Get-ADUser -Filter "SamAccountName -eq '$username'") {
    throw "A user with username '$username' already exists."
}

$targetOU = "OU=$department,$baseOU"
if (-not (Get-ADOrganizationalUnit -Identity $targetOU -ErrorAction SilentlyContinue)) {
    throw "Target OU does not exist: $targetOU"
}

$groupName = "GG-$department-Users"
if (-not (Get-ADGroup -Identity $groupName -ErrorAction SilentlyContinue)) {
    throw "Expected department group does not exist: $groupName"
}

$password = Read-Host "Enter temporary password" -AsSecureString
$displayName = "$firstName $lastName"
$upn = "$username@$($domain.DNSRoot)"

New-ADUser -Name $displayName -GivenName $firstName -Surname $lastName -DisplayName $displayName -SamAccountName $username -UserPrincipalName $upn -Path $targetOU -AccountPassword $password -Enabled $true -ChangePasswordAtLogon $true
Add-ADGroupMember -Identity $groupName -Members $username

Write-Host "Created $displayName ($username) in $department and added to $groupName." -ForegroundColor Green
