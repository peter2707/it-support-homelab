# Active Directory Security Groups

## Purpose

Security groups simplify permission assignment. Instead of granting access individually to every user, administrators can assign users to groups and grant permissions to those groups.

## Implemented groups

| Group | Scope | Category | Intended membership |
|---|---|---|---|
| `GG-IT-Users` | Global | Security | IT department users |
| `GG-HR-Users` | Global | Security | HR department users |
| `GG-Finance-Users` | Global | Security | Finance department users |
| `GG-Sales-Users` | Global | Security | Sales department users |
| `GG-Operations-Users` | Global | Security | Operations department users |

All groups are stored in `OU=Groups, OU=Nexus` and are Global Security groups.

## Current membership

| User | Group |
|---|---|
| `alex.morgan` | `GG-IT-Users` |
| `sarah.chen` | `GG-HR-Users` |
| `james.wilson` | `GG-Finance-Users` |
| `emma.davis` | `GG-Sales-Users` |
| `liam.taylor` | `GG-Operations-Users` |

## Scripts

List Nexus security groups:

```powershell
Get-ADGroup -Filter 'GroupCategory -eq "Security"' -SearchBase "OU=Groups,OU=Nexus,$((Get-ADDomain).DistinguishedName)" | Select-Object Name, GroupScope, GroupCategory
```

View a group's members:

```powershell
Get-ADGroupMember -Identity "GG-IT-Users"
```

Add a user to a group:

```powershell
Add-ADGroupMember -Identity "GG-IT-Users" -Members "alex.morgan"
```

Remove a user from a group:

```powershell
Remove-ADGroupMember -Identity "GG-IT-Users" -Members "alex.morgan" -Confirm
```

## Design note

The `GG-` prefix indicates a Global Group in this lab's naming convention. In a larger environment, a role-based group model can separate user-to-role assignment from resource permissions (for example, AGDLP). That model can be introduced when file shares and resource permissions are built.

## Evidence to capture

Capture the Groups OU and the membership view for each department group in Active Directory Users and Computers.
