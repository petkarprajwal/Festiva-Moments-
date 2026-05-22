@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo Installing frontend dependencies...
cd FrontEnd
npm install
if errorlevel 1 (
  echo Frontend npm install failed.
  exit /b 1
)

echo Building frontend for production...
npm run build
if errorlevel 1 (
  echo Frontend build failed.
  exit /b 1
)

echo Installing backend dependencies...
cd ..\Backend
npm install
if errorlevel 1 (
  echo Backend npm install failed.
  exit /b 1
)

echo Starting backend and opening dashboard in browser...
set "NODE_ENV=production"
start "" "http://localhost:9200"
npm start
