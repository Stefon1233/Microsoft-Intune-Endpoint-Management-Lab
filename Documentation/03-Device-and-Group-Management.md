# Device and Group Management

## Overview

This section documents management of the Windows endpoint
and Intune security groups used throughout the Microsoft
Intune Endpoint Management Lab.

The purpose was to demonstrate how endpoint administrators
organize users and devices and use Microsoft Entra security
groups to control policy and application targeting.

---

# Managed Device

The primary endpoint used throughout the lab was:

`INTUNE-WIN-01`

The Windows 11 device was:

* Microsoft Entra joined
* Microsoft Intune enrolled
* Corporate owned
* TPM protected
* Managed through MDM
* Evaluated for compliance

---

# Intune Device Inventory

After enrollment, the device appeared in the Microsoft
Intune device inventory.

The device record included:

* Device name
* Primary user
* Enrolled user
* Device ownership
* Compliance state
* Operating system
* Manufacturer
* Model
* Serial number
* Last check-in
* Management name

This provided administrators with a centralized inventory
of the managed endpoint.

---

# Device Ownership

`INTUNE-WIN-01` was classified as:

**Corporate**

Corporate ownership indicates that the endpoint is treated
as an organizationally managed device.

This distinction can be used by administrators when:

* Assigning policies
* Applying compliance rules
* Filtering devices
* Managing organizational data
* Applying Conditional Access requirements

---

# Intune Security Groups

Two security groups were created for endpoint-management
testing.

## Intune-Test-Users

Used to target Intune configurations to test user
identities.

Example uses included:

* MDM enrollment scope
* Configuration profiles
* Compliance policies
* Windows Update policies
* Defender Antivirus
* Windows Firewall
* Conditional Access
* Application assignments

---

## Intune-Windows-Devices

Used to organize Windows endpoints for device-based
management.

This group provided a logical location for managed Windows
devices and could be used for device-targeted deployments.

---

# User-Based vs Device-Based Assignments

One important concept demonstrated during the lab was the
difference between user and device targeting.

A user-targeted application assignment initially failed to
produce an installation record because the Windows session
was running under the local account:

`INTUNE-WIN-01\IntuneAdmin`

PowerShell showed:

```text
IsUserAzureAD : NO
AzureAdPrt : NO
```

The Windows device itself was correctly Entra joined and
Intune managed, but the active user session was not an
Entra user.

The application assignment was therefore expanded to:

**All devices**

After the device-based assignment was saved and the
endpoint synchronized, the application successfully
installed.

This demonstrated an important troubleshooting concept:

> A device can be correctly Intune-managed while a
user-targeted deployment fails because the active Windows
identity does not match the targeted Entra user context.

---

# Device Synchronization

Administrators can manually request synchronization from
either side of the management relationship.

## Intune Admin Center

From:

**Devices → INTUNE-WIN-01**

the **Sync** action was used.

Intune confirmed:

> Sync initiated

---

## Windows Endpoint

From:

**Settings → Accounts → Access work or school → Info**

the device-side **Sync** button was used.

Windows confirmed:

> The sync was successful.

---

# Device Actions

The managed device page exposed remote administrative
actions including:

* Sync
* Restart
* Collect diagnostics
* Remote lock
* Reset passcode
* Retire
* Wipe
* Delete
* Fresh Start

Safe actions were tested later in the lab.

Destructive actions were intentionally avoided to preserve
the endpoint.

---

# Endpoint Identification

Clear naming conventions are useful for enterprise endpoint
management.

The lab device name:

`INTUNE-WIN-01`

identifies:

* Management platform: Intune
* Operating system: Windows
* Endpoint number: 01

Consistent endpoint naming assists with:

* Inventory
* Troubleshooting
* Policy targeting
* Reporting
* Help-desk tickets
* Device searches

---

# Administrative Principles Demonstrated

## Controlled Targeting

Configurations were primarily assigned to test groups
rather than immediately targeting the entire tenant.

This reduced the risk of unintended changes.

---

## Verify Before Changing

When enrollment or deployment problems occurred, the
existing device state was checked before deleting or
recreating configurations.

Examples included using:

```powershell
dsregcmd /status
```

and reviewing the device record in Intune.

---

## Device Context Matters

User-targeted and device-targeted assignments can behave
differently depending on the active identity and enrollment
state.

This became particularly important during application
deployment troubleshooting.

---

# Skills Demonstrated

* Microsoft Intune device inventory
* Microsoft Entra security groups
* User and device targeting
* Corporate device ownership
* MDM synchronization
* Endpoint identification
* Device assignment troubleshooting
* Cloud endpoint administration
* Administrative risk management

---

# Outcome

A structured Microsoft Intune device-management environment
was created using controlled user and device groups.

`INTUNE-WIN-01` was successfully managed as a corporate
Windows endpoint and used as the target for configuration
profiles, compliance policies, application deployment,
Windows Update management, endpoint security, encryption,
Conditional Access, and remote administrative actions.
