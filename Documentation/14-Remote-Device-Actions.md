# Remote Device Actions with Microsoft Intune

## Overview

This section demonstrates remote administration and
troubleshooting of a Microsoft Intune-managed Windows
endpoint.

The Windows 11 virtual machine `INTUNE-WIN-01` was enrolled
into Microsoft Intune and used to test administrative
device actions from the Microsoft Intune admin center.

Remote actions performed during this lab included:

- Reviewing managed device information
- Verifying device compliance
- Initiating a remote device synchronization
- Initiating diagnostic collection
- Initiating a remote restart
- Monitoring device action status

These tasks simulate common endpoint administration and IT
support responsibilities in a Microsoft cloud-managed
environment.

---

## Lab Environment

### Managed Endpoint

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Virtualization Platform:** VirtualBox

**Device Ownership:** Corporate

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

The endpoint was enrolled into Microsoft Intune and
appeared in the Intune admin center as a managed corporate
Windows device.

---

# 1. Managed Device Overview

I navigated to:

**Microsoft Intune Admin Center → Devices → All devices
→ INTUNE-WIN-01**

The device overview displayed information including:

- Device name
- Primary user
- Enrolled user
- Device ownership
- Compliance status
- Operating system
- Device model
- Device manufacturer
- Serial number
- Last check-in time
- Management name

The device showed:

**Ownership:** Corporate

**Compliance:** Compliant

**Operating System:** Windows

**Device Model:** VirtualBox

This confirmed that the Windows virtual machine was
successfully enrolled, communicating with Intune, and being
evaluated against configured compliance requirements.

### Screenshot

![Managed Device
Overview](../Screenshots/14-Remote-Device-Actions/01-Managed-Device-Overview.png)

---

# 2. Remote Device Synchronization

Microsoft Intune administrators can remotely request that
managed devices synchronize with the Intune service.

From the `INTUNE-WIN-01` device page, I selected:

**Sync**

The Intune admin center displayed:

> Sync initiated

This confirmed that the remote synchronization request was
successfully submitted.

A device synchronization can be useful after:

- Assigning an application
- Changing a compliance policy
- Deploying a configuration profile
- Modifying endpoint security settings
- Troubleshooting delayed policy deployment
- Updating device assignments

Rather than waiting for the device's normal management
check-in cycle, an administrator can initiate
synchronization to request another management check-in.

### Screenshot

![Remote Sync
Initiated](../Screenshots/14-Remote-Device-Actions/02-Remote-Sync-Initiated.png)

---

# 3. Remote Diagnostic Collection

Intune provides administrators with the ability to remotely
initiate diagnostic collection from supported managed
Windows devices.

From the `INTUNE-WIN-01` device page, I selected:

**Collect diagnostics**

The Intune admin center displayed:

> Collect diagnostics initiated

This confirmed that the diagnostic collection request had
been submitted.

After initiating the request, the Intune device action
status displayed the diagnostic collection action as:

**Pending**

This demonstrated how an administrator can initiate a
troubleshooting operation and monitor its processing state.

Diagnostic information can assist IT administrators when
investigating endpoint management or configuration
problems.

Examples of scenarios where diagnostic collection may be
useful include:

- Policy deployment problems
- Device configuration issues
- Enrollment troubleshooting
- Application deployment issues
- Endpoint management failures
- Device communication problems

### Screenshot

![Collect Diagnostics
Initiated](../Screenshots/14-Remote-Device-Actions/03-Collect-Diagnostics-Initiated.png)

---

# 4. Remote Device Restart

Microsoft Intune also provides administrators with remote
device-control capabilities.

To test remote administration, I selected:

**Restart**

for the managed Windows endpoint.

Before executing the action, Intune displayed a
confirmation warning explaining that users would not
automatically be notified of the restart and could lose
unsaved work.

After confirming the action, the Intune admin center
displayed:

> Restart initiated

This confirmed that Intune successfully accepted the remote
restart request for `INTUNE-WIN-01`.

### Enterprise Use Case

Remote restart functionality can be useful when:

- A configuration requires a reboot
- Security updates require restart
- Troubleshooting an unresponsive endpoint
- Completing software installation
- Applying system-level configuration changes
- Supporting remote employees

Administrators should use restart operations carefully
because active users may have unsaved work.

### Screenshot

![Remote Restart
Initiated](../Screenshots/14-Remote-Device-Actions/04-Remote-Restart-Initiated.png)

---

# Device Action Monitoring

The Intune device overview provides a **Device actions
status** section.

This allows administrators to monitor remote operations
submitted against an endpoint.

During this lab, the diagnostic collection operation
appeared with a status of:

**Pending**

This illustrates an important aspect of cloud endpoint
administration: submitting an action and the endpoint
completing that action are separate stages.

The endpoint must communicate with the Intune service
before some management actions can be processed.

---

# Remote Actions Available in Intune

The managed device interface also exposed additional
administrative actions including:

- Retire
- Wipe
- Delete
- Remote lock
- Reset passcode
- Fresh Start

These actions were reviewed but were not executed because
several can remove organizational data, reset the endpoint,
remove management, or otherwise disrupt the lab
environment.

This reflects an important endpoint-administration
principle:

> Destructive remote actions should only be performed when
the administrator understands the impact and has verified
that the correct endpoint is being targeted.

---

# Actions Intentionally Not Executed

## Retire

The **Retire** action can be used when an organization
wants to remove managed organizational data and management
settings from a device without performing a complete
factory reset.

This was not required for the lab.

---

## Wipe

The **Wipe** action can reset a managed device and remove
data depending on the selected options.

Because `INTUNE-WIN-01` is the primary managed endpoint
used throughout this lab, executing a wipe would
unnecessarily destroy the configured test environment.

The action was therefore intentionally not performed.

---

## Delete

Deleting the device record could remove the endpoint from
the Intune administrative inventory.

This action was not required because the device remained
actively used for testing.

---

## Fresh Start

Windows Fresh Start can be used for device reprovisioning
scenarios.

Because the purpose of this section was to demonstrate
routine remote administration rather than device
reprovisioning, Fresh Start was not executed.

---

# Security and Administrative Considerations

Remote endpoint-management capabilities provide
administrators with significant control over organizational
devices.

These permissions should therefore be limited to authorized
administrative personnel.

Important considerations include:

- Verify the target device before issuing remote commands
- Confirm the correct user and device relationship
- Review the potential impact of destructive actions
- Avoid unnecessary wipe or retirement operations
- Protect privileged Intune administrator accounts
- Use role-based access control where appropriate
- Review administrative and device-action activity
- Document significant endpoint-management operations

Remote administration provides substantial operational
benefits, but improper use can disrupt users or remove
organizational data.

---

# Troubleshooting Observation

During testing, some Intune actions did not immediately
appear on the endpoint.

This demonstrated the asynchronous nature of cloud-based
endpoint management.

A successful message such as:

> Restart initiated

indicates that the Intune service accepted the
administrator's request.

It does not necessarily mean the endpoint completed the
action at that exact moment.

The managed device must communicate with Microsoft Intune
and receive the command before execution can occur.

This distinction is useful when troubleshooting remote
management operations.

---

# Skills Demonstrated

This section demonstrates practical experience with:

- Microsoft Intune administration
- Windows endpoint management
- Microsoft Entra ID-integrated device management
- Managed device inventory
- Device compliance verification
- Remote endpoint synchronization
- Remote diagnostic collection
- Remote device restart
- Device action monitoring
- Endpoint troubleshooting
- Administrative risk awareness
- Cloud-based endpoint support

---

# Help Desk / IT Support Relevance

These Intune capabilities are directly applicable to
enterprise IT support environments.

A help desk or endpoint support technician may use Intune
to:

1. Locate a user's managed endpoint.
2. Verify enrollment and management status.
3. Check device compliance.
4. Review the last device check-in.
5. Synchronize the endpoint.
6. Investigate application or policy deployment.
7. Collect diagnostic information.
8. Restart an endpoint when appropriate.
9. Monitor the status of administrative actions.
10. Escalate persistent endpoint-management problems.

This allows many endpoint-support tasks to be performed
remotely without requiring physical access to the user's
computer.

---

# Outcome

Successfully demonstrated remote administration of a
Microsoft Intune-managed Windows 11 endpoint.

The lab endpoint was:

- Enrolled in Microsoft Intune
- Recognized as a corporate device
- Reporting a compliant state
- Available for remote administration
- Successfully targeted with a remote synchronization
request
- Successfully targeted with diagnostic collection
- Successfully targeted with a remote restart request

The exercise provided hands-on experience with cloud-based
Windows endpoint administration and troubleshooting using
Microsoft Intune.
