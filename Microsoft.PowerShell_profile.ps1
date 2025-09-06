function prompt {
    $venv   = $env:VIRTUAL_ENV -replace '^.*\\',''
    $branch = Get-GitBranch
    $cwd    = (Get-Location).Path

    if ($venv)  { $prefix = '(' + $venv + ') ' } else { $prefix = '' }
    if ($branch){ $gitbit = ' [' + $branch + ']' } else { $gitbit = '' }

    $text = '{0}PS {1}{2}> ' -f $prefix,$cwd,$gitbit
    Write-Host $text -NoNewline
    return ' '
}
