# Active Directory User Accounts

## Purpose

This page records the fictional employee accounts in the Nexus Technologies lab. The accounts are used to practise onboarding, department placement, group membership, password resets, offboarding and account auditing.

## Current lab accounts

| Display name | Username | Department | Job title | Account state |
|---|---|---|---|---|
| Alex Morgan | `alex.morgan` | IT | IT Support Analyst | Enabled |
| Daniel Roberts | `daniel.roberts` | IT | Junior IT Support Technician | Enabled |
| Sarah Chen | `sarah.chen` | HR | HR Coordinator | Enabled |
| Olivia Parker | `olivia.parker` | HR | HR Assistant | Disabled – offboarding test |
| James Wilson | `james.wilson` | Finance | Finance Officer | Enabled |
| Emma Davis | `emma.davis` | Sales | Sales Representative | Enabled |
| Michael Brown | `michael.brown` | Sales | Sales Associate | Disabled – offboarding test |
| Liam Taylor | `liam.taylor` | Operations | Operations Coordinator | Enabled |

The user objects are stored in their corresponding department OUs beneath `OU=Users,OU=Nexus`. The enabled users are members of their department security groups. Disabled test accounts remain in AD to demonstrate an offboarding workflow that preserves the account object.

## Useful administration commands

List users in the Nexus Users OU:

```powershell
Get-ADUser -Filter * -SearchBase "OU=Users,OU=Nexus,$((Get-ADDomain).DistinguishedName)" -Properties Department,Title,Mail,Enabled | Select-Object Name,SamAccountName,Department,Title,Mail,Enabled
```

Find one user:

```powershell
Get-ADUser -Identity "alex.morgan" -Properties Department,Title,Mail,Enabled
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
- Use secure temporary passwords.
- Do not put passwords or recovery keys on Git.
