# Windows Backup and File Automation

A collection of practical Windows administration scripts for backup operations, file management, reporting, and routine automation using PowerShell, Robocopy, and Windows batch scripting.

This repository is intended as a reusable reference for Windows system administrators and infrastructure professionals. Scripts are reviewed and sanitised before publication.

## Repository Contents

### 1. PowerShell — Folder and File Counter

**Script:** `Folder-File-Counter.ps1`

Generates a CSV inventory report for a selected directory.

**Features:**
- Includes the selected root directory and its immediate subdirectories.
- Optionally includes the immediate subdirectories inside a named child directory. The default child-folder name is `Video Albums`.
- Recursively counts files and subdirectories within each reported directory.
- Exports results to CSV and can optionally open the report.

**Requirements:** Windows PowerShell 5.1 or PowerShell 7+, read access to the source directory, and write access to the report directory. No external modules are required.

**Usage:**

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

**CSV fields:** `FolderName`, `FolderPath`, `SubFolders`, `Files`, and `TotalItems`.

Counts are recursive. Parent rows include descendant items, so summing all rows does not produce a unique overall total.

---

### 2. Windows Batch and Robocopy — Selective Remote Office Backup

**Script:** `Office-Remote-Backup-Sanitized.bat`

Copies six selected local folder locations to a remote Windows SMB share, for example over a VPN.

**Features:**
- Connects to an SMB share using `net use` and prompts for the password interactively.
- Copies six selected folders:
  - `Office\CV`
  - `Office\Imp`
  - `Office\KB-Misc`
  - `Script`
  - `Sophos Connect VPN`
  - `UiPath`
- Uses Robocopy `/E`, `/Z`, `/COPY:DAT`, `/DCOPY:DAT`, `/R:2`, `/W:5`, `/MT:8`, `/XJ`, `/XF "~$*"`, `/TEE`, and `/LOG+`.
- Checks Robocopy return codes; codes 8 and above are treated as failures.
- Reports missing source folders.
- Attempts to disconnect the remote share after the copy operations.
- Creates an appendable log file beside the batch script.

**Before use:** Configure `SOURCE_ROOT`, `REMOTE_SHARE`, `DEST_ROOT`, and `REMOTE_USER` in the script. The six source folders must exist beneath `SOURCE_ROOT`.

**Requirements:** Windows, Robocopy, VPN/network connectivity where applicable, and permission to access and write to the remote SMB share.

---

### 3. Windows Batch and Robocopy — Single-Folder Remote Backup

**Script:** `Single-Folder-Remote-Backup.bat`

Copies one configured local folder to a destination folder on a remote Windows SMB share.

**Features:**
- Connects to the remote SMB share using `net use`.
- Prompts interactively for the account password; no password is stored in the script.
- Copies