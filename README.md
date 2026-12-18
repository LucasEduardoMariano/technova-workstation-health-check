\# TechNova Workstation Health Check



\## Overview

A PowerShell-based workstation diagnostic tool developed to simulate basic IT Support and Windows troubleshooting tasks.



\## Features

\- Collects Windows system information.

\- Monitors CPU utilization.

\- Measures RAM usage and availability.

\- Checks disk capacity and available storage.

\- Identifies the top 10 memory-consuming processes.

\- Automatically classifies system health as Healthy, Warning, or Critical.

\- Generates a workstation health report in TXT format.



\## Technologies

\- Windows 11

\- Windows PowerShell 5.1

\- Windows Management Instrumentation (WMI)

\- Common Information Model (CIM)



\## Project Structure

```text

Project-01-Workstation-Health/

├── HealthCheck.ps1

├── README.md

└── Reports/

&#x20;   └── HealthReport-DESKTOP.txt

```



\## Usage



Open PowerShell and execute:



```powershell

.\\HealthCheck.ps1

```



The diagnostic report is automatically saved in the Reports directory.



\## Learning Objectives

\- Windows workstation diagnostics.

\- PowerShell scripting and automation.

\- Hardware resource monitoring.

\- Process analysis.

\- Conditional logic.

\- Automated reporting.



\## Limitations

\- CPU utilization is based on a single measurement.

\- Health thresholds are configurable and intended for basic diagnostics.

\- Process memory measurements represent working-set memory, not total private memory.

\- System integrity repair is not automated.

\- Administrative privileges are not required for the basic diagnostic modules.



