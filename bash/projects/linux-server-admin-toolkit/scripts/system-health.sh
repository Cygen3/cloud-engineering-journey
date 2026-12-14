#!/usr/bin/env bash
# System Information collector

set -euo pipefail

sys_info=(
	"$(date)"
	"$(hostname)"
	"$(whoami)"
	"$(uptime)"
	"$(free -h)"
	"$(df -h /)"
)

design_sys(){
	echo "====================================="
	echo " SYSTEM HEALTH REPORT"
	echo "====================================="
}

design_end(){
	echo "====================================="
	echo " REPORT COMPLETED"
	echo "====================================="
}

date_info() {
	echo ""
	echo "Current System date: ${sys_info[0]}"
}

host_user_info() {
	echo " SYSTEM INFORMATION"
        echo "--------------------"
	echo "Computer | Server name: ${sys_info[1]}"
	echo "Current User name is: ${sys_info[2]}"
}

up_info(){
	echo " UPTIME INFORMATION"
	echo "--------------------"
	echo "System running time is: ${sys_info[3]}"
}

mem_info(){
	ram_usage=$(free | awk '/Mem:/ {printf "%.2f",($3/$2)*100}')
	echo " MEMORY INFORMATION"
        echo "--------------------"
	echo "RAM AND SWAP USAGE:"
	echo "${sys_info[4]}" | awk 'NR==2 {print "Total RAM:", $2, "| Used RAM:", $3, "| Available RAM:", $7}'
	echo "RAM usage: ${ram_usage}%"
	if awk -v usage="$ram_usage" 'BEGIN {exit !(usage>80)}'; then
		ram_status="WARNING"
		echo "Alert! RAM usage is high"
	else
		ram_status="NORMAL"
		echo "RAM usage is normal"
	fi
	echo ""
	echo "SWAP INFORMATION:"
	echo "${sys_info[4]}" | awk 'NR==3 {print "Total Swap:", $2, "| Used Swap:", $3, "| Free Swap:", $4}'
}

cpu_load_info(){
	cpu_count=$(nproc)
	echo " CPU LOAD INFORMATION"
	echo "-----------------------"
	echo "CPU core: ${cpu_count}"
	load_1min=$(awk '{print $1}' /proc/loadavg)
	load_5min=$(awk '{print $2}' /proc/loadavg)
	load_15min=$(awk '{print $3}' /proc/loadavg)
	echo "1-minute Load Average: $load_1min"
	echo "5-minute Load Average: $load_5min"
	echo "15-minute Load Average: $load_15min"
	if awk -v load_avg="$load_1min" -v cores="$cpu_count" 'BEGIN {exit !(load_avg>cores)}'; then
		cpu_status="WARNING"
		echo "WARNING: CPU load is high"
	else
		cpu_status="NORMAL"
		echo "CPU load is normal"
	fi
}

dis_info(){
	echo " DISK INFORMATION"
        echo "--------------------"
	echo "FILESYSTEM DISK USAGE:"
	echo ""
	echo "${sys_info[5]}"
	echo ""
	echo "ROOT FILESYSTEM SUMMARY:"
	disk_usage=$(echo "${sys_info[5]}" | awk '$6 == "/" {gsub(/%/, "", $5); print $5}')
	if [ "$disk_usage" -gt 80 ]; then
		disk_status="WARNING"
		echo "WARNING: Disk usage is high!"
	else
		disk_status="NORMAL"
		echo "Disk usage is normal."
	fi
	echo "${sys_info[5]}" | awk '$6 == "/" {print "Total:", $2, "| Used:", $3, "| Available:", $4, "| Usage:", $5}'
}

health_summary(){
	echo ""
	echo "======================================"
	echo " ALERT SUMMARY"
	echo "======================================"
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
}





design_sys
date_info

echo ""
host_user_info

echo ""
up_info

echo ""
mem_info

echo ""
cpu_load_info

echo ""
dis_info

health_summary

echo ""
design_end
