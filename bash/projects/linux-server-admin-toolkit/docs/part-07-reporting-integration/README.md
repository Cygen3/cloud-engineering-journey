# Part 7: Reporting and Integration

## 1. Project Overview

The Reporting and Integration module generates system health reports using the existing System Health Monitoring script.

It saves each report inside the project's reports directory with a timestamped filename.

## 2. Script Location

```
scripts/report-management.sh
```

## 3. Report Storage

Generated reports are saved inside:

```
reports/
```

Each report has a timestamped filename.

Example:

```
health-report-2026-12-17_16-58-04.txt
```

Existing reports are preserved.

## 4. Main Features

- Automatically detects the project directory.
- Creates the reports directory if it does not exist.
- Generates a timestamped filename.
- Runs the existing system health script.
- Saves system health information into a report file.
- Displays the report location.

## 5. Commands Used

| Command    | Purpose                           |
|------------|-----------------------------------|
| `dirname`  | Gets the script directory         |
| `cd`       | Changes directory                 |
| `pwd`      | Displays the current directory    |
| `date`     | Generates the timestamp           |
| `mkdir -p` | Creates the reports directory     |
| `bash`     | Executes the system health script |
| `>`        | Redirects output into a file      |
| `echo`     | Displays messages                 |

## 6. Bash Concepts

- Variables store project and report paths.
- Command substitution `$()` captures command output.
- `BASH_SOURCE[0]` identifies the current script.
- Timestamp formatting creates unique report filenames.
- Output redirection saves command output into a file.
- `set -euo pipefail` helps detect script errors.

## 7. Testing

The following tests were completed:

1. Bash syntax check using `bash -n`.
2. Executed the reporting script successfully.
3. Generated a timestamped health report.
4. Verified the report file in the reports directory.
5. Checked the saved report contents.
6. Confirmed RAM, CPU, disk and overall health information.

## 8. Test Results

Overall system health status during testing:

```
HEALTHY
```

The generated report contained system information, resource usage and alert summary.

## 9. Development Status

Part 7: Reporting and Integration — Completed.

The module reuses the existing System Health Monitoring script without modifying it.
