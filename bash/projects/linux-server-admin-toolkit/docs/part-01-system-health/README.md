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

### 6. Health Report Generation

Generates a system health report automatically using the Bash administration script. The report collects system information, CPU load, RAM and Swap usage, and disk usage.

**Report Location:** `reports/health-report.txt`

**Commands and tools:**
- `echo` – Displays report headings and information.
- `>` – Saves script output to a file, replacing its previous contents.
- `cat` – Displays the generated report.
- `tail` – Displays the last lines of the report.

**Health Status Monitoring:**

The script stores the status of three system resources:

- **RAM:** Displays WARNING when usage exceeds 80%.
- **CPU:** Displays WARNING when the 1-minute load average exceeds the available CPU core count.
- **Disk:** Displays WARNING when root filesystem usage exceeds 80%.

An overall health status is generated:

- **HEALTHY:** All three resources are normal.
- **WARNING:** At least one resource has a warning.

The report is generated automatically by executing the main system health script.

## Tools Used

- **Bash:** Automates system monitoring tasks.
- **AWK:** Extracts and formats information from command output.

---

**Development Status:** This project is currently under development. We will update this documentation as we implement and complete the remaining features.
