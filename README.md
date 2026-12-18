# TechNova Workstation Health Check

A PowerShell-based workstation diagnostic tool designed to simulate basic IT Support tasks and Windows troubleshooting in a corporate environment.

## Project Overview

This project was developed as part of a practical IT Support portfolio, simulating a workstation health assessment for an employee reporting slow performance, application delays, and occasional system freezes.

The script collects system information, monitors hardware resource usage, analyses running processes, and generates an automated health report.

## Features

- **System Information:** Retrieves computer name, logged-in user, Windows version, and last boot time.
- **CPU Monitoring:** Collects processor information and current CPU utilization.
- **Memory Monitoring:** Calculates total RAM, available memory, and percentage of RAM usage.
- **Disk Monitoring:** Checks storage capacity, available space, and disk utilization.
- **Process Analysis:** Identifies the top 10 processes consuming the most working-set memory.
- **Health Assessment:** Classifies CPU, RAM, and disk status as `HEALTHY`, `WARNING`, or `CRITICAL` based on predefined thresholds.
- **Automated Reporting:** Generates a TXT report containing system information and hardware health indicators.

## Technologies Used

| Technology | Purpose |
|---|---|
| Windows 11 | Operating system |
| PowerShell 5.1 | Scripting and automation |
| CIM / WMI | System and hardware information retrieval |
| Git | Version control |
| GitHub | Project documentation and portfolio hosting |

## Project Structure

```text
Project-01-Workstation-Health/
│
├── HealthCheck.ps1
├── README.md
└── Reports/
    └── HealthReport-COMPUTERNAME.txt
```

## How to Run

1. Download or clone this repository.
2. Open Windows PowerShell.
3. Navigate to the project directory.
4. Execute the script:

```powershell
.\HealthCheck.ps1
```

The diagnostic results will be displayed in the PowerShell terminal.

A health report will also be generated automatically in the `Reports` directory.

## Health Assessment Thresholds

The script uses predefined thresholds to classify workstation resource usage.

| Resource | Healthy | Warning | Critical |
|---|---:|---:|---:|
| CPU | Below 75% | 75–89% | 90% or higher |
| RAM | Below 80% | 80–89% | 90% or higher |
| Disk | Below 90% | 90–94% | 95% or higher |

These thresholds are basic indicators and should not be treated as definitive proof of a hardware or software failure.

## Skills Demonstrated

- Windows workstation troubleshooting.
- PowerShell scripting and automation.
- System resource monitoring.
- Process management and analysis.
- Working with CIM and WMI.
- Conditional logic and health classification.
- Automated diagnostic reporting.
- Git and GitHub version control.

## Limitations

- CPU utilization is based on a single measurement and may not represent sustained performance.
- Health thresholds are predefined and intended for basic diagnostics.
- Process memory measurements represent working-set memory, not total private memory.
- The script identifies potential resource pressure but does not independently diagnose its root cause.
- System repairs and configuration changes are not performed automatically.
- Administrative privileges are not required for the basic diagnostic functions.

## Project Scope

This is an educational project designed to demonstrate practical Windows administration and entry-level IT Support skills. It is not intended to replace enterprise monitoring or professional diagnostic solutions.
