param(
    [switch]$SkipInstall,
    [switch]$CheckOnly,
    [int]$Port = 8501
)

$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$venvPython = Join-Path $projectRoot '.venv\Scripts\python.exe'
$appFile = Join-Path $projectRoot 'streamlit_app.py'
$requirementsFile = Join-Path $projectRoot 'requirements.txt'

Write-Host '=== Earthquake Streamlit Launcher ===' -ForegroundColor Cyan
Write-Host "Project: $projectRoot"

if (-not (Test-Path $appFile)) {
    throw "Could not find streamlit_app.py at: $appFile"
}

if (-not (Test-Path $venvPython)) {
    Write-Host 'Virtual environment not found. Creating .venv...' -ForegroundColor Yellow
    py -m venv (Join-Path $projectRoot '.venv')
}

Write-Host 'Using Python interpreter:' -ForegroundColor Green
Write-Host "  $venvPython"

if (-not $SkipInstall) {
    if (Test-Path $requirementsFile) {
        Write-Host 'Installing requirements...' -ForegroundColor Green
        & $venvPython -m pip install --upgrade pip
        & $venvPython -m pip install -r $requirementsFile
    }
    else {
        Write-Host 'requirements.txt not found. Skipping dependency install.' -ForegroundColor Yellow
    }
}

if ($CheckOnly) {
    Write-Host ''
    Write-Host 'Check complete. App was not started because -CheckOnly was provided.' -ForegroundColor Cyan
    Write-Host 'Run the app with:'
    Write-Host "  .\run_streamlit.ps1"
    exit 0
}

Write-Host ''
Write-Host 'Starting Streamlit app...' -ForegroundColor Green
Write-Host "Open this in your browser: http://localhost:$Port"
& $venvPython -m streamlit run $appFile --server.port $Port
