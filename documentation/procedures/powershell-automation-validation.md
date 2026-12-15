# PowerShell Automation – Validation Record

## Environment

- Domain: `ad.nexus.local`
- Domain controller: `DC01`
- PowerShell module: ActiveDirectory
- Target OU for employee accounts: `OU=Users,OU=Nexus,DC=ad,DC=nexus,DC=local`
- Department groups: `GG-IT-Users`, `GG-HR-Users`, `GG-Finance-Users`, `GG-Sales-Users` and `GG-Operations-Users`

## Scripts validated

| Script | Validation performed | Observed result |
|---|---|---|
| `New-NexusUser.ps1` | Created Daniel Roberts in IT with a job title and email attribute; queried the account and group memberships | User enabled; Department, Title and Mail populated; member of `GG-IT-Users` |
| `Disable-NexusUser.ps1` | Offboarded Olivia Parker, queried Enabled/Description, then reran the script | Account disabled; Description recorded offboarding timestamp; second run safely reported already disabled |
| `Add-NexusUserToGroup.ps1` | Added Alex Morgan to `GG-HR-Users`, queried memberships, then removed the temporary test membership | Addition verified; cleanup verified; Alex retained `GG-IT-Users` only, apart from Domain Users |
| `Get-ADUserReport.ps1` | Exported directory inventory to CSV and inspected selected attributes | CSV generated successfully; Department, Title, Mail and additional directory fields visible |
| `Get-ADInactiveUsers.ps1` | Generated report with 90-day threshold | CSV generated successfully; four enabled accounts had no recorded logon at the time of capture |

## Reproduction commands

Run from the repository root on DC01 (adjust paths if running from another directory):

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
.\powershell\reporting\Get-ADInactiveUsers.ps1 -DaysInactive 90 -OutputPath "C:\Nexus-Reports\AD-Inactive-User-Report.csv"
```

## Verification commands

```powershell
Get-ADUser daniel.roberts -Properties Department,Title,Mail,Enabled | Format-List Name,SamAccountName,Department,Title,Mail,Enabled
```

```powershell
Get-ADPrincipalGroupMembership daniel.roberts | Select-Object Name
```

```powershell
Get-ADUser olivia.parker -Properties Enabled,Description | Select-Object Name,Enabled,Description
```

```powershell
Get-ADPrincipalGroupMembership alex.morgan | Select-Object Name
```

```powershell
Import-Csv "C:\Nexus-Reports\AD-User-Report.csv" | Format-Table Name,Department,Title,Mail,Enabled -AutoSize
```

## Notes and limitations

- The inactive-user report uses `LastLogonDate`, which is a replicated approximate value. A blank value means no replicated last-logon timestamp was available when the report ran, not definitive proof that the person never authenticated.
- The inactive report does not disable accounts. Human review is required before any account action.
