# Ticket 002 - Noncompliant Device

## Ticket Information

**Ticket ID:** INTUNE-002  
**Category:** Device Compliance  
**Priority:** High  
**Status:** Resolved  
**Affected Device:** INTUNE-WIN-01  
**Platform:** Windows 11 Enterprise Evaluation  
**Management Platform:** Microsoft Intune  

---

## Issue Summary

The managed Windows endpoint required investigation after device compliance policies were introduced into the Microsoft Intune environment.

A noncompliant endpoint can affect access to organizational resources, particularly when Microsoft Intune compliance is integrated with Microsoft Entra Conditional Access.

---

## Expected Behavior

INTUNE-WIN-01 should satisfy the organization's configured compliance requirements and report:

**Compliance: Compliant**

The administrator should also be able to verify the device's compliance state through Microsoft Intune reporting.

---

## Troubleshooting

The following areas were reviewed:

1. Device enrollment status
2. Device check-in information
3. Assigned compliance policies
4. Windows security configuration
5. Microsoft Defender Firewall state
6. BitLocker encryption state
7. Intune compliance reporting
8. Microsoft Entra device information

The endpoint was synchronized with Microsoft Intune to obtain updated management and compliance information.

---

## Security Requirements Reviewed

The lab included verification of important endpoint security controls including:

- BitLocker disk encryption
- Microsoft Defender Firewall
- Microsoft Intune device compliance
- Microsoft Entra device identity
- Assigned security and compliance policies

BitLocker protection was successfully verified on the endpoint.

Microsoft Defender Firewall protection was also verified.

---

## Root Cause

The compliance state depended on successful device enrollment, policy processing, security configuration, and synchronization with Microsoft Intune.

A delay between policy assignment, endpoint processing, and cloud reporting can temporarily prevent the administrator from seeing the expected compliance result.

This scenario reinforced that administrators should investigate the underlying compliance requirements instead of treating the overall compliance label as the only 
troubleshooting data point.

---

## Resolution

The endpoint was synchronized and its security configuration was validated.

After policy processing and reporting completed, Microsoft Intune displayed:

**INTUNE-WIN-01 - Compliant**

The Microsoft Intune device compliance report also showed:

**Compliant devices: 1**

**Noncompliant devices: 0**

**Total devices: 1**
---

## Verification

The resolution was verified through:

- Managed device compliance status
- Device compliance reporting
- BitLocker protection verification
- Microsoft Defender Firewall verification
- Successful Intune synchronization

The final device state was:

**Compliant**

---

## Business Impact

Device compliance is important because organizations can use compliance information as an access-control signal.

A device that fails required security controls may be prevented from accessing organizational resources when Conditional Access policies require compliant devices.

Accurate compliance troubleshooting therefore supports both endpoint security and user productivity.

---

## Skills Demonstrated

- Microsoft Intune compliance management
- Compliance policy troubleshooting
- BitLocker verification
- Microsoft Defender Firewall verification
- Endpoint synchronization
- Device health validation
- Microsoft Entra integration
- Compliance reporting
- Help-desk documentation

---

## Resolution Status

**Resolved**

INTUNE-WIN-01 successfully reported as compliant after endpoint security controls and Microsoft Intune policy processing were verified.

---

## Technician Summary

Investigated endpoint compliance for INTUNE-WIN-01 by reviewing Intune enrollment, assigned compliance controls, BitLocker protection, Microsoft Defender Firewall, 
synchronization, and compliance reporting. Verified successful policy processing and confirmed that the endpoint ultimately reported a compliant state in Microsoft Intune.
