# Microsoft Intune Compliance Policies

## Overview

This section documents the creation, deployment,
synchronization, and verification of a Microsoft Intune
compliance policy for the managed Windows endpoint
`INTUNE-WIN-01`.

The purpose of the compliance policy was to evaluate
whether the Windows 11 endpoint met defined organizational
security requirements before being considered compliant.

The compliance workflow demonstrated:

**Security Requirements → Intune Policy → Device
Evaluation → Compliance Result → Conditional Access**

---

## Lab Endpoint

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

**Ownership:** Corporate

**Device State:** Microsoft Entra joined and Intune managed

---

# Purpose of Compliance Policies

Microsoft Intune compliance policies allow administrators
to evaluate whether managed endpoints meet required
organizational security standards.

Compliance requirements can include:

* Secure Boot
* Code integrity
* Minimum operating system version
* Password requirements
* Firewall protection
* Antivirus protection
* Antispyware protection
* Microsoft Defender antimalware

A device that satisfies the configured requirements can be
marked:

**Compliant**

A device that fails one or more required controls can be
marked:

**Noncompliant**

---

# Compliance Policy Created

The following policy was created:

`Windows 11 - Corporate Compliance Policy`

The policy targeted:

`Intune-Test-Users`

The endpoint used for evaluation was:

`INTUNE-WIN-01`

---

# Device Health Requirements

The compliance policy included device-health requirements.

Configured controls included:

## Secure Boot

**Require Secure Boot to be enabled on the device:**
Require

Secure Boot helps protect the Windows startup process from
unauthorized or malicious boot components.

---

## Code Integrity

**Require code integrity:** Require

Code integrity helps ensure that trusted and properly
validated software components are allowed to execute.

---

# Device Property Requirements

## Minimum Operating System Version

The compliance policy required a minimum Windows operating
system version:

```text
10.0.26100.0
```

This demonstrated how Intune can prevent outdated Windows
endpoints from being considered compliant.

---

# Password Requirements

The policy included several password-related requirements.

Configured settings included:

* Password required
* Simple passwords blocked
* Minimum password length: 8
* Maximum inactivity before screen lock: 15 minutes

These controls help reduce unauthorized access to managed
endpoints.

---

# System Security Requirements

The policy required several Windows security components.

## Firewall

**Firewall:** Require

This ensured that the endpoint was expected to have Windows
Firewall protection enabled.

---

## Antivirus

**Antivirus:** Require

This required active antivirus protection on the managed
endpoint.

---

## Antispyware

**Antispyware:** Require

This helped ensure that antispyware protection remained
active.

---

## Microsoft Defender Antimalware

**Microsoft Defender Antimalware:** Require

The policy required Microsoft Defender antimalware
protection on the Windows endpoint.

---

# Actions for Noncompliance

The default noncompliance action was retained:

**Mark device noncompliant**

Schedule:

**Immediately**

This means a device that fails the compliance requirements
can be marked noncompliant without an extended grace
period.

---

# Policy Assignment

The compliance policy was assigned to:

`Intune-Test-Users`

The lab used test-group targeting rather than immediately
applying policies tenant-wide.

This demonstrated a controlled deployment strategy.

---

# Device Synchronization

After the compliance policy was created, `INTUNE-WIN-01`
was synchronized with Microsoft Intune.

Windows synchronization was initiated from:

**Settings → Accounts → Access work or school → Info →
Sync**

The device reported:

> The sync was successful.

This confirmed active communication between the managed
Windows endpoint and Intune.

---

# Endpoint-Side Security Verification

The compliance requirements were also verified directly
from Windows using PowerShell.

This was important because Intune reporting can be delayed.

Direct endpoint verification helped distinguish between:

* A real configuration problem
* A cloud reporting delay

---

# Microsoft Entra and MDM Verification

The endpoint registration state was verified with:

```powershell
dsregcmd /status
```

Important results included:

```text
AzureAdJoined : YES
Device Name   : INTUNE-WIN-01
```

The device also showed a Microsoft Intune MDM URL.

This confirmed that the endpoint was Microsoft Entra joined
and connected to Intune management.

---

# Secure Boot Verification

Secure Boot was verified from Administrator PowerShell
using:

```powershell
Confirm-SecureBootUEFI
```

The endpoint returned:

```text
True
```

This confirmed that Secure Boot was active on the Windows
virtual machine.

---

# Microsoft Defender Verification

Microsoft Defender Antivirus status was verified with
PowerShell.

```powershell
Get-MpComputerStatus |
Select-Object AntivirusEnabled,
RealTimeProtectionEnabled,
BehaviorMonitorEnabled,
IoavProtectionEnabled,
AntispywareEnabled
```

The endpoint reported:

```text
AntivirusEnabled          : True
RealTimeProtectionEnabled : True
BehaviorMonitorEnabled    : True
IoavProtectionEnabled     : True
AntispywareEnabled        : True
```

This confirmed that the endpoint had active Microsoft
Defender protection.

---

# Windows Firewall Verification

Windows Defender Firewall was verified with:

```powershell
Get-NetFirewallProfile |
Format-Table
Name,Enabled,DefaultInboundAction,DefaultOutboundAction
-AutoSize
```

The endpoint showed all major firewall profiles enabled:

```text
Domain   True
Private  True
Public   True
```

This provided direct endpoint-side evidence that Windows
Firewall protection was active.

---

# BitLocker Verification

BitLocker status was verified with:

```powershell
Get-BitLockerVolume -MountPoint "C:" |
Format-List MountPoint,
VolumeStatus,
ProtectionStatus,
EncryptionPercentage,
EncryptionMethod,
KeyProtector
```

The final endpoint state showed:

```text
VolumeStatus         : FullyEncrypted
ProtectionStatus     : On
EncryptionPercentage : 100
EncryptionMethod     : XtsAes128
KeyProtector          : {Tpm, RecoveryPassword}
```

This confirmed full operating-system drive encryption and
active BitLocker protection.

---

# Compliance Result

After policy deployment, synchronization, and evaluation,
Microsoft Intune reported:

**INTUNE-WIN-01 — Compliant**

The device overview showed:

* Corporate ownership
* Windows operating system
* Active Intune management
* Recent device check-in
* Compliance: Compliant

This confirmed that the managed endpoint satisfied the
compliance evaluation.

---

# Compliance Evidence

The compliance section includes three primary screenshots.

## 01 — BitLocker Protection Verified

```text
Screenshots/11-Compliance/01-BitLocker-Protection-Verified.png
```

This screenshot demonstrates:

* Fully encrypted system drive
* Protection status enabled
* 100% encryption
* TPM protector
* Recovery password protector

---

## 02 — Defender and Firewall Protection Verified

```text
Screenshots/11-Compliance/02-Defender-Firewall-Protection-Verified.png
```

This screenshot demonstrates:

* Domain firewall enabled
* Private firewall enabled
* Public firewall enabled
* Microsoft Defender Antivirus enabled
* Real-time protection enabled
* Behavior monitoring enabled
* IOAV protection enabled
* Antispyware enabled

---

## 03 — Intune Device Compliance

```text
Screenshots/11-Compliance/03-INTUNE-WIN-01-Compliant.png
```

This screenshot demonstrates that Microsoft Intune
evaluated the managed endpoint as:

**Compliant**

---

# Configuration vs Compliance

An important concept demonstrated in this lab is the
difference between configuration and compliance.

## Configuration Profile

A configuration profile tells an endpoint what settings
should be configured.

Example:

> Enable a Windows security setting.

## Compliance Policy

A compliance policy evaluates whether the endpoint
satisfies defined requirements.

Example:

> Require firewall protection before the device can be
considered compliant.

This distinction is important in enterprise endpoint
management.

---

# Compliance and Conditional Access

The compliant-device state was later incorporated into
Microsoft Entra Conditional Access.

The lab created a Conditional Access policy requiring:

* Multifactor authentication
* Device to be marked as compliant

The policy was initially configured in:

**Report-only**

This demonstrated how identity security and endpoint
security can work together.

The access model becomes:

```text
User authentication
        +
MFA
        +
Compliant managed device
        ↓
Access evaluation
```

This is similar to a Zero Trust security approach.

---

# Troubleshooting and Reporting Delays

During the lab, Intune reporting did not always update
immediately.

Some compliance reports initially contained:

* No device entries
* Pending data
* Delayed reporting

The endpoint itself was therefore verified directly with
PowerShell.

This demonstrated an important troubleshooting lesson:

> Do not assume an empty or delayed Intune report means the
endpoint configuration failed.

Administrators should compare:

1. Intune assignment status
2. Device synchronization
3. Endpoint security state
4. PowerShell verification
5. Intune compliance result

---

# Help Desk / Endpoint Support Relevance

Compliance troubleshooting is relevant to several common
support scenarios.

Examples include:

* User blocked because device is noncompliant
* Firewall requirement failed
* Antivirus requirement failed
* Secure Boot disabled
* Windows version below minimum requirement
* BitLocker protection disabled
* Device has not synchronized
* Compliance reporting delayed

A support technician can investigate the failed requirement
and remediate the specific endpoint condition.

---

# Skills Demonstrated

* Microsoft Intune compliance policies
* Windows compliance evaluation
* Microsoft Entra device management
* Secure Boot verification
* Microsoft Defender Antivirus verification
* Windows Defender Firewall verification
* BitLocker verification
* PowerShell endpoint validation
* Policy assignment
* Intune synchronization
* Compliance troubleshooting
* Conditional Access integration
* Zero Trust security concepts

---

# Outcome

A Microsoft Intune compliance policy was successfully
created and assigned to the lab environment.

`INTUNE-WIN-01` was evaluated against organizational
security requirements and ultimately reported:

**Compliant**

The endpoint demonstrated:

* Microsoft Entra join
* Intune management
* Secure Boot
* Active Windows Firewall
* Active Microsoft Defender Antivirus
* Full BitLocker encryption
* Active BitLocker protection
* Corporate device ownership
* Successful Intune compliance evaluation

The resulting compliant-device state was later used as part
of a Microsoft Entra Conditional Access policy requiring
MFA and a compliant device.
