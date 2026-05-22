@echo off
REM stop_port.bat — stop processes listening on a given local port (default 9200)
setlocal enabledelayedexpansion
if "%1"=="" (
  set PORT=9200
) else (
  set PORT=%1
)
echo Checking for processes listening on port %PORT%...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :%PORT% ^| findstr LISTENING') do (
  set PID=%%a
  for /f "tokens=1" %%p in ('tasklist /FI "PID eq %%a" /FO LIST ^| findstr /I "Image Name"') do set IMAGE=%%p
  tasklist /FI "PID eq %%a" /FO LIST > nul 2>&1
  tasklist /FI "PID eq %%a" /FO LIST | findstr /I "node.exe" >nul
  if not errorlevel 1 (
    echo Found node process on port %PORT% with PID %%a — stopping...
    taskkill /PID %%a /F >nul 2>&1
    echo Stopped PID %%a
  ) else (
    echo Found PID %%a but not node.exe — skipping
  )
)
endlocal
exit /b 0
