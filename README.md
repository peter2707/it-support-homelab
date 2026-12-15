# Nexus Technologies – IT Support Homelab

A practical, portfolio-focused IT support and systems administration lab built with Windows Server, Active Directory, DNS, Group Policy, PowerShell and Hyper-V. The environment is designed to grow into a hybrid on-premises and cloud lab over time.

## Project objectives

- Build and administer a Windows Server Active Directory domain.
- Practise identity lifecycle tasks: onboarding, offboarding, password resets, group membership and account auditing.
- Configure and troubleshoot a domain-joined Windows workstation.
- Develop repeatable PowerShell administration and reporting scripts.
- Document architecture, configuration, procedures, tests and troubleshooting evidence.
- Extend the environment later with Microsoft Entra ID, Azure and an IT service management platform.

## Current implementation

| Component | Current state |
|---|---|
| Windows 11 Pro host | Deployed |
| Hyper-V | Enabled |
| Internal virtual switch | `Nexus-Lab-Internal` |
| Windows Server 2025 VM | `DC01` deployed |
| AD DS and DNS | Installed; domain controller promoted |
| AD domain | `ad.nexus.local` |
| NetBIOS domain | `NEXUS` |
| Nexus OU hierarchy | Created |
| Department security groups | Five global security groups created |
| Windows 11 client | `WS01` deployed, joined to the domain and used for domain-user sign-in |
| Group Policy | `NEXUS - Workstation Baseline` linked to the Workstations OU and verified on WS01 |
| PowerShell lifecycle scripts | Onboarding, offboarding and group-membership scripts implemented and tested |
| PowerShell reporting scripts | User inventory and inactive-account CSV reports generated and reviewed |
| File server and permissions | Not yet implemented |
| Microsoft Entra ID / Azure | Not yet implemented |
| GLPI / ITSM | Not yet implemented |

## Lab environment

- Host OS: Windows 11 Pro
- Hypervisor: Hyper-V
- Server VM: `DC01` – Windows Server 2025 Standard Evaluation (Desktop Experience)
- DC01 resources: Generation 2, 2 vCPU, 4 GB fixed RAM, 60 GB dynamically expanding VHDX
- Client VM: `WS01` – Windows 11 Pro
- Virtual switch: `Nexus-Lab-Internal` (Internal)
- Lab subnet: `192.168.50.0/24`
- Host virtual adapter: `192.168.50.1/24`
- Domain controller: `192.168.50.10/24`
- Workstation: `192.168.50.20/24`
- Domain controller DNS: `192.168.50.10`
- Domain DNS name: `ad.nexus.local`

The lab subnet is intentionally separate from the home LAN.

## Active Directory layout

```text
ad.nexus.local
└── Nexus
    ├── Users
    │   ├── IT
    │   ├── HR
    │   ├── Finance
    │   ├── Sales
    │   └── Operations
    ├── Groups
    ├── Computers
    │   ├── Workstations
    │   └── Servers
    └── Service Accounts
```

## Sample identities and groups

The lab contains eight fictional user accounts. The original five department users have populated Department, Title and Mail attributes. Daniel Roberts was subsequently created using the updated onboarding script. Michael Brown and Olivia Parker are retained as disabled offboarding test accounts.

| Display name | Username | Department | Account state | Department group |
|---|---|---|---|---|
| Alex Morgan | `alex.morgan` | IT | Enabled | `GG-IT-Users` |
| Daniel Roberts | `daniel.roberts` | IT | Enabled | `GG-IT-Users` |
| Sarah Chen | `sarah.chen` | HR | Enabled | `GG-HR-Users` |
| Olivia Parker | `olivia.parker` | HR | Disabled | `GG-HR-Users` |
| James Wilson | `james.wilson` | Finance | Enabled | `GG-Finance-Users` |
| Emma Davis | `emma.davis` | Sales | Enabled | `GG-Sales-Users` |
| Michael Brown | `michael.brown` | Sales | Disabled | `GG-Sales-Users` |
| Liam Taylor | `liam.taylor` | Operations | Enabled | `GG-Operations-Users` |

All identities and email attributes are fictional lab data. The `@nexus.local` / `@ad.nexus.local` values are directory attributes only.

## Group Policy baseline

The `NEXUS - Workstation Baseline` GPO is linked to the Workstations OU and has been applied and verified on WS01. Configured computer policies include:

- Windows Defender Firewall enabled for Domain, Private and Public profiles.
- Interactive logon machine inactivity limit set to 900 seconds.
- Removable storage classes denied access.

Computer-scope policy application was checked with `gpresult`, and the resulting registry/firewall settings were verified on WS01. User-scope policies should be linked to the appropriate user OUs separately.

## PowerShell automation

Five scripts are maintained under `powershell/`:

| Script | Purpose |
|---|---|
| `user-management/New-NexusUser.ps1` | Interactive employee onboarding; validates input, creates the user, populates Department/Title/Mail, assigns the department group and verifies the result |
| `user-management/Disable-NexusUser.ps1` | Displays account details, requests confirmation, disables the account and records an offboarding description |
| `user-management/Add-NexusUserToGroup.ps1` | Validates an enabled user and group, checks membership, requests confirmation and verifies the addition |
| `reporting/Get-ADUserReport.ps1` | Exports user inventory and directory attributes to CSV |
| `reporting/Get-ADInactiveUsers.ps1` | Reports enabled users with no recorded logon or a logon older than a configurable threshold |

The scripts were exercised against the lab domain. The onboarding test created Daniel Roberts; the offboarding test disabled Olivia Parker; the group-membership test temporarily added Alex Morgan to the HR group and then removed that test membership. The reporting scripts generated CSV outputs, including an inactive-account report using a 90-day threshold.

See [PowerShell documentation](powershell/README.md) and [automation validation procedure](documentation/procedures/powershell-automation-validation.md).

## Repository structure

```text
architecture/             Architecture and network design
active-directory/         AD OU, users, groups, DNS and GPO documentation
powershell/               Reusable administration scripts
  user-management/        User lifecycle and group management
  reporting/              CSV reporting and auditing
documentation/            Procedures and troubleshooting notes
evidence/                 Screenshots and test evidence
azure/                    Future Azure work
entra-id/                 Future Entra ID work
ticketing-system/          Future ITSM work
```

## Running the PowerShell scripts

Run AD administration scripts from an elevated PowerShell session on `DC01`, or from a domain-joined administration machine with the ActiveDirectory module and suitable delegated permissions. Run scripts from the repository root, for example:

```powershell
Import-Module ActiveDirectory
.\powershell\user-management\New-NexusUser.ps1
.\powershell\reporting\Get-ADUserReport.ps1
```

Review each script before running it. User lifecycle and group-management scripts change Active Directory. Use the lab domain only.

## Security and repository hygiene

- Never commit passwords, password exports, private keys, certificates, tokens or `.env` files.
- Do not upload VM disks, Windows installation ISOs, backups or sensitive exports.
- Scripts must not contain hardcoded passwords; use secure prompts or approved credential handling.
- Keep generated CSV exports out of source control unless they have been explicitly sanitised and approved for publication.
- Keep evidence screenshots free of passwords, recovery keys and real personal data.

## Known limitations

This is a single-host, single-domain-controller lab. It does not currently provide high availability, a second domain controller, production backup, internet routing for the lab subnet, cloud synchronisation, a file server, production-grade monitoring or a mail service. These are deliberate scope limitations, not claims of enterprise readiness.

## Roadmap

1. Continue practical support incidents: password resets, account lockouts, DNS resolution, domain authentication and Group Policy troubleshooting.
2. Deploy file shares and practise share/NTFS permissions.
3. Add a second domain controller and practise DNS/AD replication.
4. Evaluate low-cost Entra ID and Azure integration.
5. Deploy an ITSM platform and document ticket workflows.
