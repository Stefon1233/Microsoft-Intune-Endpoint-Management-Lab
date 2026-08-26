# Ticket 003 - Application Deployment Failure

## Ticket Information

**Ticket ID:** INTUNE-003  
**Category:** Application Management  
**Priority:** Medium  
**Status:** Resolved  
**Affected Device:** INTUNE-WIN-01  
**Application:** Mozilla Firefox  
**Platform:** Windows 11 Enterprise Evaluation  
**Management Platform:** Microsoft Intune  

---

## Issue Summary

A required application deployment was investigated after Mozilla Firefox did not immediately appear on the managed Windows endpoint following assignment through Microsoft 
Intune.

Application deployment is a common endpoint-support responsibility because administrators must determine whether an installation problem originates from the application 
package, assignment, device communication, licensing, or local endpoint processing.

---

## Expected Behavior

Mozilla Firefox should be assigned to the intended device or user group and automatically install on:

**INTUNE-WIN-01**

After installation, Microsoft Intune should report the application deployment status.

---

## Troubleshooting

The following troubleshooting workflow was performed:

1. Verified that INTUNE-WIN-01 remained enrolled in Microsoft Intune.
2. Verified that the device was online and communicating with Intune.
3. Reviewed the Firefox application configuration.
4. Confirmed that the application had been created successfully.
5. Reviewed the application assignment.
6. Confirmed that the application was configured as required for the intended target.
7. Verified device membership in the targeted assignment scope.
8. Initiated an Intune device synchronization.
9. Allowed time for application policy processing.
10. Checked the managed Windows endpoint for Firefox.
11. Reviewed Intune application status after installation.

---

## Assignment Verification

The application assignment was reviewed to confirm that the managed endpoint was included in the intended deployment scope.

This is an important troubleshooting step because an application can be configured correctly while still failing to reach an endpoint if the assignment scope is incorrect.

The deployment workflow was:

**Application Created → Required Assignment → Target Device → Intune Sync → Endpoint Processing → Application Installation → Status Reporting**

---

## Root Cause

The deployment required the managed endpoint to receive and process the application assignment through Microsoft Intune.

The application was not treated as failed solely because installation was not immediate.

Cloud-managed application deployments can require time for:

- Device check-in
- Policy synchronization
- Assignment processing
- Application download
- Installation
- Status reporting

The assignment and endpoint-management relationship were therefore verified before additional remediation was attempted.
---

## Resolution

The Firefox application assignment was confirmed and the managed endpoint was synchronized with Microsoft Intune.

After the endpoint processed the application deployment, Mozilla Firefox was successfully installed on:

**INTUNE-WIN-01**

The successful installation demonstrated that the application-management workflow was functioning.

---

## Verification

Resolution was verified by confirming:

- Firefox existed as an Intune-managed application
- A required deployment assignment existed
- INTUNE-WIN-01 was within the intended assignment scope
- The endpoint synchronized with Intune
- Firefox appeared on the managed Windows device
- Application deployment status could be reviewed from Intune

---

## Business Impact

Centralized application deployment allows IT administrators to install required software without manually accessing every endpoint.

Troubleshooting deployment failures quickly helps ensure that employees receive the applications required to perform their work.

---

## Skills Demonstrated

- Microsoft Intune application management
- Application deployment
- Required application assignments
- Device synchronization
- Assignment troubleshooting
- Windows endpoint support
- Application installation verification
- Intune reporting
- Help-desk documentation

---

## Resolution Status

**Resolved**

Mozilla Firefox successfully installed on INTUNE-WIN-01 after the deployment assignment and Intune synchronization were verified.

---

## Technician Summary

Investigated a delayed Microsoft Intune application deployment involving Mozilla Firefox. Verified the application configuration, required assignment, target scope, device 
enrollment, and synchronization state. Confirmed that INTUNE-WIN-01 processed the deployment and successfully installed Firefox.
