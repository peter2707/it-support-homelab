
# Get-ADInactiveUsers.ps1
# Finds enabled accounts with no recorded logon or a logon older than the selected threshold.
# LastLogonDate is replicated with a delay and is not a real-time logon record.

[CmdletBinding()]
param(
    [ValidateRange(1, 3650)]
    [int]$DaysInactive = 90,

    [string]$OutputPath = ".\AD-Inactive-Users.csv"
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    Write-Host "`n=== Nexus Technologies - Inactive Account Report ===" -ForegroundColor Cyan

    # Calculate inactivity threshold
    $cutoff = (Get-Date).AddDays(-$DaysInactive)

    # Identify Nexus Users OU
    $domainDN = (Get-ADDomain).DistinguishedName
    $searchBase = "OU=Users,OU=Nexus,$domainDN"

    Get-ADOrganizationalUnit -Identity $searchBase -ErrorAction Stop | Out-Null

    # Retrieve enabled accounts
    $report = @(Get-ADUser -Filter 'Enabled -eq $true' -SearchBase $searchBase -SearchScope Subtree -Properties Department,LastLogonDate,whenCreated,PasswordLastSet,DistinguishedName |
        Where-Object { -not $_.LastLogonDate -or $_.LastLogonDate -lt $cutoff } |
        Select-Object Name,SamAccountName,Department,Enabled,LastLogonDate,whenCreated,PasswordLastSet,@{Name="OrganisationalUnit";Expression={($_.DistinguishedName -split ",",2)[1] -replace ",DC=.*$",""}},@{Name="InactivityStatus";Expression={if (-not $_.LastLogonDate) {"No recorded logon"} else {"Inactive for more than $DaysInactive days"}}} |
        Sort-Object Department,Name)

    # Resolve output path and create directory if necessary
    $resolvedOutputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)
    $outputDirectory = Split-Path -Parent $resolvedOutputPath

    if (-not (Test-Path -LiteralPath $outputDirectory)) {
        New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
    }

    # Export report
    $report | Export-Csv -Path $resolvedOutputPath -NoTypeInformation -Encoding UTF8

    if (-not (Test-Path -LiteralPath $resolvedOutputPath)) {
        throw "CSV export failed. Output file was not created."
    }

    Write-Host "`nInactive account report generated." -ForegroundColor Green
    Write-Host "Inactivity threshold: $DaysInactive days"
    Write-Host "Cutoff date: $cutoff"
    Write-Host "Accounts found: $($report.Count)"
    Write-Host "Report location: $resolvedOutputPath"
}
catch {
    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
