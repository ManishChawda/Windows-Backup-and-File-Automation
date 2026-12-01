@echo off
setlocal EnableExtensions

REM ============================================================
REM Single-Folder Remote Backup - Windows to Windows
REM Sanitized public example. Configure values for your environment.
REM ============================================================

REM Local source folder.
set "SOURCE=%TEMP%\Robocopy-Isolated-Test\Source"

REM Remote SMB administrative share and destination folder.
REM Example share format: \\SERVER\SHARE$
set "REMOTE_SHARE=\\localhost\RobocopyLab"
set "DEST=%REMOTE_SHARE%\FolderToBackup"

REM Account used to authenticate to the remote SMB share.
REM Example format: DOMAIN\username
set "REMOTE_USER=HOME-PC\Administrator"

REM Log file created beside this batch script.
set "LOG_FILE=%~dp0Single-Folder-Remote-Backup.log"

echo ==========================================
echo Single-Folder Remote Backup
echo ==========================================
echo.

if not exist "%SOURCE%\" (
    echo ERROR: Source folder does not exist: %SOURCE%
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
echo Source: %SOURCE%
echo Destination: %DEST%
echo Log: %LOG_FILE%
echo.

robocopy "%SOURCE%" "%DEST%" /E /Z /COPY:DAT /DCOPY:DAT /R:2 /W:5 /MT:8 /XJ /XF "~$*" /TEE /LOG+:"%LOG_FILE%"

set "ROBOCOPY_EXIT=%ERRORLEVEL%"

echo.
echo ==========================================
if %ROBOCOPY_EXIT% GEQ 8 (
    echo ERROR: Robocopy reported a copy failure.
    echo Robocopy exit code: %ROBOCOPY_EXIT%
) else (
    echo Robocopy completed without a failure code.
    echo Robocopy exit code: %ROBOCOPY_EXIT%
)
echo Log: %LOG_FILE%
echo ==========================================

echo.
echo Disconnecting remote share...
net use "%REMOTE_SHARE%" /delete

pause

if %ROBOCOPY_EXIT% GEQ 8 exit /b 1
exit /b 0
