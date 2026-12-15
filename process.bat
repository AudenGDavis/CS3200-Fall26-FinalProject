@echo off
rem Windows version of ./process: runs process_data.py with the given CSV files
rem and/or directories. Output goes to .\data_processed in the current directory.
rem Usage: process.bat data_csv
setlocal

set "SCRIPT=%~dp0process_data.py"

where py >nul 2>nul
if %errorlevel%==0 (
  py -3 "%SCRIPT%" %*
  goto :done
)

where python >nul 2>nul
if %errorlevel%==0 (
  python "%SCRIPT%" %*
  goto :done
)

where python3 >nul 2>nul
if %errorlevel%==0 (
  python3 "%SCRIPT%" %*
  goto :done
)

echo process.bat: Python 3 was not found. Install it from https://www.python.org/downloads/ 1>&2
exit /b 1

:done
exit /b %errorlevel%
