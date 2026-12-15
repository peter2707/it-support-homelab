# PowerShell Administration Scripts

These scripts automate common identity lifecycle and reporting tasks in the Nexus Technologies lab domain `ad.nexus.local`.

## Requirements

- Run on `DC01` or a domain-joined administration machine.
- Windows PowerShell with the ActiveDirectory module available.
- An account with the permissions required for the requested operation.
- Review the target user, OU and group before making changes.

```powershell
Import-Module ActiveDirectory
```

## Script index

| Script | Purpose | Changes AD? |
|---|---|---|
| `user-management/New-NexusUser.ps1` | Interactive onboarding; collects name, department, job title, username and email; validates the target OU/group; creates the account; assigns the department group; verifies attributes | Yes – creates a user and group membership |
| `user-management/Disable-NexusUser.ps1` | Displays employee details and memberships, requires the operator to type `DISABLE`, disables the account and records the offboarding timestamp in Description | Yes – disables a user and updates Description |
| `user-management/Add-NexusUserToGroup.ps1` | Validates the user and group, checks direct/nested membership, requires confirmation and verifies the direct membership change | Yes – changes group membership |
| `reporting/Get-ADUserReport.ps1` | Exports users under the Nexus Users OU with identity, department, title, mail, enabled state, logon/password dates and OU information | No – read-only |
| `reporting/Get-ADInactiveUsers.ps1` | Finds enabled users with no recorded logon or a `LastLogonDate` older than the selected threshold | No – read-only |

## Examples

Run commands from the repository root:

```powershell
.\powershell\user-management\New-NexusUser.ps1
```

```powershell
.\powershell\user-management\Disable-NexusUser.ps1 -Identity "olivia.parker"
```

```powershell
.\powershell\user-management\Add-NexusUserToGroup.ps1 -Username "alex.morgan" -GroupName "GG-HR-Users"
```

```powershell
.\powershell\reporting\Get-ADUserReport.ps1 -OutputPath "C:\Nexus-Reports\AD-User-Report.csv"
```

```powershell
.\powershell\reporting\Get-ADInactiveUsers.ps1 -DaysInactive 90 -OutputPath "C:\Nexus-Reports\AD-Inactive-Users.csv"
```

## Operational notes

- The onboarding script defaults the email attribute to the lab namespace. An AD `mail` attribute does not provision a mailbox or provide email service.
- The offboarding script disables rather than deletes the account, preserving the directory object for review and possible recovery.
- The group-management script's test temporarily added Alex Morgan to `GG-HR-Users`; that test membership was subsequently removed. Alex remains in `GG-IT-Users`.
- `LastLogonDate` is replicated and approximate. It can lag behind an actual logon and should not be treated as a real-time authentication audit.
- The inactive-account report is advisory. Investigate an account and any business/service-account exceptions before taking action.
- CSV reports may contain employee information. Store them outside the repository and do not commit generated exports.
- Never commit passwords, recovery keys or secrets.

## Validation

See [`documentation/procedures/powershell-automation-validation.md`](../documentation/procedures/powershell-automation-validation.md) for the lab tests and evidence references.
