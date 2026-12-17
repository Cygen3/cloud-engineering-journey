#!/usr/bin/env bash

set -euo pipefail

# Function: show_banner
# Purpose: Display the service management application banner.

show_banner(){
	echo ""
	echo "=================================="
	echo "	SERVICE MANAGEMENT"
	echo "=================================="
}

# Function: read_choice
# Purpose: Read the user's menu selection.

read_choice(){

	# Ask the user to select an option
	read -rp "Enter Your Choice: " choice
}

# Function: show_menu
# Purpose: Display the available service management options.

show_menu(){
	echo ""
	echo "1. List Services"
	echo "2. Check Service Status"
	echo "3. Start Service"
	echo "4. Stop Service"
	echo "5. Restart Service"
	echo "6. Exit"
	echo ""
}

# Function: handle_choice
# Purpose: Process the user's menu selection.

handle_choice(){

	case "$choice" in

		1)
			echo "--------------------------------"
			echo "Listing services..."
			echo "--------------------------------"
			systemctl list-units --type=service --no-pager
			echo ""
			;;
		2)
			# Ask the user for a service name
			read -rp "Enter a service name: " service_name
			echo "--------------------------------"
			echo "Checking service status..."
			echo "--------------------------------"
			systemctl status "$service_name" --no-pager || true
			echo ""
			;;
		3)
			# Ask the user for a service name
			read -rp "Enter a service name: " service_name
			echo "--------------------------------"
			echo "Starting service..."
			echo "--------------------------------"
			sudo systemctl start "$service_name"
			echo ""
			;;
		4)
			# Ask the user for stop a service name
			read -rp "Enter a service name: " service_name
			echo "--------------------------------"
			echo "Stopping service..."
			echo "--------------------------------"
			sudo systemctl stop "$service_name"
			echo ""
			;;
		5)
			# Ask the user for restart a service, service name

                        read -rp "Enter a service name to do restart: " service_name
			echo "--------------------------------"
			echo "Restarting service..."
			echo "--------------------------------"
			sudo systemctl restart "$service_name"
			echo ""
			;;
		6)
			echo "--------------------------------"
			echo "Exiting Service Management..."
			echo "--------------------------------"
			echo ""
			;;
		*)
			echo "--------------------------------------------------------------"
			echo "		Invalid Choice. Please try again."
			echo ""
	esac
}


# Function: main
# Purpose: Run the service management application.

main(){

	while true; do
		show_banner
		show_menu
		read_choice
		handle_choice

		if [[ "$choice" == "6" ]]; then
			break
		fi
	done
}


# Start the service management application
main
