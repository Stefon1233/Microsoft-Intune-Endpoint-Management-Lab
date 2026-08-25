# Windows Device Enrollment

## Overview

This section documents the creation, Microsoft Entra ID
join, and Microsoft Intune enrollment of the Windows
endpoint used throughout the lab.

The managed endpoint was:

**Device Name:** `INTUNE-WIN-01`

The purpose of this phase was to move the Windows virtual
machine from a standalone local workstation into a
centrally managed corporate endpoint.

---

## Endpoint Environment

The Windows endpoint was created using Oracle VirtualBox.

Configuration included:

* Windows 11 Enterprise Evaluation
* TPM 2.0
* UEFI
* Secure Boot
* 4 GB RAM
* 2 virtual processors
* Internet access

A local administrative account named `IntuneAdmin` was
initially used to configure the machine.

---

# Pre-Enrollment Verification

Before connecting the device to Microsoft Entra ID,
PowerShell was used to verify its identity state.

The primary command was:

```powershell
dsregcmd /status
```

Before enrollment, the device reported:

```text
AzureAdJoined : NO
DomainJoined  : NO
WorkplaceJoined : NO
```

This created a clear baseline showing that the endpoint had
not yet been joined to Microsoft Entra ID.

---

# Computer Naming

The Windows workstation was renamed:

`INTUNE-WIN-01`

A descriptive hostname makes the endpoint easier to locate
and administer in:

* Microsoft Intune
* Microsoft Entra ID
* Device inventories
* Compliance reports
* Application reports
* Security reports

The rename was completed using PowerShell.

---

# Microsoft Entra ID Join

The Windows endpoint was connected to the lab Microsoft
Entra tenant.

After completing the join, PowerShell verification showed:

```text
AzureAdJoined : YES
DomainJoined  : NO
Device Name   : INTUNE-WIN-01
```

The device also displayed the Microsoft Intune MDM
discovery URL.

This demonstrated that the machine was a cloud-joined
endpoint rather than an on-premises Active Directory domain
member.

---

# Microsoft Intune Enrollment

Because automatic MDM enrollment had already been
configured for the test user scope, joining the device to
Microsoft Entra ID triggered Intune enrollment.

The endpoint appeared in:

**Microsoft Intune Admin Center → Devices**

The managed device record showed information including:

* Device name
* Windows operating system
* Device ownership
* Primary user
* Enrolled user
* Compliance status
* Manufacturer
* Model
* Last check-in

The endpoint was classified as a corporate managed device.

---

# Enrollment Verification

Several methods were used to verify successful enrollment.

## Windows PowerShell

```powershell
dsregcmd /status
```

Important results included:

```text
AzureAdJoined : YES
DeviceAuthStatus : SUCCESS
TpmProtected : YES
MdmUrl : https://enrollment.manage.microsoft.com/...
```

---

## Intune Admin Center

The endpoint appeared as:

`INTUNE-WIN-01`

The device record showed:

* Managed by Intune
* Corporate ownership
* Windows platform
* Compliance evaluation
* Recent check-in information

---

# Remote Synchronization

After enrollment, remote synchronization was initiated from
Intune.

The portal displayed:

> Sync initiated

A device-side synchronization was also performed using:

**Settings → Accounts → Access work or school → Info →
Sync**

Windows reported:

> The sync was successful.

This confirmed active communication between the managed
endpoint and Microsoft Intune.

---

# Enrollment Troubleshooting

A real enrollment issue occurred during testing.

## Already Managed / Existing Connection

When attempting to reconnect the work account, Windows
reported that the device was already managed by the
organization.

The existing work/school connection was investigated rather
than immediately removed.

PowerShell verification confirmed that the device had
successfully joined Microsoft Entra ID.

This prevented an unnecessary unenrollment/re-enrollment
operation.

---

# Snapshot / Registration Recovery

Later in the lab, a VirtualBox storage error and snapshot
state caused the device to temporarily report:

```text
AzureAdJoined : NO
```

The Windows work/school connection was repaired.

After the repair, `dsregcmd /status` again reported:

```text
AzureAdJoined : YES
DeviceAuthStatus : SUCCESS
TpmProtected : YES
```

The MDM URL was also restored.

This provided a realistic device-registration
troubleshooting exercise.

---

# Key Commands

## Full Entra Registration Status

```powershell
dsregcmd /status
```

## Focused Registration Check

```powershell
dsregcmd /status | Select-String
"AzureAdJoined|WorkplaceJoined|MdmUrl"
```

## Device Name

```powershell
hostname
```

---

# Skills Demonstrated

* Windows 11 provisioning
* Microsoft Entra ID join
* Microsoft Intune MDM enrollment
* Automatic enrollment
* Device identity verification
* Corporate device management
* PowerShell troubleshooting
* MDM synchronization
* Device-registration troubleshooting
* Cloud endpoint administration

---

# Outcome

`INTUNE-WIN-01` was successfully converted from a
standalone Windows virtual machine into a Microsoft
Entra-joined and Microsoft Intune-managed corporate
endpoint.

The device became the primary test workstation used
throughout the remainder of the lab for:

* Configuration profiles
* Compliance policies
* Application deployments
* Windows Update management
* Defender Antivirus
* Windows Firewall
* BitLocker
* Conditional Access
* Remote device actions
* Endpoint troubleshooting
