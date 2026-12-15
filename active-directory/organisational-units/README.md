# Active Directory Organisational Units

## Purpose

Organisational Units (OUs) provide logical containers for directory objects. They help administrators organise users and computers, scope Group Policy Objects and delegate administrative tasks.

## Implemented OU structure

```text
OU=Nexus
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

The OUs were created beneath the domain naming context and configured with accidental-deletion protection.

## Why this structure?

- Department OUs keep user accounts organised by business function.
- The Groups OU provides a central location for security groups.
- Workstations and Servers can receive different computer policies.
- Service accounts are separated from ordinary employee accounts.
- Department-level OUs provide useful scopes for future delegated administration and Group Policy.

## Important distinction

An OU is a directory container. A security group is used to assign permissions and grant access. Do not use OUs as a replacement for security groups.

## Validation

```powershell
Get-ADOrganizationalUnit -Filter * -SearchBase (Get-ADDomain).DistinguishedName | Select-Object Name,DistinguishedName
```

To inspect the tree in Active Directory Users and Computers, expand the domain and the `Nexus` OU.

## Evidences

Screenshots under `evidence/configurations/` showing the OU hierarchy in Active Directory Users and Computers.
