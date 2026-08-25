# 10 - BitLocker Disk Encryption

## Overview

This section documents the configuration, deployment,
troubleshooting, and verification of BitLocker disk
encryption for the managed Windows endpoint
`INTUNE-WIN-01`.

The goal was to demonstrate how Microsoft Intune can
centrally enforce Windows disk encryption, protect recovery
information, and provide administrators with recovery-key
visibility for enterprise-managed endpoints.

The BitLocker workflow used in this lab was:

**Create Policy → Assign Policy → Synchronize Device →
Verify Encryption → Configure Key Protectors → Verify
Recovery Key**

---

## Managed Endpoint

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

**Virtualization Platform:** VirtualBox

**Ownership:** Corporate

**Microsoft Entra Join State:** Joined

---

## Objectives

The objectives of this section were to:

- Create an Intune BitLocker policy
- Configure operating-system drive encryption
- Configure encryption method and cipher strength
- Configure BitLocker recovery options
- Assign the policy to the lab test group
- Verify policy deployment
- Verify encryption locally with PowerShell
- Troubleshoot missing BitLocker key protectors
- Add a TPM protector
- Add a recovery-password protector
- Resume BitLocker protection
- Verify the recovery key in Intune
- Demonstrate enterprise recovery-key management

---

# BitLocker Policy Creation

The BitLocker policy was created through:

**Microsoft Intune Admin Center → Endpoint security →
Disk encryption**

A Windows BitLocker policy was created for the managed
endpoint.

The policy was named:

`Windows 11 - Corporate BitLocker Policy`

The policy was assigned to:

`Intune-Test-Users`

---

# Require Device Encryption

The policy configured:

**Require Device Encryption:** Enabled

This instructs supported Windows endpoints to use BitLocker
encryption for the operating-system drive.

Disk encryption helps protect organizational data if a
device is:

- Lost
- Stolen
- Removed from service
- Accessed without authorization
- Reassigned without proper sanitization

---

# Encryption Method and Cipher Strength

The BitLocker policy configured encryption settings for
supported drives.

The operating-system drive encryption method was configured
as:

**XTS-AES 256-bit**

Fixed data drives were also configured for:

**XTS-AES 256-bit**

Removable drives were configured with a supported 256-bit
encryption method.

These settings demonstrated centralized control over
BitLocker encryption standards.

---

# Operating System Drive Encryption

The operating-system drive was configured for:

**Used Space Only encryption**

Used Space Only encryption can reduce the time required to
initially encrypt a new or lightly used device because only
currently used disk sectors are encrypted.

This is commonly useful during new-device provisioning.

---

# BitLocker Recovery Configuration

Recovery options were configured as part of the policy.

The operating-system drive was configured to allow a:

**48-digit recovery password**

Recovery information was configured for centralized
management.

This is important because BitLocker recovery information
may be required if:

- TPM validation fails
- Hardware changes
- Boot configuration changes
- The user is locked out
- Recovery mode is triggered
- An administrator needs to recover the encrypted drive

---

# Policy Assignment

The BitLocker policy was assigned to:

`Intune-Test-Users`

The assignment appeared as:

**Active**

This demonstrated controlled policy targeting rather than
immediately applying the configuration to every user or
device in the tenant.

---

# Policy Creation Verification

After reviewing the policy settings and assignment, the
configuration was created.

The Endpoint Security Disk encryption page displayed:

`Windows 11 - Corporate BitLocker Policy`

The policy showed:

**Assigned: Yes**

This confirmed successful creation and assignment.

---

# Device Deployment Status

The BitLocker policy was monitored after deployment.

The policy status showed:

**Succeeded: 1**

with:

- Error: 0
- Conflict: 0
- Not applicable: 0
- In progress: 0

This indicated successful policy processing for the managed
endpoint.

---

# Device Assignment Status

The BitLocker device assignment report showed:

`INTUNE-WIN-01`

with:

**Status: Success**

This linked the BitLocker policy directly to the managed
Windows endpoint.

---

# Per-Setting Status

The policy's per-setting report was reviewed.

Configured BitLocker settings reported:

**Succeeded**

Examples included:

- Require Device Encryption
- Allow Standard User Encryption
- Configure Recovery Password Rotation
- Drive encryption method
- Operating-system drive encryption type
- BitLocker recovery configuration

This provided granular evidence that the policy settings
were received by the endpoint.

---

# Initial BitLocker Verification

BitLocker status was verified locally using Administrator
PowerShell.

The primary command was:

```powershell
Get-BitLockerVolume

Additional details were obtained using:

'''powershell
manage-bde -status

The operating-system drive showed:

Volume: C:
Fully encrypted
Encryption percentage: 100%
Used Space Only encryption
BitLocker enabled

This confirmed that the operating-system volume had been
encrypted.

Initial Encryption State

The endpoint initially showed:

MountPoint           : C:
VolumeStatus         : FullyEncrypted
EncryptionPercentage : 100
EncryptionMethod     : XtsAes128
ProtectionStatus     : Off
KeyProtector          : {}

This was an important troubleshooting observation.

The drive itself was fully encrypted, but BitLocker
protection was not active because no secure key protector
was configured.

Resume-BitLocker Error

An attempt was made to resume BitLocker protection using:

'''powershell
Resume-BitLocker -MountPoint "C:"

PowerShell returned an error indicating:

At least one secure key protector is required for this
operation to be performed.

This demonstrated the difference between:

A drive being encrypted
BitLocker protection being actively enforced

Encryption alone was not sufficient because the drive
lacked a valid key protector.

TPM Verification

Before adding a TPM protector, TPM state was verified
using:

'''powershell
Get-Tpm |
Select-Object TpmPresent,TpmReady,TpmEnabled,TpmActivated

The endpoint reported:

TpmPresent   : True
TpmReady     : True
TpmEnabled   : True
TpmActivated : True

This confirmed that the VirtualBox Windows 11 virtual
machine had a functional TPM available for BitLocker.

TPM Key Protector

A TPM key protector was added using:

'''powershell
Add-BitLockerKeyProtector -MountPoint "C:" -TpmProtector

After the command completed, BitLocker reported:

KeyProtector : {Tpm}

This provided a secure hardware-backed protector for the
operating-system drive.

Recovery Password Protector

A recovery-password protector was then added:

'''powershell
Add-BitLockerKeyProtector -MountPoint "C:"
-RecoveryPasswordProtector

Windows generated a 48-digit BitLocker recovery password.

The actual recovery password is sensitive security
information and should not be published in a public GitHub
repository.

After adding the recovery protector, BitLocker showed:

KeyProtector : {Tpm, RecoveryPassword}

This provided both:

TPM-based normal boot protection
Recovery-password access for administrative recovery
Resume BitLocker Protection

After valid key protectors were configured, BitLocker
protection was resumed:

'''powershell
Resume-BitLocker -MountPoint "C:"

The operation completed successfully.

Final verification was performed with:

'''powershell
Get-BitLockerVolume -MountPoint "C:" |
Format-List MountPoint,
VolumeStatus,
ProtectionStatus,
EncryptionPercentage,
EncryptionMethod,
KeyProtector

The final state showed:

MountPoint           : C:
VolumeStatus         : FullyEncrypted
ProtectionStatus     : On
EncryptionPercentage : 100
EncryptionMethod     : XtsAes128
KeyProtector          : {Tpm, RecoveryPassword}

This confirmed that the operating-system drive was both
fully encrypted and actively protected.

Intune Recovery Key Verification

The BitLocker recovery key was also visible from the
Microsoft Intune Admin Center.

Navigation:

Devices → All devices → INTUNE-WIN-01 → Recovery keys

The device record displayed:

Device name
BitLocker Key ID
Recovery-key entry
Drive type
Backup date

The recovery key was associated with the operating-system
drive.

This demonstrated centralized recovery-key management.

Recovery Key Security

The actual BitLocker recovery password should be treated as
sensitive information.

For portfolio documentation:

Do not publish the full 48-digit recovery password
Redact recovery secrets in screenshots
Do not commit recovery passwords to GitHub
Do not store recovery secrets in README files
Preserve only non-sensitive evidence such as the
recovery-key record and Key ID

This demonstrates appropriate administrative handling of
sensitive recovery information.

Recovery Key Purpose

BitLocker recovery keys allow authorized administrators or
users to recover an encrypted endpoint when standard unlock
methods fail.

Examples include:

TPM failure
Firmware changes
Secure Boot changes
Hardware replacement
Boot configuration modification
BitLocker recovery mode
Device troubleshooting

Centralized backup ensures that an organization does not
lose access to encrypted business data.

Encryption vs Protection

One of the most important lessons from this section was the
distinction between encryption state and protection state.

Fully Encrypted

This means the contents of the drive have been encrypted.

Example:

VolumeStatus : FullyEncrypted
EncryptionPercentage : 100


Protection On


This means BitLocker currently has valid key protectors
enforcing access to the encrypted drive.

Example:

ProtectionStatus : On
KeyProtector : {Tpm, RecoveryPassword}

A drive can therefore be fully encrypted while protection
remains suspended or unavailable.

This exact condition was encountered and resolved during
the lab.

Troubleshooting Workflow

The BitLocker issue was resolved through the following
process:

Verify current BitLocker state.
Confirm drive was fully encrypted.
Identify ProtectionStatus: Off.
Identify missing KeyProtector.
Attempt Resume-BitLocker.
Review secure-key-protector error.
Verify TPM readiness.
Add TPM protector.
Add recovery-password protector.
Resume BitLocker.
Verify ProtectionStatus: On.
Verify recovery-key availability in Intune.

This provided a realistic encryption troubleshooting
scenario.

Enterprise BitLocker Workflow

A common enterprise BitLocker workflow can be represented
as:
Intune BitLocker Policy
        |
        v
Managed Windows Device
        |
        v
Drive Encryption
        |
        v
TPM Key Protector
        +
Recovery Password
        |
        v
Recovery Key Backup
        |
        v
Microsoft Intune

This gives organizations both endpoint protection and
administrative recovery capabilities.

Help Desk Relevance

BitLocker is frequently encountered by enterprise IT
support technicians.

Common support scenarios include:

User receives BitLocker recovery screen
Recovery password required after hardware change
BitLocker protection suspended
Recovery key missing
Encryption incomplete
TPM unavailable
Security policy not applying
Endpoint reported noncompliant because encryption is
disabled

A support technician may need to:

Verify the device identity.
Locate the device in Intune.
Review recovery keys.
Confirm the recovery-key ID.
Verify the authorized user.
Provide recovery assistance according to organizational
policy.
Confirm BitLocker returns to a protected state.
BitLocker and Compliance

BitLocker can also participate in an organization's overall
compliance strategy.

A managed endpoint can be evaluated for security controls
before receiving access to organizational resources.

The lab later demonstrated this larger security
relationship:
BitLocker
   +
Defender
   +
Firewall
   +
Secure Boot
   |
   v
Device Compliance
   |
   v
Conditional Access

This connects data-at-rest protection with identity and
access security.

Screenshots

Supporting evidence for this section is stored in:

Screenshots/10-BitLocker/

Evidence includes:

BitLocker policy configuration
Policy review and assignment
Successful policy creation
Device assignment success
Per-setting success
PowerShell BitLocker verification
TPM verification
TPM protector creation
Recovery-password protector creation
Final ProtectionStatus On
Intune recovery-key record

Screenshots containing the actual recovery password should
be redacted or excluded from the public repository.

Skills Demonstrated

This portion of the lab demonstrates practical experience
with:

Microsoft Intune Endpoint Security
BitLocker administration
Windows disk encryption
BitLocker recovery management
Microsoft Entra-managed endpoints
TPM 2.0
TPM key protectors
Recovery-password protectors
PowerShell BitLocker administration
Get-BitLockerVolume
manage-bde
Add-BitLockerKeyProtector
Resume-BitLocker
Policy deployment monitoring
Per-setting status analysis
Recovery-key security
Endpoint encryption troubleshooting
Outcome

BitLocker disk encryption was successfully deployed and
verified on INTUNE-WIN-01.

The final endpoint state demonstrated:

Operating-system volume fully encrypted
Encryption percentage at 100%
TPM available and ready
TPM BitLocker protector configured
Recovery-password protector configured
BitLocker protection enabled
Intune policy successfully deployed
Recovery-key information available through Intune

The lab also included a realistic troubleshooting scenario
in which the drive was fully encrypted but lacked a secure
key protector.

The issue was diagnosed and corrected by configuring TPM
and recovery-password protectors and resuming BitLocker
protection.

This section demonstrates both administrative configuration
and hands-on troubleshooting of enterprise Windows disk
encryption.
