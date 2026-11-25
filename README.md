# Windows Backup and File Automation

A collection of practical Windows administration scripts for backup operations, file management, reporting, and routine automation using PowerShell, Robocopy, and Windows batch scripting.

This repository is intended as a reusable reference for Windows system administrators and infrastructure professionals. Scripts are organized by tool and operational purpose.

## Repository contents

### PowerShell

#### Reporting — Folder and File Counter

**Script:** `PowerShell/Reporting/Folder-File-Counter.ps1`

Generates a CSV inventory report for a selected directory.

The script:
- Includes the selected root directory and its immediate subdirectories.
- Optionally includes the immediate subdirectories inside a named child directory (default: `Video Albums`).
- Recursively counts files and subdirectories within each reported directory.
- Exports the results to a CSV file.
- Can optionally open the generated report.

The root directory and report output path are supplied as parameters. No environment-specific server names, internal network addresses, usernames, or passwords are embedded in the script.

## Requirements

- Windows PowerShell 5.1 or PowerShell 7+
- Read access to the directory being inventoried
- Write access to the report output directory

No external PowerShell modules or Python packages are required for the folder and file counter.

## Usage

Open PowerShell and run the script with the source directory and output CSV path:

```powershell
.\PowerShell\Reporting\Folder-File-Counter.ps1 `
    -RootPath "C:\Data\Photos" `
    -OutputFile "C:\Reports\Folder_Count_Report.csv"
```

To specify a different nested folder name and open the report after export:

```powershell
.\PowerShell\Reporting\Folder-File-Counter.ps1 `
    -RootPath "C:\Data\Photos" `
    -OutputFile "C:\Reports\Folder_Count_Report.csv" `
    -NestedFolderName "Albums" `
    -OpenReport
```

The output directory is created if it does not already exist.

## Report fields

| Field | Description |
|---|---|
| `FolderName` | Name of the directory being reported |
| `FolderPath` | Full path of the directory being reported |
| `SubFolders` | Number of descendant subdirectories |
| `Files` | Number of descendant files |
| `TotalItems` | Sum of descendant subdirectories and files |

Counts are recursive. Therefore, a parent directory's totals include items in its descendants; those same items can also be included in the rows for child directories. Do not add all report rows together as a unique overall total.

## Security and safe use

- Review each script before running it in your environment.
- Use example paths in documentation; replace them with paths appropriate to your own system.
- Do not commit passwords, access tokens, private keys, internal hostnames, internal IP addresses, or confidential user and folder names.
- Generated reports and operational logs should be reviewed before sharing because they may contain sensitive file names or paths.
- Run scripts with only the permissions required for the task.

## Repository structure

```text
Windows-Backup-and-File-Automation/
├── PowerShell/
│   └── Reporting/
│       └── Folder-File-Counter.ps1
├── Robocopy/
├── Documentation/
├── Screenshots/
├── README.md
└── .gitignore
```

Additional scripts and documentation will be added as they are reviewed and sanitized.

## Disclaimer

These scripts are provided as practical administration examples. Review and adapt them for your environment before operational use. The repository is not a substitute for a tested backup strategy, monitoring, or recovery procedures.
