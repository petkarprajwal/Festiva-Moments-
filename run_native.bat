@echo off
REM run_native.bat - Run the project without Docker
setlocal enabledelayedexpansion

set "proj=%~dp0"
cd /d "%proj%"

echo.
echo ======================================
echo Festiva AI Event Planner - Native Run
echo ======================================
echo.

REM Check Node.js
echo Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js not found. Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)
echo Node.js found: 
node --version

echo.
echo Step 1: Ensure Backend dependencies exist (skipped if present)...
if not exist "Backend\node_modules" (
    echo Installing backend dependencies...
    cd Backend
    call npm install
    if errorlevel 1 (
        echo ERROR: Backend npm install failed.
        pause
        exit /b 1
    )
    cd ..
) else (
    echo Backend modules found — skipping install.
)

echo.
echo Step 2: Ensure Frontend dependencies and build (skipped if dist exists)...
if not exist "FrontEnd\dist" (
    if not exist "FrontEnd\node_modules" (
        echo Installing frontend dependencies...
        cd FrontEnd
        call npm install
        if errorlevel 1 (
            echo ERROR: Frontend npm install failed.
            pause
            exit /b 1
        )
        cd ..
    ) else (
        echo Frontend modules found — skipping install.
    )
    echo Building frontend...
    cd FrontEnd
    call npm run build
    if errorlevel 1 (
        echo ERROR: Frontend build failed.
        pause
        exit /b 1
    )
    cd ..
) else (
    echo Frontend build found — skipping build.
)

echo.
echo ======================================
echo Dependencies installed and built.
echo Starting Backend on port 9200...
echo ======================================
echo.

REM Ensure port is free, then start backend in a new window
cd ..
call stop_port.bat 9200
REM Try to start with PM2 (via npx) for process monitoring; fall back to npm
cd Backend
cmd /c "npx pm2 -v >nul 2>&1"
if %ERRORLEVEL%==0 (
    echo Starting backend with pm2...
    cmd /c "npx pm2 start ecosystem.config.js --env production && npx pm2 save"
    echo PM2 started backend.
) else (
    echo PM2 not available, starting with npm.
    start "Festiva Backend" cmd /k "npm start"
)

timeout /t 3 /nobreak

echo.
echo ======================================
echo Backend started in a new window.
echo.
echo 📡 Backend API:  http://localhost:9200
echo 🌐 Frontend UI:  http://localhost:9200 (served from backend)
echo.
echo Open your browser and navigate to:
echo   http://localhost:9200
echo.
echo ======================================
echo.
pause
