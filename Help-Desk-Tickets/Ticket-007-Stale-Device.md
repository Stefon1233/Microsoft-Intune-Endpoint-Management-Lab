# Ticket 007 - Stale Device

## Ticket Information

**Ticket ID:** INTUNE-007  
**Category:** Device Management  
**Priority:** Medium  
**Status:** Resolved  
**Affected Device:** INTUNE-WIN-01  
**Platform:** Windows 11 Enterprise Evaluation  
**Management Platform:** Microsoft Intune  

---

## Issue Summary

The managed Windows endpoint required investigation to determine whether it was actively communicating with Microsoft Intune or should be considered a stale device.

Stale devices can remain visible in management platforms after they stop actively communicating with the service.

This can affect:

- Device inventory accuracy
- Compliance reporting
- Security monitoring
- Application deployment
- Policy reporting
- Administrative decision-making

---

## Expected Behavior

An actively managed endpoint should periodically communicate with Microsoft Intune and update management information such as:

- Last check-in time
- Compliance state
- Device inventory
- Application inventory
- Configuration status
- Security information

INTUNE-WIN-01 should therefore show recent management activity if the endpoint remains healthy and enrolled.

---

## Troubleshooting

The following workflow was performed:

1. Located INTUNE-WIN-01 under All devices.
2. Reviewed the device overview.
3. Verified the device name and operating system.
4. Reviewed the primary user.
5. Reviewed ownership information.
6. Checked the last check-in timestamp.
7. Verified the overall compliance state.
8. Initiated a manual synchronization.
9. Reviewed updated device information.
10. Confirmed that the endpoint remained enrolled.

---

## Device State

The Microsoft Intune device record showed:

**Device Name:** INTUNE-WIN-01

**Operating System:** Windows

**Ownership:** Corporate

**Compliance:** Compliant

The device record also contained a recent:

**Last check-in time**

This provided evidence that the endpoint was still communicating with Microsoft Intune.

---

## Root Cause

The investigation did not identify INTUNE-WIN-01 as an abandoned or inactive endpoint.

The device remained enrolled and continued reporting management information.

The scenario demonstrated that device age or the continued existence of a device record should not alone be used to classify an endpoint as stale.

Administrators should review actual management activity and last check-in information before removing a device.
---

## Resolution

The device record and management information were reviewed.

INTUNE-WIN-01 demonstrated recent communication with Microsoft Intune and remained in a valid managed state.

The device was therefore retained rather than removed.

No destructive device-management action was required.

---

## Verification

The following information was verified:

- Device record existed in Microsoft Intune
- Device ownership was Corporate
- Primary user information was available
- Windows operating-system information was reported
- Last check-in information was available
- Device remained compliant
- Manual synchronization was available
- Endpoint remained actively managed

---

## Administrative Consideration

Removing stale devices is useful for maintaining an accurate endpoint inventory.

However, administrators should verify device activity before deleting, retiring, or wiping an endpoint.

A typical review should include:

**Last Check-In → Enrollment State → Compliance → User Association → Device Activity → Administrative Decision**

This reduces the risk of accidentally removing an active production endpoint.

---

## Skills Demonstrated

- Microsoft Intune device inventory
- Device lifecycle management
- Endpoint health review
- Last check-in analysis
- Device synchronization
- Compliance verification
- Asset-management troubleshooting
- Administrative decision-making
- Help-desk documentation

---

## Resolution Status

**Resolved**

INTUNE-WIN-01 was verified as an actively managed endpoint and was not classified as stale.

---

## Technician Summary

Investigated INTUNE-WIN-01 for possible stale-device status by reviewing its Microsoft Intune device record, ownership, compliance, user association, last check-in 
information, and synchronization capability. Confirmed that the endpoint remained actively managed and determined that retirement or deletion was not appropriate.
