# 08 - Device Management

## Overview

This section documents device administration and lifecycle
management performed using Microsoft Intune.

The purpose of this portion of the lab was to demonstrate
how an IT administrator can centrally view, manage,
synchronize, monitor, and troubleshoot an enrolled Windows
endpoint.

The primary Windows test endpoint used throughout the lab
was:

- Device Name: INTUNE-WIN-01
- Platform: Windows 11
- Environment: VirtualBox virtual machine
- Management Platform: Microsoft Intune
- Identity Platform: Microsoft Entra ID
- Ownership: Corporate
- Microsoft Entra Join State: Joined
- Compliance State: Compliant

---

## Objectives

The objectives of this section were to:

- Verify the enrolled Windows device in Microsoft Intune
- Review device properties and management information
- Confirm Microsoft Entra ID device registration
- Verify the endpoint's MDM management connection
- Review hardware and operating system information
- Review device compliance
- Review configuration and application information
- Perform manual Intune synchronization
- Validate communication between Intune and the endpoint
- Explore administrative device actions
- Demonstrate centralized endpoint management

---

## Managed Device Overview

The enrolled Windows endpoint was accessed through:

Microsoft Intune Admin Center

Devices > All devices > INTUNE-WIN-01

The device overview provided a centralized administrative
view of the endpoint.

The device record displayed information including:

- Device name
- Primary user
- Enrolled by
- Ownership
- Compliance status
- Operating system
- Device model
- Device manufacturer
- Serial number
- Management name
- Last check-in time

The device appeared successfully in Intune as a
corporate-managed Windows endpoint.

During the lab, the device overview showed:

- Device Name: INTUNE-WIN-01
- Ownership: Corporate
- Compliance: Compliant
- Operating System: Windows
- Device Model: VirtualBox
- Primary User: Assigned
- Enrollment: Successful

---

## Microsoft Entra Device Identity

The Windows endpoint was joined to Microsoft Entra ID and
enrolled into Microsoft Intune.

Device registration was verified locally from Windows
PowerShell using:

```powershell
dsregcmd /status
These results confirmed that the endpoint successfully
established a Microsoft Entra device identity.

The results also demonstrated that the device was cloud
joined rather than joined to a traditional on-premises
Active Directory domain.

MDM Enrollment Verification

The dsregcmd /status results also displayed Microsoft
device-management information.

The tenant information contained an MDM enrollment URL
associated with Microsoft Intune.

This provided additional evidence that the endpoint was
configured for cloud-based mobile device management.

The endpoint's Windows Settings interface also displayed an
organizational management connection.

Navigation:

Settings > Accounts > Access work or school

The device displayed its organizational management
relationship and provided access to synchronization and
diagnostic options.

Windows Management Connection

The management connection was reviewed directly from the
Windows endpoint.

Navigation:

Settings > Accounts > Access work or school > Managed by
organization

The management interface displayed information including:

Management server address
Device synchronization status
Managed application information
Advanced diagnostic reporting

This demonstrated that Windows recognized the endpoint as
an organization-managed device.

Device Synchronization

Microsoft Intune devices periodically communicate with the
management service to retrieve updated policies,
application assignments, and administrative commands.

A manual synchronization was initiated from the Intune
Admin Center.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Sync

Intune successfully accepted the request and displayed:

Sync initiated

A manual synchronization can help accelerate the delivery
of:

Configuration profiles
Compliance policies
Application assignments
Security policies
Administrative commands
Updated management settings

This is particularly useful during deployment testing and
troubleshooting.

Local Synchronization

Synchronization can also be requested directly from the
Windows endpoint.

Navigation:

Settings > Accounts > Access work or school > Managed by
organization > Info > Sync

During the lab, the Windows management interface displayed
the synchronization process.

This provides both administrators and support technicians
with a method of requesting an updated Intune check-in from
the endpoint itself.

Device Compliance

The Intune device overview reported the endpoint as:

Compliant

Compliance information can be reviewed through:

Devices > All devices > INTUNE-WIN-01 > Device compliance

A compliant state indicates that the device currently
satisfies the applicable Intune compliance requirements.

Device compliance becomes especially important when
integrated with Microsoft Entra Conditional Access.

For example, access to organizational resources can be
restricted unless a device is marked compliant.

### Block 2 of 3

```markdown
## Device Configuration

Configuration information can be reviewed directly from the
managed device record.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Device
configuration

Configuration profiles allow administrators to centrally
apply standardized Windows settings.

Examples of settings that can be managed include:

- Device restrictions
- Password requirements
- Security settings
- Microsoft Defender settings
- Browser configuration
- Administrative templates
- Windows configuration
- User experience settings

Centralized configuration reduces the need to manually
configure individual corporate endpoints.

---

## Hardware Information

Microsoft Intune provides hardware information for enrolled
endpoints.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Hardware

Hardware inventory can provide information such as:

- Manufacturer
- Model
- Serial number
- Processor information
- Memory
- Storage
- Operating system information
- Device identifiers
- Network information

This information is valuable for remote IT support because
technicians can investigate endpoint characteristics
without physical access to the computer.

---

## Device Inventory

The Device inventory section provides additional
information collected from the managed endpoint.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Device inventory

Inventory information can assist with:

- Asset management
- Endpoint troubleshooting
- Configuration validation
- Hardware visibility
- Software visibility
- Device administration

This demonstrates how Intune can function as both a
management and endpoint visibility platform.

---

## Application Visibility

Application information can also be reviewed from the
managed device record.

Relevant sections include:

- All apps
- Discovered apps
- Managed Apps

These views help administrators determine which
applications are detected or managed on a particular
endpoint.

During this lab, application management was demonstrated by
deploying Mozilla Firefox through Microsoft Intune.

This provided practical experience with the relationship
between:

- Application assignment
- Managed devices
- Intune synchronization
- Application installation
- Deployment monitoring

---

## Managed Application Deployment

Mozilla Firefox was deployed through Intune as a required
application.

The application was assigned to managed devices and the
Intune test-user group.

After synchronization and policy processing, Firefox
appeared successfully on INTUNE-WIN-01.

This demonstrated that the enrolled endpoint could receive
centrally deployed software from Microsoft Intune.

Application deployment is documented in greater detail in:

`Documentation/13-Application-Management.md`

---

## Device Query

The managed device interface also provided access to Device
query functionality.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Device query

Device query capabilities can provide administrators with
additional information about an endpoint and assist with
troubleshooting.

This demonstrates the level of visibility available to
enterprise endpoint administrators without requiring
physical access to a device.

---

## Group Membership

The Intune device record provides access to group
membership information.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Group membership

Groups play an important role in Intune administration
because policies, applications, compliance requirements,
and security settings can be assigned to collections of
users or devices.

Using groups makes management scalable.

Instead of configuring each endpoint individually, an
administrator can:

1. Create a device or user group.
2. Add appropriate members.
3. Assign a policy or application to the group.
4. Allow Intune to distribute the configuration.
5. Monitor deployment results.

---

## Administrative Device Actions

The INTUNE-WIN-01 device record exposed several remote
administrative actions.

Available actions included:

- Sync
- Restart
- Collect diagnostics
- Retire
- Wipe
- Delete
- Fresh Start

These actions allow administrators to remotely manage
corporate endpoints from the Intune Admin Center.

Destructive actions such as Wipe, Retire, and Delete were
not performed unnecessarily against the working lab
endpoint.

---

## Remote Restart

A remote restart was initiated against INTUNE-WIN-01 from
the Microsoft Intune Admin Center.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Restart

A confirmation prompt warned that users might lose unsaved
work.

After confirming the action, Intune displayed:

`Restart initiated`

The Windows virtual machine subsequently processed the
remote management command and returned to Windows.

This demonstrated Intune's ability to remotely issue
administrative commands to a managed endpoint.

---

## Diagnostic Collection

The Collect diagnostics action was also initiated against
the test endpoint.

Navigation:

Devices > All devices > INTUNE-WIN-01 > Collect diagnostics

Intune displayed:

`Collect diagnostics initiated`

The device action status subsequently showed the diagnostic
collection request as pending while it was being processed.

Diagnostic collection is useful when an administrator needs
additional endpoint information to investigate a support or
management problem.

---

## Device Action Status

Remote management actions can be tracked from the device
record.

The device overview displayed a Device actions status
section.

This provides administrators with visibility into the
processing state of remote commands.

For example, the lab displayed the diagnostic collection
action with a pending status after the command was
submitted.

Monitoring command status is important because successfully
submitting an administrative command does not always mean
the endpoint has already completed it.

---

## Remote Management Benefits

Remote device management provides several operational
advantages.

Administrators can:

- Troubleshoot devices remotely
- Force policy synchronization
- Review device state
- Inspect hardware information
- Review application information
- Collect diagnostics
- Restart endpoints
- Manage the endpoint lifecycle

This reduces the need for technicians to physically
interact with every managed device.
## Device Lifecycle Management

Microsoft Intune supports devices throughout their
administrative lifecycle.

### 1. Enrollment

A new corporate or user endpoint is registered and enrolled
into Intune.

### 2. Configuration

Configuration profiles, security settings, applications,
and compliance requirements are assigned.

### 3. Monitoring

Administrators monitor:

- Device health
- Compliance
- Configuration
- Applications
- Security state
- Check-in activity

### 4. Support

Administrators can perform troubleshooting and support
actions such as:

- Synchronization
- Application review
- Remote restart
- Diagnostic collection

### 5. Retirement

Management can be removed when a device should no longer be
associated with the organization.

### 6. Wipe or Reset

A device can be reset when required by organizational
security or lifecycle procedures.

---

## Retire vs Wipe

Understanding destructive device actions is important for
endpoint administrators.

### Retire

Retire is generally used when an organization wants to
remove corporate management and organizational data from a
device while preserving appropriate personal information.

### Wipe

Wipe is a more destructive action intended to reset the
endpoint.

Because these actions can remove data or management
configuration, they should only be performed after
validating:

- The correct device
- The correct user
- Organizational authorization
- Data backup requirements
- Business impact

Neither action was required for the functioning
INTUNE-WIN-01 test endpoint during this portion of the lab.

---

## Help Desk Relevance

Device management through Microsoft Intune is directly
applicable to enterprise IT support.

A help desk or endpoint administrator may use these
capabilities when handling incidents such as:

- Device not receiving policies
- Application not installing
- Device showing noncompliant
- Endpoint not checking in
- Incorrect configuration
- Missing managed application
- Windows security configuration issue
- User unable to access corporate resources
- Lost corporate endpoint
- Reassigned employee computer

Intune allows many of these issues to be investigated
remotely.

---

## Example Troubleshooting Workflow

A typical Intune device troubleshooting workflow can
include:

1. Locate the affected device in Intune.
2. Confirm the device name.
3. Verify the primary user.
4. Review the enrollment information.
5. Check the last check-in time.
6. Verify compliance state.
7. Review assigned configuration profiles.
8. Review managed and discovered applications.
9. Review relevant security policies.
10. Initiate a manual synchronization.
11. Allow the endpoint to process the request.
12. Recheck deployment or configuration status.
13. Collect diagnostics if additional investigation is
required.
14. Document the resolution.

This creates a repeatable troubleshooting process for
managed endpoints.

---

## Troubleshooting Scenario

### Scenario

A required application was assigned through Intune but
initially did not appear on the Windows endpoint.

### Investigation

The administrator:

1. Confirmed INTUNE-WIN-01 was enrolled.
2. Verified the endpoint appeared in Intune.
3. Confirmed the device was compliant.
4. Reviewed application assignment.
5. Initiated Intune synchronization.
6. Verified the Windows management connection.
7. Allowed additional time for policy processing.
8. Checked the endpoint again.

### Result

Mozilla Firefox successfully appeared on INTUNE-WIN-01.

This demonstrated that application deployment can require
synchronization and processing time before installation is
visible on the endpoint.

---

## Post-Restart Observation

Following remote management testing, Windows returned to
the desktop.

A temporary Explorer.exe message was observed stating:

`The group or resource is not in the correct state to
perform the requested operation.`

The endpoint itself remained operational.

This provided an additional troubleshooting example showing
why administrators should verify the endpoint state after
performing remote administrative actions rather than
assuming that completion of a remote command means every
Windows component has immediately returned to normal
operation.

The event can also be documented as troubleshooting
evidence in:

`Documentation/16-Troubleshooting.md`

---

## Enterprise Management Model

The lab demonstrates the following cloud endpoint
management architecture:

```text
Microsoft Entra ID
        |
        v
Microsoft Intune
        |
        +----------------------+
        |                      |
        v                      v
Device Policies         Application Assignments
        |                      |
        +----------+-----------+
                   |
                   v
             INTUNE-WIN-01
                   |
                   v
        Compliance + Reporting
                   |
                   v
          Administrative Actions
This model allows an organization to manage Windows
endpoints from a centralized cloud platform.

Skills Demonstrated

This portion of the lab demonstrates experience with:

Microsoft Intune
Microsoft Entra ID
Windows 11 endpoint administration
Microsoft Entra device join
MDM enrollment
Device inventory
Hardware inventory
Device synchronization
Device compliance monitoring
Application monitoring
Group-based administration
Remote endpoint administration
Remote restart
Diagnostic collection
Device lifecycle management
Cloud endpoint troubleshooting
Enterprise IT support
Screenshots

Supporting evidence for this section is stored in:

Screenshots/08-Device-Management/

Screenshots can demonstrate:

INTUNE-WIN-01 device overview
Corporate ownership
Compliant device state
Microsoft Entra device identity
Windows management connection
Device synchronization
Hardware or inventory information
Managed applications
Remote administrative actions
Device action status

Only screenshots representing actions actually performed
during the lab should be included as evidence.

Result

INTUNE-WIN-01 was successfully administered as a Microsoft
Intune-managed Windows endpoint.

The device:

Established a Microsoft Entra device identity
Enrolled into Microsoft Intune
Appeared as a corporate-managed endpoint
Reported a compliant state
Communicated with the Intune management service
Received centralized application management
Supported manual synchronization
Supported remote diagnostic collection
Supported remote restart commands
Provided centralized inventory and management information

This portion of the lab demonstrates practical experience
with the device-management workflows used by endpoint
administrators and enterprise IT support technicians in a
Microsoft cloud environment.
