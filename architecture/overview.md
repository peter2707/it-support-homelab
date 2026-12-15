# Lab Architecture Overview

## 1. Purpose

This document describes the current Nexus Technologies IT Support Homelab architecture. The lab simulates the core identity and infrastructure services used by a small organisation and provides a safe environment for practising support and systems administration tasks.

## 2. Scenario

Nexus Technologies is a fictional organisation with IT, HR, Finance, Sales and Operations departments. A central Active Directory domain provides a directory for user identities and security groups. The lab will be extended with domain-joined workstations, Group Policy, file services and selected cloud services.

## 3. Physical and virtual environment

| Layer | Component | Configuration |
|---|---|---|
| Physical host | Windows 11 Pro PC | Hyper-V host |
| Hypervisor | Hyper-V | Local virtualisation |
| Virtual network | `Nexus-Lab-Internal` | Internal switch |
| Server VM | `DC01` | Windows Server 2025 Standard Evaluation, Desktop Experience |
| VM generation | Generation 2 | UEFI-based VM |
| CPU | 2 vCPU | Assigned to DC01 |
| Memory | 4 GB | Fixed; Dynamic Memory disabled |
| Storage | 60 GB VHDX | Dynamically expanding |

## 4. Identity and directory services

- AD DS is installed on `DC01`.
- `DC01` is promoted as the first domain controller in the `ad.nexus.local` forest.
- DNS is installed with the domain controller.
- NetBIOS domain name: `NEXUS`.
- The main organisational unit is `Nexus`, with child OUs for users, groups, computers and service accounts.
- Five fictional employee accounts have been created and added to department security groups.

## 5. Current logical layout

```text
Hyper-V host (Windows 11 Pro)
└── Nexus-Lab-Internal
    ├── Host virtual adapter: 192.168.50.1/24
    └── DC01: 192.168.50.10/24
        ├── Active Directory Domain Services
        ├── DNS
        └── Domain: ad.nexus.local
```

The lab network is isolated from the home LAN by using an Internal Hyper-V switch. The current server configuration has no default gateway.

## 6. Active Directory organisation

```text
DC=ad,DC=nexus,DC=local
└── OU=Nexus
    ├── OU=Users
    │   ├── OU=IT
    │   ├── OU=HR
    │   ├── OU=Finance
    │   ├── OU=Sales
    │   └── OU=Operations
    ├── OU=Groups
    ├── OU=Computers
    │   ├── OU=Workstations
    │   └── OU=Servers
    └── OU=Service Accounts
```

## 7. Planned components – not yet deployed

| Component | Purpose |
|---|---|
| Windows 11 client VM | Domain join, user logon and endpoint troubleshooting |
| Group Policy | Centralised workstation and user configuration |
| File server | Shared folders and access control |
| Second domain controller | Practise replication and improve lab resilience |
| Microsoft Entra ID / Azure | Cloud identity and infrastructure exercises |
| GLPI or another ITSM platform | Ticket lifecycle and service desk workflows |

These are roadmap items.

## 8. Design limitations

- One physical Hyper-V host and one domain controller.
- No high availability or disaster recovery implementation.
- No second DNS/domain controller.
- No cloud identity synchronisation.
- No production monitoring or formal backup strategy.
- The lab uses a fictional internal domain name and fictional user data.

## 9. Security considerations

Use the environment only for learning. Keep the DSRM password and administrator credentials out of source control. Never store passwords in scripts or documentation. Review scripts before execution and use least-privilege accounts for future delegated administration exercises.
