# One-command local setup for the Team Insights Dashboard (Windows).
# PowerShell 5.1 compatible. Requires php, composer, and npm on PATH.
# Run from the repository root:  powershell -ExecutionPolicy Bypass -File scripts/setup.ps1

$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent $PSScriptRoot

Write-Host '==> Backend: dependencies'
Set-Location (Join-Path $Root 'backend')
composer install --no-interaction
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if (-not (Test-Path '.env')) {
    Write-Host '==> Backend: creating .env from .env.example'
    Copy-Item '.env.example' '.env'
}

Write-Host '==> Backend: app key'
php artisan key:generate --force
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host '==> Backend: migrate + seed (this rebuilds the schema and seeds ~6 months of data)'
php artisan migrate:fresh --seed --force
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host '==> Frontend: dependencies'
Set-Location (Join-Path $Root 'frontend')
npm install
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host @'

Setup complete.

Start the two dev servers in separate terminals:

  cd backend;  php artisan serve     # http://127.0.0.1:8000
  cd frontend; npm run dev           # http://localhost:5173

Then sign in at http://localhost:5173 with:
  manager@example.com / password
'@
