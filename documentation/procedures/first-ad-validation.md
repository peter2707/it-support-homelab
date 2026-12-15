# Procedure: Validate the Active Directory Build

## Purpose

Checklist for after installing AD DS, promoting `DC01`, creating the Nexus OU structure and provisioning the sample users/groups.

## 1. Confirm domain and forest

Run in PowerShell on `DC01`:

```powershell
Get-ADDomain
```

```powershell
Get-ADForest
```

Expected domain DNS root: `ad.nexus.local`  
Expected NetBIOS name: `NEXUS`

## 2. Confirm domain controller and services

```powershell
Get-ADDomainController -Filter *
```

```powershell
Get-Service NTDS, DNS, Netlogon
```

Confirm the services are running. Investigate any unexpected state before proceeding.

## 3. Confirm OU structure

```powershell
Get-ADOrganizationalUnit -Filter * -SearchBase (Get-ADDomain).DistinguishedName | Select-Object Name, DistinguishedName
```

Compare the output with `active-directory/organisational-units/README.md`.

## 4. Confirm sample users

```powershell
Get-ADUser -Filter * -SearchBase "OU=Users,OU=Nexus,$((Get-ADDomain).DistinguishedName)" -Properties Department | Select-Object Name, SamAccountName, UserPrincipalName, Department, Enabled
```

Confirm the five fictional sample accounts appear in their intended department OUs.

## 5. Confirm group membership

```powershell
Get-ADGroup -Filter * -SearchBase "OU=Groups,OU=Nexus,$((Get-ADDomain).DistinguishedName)" | ForEach-Object { Get-ADGroupMember -Identity $_ | Select-Object @{Name="Group";Expression={$_.Name}}, Name, SamAccountName }
```

Confirm each sample employee is a member of the matching department group.

## 6. Confirm DNS

```powershell
Resolve-DnsName ad.nexus.local
```

```powershell
Get-DnsServerZone
```

## 7. Records

Screenshots of:
- AD Users and Computers showing the Nexus OU tree.
- Each department OU showing its sample user.
- The Groups OU and group membership.
- PowerShell output confirming domain and DNS configuration.

Stored screenshots are under `evidence/configurations/` or `evidence/testing/`.
