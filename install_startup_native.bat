@echo off
REM install_startup_native.bat — create a user Startup launcher that runs monitor_backend.bat at login
setlocal enabledelayedexpansion
set "proj=%~dp0"
set "launcher=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\monitor_majorproject_launcher.bat"
echo Creating monitor launcher at %launcher% ...
echo @echo off>%launcher%
echo cd /d "%proj%">>%launcher%
echo call monitor_backend.bat>>%launcher%
echo exit /b 0>>%launcher%
echo Launcher created. It will run at next user login.
echo To run now: start "" "%launcher%"
endlocal
exit /b 0
