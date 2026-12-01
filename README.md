# Windows Backup and File Automation

A collection of practical Windows administration scripts for backup operations, file management, reporting, and routine automation using PowerShell, Robocopy, and Windows batch scripting.

This repository is intended as a reusable reference for Windows system administrators and infrastructure professionals. Scripts are added after review and sanitization.

## Repository contents

### 1. PowerShell — Folder and File Counter

**Script:** `Folder-File-Counter.ps1`

Generates a CSV inventory report for a selected directory.

Features:
- Includes the selected root directory and its immediate subdirectories.
- Optionally includes the immediate subdirectories inside a named child directory. The default child-folder name is `Video Albums`.
- Recursively counts files and subdirectories within each reported directory.
- Exports results to CSV and can optionally open the report.

Requirements: Windows PowerShell 5.1 or PowerShell 7+, read access to the source directory, and write access to the report directory. No external modules are required.

Usage:

```powershell
.\Folder-File-Counter.ps1 `
    -RootPath "C:\Data\Photos" `
    -OutputFile "C:\Reports\Folder_Count_Report.csv"
```

Optional nested folder and automatic report opening:

```powershell
.\Folder-File-Counter.ps1 `
    -RootPath "C:\Data\Photos" `
    -OutputFile "C:\Reports\Folder_Count_Report.csv" `
    -NestedFolderName "Albums" `
    -OpenReport
```

CSV fields: `FolderName`, `FolderPath`, `SubFolders`, `Files`, and `TotalItems`. Counts are recursive; parent rows include descendant items, so summing all rows does not produce a unique overall total.

---

### 2. Windows Batch and Robocopy — Selective Remote Office Backup

**Script:** `Office-Remote-Backup-Sanitized.bat`

Copies six selected local folder locations to a remote Windows SMB share, for example over a VPN.

Features:
- Connects to an SMB share using `net use` and prompts for the password interactively.
- Copies the selected folders: `Office\CV`, `Office\Imp`, `Office\KB-Misc`, `Script`, `Sophos Connect VPN`, and `UiPath`.
- Uses Robocopy `/E`, `/Z`, `/COPY:DAT`, `/DCOPY:DAT`, `/R:2`, `/W:5`, `/MT:8`, `/XJ`, `/XF "~$*"`, `/TEE`, and `/LOG+`.
- Checks Robocopy return codes; 8 and above are treated as failures.
- Attempts to disconnect the remote share after the copy operations.

Before use, configure `SOURCE_ROOT`, `REMOTE_SHARE`, `DEST_ROOT`, `REMOTE_USER`, and the log path in the script. The source folders listed above must exist beneath `SOURCE_ROOT`.

Requirements: Windows, Robocopy, VPN/network connectivity where applicable, and permission to access and write to the remote SMB share.

---

### 3. Windows Batch and Robocopy — Single-Folder Remote Backup

**Script:** `Single-Folder-Remote-Backup.bat`

Copies one configured local folder to a destination folder on a remote Windows SMB share.

Features:
- Connects to the remote SMB share using `net use`.
- Prompts interactively for the account password; no password is stored in the script.
- Copies the configured source folder using Robocopy.
- Uses restartable mode, multithreading, retry settings, junction-point exclusion, and temporary Office-file exclusion.
- Writes an appendable log beside the batch file.
- Checks the Robocopy exit code and reports copy failures (exit codes 8 and above).
- Attempts to disconnect the remote share after the copy operation.

Before use, configure `SOURCE`, `REMOTE_SHARE`, `DEST`, and `REMOTE_USER` in the script. The example paths and account values are placeholders and must be replaced with values appropriate to your environment.

Requirements: Windows, Robocopy, network/VPN connectivity where applicable, and permission to access and write to the remote SMB share.

---

## Current repository structure

```text
Windows-Backup-and-File-Automation/
├── .gitignore
├── Folder-File-Counter.ps1
├── Office-Remote-Backup-Sanitized.bat
├── Single-Folder-Remote-Backup.bat
└── README.md
```

Additional scripts and documentation will be added as they are reviewed and sanitized.

## Security and safe use

- Review each script and configure example paths and account names before use.
- Do not commit passwords, access tokens, private keys, internal hostnames, internal IP addresses, or confidential user and folder names.
- The batch scripts request passwords interactively; never replace this with a hardcoded password.
- Generated reports and operational logs may contain sensitive file names or paths. Review them before sharing.
- Run scripts with only the permissions required for the task.
- Confirm VPN connectivity, SMB permissions, source paths, and destination paths before running a remote backup.
- These scripts are public administration examples and have not been execution-tested as part of repository preparation.

## Disclaimer

Review and adapt these scripts for your environment before operational use. This repository is not a substitute for a tested backup strategy, monitoring, or recovery procedures.


## Testing Status

The following scripts have been validated using isolated test data and temporary directories.

| Script | Status | Validation |
|---|---|---|
| `Folder-File-Counter.ps1` | Tested | Successfully verified recursive folder counts, file counts, CSV report generation, and automatic report opening. |
| `Single-Folder-Remote-Backup.bat` | Tested | Successfully verified remote SMB share connection, Robocopy execution, file copying, exit-code handling, and share disconnection. |
| `Office-Remote-Backup-Sanitized.bat` | Pending | Awaiting original-versus-GitHub script comparison and isolated testing. |

**Testing Note:**

Testing was performed using temporary sample directories and an isolated SMB share. Production photo, video, and office backup directories were not modified.

Scripts marked as Pending have not yet completed validation. Testing status will be updated as each script is reviewed and tested.
