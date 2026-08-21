$ErrorActionPreference = "Continue"

Write-Host "AIC Git & GitHub Workshop - Preflight" -ForegroundColor Cyan
Write-Host ""

function Check-Command($Name) {
    $command = Get-Command $Name -ErrorAction SilentlyContinue
    if ($command) {
        Write-Host "[OK] $Name found: $($command.Source)" -ForegroundColor Green
    } else {
        Write-Host "[FIX] $Name is not available in PATH" -ForegroundColor Red
    }
}

Check-Command "git"
Check-Command "code"

$gitName = git config --global user.name 2>$null
$gitEmail = git config --global user.email 2>$null

if ($gitName) {
    Write-Host "[OK] Git user.name: $gitName" -ForegroundColor Green
} else {
    Write-Host "[FIX] Set Git name: git config --global user.name `"Your Name`"" -ForegroundColor Yellow
}

if ($gitEmail) {
    Write-Host "[OK] Git user.email: $gitEmail" -ForegroundColor Green
} else {
    Write-Host "[FIX] Set Git email: git config --global user.email `"you@example.com`"" -ForegroundColor Yellow
}

try {
    $response = Invoke-WebRequest -Uri "https://github.com" -Method Head -TimeoutSec 10
    Write-Host "[OK] GitHub reachable" -ForegroundColor Green
} catch {
    Write-Host "[FIX] GitHub is not reachable from this computer" -ForegroundColor Red
}

Write-Host ""
Write-Host "Open https://github.com in a browser and sign in with the nominated group account." -ForegroundColor Cyan
