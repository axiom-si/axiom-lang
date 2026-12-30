# Verifies that every diagnostic code emitted anywhere under src/ is registered in
# src/Axiom/Diagnostics/DiagnosticCatalog.vb so that `axc explain CODE` always works.
param(
    [string]$Root = ""
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($Root)) {
    $Root = Split-Path -Parent $MyInvocation.MyCommand.Path
    $Root = Split-Path -Parent $Root
}
$src = Join-Path $Root "src"
$catalogPath = Join-Path $src "Axiom\Diagnostics\DiagnosticCatalog.vb"
if (-not (Test-Path $catalogPath)) {
    Write-Error "DiagnosticCatalog.vb not found at $catalogPath"
    exit 2
}

$catalogCodes = New-Object System.Collections.Generic.HashSet[string]
$catalogText = Get-Content -Raw -Path $catalogPath
foreach ($m in [regex]::Matches($catalogText, 'New DiagnosticHelpEntry\("([A-Z][0-9]{3,4})"')) {
    [void]$catalogCodes.Add($m.Groups[1].Value)
}

$emittedCodes = New-Object System.Collections.Generic.HashSet[string]
$files = Get-ChildItem -Path $src -Recurse -Include "*.vb" -File
foreach ($f in $files) {
    $text = Get-Content -Raw -Path $f.FullName
    foreach ($m in [regex]::Matches($text, '"([A-Z][0-9]{3,4})"')) {
        [void]$emittedCodes.Add($m.Groups[1].Value)
    }
}

$missing = @($emittedCodes | Where-Object { -not $catalogCodes.Contains($_) } | Sort-Object)
if ($missing.Count -gt 0) {
    Write-Host ("FAIL: diagnostic codes emitted but not in DiagnosticCatalog: " + ($missing -join ", "))
    exit 1
}
Write-Host ("OK: " + $emittedCodes.Count + " emitted diagnostic codes are all registered in DiagnosticCatalog (" + $catalogCodes.Count + " entries)")
exit 0
