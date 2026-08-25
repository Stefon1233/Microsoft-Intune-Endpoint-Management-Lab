# 09 - Endpoint Security

## Overview

This section documents the deployment, assignment,
monitoring, and verification of Microsoft Intune Endpoint
Security policies for the managed Windows endpoint
`INTUNE-WIN-01`.

The primary goal was to demonstrate how an organization can
centrally secure a Windows device using Microsoft Defender
Antivirus, Windows Defender Firewall, BitLocker, Secure
Boot, TPM, compliance evaluation, and Microsoft Entra
Conditional Access.

The security workflow used throughout this portion of the
lab was:

**Configure → Assign → Synchronize → Monitor → Verify**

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

- Configure Microsoft Defender Antivirus through Intune
- Configure Windows Defender Firewall through Intune
- Assign endpoint security policies to controlled test
targets
- Synchronize the managed Windows endpoint
- Review policy assignment status
- Review device deployment status
- Review per-setting deployment status
- Verify Microsoft Defender protection locally
- Verify Windows Firewall protection locally
- Understand the relationship between endpoint security and
compliance
- Build the security foundation used by Conditional Access

---

# Microsoft Intune Endpoint Security

Endpoint security administration was performed through:

**Microsoft Intune Admin Center → Endpoint security**

The Endpoint security workspace provides centralized
security administration for Intune-managed endpoints.

Major security areas include:

- Antivirus
- Disk encryption
- Firewall
- Endpoint detection and response
- Attack surface reduction
- Account protection
- Security baselines
- Device compliance
- Conditional Access integration

This allows administrators to centrally configure endpoint
security rather than manually configuring every
workstation.

---

# Microsoft Defender Antivirus Policy

A Microsoft Defender Antivirus policy was created for the
Windows endpoint.

The policy was configured through:

**Endpoint security → Antivirus**

The policy was assigned to the lab test environment.

The purpose of the policy was to centrally enforce
malware-protection controls on managed Windows endpoints.

---

## Defender Protection Settings

The Microsoft Defender policy included security controls
such as:

- Archive scanning
- Behavior monitoring
- Cloud-delivered protection
- Email scanning
- Downloaded file and attachment scanning
- Real-time monitoring
- Script scanning
- Network file scanning
- Network Protection
- Signature updates
- Sample submission
- On-access protection

These settings provide multiple layers of malware and
threat protection.

---

## Real-Time Protection

Real-time monitoring was enabled.

Real-time protection continuously evaluates files and
activity while Windows is running.

This is an important endpoint security control because it
helps detect threats as they are accessed or executed.

---

## Behavior Monitoring

Behavior monitoring was enabled.

Behavior monitoring helps Microsoft Defender identify
suspicious process and application behavior, even when a
threat may not yet match a traditional signature.

---

## Cloud Protection

Cloud-delivered protection was enabled.

This allows Microsoft Defender to use Microsoft cloud
security intelligence when evaluating suspicious activity.

The Cloud Block Level was configured as:

**High**

This increased the cloud-based blocking sensitivity for
suspicious content.

---

## Network Protection

Microsoft Defender Network Protection was configured in:

**Block mode**

Network Protection helps prevent endpoints from connecting
to malicious or suspicious destinations.

This adds another layer of endpoint security beyond local
file scanning.

---

## Signature Updates

Microsoft Defender security intelligence was configured to
update regularly.

The signature update interval used during the lab was:

**8 hours**

Keeping security intelligence current improves the
endpoint's ability to detect recently identified threats.

---

## Sample Submission

Automatic sample submission was enabled.

This allows supported suspicious samples to be submitted to
Microsoft for analysis according to the configured Defender
settings.

---

# Defender Policy Assignment

The Microsoft Defender Antivirus policy was assigned to the
lab test target.

The environment used controlled test targeting rather than
immediately deploying the configuration tenant-wide.

This demonstrated an enterprise pilot-deployment strategy.

A common deployment model is:

```text
Create Policy
     |
     v
Assign to Test Group
     |
     v
Synchronize Device
     |
     v
Verify Results
     |
     v
Expand Deployment
Defender Deployment Monitoring

After assignment and endpoint synchronization, the Intune
policy status was reviewed.

The deployment reported successful application to the
managed Windows endpoint.

The policy status demonstrated:

Successful deployment
No policy conflict
No deployment error

The device assignment report identified:

INTUNE-WIN-01

with a successful policy state.

Defender Per-Setting Status

The per-setting status report was also reviewed.

Individual Defender security settings showed successful
deployment.

This provided more detailed evidence than simply seeing
that the policy existed.

Per-setting monitoring is useful when troubleshooting
because a policy may contain many settings and only a
specific setting may fail or conflict.

Endpoint-Side Defender Verification

Microsoft Defender status was verified directly from
Windows using PowerShell.

Get-MpComputerStatus |
Select-Object AntivirusEnabled,
RealTimeProtectionEnabled,
BehaviorMonitorEnabled,
IoavProtectionEnabled,
AntispywareEnabled |
Format-List

The endpoint reported:

AntivirusEnabled          : True
RealTimeProtectionEnabled : True
BehaviorMonitorEnabled    : True
IoavProtectionEnabled     : True
AntispywareEnabled        : True

This confirmed that Microsoft Defender protection was
active locally on INTUNE-WIN-01.

Direct endpoint verification was important because Intune
reporting can sometimes be delayed.

Windows Defender Firewall Policy

A Windows Defender Firewall policy was also created through
Microsoft Intune Endpoint Security.

Navigation:

Endpoint security → Firewall

The purpose of the policy was to centrally configure
firewall protection across the managed Windows endpoint.

The primary Windows Firewall profiles were:

Domain
Private
Public

### Block 2 of 3

```markdown
## Domain Firewall Profile

The Domain firewall profile was enabled.

The default inbound behavior was configured to block
unsolicited inbound traffic.

This helps protect endpoints when they are connected to a
trusted organizational network.

---

## Private Firewall Profile

The Private firewall profile was enabled.

The default inbound behavior was also configured to block
unsolicited inbound traffic.

This provides protection when the Windows endpoint is
connected to a trusted private network.

---

## Public Firewall Profile

The Public firewall profile was enabled.

Public networks typically represent higher-risk network
environments.

Blocking unsolicited inbound traffic helps reduce endpoint
exposure while connected to untrusted networks.

---

# Firewall Logging

Firewall logging was enabled for dropped packets.

The standard Windows firewall log path was used.

Firewall logging can be useful during:

- Network troubleshooting
- Security investigations
- Firewall-rule analysis
- Connectivity troubleshooting
- Unauthorized connection investigations

---

# Firewall Policy Assignment

The firewall policy was assigned to the controlled lab
target.

As with the Defender policy, the assignment was not
immediately deployed tenant-wide.

This demonstrated safer enterprise change management.

---

# Firewall Policy Monitoring

After synchronization, Intune reporting showed the firewall
policy successfully applied to the endpoint.

The device assignment status identified:

`INTUNE-WIN-01`

with a successful deployment result.

The per-setting report also showed successful application
of the configured firewall settings.

---

# Endpoint-Side Firewall Verification

Windows Defender Firewall status was verified locally with
PowerShell.

```powershell
Get-NetFirewallProfile |
Format-Table
Name,Enabled,DefaultInboundAction,DefaultOutboundAction
-AutoSize

The endpoint reported:

Name     Enabled
----     -------
Domain   True
Private  True
Public   True

This confirmed that all three Windows Firewall profiles
were enabled.

Defense-in-Depth

The endpoint security configuration used multiple layers of
protection.

Microsoft Entra ID
        |
        v
Microsoft Intune
        |
        +----------------------+
        |                      |
        v                      v
Microsoft Defender       Windows Firewall
        |                      |
        +----------+-----------+
                   |
                   v
              BitLocker
                   |
                   v
               TPM 2.0
                   |
                   v
             Secure Boot
                   |
                   v
          Device Compliance
                   |
                   v
        Conditional Access

This demonstrates a defense-in-depth model rather than
relying on a single security control.

TPM Verification

The Windows 11 virtual machine was configured with TPM
support.

TPM status was verified with:

Get-Tpm |
Select-Object TpmPresent,TpmReady,TpmEnabled,TpmActivated

The endpoint showed that the TPM was:

Present
Ready
Enabled
Activated

TPM was later used as a BitLocker key protector.

Secure Boot Verification

Secure Boot was enabled on the Windows endpoint.

Verification was performed with:

Confirm-SecureBootUEFI

The command returned:

True

This confirmed that Secure Boot was active.

Secure Boot also supported later device compliance
evaluation.

BitLocker Integration

BitLocker disk encryption was configured separately through
Intune Endpoint Security.

The final operating-system drive state showed:

VolumeStatus         : FullyEncrypted
ProtectionStatus     : On
EncryptionPercentage : 100
KeyProtector          : {Tpm, RecoveryPassword}

This provided data-at-rest protection for the managed
endpoint.

Detailed BitLocker configuration is documented in:

Documentation/10-BitLocker-Disk-Encryption.md

Endpoint Security and Compliance

Endpoint security and compliance are closely related but
serve different purposes.

Endpoint Security

Endpoint security policies configure or enforce security
settings.

Examples:

Defender Antivirus
Windows Firewall
BitLocker
Security baselines
Attack Surface Reduction
Compliance

Compliance policies evaluate whether the endpoint satisfies
required organizational standards.

Examples:

Firewall required
Antivirus required
Secure Boot required
Minimum Windows version
Password requirements

A device can then be classified as:

Compliant

or:

Noncompliant

INTUNE-WIN-01 Compliance Result

After security settings and compliance policies were
processed, the managed device reported:

Compliance: Compliant

This confirmed that INTUNE-WIN-01 satisfied the applicable
requirements.

The compliance result was later used in Microsoft Entra
Conditional Access.

Endpoint Security and Conditional Access

A later Conditional Access policy required:

Multifactor authentication
Device marked as compliant

This demonstrated how endpoint security contributes to
access control.

The access model became:

User Identity
      +
MFA
      +
Managed Device
      +
Compliant Device
      |
      v
Conditional Access Evaluation

The Conditional Access configuration is documented in:

Documentation/12-Conditional-Access.md

Zero Trust Concepts

The lab demonstrated several concepts associated with Zero
Trust security.

Rather than trusting a device simply because the user knows
the correct password, additional signals were considered.

These included:

User identity
Multifactor authentication
Device enrollment
Device compliance
Endpoint security configuration
Microsoft Entra Conditional Access

This provides stronger access control than
username-and-password authentication alone.

Security Policy Synchronization

After endpoint security policies were created or updated,
the Windows endpoint was synchronized.

Synchronization was initiated from both:

Microsoft Intune Admin Center → Devices → INTUNE-WIN-01
→ Sync

and:

Windows Settings → Accounts → Access work or school →
Info → Sync

Manual synchronization is useful when testing new security
configurations.

Policy Reporting Delay

One important lesson from the lab was that cloud reporting
may not update immediately.

A policy can be successfully delivered to Windows before
the Intune portal reflects the latest status.

For this reason, the lab used both:

Intune portal reporting
Windows PowerShell verification

This provided stronger evidence of the endpoint's true
security stat

### Block 3 of 3

```markdown
# Endpoint Security Troubleshooting

If an endpoint security policy does not appear to apply
correctly, the administrator can follow a structured
troubleshooting workflow.

---

## 1. Verify Device Enrollment

Confirm that the endpoint appears in:

**Intune → Devices → All devices**

The managed endpoint should be visible and actively
checking in.

---

## 2. Verify Microsoft Entra Registration

Use:

```powershell
dsregcmd /status

Important values include:

3. Verify Policy Assignment

Confirm that the security policy targets the correct:

User
Device
Microsoft Entra group

A correctly configured policy will not apply if the
assignment scope is wrong.

4. Review Intune Status

Check:

Device assignment status
Per-setting status
Error status
Conflict status
Pending status

This helps identify whether the problem affects the entire
policy or only specific settings.

5. Synchronize the Endpoint

Initiate a manual synchronization.

This requests updated management policy from Microsoft
Intune.

6. Verify Locally

Use Windows PowerShell to verify the actual endpoint
configuration.

Examples:

Get-MpComputerStatus

Get-NetFirewallProfile

Get-BitLockerVolume

Get-Tpm

Confirm-SecureBootUEFI

These commands provide direct endpoint-side evidence.

7. Review Policy Conflicts

Multiple Intune policies can sometimes configure the same
setting differently.

A conflict may prevent the expected configuration from
applying.

The per-setting status report can help identify these
issues.

Help Desk Relevance

Endpoint security troubleshooting is directly relevant to
enterprise IT support.

Common support cases may include:

Defender protection disabled
Firewall not enabled
Security policy pending
Device showing noncompliant
BitLocker protection disabled
Secure Boot requirement failed
Policy conflict
Security configuration not received
User blocked by Conditional Access
Endpoint not synchronizing

Understanding both the Intune portal and local Windows
verification tools helps support technicians isolate the
problem.

Example Support Scenario
Scenario

A user reports that access to organizational resources is
blocked because the device is noncompliant.

Investigation

The technician can:

Locate the device in Microsoft Intune.
Verify the last check-in.
Review the compliance result.
Identify the failed security requirement.
Review Defender and Firewall policies.
Verify the endpoint state with PowerShell.
Synchronize the endpoint.
Recheck compliance.
Confirm Conditional Access behavior.

This demonstrates how endpoint security, device compliance,
and identity controls work together during troubleshooting.

Administrative Best Practices

The following security practices were demonstrated during
the lab.

Use Test Groups

New security policies were initially assigned to controlled
lab targets.

Verify Before Expanding

Policies should be validated before broad deployment.

Monitor Deployment

Administrators should review:

Success
Error
Conflict
Pending
Not applicable
Verify Locally

Endpoint-side PowerShell validation should be used when
reporting is delayed or unclear.

Protect Sensitive Information

Sensitive data such as BitLocker recovery secrets should
not be publicly exposed.

Document Changes

Security policy changes should be documented for
troubleshooting and audit purposes.

Enterprise Security Model

The completed endpoint security model can be represented
as:
Microsoft Entra ID
      |
      v
Microsoft Intune
      |
      +----------------------+
      |                      |
      v                      v
Defender Antivirus     Windows Firewall
      |                      |
      +----------+-----------+
                 |
                 v
             BitLocker
                 |
                 v
          Secure Boot + TPM
                 |
                 v
         Device Compliance
                 |
                 v
        Conditional Access

This architecture demonstrates how cloud identity and
endpoint security can be combined to protect organizational
resources.

Skills Demonstrated

This portion of the lab demonstrates practical experience
with:

Microsoft Intune Endpoint Security
Microsoft Defender Antivirus
Windows Defender Firewall
Defender real-time protection
Defender behavior monitoring
Cloud-delivered protection
Network Protection
Security intelligence updates
Firewall profile management
Firewall logging
Security policy assignment
Security policy deployment
Device assignment monitoring
Per-setting status monitoring
Windows PowerShell verification
TPM 2.0
Secure Boot
BitLocker integration
Device compliance
Conditional Access integration
Zero Trust concepts
Endpoint security troubleshooting
Screenshots

Supporting screenshots for this section are stored in:

Screenshots/09-Endpoint-Security/

Evidence includes:

Endpoint Security administration
Microsoft Defender Antivirus configuration
Windows Firewall configuration
Security policy assignments
Policy deployment status
Per-setting success
Endpoint-side Defender verification
Endpoint-side Firewall verification

Screenshots should only represent configurations and
actions actually performed during the lab.

Result

Microsoft Intune Endpoint Security was successfully used to
centrally protect INTUNE-WIN-01.

The managed Windows endpoint demonstrated:

Microsoft Defender Antivirus enabled
Real-time protection enabled
Behavior monitoring enabled
Antispyware protection enabled
IOAV protection enabled
Windows Firewall enabled across Domain, Private, and Public
profiles
TPM support
Secure Boot
Full BitLocker encryption
Successful security policy deployment
Successful Intune compliance evaluation

This section demonstrates a practical enterprise endpoint
security workflow using Microsoft Intune, Microsoft Entra
ID, Windows security technologies, and PowerShell
verification.
