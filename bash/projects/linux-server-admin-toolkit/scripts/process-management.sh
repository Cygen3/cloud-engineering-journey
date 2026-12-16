#!/usr/bin/env bash

# Part 3: Process Management
# Purpose: Manage and inspect Linux processes.

# Display banner.
show_banner(){
	echo ""
	echo "================================="
	echo "	PROCESS MANAGEMENTS"
	echo "================================="
}

# Function: list_processes
# Purpose: Display running processes.

list_proces(){
	echo ""
	echo " PROCESS LIST"
	echo "----------------------"
	ps aux
}

# Function: search_process
# Purpose: Search for a process by name.

search_proces(){
	echo ""
	read -rp "Enetr Process name on Running Process List: " process_name
	echo ""
	echo "==================== SEARCHE DETAILS ================"
	ps aux | grep -i "$process_name"
}

# Function: check_process
# Purpose: Display details of a process using its PID.

check_proces(){
	echo ""
	read -rp "Enter Process ID (PID): " process_id
	echo ""
	echo "=================== PROCESS DRTAILS ==================="
	ps -p "$process_id" -f
}

# Function: stop_process
# Purpose: Stop a process after user confirmation.

stop_proces(){
	echo ""
	read -rp "Enter Process ID (PID) to stop: " process_id
	echo ""
	echo "=================== TERMINATED PROCESS ==================="

	if ! [[ "$process_id" =~ ^[0-9]+$ ]] || [[ "$process_id" -eq 0 ]]; then
		echo "Invalid PID."
		return 1
	fi

	if ! ps -p "$process_id" > /dev/null; then
		echo "Process not found."
		return 1
	fi

	echo ""
	read -rp "Are you sure you want to stop PID $process_id? (y/n): " confirmation

	if [[ "$confirmation" == "y" || "$confirmation" == "Y" ]]; then
		kill "$process_id"
		echo "Termination singal sent to PID $process_id."
	else
		echo "Process Termination cancelled."
	fi
}

# Main Menu
# Purpose: Connect all process management functions.

while true; do
	echo ""
	echo "========================================="
	echo "	PROCESS MANAGEMENT"
	echo "========================================="
	echo "1. List Running Process"
	echo "2. Search Process"
	echo "3. Check Process by PID"
	echo "4. Stop Process"
	echo "5. Exit"
	echo "========================================="

	read -rp "Choose an option: " choice

	case "$choice" in

		1)list_proces
		;;

		2)search_proces
		;;

		3)check_proces
		;;

		4)stop_proces
		;;

		5)
			echo "Existing Process Management"
			break
			;;
		*)
			echo "Invalid option. Please try again."
			;;
	esac
done

