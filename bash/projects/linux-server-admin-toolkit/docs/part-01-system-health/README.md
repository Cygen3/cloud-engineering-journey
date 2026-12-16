# Part 1 – System Health Monitoring

## Overview

This part focuses on monitoring Linux system resources using Bash scripting. It helps administrators understand server performance, resource usage and basic system health.

## System Monitoring Areas

### 1. System Information

Collects basic system details, such as current date, hostname, username and uptime.

**Commands:** `date`, `hostname`, `whoami`, `uptime`

### 2. CPU Monitoring

Checks CPU load averages to understand the processing workload of the system and identify unusually high system load.

**Commands:** `nproc`, `awk`

**File:** `/proc/loadavg`

**Warning:** Displays an alert when the 1-minute load average exceeds the available CPU core count.

### 3. RAM and Swap Monitoring

Displays RAM and swap memory information and calculates RAM usage as a percentage.

**Commands:** `free`, `awk`

**Warning:** Displays an alert when RAM usage exceeds 80%.

### 4. Disk Usage Monitoring

Checks root filesystem usage and displays disk space information.

**Commands:** `df`, `awk`

### 5. Disk Usage Warning

Checks root filesystem usage against an 80% warning threshold.

Displays a warning when disk usage exceeds the threshold. Otherwise, reports that disk usage is normal.

**Bash concepts:** Variables, command substitution and conditional statements.

### 6. Health Status Summary

Displays the status of three system resources:

- **RAM:** WARNING when usage exceeds 80%.
- **CPU:** WARNING when the 1-minute load average exceeds the available CPU core count.
- **Disk:** WARNING when root filesystem usage exceeds 80%.

An overall health status is generated:

- **HEALTHY:** All three resources are normal.
- **WARNING:** At least one resource has a warning.

**Output:** Currently displayed in the terminal.

**Future Report Location:** `reports/health-report.txt`

## Tools Used

- **Bash:** Automates system monitoring tasks.
- **AWK:** Extracts and calculates information.
- **free:** Displays RAM and swap information.
- **df:** Displays filesystem disk usage.
- **nproc:** Displays available processing units.
- **/proc/loadavg:** Provides CPU load average information.


---


**Development Status:** Part 1 – System Health Monitoring is completed and tested. All seven modules will be connected through the main administration toolkit after individual module development is completed.
