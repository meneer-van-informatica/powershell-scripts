# --- AUTO START: E:\the-101-game + venv ---
try { Set-Location 'E:\the-101-game' } catch {}

$venvCandidates = @(
    'E:\the-101-game\.venv\Scripts\Activate.ps1',
    'E:\the-101-game\venv\Scripts\Activate.ps1'
)

$venv = $venvCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $venv -and (Get-Command python -ErrorAction SilentlyContinue)) {
    python -m venv 'E:\the-101-game\.venv' | Out-Null
    $venv = 'E:\the-101-game\.venv\Scripts\Activate.ps1'
}

if ($venv -and (Test-Path $venv)) {
    . $venv
} else {
    Write-Host 'Geen venv gevonden in E:\the-101-game. Pas het pad in $PROFILE aan.' -ForegroundColor Yellow
}
# --- EINDE AUTO START ---
