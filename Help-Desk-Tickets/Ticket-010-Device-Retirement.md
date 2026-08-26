# Ticket 010 - Device Retirement

## Ticket Information

**Ticket ID:** INTUNE-010  
**Category:** Device Lifecycle Management  
**Priority:** Medium  
**Status:** Resolved / Procedure Validated  
**Affected Device:** INTUNE-WIN-01  
**Platform:** Windows 11 Enterprise Evaluation  
**Management Platform:** Microsoft Intune  

---

## Issue Summary

A device-retirement scenario was reviewed to demonstrate the correct administrative workflow for removing a managed endpoint from organizational management.

Device retirement is commonly required when:

- An employee leaves the organization
- A computer is replaced
- A device is reassigned
- A device is no longer authorized
- Hardware reaches end of life
- An enrollment needs to be removed

Because retirement and wipe actions can affect endpoint data and management state, the administrator must understand the difference between available remote actions before 
proceeding.

---

## Device Actions Reviewed

Microsoft Intune exposed several administrative actions for INTUNE-WIN-01, including:

- Retire
- Wipe
- Delete
- Sync
- Restart
- Collect diagnostics
- Fresh Start

Each action has a different administrative purpose.

These actions should not be treated as interchangeable.

---

## Retire vs Wipe vs Delete

### Retire

Retire is intended to remove organizational management and applicable company data while preserving the device for continued use when supported by the platform and 
configuration.

### Wipe

Wipe is a substantially more destructive action intended to reset the endpoint.

This may be appropriate for scenarios such as lost devices, reassignment, or secure decommissioning depending on organizational policy.

### Delete

Delete removes the device record from the Intune administrative interface.

Deleting a record should not be assumed to perform the same endpoint remediation as a wipe or retirement operation.

---

## Troubleshooting / Decision Workflow

Before selecting an action, the following information should be reviewed:

1. Confirm the correct device.
2. Confirm the device owner or primary user.
3. Verify the device name.
4. Review ownership classification.
5. Review last check-in information.
6. Review compliance state.
7. Determine why the endpoint is being removed.
8. Determine whether organizational data must be removed.
9. Determine whether the endpoint will be reused.
10. Select the least destructive action that satisfies the business requirement.

---

## Lab Device Verification

The device selected for lifecycle-management testing was:

**INTUNE-WIN-01**

The device was identified as:

**Corporate**

and remained:

**Compliant**

This information was reviewed before considering lifecycle actions.
---

## Resolution

The device lifecycle workflow and available remote actions were successfully reviewed.

Because INTUNE-WIN-01 remained the active endpoint used throughout the Microsoft Intune lab, a destructive retirement or wipe was not required to demonstrate administrative 
understanding.

The procedure was documented while preserving the functioning lab endpoint.

---

## Verification

The administrator verified:

- Correct device identity
- Primary user information
- Corporate ownership
- Current compliance state
- Available remote actions
- Retire functionality
- Wipe functionality
- Delete functionality
- Device lifecycle considerations

The endpoint was intentionally preserved for continued lab verification.

---

## Administrative Safeguard

Before executing destructive endpoint actions, an administrator should confirm:

**Device → User → Ownership → Business Requirement → Data Impact → Selected Action**

This is especially important for remote administration because an incorrect wipe request can cause significant user and business impact.

---

## Business Impact

Proper device lifecycle management helps organizations:

- Protect organizational data
- Maintain accurate device inventory
- Remove management from decommissioned endpoints
- Secure devices during employee offboarding
- Prepare devices for reassignment
- Reduce unauthorized access

At the same time, administrators must minimize unnecessary data loss.

---

## Skills Demonstrated

- Microsoft Intune device lifecycle management
- Device retirement
- Remote wipe concepts
- Device deletion
- Endpoint offboarding
- Corporate device management
- Risk assessment
- Remote administration
- Help-desk documentation
- Administrative change control

---

## Resolution Status

**Resolved / Procedure Validated**

The appropriate Microsoft Intune device-retirement workflow was reviewed and documented while the active lab endpoint was intentionally preserved.

---

## Technician Summary

Reviewed the Microsoft Intune device lifecycle process for INTUNE-WIN-01. Verified device identity, ownership, compliance, and available administrative actions. Compared 
Retire, Wipe, and Delete operations and documented a decision workflow designed to prevent accidental data loss. Preserved the active lab endpoint because destructive 
retirement was not required for procedure validation.
