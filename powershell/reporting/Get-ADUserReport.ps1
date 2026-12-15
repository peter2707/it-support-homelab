
# Get-ADUserReport.ps1
# Exports a report of all users under the Nexus Users OU.
# Requires ActiveDirectory module and appropriate AD permissions.

[CmdletBinding()]
param(
    [string]$OutputPath = ".\AD-User-Report.csv"
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    Write-Host "`n=== Nexus Technologies - Active Directory User Report ===" -ForegroundColor Cyan

    # Identify the Nexus Users OU
    $domainDN = (Get-ADDomain).DistinguishedName
    $searchBase = "OU=Users,OU=Nexus,$domainDN"

    # Validate the search location
    Get-ADOrganizationalUnit -Identity $searchBase -ErrorAction Stop | Out-Null

    # Retrieve users and reporting attributes
    $report = @(Get-ADUser -Filter * -SearchBase $searchBase -SearchScope Subtree -Properties Department,Title,Mail,LastLogonDate,whenCreated,PasswordLastSet,PasswordNeverExpires,AccountExpirationDate,DistinguishedName |
        Select-Object Name,SamAccountName,UserPrincipalName,Department,Title,Mail,Enabled,LastLogonDate,whenCreated,PasswordLastSet,PasswordNeverExpires,AccountExpirationDate,@{Name="OrganisationalUnit";Expression={($_.DistinguishedName -split ",",2)[1] -replace ",DC=.*$",""}} |
        Sort-Object Department,Name)

    # Convert the output path to an absolute path
    $resolvedOutputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)
    $outputDirectory = Split-Path -Parent $resolvedOutputPath

    # Create the destination directory if required
    if (-not (Test-Path -LiteralPath $outputDirectory)) {
        New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
    }

    # Export the report
    $report | Export-Csv -Path $resolvedOutputPath -NoTypeInformation -Encoding UTF8

    # Verify the export
    if (-not (Test-Path -LiteralPath $resolvedOutputPath)) {
        throw "CSV export failed. Output file was not created."
    }

    Write-Host "`nReport successfully exported." -ForegroundColor Green
    Write-Host "Records: $($report.Count)"
    Write-Host "Location: $resolvedOutputPath"
}
catch {
    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
