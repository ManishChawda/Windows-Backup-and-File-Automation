# Windows Backup and File Automation

A collection of Windows batch and PowerShell scripts for folder and file management, reporting, and remote backup automation.

## Repository Contents

| Script | Purpose |
|---|---|
| `Folder-File-Counter.ps1` | Recursively counts folders and files and generates a CSV report. |
| `Single-Folder-Remote-Backup.bat` | Copies a single source folder to a remote Windows SMB share using Robocopy. |
| `Office-Remote-Backup-Sanitized.bat` | Demonstrates multi-folder remote backup from a Windows PC to a remote Windows SMB share. |

## Features

- Recursive folder and file counting.
- CSV report generation.
- Remote SMB share connection and authentication.
- Single-folder and multi-folder backup using Robocopy.
- Robocopy logging and exit-code handling.
- Missing source-folder detection.
- Remote share disconnection after backup.

## Requirements

- Windows 10 or Windows 11.
- Windows PowerShell for the PowerShell script.
- Robocopy (included with Windows).
- Network connectivity to the destination Windows system.
- Appropriate SMB share and folder permissions.
- An authorised Windows account for remote authentication.

## Configuration

The backup scripts contain example configuration values.

Before using them:

1. Configure the local source folder.
2. Configure the remote SMB share.
3. Configure the destination folder.
4. Specify an authorised account.
5. Verify source and destination paths.
6. Confirm network connectivity and SMB permissions.

The published scripts use generic example folder names and should be adapted to the intended environment.

## Testing Status

Scripts are validated individually using isolated sample data and temporary directories.

| Script | Status | Validation |
|---|---|---|
| `Folder-File-Counter.ps1` | Tested | Recursive folder and file counts, CSV report generation, and report opening verified. |
| `Single-Folder-Remote-Backup.bat` | Tested | Remote SMB connection, Robocopy execution, file copying, exit-code handling, and share disconnection verified. |
| `Office-Remote-Backup-Sanitized.bat` | Pending | Multi-folder remote backup validation is in progress. |

### Testing Notes

- Tests use temporary sample folders and an isolated SMB share.
- Production photo, video, home, and office backup directories are not used for validation.
- The Office multi-folder script will be marked Tested only after successful execution and result verification.
- Testing status will be updated as each script completes validation.

## Safety Considerations

- Review all source and destination paths before execution.
- Use only authorised accounts and the minimum permissions required.
- Check the destination before running a backup because files with matching names may be overwritten.
- Review generated logs for errors.
- Generated reports and logs may contain sensitive file names or paths. Review them before sharing.
- Never publish passwords, private hostnames, internal IP addresses, or confidential directory structures.

## Robocopy Exit Codes

Robocopy uses several exit codes to report the outcome of a copy operation.

| Exit code | General meaning |
|---|---|
| 0 | No files copied; no differences detected. |
| 1 | Files copied successfully. |
| 2–7 | Non-failure statuses, including extra files or differences. |
| 8 or higher | At least one copy failure occurred. |

The backup scripts treat exit codes 8 and above as failures.

## Disclaimer

These scripts are provided as public examples for learning and administrative automation. Review and adapt them for your environment before operational use.

This repository is not a substitute for a tested backup strategy, monitoring, or recovery procedures.