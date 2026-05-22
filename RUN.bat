@echo off
setlocal enabledelayedexpansion

color 0A
cls

echo.
echo ============================================================
echo  FESTIVA AI EVENT PLANNER - FULL STARTUP
echo ============================================================
echo.

REM Get the directory where this script is located
set "PROJECT_ROOT=%~dp0"
cd /d "%PROJECT_ROOT%"

echo [STEP 1] Checking dependencies...
if not exist "node_modules" (
    echo Installing root dependencies...
    call npm install
    if errorlevel 1 (
        echo ERROR: Failed to install root dependencies
        pause
        exit /b 1
    )
)

echo [STEP 2] Setting up backend...
cd "%PROJECT_ROOT%Backend"
if not exist "node_modules" (
    echo Installing backend dependencies...
    call npm install
    if errorlevel 1 (
        echo ERROR: Failed to install backend dependencies
        cd /d "%PROJECT_ROOT%"
        pause
        exit /b 1
    )
)
cd /d "%PROJECT_ROOT%"

echo [STEP 3] Setting up frontend...
cd "%PROJECT_ROOT%FrontEnd"
if not exist "node_modules" (
    echo Installing frontend dependencies...
    call npm install
    if errorlevel 1 (
        echo ERROR: Failed to install frontend dependencies
        cd /d "%PROJECT_ROOT%"
        pause
        exit /b 1
    )
)
cd /d "%PROJECT_ROOT%"

echo.
echo ============================================================
echo  STARTING SERVICES...
echo ============================================================
echo.
echo Backend will start on:  http://localhost:8000
echo Frontend will start on: http://localhost:5173
echo.
echo Press CTRL+C to stop all services
echo.
timeout /t 3 /nobreak

REM Start backend in a separate window
echo Starting backend...
start "Festiva Backend - Express" cmd /k "cd /d "%PROJECT_ROOT%Backend" && npm start"
timeout /t 2 /nobreak

REM Start frontend in a separate window
echo Starting frontend...
start "Festiva Frontend - Vite" cmd /k "cd /d "%PROJECT_ROOT%FrontEnd" && npm run dev"

echo.
echo ============================================================
echo  SERVICES LAUNCHED
echo ============================================================
echo.
echo Both windows should open in a few seconds...
echo.
echo Browser will open at: http://localhost:5173
echo.
timeout /t 5 /nobreak

REM Try to open browser
start http://localhost:5173

echo.
echo To stop services, close both command windows or press CTRL+C in each.
echo.
pause
