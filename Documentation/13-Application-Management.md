# 13 - Application Management

## Overview

This section documents application management and software
deployment using Microsoft Intune.

The purpose of this portion of the lab was to demonstrate
how an IT administrator can centrally add, assign, deploy,
monitor, and troubleshoot applications on managed Windows
endpoints.

The primary application deployed during the lab was:

**Mozilla Firefox**

The application was assigned through Microsoft Intune and
successfully installed on the managed Windows endpoint:

`INTUNE-WIN-01`

The application-management workflow demonstrated in this
lab was:

**Add Application → Configure Application → Assign
Application → Synchronize Endpoint → Monitor Deployment
→ Verify Installation**

---

## Environment

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

**Managed Endpoint:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Device Ownership:** Corporate

**Microsoft Entra Join State:** Joined

**Compliance State:** Compliant

**Application:** Mozilla Firefox

---

## Objectives

The objectives of this section were to:

- Explore Microsoft Intune application management
- Add a Windows application to Intune
- Configure application information
- Assign an application to users or devices
- Deploy a required application
- Synchronize the managed Windows endpoint
- Monitor application deployment
- Verify successful installation locally
- Review managed application information
- Understand application deployment troubleshooting
- Demonstrate centralized enterprise software management

---

# Purpose of Intune Application Management

Microsoft Intune allows organizations to centrally manage
applications across enrolled endpoints.

Instead of requiring technicians or users to manually
install software on every computer, applications can be
deployed through the cloud.

Administrators can use Intune to:

- Add applications
- Configure application information
- Create application assignments
- Require applications
- Make applications available to users
- Uninstall managed applications
- Monitor installation status
- Troubleshoot failed deployments
- Standardize software across endpoints

This provides scalable software administration for
enterprise environments.

---

# Application Deployment Models

Microsoft Intune supports several application deployment
models.

Applications can generally be assigned as:

- Required
- Available for enrolled devices
- Uninstall

Each assignment type serves a different administrative
purpose.

---

## Required Applications

A required application is automatically deployed to the
targeted users or devices.

This deployment method is useful for software that the
organization expects endpoints to have installed.

Examples include:

- Web browsers
- Security software
- VPN clients
- Productivity applications
- Support tools
- Line-of-business applications

Mozilla Firefox was deployed as a required application
during this lab.

---

## Available Applications

Applications can also be made available to users.

Rather than automatically installing the software, users
can install approved applications through the
organization's application-delivery experience when
supported.

This provides controlled self-service software access.

---

## Uninstall Assignments

Intune can also be used to remove managed applications.

This can be useful when:

- Software is no longer approved
- An application has been replaced
- A security vulnerability requires removal
- A user or device no longer requires the software
- Software standardization changes

This demonstrates that Intune can manage the complete
application lifecycle rather than only initial
installation.

---

# Application Selection

Mozilla Firefox was selected as the test application for
the lab.

Using a recognizable Windows application made it possible
to clearly demonstrate the deployment process from the
Intune Admin Center to the Windows endpoint.

The application deployment provided evidence of:

- Intune application administration
- Assignment targeting
- Device synchronization
- Cloud-based software delivery
- Endpoint installation
- Deployment verification

---

# Adding the Application

Application administration was performed through:

**Microsoft Intune Admin Center → Apps**

The application was added to the Intune environment and
configured for Windows deployment.

Application information was reviewed before assignment.

Relevant application information can include:

- Name
- Description
- Publisher
- Application version
- Category
- Installation behavior
- Requirements
- Detection information
- Assignment configuration

These properties allow administrators to control how
software is presented and deployed.

---

# Application Information

The application record identified the software as Mozilla
Firefox.

Application metadata helps administrators distinguish
between software packages and understand what is being
deployed.

Clear application information is particularly important in
environments containing dozens or hundreds of managed
applications.

---

# Application Assignment

After the application was added, deployment assignments
were configured.

The application was assigned to the controlled Intune lab
environment.

The assignment targeted the appropriate test users or
managed endpoints rather than immediately deploying
software across an entire organization.

This demonstrated a controlled enterprise deployment
approach.

---

# Required Deployment

Mozilla Firefox was configured as a required application.

Conceptually, the deployment workflow was:

**Mozilla Firefox**

↓

**Microsoft Intune**

↓

**Required Assignment**

↓

**Targeted User / Device**

↓

**INTUNE-WIN-01**

↓

**Automatic Installation**

The endpoint was expected to receive and install the
application after processing its Intune management
policies.

---

# Group-Based Application Deployment

Applications can be assigned using Microsoft Entra groups.

Group-based deployment makes application administration
scalable.

Instead of individually configuring every endpoint,
administrators can:

1. Create an appropriate user or device group.
2. Add the required members.
3. Assign an application to the group.
4. Allow Intune to process the assignment.
5. Monitor deployment results.

The lab used controlled assignment targeting to demonstrate
this enterprise management model.

---

# Device Synchronization

After the application assignment was configured,
`INTUNE-WIN-01` was synchronized with Microsoft Intune.

Synchronization was available through:

**Intune → Devices → All devices → INTUNE-WIN-01 →
Sync**

Synchronization could also be initiated locally through:

**Windows Settings → Accounts → Access work or school →
Managed organization → Info → Sync**

Manual synchronization was useful during the lab because it
requested updated management information without waiting
for the normal Intune check-in cycle.

---

# Application Processing

After synchronization, the endpoint required time to
retrieve and process the application assignment.

Application deployment is not always instantaneous.

The overall process can involve:

1. Device check-in
2. Assignment evaluation
3. Application metadata retrieval
4. Download
5. Installation
6. Detection
7. Status reporting

This means a newly assigned application may not immediately
appear on the endpoint.

Understanding this delay is important when troubleshooting
Intune application deployments.

# Deployment Verification

After synchronization and policy processing, Mozilla
Firefox successfully appeared on `INTUNE-WIN-01`.

This provided endpoint-side evidence that the application
deployment completed.

The successful installation demonstrated communication
between:

- Microsoft Intune
- Microsoft Entra identity
- Application assignment
- Managed Windows endpoint

The result confirmed that Intune could centrally deploy
software to the Windows 11 virtual machine.

---

# Endpoint Verification

The application was verified directly on the Windows
endpoint.

Mozilla Firefox appeared as an installed Windows
application.

This endpoint-side verification was important because cloud
reporting can take additional time to update after an
installation occurs.

The actual endpoint state provided immediate evidence that
deployment had succeeded.

---

# Intune Application Monitoring

Microsoft Intune provides application deployment monitoring
so administrators can review installation results.

Application deployment states can include results such as:

- Installed
- Failed
- Pending
- Not installed
- Not applicable
- Unknown

These reports help administrators identify whether an
application deployment problem affects:

- One user
- One endpoint
- A group of devices
- The entire deployment

---

# Device Application Visibility

Application information can also be reviewed from the
managed device record.

Navigation:

**Devices → All devices → INTUNE-WIN-01**

Relevant application-related sections can include:

- Managed Apps
- Discovered apps
- Application information

This provides another method of investigating software
associated with a managed endpoint.

---

# Managed Applications

Managed application information helps administrators
determine whether software is associated with Intune
management.

This can be useful during support incidents involving:

- Required software missing
- Application installation failure
- Application assignment problems
- Incorrect software version
- Software removal
- User access problems

The managed-device record allows the technician to
investigate application information without physical access
to the computer.

---

# Discovered Applications

Intune can also provide visibility into applications
discovered on managed endpoints.

Discovered application information can assist with:

- Software inventory
- Asset management
- Troubleshooting
- Security reviews
- Application standardization
- Identifying unauthorized software

Application inventory therefore provides value beyond
software deployment alone.

---

# Application Deployment Delay

One of the practical lessons from the lab was that
application deployment can require time.

After the application was assigned, Firefox did not
necessarily appear immediately.

The troubleshooting process included:

- Confirming device enrollment
- Confirming assignment
- Synchronizing the endpoint
- Allowing policy processing time
- Checking the Windows endpoint
- Reviewing Intune information

Firefox subsequently appeared successfully on
`INTUNE-WIN-01`.

This represented a realistic Intune application-deployment
scenario.

---

# Cloud Reporting Delay

Intune portal reporting can lag behind the actual endpoint
state.

An application may already be installed even while the
portal continues to show:

- Pending
- No status
- Outdated deployment information

For this reason, application troubleshooting should compare
both:

**Intune portal state**

and

**Actual endpoint state**

This same principle was encountered throughout the lab with
compliance, security policies, and remote actions.

---

# Application Troubleshooting Workflow

A structured workflow can be used when an Intune
application does not install as expected.

## Step 1 - Verify Device Enrollment

Confirm the endpoint appears in:

**Intune → Devices → All devices**

For this lab:

`INTUNE-WIN-01`

was successfully enrolled and managed.

---

## Step 2 - Verify Device Check-In

Review the endpoint's most recent Intune check-in.

A device that has not recently communicated with Intune may
not have received the latest application assignment.

---

## Step 3 - Verify Application Assignment

Confirm that the application is assigned to the correct:

- User
- Device
- Microsoft Entra group

Incorrect targeting is a common reason an expected
application does not appear.

---

## Step 4 - Verify Assignment Intent

Confirm whether the application is configured as:

- Required
- Available
- Uninstall

If an administrator expects automatic installation, the
application generally needs an appropriate required
assignment.

---

## Step 5 - Verify User or Device Membership

If the deployment uses group-based targeting, verify that
the expected user or device belongs to the assigned group.

Group membership directly affects whether the assignment
applies.

---

## Step 6 - Synchronize the Endpoint

Initiate a manual Intune synchronization.

From Intune:

**Devices → All devices → INTUNE-WIN-01 → Sync**

Or locally:

**Settings → Accounts → Access work or school → Info →
Sync**

---

## Step 7 - Allow Processing Time

Allow Windows and Intune time to process the assignment.

Software deployment can require additional time for:

- Download
- Installation
- Detection
- Reporting

Repeatedly changing the configuration before processing
completes can make troubleshooting more difficult.

---

## Step 8 - Check the Endpoint

Determine whether the application actually installed.

The endpoint itself can provide more current information
than the Intune portal.

---

## Step 9 - Review Deployment Status

Return to Intune and review the application's installation
status.

Look for:

- Success
- Failure
- Pending
- Not applicable

---

## Step 10 - Investigate Errors

If the deployment failed, investigate:

- Installation requirements
- Detection rules
- Application architecture
- Operating-system requirements
- User context
- Device context
- Network connectivity
- Existing software
- Conflicting applications

This creates a repeatable troubleshooting process for
software-deployment incidents.

---

# Example Help Desk Scenario

## Scenario

A user contacts the help desk because Mozilla Firefox is
required for work but is missing from their managed Windows
computer.

## Investigation

The technician:

1. Confirms the user's device name.
2. Locates the device in Microsoft Intune.
3. Confirms that the endpoint is enrolled.
4. Reviews the last check-in.
5. Locates the Firefox application.
6. Reviews the application assignment.
7. Confirms that the user or device is targeted.
8. Initiates an Intune synchronization.
9. Allows the endpoint to process the application.
10. Checks the Windows endpoint again.

## Result

Mozilla Firefox successfully appears on the endpoint.

The technician documents the deployment and closes the
incident.

This demonstrates a realistic enterprise
application-support workflow.

---

# Application Assignment Troubleshooting

If an application is correctly configured but does not
reach a particular endpoint, assignment should be
investigated carefully.

Questions to review include:

- Is the correct group targeted?
- Is the user a member of that group?
- Is the device a member of that group?
- Is the application required or only available?
- Are there assignment exclusions?
- Has the device recently synchronized?
- Is the endpoint supported by the application?
- Is another assignment creating a conflict?

This helps separate deployment problems from assignment
problems.

---

# User vs Device Targeting

Intune applications can be targeted according to user or
device context.

Understanding the distinction is important.

## User Targeting

The assignment follows the targeted user.

This can be useful when a specific user requires an
application across managed devices.

## Device Targeting

The assignment follows the managed endpoint.

This can be useful when software must exist on a particular
class of corporate devices regardless of which user signs
in.

Choosing the appropriate targeting strategy helps produce
predictable application deployments.

---

# Required vs Available Troubleshooting

A common support question is why an application did not
automatically install.

If the application was assigned as:

**Available**

the user may need to initiate installation.

If the application was assigned as:

**Required**

Intune attempts to install it automatically according to
the deployment configuration.

Understanding assignment intent prevents unnecessary
troubleshooting.

# Enterprise Application Lifecycle

Microsoft Intune can support the application lifecycle from
deployment through removal.

The lifecycle can be represented as:

**Application Added**

↓

**Application Configured**

↓

**Requirements Defined**

↓

**Assignments Created**

↓

**Application Deployed**

↓

**Installation Monitored**

↓

**Application Updated or Maintained**

↓

**Application Removed When No Longer Required**

This provides centralized control over enterprise software.

---

# Application Management and Security

Centralized application management also contributes to
endpoint security.

Organizations can use managed deployment to:

- Standardize approved software
- Reduce unauthorized installations
- Deploy security tools
- Remove unsupported software
- Respond to vulnerable applications
- Maintain application inventories

This connects software management with the broader
endpoint-management strategy.

---

# Relationship to Device Management

Application deployment depends on successful endpoint
management.

The lab workflow included:

**Microsoft Entra Join**

↓

**Microsoft Intune Enrollment**

↓

**Device Management**

↓

**Application Assignment**

↓

**Device Synchronization**

↓

**Software Installation**

Without successful enrollment and management communication,
Intune cannot reliably deliver applications to the
endpoint.

---

# Relationship to Compliance

Application deployment and compliance serve different
purposes.

Application management determines which software should be
deployed or available.

Compliance determines whether the endpoint satisfies
organizational security requirements.

Both can contribute to the overall management state of an
enterprise endpoint.

For `INTUNE-WIN-01`, the final environment included:

- Intune enrollment
- Security policies
- BitLocker encryption
- Compliance evaluation
- Application deployment
- Conditional Access integration

---

# Enterprise Application Management Model

The completed application-management architecture can be
represented as:

**Microsoft Entra ID**

↓

**Microsoft Intune**

↓

**Application Management**

↓

**Application Assignment**

↓

**INTUNE-WIN-01**

↓

**Application Installation**

↓

**Deployment Monitoring**

↓

**Help Desk / Administrator Verification**

This demonstrates centralized software management for a
cloud-managed Windows endpoint.

---

# Administrative Best Practices

Several enterprise application-management practices were
demonstrated.

## Use Controlled Deployment Groups

New applications should be tested with controlled users or
devices before broad deployment.

## Verify Assignment Intent

Confirm whether the software should be required, available,
or removed.

## Validate Device Requirements

Ensure the endpoint meets application requirements before
troubleshooting the deployment itself.

## Synchronize During Testing

Manual synchronization can accelerate assignment retrieval
during lab testing and troubleshooting.

## Allow Processing Time

Intune application deployments are not always immediate.

## Monitor Deployment Results

Administrators should review application status after
assignment.

## Verify Locally

Confirm the actual application state on the endpoint.

## Document Failures

Record deployment errors and troubleshooting actions for
future support cases.

---

# Help Desk Relevance

Application deployment is directly relevant to enterprise
IT support.

Common application-management incidents include:

- Required application missing
- Application installation failed
- Application stuck pending
- Wrong application assigned
- Application assigned to wrong user
- Application assigned to wrong device
- User cannot find available software
- Software needs to be removed
- Application version outdated
- Device has not received the assignment

Microsoft Intune gives support technicians centralized
visibility into these issues.

---

# Example Ticket Documentation

A help desk ticket for an Intune application deployment
issue could include:

**Issue:** Required Firefox application missing

**Device:** `INTUNE-WIN-01`

**Management Platform:** Microsoft Intune

**Investigation:**

- Confirmed device enrollment
- Confirmed application assignment
- Verified target group
- Reviewed device check-in
- Initiated Intune synchronization
- Allowed deployment processing
- Verified endpoint installation

**Resolution:**

Mozilla Firefox successfully installed on the managed
endpoint after Intune synchronization and application
processing.

**Status:** Resolved

This provides clear technical documentation of the support
workflow.

---

# Portfolio Evidence

Supporting screenshots for this section should be stored
in:

`Screenshots/13-Application-Management/`

Useful evidence includes:

- Mozilla Firefox application in Intune
- Application properties
- Application assignment
- Required deployment configuration
- Installation status
- Device application status
- Intune synchronization
- Firefox installed on `INTUNE-WIN-01`

Screenshots should only represent actions and
configurations actually performed during the lab.

---

# Recommended Screenshot Sequence

A clean portfolio screenshot sequence could include:

**01-Mozilla-Firefox-Intune-App.png**

Shows the Firefox application inside Microsoft Intune.

**02-Firefox-Required-Assignment.png**

Shows the application assignment used for deployment.

**03-Firefox-Deployment-Status.png**

Shows Intune deployment or installation status.

**04-Firefox-Installed-INTUNE-WIN-01.png**

Shows Mozilla Firefox successfully installed on the Windows
endpoint.

This creates a clear visual story:

**Application → Assignment → Deployment → Verification**

---

# Skills Demonstrated

This portion of the lab demonstrates practical experience
with:

- Microsoft Intune
- Microsoft Intune Apps
- Windows application management
- Application deployment
- Required applications
- Application assignments
- Microsoft Entra groups
- User targeting
- Device targeting
- Managed applications
- Application inventory
- Device synchronization
- Deployment monitoring
- Endpoint verification
- Application troubleshooting
- Help desk software support
- Enterprise software lifecycle management

---

# Outcome

Mozilla Firefox was successfully deployed to the managed
Windows endpoint `INTUNE-WIN-01` through Microsoft Intune.

The completed workflow demonstrated:

- Centralized application administration
- Application configuration
- Controlled assignment
- Required software deployment
- Intune synchronization
- Endpoint application processing
- Successful Windows installation
- Deployment verification
- Application troubleshooting methodology

The successful deployment demonstrated that `INTUNE-WIN-01`
could receive centrally managed applications in addition to
configuration, security, compliance, and remote-management
policies.

This section adds enterprise application deployment and
software-support experience to the Microsoft Intune
Endpoint Management Lab.
