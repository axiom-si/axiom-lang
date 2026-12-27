param(
    [string]$Axc = ""
)

$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = (Resolve-Path (Join-Path $scriptDir "..\..")).Path

if ([string]::IsNullOrWhiteSpace($Axc)) {
    $Axc = Join-Path $repoRoot "dist\bin\axc.exe"
}
if (-not (Test-Path $Axc)) {
    Write-Error ("axc.exe not found at '" + $Axc + "'. Build src\Axc\Axc.vbproj first or pass -Axc <path>.")
    exit 2
}
$Axc = (Resolve-Path $Axc).Path

function Invoke-Checked([string]$FilePath, [string[]]$Arguments) {
    & $FilePath @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw ("command failed (exit " + $LASTEXITCODE + "): " + $FilePath + " " + ($Arguments -join " "))
    }
}

Push-Location $repoRoot
try {
    Invoke-Checked "dotnet" @("build", "src\DotNetHost\managed\Axiom.DotNetHost.Managed.csproj", "-c", "Release", "--nologo", "-v", "q")
    Invoke-Checked "dotnet" @("build", "src\DotNetHost\sample\Axiom.DotNetHost.SampleLib.csproj", "-c", "Release", "--nologo", "-v", "q")

    $lines = @(& $Axc run "src\DotNetHost\DotNetHost.axproj" 2>&1 | ForEach-Object { "$_" })
    $exitCode = $LASTEXITCODE
    $text = $lines -join "`n"
    $text | Write-Host

    if ($exitCode -ne 0) {
        throw ("AXIOM .NET host exited with code " + $exitCode)
    }
    if ($text -notmatch "DOTNETHOST OK") {
        throw "missing DOTNETHOST OK marker in host output"
    }
    if ($text -notmatch "runtime: \.NET 10\.") {
        throw "host did not report a .NET 10 runtime (expected 'runtime: .NET 10.x')"
    }
    Write-Host "PASS: AXIOM .NET 10 netcore-hosting test (net10.0 runtime hosted from native AXIOM)"
    exit 0
}
finally {
    Pop-Location
}
