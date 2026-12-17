#!/usr/bin/env bash

# Linux Server Administration Toolkit
# Main Admin Menu

set -euo pipefail

# Find the project directory automatically.
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Load logging functions.
source "$PROJECT_DIR/scripts/logger.sh"

# Set project directories.
LOG_DIR="$PROJECT_DIR/logs"
BACKUP_DIR="$PROJECT_DIR/backups"
REPORT_DIR="$PROJECT_DIR/reports"

# Function: show_banner
# Purpose: Display the toolkit heading.

show_banner() {
    echo "====================================="
    echo " LINUX SERVER ADMINISTRATION TOOLKIT"
    echo "====================================="
}

# Function: show_menu
# Purpose: Display all available toolkit options.

show_menu() {
    echo ""
    echo "1. System Health Check"
    echo "2. Server Management"
    echo "3. Process Management"
    echo "4. Service Management"
    echo "5. Log Management"
    echo "6. Backup Management"
    echo "7. Generate Report"
    echo "0. Exit"
    echo "====================================="
}

# Function: run_log_management
# Purpose: Display recent entries from the server log.

run_log_management() {
    echo ""
    echo "========== LOG MANAGEMENT =========="

    if [[ -f "$LOG_FILE" ]]; then
        tail -n 20 "$LOG_FILE"
    else
        echo "No log file found."
    fi
}

# Function: main
# Purpose: Control the main menu and launch toolkit modules.

main() {

    log_info "Admin toolkit started"

    while true; do

        show_banner
        show_menu

        read -r -p "Select an option: " choice

        case "$choice" in

            1)
                log_info "System health check selected"
                bash "$PROJECT_DIR/scripts/system-health.sh"
                ;;

            2)
                log_info "Server management selected"
                bash "$PROJECT_DIR/scripts/server-management.sh"
                ;;

            3)
                log_info "Process management selected"
                bash "$PROJECT_DIR/scripts/process-management.sh"
                ;;

            4)
                log_info "Service management selected"
                bash "$PROJECT_DIR/scripts/service-management.sh"
                ;;

            5)
                log_info "Log management selected"
                run_log_management
                ;;

            6)
                log_info "Backup management selected"
                bash "$PROJECT_DIR/scripts/backup-management.sh"
                ;;

            7)
                log_info "Report generation selected"
                bash "$PROJECT_DIR/scripts/report-management.sh"
                ;;

            0)
                log_info "Admin toolkit exited"
                echo "Exiting Linux Server Administration Toolkit."
                break
                ;;

            *)
                log_warning "Invalid menu option: $choice"
                echo "Invalid or unavailable option: $choice"
                ;;

        esac

    done
}

# Start the toolkit.
main "$@"
