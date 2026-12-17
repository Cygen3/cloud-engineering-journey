#!/usr/bin/env bash

# Part 7: Reporting and Integration
# Purpose: Generate and save system health reports.

set -euo pipefail

# Find the project directory automatically.
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Set the reports directory.
REPORT_DIR="$PROJECT_DIR/reports"

# Create the reports directory if it does not exist.
mkdir -p "$REPORT_DIR"

# Generate the current date and time.
REPORT_DATE="$(date '+%Y-%m-%d_%H-%M-%S')"

# Create the report filename.
REPORT_FILE="health-report-$REPORT_DATE.txt"

# Generate and save the system health report.
bash "$PROJECT_DIR/scripts/system-health.sh" > "$REPORT_DIR/$REPORT_FILE"

# Display the report location.
echo "System health report created successfully."
echo "Report location: $REPORT_DIR/$REPORT_FILE"
