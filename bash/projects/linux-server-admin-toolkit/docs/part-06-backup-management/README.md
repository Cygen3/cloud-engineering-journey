
# Part 6 — Backup Management

## 1. Overview

The Backup Management module creates compressed backups of the project's scripts directory.

It uses Bash scripting and the Linux `tar` command to create and verify backup archives.

## 2. Project Files

- `scripts/backup-management.sh` — Backup management script.
- `backups/` — Stores backup archives.

## 3. Features

- Automatically detects the project directory.
- Creates the backup directory if it does not exist.
- Generates timestamped backup filenames.
- Creates compressed `.tar.gz` archives.
- Verifies backup archives.
- Displays success and error messages.

## 4. Commands Used

### tar

Creates a compressed backup archive.

```bash
tar -czf backup.tar.gz scripts/
```

- `-c` — Create an archive.
- `-z` — Compress using gzip.
- `-f` — Specify the archive filename.

### date

Generates a timestamp.

```bash
date '+%Y-%m-%d_%H-%M-%S'
```

### mkdir

Creates a directory if it does not exist.

```bash
mkdir -p backups/
```

### tar -tzf

Lists archive contents and helps verify the archive.

```bash
tar -tzf backup.tar.gz
```

## 5. Bash Concepts Learned

- Variables
- Command substitution using `$()`
- Functions
- `if`, `then`, and `else`
- Return status using `return 1`
- Exit status using `$?`
- Project directory detection
- Error handling
- Timestamped filenames

## 6. Backup Process

1. Detect the project directory.
2. Identify the source and backup directories.
3. Generate a timestamp.
4. Create a unique backup filename.
5. Create the compressed archive.
6. Verify the archive.
7. Display the result.

## 7. Testing

The following tests were performed:

- Bash syntax check using `bash -n`.
- Created a manual backup.
- Created automated timestamped backups.
- Listed archive contents.
- Verified archive integrity.
- Confirmed successful backup execution.

## 8. Backup Location

All backup archives are stored in:

```text
backups/
```

Example:

```text
scripts-backup-2026-12-17_16-14-27.tar.gz
```

## 9. Development Status

**Part 6 — Backup Management: Completed**

The module successfully creates and verifies compressed backups of the project's scripts directory.
