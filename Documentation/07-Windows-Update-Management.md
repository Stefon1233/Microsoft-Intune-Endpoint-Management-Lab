# Windows Update Management

## Overview

This section documents the configuration, assignment,
deployment, and verification of Windows Update for Business
settings through Microsoft Intune.

The goal was to simulate how an organization centrally
manages Windows updates for corporate endpoints instead of
relying on users to manually control update behavior.

The managed endpoint used throughout the lab was:

`INTUNE-WIN-01`

The update-management workflow demonstrated:

**Update Ring → Assignment → Device Synchronization →
Endpoint Policy Verification → Update Deployment**

---

# Purpose of Windows Update Management

Windows Update for Business allows administrators to
centrally control how managed Windows endpoints receive:

* Quality updates
* Feature updates
* Microsoft product updates
* Windows drivers
* Restart requirements
* Update deadlines
* Deferral periods
* Active hours

This helps organizations maintain security while reducing
unexpected interruptions for users.

---

# Update Ring Created

The following update ring was created:

`Windows 11 - Corporate Update Ring`

The policy was configured through:

**Microsoft Intune Admin Center → Devices → Windows →
Windows updates → Update rings**

The update ring targeted:

`Intune-Test-Users`

---

# Microsoft Product Updates

Microsoft product updates were configured as:

**Allow**

This allows supported Microsoft products to receive updates
through the managed Windows Update experience.

---

# Windows Driver Updates

Windows driver updates were configured as:

**Allow**

This allows Windows Update to deliver supported
device-driver updates to the endpoint.

---

# Quality Update Deferral

Quality update deferral was configured for:

**3 days**

Quality updates commonly include:

* Security updates
* Cumulative updates
* Reliability fixes
* Critical Windows fixes

A short deferral period allows an organization to delay
deployment briefly while still ensuring security updates
are installed in a timely manner.

---

# Feature Update Deferral

Feature update deferral was configured for:

**7 days**

Feature updates typically introduce larger Windows
operating-system changes.

The longer deferral period provides additional time before
deployment.

---

# Windows 11 Upgrade Setting

The update ring was configured to:

**Not automatically upgrade Windows 10 endpoints to the
latest Windows 11 release**

This setting was not required for `INTUNE-WIN-01` because
the device was already running Windows 11.

---

# Feature Update Uninstall Period

The feature update uninstall period was configured for:

**10 days**

This provides a rollback window after supported feature
updates.

---

# Automatic Update Behavior

The update behavior was configured as:

**Auto install and restart at maintenance time**

This allows Windows to install updates automatically while
attempting to minimize disruption to users.

---

# Active Hours

Active hours were configured as:

```text
Start: 8:00 AM
End:   5:00 PM
```

These hours represent the expected workday.

Windows can use active hours to reduce automatic restart
interruptions during typical business hours.

---

# Pause Windows Updates

Users were prevented from pausing Windows updates.

This reduces the risk of users indefinitely postponing
required security updates.

---

# Manual Update Checks

Users were allowed to manually check for Windows updates.

This gives users and support technicians the ability to
initiate update discovery when troubleshooting.

---

# Update Deadline Settings

Deadline enforcement was enabled.

The following deadlines were configured:

## Feature Updates

**7 days**

## Quality Updates

**3 days**

## Grace Period

**2 days**

## Automatic Reboot Before Deadline

**Enabled**

This configuration helps ensure that required updates
eventually complete even if the endpoint user repeatedly
postpones restarts.

---

# Policy Assignment

The update ring was assigned to:

`Intune-Test-Users`

The use of a test group demonstrated a controlled
deployment strategy rather than immediately applying the
policy tenant-wide.

---

# Policy Creation

After reviewing the configuration and assignments, the
update ring was created successfully.

The Intune Windows Update dashboard showed:

`Windows 11 - Corporate Update Ring`

The update workloads showed a running state.

---

# Device Synchronization

After policy creation, `INTUNE-WIN-01` was synchronized
with Intune.

Synchronization was performed from:

**Settings → Accounts → Access work or school → Info →
Sync**

The endpoint reported that the synchronization completed
successfully.

---

# Endpoint Policy Verification

PowerShell was used to verify that Windows Update policy
values reached the endpoint.

The following registry-backed Intune policy location was
queried:

```powershell
Get-ItemProperty
"HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\Update"
-ErrorAction SilentlyContinue |
Select-Object DeferQualityUpdatesPeriodInDays,
              DeferFeatureUpdatesPeriodInDays,
              ActiveHoursStart,
              ActiveHoursEnd,
              AllowAutoUpdate,
              PauseQualityUpdates,
              PauseFeatureUpdates
```

The endpoint reflected the expected update-management
configuration, including:

* Quality update deferral: 3 days
* Feature update deferral: 7 days
* Active hours beginning at 8
* Active hours ending at 17
* Update pausing disabled

This provided endpoint-side evidence that the Intune update
ring had been received.

---

# Quality Update Deployment

The Windows Update reporting interface later showed an
active quality update deployment.

A Windows quality update appeared with:

**Status: In Progress**

This demonstrated that the endpoint was not only receiving
configuration settings but was also participating in the
managed Windows Update process.

---

# Update Ring Workflow

The completed workflow was:

```text
Create Update Ring
        ↓
Configure deferrals and deadlines
        ↓
Assign to test group
        ↓
Create policy
        ↓
Synchronize endpoint
        ↓
Verify policy locally
        ↓
Monitor update deployment
```

---

# Troubleshooting Considerations

If a Windows Update policy does not apply, an administrator
can investigate:

1. Device enrollment status
2. Policy assignment
3. User/device targeting
4. Last device check-in
5. Intune synchronization
6. Windows Update policy registry values
7. Intune deployment reports
8. Conflicting update policies

---

# Help Desk Relevance

Windows Update management is directly relevant to common
support scenarios such as:

* Endpoint missing security updates
* User repeatedly postponing restart
* Feature update deployment delayed
* Windows update policy not applying
* Device outside required update baseline
* Update installation pending
* Restart required after update
* Update settings controlled by organization

A support technician can use Intune and PowerShell to
determine whether the issue is related to policy,
deployment, or the Windows endpoint itself.

---

# Screenshots

Windows Update evidence was stored under:

`Screenshots/07-Windows-Update-Management/`

Evidence included:

* Update ring configuration
* Deadline settings
* Assignment
* Review and creation
* Endpoint PowerShell verification
* Quality update deployment in progress

---

# Skills Demonstrated

* Microsoft Intune
* Windows Update for Business
* Update rings
* Quality update management
* Feature update management
* Update deferrals
* Update deadlines
* Active hours
* Restart management
* Intune assignments
* Endpoint synchronization
* PowerShell verification
* Windows Update troubleshooting

---

# Outcome

A Windows Update for Business policy was successfully
created, assigned, synchronized, and verified against
`INTUNE-WIN-01`.

The endpoint received centrally managed update settings and
participated in a managed quality update deployment.

This demonstrated the ability to centrally control Windows
Update behavior for an Intune-managed corporate endpoint.
