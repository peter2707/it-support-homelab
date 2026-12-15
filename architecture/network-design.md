# Network Design

## 1. Overview

The homelab uses a dedicated Hyper-V Internal virtual switch named `Nexus-Lab-Internal`. The lab subnet is `192.168.50.0/24`, separate from the physical home network.

An Internal switch allows communication between the Windows host and virtual machines connected to that switch.

## 2. Addressing plan

| Device / interface | IPv4 address | Prefix | Default gateway | DNS |
|---|---:|---:|---|---|
| Host: `vEthernet (Nexus-Lab-Internal)` | `192.168.50.1` | `/24` | Not configured | Not configured |
| `DC01` – lab NIC | `192.168.50.10` | `/24` | Not configured | `192.168.50.10` |

Subnet: `192.168.50.0/24`  
Subnet mask: `255.255.255.0`  
Usable host range: `192.168.50.1` – `192.168.50.254`  
Broadcast address: `192.168.50.255`

The server uses a static address so that domain clients can consistently locate AD DS and DNS.

## 3. Hyper-V switch

**Switch name:** `Nexus-Lab-Internal`  
**Switch type:** Internal

An Internal switch provides connectivity between the Hyper-V host and attached VMs. It is appropriate for the current isolated lab because the host can administer the VM without bridging the lab directly onto the home LAN.

The three common Hyper-V switch types are:

- **External:** Connects VMs to a physical network adapter and, depending on the network, the wider network/internet.
- **Internal:** Connects VMs to one another and to the host.
- **Private:** Connects VMs to one another only; the host is not connected through that switch.

## 4. DNS and Active Directory

`DC01` hosts the AD DS domain `ad.nexus.local` and DNS. Its lab interface points DNS to itself (`192.168.50.10`).

Domain-joined clients should use the domain controller's DNS service to locate Active Directory services. A client should not use a public DNS server as its only DNS server when it needs to locate this AD domain.

## 5. Gateway and internet access

No default gateway is currently configured on `DC01`. This is intentional for the isolated lab design. Internet access, routing, NAT and firewall policy can be introduced as a separate networking exercise later.

Do not add a gateway or change the switch design just to make an optional connectivity test pass. First identify a concrete requirement for external connectivity.

## 6. Validation scripts

Run these on `DC01` in PowerShell:

```powershell
Get-NetIPConfiguration
```

```powershell
Get-NetIPAddress -AddressFamily IPv4
```

```powershell
Get-DnsClientServerAddress -AddressFamily IPv4
```

```powershell
Resolve-DnsName ad.nexus.local
```

```powershell
Get-ADDomain
```

The expected key values are the `192.168.50.10` server address and the `ad.nexus.local` AD domain. Record actual command output in evidence only after checking it.

## 7. Future network improvements

Potential later exercises include a dedicated client subnet, routing/NAT, Windows Firewall rules, DNS forwarders, DHCP, VLAN concepts and a second domain controller.
