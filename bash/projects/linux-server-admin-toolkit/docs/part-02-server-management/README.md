# Part 2 – Server Management

## Overview

This part focuses on collecting basic Linux server information using Bash scripting. It helps administrators identify the server and understand its current system details.

## Server Information

### 1. Hostname

Displays the name assigned to the server.

**Command:** `hostname`

### 2. Operating System Information

Displays the Linux distribution name and version.

**File:** `/etc/os-release`

**Commands:** `grep`, `cut`

### 3. System Uptime

Displays how long the server has been running.

**Command:** `uptime -p`

### 4. IP Address

Displays the IP address assigned to the server.

**Command:** `hostname -I`

### 5. Date and Time

Displays the current server date, time and timezone.

**Command:** `date`

## Tools and Bash Concepts Used

- **Bash:** Automates server information collection.
- **Functions:** Organize commands into reusable blocks.
- **Command Substitution:** Captures command output using `$(...)`.
- **grep:** Searches for matching text.
- **cut:** Extracts selected text fields.

## Script File

`scripts/server-management.sh`

## Output

Displays hostname, operating system, uptime, IP address and date/time in the terminal.

---

**Development Status:** Part 2 – Server Management is completed and tested. All seven modules will be connected through the main administration toolkit after individual module development is completed.
