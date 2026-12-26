$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms
function Pick($msg) {
    $d = New-Object System.Windows.Forms.FolderBrowserDialog
    $d.Description = $msg
    if ($d.ShowDialog() -ne 'OK') { throw 'Cancelled.' }
    $d.SelectedPath
}
try {
    if (Get-Process totk, TotK-Setup -ErrorAction SilentlyContinue) { throw 'Close the game and the setup, then try again.' }
    $setup = Pick 'Select the TotK-Setup 0.5.4 folder (the one with TotK-Setup.exe)'
    foreach ($n in 'TotK-Setup.exe','VERSION','runtime','recomp','tools') {
        if (-not (Test-Path -LiteralPath "$setup\$n")) { throw "Wrong folder: $n is missing" }
    }
    if ((Get-Content -LiteralPath "$setup\VERSION" -Raw).Trim() -notlike '0.5.4*') { throw 'This patch only works with version 0.5.4.' }
    $game = Pick 'Select the GAME folder (the one with totk.exe)'
    $state = "$game\totk-install.json"
    if (-not (Test-Path -LiteralPath "$game\totk.exe") -or -not (Test-Path -LiteralPath $state)) { throw 'Wrong game folder.' }
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    if (Test-Path -LiteralPath "$game\profile\save") {
        Copy-Item -LiteralPath "$game\profile\save" -Destination "$game\profile\save-backup-$stamp" -Recurse
    }
    foreach ($n in 'runtime','recomp','tools') {
        Copy-Item -Path "$PSScriptRoot\files\$n\*" -Destination "$setup\$n" -Force
    }
    if (Test-Path -LiteralPath "$game\build-kit") { Rename-Item -LiteralPath "$game\build-kit" -NewName "build-kit-old-$stamp" }
    Copy-Item -LiteralPath $state -Destination "$state.backup-$stamp"
    $d = Get-Content -LiteralPath $state -Raw -Encoding UTF8 | ConvertFrom-Json
    $d.steps.PSObject.Properties.Remove('lift')
    $d.steps.PSObject.Properties.Remove('compile')
    [IO.File]::WriteAllText($state, ($d | ConvertTo-Json -Depth 20))
    Write-Host ''
    Write-Host 'PATCH APPLIED. The setup will now open:' -ForegroundColor Green
    Write-Host "  1. Select this install folder: $game"
    Write-Host '  2. Click Start and wait until it finishes (it can take a long time).'
    Start-Process -FilePath "$setup\TotK-Setup.exe" -WorkingDirectory $setup
} catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
}
