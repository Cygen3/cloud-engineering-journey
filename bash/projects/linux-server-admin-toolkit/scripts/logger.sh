#!/usr/bin/env bash

# Linux Server Administration Toolkit
# Simple Logging Module

# Project directory

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Log directory and file

LOG_DIR="$PROJECT_DIR/logs"
LOG_FILE="$LOG_DIR/server.log"

# Create logs directory if it does not exist
mkdir -p "$LOG_DIR"

# Function: log_info
# Purpose: Record normal information in the log file.

log_info() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | INFO | $*" >> "$LOG_FILE"
}

# Function: log_warning
# Purpose: Record warning messages in the log file.

log_warning() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | WARNING | $*" >> "$LOG_FILE"
}

# Function: log_error
# Purpose: Record error messages in the log file.

log_error() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | ERROR | $*" >> "$LOG_FILE"
}

