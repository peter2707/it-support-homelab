# Active Directory User Accounts

## Purpose

This page records the fictional employee accounts created for the Nexus Technologies lab. The accounts are used to practise account provisioning, department placement, group membership, password resets and account lifecycle support.

## Implemented sample accounts

| Display name | Username (sAMAccountName) | UPN | Department OU |
|---|---|---|---|
| Alex Morgan | `alex.morgan` | `alex.morgan@ad.nexus.local` | `Users/IT` |
| Sarah Chen | `sarah.chen` | `sarah.chen@ad.nexus.local` | `Users/HR` |
| James Wilson | `james.wilson` | `james.wilson@ad.nexus.local` | `Users/Finance` |
| Emma Davis | `emma.davis` | `emma.davis@ad.nexus.local` | `Users/Sales` |
| Liam Taylor | `liam.taylor` | `liam.taylor@ad.nexus.local` | `Users/Operations` |

These are fictional identities created for the lab. Initial passwords were set during provisioning and users were configured to change their password at next logon.

## Admin scripts

List users in the Nexus Users OU:

```powershell
Get-ADUser -Filter * -SearchBase "OU=Users,OU=Nexus,$((Get-ADDomain).DistinguishedName)" -Properties Department | Select-Object Name, SamAccountName, UserPrincipalName, Department, Enabled
```

Find one user:

```powershell
Get-ADUser -Identity "alex.morgan" -Properties *
```

Reset a user's password interactively:

```powershell
Set-ADAccountPassword -Identity "alex.morgan" -Reset -NewPassword (Read-Host "Enter new temporary password" -AsSecureString)
```

Require a password change at next logon:

```powershell
Set-ADUser -Identity "alex.morgan" -ChangePasswordAtLogon $true
```

Disable an account:

```powershell
Disable-ADAccount -Identity "alex.morgan"
```

## Operational notes

- Verify the employee identity and approval before changing an account.
- Disable accounts when access should be suspended; do not immediately delete accounts as a routine first step.
- Use a secure, approved process for temporary passwords.
- Do not put passwords, recovery keys or personal employee data in Git.

## Evidences

A screenshot of five sample accounts in their department OUs available under `evidence/testing/`
