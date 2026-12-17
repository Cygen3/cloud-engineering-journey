#!/usr/bin/env bash

# Linux Server Administration Toolkit
# Backup Management Module

set -euo pipefail

# Project directory
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Backup directory
BACKUP_DIR="$PROJECT_DIR/backups"

# Source directory
SOURCE_DIR="$PROJECT_DIR/scripts"

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR"

# Function: create_backup
# Purpose: Create a compressed backup of the scripts directory.

# Function: create_backup
# Purpose: Create and verify a compressed backup of the scripts directory.

create_backup() {
	# Generate timestamp
	BACKUP_DATE="$(date '+%Y-%m-%d_%H-%M-%S')"

	# Create backup filename
	BACKUP_FILE="scripts-backup-$BACKUP_DATE.tar.gz"

	# Create compressed backup
	if tar -czf "$BACKUP_DIR/$BACKUP_FILE" -C "$PROJECT_DIR" "$(basename "$SOURCE_DIR")"; then

	# Verify backup archive
	if tar -tzf "$BACKUP_DIR/$BACKUP_FILE" > /dev/null; then
		echo "Backup created and verified successfully: $BACKUP_FILE"
	else
		echo "ERROR: Backup verification failed."
		return 1
	fi

	else
		echo "ERROR: Backup creation failed."
		return 1
	fi
}


# Main execution
create_backup
