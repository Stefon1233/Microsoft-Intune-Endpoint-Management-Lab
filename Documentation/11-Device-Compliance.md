# 11 - Device Compliance

## Overview

This section documents the creation, assignment,
synchronization, monitoring, and verification of a
Microsoft Intune compliance policy for the managed Windows
endpoint `INTUNE-WIN-01`.

The purpose of this portion of the lab was to demonstrate
how Microsoft Intune can evaluate whether a managed Windows
device satisfies organizational security requirements
before the device is considered compliant.

The compliance workflow demonstrated in this lab was:

**Define Requirements → Create Policy → Assign Policy →
Synchronize Endpoint → Evaluate Device → Verify
Compliance**

---

## Managed Endpoint

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

**Ownership:** Corporate

**Microsoft Entra Join State:** Joined

**Compliance State:** Compliant

---

## Objectives

The objectives of this section were to:

- Create a Windows compliance policy
- Define device-health requirements
- Configure operating-system requirements
- Configure password requirements
- Require Windows security protections
- Assign the compliance policy to the lab environment
- Synchronize the managed endpoint
- Monitor compliance evaluation
- Verify endpoint security settings locally
- Confirm the final compliant device state
- Connect device compliance with Microsoft Entra
Conditional Access

---

# Purpose of Device Compliance

Microsoft Intune compliance policies evaluate whether
managed endpoints satisfy organizational security
requirements.

Compliance policies do not simply configure Windows
settings.

Instead, they evaluate the device against defined
requirements.

Examples include:

- Secure Boot
- Code integrity
- Minimum operating-system version
- Password requirements
- Firewall protection
- Antivirus protection
- Antispyware protection
- Microsoft Defender Antimalware

After evaluation, the endpoint can be classified as:

**Compliant**

or:

**Noncompliant**

---

# Compliance vs Configuration

Understanding the difference between configuration profiles
and compliance policies is important.

## Configuration Profile

A configuration profile tells the endpoint how a setting
should be configured.

Example:

`Enable a Windows security setting.`

## Compliance Policy

A compliance policy evaluates whether the endpoint
satisfies a required security condition.

Example:

`Require Windows Firewall before the endpoint can be
considered compliant.`

This distinction is important because configuration and
compliance perform different roles in enterprise endpoint
management.

---

# Compliance Policy Creation

A Windows compliance policy was created through the
Microsoft Intune Admin Center.

Navigation:

**Devices → Compliance policies → Policies**

The policy was configured for:

**Windows 10 and later**

The compliance policy was created for the managed Windows
11 endpoint used throughout the lab.

---

# Device Health Requirements

Device-health requirements were included in the compliance
policy.

These settings allow Intune to evaluate important Windows
security features.

---

## Secure Boot

The compliance policy required:

**Secure Boot: Require**

Secure Boot helps protect the Windows startup process by
preventing unauthorized or untrusted boot components from
loading.

Secure Boot was enabled on `INTUNE-WIN-01`.

Local verification was performed using:

```powershell
Confirm-SecureBootUEFI

The endpoint returned:

**True**

This confirmed that Secure Boot was active and satisfied
the compliance requirement.

---

## Code Integrity

The compliance policy required:

**Code Integrity: Require**

Code integrity helps ensure that trusted and properly
validated software components are allowed to execute.

This provided another device-health requirement for the
compliance evaluation.

---

# Device Property Requirements

The compliance policy included operating-system
requirements.

A minimum Windows operating-system version was configured.

The minimum version used during the lab was:

`10.0.26100.0`

This demonstrated how an organization can prevent outdated
Windows endpoints from being considered compliant.

Minimum operating-system requirements can help ensure that
corporate devices remain within an approved Windows
security baseline.

---

# Password Requirements

Password-related compliance settings were also configured.

Requirements included:

- Password required
- Simple passwords blocked
- Minimum password length: 8 characters
- Maximum inactivity before screen lock: 15 minutes

These settings help reduce unauthorized access to managed
endpoints.

---

# System Security Requirements

The compliance policy evaluated several Windows security
components.

These requirements included:

- Firewall
- Antivirus
- Antispyware
- Microsoft Defender Antimalware

These controls provided additional evidence that the
endpoint maintained required security protections.

---

# Firewall Requirement

The compliance policy required:

**Firewall: Require**

Windows Defender Firewall was separately configured and
verified through Microsoft Intune Endpoint Security.

Local verification was performed using:

`Get-NetFirewallProfile`

The endpoint reported:

- Domain: Enabled
- Private: Enabled
- Public: Enabled

This confirmed that all major Windows Firewall profiles
were enabled.

---

# Antivirus Requirement

The compliance policy required:

**Antivirus: Require**

Microsoft Defender Antivirus was configured and verified on
the managed Windows endpoint.

PowerShell verification confirmed:

- Antivirus enabled
- Real-time protection enabled
- Behavior monitoring enabled
- IOAV protection enabled
- Antispyware enabled

This confirmed active Microsoft Defender protection.

---

# Antispyware Requirement

The compliance policy required active antispyware
protection.

PowerShell verification showed:

**AntispywareEnabled: True**

This confirmed that the endpoint satisfied the antispyware
requirement.

---

# Microsoft Defender Antimalware

Microsoft Defender Antimalware protection was required by
the compliance configuration.

Defender protection was already centrally managed through
the Endpoint Security policies implemented earlier in the
lab.

This demonstrated how multiple Intune management features
can work together.

The Endpoint Security policy configured the protection,
while the compliance policy evaluated whether the required
protection was present.

---

# Actions for Noncompliance

The compliance policy included an action for devices that
failed the required conditions.

The default action was retained:

**Mark device noncompliant**

The schedule was configured to mark the endpoint
noncompliant immediately when applicable requirements were
not satisfied.

This means a failed security requirement can affect the
device's compliance state without requiring an extended
grace period.

---

# Why Noncompliance Matters

A noncompliant device can trigger additional security
controls.

For example, Microsoft Entra Conditional Access can be
configured to prevent a noncompliant endpoint from
accessing organizational resources.

The security relationship becomes:

**Endpoint Security → Compliance Evaluation → Conditional
Access → Access Decision**

This relationship was demonstrated later in the lab.

---

# Policy Assignment

The compliance policy was assigned to:

`Intune-Test-Users`

Using a controlled test group demonstrated safer enterprise
deployment practices.

Instead of immediately deploying a new compliance
requirement organization-wide, administrators can:

1. Create the compliance policy.
2. Assign it to a test group.
3. Evaluate deployment results.
4. Troubleshoot failures.
5. Confirm endpoint behavior.
6. Expand deployment after successful validation.

---

# Device Synchronization

After the compliance policy was assigned, `INTUNE-WIN-01`
was synchronized with Microsoft Intune.

Synchronization was initiated from Windows through:

**Settings → Accounts → Access work or school → Managed
organization → Info → Sync**

The endpoint reported that synchronization completed
successfully.

Synchronization was also available from the Intune Admin
Center through:

**Devices → All devices → INTUNE-WIN-01 → Sync**

Manual synchronization helps accelerate policy retrieval
during testing and troubleshooting.

---

# Microsoft Entra Join Verification

The device's Microsoft Entra state was verified using:

`dsregcmd /status`

Important results included:

- AzureAdJoined: YES
- EnterpriseJoined: NO
- DomainJoined: NO
- Device Name: INTUNE-WIN-01
- DeviceAuthStatus: SUCCESS
- TpmProtected: YES

The tenant information also contained the Microsoft Intune
MDM enrollment URL.

This confirmed that the endpoint had an active Microsoft
Entra device identity and Intune management relationship.

---

# Endpoint Security Verification

Because compliance depends on the actual security state of
the endpoint, several controls were independently verified
through PowerShell.

Commands used during the lab included:

- `Confirm-SecureBootUEFI`
- `Get-MpComputerStatus`
- `Get-NetFirewallProfile`
- `Get-BitLockerVolume`
- `Get-Tpm`

This provided endpoint-side evidence in addition to Intune
portal reporting.

---

# BitLocker Verification

BitLocker had been configured earlier in the lab.

The final BitLocker state showed:

- Mount Point: C:
- Volume Status: FullyEncrypted
- Protection Status: On
- Encryption Percentage: 100
- Key Protectors: TPM and RecoveryPassword

This demonstrated that the operating-system drive was fully
encrypted and actively protected.

BitLocker configuration and troubleshooting are documented
in:

`Documentation/10-BitLocker-Disk-Encryption.md`

---

# TPM Verification

The endpoint's TPM was verified using:

`Get-Tpm`

The TPM reported that it was:

- Present
- Ready
- Enabled
- Activated

The TPM was also used as a BitLocker key protector.

This provided additional endpoint security evidence.

---

# Compliance Evaluation

After policy assignment, synchronization, and device
evaluation, Microsoft Intune evaluated the endpoint against
the configured requirements.

The device ultimately reported:

**INTUNE-WIN-01 — Compliant**

The Intune device overview showed the endpoint as a managed
corporate Windows device with a compliant state.

This confirmed successful compliance evaluation.

---

# Final Compliance State

The final endpoint state demonstrated:

- Microsoft Entra joined
- Microsoft Intune managed
- Corporate ownership
- Secure Boot enabled
- Windows Firewall enabled
- Microsoft Defender Antivirus enabled
- Real-time protection enabled
- Antispyware enabled
- BitLocker fully encrypted
- BitLocker protection active
- TPM available
- Compliance status: Compliant

This provided a strong security baseline for the managed
endpoint.

---

# Cloud Reporting Delay

During the lab, some Intune reports did not populate
immediately.

Compliance information can take time to update after:

- Policy creation
- Policy assignment
- Device synchronization
- Security configuration changes
- Endpoint restart
- Device check-in

An empty or pending Intune report does not automatically
mean that a policy failed.

This was an important troubleshooting lesson.

---

# Endpoint State vs Portal State

When cloud reporting was delayed, the actual Windows
endpoint state was verified directly.

The troubleshooting process compared:

1. Intune policy assignment
2. Intune device check-in
3. Windows synchronization
4. PowerShell security state
5. Intune compliance result

This helped distinguish between:

- A real configuration problem
- A policy assignment problem
- A device synchronization problem
- A cloud reporting delay

---

# Compliance Troubleshooting Workflow

A structured troubleshooting workflow can be used when an
endpoint appears noncompliant.

## Step 1 - Locate the Device

Navigate to:

**Intune → Devices → All devices → INTUNE-WIN-01**

Confirm that the correct endpoint is being investigated.

## Step 2 - Review Compliance Status

Check whether the endpoint is:

- Compliant
- Noncompliant
- In grace period
- Not evaluated
- Unknown

## Step 3 - Identify Failed Requirement

Review the compliance policy to determine which requirement
failed.

Examples could include:

- Secure Boot
- Firewall
- Antivirus
- Password
- Operating-system version
- Security configuration

## Step 4 - Verify Policy Assignment

Confirm that the compliance policy targets the correct user
or device group.

Incorrect targeting can prevent the expected policy from
being evaluated.

## Step 5 - Review Last Check-In

Check the endpoint's last Intune check-in time.

A device that has not recently communicated with Intune may
display outdated compliance information.

## Step 6 - Synchronize

Initiate a manual synchronization from Intune or Windows.

Allow the endpoint time to retrieve and process the policy.

## Step 7 - Verify Locally

Use PowerShell to inspect the failed security requirement
directly.

## Step 8 - Recheck Intune

After synchronization and endpoint verification, review the
compliance status again.

Cloud reporting may require additional time before the new
state appears.

---

# Help Desk Scenario

## Scenario

A user reports that access to Microsoft 365 resources is
blocked because their device is considered noncompliant.

## Investigation

An IT support technician could:

1. Verify the user's identity.
2. Locate the endpoint in Intune.
3. Confirm the device is enrolled.
4. Review the compliance state.
5. Identify the failed requirement.
6. Review relevant security policies.
7. Verify the setting locally.
8. Synchronize the endpoint.
9. Confirm the compliance state updates.
10. Retest access.

This demonstrates how compliance troubleshooting can
directly affect user access support.

# Compliance and Conditional Access

The compliant-device state was later incorporated into
Microsoft Entra Conditional Access.

The Conditional Access policy required:

- Multifactor authentication
- Device marked as compliant

The policy was initially configured in:

**Report-only**

This allowed the configuration to be evaluated without
immediately blocking users.

The resulting security model was:

**User Identity + MFA + Managed Endpoint + Device
Compliance → Conditional Access → Access Evaluation**

Conditional Access configuration is documented in:

`Documentation/12-Conditional-Access.md`

---

# Zero Trust Relevance

Device compliance supports a Zero Trust-style security
model.

A user is not automatically trusted simply because they
provide the correct password.

Additional security signals can be evaluated, including:

- User identity
- Multifactor authentication
- Device identity
- Device management state
- Device compliance
- Endpoint security configuration
- Conditional Access requirements

This provides stronger protection for organizational
resources.

---

# Compliance Lifecycle

The compliance lifecycle demonstrated in the lab was:

**Create Security Requirements → Create Compliance Policy
→ Assign to Test Group → Device Synchronization →
Endpoint Evaluation → Compliant/Noncompliant →
Conditional Access**

This demonstrates how endpoint state can become part of an
organization's access-control strategy.

---

# Relationship to Other Lab Components

Device compliance connected several previously configured
components.

## Microsoft Entra ID

Provided the cloud device identity.

## Microsoft Intune

Provided endpoint management and compliance evaluation.

## Microsoft Defender

Provided antivirus and antimalware protection.

## Windows Defender Firewall

Provided host-based network protection.

## BitLocker

Provided data-at-rest protection.

## Secure Boot

Protected the Windows startup process.

## TPM

Provided hardware-backed security capabilities.

## Conditional Access

Used compliance as an access-control signal.

Together, these components created a layered enterprise
security architecture.

---

# Administrative Best Practices

Several enterprise compliance practices were demonstrated.

## Use Controlled Assignments

New compliance policies should initially target a pilot or
test group.

## Verify Endpoint State

Do not rely exclusively on cloud reporting when
troubleshooting.

## Review Failed Requirements

Investigate the specific failed setting instead of treating
all noncompliance as the same problem.

## Synchronize Before Escalating

A manual synchronization can resolve outdated policy or
reporting information.

## Test Conditional Access Before Enforcement

Compliance-based access restrictions can block users from
organizational resources.

Policies should be tested before enforcement.

## Document Troubleshooting

Record:

- Device
- User
- Failed requirement
- Troubleshooting performed
- Remediation
- Final compliance result

---

# Portfolio Evidence

Supporting screenshots for this section are stored in:

`Screenshots/11-Compliance/`

Primary evidence includes:

- `01-BitLocker-Protection-Verified.png`
- `02-Defender-Firewall-Protection-Verified.png`
- `03-INTUNE-WIN-01-Compliant.png`

These screenshots provide both endpoint-side and
Intune-side evidence.

---

# Screenshot 01 - BitLocker Protection

The BitLocker screenshot demonstrates:

- Fully encrypted operating-system volume
- Protection status enabled
- Encryption percentage at 100%
- TPM key protector
- Recovery-password protector

This confirms active disk protection.

---

# Screenshot 02 - Defender and Firewall Protection

The security verification screenshot demonstrates:

- Domain Firewall enabled
- Private Firewall enabled
- Public Firewall enabled
- Microsoft Defender Antivirus enabled
- Real-time protection enabled
- Behavior monitoring enabled
- IOAV protection enabled
- Antispyware enabled

This provides direct endpoint-side evidence that required
Windows security controls were active.

---

# Screenshot 03 - Intune Compliance

The Intune compliance screenshot demonstrates:

`INTUNE-WIN-01`

with the final state:

**Compliant**

This provides cloud-management evidence that Microsoft
Intune successfully evaluated the endpoint.

---

# Skills Demonstrated

This portion of the lab demonstrates practical experience
with:

- Microsoft Intune compliance policies
- Windows device compliance
- Microsoft Entra ID
- Microsoft Entra joined endpoints
- Compliance policy assignment
- Device-health requirements
- Secure Boot
- Code integrity
- Operating-system requirements
- Password compliance
- Microsoft Defender Antivirus
- Windows Defender Firewall
- BitLocker
- TPM
- PowerShell security verification
- Intune synchronization
- Compliance troubleshooting
- Conditional Access integration
- Zero Trust concepts
- Enterprise endpoint support

---

# Outcome

A Microsoft Intune Windows compliance policy was
successfully implemented and evaluated against
`INTUNE-WIN-01`.

The endpoint demonstrated the required security state and
ultimately reported:

**Compliant**

The final managed endpoint included:

- Microsoft Entra device identity
- Microsoft Intune management
- Corporate ownership
- Secure Boot
- Active Microsoft Defender Antivirus
- Active Windows Defender Firewall
- Full BitLocker encryption
- Active BitLocker protection
- TPM-backed protection
- Successful Intune compliance evaluation

The compliant-device state was then available for use by
Microsoft Entra Conditional Access.

This completed the connection between endpoint
configuration, endpoint security, device compliance, and
identity-based access control in the Microsoft Intune
Endpoint Management Lab.
