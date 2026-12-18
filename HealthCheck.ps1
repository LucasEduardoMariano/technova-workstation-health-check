# ==========================================
# TechNova Workstation Health Check
# Version: 1.0
# Module 1: System Information
# ==========================================

Write-Host "==================================" -ForegroundColor Cyan
Write-Host " TECHNOVA WORKSTATION HEALTH CHECK" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan

# Collect system information

$ComputerName = $env:COMPUTERNAME
$Username = $env:USERNAME

$OperatingSystem = Get-CimInstance Win32_OperatingSystem

$OSName = $OperatingSystem.Caption
$OSVersion = $OperatingSystem.Version
$LastBoot = $OperatingSystem.LastBootUpTime

# Display information

Write-Host "`nSYSTEM INFORMATION" -ForegroundColor Yellow

Write-Host "Computer Name: $ComputerName"
Write-Host "Logged User: $Username"
Write-Host "Operating System: $OSName"
Write-Host "Windows Version: $OSVersion"
Write-Host "Last Boot: $LastBoot"


# HARDWARE MONITORING
#1. CPU information and current usage.
#2. Total and available RAM.
#3. Disk capacity and free space.
#4. A basic health classification.

Write-Host "`nHARDWARE MONITORING" -ForegroundColor Yellow

#cpu

$CPU = Get-CimInstance Win32_Processor

$CPUName = $CPU.Name
$CPULoad = $CPU.LoadPercentage

Write-Host "`nCPU: $CPUName"
Write-Host "CPU Usage: $CPULoad%"

#ram

$RAM = Get-CimInstance Win32_OperatingSystem

$TotalRAM = [math]::Round($RAM.TotalVisibleMemorySize / 1MB, 2)
$FreeRAM = [math]::Round($RAM.FreePhysicalMemory / 1MB, 2)

$RAMUsage = [math]::Round((($TotalRAM - $FreeRAM) / $TotalRAM) * 100, 2)

Write-Host "`nTotal RAM: $TotalRAM GB"
Write-Host "Available RAM: $FreeRAM GB"
Write-Host "RAM Usage: $RAMUsage%"

#disk

$Disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

$TotalDisk = [math]::Round($Disk.Size / 1GB, 2)
$FreeDisk = [math]::Round($Disk.FreeSpace / 1GB, 2)

$DiskUsage = [math]::Round((($TotalDisk - $FreeDisk) / $TotalDisk) * 100, 2)

Write-Host "`nTotal Disk: $TotalDisk GB"
Write-Host "Free Disk: $FreeDisk GB"
Write-Host "Disk Usage: $DiskUsage%"


# PROCESS ANALYSIS

Write-Host "`nPROCESS ANALYSIS" -ForegroundColor Yellow

$TopProcesses = Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 10 ProcessName,
    Id,
    @{Name="RAM_MB";Expression={
        [math]::Round($_.WorkingSet64 / 1MB, 2)
    }}

$TopProcesses | Format-Table -AutoSize

# AUTOMATIC HEALTH ASSESSMENT

Write-Host "`nHEALTH ASSESSMENT" -ForegroundColor Yellow

# CPU assessment

if ($CPULoad -ge 90) {
    $CPUStatus = "CRITICAL"
}
elseif ($CPULoad -ge 75) {
    $CPUStatus = "WARNING"
}
else {
    $CPUStatus = "HEALTHY"
}

# RAM assessment

if ($RAMUsage -ge 90) {
    $RAMStatus = "CRITICAL"
}
elseif ($RAMUsage -ge 80) {
    $RAMStatus = "WARNING"
}
else {
    $RAMStatus = "HEALTHY"
}

# Disk assessment

if ($DiskUsage -ge 95) {
    $DiskStatus = "CRITICAL"
}
elseif ($DiskUsage -ge 90) {
    $DiskStatus = "WARNING"
}
else {
    $DiskStatus = "HEALTHY"
}

# Display results

Write-Host "CPU Status: $CPUStatus"
Write-Host "RAM Status: $RAMStatus"
Write-Host "Disk Status: $DiskStatus"


#REPORT GENERATION

Write-Host "`nGENERATING REPORT..." -ForegroundColor Cyan

$ReportPath = Join-Path $PSScriptRoot "Reports"

$ReportFile = Join-Path $ReportPath "HealthReport-$ComputerName.txt"

$Report = @"

==========================================
TECHNOVA WORKSTATION HEALTH REPORT
==========================================

Generated: $(Get-Date)

COMPUTER INFORMATION
Computer: $ComputerName
User: $Username
Operating System: $OSName
Windows Version: $OSVersion

HARDWARE STATUS
CPU: $CPUName
CPU Usage: $CPULoad%
CPU Status: $CPUStatus

Total RAM: $TotalRAM GB
Available RAM: $FreeRAM GB
RAM Usage: $RAMUsage%
RAM Status: $RAMStatus

Total Disk: $TotalDisk GB
Free Disk: $FreeDisk GB
Disk Usage: $DiskUsage%
Disk Status: $DiskStatus

"@

$Report | Out-File -FilePath $ReportFile -Encoding UTF8

Write-Host "Report successfully generated!" -ForegroundColor Green
Write-Host "Location: $ReportFile"
