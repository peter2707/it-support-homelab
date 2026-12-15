# Lab Evidence

Screenshots are grouped by the configuration or test they demonstrate. They document the state observed during the lab session; they are not a substitute for the written procedures or a claim of production readiness.

## Architecture

- `architecture/target-hybrid-architecture.png` – proposed target hybrid architecture. This is a roadmap diagram, not evidence that cloud components are deployed.

## Configurations

- `configurations/ad-ou-structure-gui.png` – Active Directory Users and Computers showing the Nexus OU hierarchy.
- `configurations/ad-ou-powershell-validation.png` – PowerShell output listing the created OUs.
- `configurations/ad-security-groups-powershell.png` – department security groups and their scope/category.
- `configurations/ad-user-provisioning-commands.png` – commands used to create the original fictional employee accounts; password input is masked.
- `configurations/ad-user-group-assignment-commands.png` – commands used to assign users to department groups.
- `configurations/ad-finance-user-in-ou.png` – James Wilson located in the Finance OU.

## PowerShell testing – account lifecycle

- `testing/offboarding-olivia-success.webp` – Olivia Parker's offboarding script successfully disables the account and records the offboarding timestamp.
- `testing/offboarding-olivia-verification.webp` – AD query verifies `Enabled` is `False` and the Description contains the offboarding record.
- `testing/offboarding-already-disabled.webp` – rerunning the offboarding script detects the account is already disabled and makes no further change.
- `testing/onboarding-daniel-success.webp` – onboarding script creates Daniel Roberts and displays the populated Department, Title and Mail attributes.
- `testing/onboarding-daniel-verification.webp` – AD query verifies Daniel's attributes and membership in `GG-IT-Users`.

## PowerShell testing – group membership

- `testing/group-membership-add-alex.webp` – operator confirms adding Alex Morgan to `GG-HR-Users` and the script reports success.
- `testing/group-membership-before-cleanup.webp` – group membership query shows Alex temporarily in both IT and HR groups.
- `testing/group-membership-cleanup.webp` – HR test membership is removed; the final query shows Alex in `GG-IT-Users` only (plus Domain Users).

## PowerShell testing – reporting

- `testing/user-report-export.webp` – user inventory report exports successfully to `C:\Nexus-Reports` (seven records at the time of this capture, before Daniel Roberts was added).
- `testing/inactive-user-report-export.webp` – inactive-account report exports successfully with the 90-day threshold and identifies four accounts at the time of capture.
- `testing/user-report-department-title-email.webp` – report output showing populated Department, Title and Mail attributes for the original seven accounts.
- `testing/user-report-detailed-fields.webp` – detailed CSV inventory fields including enabled state, last logon, creation date and password last set.

## Earlier Active Directory evidence

- `testing/ad-user-account-validation.png` – PowerShell output listing the original sample users and distinguished names.
- `testing/ad-group-membership-output.png` – earlier group membership query evidence. The later group-management screenshots above show the explicit test, verification and cleanup sequence.

## Screenshot hygiene

All identities shown are fictional lab accounts. Password entry is masked in the onboarding evidence. Keep actual passwords, DSRM credentials, recovery keys and real personal information out of screenshots and source control. Generated CSV exports are not stored in this evidence folder as they should remain outside the Git repository.
