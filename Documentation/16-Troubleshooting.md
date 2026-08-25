# 16 - Troubleshooting

## Overview

This section documents troubleshooting performed during the
Microsoft Intune Endpoint Management Lab.

During endpoint administration, several issues were
observed involving remote actions, Microsoft Intune
reporting, Windows behavior after a remote restart request,
MDM enrollment information, and device-management event
logs.

Rather than removing these issues from the lab, they were
investigated and documented as realistic endpoint-support
scenarios.

The troubleshooting workflow demonstrated in this section
was:

**Identify Issue → Verify Device State → Check Intune →
Inspect Local MDM Components → Review Logs → Validate
Enrollment → Document Findings**

---

## Managed Endpoint

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

**Virtualization Platform:** VirtualBox

**Ownership:** Corporate

**Microsoft Entra Join State:** Joined

**Overall Intune Compliance State:** Compliant

---

## Objectives

The objectives of this section were to:

- Investigate unexpected endpoint behavior
- Troubleshoot pending Intune remote actions
- Review MDM scheduled tasks
- Review Windows MDM event logs
- Identify MDM-related errors
- Verify Microsoft Entra join status
- Verify the Intune Management Extension service
- Inspect Windows MDM enrollment registry information
- Verify endpoint operating-system information
- Investigate Intune reports returning no data
- Document unresolved and transient management conditions
accurately
- Demonstrate a structured endpoint troubleshooting
methodology

---

# Troubleshooting Scenario

During testing of Microsoft Intune remote-management
functionality, a remote restart action was initiated
against `INTUNE-WIN-01`.

The Intune Admin Center accepted the restart request, but
the action remained displayed as:

**Restart pending**

The endpoint did not immediately demonstrate the expected
restart behavior.

After subsequent endpoint activity, Windows also displayed
an Explorer-related error following the restart testing.

These conditions created an opportunity to troubleshoot the
endpoint-management path rather than assuming that the
remote action had completed successfully.

---

# Initial Troubleshooting Workflow

The investigation was performed across both the Microsoft
Intune Admin Center and the local Windows endpoint.

The troubleshooting process included:

1. Reviewing the Windows endpoint after restart testing
2. Checking remote action status in Intune
3. Inspecting Enterprise MDM scheduled tasks
4. Reviewing Device Management event logs
5. Reviewing MDM error events
6. Verifying Microsoft Entra device registration
7. Checking the Intune Management Extension service
8. Inspecting MDM enrollment registry entries
9. Verifying Windows device information
10. Reviewing Intune configuration reporting

This provided visibility into several different layers of
the endpoint-management process.

---

# Post-Restart Windows Explorer Error

After remote restart testing, an unexpected Windows
Explorer-related error was observed on `INTUNE-WIN-01`.

This behavior was documented as part of the troubleshooting
process.

The error did not automatically prove that Microsoft Intune
caused the Windows issue.

Instead, it represented an endpoint symptom that appeared
during the same troubleshooting period.

This distinction is important in enterprise
troubleshooting.

Administrators should avoid assuming causation simply
because two events occur near the same time.

The correct approach is to:

- Record the symptom
- Record the time
- Review management activity
- Review Windows logs
- Check device health
- Correlate available evidence

Screenshot:

`Screenshots/16-Troubleshooting/01-Post-Restart-Explorer-Error.png`

---

# Remote Actions Remaining Pending

The managed device overview was reviewed in Microsoft
Intune.

Navigation:

**Devices → All devices → INTUNE-WIN-01**

The Device actions status section showed remote actions
that remained pending.

Observed actions included:

**Restart:** Pending

**Collect diagnostics:** Pending

The portal also displayed:

**Restart pending...**

This demonstrated that an Intune action being successfully
submitted does not necessarily mean that the endpoint has
already completed the action.

Several components may exist between the administrator
submitting a command and the endpoint completing it.

A simplified remote-management workflow is:

**Administrator → Intune Service → MDM Communication →
Managed Endpoint → Windows Action → Status Reporting →
Intune Portal**

A delay or problem at any point in this process can affect
the final status displayed to the administrator.

Screenshot:

`Screenshots/16-Troubleshooting/02-Remote-Actions-Pending.png`

---

# MDM Scheduled Task Investigation

Windows creates Enterprise Management scheduled tasks as
part of MDM enrollment and device-management operations.

Administrator PowerShell was used to inspect these tasks.

The investigation identified multiple scheduled task paths
under:

`Microsoft\Windows\EnterpriseMgmt`

Multiple Enterprise Management enrollment identifiers were
visible.

Examples of tasks observed included:

- Win10 S Mode event listener created by enrollment client
- Wsc Startup event listener created by enrollment client
- Login Schedule created by enrollment client
- OS Edition Upgrade event listener created by enrollment
client
- Passport for Work alert created by enrollment client
- Policy Manager Login Refresh Schedule
- Provisioning initiated session
- PushLaunch
- PushRenewal
- Scheduled enrollment tasks

The tasks demonstrated that Windows contained active MDM
management infrastructure.

Some tasks displayed:

**State: Ready**

while others could display a different state depending on
their purpose.

The presence of multiple Enterprise Management task paths
became an important troubleshooting observation.

Screenshot:

`Screenshots/16-Troubleshooting/03-Duplicate-MDM-Enrollment-IDs.png`

---

# Why Multiple Enrollment IDs Matter

Multiple MDM enrollment identifiers can appear when a
Windows endpoint has undergone more than one enrollment or
management registration process.

Possible contributing conditions can include:

- Previous enrollment attempts
- Re-enrollment
- Device registration changes
- Enrollment artifacts remaining from previous management
sessions
- MDM provisioning activity

The presence of multiple IDs alone does not prove that the
endpoint is incorrectly enrolled.

However, it is valuable troubleshooting evidence when
investigating unusual synchronization, reporting, or
remote-action behavior.

For this reason, the enrollment identifiers were documented
rather than deleted during the lab.

Making destructive changes before understanding the current
management state could create additional problems.

---

# MDM Event Log Investigation

Windows Device Management event logs were reviewed using
PowerShell.

The Device Management Enterprise Diagnostics Provider
administrative log was queried.

This log provides information related to Windows MDM
operations.

The investigation identified several events with:

**LevelDisplayName: Error**

Event IDs observed included:

- 404
- 454

The events occurred during the same general management and
troubleshooting period.

Screenshot:

`Screenshots/16-Troubleshooting/04-MDM-Event-Log-Errors.png`

---

# MDM Event Log Summary

A broader event-log query was also performed to view recent
Device Management events.

The output included a mixture of:

- Error events
- Warning events
- Information events

Observed event IDs included:

- 404
- 454
- 813
- 2012
- 2750

This demonstrated why reviewing only one error message is
often insufficient during endpoint troubleshooting.

A broader timeline can help identify:

- Events immediately before a failure
- Events immediately after a failure
- Repeated errors
- Successful processing events
- Enrollment activity
- Policy-processing activity

The log summary was retained as evidence of the broader
investigation.

Screenshot:

`Screenshots/16-Troubleshooting/05-MDM-Event-Log-Summary.png`

---

# Microsoft Entra Device Join Verification

The next troubleshooting step was verifying the Windows
device's Microsoft Entra registration state.

Administrator PowerShell was used to run:

```powershell
dsregcmd /status
```

The Device State section showed:

```text
AzureAdJoined : YES
EnterpriseJoined : NO
DomainJoined : NO
Device Name : INTUNE-WIN-01
```

The Device Details section also displayed:

```text
DeviceAuthStatus : SUCCESS
```

This was an important troubleshooting result.

It demonstrated that despite the remote-action and
MDM-event issues being investigated, the endpoint still had
a valid Microsoft Entra device relationship.

The device was therefore not simply disconnected from
Microsoft Entra.

Screenshot:

`Screenshots/16-Troubleshooting/06-Entra-Device-Join-Status.png`

---

# MDM Service URLs

The `dsregcmd /status` output also exposed
device-management service information.

The output included MDM-related service URLs associated
with the Microsoft management environment.

This provided additional evidence that the endpoint
contained Microsoft Entra and MDM registration information.

The join verification helped narrow the investigation.

Instead of treating the issue as a complete
identity-registration failure, troubleshooting could focus
more specifically on:

- MDM processing
- Remote action delivery
- Enrollment artifacts
- Device-management event errors
- Reporting delays

---

# Intune Management Extension Verification

The Microsoft Intune Management Extension service was
checked locally.

PowerShell was used to inspect:

`IntuneManagementExtension`

The service returned:

**Display Name:** Microsoft Intune Management Extension

**Status:** Running

**Start Type:** Automatic

This was another important troubleshooting result.

The Intune Management Extension was installed and actively
running on the endpoint.

Therefore, the investigation could not simply conclude that
the management extension was missing or stopped.

Screenshot:

`Screenshots/16-Troubleshooting/07-Intune-Management-Extension-Service.png`

---

# Why Service Verification Matters

Service verification is a basic but important
troubleshooting technique.

When investigating a management problem, administrators
should determine whether the local components responsible
for management operations are actually available.

Possible service conditions include:

**Running**

The service is currently active.

**Stopped**

The service exists but is not currently running.

**Disabled**

The service cannot start automatically.

**Missing**

The expected management component may not be installed.

In this lab, the Microsoft Intune Management Extension was:

**Running / Automatic**

This ruled out a stopped Intune Management Extension
service as the immediate explanation for the observed
behavior.

---

# MDM Enrollment Registry Investigation

The Windows registry was inspected for MDM enrollment
information.

The investigation focused on:

`HKLM:\SOFTWARE\Microsoft\Enrollments`

PowerShell returned multiple enrollment-related registry
identifiers.

These GUID-based registry entries correspond to enrollment
and management information maintained by Windows.

The presence of numerous entries aligned with the earlier
observation of multiple Enterprise Management scheduled
task identifiers.

This provided a second source of evidence that the endpoint
contained multiple MDM enrollment-related artifacts.

Screenshot:

`Screenshots/16-Troubleshooting/08-MDM-Enrollment-Registry.png`

---

# Correlating Scheduled Tasks and Registry Data

One of the most useful troubleshooting lessons from this
investigation was the value of correlating multiple
sources.

The investigation found:

**Scheduled Tasks**

Multiple Enterprise Management enrollment paths.

**Registry**

Multiple enrollment-related GUID entries.

**Event Logs**

Repeated MDM-related errors and informational events.

**Microsoft Entra**

Device remained Azure AD joined.

**Device Authentication**

DeviceAuthStatus reported SUCCESS.

**Intune Management Extension**

Service remained running.

Together, these observations provided a more complete
picture than any individual result could provide.

---

# Windows Device Information Verification

Windows system information was also collected during
troubleshooting.

PowerShell was used to verify information including:

- Computer name
- Windows product name
- Windows version
- OS build number
- Architecture

The endpoint reported:

**Computer Name:** `INTUNE-WIN-01`

**Windows Product Name:** Windows 10 Enterprise Evaluation

**Windows Version:** 2009

**OS Build Number:** 26200

**Architecture:** 64-bit

Although the PowerShell product-name field displayed
`Windows 10 Enterprise Evaluation`, the endpoint was being
used as a Windows 11 Enterprise Evaluation system during
the lab.

This output was retained exactly as reported by Windows
rather than altering the evidence.

This is another important troubleshooting principle:

**Document what the system actually reports.**

Screenshot:

`Screenshots/16-Troubleshooting/09-Windows-Device-Information.png`

---

# Device Configuration Reporting Investigation

Microsoft Intune device configuration reporting was also
reviewed.

Navigation:

**Reports → Device management → Device configuration**

The generated report returned:

**0 items**

The individual endpoint's Device configuration interface
also returned no configuration-policy items.

This was documented as an observed reporting state rather
than represented as a successful configuration deployment.

Possible explanations for an empty report include:

- No applicable configuration profiles
- No configuration policy assigned
- Reporting data not yet available
- Reporting synchronization delay
- Policy applicability differences

The lab did not establish one specific root cause for the
empty configuration report.

Therefore, the result was documented without claiming a
cause that had not been verified.

Screenshot:

`Screenshots/16-Troubleshooting/10-Device-Configuration-Report-No-Items.png`

---

# Troubleshooting Methodology

The troubleshooting process used in this lab followed a
layered approach.

## Layer 1 - Observe the User or Endpoint Symptom

The first step was identifying what was actually happening.

Examples included:

- Restart action remaining pending
- Diagnostics collection remaining pending
- Windows Explorer error
- Configuration report containing no items

## Layer 2 - Review Intune

The next step was checking the cloud-management platform.

Information reviewed included:

- Device overview
- Compliance state
- Device actions
- Last check-in information
- Configuration reporting
- Managed applications
- Monitoring reports

## Layer 3 - Verify Identity State

Microsoft Entra device state was verified using:

```powershell
dsregcmd /status
```

This confirmed:

```text
AzureAdJoined : YES
DeviceAuthStatus : SUCCESS
```

## Layer 4 - Verify Management Components

The local Intune Management Extension was checked.

The service was:

```text
Running
Automatic
```

This demonstrated that the management extension itself was
active.

## Layer 5 - Inspect MDM Infrastructure

Enterprise Management scheduled tasks and enrollment
registry information were inspected.

This revealed multiple MDM enrollment-related identifiers.

## Layer 6 - Review Event Logs

Device Management Enterprise Diagnostics Provider logs were
reviewed.

This identified:

- Errors
- Warnings
- Information events
- Repeated MDM-related event IDs

## Layer 7 - Correlate Findings

The results were compared rather than interpreted
independently.

The endpoint simultaneously demonstrated:

- Valid Microsoft Entra join
- Successful device authentication
- Running Intune Management Extension
- Intune compliance
- Multiple MDM enrollment artifacts
- MDM event-log errors
- Pending remote actions
- Empty configuration reporting

This illustrates the complexity of real endpoint-management
troubleshooting.

---

# Root Cause Assessment

The troubleshooting evidence did not establish a single
definitive root cause for every observed issue.

The evidence confirmed that:

- The device remained Microsoft Entra joined
- Device authentication reported success
- The Intune Management Extension was running
- The endpoint remained visible in Microsoft Intune
- Intune reported the endpoint as compliant
- MDM scheduled tasks existed
- Multiple enrollment-related identifiers existed
- Device Management event logs contained errors
- Remote actions remained pending in Intune
- Configuration reporting returned no applicable items

Because multiple management components were operational, it
would be inaccurate to describe the endpoint as completely
disconnected from Intune.

The more accurate conclusion is that the endpoint
experienced management-processing and/or reporting issues
while the broader Microsoft Entra and Intune relationship
remained operational.

---

# Troubleshooting Without Destructive Changes

A major principle followed during this investigation was
avoiding unnecessary destructive troubleshooting.

Actions such as immediately:

- Deleting enrollment registry keys
- Removing MDM scheduled tasks
- Disconnecting the work account
- Retiring the device
- Deleting the Intune device
- Removing the Microsoft Entra device object

could have changed the management state and destroyed
useful evidence.

Instead, the environment was inspected first.

This reflects a safer enterprise troubleshooting approach:

**Observe → Collect Evidence → Validate → Correlate →
Remediate**

rather than:

**Observe → Delete/Rebuild**

---

# Help Desk Relevance

The troubleshooting techniques demonstrated in this section
are directly applicable to IT support roles.

An endpoint-support technician may encounter tickets such
as:

**"My company laptop is not receiving policies."**

Possible checks:

- Intune device status
- Last check-in
- Device configuration
- MDM event logs

**"IT restarted my computer remotely, but nothing
happened."**

Possible checks:

- Device action status
- Network connectivity
- MDM synchronization
- Device-management event logs

**"My managed application has not installed."**

Possible checks:

- Managed Apps
- Intune Management Extension
- Assignment status
- Intune logs

**"My company device says it is managed, but policies are
missing."**

Possible checks:

- `dsregcmd /status`
- MDM enrollment information
- Enterprise Management scheduled tasks
- Registry enrollment data
- Intune configuration reporting

---

# Escalation Documentation

If this issue occurred in a production environment and
required escalation, useful escalation information would
include:

- Device name
- User
- Operating system
- Intune compliance state
- Microsoft Entra join state
- Device authentication status
- Last Intune check-in
- Pending remote actions
- Intune Management Extension status
- Relevant MDM event IDs
- Approximate timestamps
- Enrollment identifiers
- Screenshots
- Actions already attempted

Providing this information would allow a higher-tier
technician or endpoint administrator to continue
troubleshooting without repeating the entire initial
investigation.

---

# Example Escalation Summary

An escalation summary based on this lab could read:

> `INTUNE-WIN-01` remains enrolled in Microsoft Intune and
Microsoft Entra joined. Intune reports the device as
compliant, and `dsregcmd /status` reports `AzureAdJoined :
YES` with `DeviceAuthStatus : SUCCESS`. The Microsoft
Intune Management Extension service is running
automatically. Remote Restart and Collect Diagnostics
actions remained pending in the Intune Admin Center.
Multiple Enterprise Management scheduled-task paths and
multiple enrollment registry identifiers were observed.
Device Management Enterprise Diagnostics Provider logs
contain repeated MDM errors including Event IDs 404 and
454. Device configuration reporting currently returns no
items. Additional investigation of MDM processing and
enrollment state may be required.

---

# Enterprise Troubleshooting Value

Enterprise endpoint troubleshooting often requires
administrators to work across several systems.

In this lab, troubleshooting involved:

**Microsoft Intune Admin Center**

for cloud-side device management and reporting.

**Microsoft Entra ID**

for device identity and registration.

**Windows PowerShell**

for local system investigation.

**Windows Scheduled Tasks**

for Enterprise Management activity.

**Windows Registry**

for MDM enrollment information.

**Windows Event Logs**

for Device Management diagnostic events.

This demonstrates why endpoint support requires both
cloud-administration and Windows troubleshooting skills.

---

# Skills Demonstrated

This section demonstrated practical experience with:

- Microsoft Intune troubleshooting
- Microsoft Entra device-state verification
- Windows MDM troubleshooting
- PowerShell diagnostics
- `dsregcmd`
- Windows service investigation
- Intune Management Extension
- Windows Event Logs
- Device Management Enterprise Diagnostics Provider
- Windows Task Scheduler
- Enterprise Management scheduled tasks
- Windows registry investigation
- MDM enrollment analysis
- Remote-action troubleshooting
- Intune reporting investigation
- Endpoint state verification
- Evidence collection
- Root-cause analysis
- Technical escalation documentation

---

# Screenshots

Evidence collected during this section:

1. `01-Post-Restart-Explorer-Error.png`
2. `02-Remote-Actions-Pending.png`
3. `03-Duplicate-MDM-Enrollment-IDs.png`
4. `04-MDM-Event-Log-Errors.png`
5. `05-MDM-Event-Log-Summary.png`
6. `06-Entra-Device-Join-Status.png`
7. `07-Intune-Management-Extension-Service.png`
8. `08-MDM-Enrollment-Registry.png`
9. `09-Windows-Device-Information.png`
10. `10-Device-Configuration-Report-No-Items.png`

---

# Key Takeaways

This troubleshooting exercise demonstrated that a managed
endpoint can remain enrolled, authenticated, and compliant
while individual management operations still experience
problems or reporting delays.

The investigation confirmed that:

- `INTUNE-WIN-01` remained visible in Microsoft Intune
- The endpoint remained Microsoft Entra joined
- Device authentication reported success
- The Microsoft Intune Management Extension was running
- Enterprise Management scheduled tasks existed
- Multiple MDM enrollment-related identifiers were present
- Device Management event logs contained errors
- Remote actions remained pending
- Configuration reporting returned no items
- Windows device information could be verified locally

Most importantly, the troubleshooting process demonstrated
the value of collecting evidence from multiple management
layers before attempting remediation.

Rather than treating every Intune problem as an enrollment
failure, administrators can systematically verify:

**Identity → Enrollment → Services → Scheduled Tasks →
Registry → Event Logs → Intune Reporting**

This completed the troubleshooting portion of the Microsoft
Intune Endpoint Management Lab.
