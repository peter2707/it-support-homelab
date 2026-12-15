# Active Directory DNS

## Current configuration

DNS was installed as part of the domain controller promotion on `DC01`. The AD domain is `ad.nexus.local`. The domain controller's lab IP is `192.168.50.10`, and its DNS client configuration points to itself.

DNS is essential to Active Directory because domain clients use DNS records to discover domain controllers and services.

## Validation

```powershell
Get-DnsServerZone
```

```powershell
Resolve-DnsName ad.nexus.local
```

```powershell
nslookup ad.nexus.local
```

## Troubleshooting checklist

1. Confirm the client has the correct IP configuration.
2. Confirm the client's DNS server is the domain controller's IP.
3. Check that the DNS Server service is running.
4. Confirm the AD-integrated zone exists.
5. Test name resolution before troubleshooting domain logon or domain join.

Do not add public DNS servers as the only DNS servers on a domain client. If internet name resolution is needed later, configure DNS forwarding appropriately.
