# Linux Server Administration Toolkit

## Project Overview

The Linux Server Administration Toolkit is a Bash-based project designed to automate basic Linux server administration and monitoring tasks.

The purpose of this project is to collect system information, monitor server health, and simplify common administration activities using Linux
commands and Bash scripting.


## Project Features

The toolkit is planned to include the following features:

1. System Health Monitoring
2. Server Management
3. Process Management
4. Service Management
5. Log Management
6. Backup Management
7. System Report Generation


## Module 1: System Health Monitoring

This module collects basic information about the Linux system.

### Information Collected

- Current system date and time
- Hostname
- Current logged-in username
- System uptime and load average
- RAM and swap usage
- Filesystem disk usage

### Script Location

`scripts/system-health.sh`


## Assignment 2: CPU Load Monitoring

### Purpose

This feature monitors the system's CPU load averages to help administrators understand the server's workload.

### Information Collected

- 1-minute load average
- 5-minute load average
- 15-minute load average

### Linux Command Used

`/proc/loadavg` provides the system's load average information.

`awk` extracts the required load average values from the file.

### Script Function

`cpu_load_info()`

### Output

The CPU load information is displayed as part of the System Health Report.
