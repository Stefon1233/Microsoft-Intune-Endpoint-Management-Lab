
### `Documentation/06-Application-Deployment.md`

```markdown
# Intune Application Deployment

## Overview

This section documents the initial application-deployment
functionality configured within Microsoft Intune.

Application management is a core endpoint-administration
capability that allows IT departments to centrally make
applications available to users and managed devices.

The lab environment included Microsoft Company Portal as
part of the application-management configuration.

A more advanced required application deployment using
Mozilla Firefox was later performed and is documented
separately in:

`13-Application-Management.md`

---

# Purpose of Intune Application Management

Microsoft Intune can be used to centrally manage
applications across organizational endpoints.

Administrators can:

- Add applications
- Assign applications to users
- Assign applications to devices
- Require automatic installation
- Make applications optionally available
- Configure uninstall assignments
- Monitor installation status
- Troubleshoot failed deployments

This reduces the need for administrators to manually
install software on individual endpoints.

---

# Microsoft Company Portal

Microsoft Company Portal was included in the Intune
application environment.

Company Portal provides users with an organizational
application interface for managed applications and device
information.

Depending on organizational configuration, Company Portal
can allow users to:

- Install approved applications
- Review device information
- Check device compliance
- Synchronize managed devices
- Access organizational resources

The application appeared in:

**Microsoft Intune Admin Center → Apps → Windows**

This demonstrated that the tenant had functional Windows
application-management capabilities.

---

# Application Assignment Concepts

Intune provides several major assignment types.

## Required

A required application is automatically deployed to the
targeted users or devices.

This is useful for applications that the organization
requires on managed endpoints.

Examples might include:

- Security software
- VPN clients
- Productivity software
- Support tools
- Required browsers

---

## Available for Enrolled Devices

Applications can be made available to users without forcing
installation.

Users can then install the application through Company
Portal.

This is useful for approved optional software.

---

## Uninstall

An uninstall assignment can instruct Intune to remove an
application from targeted users or devices.

This can be useful when:

- Software is deprecated
- An application is insecure
- Licensing changes
- A replacement application is deployed

---

# User vs Device Assignments

Application deployment can target either user identities or
managed devices.

This distinction became important later in the lab.

A user-based deployment may depend on:

- The active Entra user
- Group membership
- User authentication state
- User assignment

A device-based deployment targets the managed endpoint
regardless of which supported user is currently interacting
with the device.

Understanding this difference is important when
troubleshooting application deployment.

---

# Deployment Monitoring

Application status can be monitored from the Intune admin
center.

Common deployment states include:

- Installed
- Failed
- Pending
- Not applicable
- Not installed

Reporting may not always update immediately.

For this reason, administrators should compare Intune
reporting with the actual endpoint state when
troubleshooting deployments.

---

# Device Synchronization

After changing an application assignment, the endpoint can
be synchronized.

From Windows:

**Settings → Accounts → Access work or school → Info →
Sync**

From Intune:

**Devices → INTUNE-WIN-01 → Sync**

Synchronization can help the endpoint retrieve new
application assignments.

---

# Enterprise Application Deployment Workflow

A typical Intune application deployment follows this
process:

1. Select or upload the application.
2. Configure application information.
3. Configure installation behavior.
4. Configure requirements if necessary.
5. Configure detection logic where applicable.
6. Assign the application.
7. Review and create the deployment.
8. Synchronize the target endpoint.
9. Monitor installation status.
10. Verify the application on the endpoint.

This workflow was demonstrated more extensively later with
Mozilla Firefox.

---

# Help Desk Relevance

Application-management skills are useful for IT support
technicians.

Common application-related tickets may include:

- Required application missing
- Application installation failed
- Company Portal application unavailable
- User cannot install approved software
- Wrong application assigned
- Application assigned to wrong group
- Device has not received deployment
- Installation status delayed

An administrator can investigate these issues using Intune
assignments, deployment reports, device status, and
synchronization.

---

# Security Considerations

Centralized application deployment improves security by
allowing administrators to control which applications are
approved and distributed.

Important considerations include:

- Verify application publisher
- Use trusted application sources
- Limit assignments to appropriate groups
- Test applications before broad deployment
- Monitor installation failures
- Remove deprecated applications
- Document required software
- Avoid unnecessary tenant-wide deployments during testing

---

# Skills Demonstrated

- Microsoft Intune application management
- Windows application inventory
- Company Portal
- Application assignment concepts
- Required applications
- Available applications
- Device synchronization
- Deployment monitoring
- User vs device targeting
- Application troubleshooting

---

# Outcome

The Intune tenant was configured with functional Windows
application-management capabilities.

Microsoft Company Portal provided the initial
application-management example, while later testing
expanded the lab into a complete required application
deployment using Mozilla Firefox.

The later Firefox deployment demonstrated:

**Application selection → configuration → assignment →
device synchronization → automatic installation →
endpoint verification**

That workflow is documented in:

`13-Application-Management.md`
