# Microsoft Intune Endpoint Management Lab Architecture

## Architecture Diagram

```mermaid
flowchart TD

    USER["Lab Administrator / User"]

    ENTRA["Microsoft Entra ID<br/>Identity & Device Registration"]

    INTUNE["Microsoft Intune<br/>Endpoint Management"]

    CA["Conditional Access<br/>Access Control"]

    DEVICE["INTUNE-WIN-01<br/>Windows 11 Enterprise<br/>VirtualBox"]

    CONFIG["Configuration Profiles"]
    COMPLIANCE["Compliance Policies"]
    APPS["Application Management"]
    UPDATES["Windows Update Management"]
    SECURITY["Endpoint Security"]
    BITLOCKER["BitLocker Encryption"]
    REMOTE["Remote Device Actions"]
    REPORTS["Monitoring & Reporting"]

    POWERSHELL["PowerShell Diagnostics"]
    EVENTS["Windows Event Logs"]
    REGISTRY["MDM Enrollment Registry"]
    TASKS["EnterpriseMgmt Scheduled Tasks"]

    USER --> ENTRA
    ENTRA --> INTUNE
    ENTRA --> CA

    INTUNE --> DEVICE

    INTUNE --> CONFIG
    INTUNE --> COMPLIANCE
    INTUNE --> APPS
    INTUNE --> UPDATES
    INTUNE --> SECURITY
    INTUNE --> BITLOCKER
    INTUNE --> REMOTE
    INTUNE --> REPORTS

    CONFIG --> DEVICE
    COMPLIANCE --> DEVICE
    APPS --> DEVICE
    UPDATES --> DEVICE
    SECURITY --> DEVICE
    BITLOCKER --> DEVICE
    REMOTE --> DEVICE

    DEVICE --> REPORTS

    COMPLIANCE --> CA
    CA --> USER

    DEVICE --> POWERSHELL
    DEVICE --> EVENTS
    DEVICE --> REGISTRY
    DEVICE --> TASKS
```

---

## Component Summary

### Microsoft Entra ID

Provides identity services and Microsoft Entra device registration.

### Microsoft Intune

Provides centralized endpoint administration including configuration, applications, compliance, security, update management, reporting, and remote actions.

### INTUNE-WIN-01

Windows 11 Enterprise Evaluation virtual machine used as the managed corporate endpoint throughout the lab.

### Conditional Access

Demonstrates how Microsoft Entra can use Microsoft Intune compliance as an access-control signal.

### PowerShell Diagnostics

Used to validate endpoint state and troubleshoot management behavior locally.

### Windows MDM Components

Troubleshooting included:

- Enterprise Management scheduled tasks
- MDM enrollment registry information
- Device Management Enterprise Diagnostics Provider logs
- Intune Management Extension
- Microsoft Entra registration state

---

## Management Flow

The primary management workflow demonstrated by the lab is:

**Identity → Enrollment → Configuration → Security → Compliance → Applications → Updates → Monitoring → Troubleshooting**

This architecture represents the relationship between Microsoft cloud-management services and the managed Windows endpoint used throughout the portfolio project.
