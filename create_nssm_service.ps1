Param(
    [string]$ServiceName = "MajorProjectDocker",
    [string]$ProjectPath = (Split-Path -Parent $MyInvocation.MyCommand.Path),
    [string]$NssmPath = "C:\\nssm\\nssm.exe"
)

if (-not (Test-Path $NssmPath)) {
    Write-Host "nssm not found at $NssmPath." -ForegroundColor Yellow
    Write-Host "Download NSSM from: https://nssm.cc/download and place nssm.exe in C:\nssm or pass -NssmPath." -ForegroundColor Yellow
    exit 1
}

$cmd = "C:\\Windows\\System32\\cmd.exe"
$args = "/c cd `"$ProjectPath`" && start_app.bat"

Start-Process -FilePath $NssmPath -ArgumentList "install", $ServiceName, $cmd, $args -Wait
Start-Process -FilePath $NssmPath -ArgumentList "set", $ServiceName, "AppDirectory", $ProjectPath -Wait
Start-Process -FilePath $NssmPath -ArgumentList "set", $ServiceName, "AppRestartDelay", "5000" -Wait
Start-Process -FilePath $NssmPath -ArgumentList "set", $ServiceName, "Start", "SERVICE_AUTO_START" -Wait

Write-Host "Service '$ServiceName' installed. Use Start-Service $ServiceName to start it." -ForegroundColor Green
