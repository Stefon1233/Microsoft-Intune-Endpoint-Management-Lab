# Ticket 009 - Conditional Access Blocked

## Ticket Information

**Ticket ID:** INTUNE-009  
**Category:** Identity and Access Management  
**Priority:** High  
**Status:** Resolved / Validated  
**Affected Device:** INTUNE-WIN-01  
**Management Platform:** Microsoft Intune  
**Identity Platform:** Microsoft Entra ID  

---

## Issue Summary

A Conditional Access scenario was tested to demonstrate how Microsoft Entra ID can use Microsoft Intune device compliance as an access-control signal.

Conditional Access can restrict access to organizational resources when a device does not satisfy required security conditions.

This creates an important support scenario because a user may report an access problem even though their username and password are correct.

---

## Expected Behavior

The Conditional Access policy should evaluate the configured users, resources, and conditions before granting access.

For the lab scenario, the policy was designed around the control:

**Require device to be marked as compliant**

A managed and compliant endpoint should therefore satisfy the device-compliance requirement when all other policy conditions are met.

---

## Troubleshooting

The following workflow was used:

1. Verified INTUNE-WIN-01 enrollment.
2. Reviewed device compliance.
3. Verified the device reported as Compliant.
4. Opened Microsoft Entra Conditional Access.
5. Reviewed the Conditional Access policy.
6. Verified policy assignments.
7. Reviewed target resources.
8. Reviewed configured grant controls.
9. Confirmed the compliant-device requirement.
10. Validated the policy configuration before enforcement.

---

## Conditional Access Configuration

The lab Conditional Access policy was configured to demonstrate integration between:

**Microsoft Entra ID**

and

**Microsoft Intune**

The relevant grant requirement was:

**Require device to be marked as compliant**

This connects endpoint security posture with identity-based access decisions.

---

## Troubleshooting Principle

An access-denied report should not automatically be treated as a password issue.

Administrators may need to evaluate:

- User identity
- Authentication
- Device registration
- Intune enrollment
- Device compliance
- Conditional Access policy targeting
- Grant controls
- Application or resource being accessed

This is particularly important in Zero Trust environments where identity and device health are evaluated together.
---

## Root Cause / Lab Finding

The Conditional Access scenario demonstrated how a device that does not satisfy the required compliance state could be prevented from accessing protected organizational 
resources.

INTUNE-WIN-01 ultimately reported:

**Compliant**

This allowed the administrator to validate that the endpoint satisfied the compliance component of the Conditional Access design.

---

## Resolution

The endpoint's Microsoft Intune compliance state and Conditional Access configuration were reviewed.

The device was confirmed as compliant, and the policy configuration requiring compliant devices was successfully documented and validated.

No security control was bypassed to resolve the scenario.

---

## Verification

The following were verified:

- INTUNE-WIN-01 was Intune managed
- Device compliance was Compliant
- Conditional Access policy existed
- Policy targeting was reviewed
- Grant controls were reviewed
- Compliant-device requirement was configured
- Endpoint security posture satisfied the intended device requirement

---

## Security Consideration

Help-desk personnel should avoid immediately excluding users from Conditional Access policies simply to restore access.

The preferred workflow is:

**Identify Failed Requirement → Investigate Device/User State → Remediate Cause → Re-Test Access**

This maintains organizational security while resolving the underlying problem.

---

## Business Impact

Conditional Access provides a method for protecting cloud resources using contextual access requirements.

Combining Conditional Access with Intune compliance allows organizations to require managed security posture before granting access to sensitive resources.

---

## Skills Demonstrated

- Microsoft Entra ID
- Conditional Access
- Microsoft Intune compliance
- Identity and access management
- Zero Trust concepts
- Access troubleshooting
- Policy validation
- Endpoint security
- Help-desk escalation
- Technical documentation

---

## Resolution Status

**Resolved / Validated**

INTUNE-WIN-01 was verified as compliant, and the Conditional Access policy requiring compliant device status was successfully reviewed and documented.

---

## Technician Summary

Investigated a Conditional Access access-control scenario involving Microsoft Intune device compliance. Verified INTUNE-WIN-01 enrollment and compliant status, reviewed 
Conditional Access assignments and grant controls, and validated the requirement for devices to be marked compliant. Demonstrated troubleshooting of access issues without 
bypassing the configured security control.
