# Microsoft Intune Environment and Tenant Setup

## Overview

This section documents the initial Microsoft Intune and
Microsoft Entra ID environment used for the Endpoint
Management Lab.

The purpose of the environment setup was to create a
functional cloud-based endpoint management platform capable
of enrolling, configuring, securing, monitoring, and
remotely administering a Windows 11 endpoint.

The lab was designed to simulate common responsibilities
performed by:

* Help Desk technicians
* Endpoint Support specialists
* Microsoft 365 administrators
* Intune administrators
* Desktop Support technicians
* Junior cloud administrators

---

## Lab Environment

### Microsoft Cloud Services

The lab used the following Microsoft services:

* Microsoft Intune Admin Center
* Microsoft Entra ID
* Microsoft 365 Admin Center
* Microsoft Entra Conditional Access
* Microsoft Defender Antivirus
* Windows Update for Business

### Virtual Endpoint

A Windows 11 virtual machine was created using VirtualBox.

**Device Name:** `INTUNE-WIN-01`

**Operating System:** Windows 11 Enterprise Evaluation

**Virtualization Platform:** Oracle VirtualBox

The virtual machine was configured with:

* UEFI
* Secure Boot
* TPM 2.0
* 4 GB RAM
* 2 virtual processors
* Dynamically allocated virtual disk
* Internet connectivity

---

# Initial Intune Access

The Microsoft Intune admin center was initially accessible,
but administrative data was unavailable.

The portal displayed permission-related messages when
attempting to access:

* Device enrollment
* Device compliance
* Device configuration
* Client applications
* Tenant status

A Tenant Status request returned:

**HTTP 401 — No Permission**

This indicated that the Microsoft account could reach the
Intune portal but did not yet have the licensing required
for full Intune administration.

---

# Licensing Investigation

The Microsoft 365 tenant initially included:

* Microsoft 365 Business Basic
* Microsoft Entra ID Free
* Power Automate Premium

Microsoft Intune was not included in the existing
subscription.

The missing Intune entitlement explained why the portal was
accessible while endpoint-management data remained
unavailable.

---

# Microsoft Intune Trial Activation

A Microsoft Intune Plan 1 trial was activated through the
Microsoft 365 administration environment.

The trial provided:

* 25 Microsoft Intune Plan 1 licenses
* Full Intune administrative functionality for the lab
* Endpoint enrollment capabilities
* Configuration profiles
* Compliance policies
* Application management
* Endpoint security
* Device monitoring
* Remote device actions

An Intune license was assigned to the lab administrator
account.

After license assignment and service provisioning, the
Intune Tenant Status page successfully loaded.

The tenant showed:

* MDM Authority: Microsoft Intune
* Account Status: Active
* Intune licenses available
* Licensed Intune user
* Initial enrolled devices: 0

This confirmed that the Intune service was operational.

---

# Microsoft Entra ID P1

During Windows automatic enrollment configuration, the
portal reported that automatic MDM enrollment required
Microsoft Entra ID Premium.

The tenant initially used Microsoft Entra ID Free.

A Microsoft Entra ID P1 trial was therefore activated.

The Entra ID P1 license enabled features required for the
lab, including:

* Automatic MDM enrollment
* Conditional Access
* Enhanced identity management
* Group-based enrollment scope configuration

A Microsoft Entra ID P1 license was assigned to the lab
administrator/test account.

---

# Automatic MDM Enrollment

Automatic Windows MDM enrollment was configured using
Microsoft Entra ID.

The MDM user scope was configured as:

**Some**

The selected enrollment group was:

`Intune-Test-Users`

This limited automatic Intune enrollment to the lab test
users rather than enabling enrollment tenant-wide.

The default Microsoft MDM URLs were retained.

Windows Information Protection user scope remained:

**None**

---

# Security Groups

Two security groups were created for the Intune lab.

## Intune-Test-Users

Purpose:

Used to target test users with Intune enrollment, policies,
applications, compliance settings, and Conditional Access
configurations.

Membership type:

**Assigned**

---

## Intune-Windows-Devices

Purpose:

Used to organize and target managed Windows endpoints.

Membership type:

**Assigned**

These groups allowed policies and applications to be tested
against controlled lab targets rather than applying changes
globally.

---

# Administrative Design

The environment followed a controlled deployment model.

Instead of immediately assigning policies to all tenant
users and devices, the lab used dedicated test groups.

This approach reduced administrative risk and demonstrated
a common enterprise practice:

> Test endpoint-management configurations against a pilot
group before expanding deployment.

---

# Troubleshooting Performed

Several real configuration problems were encountered during
environment setup.

## No Intune Permission

**Symptom:**
Intune portal displayed permission and 401 errors.

**Cause:**
Microsoft Intune licensing was not assigned.

**Resolution:**
Activated Microsoft Intune Plan 1 trial and assigned an
Intune license.

---

## Automatic Enrollment Unavailable

**Symptom:**
Automatic MDM enrollment reported that Microsoft Entra ID
Premium was required.

**Cause:**
Tenant was using Microsoft Entra ID Free.

**Resolution:**
Activated Microsoft Entra ID P1 trial and assigned the
license.

---

# Skills Demonstrated

* Microsoft Intune tenant administration
* Microsoft 365 license management
* Microsoft Entra ID licensing
* MDM authority validation
* Automatic Windows enrollment configuration
* Security group management
* Group-based policy targeting
* Troubleshooting cloud-service permissions
* Enterprise endpoint-management planning

---

# Outcome

A fully functional Microsoft Intune test environment was
established.

The tenant was prepared to:

* Enroll Windows endpoints
* Manage corporate devices
* Deploy configuration profiles
* Evaluate device compliance
* Deploy applications
* Configure Windows Update policies
* Apply endpoint-security settings
* Configure BitLocker
* Use Conditional Access
* Perform remote device administration
* Monitor and troubleshoot managed endpoints

This environment served as the foundation for all
subsequent phases of the Microsoft Intune Endpoint
Management Lab.
