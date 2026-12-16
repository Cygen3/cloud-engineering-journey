#!/usr/bin/env bash
# Part 1: System Health Monitoring
# Purpose: Check RAM, CPU load, and disk usage.

set -euo pipefail

# Store the health status of each resource.
ram_status="NORMAL"
cpu_status="NORMAL"
disk_status="NORMAL"


# Function: show_header
# Purpose: Display basic system information.
# Commands: date, hostname, whoami, uptime.
# How it works: Collects and displays the current system details.
show_header() {
    echo "====================================="
    echo "       SYSTEM HEALTH REPORT"
    echo "====================================="
    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "User: $(whoami)"
    echo ""
    echo "UPTIME:"
    uptime
}


# Function: check_memory
# Purpose: Check RAM and swap usage.
# Commands: free, awk.
# How it works: free displays memory information.
# awk calculates RAM usage as a percentage.
check_memory() {
    echo ""
    echo "MEMORY INFORMATION"
    echo "--------------------"

    free -h

    # Calculate RAM usage percentage.
    ram_usage=$(free | awk '/Mem:/ {printf "%.1f", ($3/$2)*100}')

    echo "RAM usage: ${ram_usage}%"

    # Warn when RAM usage is above 80%.
    if awk -v usage="$ram_usage" 'BEGIN {exit !(usage > 80)}'; then
        ram_status="WARNING"
        echo "WARNING: RAM usage is high"
    else
        echo "RAM usage is normal"
    fi
}


# Function: check_cpu
# Purpose: Check CPU load averages.
# Commands: nproc, awk, /proc/loadavg.
# How it works: Gets CPU core count and load averages.
# Compares the 1-minute load average with the CPU core count.
check_cpu() {
    echo ""
    echo "CPU LOAD INFORMATION"
    echo "--------------------"

    # Find the number of CPU cores.
    cpu_cores=$(nproc)

    # Read the 1, 5, and 15-minute load averages.

    load_1=$(awk '{print $1}' /proc/loadavg)
    load_5=$(awk '{print $2}' /proc/loadavg)
    load_15=$(awk '{print $3}' /proc/loadavg)
    echo "CPU cores: $cpu_cores"
    echo "1-minute load average: $load_1"
    echo "5-minute load average: $load_5"
    echo "15-minute load average: $load_15"

    # Warn if 1-minute load is higher than CPU core count.
    if awk -v cpu_load="$load_1" -v cores="$cpu_cores" \
        'BEGIN {exit !(cpu_load > cores)}'; then
        cpu_status="WARNING"
        echo "WARNING: CPU load is high"
    else
        echo "CPU load is normal"
    fi
}


# Function: check_disk
# Purpose: Check root filesystem disk usage.
# Commands: df, awk.
# How it works: df displays disk usage.
# awk extracts the root filesystem usage percentage.
check_disk() {
    echo ""
    echo "DISK INFORMATION"
    echo "--------------------"

    # Display root filesystem disk information.
    df -h /

    # Extract disk usage percentage without the % symbol.
    disk_usage=$(df -P / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')

    echo "Root disk usage: ${disk_usage}%"

    # Warn when disk usage is above 80%.
    if (( disk_usage > 80 )); then
        disk_status="WARNING"
        echo "WARNING: Disk usage is high"
    else
        echo "Disk usage is normal"
    fi
}


# Function: show_summary
# Purpose: Display individual and overall health status.
# Commands: echo, if, [[ ]].
# How it works: Checks RAM, CPU, and disk status.
# If any resource has a warning, overall status becomes WARNING.
show_summary() {
    echo ""
    echo "====================================="
    echo "           ALERT SUMMARY"
    echo "====================================="

    echo "RAM: $ram_status"
    echo "CPU: $cpu_status"
    echo "DISK: $disk_status"

    if [[ "$ram_status" == "WARNING" || "$cpu_status" == "WARNING" || "$disk_status" == "WARNING" ]]; then
        overall_status="WARNING"
    else
        overall_status="HEALTHY"
    fi

    echo ""
    echo "OVERALL STATUS: $overall_status"
    echo "====================================="
    echo "         REPORT COMPLETED"
    echo "====================================="
}


# Main program: Run all monitoring functions in order.
show_header
check_memory
check_cpu
check_disk
show_summary
