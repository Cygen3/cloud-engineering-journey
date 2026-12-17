
# Linux Server Administration Toolkit

## 1. Project Overview

The Admin Toolkit is the main menu that connects all seven Linux administration modules.

It provides one central interface to access system health, server, process, service, log, backup and reporting management.

## 2. Main Script

```text
scripts/admin-toolkit.sh
```

## 3. Main Menu Options

| Option | Module                    | Purpose                                       |
|--------|---------------------------|-----------------------------------------------|
| 1      | System Health Monitoring  | Check RAM, CPU and disk usage                 |
| 2      | Server Management         | Display server information                    |
| 3      | Process Management        | List, search, check and stop processes        |
| 4      | Service Management        | List, check, start, stop and restart services |
| 5      | Log Management            | Display the latest 20 log entries             |
| 6      | Backup Management         | Create and verify a scripts backup            |
| 7      | Reporting and Integration | Generate a timestamped health report          |
| 0      | Exit                      | Exit the toolkit                              |

## 4. Main Features

- Automatically detects the project directory.
- Loads logging functions from logger.sh.
- Displays a central administration menu.
- Connects all seven project modules.
- Records menu activity in the server log.
- Displays recent log entries.
- Handles invalid menu selections.
- Supports returning to the main menu after module execution.

## 5. Bash Concepts Used

- Variables and project paths.
- Command substitution.
- BASH_SOURCE.
- Functions.
- Source command.
- While loop.
- Case statement.
- Conditional statements.
- Logging functions.
- Script execution using bash.

## 6. Testing

The following tests were completed:

1. Bash syntax validation using bash -n.
2. System Health Monitoring integration.
3. Server Management integration.
4. Process Management integration.
5. Service Management integration.
6. Log Management integration.
7. Backup Management integration.
8. Report generation integration.
9. Main menu exit operation.

## 7. Development Status

Admin Toolkit Integration: Completed.

All seven administration modules are connected through the main menu.
