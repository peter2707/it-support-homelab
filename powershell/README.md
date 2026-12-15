# PowerShell Administration Scripts

These scripts are intended for the Nexus Technologies lab domain `ad.nexus.local`.

## Requirements

- Run from `DC01` or a domain-joined administration machine.
- Install/import the ActiveDirectory module.
- Use an account with the permissions required for the requested operation.
- Review the script and confirm the target OU/account before running it.

```powershell
Import-Module ActiveDirectory
```

## Script index

| Script | Purpose |
|---|---|
| `user-management/New-NexusUser.ps1` | Create one user in a selected department OU and optionally add a department group |
| `user-management/Disable-NexusUser.ps1` | Disable an account after confirmation |
| `user-management/Add-NexusUserToGroup.ps1` | Add an existing user to an existing group |
| `reporting/Get-ADUserReport.ps1` | Export a basic user report to CSV |
| `reporting/Get-ADInactiveUsers.ps1` | Find enabled accounts with an old or missing last-logon timestamp |

## Examples

Run a script from the repository root:

```powershell
.\powershell\user-management\New-NexusUser.ps1
```

```powershell
.\powershell\reporting\Get-ADUserReport.ps1
```

Beware that CSV reports may contain employee information.
