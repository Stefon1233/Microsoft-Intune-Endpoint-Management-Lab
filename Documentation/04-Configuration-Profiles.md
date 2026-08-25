# Intune Configuration Profiles

## Overview

This section documents the creation, assignment,
deployment, and verification of Microsoft Intune
configuration profiles for the managed Windows 11 endpoint
`INTUNE-WIN-01`.

Configuration profiles allow administrators to centrally
control Windows settings without manually configuring each
workstation.

The objective of this phase was to demonstrate how Intune
can be used to standardize endpoint configurations across
an organization.

---

## Managed Endpoint

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

**Ownership:** Corporate

---

# Purpose of Configuration Profiles

In an enterprise environment, administrators may manage
hundreds or thousands of endpoints.

Configuration profiles provide centralized control over
Windows settings and can help:

- Standardize endpoint configurations
- Reduce manual workstation setup
- Improve security
- Enforce organizational requirements
- Reduce configuration drift
- Simplify endpoint administration
- Support remote users

Rather than manually changing settings on every endpoint,
administrators can configure a policy once and assign it to
selected users or devices.

---

# Configuration Profile Creation

Configuration profiles were created through:

**Microsoft Intune Admin Center → Devices →
Configuration**

Windows was selected as the target platform.

Settings were configured through Intune and assigned to the
lab test environment.

Assignments were intentionally limited to controlled test
targets rather than immediately deploying configurations
tenant-wide.

---

# Policy Targeting

The lab used dedicated Microsoft Entra groups for
controlled deployment.

Examples included:

`Intune-Test-Users`

and device-based targeting where appropriate.

This demonstrated a pilot-deployment approach commonly used
in enterprise environments.

A configuration can first be tested against a small group
before broader organizational deployment.

---

# Device Synchronization

After configuration changes were saved, the Windows
endpoint was synchronized with Intune.

Device-side synchronization was initiated through:

**Settings → Accounts → Access work or school → Info →
Sync**

Intune-side synchronization was also initiated through:

**Devices → All devices → INTUNE-WIN-01 → Sync**

Successful synchronization confirmed active communication
between the endpoint and Microsoft Intune.

---

# Configuration Deployment Workflow

The general workflow used throughout this lab was:

1. Identify the required endpoint configuration.
2. Create the Intune configuration profile.
3. Select the Windows platform.
4. Configure the required settings.
5. Assign the policy to the test target.
6. Review the configuration.
7. Create the policy.
8. Synchronize the endpoint.
9. Review deployment status.
10. Verify the resulting endpoint configuration.

This process was reused throughout later portions of the
lab for security and management policies.

---

# Policy Verification

Creating a configuration profile alone does not prove
successful endpoint management.

For this reason, the lab emphasized verification.

Verification methods included:

- Intune policy status
- Device configuration status
- Device check-in
- Windows Settings
- PowerShell
- Endpoint security status
- Compliance status

This demonstrated the difference between:

> Configuration created

and:

> Configuration successfully applied to the endpoint

---

# Troubleshooting Approach

When a policy did not immediately appear on the endpoint,
troubleshooting included:

1. Confirming the device remained enrolled.
2. Checking the device's most recent Intune check-in.
3. Reviewing policy assignment.
4. Verifying the target user/device group.
5. Initiating an Intune synchronization.
6. Waiting for cloud reporting to update.
7. Checking the endpoint directly.
8. Comparing Intune reporting with actual Windows state.

This approach was also used later for application and
security policy troubleshooting.

---

# User vs Device Targeting

The lab demonstrated that policy targeting context matters.

User-based assignments depend on the targeted Entra user
context.

Device-based assignments target the managed endpoint
itself.

This distinction became especially important during
application-management testing when the Windows endpoint
was operating under a local administrative session.

Understanding assignment context is essential when
troubleshooting Intune deployments.

---

# Enterprise Use Cases

Configuration profiles can be used to manage settings such
as:

- Security options
- Windows restrictions
- Microsoft Defender settings
- Firewall settings
- Browser configurations
- Device restrictions
- Authentication requirements
- Windows Update behavior
- Encryption settings
- User experience settings

This provides organizations with centralized control over
endpoint configuration.

---

# Administrative Best Practices

The following practices were demonstrated throughout the
lab:

## Use Test Groups

Deploy new configurations to controlled test users/devices
before organization-wide rollout.

## Document Configuration

Record what each policy changes and why it exists.

## Verify Deployment

Do not assume that creating a policy means the endpoint
successfully received it.

## Monitor Status

Use Intune reports to identify:

- Success
- Error
- Conflict
- Pending
- Not applicable

## Understand Assignment Scope

Determine whether a policy should target:

- Users
- Devices
- Groups
- All users
- All devices

before deployment.

---

# Skills Demonstrated

- Microsoft Intune configuration profiles
- Windows endpoint configuration
- Microsoft Entra group targeting
- Policy assignment
- MDM synchronization
- Deployment verification
- Endpoint troubleshooting
- User vs device targeting
- Enterprise configuration management

---

# Outcome

Microsoft Intune configuration profiles were successfully
incorporated into the management of `INTUNE-WIN-01`.

The endpoint-management workflow demonstrated how an
administrator can centrally configure a Windows
workstation, target configurations to controlled groups,
synchronize the endpoint, monitor deployment, and verify
the resulting configuration.

These skills provided the foundation for later portions of
the lab involving compliance, Windows Update, Defender,
Firewall, BitLocker, Conditional Access, and application
management.
