@echo off
setlocal EnableExtensions

REM ============================================================
REM Office Backup - Home PC to Remote Office via VPN
REM Sanitized public example.
REM Configure the example values for your own environment.
REM ============================================================

REM Local source root. The six source folders below are expected
REM to exist beneath this directory.
set "SOURCE_ROOT=D:\SourceData"

REM Remote SMB share used for authentication.
REM Replace with the appropriate server and share in your environment.
set "REMOTE_SHARE=\\SERVER\DRIVE-SHARE$"

REM Backup destination root on the remote share.
set "DEST_ROOT=%REMOTE_SHARE%\Office"

REM Account used to authenticate to the remote SMB share.
REM Example format: DOMAIN\username
set "REMOTE_USER=DOMAIN\username"

REM Log file is created beside this batch file.
set "LOG_FILE=%~dp0Office_Robocopy.log"

set "COPY_FAILED=0"

echo ==========================================
echo Office Backup - Local PC to Remote Office
echo ==========================================
echo.

if not exist "%SOURCE_ROOT%\" (
    echo ERROR: Source directory does not exist: %SOURCE_ROOT%
    pause
    exit /b 1
)

echo Connecting to remote share...
net use "%REMOTE_SHARE%" /user:"%REMOTE_USER%" *

if errorlevel 1 (
    echo ERROR: Authentication or connection failed.
    pause
    exit /b 1
)

echo.
echo Starting Robocopy...
echo Log file: %LOG_FILE%
echo.

call :CopyFolder "Office\CV" "CV"
call :CopyFolder "Office\Imp" "Imp"
call :CopyFolder "Office\KB-Misc" "KB-Misc"
call :CopyFolder "Script" "Script"
call :CopyFolder "Sophos Connect VPN" "Sophos Connect VPN"
call :CopyFolder "UiPath" "UiPath"

echo.
echo ==========================================
if "%COPY_FAILED%"=="1" (
    echo Backup completed with one or more Robocopy errors.
    echo Review the log: %LOG_FILE%
) else (
    echo Backup commands completed without Robocopy failure codes.
    echo Review the log: %LOG_FILE%
)
echo ==========================================

echo.
echo Disconnecting remote share...
net use "%REMOTE_SHARE%" /delete

pause

if "%COPY_FAILED%"=="1" exit /b 1
exit /b 0


:CopyFolder
set "SOURCE_RELATIVE=%~1"
set "DEST_RELATIVE=%~2"

echo.
echo Copying: %SOURCE_RELATIVE%

if not exist "%SOURCE_ROOT%\%SOURCE_RELATIVE%\" (
    echo WARNING: Source folder not found: %SOURCE_ROOT%\%SOURCE_RELATIVE%
    echo Skipping this folder.
    exit /b 0
)

robocopy "%SOURCE_ROOT%\%SOURCE_RELATIVE%" "%DEST_ROOT%\%DEST_RELATIVE%" /E /Z /COPY:DAT /DCOPY:DAT /R:2 /W:5 /MT:8 /XJ /XF "~$*" /TEE /LOG+:"%LOG_FILE%"

REM Robocopy exit codes 0-7 are non-failure statuses.
REM Exit codes 8 and above indicate at least one copy failure.
if errorlevel 8 (
    echo ERROR: Robocopy reported a failure for %SOURCE_RELATIVE%.
    set "COPY_FAILED=1"
) else (
    echo Completed: %SOURCE_RELATIVE%
)

exit /b 0
