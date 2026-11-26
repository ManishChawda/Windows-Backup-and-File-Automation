# Windows Backup and File Automation

A collection of practical Windows administration scripts for backup operations, file management, reporting, and routine automation using PowerShell, Robocopy, and Windows batch scripting.

This repository is intended as a reusable reference for Windows system administrators and infrastructure professionals. Scripts are organized by operational purpose and will be added as they are reviewed and sanitized.

## Repository contents

### 1. PowerShell — Folder and File Counter

**Script:** `Folder-File-Counter.ps1`

Generates a CSV inventory report for a selected directory.

Features:
- Includes the selected root directory and its immediate subdirectories.
- Optionally includes the immediate subdirectories inside a named child directory. The default child-folder name is `Video Albums`.
- Recursively counts files and subdirectories within each reported directory.
- Exports the results to a CSV file.
- Can optionally open the generated report.

The source directory and report output path are supplied as parameters. No environment-specific server names, internal network addresses, usernames, or passwords are embedded in the published script.

#### Requirements

- Windows PowerShell 5.1 or PowerShell 7+
- Read access to the directory being inventoried
- Write access to the report output directory

No external PowerShell modules or Python packages are required.

#### Usage

```powershell
.\Folder-File-Counter.ps1 `
    -RootPath "C:\Data\Photos" `
    -OutputFile "C:\Reports\Folder_Count_Report.csv"
```

To specify a different nested folder name and open the report after export:

```powershell
.\Folder-File-Counter.ps1 `
    -RootPath "C:\Data\Photos" `
    -OutputFile "C:\Reports\Folder_Count_Report.csv" `
    -NestedFolderName "Albums" `
    -OpenReport
```

The output directory is created if it does not already exist.

#### CSV report fields

| Field | Description |
|---|---|
| `FolderName` | Name of the directory being reported |
| `FolderPath` | Full path of the directory being reported |
| `SubFolders` | Number of descendant subdirectories |
| `Files` | Number of descendant files |
| `TotalItems` | Sum of descendant subdirectories and files |

Counts are recursive. A parent directory's totals include items in its descendants; those same items can also be included in the rows for child directories. Do not add all report rows together as a unique overall total.

---

### 2. Windows Batch and Robocopy — Office Remote Backup

**Script:** `Office-Remote-Backup-Sanitized.bat`

A Windows batch script example for copying selected local folders to a remote Windows SMB share, such as when a remote office file share is reachable over a VPN.

Features:
- Connects to a remote SMB share using `net use`.
- Prompts interactively for the account password; no password is stored in the script.
- Copies six selected folder locations using Robocopy.
- Uses multithreaded copying (`/MT:8`).
- Uses restartable mode (`/Z`).
- Copies file data, attributes, timestamps, and directory data/attributes/timestamps.
- Retries failed copies with a configured retry count and wait interval.
- Excludes temporary Microsoft Office owner files matching `~$*`.
- Writes an appendable Robocopy log beside the batch file.
- Checks Robocopy return codes; codes 8 and above are treated as copy failures.
- Attempts to disconnect the remote SMB share after the copy operations.

#### Requirements

- Windows with the built-in `net use` command
- Robocopy (included with supported Windows versions)
- Network/VPN connectivity and permission to access the target SMB share
- An account authorized to write to the destination share

#### Configuration before use

Open `Office-Remote-Backup-Sanitized.bat` and replace the example values with values appropriate to your environment:

| Variable | Example value | Purpose |
|---|---|---|
| `SOURCE_ROOT` | `D:\SourceData` | Local root containing the source folders |
| `REMOTE_SHARE` | `\\SERVER\DRIVE-SHARE$` | Remote SMB share used for authentication |
| `DEST_ROOT` | `%REMOTE_SHARE%\Office` | Remote backup destination root |
| `REMOTE_USER` | `DOMAIN\username` | Account used to connect to the share |
| `LOG_FILE` | `%~dp0Office_Robocopy.log` | Log file created beside the batch script |

The script expects these source folders beneath `SOURCE_ROOT`:

- `Office\CV`
- `Office\Imp`
- `Office\KB-Misc`
- `Script`
- `Sophos Connect VPN`
- `UiPath`

The corresponding destination folders are created beneath `DEST_ROOT` by Robocopy as needed.

The password is requested interactively by `net use`; do not replace this with a hardcoded password.

#### Robocopy options used

| Option | Purpose |
|---|---|
| `/E` | Copies subdirectories, including empty ones |
| `/Z` | Uses restartable mode |
| `/COPY:DAT` | Copies data, attributes, and timestamps |
| `/DCOPY:DAT` | Copies directory data, attributes, and timestamps |
| `/R:2` | Retries failed copies twice |
| `/W:5` | Waits five seconds between retries |
| `/MT:8` | Uses eight threads |
| `/XJ` | Excludes junction points |
| `/XF "~$*"` | Excludes files matching the temporary Office owner-file pattern |
| `/TEE` | Displays output and writes it to the log |
| `/LOG+` | Appends output to the specified log file |

Robocopy return codes from 0 through 7 are treated as non-failure statuses by this script. Return codes of 8 or higher are treated as copy failures.

---

## Current repository structure

```text
Windows-Backup-and-File-Automation/
├── .gitignore
├── Folder-File-Counter.ps1
├── Office-Remote-Backup-Sanitized.bat
└── README.md
```

Additional scripts and documentation will be added as they are reviewed and sanitized.

## Security and safe use

- Review each script and configure example paths and account names before use.
- Do not commit passwords, access tokens, private keys, internal hostnames, internal IP addresses, or confidential user and folder names.
- The batch script uses an interactive password prompt; never hardcode credentials.
- Generated reports and operational logs may contain sensitive file names or paths. Review them before sharing.
- Run scripts with only the permissions required for the task.
- Confirm VPN connectivity, SMB permissions, source paths, and destination paths before running a remote backup.
- These scripts are examples and have not been execution-tested as part of this public repository preparation.

## Disclaimer

These scripts are provided as practical administration examples. Review and adapt them for your environment before operational use. The repository is not a substitute for a tested backup strategy, monitoring, or recovery procedures.
