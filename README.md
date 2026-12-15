# Nexus Technologies – IT Support Homelab

A practical, portfolio-focused IT support and systems administration lab built with Windows Server, Active Directory, DNS, PowerShell and Hyper-V. The environment is designed to grow into a hybrid on-premises and cloud lab over time.

## Project objectives

- Build and administer a Windows Server Active Directory domain.
- Practise identity lifecycle tasks: users, groups, organisational units and access management.
- Develop repeatable PowerShell administration scripts.
- Document network design, configuration, testing and troubleshooting.
- Extend the environment later with Windows clients, Microsoft Entra ID, Azure and an IT service management platform.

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
| OU hierarchy | Created |
| Department security groups | Created |
| Five sample employee accounts | Created and assigned to groups |
| Windows 11 domain client | Planned |
| Group Policy configuration | Planned |
| File server and permissions | Planned |
| Microsoft Entra ID / Azure | Planned |
| GLPI ticketing system | Planned |

## Lab environment

- Host OS: Windows 11 Pro
- Hypervisor: Hyper-V
- Server VM: `DC01` – Windows Server 2025 Standard Evaluation (Desktop Experience)
- VM resources: Generation 2, 2 vCPU, 4 GB fixed RAM, 60 GB dynamically expanding VHDX
- Virtual switch: `Nexus-Lab-Internal`
- Lab subnet: `192.168.50.0/24`
- Host virtual adapter: `192.168.50.1/24`
- Domain controller: `192.168.50.10/24`
- Domain DNS name: `ad.nexus.local`

The lab subnet is intentionally separate from the home LAN. `DC01` currently has no default gateway configured.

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

## Sample users and groups

| Display name | Username | Department | Security group |
|---|---|---|---|
| Alex Morgan | `alex.morgan` | IT | `GG-IT-Users` |
| Sarah Chen | `sarah.chen` | HR | `GG-HR-Users` |
| James Wilson | `james.wilson` | Finance | `GG-Finance-Users` |
| Emma Davis | `emma.davis` | Sales | `GG-Sales-Users` |
| Liam Taylor | `liam.taylor` | Operations | `GG-Operations-Users` |


## Repository structure

```text
architecture/             Architecture and network design
active-directory/         AD OU, users, groups, DNS and GPO documentation
powershell/               Reusable administration scripts
documentation/            Procedures and troubleshooting notes
evidence/                 Screenshots and test evidence
azure/                    Future Azure work
entra-id/                 Future Entra ID work
ticketing-system/         Future ITSM work
```

## Running the PowerShell scripts

Run AD administration scripts from an elevated PowerShell session on `DC01`, or on a domain-joined administration machine with the ActiveDirectory PowerShell module and suitable delegated permissions.

Example:

```powershell
Import-Module ActiveDirectory
.\powershell\reporting\Get-ADUserReport.ps1
```

Review each script before running it. Some scripts make changes to Active Directory. Use the lab domain only.

## Known limitations

This is a single-host, single-domain-controller lab. It does not currently provide high availability, a second domain controller, production backup, internet routing for the lab subnet, cloud synchronisation or production-grade monitoring.

## Roadmap

1. Document the current Hyper-V, network and Active Directory build. [Done]
2. Capture screenshots of the current AD structure, users and groups. [Done]
3. Build and join a Windows client to the domain.
4. Practise Group Policy, DNS troubleshooting and client support.
5. Build file shares and NTFS/share permissions.
6. Add PowerShell reporting and user lifecycle automation.
7. Evaluate Azure and Entra ID integration when a suitable low-cost approach is available.
8. Deploy and configure an ITSM/ticketing platform.

