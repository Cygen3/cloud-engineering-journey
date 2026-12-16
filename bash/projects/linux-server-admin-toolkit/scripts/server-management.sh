#!/usr/bin/env bash

# Part 2: Server Management
# Purpose: Display basic server informations

# Display the SERVER MANAGEMENT

show_display(){
	echo "==================================="
	echo "	SERVER MANAGEMENT"
	echo "==================================="
}

# Function: show_hostname
# Purpose: Display the server hostname.
# Command: hostname
# How it works: Prints the name assigned to this machine.

show_hostname(){
	echo ""
	echo " SERVER HOSTNAME"
	echo "-------------------"
	echo "System Hostname: $(hostname)"
}

# Function: show_os
# Purpose: Display operating system information.
# Command: grep
# How it works: Reads the OS name and version from /etc/os-release.

show_os(){
	echo ""
	echo " OPERATING SYSTEM"
	echo "-------------------"
	echo "Operating System: $(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2)"
}

# Function: show_uptime
# Purpose: Display how long the server has been running.
# Command: uptime
# How it works: Shows system running time and load averages.

show_uptime(){
	echo ""
	echo " SYSTEM UPTIME"
	echo "-------------------"
	echo "System Last boot running time: $(uptime -p)"
}

# Function: show_ip
# Purpose: Display the server's IP address.
# Command: hostname
# How it works: Displays IP addresses assigned to the machine.

show_ip(){
	echo ""
	echo " IP ADDRESS"
	echo "-------------------"
	echo "Server IP Address: $(hostname -I)"
}

# Function: show_datetime
# Purpose: Display the current server date and time.
# Command: date
# How it works: Displays the current system date, time and timezone

show_datetime(){
	echo ""
	echo " SERVER DATE"
	echo "-------------------"
	echo "Server Date and Time: $(date)"
}

show_summary(){
	echo ""
	echo "=============================================="
	echo "	COMPLETED INFORMATION"
	echo "=============================================="
}

show_display
show_hostname
show_os
show_uptime
show_ip
show_datetime
show_summary
