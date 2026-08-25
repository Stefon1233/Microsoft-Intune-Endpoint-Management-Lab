# 15 - Monitoring and Reports

## Overview

This section documents the monitoring and reporting
capabilities used within Microsoft Intune to review the
health, compliance, application inventory, and Windows
update status of the managed Windows endpoint
`INTUNE-WIN-01`.

The purpose of this portion of the lab was to demonstrate
how an IT administrator can use centralized Intune
reporting to verify device state, investigate endpoint
information, review application deployments, monitor
compliance, and evaluate Windows update status.

The monitoring workflow demonstrated in this lab was:

**Managed Device → Intune Check-In → Collect Endpoint
Data → Generate Reports → Review Status → Investigate
Findings**

---

## Managed Endpoint

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Management Platform:** Microsoft Intune

**Identity Platform:** Microsoft Entra ID

**Ownership:** Corporate

**Microsoft Entra Join State:** Joined

**Compliance State:** Compliant

---

## Objectives

The objectives of this section were to:

- Review the managed device from the Intune Admin Center
- Monitor device compliance information
- Review default compliance policy results
- Review device configuration reporting
- Monitor managed application deployment
- Review discovered application inventory
- Generate organization-level device compliance reports
- Generate Windows quality update reports
- Review Windows update distribution
- Verify the managed endpoint was current on its applicable
quality update
- Demonstrate centralized endpoint monitoring and reporting

---

# Intune Device Monitoring

Microsoft Intune provides centralized monitoring
capabilities for enrolled and managed endpoints.

Administrators can use the Intune Admin Center to review
information including:

- Device identity
- Ownership
- Primary user
- Operating system
- Compliance state
- Last check-in time
- Application inventory
- Managed applications
- Configuration status
- Compliance policy results
- Windows update status
- Device actions

This provides administrators with a centralized location
for monitoring endpoint health and management state.

---

# Managed Device Overview

The first monitoring step was reviewing the managed
endpoint directly in Microsoft Intune.

Navigation:

**Devices → All devices → INTUNE-WIN-01**

The device overview confirmed that the endpoint remained
registered and managed by Microsoft Intune.

Information available from the device overview included:

- Device name
- Primary user
- Enrollment information
- Ownership
- Compliance state
- Operating system
- Device model
- Device manufacturer
- Last check-in time
- Device action status

The endpoint appeared as:

**Device:** `INTUNE-WIN-01`

**Ownership:** Corporate

**Compliance:** Compliant

**Operating System:** Windows

**Device Model:** VirtualBox

This provided a centralized summary of the managed
endpoint.

Screenshot:

`Screenshots/15-Monitoring-Reports/01-Managed-Device-Overview.png`

---

# Device Compliance Monitoring

Device compliance was reviewed directly from the managed
endpoint.

Navigation:

**Devices → All devices → INTUNE-WIN-01 → Device
compliance**

This interface allows administrators to review compliance
policies evaluated against a specific endpoint.

Compliance monitoring is important because organizations
can use device compliance as part of their access-control
strategy.

A device may be evaluated against requirements such as:

- Security configuration
- Operating-system requirements
- Password requirements
- Firewall status
- Antivirus status
- Secure Boot
- Code integrity

The compliance interface was reviewed to determine how
Intune was evaluating the managed endpoint.

Screenshot:

`Screenshots/15-Monitoring-Reports/02-Device-Compliance-Status.png`

---

# Default Device Compliance Policy

The default Intune device compliance policy was also
reviewed.

The policy displayed several built-in compliance checks.

The observed settings included:

- Has a compliance policy assigned
- Is active
- Enrolled user exists

During monitoring, the report displayed:

**Is active:** Compliant

**Enrolled user exists:** Compliant

The policy also displayed an error for:

**Has a compliance policy assigned**

with state details:

`65001 (Not applicable)`

This demonstrates an important real-world troubleshooting
concept.

Administrators should not rely only on a high-level
compliance indicator.

Individual policy settings and their detailed status should
also be reviewed when investigating endpoint-management
behavior.

Screenshot:

`Screenshots/15-Monitoring-Reports/03-Default-Compliance-Policy-Details.png`

---

# Device Configuration Monitoring

Device configuration reporting was reviewed from the
endpoint.

Navigation:

**Devices → All devices → INTUNE-WIN-01 → Device
configuration**

This report provides visibility into configuration policies
associated with the managed endpoint.

At the time the report was reviewed, no
configuration-policy items were displayed.

This was documented rather than treated as a successful
policy deployment.

The result demonstrates that monitoring interfaces may
return an empty report when no applicable configuration
profiles are currently reporting for the endpoint.

Screenshot:

`Screenshots/15-Monitoring-Reports/04-Device-Configuration-Status.png`

---

# Managed Application Monitoring

Application deployment status was reviewed through the
managed device.

Navigation:

**Devices → All devices → INTUNE-WIN-01 → Managed Apps**

The report displayed applications associated with the
managed endpoint.

Applications shown included:

- Company Portal
- Mozilla Firefox

Both applications showed a resolved intent of:

**Required install**

At the time the report was captured, installation reporting
displayed:

**Waiting for install status**

This demonstrates the difference between application
assignment and final application reporting.

An application can be assigned to an endpoint while Intune
is still waiting for the device to return its installation
status.

Administrators can use this interface when troubleshooting
software deployment issues.

Screenshot:

`Screenshots/15-Monitoring-Reports/05-Managed-Apps-Status.png`

---

# Discovered Application Inventory

The discovered applications report was reviewed for
`INTUNE-WIN-01`.

Navigation:

**Devices → All devices → INTUNE-WIN-01 → Discovered
apps**

Intune detected:

**58 applications**

The inventory contained applications and Windows components
installed or detected on the managed endpoint.

Examples included:

- Microsoft Teams
- Microsoft Edge
- Microsoft Desktop App Installer
- Microsoft Get Help
- Microsoft Bing Weather
- Windows media extensions
- Additional Microsoft applications and components

Application inventory provides administrators with
visibility into software present across managed endpoints.

This information can support:

- Software inventory
- Application troubleshooting
- Security investigations
- License reviews
- Endpoint standardization
- Unsupported software identification
- Deployment verification

Screenshot:

`Screenshots/15-Monitoring-Reports/06-Discovered-Apps-Inventory.png`

---

# Organization-Level Compliance Reporting

Device compliance reporting was also reviewed from the
Intune Reports interface.

Navigation:

**Reports → Device management → Device compliance**

A device compliance report was generated.

After generation, the report displayed:

**Compliant devices:** 1

**Noncompliant devices:** 0

**Total devices:** 1

The compliance status breakdown showed the managed endpoint
as compliant.

This report demonstrates the difference between reviewing
compliance from an individual endpoint and monitoring
compliance across the managed device environment.

In a larger organization, this same reporting interface
could be used to monitor hundreds or thousands of
endpoints.

Screenshot:

`Screenshots/15-Monitoring-Reports/07-Device-Compliance-Report.png`

---

# Windows Update Reporting

Windows update reporting was reviewed through Microsoft
Intune.

Navigation:

**Reports → Device management → Windows updates**

Intune provides several Windows update reporting
capabilities, including:

- Windows Feature Update Report
- Windows Update Distribution Report
- Windows Expedited Update Report
- Windows Feature Update Device Readiness Report
- Windows Feature Update Compatibility Risks Report
- Windows Driver Update Report

For this lab, Windows quality update distribution was
reviewed.

---

# Windows Quality Update Distribution

The Windows quality update distribution report was
generated.

The report displayed available quality update releases and
the number of managed devices associated with each release.

The generated report showed:

**Total devices:** 1

The managed endpoint was associated with:

**2026-08 B**

Update type:

**Monthly security update**

Release date:

**08/11/2026**

Devices on this update:

**1**

Percentage of devices:

**100.00%**

This demonstrates how Intune reporting can provide
administrators with centralized visibility into the patch
level of managed Windows endpoints.

Screenshot:

`Screenshots/15-Monitoring-Reports/08-Windows-Update-Distribution-Report.png`

---

# Quality Update Detail Monitoring

The `2026-08 B` quality update was selected for additional
investigation.

The detailed report showed the distribution of the selected
update across applicable Windows feature versions.

The report confirmed:

**Quality Update:** `2026-08 B`

**Total Devices:** 1

**On This Update or Later:** 1

**Needs Update:** 0

**Not Applicable:** 0

The managed endpoint was associated with:

**Windows 11, 25H2**

The report also displayed applicable Windows build
information and knowledge-base article references.

Most importantly, the report showed:

**1 device on this update or later**

and:

**0 devices need update**

This provided evidence that the managed Windows endpoint
was current according to the selected Intune quality update
report.

Screenshot:

`Screenshots/15-Monitoring-Reports/09-Windows-Quality-Update-Status.png`

---

# Monitoring Workflow

The monitoring process demonstrated throughout this section
can be summarized as:

1. Enroll the endpoint in Microsoft Intune
2. Allow the endpoint to synchronize with the service
3. Review the managed device overview
4. Verify device compliance
5. Review compliance-policy details
6. Review configuration reporting
7. Monitor managed applications
8. Review discovered application inventory
9. Generate organization-level compliance reports
10. Generate Windows update reports
11. Investigate update distribution
12. Verify the endpoint's current update state

This workflow reflects common endpoint-management
responsibilities performed by IT support and endpoint
administrators.

---

# Reporting vs Device Management

Monitoring and reporting are closely connected to device
management but perform different functions.

## Device Management

Device management focuses on administrative actions such
as:

- Enrollment
- Configuration
- Application deployment
- Compliance policy assignment
- Synchronization
- Restart
- Wipe
- Retire
- Diagnostics

## Monitoring and Reporting

Monitoring focuses on understanding the results of those
administrative actions.

Examples include:

- Did the endpoint check in?
- Is the device compliant?
- Which applications were detected?
- Did an application receive its required assignment?
- Is the endpoint current on Windows updates?
- Are configuration policies reporting successfully?
- Are any devices noncompliant?

Effective endpoint administration requires both management
and monitoring.

---

# Help Desk Relevance

The monitoring capabilities demonstrated in this lab are
directly applicable to help-desk and endpoint-support
scenarios.

For example, if a user reports that an application is
missing, an administrator can review:

**Managed Apps**

If a user cannot access a protected organizational
resource, an administrator can review:

**Device Compliance**

If an endpoint appears to be outdated, an administrator can
review:

**Windows Update Reports**

If an administrator needs to determine what software exists
on an endpoint, they can review:

**Discovered Apps**

If a recently issued remote action does not appear to have
completed, administrators can review:

**Device Overview → Device actions status**

These monitoring capabilities reduce the need to
troubleshoot every endpoint entirely from the local
computer.

---

# Troubleshooting Value

Centralized monitoring provides administrators with
information that can help distinguish between several
different failure points.

For example:

**Assignment problem**

A policy or application may not be assigned to the
endpoint.

**Synchronization problem**

The assignment may exist, but the endpoint may not have
checked in recently.

**Reporting delay**

The endpoint may have processed a change while the Intune
portal is still waiting for updated reporting information.

**Endpoint problem**

The endpoint itself may be unable to process the assigned
action.

**Configuration problem**

The policy may contain a setting that cannot be applied to
the endpoint.

This is why administrators should review multiple sources
of information rather than relying on a single status
indicator.

---

# Enterprise Use Case

In an enterprise environment, Intune reporting can provide
centralized visibility across a large endpoint fleet.

An endpoint administrator could use these reports to
identify:

- Noncompliant endpoints
- Devices missing security updates
- Application deployment failures
- Unsupported software
- Devices that have stopped checking in
- Configuration-policy errors
- Devices requiring investigation
- Security-policy enforcement problems

Administrators can then focus troubleshooting efforts on
endpoints requiring attention rather than manually
inspecting every computer.

---

# Security Relevance

Monitoring is an important component of endpoint security.

Deploying security policies alone does not confirm that
endpoints are operating as expected.

Administrators must also verify the resulting device state.

The lab demonstrated this principle by reviewing:

**Compliance → Applications → Inventory → Updates →
Reports**

The final reporting data showed that `INTUNE-WIN-01` was
represented in Intune's centralized monitoring system and
that the Windows quality update report identified the
managed device as being on the selected update or later.

---

# Skills Demonstrated

This section demonstrated practical experience with:

- Microsoft Intune Admin Center
- Endpoint monitoring
- Managed device reporting
- Device compliance monitoring
- Compliance-policy investigation
- Configuration reporting
- Application deployment monitoring
- Software inventory
- Intune discovered applications
- Organization-level compliance reports
- Windows update reporting
- Quality update distribution
- Windows patch-status verification
- Endpoint troubleshooting
- Enterprise endpoint administration

---

# Screenshots

Evidence collected during this section:

1. `01-Managed-Device-Overview.png`
2. `02-Device-Compliance-Status.png`
3. `03-Default-Compliance-Policy-Details.png`
4. `04-Device-Configuration-Status.png`
5. `05-Managed-Apps-Status.png`
6. `06-Discovered-Apps-Inventory.png`
7. `07-Device-Compliance-Report.png`
8. `08-Windows-Update-Distribution-Report.png`
9. `09-Windows-Quality-Update-Status.png`

---

# Key Takeaways

This section demonstrated that endpoint administration
continues after a device has been enrolled and policies
have been deployed.

Administrators must continuously monitor endpoint state and
verify that management actions produce the expected
results.

Microsoft Intune provides centralized reporting for device
compliance, applications, configuration, software
inventory, and Windows updates.

The lab demonstrated how these reporting capabilities can
be used to move from simply managing an endpoint to
actively monitoring and troubleshooting it.

The final monitoring results demonstrated that:

- `INTUNE-WIN-01` was visible as a managed corporate
endpoint
- The endpoint displayed an overall compliant state
- Compliance information could be investigated at the
policy-setting level
- Managed application assignments were visible
- Intune discovered dozens of applications and Windows
components
- Organization-level compliance reporting identified one
compliant managed device
- Windows quality update reporting identified one managed
device
- The endpoint was reported as being on the selected
`2026-08 B` quality update or later
- No managed devices in the generated quality update report
required that update

This completed the monitoring and reporting portion of the
Microsoft Intune endpoint-management lab.
