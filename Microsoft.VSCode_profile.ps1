# ---------- km launcher ----------
function km {
    param([Parameter(ValueFromRemainingArguments = $true)][string[]]$rest)
    $dir = (Get-Location).ProviderPath
    while ($true) {
        $cand = Join-Path $dir 'scripts\km.ps1'
        if (Test-Path $cand) { & $cand @rest; return }
        $parent = Split-Path $dir -Parent
        if ($parent -eq $dir) { break }
        $dir = $parent
    }
    Write-Error 'km: geen scripts\km.ps1 gevonden in deze of bovenliggende mappen.'
}

# ---------- auto-venv bij map binnenlopen ----------
if (-not (Test-Path function:Global:_origPrompt)) { $function:Global:_origPrompt = $function:Global:prompt }
function Global:prompt {
    try {
        $probe = (Get-Location).ProviderPath
        $seen = $env:VENV_ACTIVATED_FOR
        $here = (Resolve-Path $probe).Path
        if ($here -ne $seen) {
            $dir = $here
            while ($true) {
                $act = Join-Path $dir '.venv\Scripts\Activate.ps1'
                if (Test-Path $act) { . $act; $env:VENV_ACTIVATED_FOR = $here; break }
                $parent = Split-Path $dir -Parent
                if ($parent -eq $dir) { break }
                $dir = $parent
            }
        }
    } catch {}
    & $function:Global:_origPrompt
}
# ---------- km launcher ----------
function km {
    param([Parameter(ValueFromRemainingArguments = $true)][string[]]$rest)
    $dir = (Get-Location).ProviderPath
    while ($true) {
        $cand = Join-Path $dir 'scripts\km.ps1'
        if (Test-Path $cand) { & $cand @rest; return }
        $parent = Split-Path $dir -Parent
        if ($parent -eq $dir) { break }
        $dir = $parent
    }
    Write-Error 'km: geen scripts\km.ps1 gevonden in deze of bovenliggende mappen.'
}

# ---------- auto-venv bij map binnenlopen ----------
if (-not (Test-Path function:Global:_origPrompt)) { $function:Global:_origPrompt = $function:Global:prompt }
function Global:prompt {
    try {
        $probe = (Get-Location).ProviderPath
        $seen = $env:VENV_ACTIVATED_FOR
        $here = (Resolve-Path $probe).Path
        if ($here -ne $seen) {
            $dir = $here
            while ($true) {
                $act = Join-Path $dir '.venv\Scripts\Activate.ps1'
                if (Test-Path $act) { . $act; $env:VENV_ACTIVATED_FOR = $here; break }
                $parent = Split-Path $dir -Parent
                if ($parent -eq $dir) { break }
                $dir = $parent
            }
        }
    } catch {}
    & $function:Global:_origPrompt
}
if (-not (Test-Path function:Global:_origPrompt)) { $function:Global:_origPrompt = $function:Global:prompt }
function Global:prompt {
    try {
        $here = (Resolve-Path (Get-Location).ProviderPath).Path
        if ($env:VENV_ACTIVATED_FOR -ne $here) {
            $dir = $here
            while ($true) {
                $act = Join-Path $dir '.venv\Scripts\Activate.ps1'
                if (Test-Path $act) { . $act; $env:VENV_ACTIVATED_FOR = $here; break }
                $parent = Split-Path $dir -Parent
                if ($parent -eq $dir) { break }
                $dir = $parent
            }
        }
    } catch {}
    & $function:Global:_origPrompt
}
