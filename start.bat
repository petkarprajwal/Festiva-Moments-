@echo off
setlocal enabledelayedexpansion

echo.
echo ======================================
echo   Festiva AI Event Planner
echo   Single-command startup
echo ======================================
echo.

echo Running npm install and starting both services...
cd /d "%~dp0"
npm install
if errorlevel 1 (
  echo npm install failed.
  pause
  exit /b 1
)

npm run dev

echo ======================================
echo ✅ Festiva is starting!
echo ======================================
echo.
echo 📡 Backend API:  http://localhost:8000
echo 🌐 Frontend UI:  http://localhost:3000
echo.
echo Open your browser and navigate to:
echo   http://localhost:8000 (simple UI)
echo   or
echo   http://localhost:3000 (React app)
echo.
echo Press any key to continue...
pause
