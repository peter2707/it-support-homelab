# Lab Evidence

Screenshots are grouped by the area they demonstrate.

## Architecture
- `architecture/target-hybrid-architecture.png` – proposed target hybrid architecture. This is a roadmap diagram, not evidence that the cloud or future local components are deployed.

## Configurations
- `configurations/ad-ou-structure-gui.png` – Active Directory Users and Computers showing the Nexus OU hierarchy.
- `configurations/ad-ou-powershell-validation.png` – PowerShell output listing the created OUs.
- `configurations/ad-security-groups-powershell.png` – PowerShell output showing the five department security groups and their scope/category.
- `configurations/ad-user-provisioning-commands.png` – commands used to create the five fictional employee accounts. The temporary password is masked in the screenshot.
- `configurations/ad-user-group-assignment-commands.png` – commands used to add the sample users to department groups.
- `configurations/ad-finance-user-in-ou.png` – Active Directory Users and Computers showing James Wilson in the Finance OU.

## Testing
- `testing/ad-user-account-validation.png` – PowerShell output listing the five sample users and their distinguished names.
- `testing/ad-group-membership-output.png` – PowerShell output from the group membership query. Review the output carefully: the displayed `Group` column appears to contain usernames rather than group names, so this screenshot should be treated as command-run evidence, not definitive proof of each group-to-user mapping.

## Screenshot hygiene
These screenshots are from a fictional lab. Before publishing, check that no real personal data, passwords, recovery keys or other secrets are visible.
