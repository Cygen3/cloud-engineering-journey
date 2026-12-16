
# Part 3 – Process Management

## 1. Purpose

The Process Management module is designed to inspect, search, check, and safely stop Linux processes using Bash scripting.

## 2. Features

- List all running processes.
- Search processes by name.
- Check process details using PID.
- Stop a process after user confirmation.
- Interactive menu for process management.

## 3. Linux Commands Used

| Command   | Purpose                                   |
|-----------|-------------------------------------------|
| `ps aux`  | Display running processes                 |
| `grep -i` | Search processes without case sensitivity |
| `ps -p`   | Display a specific process                |
| `kill`    | Send a termination signal to a process    |

## 4. Bash Concepts Used

- Functions
- Variables
- `read -rp`
- `if` conditions
- Regular expressions
- `while` loop
- `case` statement
- `break`
- User confirmation

## 5. Testing

The following features were tested:

- Process listing
- Process searching
- Process details using PID
- Process termination with confirmation
- Invalid PID handling
- Menu exit

A temporary test process was used to verify process termination safely.

## 6. Development Status

Part 3 – Process Management is completed and tested. The module provides basic process inspection and management through an interactive Bash menu.

All seven modules will be connected through the main administration toolkit after individual module development is completed.
