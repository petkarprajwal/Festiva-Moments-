@echo off
REM monitor_backend.bat — ensure backend at localhost:9200 is running; if not, start it
setlocal enabledelayedexpansion
set PORT=9200
set HEALTH_URL=http://localhost:%PORT%/health

REM check health
C:\Windows\System32\curl.exe -s %HEALTH_URL% > nul 2>&1
if %ERRORLEVEL%==0 (
  echo Backend healthy at %HEALTH_URL%
  exit /b 0
)

echo Backend not responding on port %PORT%. Attempting to restart.
call stop_port.bat %PORT%
cd /d "%~dp0\Backend"
start "Festiva Backend" cmd /k "npm start"

REM wait and check again
timeout /t 5 >nul
C:\Windows\System32\curl.exe -s %HEALTH_URL% > nul 2>&1
if %ERRORLEVEL%==0 (
  echo Backend restarted successfully.
  exit /b 0
) else (
  echo Failed to restart backend. Check logs in the backend terminal.
  exit /b 1
)
endlocal
