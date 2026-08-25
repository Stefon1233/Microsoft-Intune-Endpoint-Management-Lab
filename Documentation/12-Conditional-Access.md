# 12 - Conditional Access

## Overview

This section documents the configuration of Microsoft Entra
Conditional Access to protect organizational resources
using identity and device-based access controls.

The purpose of this portion of the lab was to demonstrate
how Microsoft Entra ID can evaluate multiple security
signals before granting a user access to organizational
resources.

The Conditional Access policy created during the lab
combined:

- User identity
- Multifactor authentication
- Microsoft Intune device compliance
- Microsoft Entra Conditional Access

The policy was initially configured in **Report-only** mode
so that its potential impact could be evaluated before
enforcement.

The security workflow demonstrated was:

**User Sign-In → Conditional Access Evaluation → MFA
Requirement + Device Compliance Requirement → Access
Decision**

---

## Environment

**Identity Platform:** Microsoft Entra ID

**Endpoint Management:** Microsoft Intune

**Managed Endpoint:** `INTUNE-WIN-01`

**Device Ownership:** Corporate

**Microsoft Entra Join State:** Joined

**Intune Compliance State:** Compliant

**Conditional Access Deployment Mode:** Report-only

---

## Objectives

The objectives of this section were to:

- Explore Microsoft Entra Conditional Access
- Create a Conditional Access policy
- Target controlled test users
- Configure application/resource targeting
- Require multifactor authentication
- Require a compliant device
- Use Microsoft Intune compliance as an access signal
- Configure the policy in Report-only mode
- Understand Conditional Access evaluation
- Demonstrate Zero Trust access-control concepts
- Avoid accidental administrative lockout

---

# Purpose of Conditional Access

Conditional Access allows Microsoft Entra ID to evaluate
conditions associated with a sign-in before determining
whether access should be granted.

Traditional authentication may rely primarily on:

**Username + Password**

Conditional Access allows additional security requirements
to be evaluated.

Examples include:

- User identity
- Group membership
- Application being accessed
- Device compliance
- Device platform
- Location
- Authentication strength
- Multifactor authentication
- Sign-in risk
- User risk

This allows organizations to create access policies based
on security context rather than relying on passwords alone.

---

# Conditional Access Security Model

The security model implemented in the lab can be
represented as:

**User Identity + MFA + Compliant Device → Conditional
Access Evaluation → Access Decision**

The managed endpoint `INTUNE-WIN-01` had already been
enrolled into Intune and successfully evaluated as
compliant.

This allowed the device compliance state to be used as an
additional access-control signal.

---

# Prerequisite - Device Compliance

Before configuring the Conditional Access policy, the
Windows endpoint had already completed the Intune
compliance workflow.

`INTUNE-WIN-01` reported:

**Compliant**

The endpoint security state included:

- Microsoft Entra joined
- Microsoft Intune managed
- Corporate ownership
- Secure Boot enabled
- Microsoft Defender Antivirus enabled
- Windows Defender Firewall enabled
- BitLocker fully encrypted
- BitLocker protection enabled
- TPM available

Device compliance configuration is documented in:

`Documentation/11-Device-Compliance.md`

---

# Conditional Access Policy Creation

Conditional Access administration was performed through the
Microsoft Entra admin center.

Navigation:

**Microsoft Entra admin center → Protection → Conditional
Access → Policies**

A new Conditional Access policy was created.

The policy was designed to demonstrate how access could be
restricted unless the user completed MFA and used a
compliant managed endpoint.

---

# Policy Naming

A descriptive policy name was used so that the policy
purpose could be quickly understood by administrators.

The naming strategy identified the major requirements of
the policy.

The policy represented a requirement for:

- Multifactor authentication
- Device compliance

Descriptive policy naming is important in enterprise
environments because organizations may maintain many
Conditional Access policies.

---

# User Targeting

The policy was targeted to controlled lab users rather than
immediately applying the configuration to every user in the
tenant.

This demonstrated a safer deployment strategy.

Conditional Access policies can be assigned to:

- Individual users
- Microsoft Entra groups
- Directory roles
- All users

Using controlled targeting reduces the risk of accidentally
disrupting access across the organization.

---

# Administrative Account Protection

Conditional Access policies must be configured carefully
when administrative accounts are involved.

An incorrectly configured policy can potentially prevent
administrators from signing in to the tenant.

Enterprise deployments should maintain emergency-access
procedures and carefully review exclusions before broad
enforcement.

For the lab, the policy remained in:

**Report-only**

This allowed the policy logic to be evaluated without
immediately enforcing the access requirements.

---

# Target Resources

Conditional Access policies can determine which
applications or resources are protected.

The lab policy was configured to evaluate access to
organizational cloud resources.

Target resources can include:

- Microsoft 365
- Azure resources
- Individual cloud applications
- Selected resources
- All cloud resources

Broad targeting can provide strong protection but should be
carefully tested before enforcement.

---

# Conditions

Conditional Access provides optional conditions that can
further refine when a policy applies.

Conditions can include:

- User risk
- Sign-in risk
- Device platforms
- Locations
- Client applications
- Device filters

Not every condition must be configured.

The primary purpose of this lab was to demonstrate the
relationship between authentication and Intune device
compliance.

---

# Grant Controls

Grant controls determine what requirements must be
satisfied before access can be granted.

The lab policy required:

- Multifactor authentication
- Device marked as compliant

These controls created a stronger authentication and
endpoint-security requirement.

---

# Require Multifactor Authentication

The first grant requirement was:

**Require multifactor authentication**

MFA adds another authentication factor beyond the user's
password.

Depending on organizational configuration, additional
authentication factors can include:

- Microsoft Authenticator
- Security keys
- Passkeys
- Supported authentication methods

Requiring MFA helps reduce the impact of compromised
passwords.

---

# Require Device to Be Marked as Compliant

The second grant requirement was:

**Require device to be marked as compliant**

Microsoft Entra uses the compliance result provided through
Microsoft Intune.

The endpoint must satisfy the applicable Intune compliance
requirements before it can satisfy this grant control.

For the lab endpoint:

`INTUNE-WIN-01 → Compliant`

This demonstrated direct integration between Microsoft
Intune and Microsoft Entra Conditional Access.

---

# Multiple Grant Controls

When multiple grant controls are selected, Conditional
Access can determine whether:

- All selected controls must be satisfied

or

- One of the selected controls must be satisfied

The lab security model was designed around requiring the
necessary security controls together.

Conceptually:

**MFA AND Compliant Device**

This creates stronger protection than requiring either
control independently.

---

# Policy Evaluation Model

The resulting access workflow can be represented as:

**User attempts sign-in**

↓

**Microsoft Entra evaluates Conditional Access**

↓

**Is MFA requirement satisfied?**

↓

**Is the device compliant?**

↓

**Grant or restrict access**

This demonstrates how identity security and endpoint
security can be combined during authentication.

# Report-Only Mode

The Conditional Access policy was initially configured as:

**Report-only**

Report-only mode allows administrators to evaluate how a
Conditional Access policy would behave without actually
enforcing the policy against users.

This is especially useful when:

- Creating a new policy
- Testing user targeting
- Testing application targeting
- Evaluating device compliance
- Reviewing MFA requirements
- Preventing accidental user lockout
- Preventing administrative lockout

This represented a safer enterprise deployment strategy.

---

# Why Report-Only Was Used

Immediately enabling a new Conditional Access policy can
introduce significant risk.

A configuration mistake could potentially:

- Block legitimate users
- Block administrators
- Prevent access from required devices
- Affect Microsoft 365 access
- Require unexpected authentication
- Cause help desk incidents

Using Report-only first allows administrators to understand
policy impact before enforcement.

---

# Recommended Conditional Access Deployment Lifecycle

The deployment lifecycle demonstrated in the lab follows
this model:

**Create Policy → Configure Assignments → Configure Grant
Controls → Set Report-only → Review Results → Correct
Problems → Pilot Enforcement → Production Enforcement**

This staged approach reduces the risk of organization-wide
authentication problems.

---

# Relationship to Microsoft Intune

Microsoft Intune provides the device-management and
compliance information used by Conditional Access.

The integration works conceptually as follows:

**INTUNE-WIN-01**

↓

**Microsoft Intune evaluates device**

↓

**Device = Compliant**

↓

**Microsoft Entra receives compliance signal**

↓

**Conditional Access evaluates sign-in**

↓

**Compliant-device requirement satisfied**

This demonstrates why endpoint management and identity
management are closely connected in modern Microsoft
environments.

---

# Relationship to Endpoint Security

The compliant device state was supported by security
controls implemented earlier in the lab.

These included:

- Microsoft Defender Antivirus
- Windows Defender Firewall
- Secure Boot
- TPM
- BitLocker
- Windows security configuration

These controls helped establish the security posture
evaluated by the Intune compliance policy.

The security chain can therefore be represented as:

**Endpoint Security → Device Compliance → Conditional
Access → Resource Access**

---

# Defense-in-Depth

Conditional Access was one component of a larger
defense-in-depth architecture.

The lab security architecture included:

- Microsoft Entra identity
- Multifactor authentication
- Microsoft Intune enrollment
- Endpoint security policies
- Microsoft Defender
- Windows Defender Firewall
- Secure Boot
- TPM
- BitLocker
- Device compliance
- Conditional Access

No single security control was relied upon by itself.

---

# Zero Trust Concepts

The Conditional Access configuration demonstrated several
concepts associated with Zero Trust.

A user or device is not automatically trusted simply
because it is located inside an organizational environment
or because the user knows the correct password.

Instead, multiple signals can be evaluated.

These signals can include:

- Who is requesting access?
- What resource is being accessed?
- Has MFA been completed?
- Is the endpoint managed?
- Is the endpoint compliant?
- Does the sign-in satisfy organizational policy?

The resulting principle is:

**Verify explicitly before granting access.**

---

# Example Access Scenario

## Scenario

A user attempts to access an organizational Microsoft 365
resource.

The Conditional Access policy evaluates the request.

### Requirement 1

The user must satisfy the multifactor authentication
requirement.

### Requirement 2

The endpoint must be marked compliant by Microsoft Intune.

### Device

The user is accessing the resource from:

`INTUNE-WIN-01`

### Intune State

The device reports:

**Compliant**

### Result

The device compliance requirement can be satisfied.

The remaining authentication requirements are evaluated
before access is granted.

---

# Noncompliant Device Scenario

Conditional Access becomes especially valuable when a
device fails security requirements.

Example:

A user's Windows endpoint has Windows Firewall disabled.

The workflow could become:

**Firewall Requirement Failed**

↓

**Intune Compliance Evaluation**

↓

**Device = Noncompliant**

↓

**Microsoft Entra Conditional Access Evaluation**

↓

**Compliant Device Requirement Not Satisfied**

↓

**Access Restricted**

This demonstrates how an endpoint security issue can affect
access to cloud resources.

---

# Help Desk Relevance

Conditional Access is directly relevant to enterprise help
desk and technical support work.

Users may report problems such as:

- Unable to access Microsoft 365
- Sign-in repeatedly requesting MFA
- Access blocked from a device
- Device reported as noncompliant
- Sign-in works from one device but not another
- User receives Conditional Access error
- Recently enrolled device cannot access resources

A support technician must determine whether the issue
originates from:

- User authentication
- MFA
- Device registration
- Intune enrollment
- Device compliance
- Conditional Access
- Application targeting
- Policy assignment

---

# Conditional Access Troubleshooting Workflow

A structured troubleshooting workflow can be used when a
user experiences an access problem.

## Step 1 - Verify the User

Confirm the correct Microsoft Entra user account.

## Step 2 - Identify the Resource

Determine which application or organizational resource the
user is attempting to access.

## Step 3 - Review Conditional Access

Determine which Conditional Access policies apply to the
sign-in.

## Step 4 - Review MFA

Confirm whether the user completed the required multifactor
authentication.

## Step 5 - Review Device Identity

Verify that the endpoint is correctly registered with
Microsoft Entra.

For Windows endpoints, the following command can assist:

`dsregcmd /status`

## Step 6 - Review Intune Enrollment

Confirm that the endpoint appears in Microsoft Intune.

## Step 7 - Review Compliance

Determine whether the device is:

- Compliant
- Noncompliant
- Not evaluated
- Unknown

## Step 8 - Identify Failed Requirement

If the device is noncompliant, identify the specific failed
compliance requirement.

## Step 9 - Synchronize

Initiate an Intune synchronization if the endpoint state
may be outdated.

## Step 10 - Retest

After remediation and synchronization, retest the user's
access.

---

# Example Help Desk Ticket

## Issue

User cannot access an organizational cloud application.

## Investigation

The support technician determines that Conditional Access
requires:

- MFA
- Compliant device

The user successfully completes MFA.

However, the endpoint is marked noncompliant.

The technician reviews the Intune compliance policy and
identifies the failed security requirement.

After correcting the endpoint configuration and
synchronizing the device, Intune reevaluates the endpoint.

The device returns to:

**Compliant**

The user can then retry access.

This demonstrates why Conditional Access troubleshooting
frequently requires knowledge of both Microsoft Entra ID
and Microsoft Intune.

# Sign-In Logs

Microsoft Entra sign-in logs are an important
troubleshooting resource for Conditional Access.

Administrators can use sign-in information to investigate:

- User
- Application
- Authentication result
- Conditional Access result
- Device information
- Location information
- Applied policies
- Authentication requirements

Sign-in logs can help determine why a particular
authentication attempt succeeded or failed.

---

# Conditional Access Policy Review

Before enabling a Conditional Access policy, administrators
should review:

- Included users
- Excluded users
- Target resources
- Conditions
- Grant controls
- Session controls
- Policy state

This review is particularly important when policies target
broad groups or organizational resources.

---

# Preventing Administrative Lockout

Conditional Access policies can affect administrators as
well as standard users.

Before enforcement, organizations should consider
safeguards such as:

- Emergency-access accounts
- Controlled administrator exclusions
- Report-only testing
- Pilot groups
- Sign-in log review
- Documented rollback procedures

The lab avoided unnecessary enforcement risk by keeping the
new policy in Report-only mode during initial testing.

---

# Policy Monitoring

After a Conditional Access policy is created,
administrators should monitor its behavior before expanding
deployment.

Important questions include:

- Which users would be affected?
- Which applications would be affected?
- Are compliant devices satisfying the requirement?
- Are unexpected users being targeted?
- Is MFA functioning as expected?
- Would administrators be blocked?
- Are there unexpected failures?

Monitoring provides evidence for deciding whether the
policy is ready for enforcement.

---

# Enterprise Conditional Access Model

The completed access-control architecture can be
represented as:

**Microsoft Entra User**

↓

**Authentication**

↓

**Multifactor Authentication**

↓

**Microsoft Entra Device Identity**

↓

**Microsoft Intune Management**

↓

**Endpoint Security**

↓

**Device Compliance**

↓

**Conditional Access**

↓

**Organizational Resource**

This demonstrates the relationship between identity,
endpoint management, security posture, and cloud-resource
access.

---

# Relationship to Previous Lab Sections

Conditional Access brought together several components
configured earlier in the lab.

## Microsoft Entra Device Identity

`INTUNE-WIN-01` was successfully Microsoft Entra joined.

## Microsoft Intune Enrollment

The endpoint was enrolled and centrally managed.

## Endpoint Security

Microsoft Defender and Windows Firewall protections were
configured and verified.

## BitLocker

The operating-system drive was fully encrypted and actively
protected.

## Compliance

Intune evaluated the endpoint and reported:

**Compliant**

## Conditional Access

The compliant state became an access-control signal.

This created an end-to-end security workflow rather than
isolated administrative configurations.

---

# Portfolio Evidence

Supporting screenshots for this section should be stored
in:

`Screenshots/12-Conditional-Access/`

Evidence can include:

- Conditional Access policy creation
- User or group assignment
- Target resource configuration
- Grant controls
- MFA requirement
- Compliant-device requirement
- Report-only policy state
- Policy overview
- Conditional Access monitoring or sign-in results

Screenshots should only represent configurations actually
performed during the lab.

---

# Security Best Practices Demonstrated

This portion of the lab demonstrated several important
administrative practices.

## Test Before Enforcement

New Conditional Access policies should be evaluated before
broad enforcement.

## Use Report-Only Mode

Report-only provides visibility into potential policy
impact.

## Use Controlled Targeting

Pilot users and groups reduce deployment risk.

## Require Strong Authentication

MFA provides stronger authentication than passwords alone.

## Evaluate Device Security

Device compliance adds endpoint posture to the access
decision.

## Protect Administrative Access

Conditional Access configuration should account for
administrative lockout risk.

## Monitor Results

Sign-in and policy results should be reviewed before
expanding deployment.

---

# Skills Demonstrated

This portion of the lab demonstrates practical experience
with:

- Microsoft Entra ID
- Microsoft Entra Conditional Access
- Conditional Access policy creation
- User and group targeting
- Cloud-resource targeting
- Grant controls
- Multifactor authentication
- Microsoft Intune integration
- Device compliance
- Report-only deployment
- Zero Trust concepts
- Defense-in-depth
- Identity security
- Endpoint-based access control
- Conditional Access troubleshooting
- Sign-in troubleshooting
- Enterprise access management

---

# Outcome

A Microsoft Entra Conditional Access policy was configured
to demonstrate identity and endpoint-based access control.

The policy combined:

- Multifactor authentication
- Microsoft Intune device compliance

The managed Windows endpoint `INTUNE-WIN-01` had already
successfully achieved a compliant state, allowing that
security posture to become part of the Microsoft Entra
access decision.

The Conditional Access policy was initially maintained in:

**Report-only**

This allowed the configuration to be evaluated safely
before enforcement.

The completed workflow demonstrated:

**Endpoint Security → Intune Compliance → Microsoft Entra
Conditional Access → Protected Resource Access**

This connected the major identity, endpoint management, and
security components of the Microsoft Intune Endpoint
Management Lab into a unified Zero Trust-style
access-control architecture.
