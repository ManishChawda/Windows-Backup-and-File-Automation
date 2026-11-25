<#
.SYNOPSIS
    Counts folders and files in a selected directory and generates a CSV report.

.DESCRIPTION
    Reports the selected root directory, its immediate subdirectories, and the
    immediate subdirectories inside a specified child folder (if that child
    folder exists). Counts are recursive within each reported directory.

.PARAMETER RootPath
    The directory to scan.

.PARAMETER OutputFile
    Full path of the CSV report to create.

.PARAMETER NestedFolderName
    Optional child folder whose immediate subdirectories should also be reported.
    Defaults to "Video Albums".

.PARAMETER OpenReport
    Opens the generated CSV report after export.

.EXAMPLE
    .\Folder-File-Counter.ps1 -RootPath "C:\Data\Photos" -OutputFile "C:\Reports\Folder_Count_Report.csv"

.EXAMPLE
    .\Folder-File-Counter.ps1 -RootPath "D:\Data" -OutputFile "D:\Reports\Report.csv" -NestedFolderName "Albums" -OpenReport
#>

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$RootPath,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$OutputFile,

    [Parameter()]
    [ValidateNotNullOrEmpty()]
    [string]$NestedFolderName = "Video Albums",

    [Parameter()]
    [switch]$OpenReport
)

# Validate the source directory.
if (-not (Test-Path -LiteralPath $RootPath -PathType Container)) {
    throw "Source directory does not exist or is not accessible: $RootPath"
}

# Resolve the source path to a full path.
$RootPath = (Get-Item -LiteralPath $RootPath -ErrorAction Stop).FullName

# Create the report output directory when it does not exist.
$OutputDirectory = Split-Path -Path $OutputFile -Parent

if ($OutputDirectory -and -not (Test-Path -LiteralPath $OutputDirectory)) {
    New-Item -ItemType Directory -Path $OutputDirectory -Force -ErrorAction Stop | Out-Null
}

# Main folder and its immediate subfolders.
$Folders = @(
    Get-Item -LiteralPath $RootPath -ErrorAction Stop
    Get-ChildItem -LiteralPath $RootPath -Directory -ErrorAction Stop
)

# Also include immediate subfolders inside the specified nested folder, if present.
$NestedPath = Join-Path -Path $RootPath -ChildPath $NestedFolderName

if (Test-Path -LiteralPath $NestedPath -PathType Container) {
    $Folders += Get-ChildItem -LiteralPath $NestedPath -Directory -ErrorAction Stop
}

# Count folders and files recursively for each selected folder.
$Report = foreach ($Folder in $Folders) {

    $SubFolders = @(
        Get-ChildItem -LiteralPath $Folder.FullName -Directory -Recurse -ErrorAction SilentlyContinue
    ).Count

    $Files = @(
        Get-ChildItem -LiteralPath $Folder.FullName -File -Recurse -ErrorAction SilentlyContinue
    ).Count

    [PSCustomObject]@{
        FolderName = $Folder.Name
        FolderPath = $Folder.FullName
        SubFolders = $SubFolders
        Files      = $Files
        TotalItems = $SubFolders + $Files
    }
}

# Export the report.
$Report | Export-Csv -LiteralPath $OutputFile -NoTypeInformation -Encoding UTF8 -ErrorAction Stop

Write-Host "Report generated successfully: $OutputFile" -ForegroundColor Green

# Open the report only when requested.
if ($OpenReport) {
    Invoke-Item -LiteralPath $OutputFile
}
