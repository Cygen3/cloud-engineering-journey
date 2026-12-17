# Part 5 — Log Management

## 1. Overview

The Log Management module is used to record important events in the Linux server.

It provides three simple logging functions to record information, warning messages, and error messages in a log file.

## 2. Script Location

`scripts/logger.sh`

## 3. Features

The script provides three logging functions:

1. Log Information
2. Log Warning
3. Log Error

Each log entry includes a date, time, log level, and message.

The script also creates the logs directory automatically if it does not exist.

## 4. Linux Commands Used

### date

Displays the current date and time in a specified format.

```bash
date '+%Y-%m-%d %H:%M:%S'
```

### mkdir -p

Creates the logs directory if it does not exist.

```bash
mkdir -p "$LOG_DIR"
```

### echo

Writes a log message into the log file.

```bash
echo "INFO | Server started" >> "$LOG_FILE"
```

### tail

Displays the last lines of the log file.

```bash
tail -n 3 logs/server.log
```

## 5. Understanding Log Levels

- `INFO` — Records normal information about server activities.
- `WARNING` — Records situations that may need attention.
- `ERROR` — Records errors or failures that need investigation.

## 6. Log File

All log messages are stored in:

`logs/server.log`

Example:

```text
2026-12-17 14:37:28 | INFO | Logger test: INFO
```

The `>>` operator appends new messages without removing existing log entries.

## 7. Bash Concepts Used

- Variables
- Functions
- `local` variables
- Function arguments (`$*`)
- Command substitution (`$(...)`)
- `BASH_SOURCE`
- `dirname`
- `pwd`
- Output redirection (`>>`)
- `mkdir -p`

## 8. Testing Results

Bash syntax was checked using `bash -n`.

All three logging functions were tested successfully.

The log file was checked to confirm that INFO, WARNING, and ERROR messages were recorded.

## 9. Development Status

Part 5 — Log Management is completed and tested.

The module will be connected to the main administration toolkit after individual module development is completed.
