# Part 1 – System Health Monitoring

## Overview

This part focuses on monitoring Linux system resources using Bash scripting. It helps administrators understand server performance, resource usage and basic system health.

## System Monitoring Areas

### 1. System Information

Collects basic system details, such as hostname, operating system, kernel version and uptime. This helps administrators identify and understand the server environment.

**Commands:** `hostname`, `uname`, `uptime`

### 2. CPU Monitoring

Checks CPU load to understand the processing workload of the system and identify unusually high system load.

**Command:** `uptime`

**Warning:** Displays an alert when the 1-minute load average exceeds the available CPU core count.

### 3. RAM and Swap Monitoring

Checks total, used and available RAM and swap memory. This helps identify memory consumption and possible memory shortages.

**Commands:** `free`, `awk`

**Warning:** Displays an alert when RAM usage exceeds 80%.

### 4. Disk Usage Monitoring

Checks total, used and available filesystem storage, including root filesystem usage. This helps identify low disk space.

**Commands:** `df`, `awk`

### 5. Disk Usage Warning

Checks root filesystem usage against an 80% warning threshold.
Displays a warning when disk usage exceeds the threshold.
Otherwise, reports that disk usage is normal.

**Commands:** `df`, `awk`

**Bash concepts:** Variables, command substitution and conditional statements.

## Tools Used

- **Bash:** Automates system monitoring tasks.
- **AWK:** Extracts and formats information from command output.

---

**Development Status:** This project is currently under development. We will update this documentation as we implement and complete the remaining features.
