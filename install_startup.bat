@echo off
REM install_startup.bat — run from project folder to create a launcher in the user's Startup folder
setlocal enabledelayedexpansion
set "proj=%~dp0"
set "launcher=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start_majorproject_launcher.bat"
echo Creating launcher at %launcher% ...
echo @echo off>%launcher%
echo cd /d "%proj%">>%launcher%
echo docker compose up -d>>%launcher%
echo exit /b 0>>%launcher%
echo Launcher created. It will run at next user login.
echo To run now: start "" "%launcher%"
endlocal
exit /b 0
