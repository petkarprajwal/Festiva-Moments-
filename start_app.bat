@echo off
cd /d "%~dp0"
echo Starting containers with Docker Compose...
docker compose up -d
if errorlevel 1 (
  echo Docker Compose failed. Ensure Docker is running and in PATH.
  pause
  exit /b 1
)
echo Containers started.
exit /b 0
