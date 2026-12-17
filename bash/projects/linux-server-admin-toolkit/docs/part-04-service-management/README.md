
# Part 4 — Service Management

## 1. Overview

The Service Management module is used to manage Linux services through systemd.

It provides a simple menu to list services, check service status, start services, stop services, and restart services.

## 2. Script Location

`scripts/service-management.sh`

## 3. Features

The script provides six menu options:

1. List Services
2. Check Service Status
3. Start Service
4. Stop Service
5. Restart Service
6. Exit

## 4. Linux Commands Used

### systemctl list-units

Lists currently loaded service units.

```bash
systemctl list-units --type=service --no-pager
```

### systemctl status

Displays the current status of a selected service.

```bash
systemctl status ssh --no-pager
```

### systemctl start

Starts a service.

```bash
sudo systemctl start potu-demo.service
```

### systemctl stop

Stops a service.

```bash
sudo systemctl stop potu-demo.service
```

### systemctl restart

Restarts a service.

```bash
sudo systemctl restart potu-demo.service
```

## 5. Understanding Service States

- `active (running)` — The service is currently running.
- `active (exited)` — A service task completed successfully; it may not have a continuously running process.
- `inactive (dead)` — The service is not currently running.
- `failed` — The service encountered an error.

Other useful service information:

- `enabled` — Configured to start automatically at boot.
- `disabled` — Not configured to start automatically at boot.

## 6. Safe Testing

A temporary practice service named `potu-demo.service` was created for testing.

It uses:

```bash
/usr/bin/sleep 300
```

This allowed us to practise starting, stopping, restarting, and checking a service without interfering with important system services.

## 7. Bash Concepts Used

- Functions
- `read -rp`
- `case` statements
- `while` loops
- Conditional statements
- Variables
- `set -euo pipefail`
- `|| true` for handling a non-zero status result without terminating the menu

## 8. Testing Results

All six menu options were tested successfully.

The module was tested using `potu-demo.service`.

The inactive service status was also tested to confirm that the menu continues running.

## 9. Development Status

Part 4 — Service Management is completed and tested.

The module will be connected to the main administration toolkit after individual module development is completed.
