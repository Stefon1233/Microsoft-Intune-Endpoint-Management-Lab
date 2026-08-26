# Ticket 001 - Device Enrollment Failure

## Ticket Information

**Ticket ID:** INTUNE-001  
**Category:** Device Enrollment / Microsoft Intune  
**Priority:** High  
**Status:** Resolved  
**Affected Device:** INTUNE-WIN-01  
**Platform:** Windows 11 Enterprise Evaluation  
**Management Platform:** Microsoft Intune  
**Identity Platform:** Microsoft Entra ID  

---

## Issue Summary

A Windows 11 endpoint intended for the Microsoft Intune lab was unable to complete the expected Microsoft Intune enrollment process.

The device required successful enrollment before configuration profiles, compliance policies, applications, security settings, Windows Update management, and remote device 
actions could be tested.

---

## User-Reported Issue

The user reported that the Windows device was available in the lab environment but was not appearing as an actively managed endpoint in Microsoft Intune.

Because the device was not fully enrolled, normal endpoint-management functionality could not be validated.

---

## Expected Behavior

After enrollment, the Windows endpoint should:

- Appear under Microsoft Intune managed devices
- Be associated with the correct Microsoft Entra user
- Report Windows device information
- Receive assigned policies
- Report compliance information
- Support application deployment
- Support Intune remote-management actions
- Communicate with Microsoft cloud management services

---

## Troubleshooting

The following troubleshooting workflow was performed:

1. Verified that the Windows 11 virtual machine was operational.
2. Verified network connectivity from the endpoint.
3. Verified that the lab administrator had the required Microsoft licensing.
4. Reviewed Microsoft Entra ID device information.
5. Verified MDM enrollment configuration.
6. Confirmed that Microsoft Intune was configured as the MDM management platform.
7. Reviewed the Windows work or school account connection.
8. Initiated the device enrollment process.
9. Allowed the endpoint time to register and synchronize.
10. Reviewed Microsoft Intune for the managed device record.

---

## Root Cause

The endpoint had not yet completed the required Microsoft Intune enrollment and MDM registration process.

The Windows installation alone did not make the endpoint an Intune-managed device.

The endpoint needed to establish the appropriate Microsoft Entra identity relationship and Microsoft Intune MDM enrollment before cloud management functionality became 
available.

---

## Resolution

The Windows endpoint was successfully enrolled into Microsoft Intune.

After enrollment, the managed device appeared in the Microsoft Intune Admin Center as:

**INTUNE-WIN-01**

The device was configured with:

**Ownership:** Corporate

The endpoint subsequently became available for policy deployment, compliance monitoring, application management, security configuration, reporting, and remote administration.
---

## Verification

Resolution was verified by confirming that:

- INTUNE-WIN-01 appeared under managed devices
- The endpoint reported Windows as its operating system
- The device showed a primary user
- Microsoft Entra registration was present
- Device ownership was reported as Corporate
- The endpoint could synchronize with Intune
- Compliance information became available
- Configuration and application assignments could target the endpoint
- Remote device actions became available

The endpoint ultimately reported an overall Intune compliance state of:

**Compliant**

---

## Support Notes

This scenario demonstrates an important distinction between:

**Windows installation**

**Microsoft Entra device registration**

and

**Microsoft Intune MDM enrollment**

A functioning Windows computer is not automatically an Intune-managed endpoint.

For cloud endpoint administration to function correctly, administrators must verify the entire management relationship rather than only confirming that Windows itself is 
operational.

---

## Skills Demonstrated

- Microsoft Intune device enrollment
- Microsoft Entra ID
- Windows endpoint administration
- MDM troubleshooting
- Device registration verification
- Licensing verification
- Endpoint synchronization
- Cloud endpoint management
- Technical documentation
- Help-desk troubleshooting

---

## Resolution Status

**Resolved**

The Windows 11 endpoint was successfully enrolled and recognized as a managed Microsoft Intune device.

---

## Technician Summary

Investigated a Windows 11 endpoint that was not initially available for Microsoft Intune management. Verified licensing, Microsoft Entra registration, MDM configuration, and 
endpoint connectivity. Completed device enrollment and confirmed that INTUNE-WIN-01 appeared as a corporate-managed endpoint capable of receiving Intune policies, 
applications, compliance settings, and remote-management commands.
