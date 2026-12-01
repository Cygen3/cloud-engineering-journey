mkdir -p labs

cat > labs/lesson-20.md <<'EOF'
# Lesson 20 - Bash Debugging and Error Handling

## Project: Linux Script Health Checker

### What I learned
- Bash syntax checking (bash -n)
- Debugging (bash -x)
- Exit codes and error handling
- set -e, set -u and pipefail
- Bash conditions and validation

### Project features
- Checks home directory
- Checks required commands
- Monitors disk usage
- Counts passed, failed and warning checks
- Displays final health report
- Returns appropriate exit codes

### Run the project
bash script-health-checker.bash

### Check syntax
bash -n script-health-checker.bash

### Environment
Ubuntu 26.04 LTS - WSL2
Shell: Bash
EOF
