#!/usr/bin/env bash

#set error checking

# Linux script Health checker
set -euo pipefail
passed=0
failed=0
warning=0
echo "=================================="
echo "	LINUX HEALTH CHECKER	"
echo "=================================="


echo "Check start"
echo "Current User: $(whoami)"
echo "Host name: $(hostname)"
echo "Date: $(date)"

echo "==================================="

echo "CHECK 1: HOME DIRCTORY"

if [[ -d "$HOME" ]]; then
	echo "PASS: Home directory exists"
	echo "Location: $HOME"
	((passed+=1))
else
	echo "FAIL: Home directory not found"
	((failed+=1))
fi

echo "===================================="
echo "CHECK 2: REQUIRED COMMAND"

if command -v df >/dev/null 2>&1; then
	echo "PASS: df command is available"
	((passed+=1))
else
	echo "FAIL: df command is missing"
	((failed+=1))
fi

echo "===================================="
echo "CHECK 3: DISK SPACE"

if disk_info=$(df -h "$HOME"); then
    echo "$disk_info"
    echo "PASS: Disk information retrieved"
    ((passed+=1))
else
    echo "FAIL: Unable to check disk space"
    ((failed+=1))
    disk_info=""
fi

if [[ -n "$disk_info" ]]; then
    disk_usage=$(awk 'NR==2 {print $5}' <<< "$disk_info" | tr -d '%')

    	if [[ ! "$disk_usage" =~ ^[0-9]+$ ]]; then
        	echo "FAIL: Unable to determine disk usage"
        	((failed+=1))
    	else
        	echo "Disk Usage: ${disk_usage}%"

        	if [[ "$disk_usage" -ge 80 ]]; then
            		echo "WARNING: Disk usage is high!"
            		((warning+=1))
        	else
            		echo "PASS: Disk usage is within limits"
        	fi
    	fi
fi


echo "===================================="
echo "	FINAL HEALTH REPORT"
echo "===================================="
echo "Passed Checks: $passed"
echo "Failed Checks: $failed"
echo "Warnings: $warning"

if [[ "$failed" -eq 0 ]]; then
	echo "Overall Status: HEALTHY"
else
	echo "Overall Status: UNHEALTHY"
fi

echo "===================================="
echo "Health check Completed"

if [[ "$failed" -eq 0 ]]; then
    exit 0
else
    exit 1
fi
