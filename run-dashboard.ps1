$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

# Check if port 9200 is already in use
$portCheck = Get-NetTCPConnection -LocalPort 9200 -ErrorAction SilentlyContinue
if ($portCheck) {
    Write-Host "ERROR: Port 9200 is already in use!" -ForegroundColor Red
    Write-Host "Please free port 9200 or change the PORT environment variable." -ForegroundColor Yellow
    Write-Host "Current process using port 9200: PID $($portCheck.OwningProcess)" -ForegroundColor Yellow
    exit 1
}

Write-Host "Port 9200 is available. Proceeding..." -ForegroundColor Green

Write-Host "Installing frontend dependencies..."
Set-Location "$projectRoot\FrontEnd"
npm install
if ($LASTEXITCODE -ne 0) {
    Write-Error "Frontend npm install failed."
    exit 1
}

Write-Host "Building frontend for production..."
npm run build
if ($LASTEXITCODE -ne 0) {
    Write-Error "Frontend build failed."
    exit 1
}

Write-Host "Installing backend dependencies..."
Set-Location "$projectRoot\Backend"
npm install
if ($LASTEXITCODE -ne 0) {
    Write-Error "Backend npm install failed."
    exit 1
}

Write-Host "Starting backend and opening dashboard in browser..."
$env:NODE_ENV = "production"
Start-Process "http://localhost:9200"
node server.js
