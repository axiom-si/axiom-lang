param(
    [string]$Axc = ""
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

if ([string]::IsNullOrWhiteSpace($Axc)) {
    $candidates = @(
        (Join-Path $here "..\dist\bin\axc.exe"),
        (Join-Path $here "..\src\Axc\bin\Debug\net10.0\axc.exe"),
        (Join-Path $here "..\src\Axc\bin\Release\net10.0\axc.exe")
    )
    foreach ($candidate in $candidates) {
        if (Test-Path $candidate) {
            $Axc = (Resolve-Path $candidate).Path
            break
        }
    }
}

if (-not (Test-Path $Axc)) {
    Write-Error "axc.exe not found. Build src\Axc first or pass -Axc <path>."
    exit 2
}

$script:checks = 0
$script:failures = 0

function Check([string]$Name, [bool]$Condition) {
    $script:checks++
    if (-not $Condition) {
        $script:failures++
        Write-Host ("FAIL: " + $Name)
    }
}

function Test-OutputPath([string]$Path) {
    if ([string]::IsNullOrWhiteSpace($Path)) { return $false }
    return (Test-Path $Path)
}

function Quote-Arg([string]$Value) {
    if ($Value -match '[\s"]') {
        return '"' + ($Value -replace '"', '\"') + '"'
    }
    return $Value
}

function Invoke-Axc([string[]]$CliArgs) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $Axc
    $psi.Arguments = (($CliArgs | ForEach-Object { Quote-Arg $_ }) -join " ")
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true
    $psi.WorkingDirectory = $here

    $proc = [System.Diagnostics.Process]::Start($psi)
    $stdout = $proc.StandardOutput.ReadToEnd()
    $stderr = $proc.StandardError.ReadToEnd()
    $proc.WaitForExit()

    return [pscustomobject]@{
        ExitCode = $proc.ExitCode
        StdOut = $stdout
        StdErr = $stderr
    }
}

function Invoke-Cmd([string]$FileName, [string[]]$Arguments, [string]$WorkDir, [string]$TempDir) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $FileName
    $psi.Arguments = (($Arguments | ForEach-Object { Quote-Arg $_ }) -join " ")
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true
    $psi.WorkingDirectory = $WorkDir
    $psi.EnvironmentVariables["TEMP"] = $TempDir
    $psi.EnvironmentVariables["TMP"] = $TempDir
    $psi.EnvironmentVariables["MSBUILDNOINPROCNODE"] = "1"

    $proc = [System.Diagnostics.Process]::Start($psi)
    $stdout = $proc.StandardOutput.ReadToEnd()
    $stderr = $proc.StandardError.ReadToEnd()
    $proc.WaitForExit()

    return [pscustomobject]@{
        ExitCode = $proc.ExitCode
        StdOut = $stdout
        StdErr = $stderr
    }
}

function Convert-Json([string]$Text) {
    return ($Text.Trim() | ConvertFrom-Json)
}

function Get-Codes($Json) {
    return @($Json.diags | ForEach-Object { $_.code })
}

$fact = Join-Path $here "Valid\fact.axm"
$features = Join-Path $here "Valid\features.axm"
$missingElse = Join-Path $here "Invalid\missing_else.axm"
$lexErrors = Join-Path $here "Invalid\lex_errors.axm"
$unclosed = Join-Path $here "Invalid\unclosed.axm"
$unicode = Join-Path $here "Invalid\unicode.axm"

# 1. Valid programs: JSON diagnostics.
$r = Invoke-Axc @("--diags=json", $fact)
Check "valid fact exit code 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
Check "valid fact ok true" ($j.ok -eq $true)
Check "valid fact no diags" (@($j.diags).Count -eq 0)

$r = Invoke-Axc @("--diags=json", $features)
Check "valid features exit code 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
Check "valid features ok true" ($j.ok -eq $true)
Check "valid features no diags" (@($j.diags).Count -eq 0)

# 2. Invalid syntax: malformed if form.
$r = Invoke-Axc @("--diags=json", $missingElse)
Check "missing_else exit code 1" ($r.ExitCode -eq 1)
$j = Convert-Json $r.StdOut
Check "missing_else ok false" ($j.ok -eq $false)
Check "missing_else has P0104" ((Get-Codes $j) -contains "P0104")
Check "missing_else file field" (@($j.diags)[0].file -like "*missing_else.axm")
Check "missing_else msg mentions if" (@($j.diags)[0].msg -like "*if requires*")

# 3. Invalid lexer diagnostics: L0009 range, L0006 base digit, L0007 suffix.
$r = Invoke-Axc @("--diags=json", $lexErrors)
Check "lex_errors exit code 1" ($r.ExitCode -eq 1)
$j = Convert-Json $r.StdOut
$codes = Get-Codes $j
Check "lex_errors ok false" ($j.ok -eq $false)
Check "lex_errors has L0009" ($codes -contains "L0009")
Check "lex_errors has L0006" ($codes -contains "L0006")
Check "lex_errors has L0007" ($codes -contains "L0007")

# 4. Unclosed delimiter and non-ASCII outside literals.
$r = Invoke-Axc @("--diags=json", $unclosed)
Check "unclosed exit code 1" ($r.ExitCode -eq 1)
$j = Convert-Json $r.StdOut
Check "unclosed has P0101" ((Get-Codes $j) -contains "P0101")

$r = Invoke-Axc @("--diags=json", $unicode)
Check "unicode exit code 1" ($r.ExitCode -eq 1)
$j = Convert-Json $r.StdOut
Check "unicode has L0001" ((Get-Codes $j) -contains "L0001")

# 5. Missing file produces IO diagnostic A0001.
$missing = Join-Path $here "Missing\does_not_exist.axm"
$r = Invoke-Axc @("--diags=json", $missing)
Check "missing file exit code 1" ($r.ExitCode -eq 1)
$j = Convert-Json $r.StdOut
Check "missing file has A0001" ((Get-Codes $j) -contains "A0001")

# 6. Debug output commands.
$r = Invoke-Axc @("--ast", $fact)
Check "ast exit code 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
Check "ast ok true" ($j.ok -eq $true)
Check "ast node type" ($j.ast.nodeType -eq "ProgramNode")
Check "ast forms count" ($j.summary.forms -eq 3)

$r = Invoke-Axc @("--tokens", $fact)
Check "tokens exit code 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
Check "tokens ok true" ($j.ok -eq $true)
Check "tokens non-empty" (@($j.tokens).Count -gt 0)

$r = Invoke-Axc @("--debug", $fact)
Check "debug exit code 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
Check "debug has tokens and ast" (@($j.tokens).Count -gt 0 -and $j.ast.nodeType -eq "ProgramNode")

# 7. Canonical formatting round-trip (parse -> fmt -> parse -> fmt idempotent).
$r = Invoke-Axc @("--fmt", $fact)
Check "fmt exit code 0" ($r.ExitCode -eq 0)
$formatted = $r.StdOut.Trim()
Check "fmt contains defn fact" ($formatted -like "*(defn fact*")

$tmp1 = Join-Path $here "tmp_formatted.axm"
$tmp2 = Join-Path $here "tmp_formatted_2.axm"
try {
    [System.IO.File]::WriteAllText($tmp1, $formatted + [Environment]::NewLine)
    $r = Invoke-Axc @("--diags=json", $tmp1)
    Check "formatted file reparses" ($r.ExitCode -eq 0)

    $r = Invoke-Axc @("--fmt", $tmp1)
    Check "second fmt exit code 0" ($r.ExitCode -eq 0)
    $formatted2 = $r.StdOut.Trim()
    Check "fmt is idempotent" ($formatted -eq $formatted2)
} finally {
    if (Test-Path $tmp1) { Remove-Item $tmp1 -Force }
    if (Test-Path $tmp2) { Remove-Item $tmp2 -Force }
}

# 8. Grammar export JSON.
$r = Invoke-Axc @("--grammar")
Check "grammar exit code 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
Check "grammar language" ($j.language -eq "AXIOM")
Check "grammar has module keyword" (@($j.reserved_words) -contains "module")
Check "grammar has P0104 code" (@($j.diagnostic_codes | Where-Object { $_.code -eq "P0104" }).Count -eq 1)

# 9. explain catalog.
$r = Invoke-Axc @("explain", "P0104")
Check "explain P0104 exit 0" ($r.ExitCode -eq 0)
Check "explain P0104 text" ($r.StdOut -like "*P0104*" -and $r.StdOut -like "*Repair plan*")

$r = Invoke-Axc @("explain", "E1002")
Check "explain E1002 exit 0" ($r.ExitCode -eq 0)
Check "explain E1002 type mismatch" ($r.StdOut -like "*type mismatch*")

$r = Invoke-Axc @("explain", "NO_SUCH_CODE")
Check "explain unknown exit 1" ($r.ExitCode -eq 1)

# 10. LLVM backend: IR object/text generation, native build, native run, diagnostics.
$llvmFeatures = Join-Path $here "Valid\llvm_features.axm"
$exit42 = Join-Path $here "Valid\exit42.axm"
$tmpDir = Join-Path $here "tmp_llvm"
if (Test-Path $tmpDir) { Remove-Item $tmpDir -Recurse -Force }
New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null

try {
    $r = Invoke-Axc @("--ir", $llvmFeatures)
    Check "ir exit 0" ($r.ExitCode -eq 0)
    Check "ir target triple" ($r.StdOut -like '*target triple = "x86_64-pc-windows-msvc"*')
    Check "ir defines main" ($r.StdOut -like '*define dso_local i32 @main()*')
    Check "ir helper print_i64" ($r.StdOut -like '*@axm_rt_print_i64*')
    Check "ir helper read_int" ($r.StdOut -like '*@axm_rt_read_int*')

    $irOut = Join-Path $tmpDir "features.ll"
    $r = Invoke-Axc @("--ir", $llvmFeatures, "--out", $irOut)
    Check "ir --out exit 0" ($r.ExitCode -eq 0)
    Check "ir --out file exists" (Test-Path $irOut)
    if (Test-Path $irOut) {
        $irText = [System.IO.File]::ReadAllText($irOut)
        Check "ir --out content" ($irText -like '*define internal*' -and $irText -like '*@axm_fn_sum_to*')
    }

    $buildExe = Join-Path $tmpDir "features.exe"
    $buildIr = Join-Path $tmpDir "features_build.ll"
    $r = Invoke-Axc @("build", $llvmFeatures, "--out", $buildExe, "--ir-out", $buildIr, "--diags=json")
    Check "llvm build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "llvm build json ok" ($j.ok -eq $true -and $j.mode -eq "build")
    Check "llvm build exe exists" (Test-Path $buildExe)
    Check "llvm build ll exists" (Test-Path $buildIr)
    if (Test-Path $buildExe) {
        Check "llvm build produced PE" ([System.IO.File]::ReadAllBytes($buildExe).Length -gt 10000)
    }

    $r = Invoke-Axc @("build", $fact, "--out", (Join-Path $tmpDir "fact.exe"), "--ir-out", (Join-Path $tmpDir "fact.ll"), "--diags=json")
    Check "fact llvm build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "fact llvm build ok" ($j.ok -eq $true -and $j.mode -eq "build")

    $r = Invoke-Axc @("run", $llvmFeatures, "--out", (Join-Path $tmpDir "features_run.exe"), "--ir-out", (Join-Path $tmpDir "features_run.ll"))
    Check "llvm run exit 0" ($r.ExitCode -eq 0)
    $out = $r.StdOut
    Check "run output sum_to=45" ($out -match '(?m)^45\r?$')
    Check "run output fib=55" ($out -match '(?m)^55\r?$')
    Check "run output euclid div -7 2=-4" ($out -match '(?m)^-4\r?$')
    Check "run output euclid div 7 -2=-3" ($out -match '(?m)^-3\r?$')
    Check "run output cond text" ($out -match '(?m)^zero\r?$' -and $out -match '(?m)^pos\r?$')
    Check "run output when_ok" ($out -match '(?m)^when_ok\r?$')
    Check "run output reverse for range" ($out -match '(?ms)3\r?\n2\r?\n1\r?\n')
    Check "run output bools" ($out -match '(?m)^true\r?$' -and $out -match '(?m)^false\r?$')

    $r = Invoke-Axc @("run", $exit42, "--out", (Join-Path $tmpDir "exit42.exe"))
    Check "run propagates AXIOM main exit code" ($r.ExitCode -eq 42)

    $r = Invoke-Axc @("build", $features, "--out", (Join-Path $tmpDir "features.exe"), "--ir-out", (Join-Path $tmpDir "features.ll"), "--diags=json")
    Check "features fixture builds" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "features fixture build ok" ($j.ok -eq $true)

    $r = Invoke-Axc @("build", $missingElse, "--out", (Join-Path $tmpDir "bad.exe"), "--ir-out", (Join-Path $tmpDir "bad.ll"), "--diags=json")
    Check "build parse error exit 1" ($r.ExitCode -eq 1)
    $j = Convert-Json $r.StdOut
    Check "build parse error reports P0104" ((Get-Codes $j) -contains "P0104")

    $r = Invoke-Axc @("--ir", $missingElse)
    Check "ir parse error exit 1" ($r.ExitCode -eq 1)
    $j = Convert-Json $r.StdOut
    Check "ir parse error ok false" ($j.ok -eq $false -and (Get-Codes $j) -contains "P0104")

    $r = Invoke-Axc @("explain", "G0001")
    Check "explain G0001" ($r.ExitCode -eq 0 -and $r.StdOut -like "*LLVM backend*")
    $r = Invoke-Axc @("explain", "G0005")
    Check "explain G0005" ($r.ExitCode -eq 0 -and $r.StdOut -like "*LLVM*")
} finally {
    if (Test-Path $tmpDir) { Remove-Item $tmpDir -Recurse -Force }
}

# 10a. SIMD backend: vector types, LLVM vector IR, intrinsics, masks and runtime output.
$simdFeatures = Join-Path $here "Valid\simd_features.axm"
$tmpSimdDir = Join-Path $here "tmp_simd"
if (Test-Path $tmpSimdDir) { Remove-Item $tmpSimdDir -Recurse -Force }
New-Item -ItemType Directory -Path $tmpSimdDir -Force | Out-Null
try {
    $r = Invoke-Axc @("--ir", $simdFeatures)
    Check "simd ir exit 0" ($r.ExitCode -eq 0)
    Check "simd ir vector arithmetic" ($r.StdOut -like '*fmul <4 x double>*' -and $r.StdOut -like '*fadd <4 x double>*')
    Check "simd ir fma intrinsic" ($r.StdOut -like '*@llvm.fma.v4f64*' -and $r.StdOut -like '*@llvm.fma.v4f32*')
    Check "simd ir sqrt intrinsic" ($r.StdOut -like '*@llvm.sqrt.v4f64*' -and $r.StdOut -like '*@llvm.sqrt.f64*')
    Check "simd ir comparison masks" ($r.StdOut -like '*fcmp olt <4 x double>*' -and $r.StdOut -like '*icmp sge <4 x i32>*')
    Check "simd ir mask select" ($r.StdOut -like '*select <4 x i1>*')
    Check "simd ir wide vectors" ($r.StdOut -like '*<8 x double>*' -and $r.StdOut -like '*<16 x i32>*')

    $simdRunExe = Join-Path $tmpSimdDir "simd_features.exe"
    $simdRunIr = Join-Path $tmpSimdDir "simd_features.ll"
    $r = Invoke-Axc @("run", $simdFeatures, "--out", $simdRunExe, "--ir-out", $simdRunIr)
    Check "simd run exit 0" ($r.ExitCode -eq 0)
    $expectedSimd = @(
        "70", "36", "-16", "-10", "12", "10", "-10", "10", "7", "24",
        "10", "70", "74", "5", "10", "10",
        "true", "true", "true", "3",
        "true", "false", "23", "true", "true", "true", "false", "true", "2",
        "100", "50", "4", "false", "9",
        "10", "10", "false", "34",
        "4", "36", "8", "16", "30", "8",
        "9", "10", "7"
    )
    $actualSimd = (($r.StdOut -replace "`r", "") -split "`n" | Where-Object { $_ -ne "" }) -join ","
    Check "simd run output sequence" ($actualSimd -eq ($expectedSimd -join ","))

    $simdBad = Join-Path $tmpSimdDir "bad_mix.axm"
    [System.IO.File]::WriteAllText($simdBad, "(use io [println])`n(println (+ (v4 1.0 2.0 3.0 4.0) 1.0))`n")
    $r = Invoke-Axc @("build", $simdBad, "--out", (Join-Path $tmpSimdDir "bad_mix.exe"), "--ir-out", (Join-Path $tmpSimdDir "bad_mix.ll"), "--diags=json")
    Check "simd mixed vector/scalar exit 1" ($r.ExitCode -eq 1)
    $j = Convert-Json $r.StdOut
    Check "simd mixed vector/scalar reports G0003" ((Get-Codes $j) -contains "G0003")

    $simdBadIdx = Join-Path $tmpSimdDir "bad_idx.axm"
    [System.IO.File]::WriteAllText($simdBadIdx, "(use io [println])`n(let ((v (v4 1.0 2.0 3.0 4.0)) (i 1)) (println (at v i)))`n")
    $r = Invoke-Axc @("build", $simdBadIdx, "--out", (Join-Path $tmpSimdDir "bad_idx.exe"), "--ir-out", (Join-Path $tmpSimdDir "bad_idx.ll"), "--diags=json")
    Check "simd dynamic lane index exit 1" ($r.ExitCode -eq 1)
    $j = Convert-Json $r.StdOut
    Check "simd dynamic lane index reports G0003" ((Get-Codes $j) -contains "G0003")
} finally {
    if (Test-Path $tmpSimdDir) { Remove-Item $tmpSimdDir -Recurse -Force }
}

# 10c. Standard library conformance fixture (prelude, coll, math, str, io, test, rand, algo).
$stdlibFeatures = Join-Path $here "Valid\stdlib_features.axm"
$tmpStdDir = Join-Path $here "tmp_stdlib"
if (Test-Path $tmpStdDir) { Remove-Item $tmpStdDir -Recurse -Force }
New-Item -ItemType Directory -Path $tmpStdDir -Force | Out-Null
try {
    $r = Invoke-Axc @("--ir", $stdlibFeatures)
    Check "stdlib ir exit 0" ($r.ExitCode -eq 0)
    Check "stdlib ir declares runtime helpers" ($r.StdOut -like '*@axm_vec_new*' -and $r.StdOut -like '*@axm_map_new*' -and $r.StdOut -like '*@axm_dijkstra*')

    $stdlibExe = Join-Path $tmpStdDir "stdlib_features.exe"
    $stdlibIr = Join-Path $tmpStdDir "stdlib_features.ll"
    $r = Invoke-Axc @("run", $stdlibFeatures, "--out", $stdlibExe, "--ir-out", $stdlibIr)
    Check "stdlib run exit 0" ($r.ExitCode -eq 0)
    $expectedStdlib = @(
        "6", "24", "31", "3", "9", "true", "false", "{2 2 3 1 7 1}", "[2 3 5 7 11 13]", "15",
        "12", "14", "144", "2.0", "3.0", "2.0", "4.0", "-2.0", "true", "Lt", "Lt", "256", "8.0", "7", "3",
        "2 + 3 = 5", "a,b,c", "x", "-42", "None", "15", "97", "a", "[h i]", "true", "true",
        "(Some 2)", "(Some b)", "bcd", "abcd",
        "5", "15", "120", "[0 1 3 6 10 15]", "[2 4 6 8 10]", "[3 4 5]", "15", "3", "3",
        "(Some 4)", "(Some 3)", "false", "(Some 1)", "(Some 5)", "[1 2 3]", "[2 3 4]",
        "[1 2 3 4 5 6]", "[1 2 3]", "[1 1 2 2]", "[(1 a) (2 b)]", "[(0 x) (1 y)]",
        "{0 [2 4] 1 [1 3]}", "2", "3", "true", "[1 2 3]", "[3 2 1]", "[1 2 3 4]",
        "[1 2 3]", "(Some 3)", "[2]", "[2]", "0",
        "{1 a 2 b 3 c}", "[1 2 3]", "[a b c]", "{2 B 3 c}", "true", "None",
        "#{1 2 3}", "#{1 3}", "7", "a", "(Some 1)", "2",
        "[[19 22] [43 50]]", "[[1 4] [2 5] [3 6]]", "[[1.0 0.0] [0.0 1.0]]", "[[7 7 7] [7 7 7]]",
        "1546998764402558742", "0.3789802506626686", "[4 1 3 2]",
        "true", "false", "0", "2", "2", "2", "1", "1", "14", "5",
        "[0 1 1 -1]", "[0 1 2]", "[(Some 0) (Some 1) (Some 3) None]", "(Some [0 1 2 3])", "[[0] [1] [2] [3]]"
    )
    $actualStdlib = (($r.StdOut -replace "`r", "") -split "`n" | Where-Object { $_ -ne "" }) -join "`n"
    Check "stdlib run output sequence" ($actualStdlib -eq ($expectedStdlib -join "`n"))

    $ratOk = Join-Path $tmpStdDir "rat_ok.axm"
    [System.IO.File]::WriteAllText($ratOk, "(use io [println])`n(println (toRat 1))`n(println (+ (/ 1 3) (/ 1 6)))`n")
    $r = Invoke-Axc @("run", $ratOk)
    Check "exact Rat arithmetic works" ($r.ExitCode -eq 0 -and $r.StdOut -like "*1*" -and $r.StdOut -like "*1/2*")
} finally {
    if (Test-Path $tmpStdDir) { Remove-Item $tmpStdDir -Recurse -Force }
}

# 10d. Record types: construction, field access, nesting, containers, match, derived equality/order.
$recordsFixture = Join-Path $here "Valid\records.axm"
$tmpRecordDir = Join-Path $here "tmp_records"
if (Test-Path $tmpRecordDir) { Remove-Item $tmpRecordDir -Recurse -Force }
New-Item -ItemType Directory -Path $tmpRecordDir -Force | Out-Null
try {
    $r = Invoke-Axc @("run", $recordsFixture, "--out", (Join-Path $tmpRecordDir "records.exe"), "--ir-out", (Join-Path $tmpRecordDir "records.ll"))
    Check "records run exit 0" ($r.ExitCode -eq 0)
    $expectedRecords = @("3", "7", "23", "38", "true", "false", "Lt", "Gt", "7", "-1", "3", "3", "11", "15", "diag")
    $actualRecords = (($r.StdOut -replace "`r", "") -split "`n" | Where-Object { $_ -ne "" }) -join ","
    Check "records run output sequence" ($actualRecords -eq ($expectedRecords -join ","))

    $badRecordField = Join-Path $tmpRecordDir "bad_field.axm"
    [System.IO.File]::WriteAllText($badRecordField, "(record P () (x Int))`n(use io [println])`n(println (.y (P 1)))`n")
    $r = Invoke-Axc @("build", $badRecordField, "--out", (Join-Path $tmpRecordDir "bad_field.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "record unknown field reports G0003" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "G0003")

    $badRecordAt = Join-Path $tmpRecordDir "bad_at.axm"
    [System.IO.File]::WriteAllText($badRecordAt, "(record P () (x Int))`n(use io [println])`n(println (at (P 1) 0))`n")
    $r = Invoke-Axc @("build", $badRecordAt, "--out", (Join-Path $tmpRecordDir "bad_at.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "record at access reports G0003" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "G0003")

    $badRecordCycle = Join-Path $tmpRecordDir "bad_cycle.axm"
    [System.IO.File]::WriteAllText($badRecordCycle, "(record A () (b B))`n(record B () (a A))`n(use io [println])`n(println 1)`n")
    $r = Invoke-Axc @("build", $badRecordCycle, "--out", (Join-Path $tmpRecordDir "bad_cycle.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "record cycle reports G0001" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "G0001")

    $badRecordArity = Join-Path $tmpRecordDir "bad_arity.axm"
    [System.IO.File]::WriteAllText($badRecordArity, "(record P () (x Int) (y Int))`n(use io [println])`n(println (.x (P 1)))`n")
    $r = Invoke-Axc @("build", $badRecordArity, "--out", (Join-Path $tmpRecordDir "bad_arity.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "record constructor arity reports G0003" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "G0003")
} finally {
    if (Test-Path $tmpRecordDir) { Remove-Item $tmpRecordDir -Recurse -Force }
}

# 10b. safe mode analysis.
$r = Invoke-Axc @("--safe", $fact)
Check "safe rejects unproven fact program" ($r.ExitCode -eq 1)
$j = Convert-Json $r.StdOut
Check "safe json fields" ($j.safe -eq $false -and $j.implemented -eq $true)
Check "safe reports S0002/S0003" ((Get-Codes $j) -contains "S0003" -or (Get-Codes $j) -contains "S0002")

# 11. Framework slash aliases and version.
$r = Invoke-Axc @("/diags", "--file", $fact, "--json")
Check "slash diags exit 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
Check "slash diags ok true" ($j.ok -eq $true)

$r = Invoke-Axc @("--version")
Check "version exit 0" ($r.ExitCode -eq 0)
Check "version text" ($r.StdOut -like "*axc 0.4.0*")

# 12. AXIOM project files (*.axproj): multi-file library build, static lib, DLL, VB interop.
$mathProjDir = Join-Path $here "ProjectSamples\MathLib"
$mathProj = Join-Path $mathProjDir "MathLib.axproj"
$consumerDir = Join-Path $here "ProjectSamples\InteropConsumer"
$consumerProj = Join-Path $consumerDir "InteropConsumer.vbproj"
$mathBin = Join-Path $mathProjDir "bin"
$badProjDir = Join-Path $here "tmp_axproj_bad"
$emptyProjDir = Join-Path $here "tmp_axproj_empty"
$dotnetTemp = Join-Path $here "tmp_dotnet_build"

try {
    if (Test-Path $mathBin) { Remove-Item $mathBin -Recurse -Force }
    if (Test-Path $consumerDir\bin) { Remove-Item (Join-Path $consumerDir "bin") -Recurse -Force }
    if (Test-Path $consumerDir\obj) { Remove-Item (Join-Path $consumerDir "obj") -Recurse -Force }
    if (Test-Path $dotnetTemp) { Remove-Item $dotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $dotnetTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $mathProj, "--diags=json")
    Check "axproj build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "axproj build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "axproj sources recursive/excluded" ((@($j.sources) -join ",") -eq "core.axm,extra.axm,text.axm")
    Check "axproj project metadata in json" ($j.project.name -eq "MathLib" -and $j.project.version -eq "1.0.0")
    Check "axproj dll exists" (Test-OutputPath $j.outputs.dll)
    Check "axproj static lib exists" (Test-OutputPath $j.outputs.staticLibrary)
    Check "axproj obj exists" (Test-OutputPath $j.outputs.object)
    Check "axproj ir exists" (Test-OutputPath $j.outputs.ir)
    Check "axproj interop module exists" (Test-OutputPath $j.outputs.interopModule)

    $exportNames = @($j.exports | ForEach-Object { $_.name })
    Check "axproj exports filter keeps listed APIs" (($exportNames -contains "add") -and ($exportNames -contains "toggle") -and ($exportNames -contains "describe"))
    Check "axproj exports filter excludes hidden/both" (-not ($exportNames -contains "hidden_twice") -and -not ($exportNames -contains "both"))
    $addExport = @($j.exports | Where-Object { $_.name -eq "add" })[0]
    Check "axproj export symbol/signature" ($addExport.symbol -eq "axm_fn_add" -and $addExport.returnType -eq "Int64" -and @($addExport.parameters).Count -eq 2)

    $interopText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "interop namespace is global rooted" ($interopText -like "*Namespace Global.Axiom.Test.Interop*")
    Check "interop module declaration" ($interopText -like "*Public Module MathLibInterop*")
    Check "interop DllImport entrypoint" ($interopText -like '*<DllImport("MathLib.dll", EntryPoint:="axm_fn_add"*CallingConvention:=CallingConvention.Cdecl*')
    Check "interop public wrapper" ($interopText -like "*Public Function add(a As Long, b As Long) As Long*")
    Check "interop string marshaling" ($interopText -like "*Marshal.StringToCoTaskMemUTF8*" -and $interopText -like "*Marshal.PtrToStringUTF8*")
    Check "interop boolean marshaling" ($interopText -like "*CByte(1)*" -and $interopText -like "*<> 0*")

    # Build and run the VB.NET consumer that P/Invokes the generated DLL through the generated module.
    $dotnetExe = (Get-Command dotnet).Source
    $dotnetBuild = Invoke-Cmd $dotnetExe @("build", $consumerProj, "-v", "minimal", "--nologo", "-m:1") $here $dotnetTemp
    Check "VB interop consumer builds" ($dotnetBuild.ExitCode -eq 0)
    if ($dotnetBuild.ExitCode -ne 0) {
        Write-Host $dotnetBuild.StdOut
        Write-Host $dotnetBuild.StdErr
    } else {
        $consumerExe = Join-Path $consumerDir "bin\Debug\net10.0\InteropConsumer.exe"
        Check "VB interop consumer exe exists" (Test-Path $consumerExe)
        if (Test-Path $consumerExe) {
            $runConsumer = Invoke-Cmd $consumerExe @() $consumerDir $dotnetTemp
            Check "VB interop consumer exits 0" ($runConsumer.ExitCode -eq 0)
            Check "VB interop calls succeed" ($runConsumer.StdOut -like "*interop checks: 17, failures: 0*")
        }
    }

    # Project metadata/source diagnostics.
    New-Item -ItemType Directory -Path $badProjDir -Force | Out-Null
    New-Item -ItemType Directory -Path $emptyProjDir -Force | Out-Null
    [System.IO.File]::WriteAllText((Join-Path $badProjDir "Bad.axproj"), '{"name":"Bad","outputType":"bogus"}')
    [System.IO.File]::WriteAllText((Join-Path $emptyProjDir "Empty.axproj"), '{"name":"Empty","outputType":"library"}')

    $r = Invoke-Axc @("build", (Join-Path $badProjDir "Bad.axproj"), "--diags=json")
    Check "bad axproj outputType exit 1" ($r.ExitCode -eq 1)
    $j = Convert-Json $r.StdOut
    Check "bad axproj reports J0002" ((Get-Codes $j) -contains "J0002")

    $r = Invoke-Axc @("build", (Join-Path $emptyProjDir "Empty.axproj"), "--diags=json")
    Check "empty axproj exit 1" ($r.ExitCode -eq 1)
    $j = Convert-Json $r.StdOut
    Check "empty axproj reports J0003" ((Get-Codes $j) -contains "J0003")

    $r = Invoke-Axc @("explain", "J0002")
    Check "explain J0002" ($r.ExitCode -eq 0 -and $r.StdOut -like "*axproj*")
} finally {
    if (Test-Path $mathBin) { Remove-Item $mathBin -Recurse -Force }
    if (Test-Path (Join-Path $consumerDir "bin")) { Remove-Item (Join-Path $consumerDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $consumerDir "obj")) { Remove-Item (Join-Path $consumerDir "obj") -Recurse -Force }
    if (Test-Path $badProjDir) { Remove-Item $badProjDir -Recurse -Force }
    if (Test-Path $emptyProjDir) { Remove-Item $emptyProjDir -Recurse -Force }
    if (Test-Path $dotnetTemp) { Remove-Item $dotnetTemp -Recurse -Force }
}

# 12b. SIMD library sample: V4 F64 load/store kernels + VB.NET interop consumer.
$simdProjDir = Join-Path $here "ProjectSamples\SimdLib"
$simdProj = Join-Path $simdProjDir "SimdLib.axproj"
$simdConsumerDir = Join-Path $here "ProjectSamples\SimdConsumer"
$simdConsumerProj = Join-Path $simdConsumerDir "SimdConsumer.vbproj"
$simdLibBin = Join-Path $simdProjDir "bin"
$simdDotnetTemp = Join-Path $here "tmp_simd_dotnet"
try {
    if (Test-Path $simdLibBin) { Remove-Item $simdLibBin -Recurse -Force }
    if (Test-Path (Join-Path $simdConsumerDir "bin")) { Remove-Item (Join-Path $simdConsumerDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $simdConsumerDir "obj")) { Remove-Item (Join-Path $simdConsumerDir "obj") -Recurse -Force }
    if (Test-Path $simdDotnetTemp) { Remove-Item $simdDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $simdDotnetTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $simdProj, "--diags=json")
    Check "SimdLib axproj build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "SimdLib axproj build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "SimdLib sources" ((@($j.sources) -join ",") -eq "simd.axm")
    Check "SimdLib dll/lib/ir/interop exist" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    $simdLibIr = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "SimdLib IR vector load/store" ($simdLibIr -like '*load <4 x double>, ptr*' -and $simdLibIr -like '*store <4 x double> %*')
    Check "SimdLib IR fma/sqrt intrinsics" ($simdLibIr -like '*@llvm.sqrt.f64*')

    $simdInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "SimdLib interop dot_f64" ($simdInteropText -like "*Public Function dot_f64(a As Double(), b As Double(), n As Long) As Double*")
    Check "SimdLib interop saxpy_f64" ($simdInteropText -like "*Public Sub saxpy_f64(alpha As Double, x As Double(), y As Double(), dst As Double(), n As Long)*")

    $dotnetExe = (Get-Command dotnet).Source
    $simdBuild = Invoke-Cmd $dotnetExe @("build", $simdConsumerProj, "-v", "minimal", "--nologo", "-m:1") $here $simdDotnetTemp
    Check "VB SimdConsumer builds" ($simdBuild.ExitCode -eq 0)
    if ($simdBuild.ExitCode -ne 0) {
        Write-Host $simdBuild.StdOut
        Write-Host $simdBuild.StdErr
    } else {
        $simdConsumerExe = Join-Path $simdConsumerDir "bin\Debug\net10.0\SimdConsumer.exe"
        Check "VB SimdConsumer exe exists" (Test-Path $simdConsumerExe)
        if (Test-Path $simdConsumerExe) {
            $simdRun = Invoke-Cmd $simdConsumerExe @() $simdConsumerDir $simdDotnetTemp
            Check "VB SimdConsumer exits 0" ($simdRun.ExitCode -eq 0)
            Check "VB SimdConsumer checks pass" ($simdRun.StdOut -like "*simd checks: 14, failures: 0*")
        }
    }
} finally {
    if (Test-Path $simdLibBin) { Remove-Item $simdLibBin -Recurse -Force }
    if (Test-Path (Join-Path $simdConsumerDir "bin")) { Remove-Item (Join-Path $simdConsumerDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $simdConsumerDir "obj")) { Remove-Item (Join-Path $simdConsumerDir "obj") -Recurse -Force }
    if (Test-Path $simdDotnetTemp) { Remove-Item $simdDotnetTemp -Recurse -Force }
}

# 12c. AXIOM BCL CSV static library + AXIOM test project referencing it + VB.NET CSV consumer.
$bclCsvDir = Join-Path $here "..\bcl\src\Csv"
$bclCsvProj = Join-Path $bclCsvDir "Csv.axproj"
$bclCsvBin = Join-Path $bclCsvDir "bin"
$csvTestDir = Join-Path $here "ProjectSamples\CsvTestAxiom"
$csvTestProj = Join-Path $csvTestDir "CsvTest.axproj"
$csvTestBin = Join-Path $csvTestDir "bin"
$csvConsumerDir = Join-Path $here "ProjectSamples\CsvTestConsumer"
$csvConsumerProj = Join-Path $csvConsumerDir "CsvTestConsumer.vbproj"
$csvDotnetTemp = Join-Path $here "tmp_csv_bcl_dotnet"
try {
    if (Test-Path $bclCsvBin) { Remove-Item $bclCsvBin -Recurse -Force }
    if (Test-Path $csvTestBin) { Remove-Item $csvTestBin -Recurse -Force }
    if (Test-Path (Join-Path $csvConsumerDir "bin")) { Remove-Item (Join-Path $csvConsumerDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $csvConsumerDir "obj")) { Remove-Item (Join-Path $csvConsumerDir "obj") -Recurse -Force }
    if (Test-Path $csvDotnetTemp) { Remove-Item $csvDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $csvDotnetTemp -Force | Out-Null

    # 1) AXIOM-only BCL CSV static library: .lib only, no DLL and no VB.NET interop module.
    $r = Invoke-Axc @("build", $bclCsvProj, "--diags=json")
    Check "BCL CSV static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL CSV build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL CSV sources" ((@($j.sources) -join ",") -eq "csv_access.axm,csv_constants.axm,csv_encode.axm,csv_io.axm,csv_parse.axm")
    Check "BCL CSV outputs lib/obj/ir exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir))
    Check "BCL CSV emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule) -and -not (Test-Path (Join-Path $bclCsvBin "Axiom.BCL.Csv.dll")) -and -not (Test-Path (Join-Path $bclCsvBin "Axiom.BCL.CsvInterop.vb")))
    $bclCsvIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL CSV IR exports csv APIs" ($bclCsvIrText -like '*define dso_local ptr @axm_fn_csv_parse*' -and $bclCsvIrText -like '*define dso_local ptr @axm_fn_csv_read_file*' -and $bclCsvIrText -like '*define dso_local ptr @axm_fn_csv_encode*')

    # 2) AXIOM test project references the BCL static library project; emits DLL + VB interop for the consumer.
    $r = Invoke-Axc @("build", $csvTestProj, "--diags=json")
    Check "CsvTest AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "CsvTest AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "CsvTest AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "CsvTest exports 9 APIs" (@($j.exports).Count -eq 9)
    $csvTestIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "CsvTest IR declares referenced BCL functions" ($csvTestIrText -like '*declare ptr @axm_impl_csv_read_file*' -and $csvTestIrText -like '*declare i64 @axm_impl_csv_row_count*')
    $csvInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "CsvTest VB interop reads BCL-backed APIs" ($csvInteropText -like "*Public Function csv_test_iris_features(path As String, dst As Double(), max_rows As Long) As Long*" -and $csvInteropText -like "*Public Function csv_test_roundtrip(path As String, tmp_path As String) As Boolean*")

    # 3) VB.NET consumer reads demo/bezdekIris.csv through the AXIOM test project API (which uses the CSV BCL).
    $dotnetExe = (Get-Command dotnet).Source
    $csvBuild = Invoke-Cmd $dotnetExe @("build", $csvConsumerProj, "-v", "minimal", "--nologo", "-m:1") $here $csvDotnetTemp
    Check "VB CsvTestConsumer builds" ($csvBuild.ExitCode -eq 0)
    if ($csvBuild.ExitCode -ne 0) {
        Write-Host $csvBuild.StdOut
        Write-Host $csvBuild.StdErr
    } else {
        $csvConsumerExe = Join-Path $csvConsumerDir "bin\Debug\net10.0\CsvTestConsumer.exe"
        Check "VB CsvTestConsumer exe exists" (Test-Path $csvConsumerExe)
        if (Test-Path $csvConsumerExe) {
            $csvRun = Invoke-Cmd $csvConsumerExe @() $csvConsumerDir $csvDotnetTemp
            Check "VB CsvTestConsumer exits 0" ($csvRun.ExitCode -eq 0)
            Check "VB CsvTestConsumer checks pass" ($csvRun.StdOut -like "*CSV BCL test checks: 36, failures: 0*")
        }
    }
} finally {
    if (Test-Path $bclCsvBin) { Remove-Item $bclCsvBin -Recurse -Force }
    if (Test-Path $csvTestBin) { Remove-Item $csvTestBin -Recurse -Force }
    if (Test-Path (Join-Path $csvConsumerDir "bin")) { Remove-Item (Join-Path $csvConsumerDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $csvConsumerDir "obj")) { Remove-Item (Join-Path $csvConsumerDir "obj") -Recurse -Force }
    if (Test-Path $csvDotnetTemp) { Remove-Item $csvDotnetTemp -Recurse -Force }
}

# 12d. AXIOM BCL DataFrame static library + DataFrame AXIOM demo project + VB.NET DataFrame test.
$bclDfDir = Join-Path $here "..\bcl\src\DataFrame"
$bclDfProj = Join-Path $bclDfDir "DataFrame.axproj"
$bclDfBin = Join-Path $bclDfDir "bin"
$dfDemoDir = Join-Path $here "..\demo\DataFrameAxiom"
$dfDemoProj = Join-Path $dfDemoDir "DataFrameDemo.axproj"
$dfDemoBin = Join-Path $dfDemoDir "bin"
$vbDfDir = Join-Path $here "..\demo\VbDataFrameDemo"
$vbDfProj = Join-Path $vbDfDir "VbDataFrameDemo.vbproj"
$dfDotnetTemp = Join-Path $here "tmp_dataframe_dotnet"
try {
    if (Test-Path $bclDfBin) { Remove-Item $bclDfBin -Recurse -Force }
    if (Test-Path $dfDemoBin) { Remove-Item $dfDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbDfDir "bin")) { Remove-Item (Join-Path $vbDfDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbDfDir "obj")) { Remove-Item (Join-Path $vbDfDir "obj") -Recurse -Force }
    if (Test-Path $dfDotnetTemp) { Remove-Item $dfDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $dfDotnetTemp -Force | Out-Null

    # 1) DataFrame BCL static library (references the CSV BCL static library transitively).
    $r = Invoke-Axc @("build", $bclDfProj, "--diags=json")
    Check "BCL DataFrame static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL DataFrame build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL DataFrame sources" ((@($j.sources) -join ",") -eq "df_access.axm,df_construct.axm,df_group.axm,df_helpers.axm,df_io.axm,df_summary.axm,df_transform.axm")
    Check "BCL DataFrame outputs lib/obj/ir exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir))
    Check "BCL DataFrame emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclDfIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL DataFrame IR exports df APIs" ($bclDfIrText -like '*define dso_local ptr @axm_fn_df_from_csv*' -and $bclDfIrText -like '*define dso_local ptr @axm_fn_df_select*' -and $bclDfIrText -like '*define dso_local ptr @axm_fn_df_group_mean_f64*')

    # 2) DataFrame demo AXIOM project references the DataFrame BCL and exposes APIs to VB.NET.
    $r = Invoke-Axc @("build", $dfDemoProj, "--diags=json")
    Check "DataFrame demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "DataFrame demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "DataFrame demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "DataFrame demo exports 15 APIs" (@($j.exports).Count -eq 15)
    $dfDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "DataFrame demo IR declares referenced BCL functions" ($dfDemoIrText -like '*declare ptr @axm_impl_df_from_csv*' -and $dfDemoIrText -like '*declare ptr @axm_impl_df_filter*' -and $dfDemoIrText -like '*declare ptr @axm_impl_df_from_csv_text*')
    $dfInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "DataFrame demo VB interop APIs" ($dfInteropText -like "*Public Function df_demo_filter_class(path As String, class_name As String, dst As Double(), max_rows As Long) As Long*" -and $dfInteropText -like "*Public Function df_demo_group_mean_csv(path As String, group_col As Long, value_col As Long) As String*")

    # 3) VB.NET demo exercises DataFrame operations on demo/bezdekIris.csv.
    $dotnetExe = (Get-Command dotnet).Source
    $dfBuild = Invoke-Cmd $dotnetExe @("build", $vbDfProj, "-v", "minimal", "--nologo", "-m:1") $here $dfDotnetTemp
    Check "VB DataFrame demo builds" ($dfBuild.ExitCode -eq 0)
    if ($dfBuild.ExitCode -ne 0) {
        Write-Host $dfBuild.StdOut
        Write-Host $dfBuild.StdErr
    } else {
        $dfExe = Join-Path $vbDfDir "bin\Debug\net10.0\VbDataFrameDemo.exe"
        Check "VB DataFrame demo exe exists" (Test-Path $dfExe)
        if (Test-Path $dfExe) {
            $dfRun = Invoke-Cmd $dfExe @() $vbDfDir $dfDotnetTemp
            Check "VB DataFrame demo exits 0" ($dfRun.ExitCode -eq 0)
            Check "VB DataFrame demo checks pass" ($dfRun.StdOut -like "*DataFrame demo checks: 72, failures: 0*")
        }
    }
} finally {
    if (Test-Path $dfDotnetTemp) { Remove-Item $dfDotnetTemp -Recurse -Force }
}

# 12e. AXIOM BCL Stats static library (t-tests + BH FDR) + Stats AXIOM demo + VB.NET statistical test.
$bclStDir = Join-Path $here "..\bcl\src\Stats"
$bclStProj = Join-Path $bclStDir "Stats.axproj"
$bclStBin = Join-Path $bclStDir "bin"
$stDemoDir = Join-Path $here "..\demo\StatsAxiom"
$stDemoProj = Join-Path $stDemoDir "StatsDemo.axproj"
$stDemoBin = Join-Path $stDemoDir "bin"
$vbStDir = Join-Path $here "..\demo\VbStatsDemo"
$vbStProj = Join-Path $vbStDir "VbStatsDemo.vbproj"
$stDotnetTemp = Join-Path $here "tmp_stats_dotnet"
try {
    if (Test-Path $bclStBin) { Remove-Item $bclStBin -Recurse -Force }
    if (Test-Path $stDemoBin) { Remove-Item $stDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbStDir "bin")) { Remove-Item (Join-Path $vbStDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbStDir "obj")) { Remove-Item (Join-Path $vbStDir "obj") -Recurse -Force }
    if (Test-Path $stDotnetTemp) { Remove-Item $stDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $stDotnetTemp -Force | Out-Null

    # 1) Stats BCL static library (transitively references DataFrame and CSV BCL static libraries).
    $r = Invoke-Axc @("build", $bclStProj, "--diags=json")
    Check "BCL Stats static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Stats build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Stats sources" ((@($j.sources) -join ",") -eq "stats_descriptive.axm,stats_df.axm,stats_dist.axm,stats_fisher.axm,stats_special.axm,stats_ttest.axm")
    Check "BCL Stats outputs lib/obj/ir exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir))
    Check "BCL Stats emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclStIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Stats IR exports t-test/FDR APIs" ($bclStIrText -like '*define dso_local %AxmRec_TTestResult @axm_fn_stats_t_test_student*' -and $bclStIrText -like '*define dso_local ptr @axm_fn_stats_fdr_bh*' -and $bclStIrText -like '*define dso_local double @axm_fn_stats_t_pvalue_two_sided*')
    Check "BCL Stats IR exports Fisher/F/chi-square APIs" ($bclStIrText -like '*define dso_local %AxmRec_FisherExactResult @axm_fn_stats_fisher_exact*' -and $bclStIrText -like '*define dso_local %AxmRec_FTestResult @axm_fn_stats_f_test*' -and $bclStIrText -like '*define dso_local %AxmRec_ChiSqResult @axm_fn_stats_chisq_gof*' -and $bclStIrText -like '*define dso_local %AxmRec_ChiSqResult @axm_fn_stats_chisq_independence*' -and $bclStIrText -like '*define dso_local double @axm_fn_stats_gammq*')

    # 2) Stats demo AXIOM project uses Stats BCL + DataFrame/CSV BCL and exposes APIs to VB.NET.
    $r = Invoke-Axc @("build", $stDemoProj, "--diags=json")
    Check "Stats demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Stats demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Stats demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Stats demo exports 13 APIs" (@($j.exports).Count -eq 13)
    $stDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Stats demo IR declares BCL functions" ($stDemoIrText -like '*declare ptr @axm_impl_df_from_csv*' -and $stDemoIrText -like '*declare ptr @axm_impl_stats_t_test_ind*' -and $stDemoIrText -like '*declare ptr @axm_impl_stats_t_test_df_groups*')
    $stInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Stats demo VB interop APIs" ($stInteropText -like "*Public Function stats_demo_t_test_csv(path As String, value_col As Long, group_col As Long, group_a As String, group_b As String, equal_var As Boolean, dst As Double()) As Boolean*" -and $stInteropText -like "*Public Function stats_demo_pairwise_fdr(path As String, equal_var As Boolean, dst As Double()) As Long*" -and $stInteropText -like "*Public Function stats_demo_chisq_independence(table As Double(), rows As Long, cols As Long, dst As Double()) As Boolean*")

    # 3) VB.NET demo tests t-tests and BH FDR on demo/bezdekIris.csv through the AXIOM APIs.
    $dotnetExe = (Get-Command dotnet).Source
    $stBuild = Invoke-Cmd $dotnetExe @("build", $vbStProj, "-v", "minimal", "--nologo", "-m:1") $here $stDotnetTemp
    Check "VB Stats demo builds" ($stBuild.ExitCode -eq 0)
    if ($stBuild.ExitCode -ne 0) {
        Write-Host $stBuild.StdOut
        Write-Host $stBuild.StdErr
    } else {
        $stExe = Join-Path $vbStDir "bin\Debug\net10.0\VbStatsDemo.exe"
        Check "VB Stats demo exe exists" (Test-Path $stExe)
        if (Test-Path $stExe) {
            $stRun = Invoke-Cmd $stExe @() $vbStDir $stDotnetTemp
            Check "VB Stats demo exits 0" ($stRun.ExitCode -eq 0)
            Check "VB Stats demo checks pass" ($stRun.StdOut -like "*Stats BCL demo checks: 143, failures: 0*")
        }
    }
} finally {
    if (Test-Path $stDotnetTemp) { Remove-Item $stDotnetTemp -Recurse -Force }
}

# 12f. AXIOM BCL Tensor static library (FP64/FP32 TensorFlow-like tensors) + Tensor AXIOM demo + VB.NET tensor tests.
$bclTnDir = Join-Path $here "..\bcl\src\Tensor"
$bclTnProj = Join-Path $bclTnDir "Tensor.axproj"
$bclTnBin = Join-Path $bclTnDir "bin"
$tnDemoDir = Join-Path $here "..\demo\TensorAxiom"
$tnDemoProj = Join-Path $tnDemoDir "TensorDemo.axproj"
$tnDemoBin = Join-Path $tnDemoDir "bin"
$vbTnDir = Join-Path $here "..\demo\VbTensorDemo"
$vbTnProj = Join-Path $vbTnDir "VbTensorDemo.vbproj"
$tensorDotnetTemp = Join-Path $here "tmp_tensor_dotnet"
try {
    if (Test-Path $bclTnBin) { Remove-Item $bclTnBin -Recurse -Force }
    if (Test-Path $tnDemoBin) { Remove-Item $tnDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbTnDir "bin")) { Remove-Item (Join-Path $vbTnDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbTnDir "obj")) { Remove-Item (Join-Path $vbTnDir "obj") -Recurse -Force }
    if (Test-Path $tensorDotnetTemp) { Remove-Item $tensorDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $tensorDotnetTemp -Force | Out-Null

    # 1) Tensor BCL static library.
    $r = Invoke-Axc @("build", $bclTnProj, "--diags=json")
    Check "BCL Tensor static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Tensor build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Tensor sources" ((@($j.sources) -join ",") -eq "tensor_backend.axm,tensor_f16_codec.axm,tensor_f16_core.axm,tensor_f16_create.axm,tensor_f16_linalg.axm,tensor_f16_meta.axm,tensor_f16_ops.axm,tensor_f16_reduce.axm,tensor_f32_core.axm,tensor_f32_create.axm,tensor_f32_linalg.axm,tensor_f32_meta.axm,tensor_f32_ops.axm,tensor_f32_reduce.axm,tensor_f64_core.axm,tensor_f64_create.axm,tensor_f64_linalg.axm,tensor_f64_meta.axm,tensor_f64_ops.axm,tensor_f64_reduce.axm,tensor_shape.axm")
    Check "BCL Tensor outputs lib/obj/ir exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir))
    Check "BCL Tensor emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclTnIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Tensor IR exports FP64/FP32/FP16 tensor APIs" ($bclTnIrText -like '*define dso_local ptr @axm_fn_tensor_f64_matmul*' -and $bclTnIrText -like '*define dso_local ptr @axm_fn_tensor_f64_softmax*' -and $bclTnIrText -like '*define dso_local ptr @axm_fn_tensor_f32_add*' -and $bclTnIrText -like '*define dso_local ptr @axm_fn_tensor_f32_matmul*' -and $bclTnIrText -like '*define dso_local ptr @axm_fn_tensor_f16_add*' -and $bclTnIrText -like '*define dso_local ptr @axm_fn_tensor_f16_softmax*')

    # 2) Tensor demo AXIOM project references the Tensor BCL and exposes APIs to VB.NET.
    $r = Invoke-Axc @("build", $tnDemoProj, "--diags=json")
    Check "Tensor demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Tensor demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Tensor demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Tensor demo exports 17 APIs" (@($j.exports).Count -eq 17)
    $tnDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Tensor demo IR declares referenced BCL functions" ($tnDemoIrText -like '*declare ptr @axm_impl_tensor_f64_matmul*' -and $tnDemoIrText -like '*declare ptr @axm_impl_tensor_f64_softmax*' -and $tnDemoIrText -like '*declare ptr @axm_impl_tensor_f32_add*')
    $tnInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Tensor demo VB interop APIs" ($tnInteropText -like "*Public Function tensor_demo_selfcheck() As Boolean*" -and $tnInteropText -like "*Public Function tensor_demo_mlp_forward(x As Double(), batch As Long, features As Long, w As Double(), classes As Long, b As Double(), dst As Double(), max_elems As Long) As Long*" -and $tnInteropText -like "*Public Function tensor_demo_at(a As Double(), rows As Long, cols As Long, r As Long, c As Long) As Double*")

    # 3) VB.NET demo exercises FP64/FP32 tensor creation, broadcasting, matmul, reductions, softmax, MLP forward and f32 precision.
    $dotnetExe = (Get-Command dotnet).Source
    $tnBuild = Invoke-Cmd $dotnetExe @("build", $vbTnProj, "-v", "minimal", "--nologo", "-m:1") $here $tensorDotnetTemp
    Check "VB Tensor demo builds" ($tnBuild.ExitCode -eq 0)
    if ($tnBuild.ExitCode -ne 0) {
        Write-Host $tnBuild.StdOut
        Write-Host $tnBuild.StdErr
    } else {
        $tnExe = Join-Path $vbTnDir "bin\Debug\net10.0\VbTensorDemo.exe"
        Check "VB Tensor demo exe exists" (Test-Path $tnExe)
        if (Test-Path $tnExe) {
            $tnRun = Invoke-Cmd $tnExe @() $vbTnDir $tensorDotnetTemp
            Check "VB Tensor demo exits 0" ($tnRun.ExitCode -eq 0)
            Check "VB Tensor demo checks pass" ($tnRun.StdOut -like "*Tensor BCL demo checks: 255, failures: 0*")
        }
    }
} finally {
    if (Test-Path $tensorDotnetTemp) { Remove-Item $tensorDotnetTemp -Recurse -Force }
}

# 12g. AXIOM BCL KMeans static library (tensor-based K-Means) + KMeans AXIOM demo + VB.NET Iris clustering test.
$bclKmDir = Join-Path $here "..\bcl\src\KMeans"
$bclKmProj = Join-Path $bclKmDir "KMeans.axproj"
$bclKmBin = Join-Path $bclKmDir "bin"
$kmDemoDir = Join-Path $here "..\demo\KMeansAxiom"
$kmDemoProj = Join-Path $kmDemoDir "KMeansDemo.axproj"
$kmDemoBin = Join-Path $kmDemoDir "bin"
$vbKmDir = Join-Path $here "..\demo\VbKMeansDemo"
$vbKmProj = Join-Path $vbKmDir "VbKMeansDemo.vbproj"
$kmDotnetTemp = Join-Path $here "tmp_kmeans_dotnet"
try {
    if (Test-Path $bclKmBin) { Remove-Item $bclKmBin -Recurse -Force }
    if (Test-Path $kmDemoBin) { Remove-Item $kmDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbKmDir "bin")) { Remove-Item (Join-Path $vbKmDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbKmDir "obj")) { Remove-Item (Join-Path $vbKmDir "obj") -Recurse -Force }
    if (Test-Path $kmDotnetTemp) { Remove-Item $kmDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $kmDotnetTemp -Force | Out-Null

    # 1) KMeans BCL static library (references the Tensor BCL).
    $r = Invoke-Axc @("build", $bclKmProj, "--diags=json")
    Check "BCL KMeans static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL KMeans build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL KMeans sources" ((@($j.sources) -join ",") -eq "kmeans_distance.axm,kmeans_fit.axm,kmeans_predict.axm,kmeans_rng.axm")
    Check "BCL KMeans outputs lib/obj/ir exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir))
    Check "BCL KMeans emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclKmIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL KMeans IR exports K-Means APIs" ($bclKmIrText -like '*define dso_local ptr @axm_fn_kmeans_fit*' -and $bclKmIrText -like '*define dso_local ptr @axm_fn_kmeans_predict*' -and $bclKmIrText -like '*define dso_local double @axm_fn_kmeans_inertia*')
    Check "BCL KMeans IR references Tensor BCL" ($bclKmIrText -like '*declare ptr @axm_impl_tensor_f64_matmul*' -or $bclKmIrText -like '*@axm_fn_tensor_f64_sub*')

    # 2) KMeans demo AXIOM project uses KMeans BCL + DataFrame/CSV BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $kmDemoProj, "--diags=json")
    Check "KMeans demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "KMeans demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "KMeans demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "KMeans demo exports 4 APIs" (@($j.exports).Count -eq 4)
    $kmDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "KMeans demo IR declares BCL functions" ($kmDemoIrText -like '*declare ptr @axm_impl_kmeans_fit*' -and $kmDemoIrText -like '*declare ptr @axm_impl_df_from_csv*' -and $kmDemoIrText -like '*declare ptr @axm_impl_df_col_f64*')
    $kmInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "KMeans demo VB interop APIs" ($kmInteropText -like "*Public Function kmeans_demo_iris_fit(path As String, k As Long, max_iters As Long, seed As Long, labels_out As Double(), centroids_out As Double(), stats_out As Double()) As Long*" -and $kmInteropText -like "*Public Function kmeans_demo_iris_purity(path As String, labels_in As Double(), n As Long, k As Long) As Double*")

    # 3) VB.NET demo clusters demo/bezdekIris.csv through the AXIOM APIs and verifies WCSS/purity/predict/determinism.
    $dotnetExe = (Get-Command dotnet).Source
    $kmBuild = Invoke-Cmd $dotnetExe @("build", $vbKmProj, "-v", "minimal", "--nologo", "-m:1") $here $kmDotnetTemp
    Check "VB KMeans demo builds" ($kmBuild.ExitCode -eq 0)
    if ($kmBuild.ExitCode -ne 0) {
        Write-Host $kmBuild.StdOut
        Write-Host $kmBuild.StdErr
    } else {
        $kmExe = Join-Path $vbKmDir "bin\Debug\net10.0\VbKMeansDemo.exe"
        Check "VB KMeans demo exe exists" (Test-Path $kmExe)
        if (Test-Path $kmExe) {
            $kmRun = Invoke-Cmd $kmExe @() $vbKmDir $kmDotnetTemp
            Check "VB KMeans demo exits 0" ($kmRun.ExitCode -eq 0)
            Check "VB KMeans demo checks pass" ($kmRun.StdOut -like "*KMeans BCL demo checks: 33, failures: 0*")
            Check "VB KMeans demo reports Iris inertia/purity" ($kmRun.StdOut -like "*inertia=78.85144142614598*" -and $kmRun.StdOut -like "*purity=0.8933333333333333*")
        }
    }
} finally {
    if (Test-Path $kmDotnetTemp) { Remove-Item $kmDotnetTemp -Recurse -Force }
}

# 12h. AXIOM BCL Mlp static library (tensor-based MLP) + MlpTensor AXIOM demo + VB.NET Iris MLP test.
$bclMlDir = Join-Path $here "..\bcl\src\Mlp"
$bclMlProj = Join-Path $bclMlDir "Mlp.axproj"
$bclMlBin = Join-Path $bclMlDir "bin"
$mlDemoDir = Join-Path $here "..\demo\MlpTensorAxiom"
$mlDemoProj = Join-Path $mlDemoDir "MlpTensorDemo.axproj"
$mlDemoBin = Join-Path $mlDemoDir "bin"
$vbMlDir = Join-Path $here "..\demo\VbMlpTensorDemo"
$vbMlProj = Join-Path $vbMlDir "VbMlpTensorDemo.vbproj"
$mlDotnetTemp = Join-Path $here "tmp_mlp_tensor_dotnet"
try {
    if (Test-Path $bclMlBin) { Remove-Item $bclMlBin -Recurse -Force }
    if (Test-Path $mlDemoBin) { Remove-Item $mlDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbMlDir "bin")) { Remove-Item (Join-Path $vbMlDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbMlDir "obj")) { Remove-Item (Join-Path $vbMlDir "obj") -Recurse -Force }
    if (Test-Path $mlDotnetTemp) { Remove-Item $mlDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $mlDotnetTemp -Force | Out-Null

    # 1) Mlp BCL static library (references the Tensor BCL).
    $r = Invoke-Axc @("build", $bclMlProj, "--diags=json")
    Check "BCL Mlp static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Mlp build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Mlp sources" ((@($j.sources) -join ",") -eq "mlp_forward.axm,mlp_loss.axm,mlp_model.axm,mlp_train.axm")
    Check "BCL Mlp outputs lib/obj/ir exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir))
    Check "BCL Mlp emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclMlIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Mlp IR exports MLP APIs" ($bclMlIrText -like '*define dso_local ptr @axm_fn_mlp_model_init*' -and $bclMlIrText -like '*define dso_local ptr @axm_fn_mlp_fit*' -and $bclMlIrText -like '*define dso_local double @axm_fn_mlp_loss*')
    Check "BCL Mlp IR references Tensor BCL" ($bclMlIrText -like '*declare ptr @axm_impl_tensor_f64_matmul*')

    # 2) MlpTensor demo AXIOM project uses Mlp BCL + DataFrame/CSV BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $mlDemoProj, "--diags=json")
    Check "MlpTensor demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "MlpTensor demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "MlpTensor demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "MlpTensor demo exports 2 APIs" (@($j.exports).Count -eq 2)
    $mlDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "MlpTensor demo IR declares BCL functions" ($mlDemoIrText -like '*declare ptr @axm_impl_mlp_fit*' -and $mlDemoIrText -like '*declare ptr @axm_impl_mlp_model_init*' -and $mlDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $mlInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "MlpTensor demo VB interop APIs" ($mlInteropText -like "*Public Function mlp_demo_iris_run(path As String, hidden As Long, act As Long, epochs As Long, lr As Double, seed As Long, metrics As Double(), test_labels_out As Double(), test_preds_out As Double(), test_probs_out As Double()) As Long*" -and $mlInteropText -like "*Public Function mlp_demo_selfcheck() As Boolean*")

    # 3) VB.NET demo trains/evaluates the tensor MLP on demo/bezdekIris.csv (stratified split, deterministic).
    $dotnetExe = (Get-Command dotnet).Source
    $mlBuild = Invoke-Cmd $dotnetExe @("build", $vbMlProj, "-v", "minimal", "--nologo", "-m:1") $here $mlDotnetTemp
    Check "VB MlpTensor demo builds" ($mlBuild.ExitCode -eq 0)
    if ($mlBuild.ExitCode -ne 0) {
        Write-Host $mlBuild.StdOut
        Write-Host $mlBuild.StdErr
    } else {
        $mlExe = Join-Path $vbMlDir "bin\Debug\net10.0\VbMlpTensorDemo.exe"
        Check "VB MlpTensor demo exe exists" (Test-Path $mlExe)
        if (Test-Path $mlExe) {
            $mlRun = Invoke-Cmd $mlExe @() $vbMlDir $mlDotnetTemp
            Check "VB MlpTensor demo exits 0" ($mlRun.ExitCode -eq 0)
            Check "VB MlpTensor demo checks pass" ($mlRun.StdOut -like "*MLP BCL demo checks: 29, failures: 0*")
            Check "VB MlpTensor demo reports accuracy/loss" ($mlRun.StdOut -like "*MLP 4->16 tanh->3*" -and $mlRun.StdOut -like "*train_acc=0.9833333333333333, test_acc=0.9666666666666667*")
        }
    }
} finally {
    if (Test-Path $mlDotnetTemp) { Remove-Item $mlDotnetTemp -Recurse -Force }
}

# 12i. C/C++ header generation for AXIOM static libraries.
$tnProjH = Join-Path $here "..\bcl\src\Tensor\Tensor.axproj"
$csvProjH = Join-Path $here "..\bcl\src\Csv\Csv.axproj"
$dfProjH = Join-Path $here "..\bcl\src\DataFrame\DataFrame.axproj"

$r = Invoke-Axc @("build", $tnProjH, "--diags=json")
Check "header: Tensor BCL build exit 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
$tnHeader = [string]$j.outputs.header
Check "header: Tensor BCL reports header output" ($j.ok -eq $true -and -not [string]::IsNullOrEmpty($tnHeader) -and (Test-Path $tnHeader))
Check "header: Tensor header filename" ([System.IO.Path]::GetFileName($tnHeader) -eq "Axiom.BCL.Tensor.h")
if (Test-Path $tnHeader) {
    $hdrText = [System.IO.File]::ReadAllText($tnHeader)
    Check "header: Tensor guard/includes/extern C" ($hdrText.Contains("#ifndef AXIOM_BCL_TENSOR_H") -and $hdrText.Contains("#include <stdbool.h>") -and $hdrText.Contains("#include <stdint.h>") -and $hdrText.Contains("extern ""C"" {"))
    Check "header: Tensor C ABI prototypes (f64)" ($hdrText.Contains("void* axm_fn_tensor_f64_add(void* a, void* b);") -and $hdrText.Contains("double axm_fn_tensor_f64_item(void* a);") -and $hdrText.Contains("const char* axm_fn_tensor_f64_dtype(void* a);"))
    Check "header: Tensor C ABI prototypes (f32/scalar params)" ($hdrText.Contains("void* axm_fn_tensor_f32_matmul(void* a, void* b);") -and $hdrText.Contains("void* axm_fn_tensor_f64_arange(double start, double stop, double step);"))
}
$r = Invoke-Axc @("build", $csvProjH, "--diags=json")
Check "header: Csv BCL build exit 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
$csvHeader = [string]$j.outputs.header
Check "header: Csv BCL reports header output" ($j.ok -eq $true -and -not [string]::IsNullOrEmpty($csvHeader) -and (Test-Path $csvHeader))
if (Test-Path $csvHeader) {
    $csvHdrText = [System.IO.File]::ReadAllText($csvHeader)
    Check "header: Csv prototypes map Str/Char/pointer" ($csvHdrText.Contains("void* axm_fn_csv_parse_delim(const char* text, int32_t delim);") -and $csvHdrText.Contains("const char* axm_fn_csv_encode(void* rows);"))
}

$r = Invoke-Axc @("build", $dfProjH, "--diags=json")
Check "header: DataFrame BCL build exit 0" ($r.ExitCode -eq 0)
$j = Convert-Json $r.StdOut
$dfHeader = [string]$j.outputs.header
Check "header: DataFrame BCL reports header output" ($j.ok -eq $true -and -not [string]::IsNullOrEmpty($dfHeader) -and (Test-Path $dfHeader))
if (Test-Path $dfHeader) {
    $dfHdrText = [System.IO.File]::ReadAllText($dfHeader)
    Check "header: DataFrame prototypes map string/opaque pointers" ($dfHdrText.Contains("void* axm_fn_df_from_csv(const char* path);") -and $dfHdrText.Contains("void* axm_fn_df_col_f64(void* df, int64_t col);") -and $dfHdrText.Contains("const char* axm_fn_df_to_csv_text(void* df);"))
}

# 12j. AXIOM BCL FuzzyCmeans static library (tensor-based FCM) + FuzzyCmeans AXIOM demo + VB.NET Iris clustering test.
$bclFcDir = Join-Path $here "..\bcl\src\FuzzyCmeans"
$bclFcProj = Join-Path $bclFcDir "FuzzyCmeans.axproj"
$bclFcBin = Join-Path $bclFcDir "bin"
$fcDemoDir = Join-Path $here "..\demo\FuzzyCmeansAxiom"
$fcDemoProj = Join-Path $fcDemoDir "FuzzyCmeansDemo.axproj"
$fcDemoBin = Join-Path $fcDemoDir "bin"
$vbFcDir = Join-Path $here "..\demo\VbFuzzyCmeansDemo"
$vbFcProj = Join-Path $vbFcDir "VbFuzzyCmeansDemo.vbproj"
$fcDotnetTemp = Join-Path $here "tmp_fuzzycmeans_dotnet"
try {
    if (Test-Path $bclFcBin) { Remove-Item $bclFcBin -Recurse -Force }
    if (Test-Path $fcDemoBin) { Remove-Item $fcDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbFcDir "bin")) { Remove-Item (Join-Path $vbFcDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbFcDir "obj")) { Remove-Item (Join-Path $vbFcDir "obj") -Recurse -Force }
    if (Test-Path $fcDotnetTemp) { Remove-Item $fcDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $fcDotnetTemp -Force | Out-Null

    # 1) FuzzyCmeans BCL static library (references the Tensor BCL).
    $r = Invoke-Axc @("build", $bclFcProj, "--diags=json")
    Check "BCL FuzzyCmeans static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL FuzzyCmeans build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL FuzzyCmeans sources" ((@($j.sources) -join ",") -eq "fcm_core.axm,fcm_fit.axm,fcm_predict.axm")
    Check "BCL FuzzyCmeans outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL FuzzyCmeans emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclFcIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL FuzzyCmeans IR exports FCM APIs" ($bclFcIrText -like '*define dso_local ptr @axm_fn_fcm_fit*' -and $bclFcIrText -like '*define dso_local ptr @axm_fn_fcm_predict_labels*' -and $bclFcIrText -like '*define dso_local double @axm_fn_fcm_objective*')
    Check "BCL FuzzyCmeans IR references Tensor BCL" ($bclFcIrText -like '*declare ptr @axm_impl_tensor_f64_matmul*')

    # 2) FuzzyCmeans demo AXIOM project uses FuzzyCmeans BCL + DataFrame/CSV BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $fcDemoProj, "--diags=json")
    Check "FuzzyCmeans demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "FuzzyCmeans demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "FuzzyCmeans demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "FuzzyCmeans demo exports 5 APIs" (@($j.exports).Count -eq 5)
    $fcDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "FuzzyCmeans demo IR declares BCL functions" ($fcDemoIrText -like '*declare ptr @axm_impl_fcm_fit*' -and $fcDemoIrText -like '*declare ptr @axm_impl_fcm_memberships_to_labels*' -and $fcDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $fcInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "FuzzyCmeans demo VB interop APIs" ($fcInteropText -like "*Public Function fcm_demo_iris_fit(path As String, c As Long, m As Double, max_iters As Long, eps As Double, seed As Long, memberships_out As Double(), centers_out As Double(), stats_out As Double()) As Long*" -and $fcInteropText -like "*Public Function fcm_demo_iris_purity(path As String, labels_in As Double(), n As Long, c As Long) As Double*")

    # 3) VB.NET demo clusters demo/bezdekIris.csv through the AXIOM APIs and verifies memberships/centers/objective/purity/determinism.
    $dotnetExe = (Get-Command dotnet).Source
    $fcBuild = Invoke-Cmd $dotnetExe @("build", $vbFcProj, "-v", "minimal", "--nologo", "-m:1") $here $fcDotnetTemp
    Check "VB FuzzyCmeans demo builds" ($fcBuild.ExitCode -eq 0)
    if ($fcBuild.ExitCode -ne 0) {
        Write-Host $fcBuild.StdOut
        Write-Host $fcBuild.StdErr
    } else {
        $fcExe = Join-Path $vbFcDir "bin\Debug\net10.0\VbFuzzyCmeansDemo.exe"
        Check "VB FuzzyCmeans demo exe exists" (Test-Path $fcExe)
        if (Test-Path $fcExe) {
            $fcRun = Invoke-Cmd $fcExe @() $vbFcDir $fcDotnetTemp
            Check "VB FuzzyCmeans demo exits 0" ($fcRun.ExitCode -eq 0)
            Check "VB FuzzyCmeans demo checks pass" ($fcRun.StdOut -like "*FuzzyCmeans BCL demo checks: 30, failures: 0*")
            Check "VB FuzzyCmeans demo reports objective/purity" ($fcRun.StdOut -like "*objective=60.505710629536594, iterations=35*" -and $fcRun.StdOut -like "*purity=0.8933333333333333*")
        }
    }
} finally {
    if (Test-Path $fcDotnetTemp) { Remove-Item $fcDotnetTemp -Recurse -Force }
}

# 12k. AXIOM BCL Dbscan static library (tensor-based DBSCAN) + Dbscan AXIOM demo + VB.NET Iris density clustering test.
$bclDbDir = Join-Path $here "..\bcl\src\Dbscan"
$bclDbProj = Join-Path $bclDbDir "Dbscan.axproj"
$bclDbBin = Join-Path $bclDbDir "bin"
$dbDemoDir = Join-Path $here "..\demo\DbscanAxiom"
$dbDemoProj = Join-Path $dbDemoDir "DbscanDemo.axproj"
$dbDemoBin = Join-Path $dbDemoDir "bin"
$vbDbDir = Join-Path $here "..\demo\VbDbscanDemo"
$vbDbProj = Join-Path $vbDbDir "VbDbscanDemo.vbproj"
$dbDotnetTemp = Join-Path $here "tmp_dbscan_dotnet"
try {
    if (Test-Path $bclDbBin) { Remove-Item $bclDbBin -Recurse -Force }
    if (Test-Path $dbDemoBin) { Remove-Item $dbDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbDbDir "bin")) { Remove-Item (Join-Path $vbDbDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbDbDir "obj")) { Remove-Item (Join-Path $vbDbDir "obj") -Recurse -Force }
    if (Test-Path $dbDotnetTemp) { Remove-Item $dbDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $dbDotnetTemp -Force | Out-Null

    # 1) Dbscan BCL static library (references the Tensor BCL).
    $r = Invoke-Axc @("build", $bclDbProj, "--diags=json")
    Check "BCL Dbscan static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Dbscan build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Dbscan sources" ((@($j.sources) -join ",") -eq "dbscan_distance.axm,dbscan_fit.axm")
    Check "BCL Dbscan outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Dbscan emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclDbIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Dbscan IR exports DBSCAN APIs" ($bclDbIrText -like '*define dso_local ptr @axm_fn_dbscan_fit*' -and $bclDbIrText -like '*define dso_local ptr @axm_fn_dbscan_region_query*' -and $bclDbIrText -like '*define dso_local ptr @axm_fn_dbscan_dist2*')
    Check "BCL Dbscan IR references Tensor BCL" ($bclDbIrText -like '*declare ptr @axm_impl_tensor_f64_sum_axis*' -or $bclDbIrText -like '*declare ptr @axm_impl_tensor_f64_sub*')

    # 2) Dbscan demo AXIOM project uses Dbscan BCL + DataFrame/CSV BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $dbDemoProj, "--diags=json")
    Check "Dbscan demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Dbscan demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Dbscan demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Dbscan demo exports 3 APIs" (@($j.exports).Count -eq 3)
    $dbDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Dbscan demo IR declares BCL functions" ($dbDemoIrText -like '*declare ptr @axm_impl_dbscan_fit*' -and $dbDemoIrText -like '*declare ptr @axm_impl_dbscan_dist2*' -and $dbDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $dbInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Dbscan demo VB interop APIs" ($dbInteropText -like "*Public Function dbscan_demo_iris_fit(path As String, eps As Double, min_pts As Long, labels_out As Double(), stats_out As Double()) As Long*" -and $dbInteropText -like "*Public Function dbscan_demo_iris_purity(path As String, labels_in As Double(), n As Long, k As Long) As Double*")

    # 3) VB.NET demo clusters demo/bezdekIris.csv through the AXIOM APIs and verifies DBSCAN structural properties/purity/determinism.
    $dotnetExe = (Get-Command dotnet).Source
    $dbBuild = Invoke-Cmd $dotnetExe @("build", $vbDbProj, "-v", "minimal", "--nologo", "-m:1") $here $dbDotnetTemp
    Check "VB Dbscan demo builds" ($dbBuild.ExitCode -eq 0)
    if ($dbBuild.ExitCode -ne 0) {
        Write-Host $dbBuild.StdOut
        Write-Host $dbBuild.StdErr
    } else {
        $dbExe = Join-Path $vbDbDir "bin\Debug\net10.0\VbDbscanDemo.exe"
        Check "VB Dbscan demo exe exists" (Test-Path $dbExe)
        if (Test-Path $dbExe) {
            $dbRun = Invoke-Cmd $dbExe @() $vbDbDir $dbDotnetTemp
            Check "VB Dbscan demo exits 0" ($dbRun.ExitCode -eq 0)
            Check "VB Dbscan demo checks pass" ($dbRun.StdOut -like "*DBSCAN BCL demo checks: 26, failures: 0*")
            Check "VB Dbscan demo reports clusters/noise/purity" ($dbRun.StdOut -like "*clusters=4, noise=25*" -and $dbRun.StdOut -like "*purity=0.976*")
        }
    }
} finally {
    if (Test-Path $dbDotnetTemp) { Remove-Item $dbDotnetTemp -Recurse -Force }
}

# 12l. AXIOM BCL Hclust static library (tensor-based hierarchical clustering) + Hclust AXIOM demo + VB.NET Iris dendrogram test.
$bclHcDir = Join-Path $here "..\bcl\src\Hclust"
$bclHcProj = Join-Path $bclHcDir "Hclust.axproj"
$bclHcBin = Join-Path $bclHcDir "bin"
$hcDemoDir = Join-Path $here "..\demo\HclustAxiom"
$hcDemoProj = Join-Path $hcDemoDir "HclustDemo.axproj"
$hcDemoBin = Join-Path $hcDemoDir "bin"
$vbHcDir = Join-Path $here "..\demo\VbHclustDemo"
$vbHcProj = Join-Path $vbHcDir "VbHclustDemo.vbproj"
$hcDotnetTemp = Join-Path $here "tmp_hclust_dotnet"
try {
    if (Test-Path $bclHcBin) { Remove-Item $bclHcBin -Recurse -Force }
    if (Test-Path $hcDemoBin) { Remove-Item $hcDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbHcDir "bin")) { Remove-Item (Join-Path $vbHcDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbHcDir "obj")) { Remove-Item (Join-Path $vbHcDir "obj") -Recurse -Force }
    if (Test-Path $hcDotnetTemp) { Remove-Item $hcDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $hcDotnetTemp -Force | Out-Null

    # 1) Hclust BCL static library (references the Tensor BCL).
    $r = Invoke-Axc @("build", $bclHcProj, "--diags=json")
    Check "BCL Hclust static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Hclust build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Hclust sources" ((@($j.sources) -join ",") -eq "hclust_cut.axm,hclust_distance.axm,hclust_linkage.axm")
    Check "BCL Hclust outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Hclust emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclHcIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Hclust IR exports hierarchical clustering APIs" ($bclHcIrText -like '*define dso_local ptr @axm_fn_hclust_dist2*' -and $bclHcIrText -like '*define dso_local ptr @axm_fn_hclust_linkage*' -and $bclHcIrText -like '*define dso_local ptr @axm_fn_hclust_cut_k*' -and $bclHcIrText -like '*define dso_local ptr @axm_fn_hclust_cut_height*')
    Check "BCL Hclust IR references Tensor BCL" ($bclHcIrText -like '*declare ptr @axm_impl_tensor_f64_sum_axis*' -or $bclHcIrText -like '*declare ptr @axm_impl_tensor_f64_sub*')

    # 2) Hclust demo AXIOM project uses Hclust BCL + DataFrame/CSV BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $hcDemoProj, "--diags=json")
    Check "Hclust demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Hclust demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Hclust demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Hclust demo exports 5 APIs" (@($j.exports).Count -eq 5)
    $hcDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Hclust demo IR declares BCL functions" ($hcDemoIrText -like '*declare ptr @axm_impl_hclust_linkage*' -and $hcDemoIrText -like '*declare ptr @axm_impl_hclust_cut_k*' -and $hcDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $hcInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Hclust demo VB interop APIs" ($hcInteropText -like "*Public Function hclust_demo_iris_linkage(path As String, method As Long, linkage_out As Double(), stats_out As Double()) As Long*" -and $hcInteropText -like "*Public Function hclust_demo_cut_height(linkage_in As Double(), n As Long, height As Double, labels_out As Double()) As Long*")

    # 3) VB.NET demo builds dendrograms on demo/bezdekIris.csv and verifies structure/purity/cuts/determinism.
    $dotnetExe = (Get-Command dotnet).Source
    $hcBuild = Invoke-Cmd $dotnetExe @("build", $vbHcProj, "-v", "minimal", "--nologo", "-m:1") $here $hcDotnetTemp
    Check "VB Hclust demo builds" ($hcBuild.ExitCode -eq 0)
    if ($hcBuild.ExitCode -ne 0) {
        Write-Host $hcBuild.StdOut
        Write-Host $hcBuild.StdErr
    } else {
        $hcExe = Join-Path $vbHcDir "bin\Debug\net10.0\VbHclustDemo.exe"
        Check "VB Hclust demo exe exists" (Test-Path $hcExe)
        if (Test-Path $hcExe) {
            $hcRun = Invoke-Cmd $hcExe @() $vbHcDir $hcDotnetTemp
            Check "VB Hclust demo exits 0" ($hcRun.ExitCode -eq 0)
            Check "VB Hclust demo checks pass" ($hcRun.StdOut -like "*Hclust BCL demo checks: 42, failures: 0*")
            Check "VB Hclust demo reports average k=3 purity" ($hcRun.StdOut -like "*Average k=3: sizes=50/64/36, purity=0.9066666666666666*")
        }
    }
} finally {
    if (Test-Path $hcDotnetTemp) { Remove-Item $hcDotnetTemp -Recurse -Force }
}

# 12m. AXIOM BCL Tsne static library (tensor-based t-SNE) + Tsne AXIOM demo + VB.NET Iris embedding test.
$bclTsDir = Join-Path $here "..\bcl\src\Tsne"
$bclTsProj = Join-Path $bclTsDir "Tsne.axproj"
$bclTsBin = Join-Path $bclTsDir "bin"
$tsDemoDir = Join-Path $here "..\demo\TsneAxiom"
$tsDemoProj = Join-Path $tsDemoDir "TsneDemo.axproj"
$tsDemoBin = Join-Path $tsDemoDir "bin"
$vbTsDir = Join-Path $here "..\demo\VbTsneDemo"
$vbTsProj = Join-Path $vbTsDir "VbTsneDemo.vbproj"
$tsDotnetTemp = Join-Path $here "tmp_tsne_dotnet"
try {
    if (Test-Path $bclTsBin) { Remove-Item $bclTsBin -Recurse -Force }
    if (Test-Path $tsDemoBin) { Remove-Item $tsDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbTsDir "bin")) { Remove-Item (Join-Path $vbTsDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbTsDir "obj")) { Remove-Item (Join-Path $vbTsDir "obj") -Recurse -Force }
    if (Test-Path $tsDotnetTemp) { Remove-Item $tsDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $tsDotnetTemp -Force | Out-Null

    # 1) Tsne BCL static library (references the Tensor BCL).
    $r = Invoke-Axc @("build", $bclTsProj, "--diags=json")
    Check "BCL Tsne static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Tsne build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Tsne sources" ((@($j.sources) -join ",") -eq "tsne_affinity.axm,tsne_fit.axm")
    Check "BCL Tsne outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Tsne emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclTsIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Tsne IR exports t-SNE APIs" ($bclTsIrText -like '*define dso_local ptr @axm_fn_tsne_pairwise_d2*' -and $bclTsIrText -like '*define dso_local ptr @axm_fn_tsne_affinities*' -and $bclTsIrText -like '*define dso_local ptr @axm_fn_tsne_fit*')
    Check "BCL Tsne IR references Tensor BCL" ($bclTsIrText -like '*declare ptr @axm_impl_tensor_f64_sum_axis*' -or $bclTsIrText -like '*declare ptr @axm_impl_tensor_f64_sub*')

    # 2) Tsne demo AXIOM project uses Tsne BCL + DataFrame/CSV BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $tsDemoProj, "--diags=json")
    Check "Tsne demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Tsne demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Tsne demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Tsne demo exports 3 APIs" (@($j.exports).Count -eq 3)
    $tsDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Tsne demo IR declares BCL functions" ($tsDemoIrText -like '*declare ptr @axm_impl_tsne_affinities*' -and $tsDemoIrText -like '*declare ptr @axm_impl_tsne_fit*' -and $tsDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $tsInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Tsne demo VB interop APIs" ($tsInteropText -like "*Public Function tsne_demo_iris_affinities(path As String, perplexity As Double, p_out As Double()) As Long*" -and $tsInteropText -like "*Public Function tsne_demo_iris_embed(path As String, perplexity As Double, max_iters As Long, learning_rate As Double, seed As Long, embedding_out As Double(), stats_out As Double()) As Long*")

    # 3) VB.NET demo verifies affinity properties, embedding quality, determinism and second parameter set.
    $dotnetExe = (Get-Command dotnet).Source
    $tsBuild = Invoke-Cmd $dotnetExe @("build", $vbTsProj, "-v", "minimal", "--nologo", "-m:1") $here $tsDotnetTemp
    Check "VB Tsne demo builds" ($tsBuild.ExitCode -eq 0)
    if ($tsBuild.ExitCode -ne 0) {
        Write-Host $tsBuild.StdOut
        Write-Host $tsBuild.StdErr
    } else {
        $tsExe = Join-Path $vbTsDir "bin\Debug\net10.0\VbTsneDemo.exe"
        Check "VB Tsne demo exe exists" (Test-Path $tsExe)
        if (Test-Path $tsExe) {
            $tsRun = Invoke-Cmd $tsExe @() $vbTsDir $tsDotnetTemp
            Check "VB Tsne demo exits 0" ($tsRun.ExitCode -eq 0)
            Check "VB Tsne demo checks pass" ($tsRun.StdOut -like "*Tsne BCL demo checks: 27, failures: 0*")
            Check "VB Tsne demo reports embedding quality" ($tsRun.StdOut -like "*centroid_acc=0.9466666666666667, 5nn_agree=0.9533333333333334*")
        }
    }
} finally {
    if (Test-Path $tsDotnetTemp) { Remove-Item $tsDotnetTemp -Recurse -Force }
}

# 12n. AXIOM BCL Umap static library (tensor-based UMAP) + Umap AXIOM demo + VB.NET Iris embedding test.
$bclUmDir = Join-Path $here "..\bcl\src\Umap"
$bclUmProj = Join-Path $bclUmDir "Umap.axproj"
$bclUmBin = Join-Path $bclUmDir "bin"
$umDemoDir = Join-Path $here "..\demo\UmapAxiom"
$umDemoProj = Join-Path $umDemoDir "UmapDemo.axproj"
$umDemoBin = Join-Path $umDemoDir "bin"
$vbUmDir = Join-Path $here "..\demo\VbUmapDemo"
$vbUmProj = Join-Path $vbUmDir "VbUmapDemo.vbproj"
$umDotnetTemp = Join-Path $here "tmp_umap_dotnet"
try {
    if (Test-Path $bclUmBin) { Remove-Item $bclUmBin -Recurse -Force }
    if (Test-Path $umDemoBin) { Remove-Item $umDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbUmDir "bin")) { Remove-Item (Join-Path $vbUmDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbUmDir "obj")) { Remove-Item (Join-Path $vbUmDir "obj") -Recurse -Force }
    if (Test-Path $umDotnetTemp) { Remove-Item $umDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $umDotnetTemp -Force | Out-Null

    # 1) Umap BCL static library (references the Tensor BCL).
    $r = Invoke-Axc @("build", $bclUmProj, "--diags=json")
    Check "BCL Umap static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Umap build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Umap sources" ((@($j.sources) -join ",") -eq "umap_fit.axm,umap_graph.axm")
    Check "BCL Umap outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Umap emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclUmIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Umap IR exports UMAP APIs" ($bclUmIrText -like '*define dso_local ptr @axm_fn_umap_dist2*' -and $bclUmIrText -like '*define dso_local ptr @axm_fn_umap_fuzzy_graph*' -and $bclUmIrText -like '*define dso_local ptr @axm_fn_umap_fit*')
    Check "BCL Umap IR references Tensor BCL" ($bclUmIrText -like '*declare ptr @axm_impl_tensor_f64_sum_axis*' -or $bclUmIrText -like '*declare ptr @axm_impl_tensor_f64_sub*')

    # 2) Umap demo AXIOM project uses Umap BCL + DataFrame/CSV BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $umDemoProj, "--diags=json")
    Check "Umap demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Umap demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Umap demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Umap demo exports 3 APIs" (@($j.exports).Count -eq 3)
    $umDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Umap demo IR declares BCL functions" ($umDemoIrText -like '*declare ptr @axm_impl_umap_fuzzy_graph*' -and $umDemoIrText -like '*declare ptr @axm_impl_umap_fit*' -and $umDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $umInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Umap demo VB interop APIs" ($umInteropText -like "*Public Function umap_demo_iris_graph(path As String, n_neighbors As Long, graph_out As Double()) As Long*" -and $umInteropText -like "*Public Function umap_demo_iris_embed(path As String, n_neighbors As Long, max_iters As Long, learning_rate As Double, seed As Long, embedding_out As Double(), stats_out As Double()) As Long*")

    # 3) VB.NET demo verifies fuzzy graph properties, embedding quality, determinism and second parameter set.
    $dotnetExe = (Get-Command dotnet).Source
    $umBuild = Invoke-Cmd $dotnetExe @("build", $vbUmProj, "-v", "minimal", "--nologo", "-m:1") $here $umDotnetTemp
    Check "VB Umap demo builds" ($umBuild.ExitCode -eq 0)
    if ($umBuild.ExitCode -ne 0) {
        Write-Host $umBuild.StdOut
        Write-Host $umBuild.StdErr
    } else {
        $umExe = Join-Path $vbUmDir "bin\Debug\net10.0\VbUmapDemo.exe"
        Check "VB Umap demo exe exists" (Test-Path $umExe)
        if (Test-Path $umExe) {
            $umRun = Invoke-Cmd $umExe @() $vbUmDir $umDotnetTemp
            Check "VB Umap demo exits 0" ($umRun.ExitCode -eq 0)
            Check "VB Umap demo checks pass" ($umRun.StdOut -like "*Umap BCL demo checks: 27, failures: 0*")
            Check "VB Umap demo reports embedding quality" ($umRun.StdOut -like "*UMAP: loss=854.8430232092066, centroid_acc=0.9666666666666667*")
        }
    }
} finally {
    if (Test-Path $umDotnetTemp) { Remove-Item $umDotnetTemp -Recurse -Force }
}

# 12o. AXIOM BCL NetCdf static library (NetCDF classic read/write) + NetCdf AXIOM demo + VB.NET Iris round-trip/algorithm test.
$bclNcDir = Join-Path $here "..\bcl\src\NetCdf"
$bclNcProj = Join-Path $bclNcDir "NetCdf.axproj"
$bclNcBin = Join-Path $bclNcDir "bin"
$ncDemoDir = Join-Path $here "..\demo\NetCdfAxiom"
$ncDemoProj = Join-Path $ncDemoDir "NetCdfDemo.axproj"
$ncDemoBin = Join-Path $ncDemoDir "bin"
$vbNcDir = Join-Path $here "..\demo\VbNetCdfDemo"
$vbNcProj = Join-Path $vbNcDir "VbNetCdfDemo.vbproj"
$ncDotnetTemp = Join-Path $here "tmp_netcdf_dotnet"
try {
    if (Test-Path $bclNcBin) { Remove-Item $bclNcBin -Recurse -Force }
    if (Test-Path $ncDemoBin) { Remove-Item $ncDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbNcDir "bin")) { Remove-Item (Join-Path $vbNcDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbNcDir "obj")) { Remove-Item (Join-Path $vbNcDir "obj") -Recurse -Force }
    if (Test-Path $ncDotnetTemp) { Remove-Item $ncDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $ncDotnetTemp -Force | Out-Null

    # 1) NetCdf BCL static library (references the DataFrame BCL).
    $r = Invoke-Axc @("build", $bclNcProj, "--diags=json")
    Check "BCL NetCdf static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL NetCdf build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL NetCdf sources" ((@($j.sources) -join ",") -eq "netcdf_access.axm,netcdf_api.axm,netcdf_builder.axm,netcdf_df_read.axm,netcdf_df_write.axm,netcdf_format.axm")
    Check "BCL NetCdf outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL NetCdf emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclNcIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL NetCdf IR exports NetCDF APIs" ($bclNcIrText -like '*define dso_local ptr @axm_fn_nc_read_df*' -and $bclNcIrText -like '*define dso_local void @axm_fn_nc_write_df*' -and $bclNcIrText -like '*define dso_local ptr @axm_fn_nc_read_var_f64*' -and $bclNcIrText -like '*define dso_local ptr @axm_fn_nc_read_f64_matrix*')
    Check "BCL NetCdf IR references DataFrame BCL" ($bclNcIrText -like '*declare ptr @axm_impl_df_col*' -or $bclNcIrText -like '*declare ptr @axm_impl_df_from_csv*')

    # 2) NetCdf demo AXIOM project uses NetCdf + DataFrame/Stats/KMeans BCL on demo/bezdekIris.csv.
    $r = Invoke-Axc @("build", $ncDemoProj, "--diags=json")
    Check "NetCdf demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "NetCdf demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "NetCdf demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "NetCdf demo exports 16 APIs" (@($j.exports).Count -eq 16)
    $ncDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "NetCdf demo IR declares BCL functions" ($ncDemoIrText -like '*declare ptr @axm_impl_nc_read_df*' -and $ncDemoIrText -like '*declare void @axm_impl_nc_write_df*' -and $ncDemoIrText -like '*declare ptr @axm_impl_stats_t_test_df_groups*' -and $ncDemoIrText -like '*declare ptr @axm_impl_kmeans_fit*')
    $ncInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "NetCdf demo VB interop APIs" ($ncInteropText -like "*Public Function nc_demo_selfcheck(tmp_path As String) As Boolean*" -and $ncInteropText -like "*Public Function nc_demo_write_csv(csv_path As String, nc_path As String) As Long*" -and $ncInteropText -like "*Public Function nc_demo_kmeans(nc_path As String, k As Long, max_iters As Long, seed As Long, labels_out As Double(), centroids_out As Double(), stats_out As Double()) As Long*")

    # 3) VB.NET demo validates NetCDF classic layout, external CDF-1/CDF-2/record files and algorithm parity.
    $dotnetExe = (Get-Command dotnet).Source
    $ncBuild = Invoke-Cmd $dotnetExe @("build", $vbNcProj, "-v", "minimal", "--nologo", "-m:1") $here $ncDotnetTemp
    Check "VB NetCdf demo builds" ($ncBuild.ExitCode -eq 0)
    if ($ncBuild.ExitCode -ne 0) {
        Write-Host $ncBuild.StdOut
        Write-Host $ncBuild.StdErr
    } else {
        $ncExe = Join-Path $vbNcDir "bin\Debug\net10.0\VbNetCdfDemo.exe"
        Check "VB NetCdf demo exe exists" (Test-Path $ncExe)
        if (Test-Path $ncExe) {
            $ncRun = Invoke-Cmd $ncExe @() $vbNcDir $ncDotnetTemp
            Check "VB NetCdf demo exits 0" ($ncRun.ExitCode -eq 0)
            Check "VB NetCdf demo checks pass" ($ncRun.StdOut -like "*NetCdf BCL demo checks: 151, failures: 0*")
            Check "VB NetCdf demo reports Iris parity" ($ncRun.StdOut -like "*NetCDF: nrow=150, ncol=6*" -and $ncRun.StdOut -like "*purity=0.8933333333333333*")
        }
    }
} finally {
    if (Test-Path $ncDotnetTemp) { Remove-Item $ncDotnetTemp -Recurse -Force }
}

# 12p. AXIOM BCL Pca static library (tensor-based PCA) + PcaTensor AXIOM demo + VB.NET Iris PCA test.
$bclPcDir = Join-Path $here "..\bcl\src\Pca"
$bclPcProj = Join-Path $bclPcDir "Pca.axproj"
$bclPcBin = Join-Path $bclPcDir "bin"
$pcDemoDir = Join-Path $here "..\demo\PcaTensorAxiom"
$pcDemoProj = Join-Path $pcDemoDir "PcaTensorDemo.axproj"
$pcDemoBin = Join-Path $pcDemoDir "bin"
$vbPcDir = Join-Path $here "..\demo\VbPcaTensorDemo"
$vbPcProj = Join-Path $vbPcDir "VbPcaTensorDemo.vbproj"
$pcDotnetTemp = Join-Path $here "tmp_pca_tensor_dotnet"
try {
    if (Test-Path $bclPcBin) { Remove-Item $bclPcBin -Recurse -Force }
    if (Test-Path $pcDemoBin) { Remove-Item $pcDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbPcDir "bin")) { Remove-Item (Join-Path $vbPcDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbPcDir "obj")) { Remove-Item (Join-Path $vbPcDir "obj") -Recurse -Force }
    if (Test-Path $pcDotnetTemp) { Remove-Item $pcDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $pcDotnetTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $bclPcProj, "--diags=json")
    Check "BCL Pca static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Pca build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Pca sources" ((@($j.sources) -join ",") -eq "pca_core.axm,pca_fit.axm,pca_tensor.axm")
    Check "BCL Pca outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Pca emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclPcIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Pca IR exports PCA APIs" ($bclPcIrText -like '*define dso_local ptr @axm_fn_pca_fit*' -and $bclPcIrText -like '*define dso_local ptr @axm_fn_pca_fit_tensor*' -and $bclPcIrText -like '*define dso_local ptr @axm_fn_pca_transform*' -and $bclPcIrText -like '*define dso_local ptr @axm_fn_pca_covariance_tensor*' -and $bclPcIrText -like '*define dso_local ptr @axm_fn_pca_eigen_sym_tensor*')
    Check "BCL Pca IR references Tensor BCL" ($bclPcIrText -like '*declare ptr @axm_impl_tensor_f64_to_vec*' -or $bclPcIrText -like '*declare ptr @axm_impl_tensor_f64_new*')

    $r = Invoke-Axc @("build", $pcDemoProj, "--diags=json")
    Check "PcaTensor demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "PcaTensor demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "PcaTensor demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "PcaTensor demo exports 4 APIs" (@($j.exports).Count -eq 4)
    $pcDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "PcaTensor demo IR declares BCL functions" ($pcDemoIrText -like '*declare ptr @axm_impl_pca_fit*' -and $pcDemoIrText -like '*declare ptr @axm_impl_pca_transform*' -and $pcDemoIrText -like '*declare ptr @axm_impl_tensor_f64_new*' -and $pcDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $pcInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "PcaTensor demo VB interop APIs" ($pcInteropText -like "*Public Function pca_demo_selfcheck() As Boolean*" -and $pcInteropText -like "*Public Function pca_demo_iris_fit(path As String, k As Long, scores_out As Double(), loadings_out As Double(), means_out As Double(), explained_out As Double(), eigenvalues_out As Double()) As Long*" -and $pcInteropText -like "*Public Function pca_demo_iris_transform(path As String, k As Long, loadings_in As Double(), mean_in As Double(), scores_out As Double()) As Long*")

    $dotnetExe = (Get-Command dotnet).Source
    $pcBuild = Invoke-Cmd $dotnetExe @("build", $vbPcProj, "-v", "minimal", "--nologo", "-m:1") $here $pcDotnetTemp
    Check "VB PcaTensor demo builds" ($pcBuild.ExitCode -eq 0)
    if ($pcBuild.ExitCode -ne 0) {
        Write-Host $pcBuild.StdOut
        Write-Host $pcBuild.StdErr
    } else {
        $pcExe = Join-Path $vbPcDir "bin\Debug\net10.0\VbPcaTensorDemo.exe"
        Check "VB PcaTensor demo exe exists" (Test-Path $pcExe)
        if (Test-Path $pcExe) {
            $pcRun = Invoke-Cmd $pcExe @() $vbPcDir $pcDotnetTemp
            Check "VB PcaTensor demo exits 0" ($pcRun.ExitCode -eq 0)
            Check "VB PcaTensor demo checks pass" ($pcRun.StdOut -like "*PcaTensor BCL demo checks: 27, failures: 0*")
            Check "VB PcaTensor demo reports Iris spectrum" ($pcRun.StdOut.Contains("PCA: eig=[4.228241706034864") -and $pcRun.StdOut.Contains("explained2=0.9776852063187947"))
        }
    }
} finally {
    if (Test-Path $pcDotnetTemp) { Remove-Item $pcDotnetTemp -Recurse -Force }
}

# 12q. AXIOM BCL Nmf static library (tensor-based NMF) + Nmf AXIOM demo + VB.NET Iris NMF test.
$bclNmfDir = Join-Path $here "..\bcl\src\Nmf"
$bclNmfProj = Join-Path $bclNmfDir "Nmf.axproj"
$bclNmfBin = Join-Path $bclNmfDir "bin"
$nmfDemoDir = Join-Path $here "..\demo\NmfAxiom"
$nmfDemoProj = Join-Path $nmfDemoDir "NmfDemo.axproj"
$nmfDemoBin = Join-Path $nmfDemoDir "bin"
$vbNmfDir = Join-Path $here "..\demo\VbNmfDemo"
$vbNmfProj = Join-Path $vbNmfDir "VbNmfDemo.vbproj"
$nmfDotnetTemp = Join-Path $here "tmp_nmf_dotnet"
try {
    if (Test-Path $bclNmfBin) { Remove-Item $bclNmfBin -Recurse -Force }
    if (Test-Path $nmfDemoBin) { Remove-Item $nmfDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbNmfDir "bin")) { Remove-Item (Join-Path $vbNmfDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbNmfDir "obj")) { Remove-Item (Join-Path $vbNmfDir "obj") -Recurse -Force }
    if (Test-Path $nmfDotnetTemp) { Remove-Item $nmfDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $nmfDotnetTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $bclNmfProj, "--diags=json")
    Check "BCL Nmf static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Nmf build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Nmf sources" ((@($j.sources) -join ",") -eq "nmf_api.axm,nmf_core.axm,nmf_fit.axm")
    Check "BCL Nmf outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Nmf emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclNmfIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Nmf IR exports NMF APIs" ($bclNmfIrText -like '*define dso_local ptr @axm_fn_nmf_fit*' -and $bclNmfIrText -like '*define dso_local ptr @axm_fn_nmf_fit_tensor*' -and $bclNmfIrText -like '*define dso_local double @axm_fn_nmf_loss*' -and $bclNmfIrText -like '*define dso_local ptr @axm_fn_nmf_reconstruct*')
    Check "BCL Nmf IR references Tensor BCL" ($bclNmfIrText -like '*declare ptr @axm_impl_tensor_f64_to_vec*' -or $bclNmfIrText -like '*declare ptr @axm_impl_tensor_f64_new*')

    $r = Invoke-Axc @("build", $nmfDemoProj, "--diags=json")
    Check "Nmf demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Nmf demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Nmf demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Nmf demo exports 4 APIs" (@($j.exports).Count -eq 4)
    $nmfDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Nmf demo IR declares BCL functions" ($nmfDemoIrText -like '*declare ptr @axm_impl_nmf_fit*' -and $nmfDemoIrText -like '*declare ptr @axm_impl_nmf_reconstruct*' -and $nmfDemoIrText -like '*declare ptr @axm_impl_tensor_f64_new*' -and $nmfDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $nmfInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Nmf demo VB interop APIs" ($nmfInteropText -like "*Public Function nmf_demo_selfcheck() As Boolean*" -and $nmfInteropText -like "*Public Function nmf_demo_iris_fit(path As String, k As Long, max_iters As Long, tol As Double, seed As Long, w_out As Double(), h_out As Double(), stats_out As Double()) As Long*" -and $nmfInteropText -like "*Public Function nmf_demo_reconstruct_arrays(w_in As Double(), h_in As Double(), m As Long, n As Long, k As Long, rec_out As Double()) As Long*")

    $dotnetExe = (Get-Command dotnet).Source
    $nmfBuild = Invoke-Cmd $dotnetExe @("build", $vbNmfProj, "-v", "minimal", "--nologo", "-m:1") $here $nmfDotnetTemp
    Check "VB Nmf demo builds" ($nmfBuild.ExitCode -eq 0)
    if ($nmfBuild.ExitCode -ne 0) {
        Write-Host $nmfBuild.StdOut
        Write-Host $nmfBuild.StdErr
    } else {
        $nmfExe = Join-Path $vbNmfDir "bin\Debug\net10.0\VbNmfDemo.exe"
        Check "VB Nmf demo exe exists" (Test-Path $nmfExe)
        if (Test-Path $nmfExe) {
            $nmfRun = Invoke-Cmd $nmfExe @() $vbNmfDir $nmfDotnetTemp
            Check "VB Nmf demo exits 0" ($nmfRun.ExitCode -eq 0)
            Check "VB Nmf demo checks pass" ($nmfRun.StdOut -like "*Nmf BCL demo checks: 22, failures: 0*")
            Check "VB Nmf demo reports Iris factorization" ($nmfRun.StdOut -like "*NMF: iris(k=3,100it) loss=4.577549444311769*" -and $nmfRun.StdOut -like "*small(k=2,3000it) loss=8.940421303503615E-07*")
        }
    }
} finally {
    if (Test-Path $nmfDotnetTemp) { Remove-Item $nmfDotnetTemp -Recurse -Force }
}

# 12r. AXIOM BCL Linreg static library (least-squares linear/polynomial fitting) + Linreg AXIOM demo + VB.NET Iris regression test.
$bclLrDir = Join-Path $here "..\bcl\src\Linreg"
$bclLrProj = Join-Path $bclLrDir "Linreg.axproj"
$bclLrBin = Join-Path $bclLrDir "bin"
$lrDemoDir = Join-Path $here "..\demo\LinregAxiom"
$lrDemoProj = Join-Path $lrDemoDir "LinregDemo.axproj"
$lrDemoBin = Join-Path $lrDemoDir "bin"
$vbLrDir = Join-Path $here "..\demo\VbLinregDemo"
$vbLrProj = Join-Path $vbLrDir "VbLinregDemo.vbproj"
$lrDotnetTemp = Join-Path $here "tmp_linreg_dotnet"
try {
    if (Test-Path $bclLrBin) { Remove-Item $bclLrBin -Recurse -Force }
    if (Test-Path $lrDemoBin) { Remove-Item $lrDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbLrDir "bin")) { Remove-Item (Join-Path $vbLrDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbLrDir "obj")) { Remove-Item (Join-Path $vbLrDir "obj") -Recurse -Force }
    if (Test-Path $lrDotnetTemp) { Remove-Item $lrDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $lrDotnetTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $bclLrProj, "--diags=json")
    Check "BCL Linreg static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Linreg build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Linreg sources" ((@($j.sources) -join ",") -eq "linreg_multiple.axm,linreg_poly.axm,linreg_simple.axm,linreg_solve.axm,linreg_tensor.axm")
    Check "BCL Linreg outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Linreg emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclLrIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Linreg IR exports regression APIs" ($bclLrIrText -like '*define dso_local %AxmRec_LinregSimpleResult @axm_fn_linreg_simple_fit*' -and $bclLrIrText -like '*define dso_local ptr @axm_fn_linreg_fit(*' -and $bclLrIrText -like '*define dso_local ptr @axm_fn_linreg_lstsq*' -and $bclLrIrText -like '*define dso_local ptr @axm_fn_linreg_polyfit*' -and $bclLrIrText -like '*define dso_local ptr @axm_fn_linreg_fit_tensor*')
    Check "BCL Linreg IR references Tensor BCL" ($bclLrIrText -like '*declare ptr @axm_impl_tensor_f64_to_vec*' -or $bclLrIrText -like '*declare ptr @axm_impl_tensor_f64_new*')

    $r = Invoke-Axc @("build", $lrDemoProj, "--diags=json")
    Check "Linreg demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Linreg demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Linreg demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Linreg demo exports 9 APIs" (@($j.exports).Count -eq 9)
    $lrDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Linreg demo IR declares BCL functions" ($lrDemoIrText -like '*declare ptr @axm_impl_linreg_fit*' -and $lrDemoIrText -like '*declare ptr @axm_impl_linreg_polyfit*' -and $lrDemoIrText -like '*declare ptr @axm_impl_tensor_f64_new*' -and $lrDemoIrText -like '*declare ptr @axm_impl_df_from_csv*')
    $lrInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Linreg demo VB interop APIs" ($lrInteropText -like "*Public Function linreg_demo_selfcheck() As Boolean*" -and $lrInteropText -like "*Public Function linreg_demo_iris_multiple(path As String, ridge As Double, beta_out As Double(), fitted_out As Double(), stats_out As Double()) As Long*" -and $lrInteropText -like "*Public Function linreg_demo_polyfit_arrays(x_in As Double(), y_in As Double(), n As Long, degree As Long, coeff_out As Double(), stats_out As Double()) As Long*")

    $dotnetExe = (Get-Command dotnet).Source
    $lrBuild = Invoke-Cmd $dotnetExe @("build", $vbLrProj, "-v", "minimal", "--nologo", "-m:1") $here $lrDotnetTemp
    Check "VB Linreg demo builds" ($lrBuild.ExitCode -eq 0)
    if ($lrBuild.ExitCode -ne 0) {
        Write-Host $lrBuild.StdOut
        Write-Host $lrBuild.StdErr
    } else {
        $lrExe = Join-Path $vbLrDir "bin\Debug\net10.0\VbLinregDemo.exe"
        Check "VB Linreg demo exe exists" (Test-Path $lrExe)
        if (Test-Path $lrExe) {
            $lrRun = Invoke-Cmd $lrExe @() $vbLrDir $lrDotnetTemp
            Check "VB Linreg demo exits 0" ($lrRun.ExitCode -eq 0)
            Check "VB Linreg demo checks pass" ($lrRun.StdOut -like "*Linreg BCL demo checks: 41, failures: 0*")
            Check "VB Linreg demo reports Iris regression" ($lrRun.StdOut.Contains("Linreg: iris simple a=6.526222550894483, b=-0.22336106112989995") -and $lrRun.StdOut.Contains("iris multiple beta=[1.8559974929172862, 0.6508371593132873, 0.709131959136751, -0.5564826601670552]"))
        }
    }
} finally {
    if (Test-Path $lrDotnetTemp) { Remove-Item $lrDotnetTemp -Recurse -Force }
}

# 12s. AXIOM BCL Image static library (BMP/PNG/JPEG codecs) + Image AXIOM demo + VB.NET codec/round-trip test.
$bclImDir = Join-Path $here "..\bcl\src\Image"
$bclImProj = Join-Path $bclImDir "Image.axproj"
$bclImBin = Join-Path $bclImDir "bin"
$imDemoDir = Join-Path $here "..\demo\ImageAxiom"
$imDemoProj = Join-Path $imDemoDir "ImageDemo.axproj"
$imDemoBin = Join-Path $imDemoDir "bin"
$vbImDir = Join-Path $here "..\demo\VbImageDemo"
$vbImProj = Join-Path $vbImDir "VbImageDemo.vbproj"
$imDotnetTemp = Join-Path $here "tmp_image_dotnet"
try {
    if (Test-Path $bclImBin) { Remove-Item $bclImBin -Recurse -Force }
    if (Test-Path $imDemoBin) { Remove-Item $imDemoBin -Recurse -Force }
    if (Test-Path (Join-Path $vbImDir "bin")) { Remove-Item (Join-Path $vbImDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbImDir "obj")) { Remove-Item (Join-Path $vbImDir "obj") -Recurse -Force }
    if (Test-Path $imDotnetTemp) { Remove-Item $imDotnetTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $imDotnetTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $bclImProj, "--diags=json")
    Check "BCL Image static lib build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "BCL Image build ok + staticlibrary mode" ($j.ok -eq $true -and $j.mode -eq "staticlibrary")
    Check "BCL Image sources" ((@($j.sources) -join ",") -eq "image_api.axm,image_bmp.axm,image_bytes.axm,image_core.axm,image_jpeg_decode.axm,image_jpeg_encode.axm,image_jpeg_tables.axm,image_png.axm,image_zlib.axm")
    Check "BCL Image outputs lib/obj/ir/header exist" ((Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.object) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.header))
    Check "BCL Image emits no dll/interop" ([string]::IsNullOrEmpty($j.outputs.dll) -and [string]::IsNullOrEmpty($j.outputs.interopModule))
    $bclImIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "BCL Image IR exports BMP/PNG/JPEG APIs" ($bclImIrText -like '*define dso_local ptr @axm_fn_img_load*' -and $bclImIrText -like '*define dso_local void @axm_fn_img_save*' -and $bclImIrText -like '*define dso_local i64 @axm_fn_img_detect_format*' -and $bclImIrText -like '*define dso_local ptr @axm_fn_img_load_bmp*' -and $bclImIrText -like '*define dso_local ptr @axm_fn_img_load_png*' -and $bclImIrText -like '*define dso_local ptr @axm_fn_img_load_jpeg*' -and $bclImIrText -like '*define dso_local void @axm_fn_img_save_jpeg_quality*')

    $r = Invoke-Axc @("build", $imDemoProj, "--diags=json")
    Check "Image demo AXIOM project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "Image demo AXIOM project build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "Image demo AXIOM project outputs" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "Image demo exports 8 APIs" (@($j.exports).Count -eq 8)
    $imDemoIrText = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "Image demo IR declares BCL functions" ($imDemoIrText -like '*declare ptr @axm_impl_img_load*' -and $imDemoIrText -like '*declare void @axm_impl_img_save*' -and $imDemoIrText -like '*declare i64 @axm_impl_img_detect_format*')
    $imInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "Image demo VB interop APIs" ($imInteropText -like "*Public Function img_demo_selfcheck(tmp_dir As String) As Boolean*" -and $imInteropText -like "*Public Function img_demo_load(path As String, pixels_out As Double(), meta_out As Double()) As Long*" -and $imInteropText -like "*Public Function img_demo_save_format(path As String, fmt As Long, pixels_in As Double(), w As Long, h As Long, quality As Long) As Long*")

    $dotnetExe = (Get-Command dotnet).Source
    $imBuild = Invoke-Cmd $dotnetExe @("build", $vbImProj, "-v", "minimal", "--nologo", "-m:1") $here $imDotnetTemp
    Check "VB Image demo builds" ($imBuild.ExitCode -eq 0)
    if ($imBuild.ExitCode -ne 0) {
        Write-Host $imBuild.StdOut
        Write-Host $imBuild.StdErr
    } else {
        $imExe = Join-Path $vbImDir "bin\Debug\net10.0\VbImageDemo.exe"
        Check "VB Image demo exe exists" (Test-Path $imExe)
        if (Test-Path $imExe) {
            $imRun = Invoke-Cmd $imExe @() $vbImDir $imDotnetTemp
            Check "VB Image demo exits 0" ($imRun.ExitCode -eq 0)
            Check "VB Image demo checks pass" ($imRun.StdOut -like "*Image BCL demo checks: 66, failures: 0*")
        }
    }
} finally {
    if (Test-Path $imDotnetTemp) { Remove-Item $imDotnetTemp -Recurse -Force }
}

# 12t. AXIOM U-Net segmentation project: train and test on unet/src/data32 derived from unet/data.
$unetRoot = Join-Path (Split-Path -Parent $here) "unet"
$unetProj = Join-Path $unetRoot "src\Unet.axproj"
$unetData = Join-Path $unetRoot "src\data32"
$unetBin = Join-Path $unetRoot "src\bin"
$unetTmp = Join-Path $here "tmp_unet_dotnet"
try {
    if (Test-Path $unetBin) { Remove-Item $unetBin -Recurse -Force }
    if (Test-Path $unetTmp) { Remove-Item $unetTmp -Recurse -Force }
    New-Item -ItemType Directory -Path $unetTmp -Force | Out-Null
    Get-ChildItem -Path $unetData -Filter "pred_*.png" -File -ErrorAction SilentlyContinue | Remove-Item -Force

    $r = Invoke-Axc @("build", $unetProj, "--diags=json")
    Check "U-Net project build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "U-Net build ok + executable mode" ($j.ok -eq $true -and $j.mode -eq "executable")
    Check "U-Net sources" ((@($j.sources) -join ",") -eq "unet_data.axm,unet_main.axm,unet_model.axm,unet_ops.axm,unet_train.axm")
    Check "U-Net executable exists" (Test-OutputPath $j.outputs.executable)
    Check "U-Net dataset manifests exist" ((Test-Path (Join-Path $unetData "train.txt")) -and (Test-Path (Join-Path $unetData "val.txt")) -and (Test-Path (Join-Path $unetData "test.txt")))

    if ($j.ok -eq $true -and (Test-OutputPath $j.outputs.executable)) {
        $unetExe = $j.outputs.executable
        $unetRun = Invoke-Cmd $unetExe @($unetData, "30", "0.01") (Split-Path -Parent $here) $unetTmp
        Check "U-Net training exits 0" ($unetRun.ExitCode -eq 0)
        Check "U-Net prints config" ($unetRun.StdOut -like "*UNET_CONFIG train=16 val=4 test=4 epochs=30*")
        Check "U-Net prints 30 epoch lines" (@($unetRun.StdOut -split "`n" | Where-Object { $_ -like "UNET_EPOCH *" }).Count -eq 30)
        Check "U-Net result PASS" ($unetRun.StdOut -like "*UNET_RESULT PASS*")
        $m = [regex]::Match($unetRun.StdOut, "UNET_METRICS train_loss=([0-9.eE+-]+) test_loss=([0-9.eE+-]+) test_acc=([0-9.eE+-]+) test_dice=([0-9.eE+-]+) test_iou=([0-9.eE+-]+)")
        Check "U-Net metrics line present" $m.Success
        if ($m.Success) {
            $ci = [System.Globalization.CultureInfo]::InvariantCulture
            $trainLoss = [double]::Parse($m.Groups[1].Value, $ci)
            $testLoss = [double]::Parse($m.Groups[2].Value, $ci)
            $testAcc = [double]::Parse($m.Groups[3].Value, $ci)
            $testDice = [double]::Parse($m.Groups[4].Value, $ci)
            $testIou = [double]::Parse($m.Groups[5].Value, $ci)
            Check "U-Net train loss < 0.5" ($trainLoss -lt 0.5)
            Check "U-Net test loss < 0.5" ($testLoss -lt 0.5)
            Check "U-Net test accuracy >= 0.85" ($testAcc -ge 0.85)
            Check "U-Net test Dice >= 0.55" ($testDice -ge 0.55)
            Check "U-Net test IoU >= 0.40" ($testIou -ge 0.40)
            Write-Host ("U-Net metrics: train_loss=" + $trainLoss.ToString($ci) + ", test_loss=" + $testLoss.ToString($ci) + ", test_acc=" + $testAcc.ToString($ci) + ", test_dice=" + $testDice.ToString($ci) + ", test_iou=" + $testIou.ToString($ci))
        }
        $predCount = @(Get-ChildItem -Path $unetData -Filter "pred_*.png" -File -ErrorAction SilentlyContinue).Count
        Check "U-Net wrote 4 test prediction masks" ($predCount -eq 4)
    }
} finally {
    if (Test-Path $unetTmp) { Remove-Item $unetTmp -Recurse -Force }
}

# 13. Demo: AXIOM PCA library project + VB.NET demo consuming bezdekIris.csv and the generated API.
$demoDir = [System.IO.Path]::GetFullPath((Join-Path $here "..\demo"))
$pcaProj = Join-Path $demoDir "PcaAxiom\PcaDemo.axproj"
$vbDemoDir = Join-Path $demoDir "VbPcaDemo"
$vbDemoProj = Join-Path $vbDemoDir "VbPcaDemo.vbproj"
$demoTemp = Join-Path $here "tmp_demo_dotnet"

try {
    if (Test-Path $demoTemp) { Remove-Item $demoTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $demoTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $pcaProj, "--diags=json")
    Check "PCA axproj build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "PCA axproj build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "PCA axproj sources" ((@($j.sources) -join ",") -eq "pca.axm")
    Check "PCA axproj dll/lib/ir/interop exist" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "PCA export pca_fit only" ((@($j.exports).Count -eq 1) -and (@($j.exports)[0].name -eq "pca_fit"))
    Check "PCA export ABI params" ((@($j.exports)[0].returnType -eq "Void") -and (@($j.exports)[0].parameters.Count -eq 10) -and (@($j.exports)[0].parameters[0].type -eq "F64Array"))

    $pcaInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "PCA interop pins Double arrays" ($pcaInteropText -like "*Public Sub pca_fit(*samples As Double()*" -and $pcaInteropText -like "*GCHandle.Alloc*GCHandleType.Pinned*")

    # The plain PCA VB consumer (VbPcaDemo) was replaced by the tensor and SIMD
    # variants (sections 12p and 15); skip the consumer when the project is absent.
    if (Test-Path $vbDemoProj) {
        if (Test-Path (Join-Path $vbDemoDir "bin")) { Remove-Item (Join-Path $vbDemoDir "bin") -Recurse -Force }
        if (Test-Path (Join-Path $vbDemoDir "obj")) { Remove-Item (Join-Path $vbDemoDir "obj") -Recurse -Force }

        $dotnetExe = (Get-Command dotnet).Source
        $demoBuild = Invoke-Cmd $dotnetExe @("build", $vbDemoProj, "-v", "minimal", "--nologo", "-m:1") $here $demoTemp
        Check "VB PCA demo builds" ($demoBuild.ExitCode -eq 0)
        if ($demoBuild.ExitCode -ne 0) {
            Write-Host $demoBuild.StdOut
            Write-Host $demoBuild.StdErr
        } else {
            $demoExe = Join-Path $vbDemoDir "bin\Debug\net10.0\VbPcaDemo.exe"
            Check "VB PCA demo exe exists" (Test-Path $demoExe)
            if (Test-Path $demoExe) {
                $demoRun = Invoke-Cmd $demoExe @() $vbDemoDir $demoTemp
                Check "VB PCA demo exits 0" ($demoRun.ExitCode -eq 0)
                $demoOut = $demoRun.StdOut
                Check "VB PCA demo reads Iris 150x4" ($demoOut -like "*Rows: 150, Features (d): 4, Components (k): 4*")
                Check "VB PCA demo means" ($demoOut -like "*D1:     5.84333333*" -and $demoOut -like "*D4:     1.19933333*")
                Check "VB PCA demo PC1 ratio" ($demoOut -like "*PC1     4.20005343     0.92461872     0.92461872*")
                Check "VB PCA demo PC2 ratio" ($demoOut -like "*PC2     0.24105294     0.05306648     0.97768521*")
                Check "VB PCA demo loadings" ($demoOut -like "*PC1: 0.36138659  -0.08452251  0.85667061  0.35828920*")
                Check "VB PCA demo scores" ($demoOut -like "*-2.68412563*0.31939725*Iris-setosa*")
                Check "VB PCA demo self checks" ($demoOut -like "*PCA demo checks: 30, failures: 0*")
            }
        }
    }
} finally {
    if (Test-Path $demoTemp) { Remove-Item $demoTemp -Recurse -Force }
}

# 14. Demo: AXIOM MLP library project + VB.NET training/inference demo on bezdekIris.csv.
$mlpProj = Join-Path $demoDir "MlpAxiom\MlpDemo.axproj"
$vbMlpDir = Join-Path $demoDir "VbMlpDemo"
$vbMlpProj = Join-Path $vbMlpDir "VbMlpDemo.vbproj"
$mlpTemp = Join-Path $here "tmp_mlp_dotnet"

try {
    if (Test-Path $mlpTemp) { Remove-Item $mlpTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $mlpTemp -Force | Out-Null

    $r = Invoke-Axc @("build", $mlpProj, "--diags=json")
    Check "MLP axproj build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "MLP axproj build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "MLP axproj sources" ((@($j.sources) -join ",") -eq "mlp.axm")
    Check "MLP axproj dll/lib/ir/interop exist" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    $mlpExports = @($j.exports | ForEach-Object { $_.name })
    Check "MLP exports three APIs" (@($mlpExports).Count -eq 3 -and ($mlpExports -contains "mlp_init") -and ($mlpExports -contains "mlp_train_epoch") -and ($mlpExports -contains "mlp_predict_proba"))

    $mlpInteropText = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "MLP interop training API" ($mlpInteropText -like "*Public Function mlp_train_epoch(*w1 As Double()*ws As Double()) As Double*")
    Check "MLP interop inference API" ($mlpInteropText -like "*Public Sub mlp_predict_proba(*probs As Double()*")

    if (Test-Path (Join-Path $vbMlpDir "bin")) { Remove-Item (Join-Path $vbMlpDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbMlpDir "obj")) { Remove-Item (Join-Path $vbMlpDir "obj") -Recurse -Force }

    $dotnetExe = (Get-Command dotnet).Source
    $mlpBuild = Invoke-Cmd $dotnetExe @("build", $vbMlpProj, "-v", "minimal", "--nologo", "-m:1") $here $mlpTemp
    Check "VB MLP demo builds" ($mlpBuild.ExitCode -eq 0)
    if ($mlpBuild.ExitCode -ne 0) {
        Write-Host $mlpBuild.StdOut
        Write-Host $mlpBuild.StdErr
    } else {
        $mlpExe = Join-Path $vbMlpDir "bin\Debug\net10.0\VbMlpDemo.exe"
        Check "VB MLP demo exe exists" (Test-Path $mlpExe)
        if (Test-Path $mlpExe) {
            $mlpRun = Invoke-Cmd $mlpExe @() $vbMlpDir $mlpTemp
            Check "VB MLP demo exits 0" ($mlpRun.ExitCode -eq 0)
            $mlpOut = $mlpRun.StdOut
            Check "VB MLP demo split" ($mlpOut -like "*Split: train=120, test=30*")
            Check "VB MLP demo check summary" ($mlpOut -like "*MLP demo checks: 7, failures: 0*")
            Check "VB MLP demo predicts classes" ($mlpOut -like "*Iris-setosa*" -and $mlpOut -like "*Iris-versicolor*" -and $mlpOut -like "*Iris-virginica*")
            if ($mlpOut -match 'Test accuracy:\s+([0-9.]+)\s*%') {
                Check "VB MLP test accuracy >= 90%" ([double]$Matches[1] -ge 90.0)
            } else {
                Check "VB MLP test accuracy parsed" $false
            }
            if ($mlpOut -match 'Train accuracy:\s+([0-9.]+)\s*%') {
                Check "VB MLP train accuracy >= 90%" ([double]$Matches[1] -ge 90.0)
            } else {
                Check "VB MLP train accuracy parsed" $false
            }
        }
    }
} finally {
    if (Test-Path $mlpTemp) { Remove-Item $mlpTemp -Recurse -Force }
}

# 15. Demo: AXIOM SIMD PCA library project + VB.NET demo consuming bezdekIris.csv.
$pcaSimdDir = Join-Path $demoDir "PcaSimdAxiom"
$pcaSimdProj = Join-Path $pcaSimdDir "PcaSimdDemo.axproj"
$vbPcaSimdDir = Join-Path $demoDir "VbPcaSimdDemo"
$vbPcaSimdProj = Join-Path $vbPcaSimdDir "VbPcaSimdDemo.vbproj"
$pcaSimdTemp = Join-Path $here "tmp_pca_simd_dotnet"

try {
    if (Test-Path $pcaSimdTemp) { Remove-Item $pcaSimdTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $pcaSimdTemp -Force | Out-Null
    if (Test-Path (Join-Path $pcaSimdDir "bin")) { Remove-Item (Join-Path $pcaSimdDir "bin") -Recurse -Force }

    $r = Invoke-Axc @("build", $pcaSimdProj, "--diags=json")
    Check "PCA SIMD axproj build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "PCA SIMD axproj build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "PCA SIMD axproj sources" ((@($j.sources) -join ",") -eq "pca_simd.axm")
    Check "PCA SIMD axproj dll/lib/ir/interop exist" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    Check "PCA SIMD export pca_fit only" ((@($j.exports).Count -eq 1) -and (@($j.exports)[0].name -eq "pca_fit"))
    Check "PCA SIMD export ABI params" ((@($j.exports)[0].returnType -eq "Void") -and (@($j.exports)[0].parameters.Count -eq 10) -and (@($j.exports)[0].parameters[0].type -eq "F64Array"))

    $pcaSimdIr = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "PCA SIMD IR contains vector ops" ($pcaSimdIr -like '*fadd <4 x double>*' -and $pcaSimdIr -like '*fmul <4 x double>*' -and $pcaSimdIr -like '*load <4 x double>, ptr*')
    $pcaSimdInterop = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "PCA SIMD interop pins Double arrays" ($pcaSimdInterop -like "*Public Sub pca_fit(*samples As Double()*" -and $pcaSimdInterop -like "*GCHandle.Alloc*GCHandleType.Pinned*")

    if (Test-Path (Join-Path $vbPcaSimdDir "bin")) { Remove-Item (Join-Path $vbPcaSimdDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbPcaSimdDir "obj")) { Remove-Item (Join-Path $vbPcaSimdDir "obj") -Recurse -Force }
    $dotnetExe = (Get-Command dotnet).Source
    $pcaSimdBuild = Invoke-Cmd $dotnetExe @("build", $vbPcaSimdProj, "-v", "minimal", "--nologo", "-m:1") $here $pcaSimdTemp
    Check "VB PCA SIMD demo builds" ($pcaSimdBuild.ExitCode -eq 0)
    if ($pcaSimdBuild.ExitCode -ne 0) {
        Write-Host $pcaSimdBuild.StdOut
        Write-Host $pcaSimdBuild.StdErr
    } else {
        $pcaSimdExe = Join-Path $vbPcaSimdDir "bin\Debug\net10.0\VbPcaSimdDemo.exe"
        Check "VB PCA SIMD demo exe exists" (Test-Path $pcaSimdExe)
        if (Test-Path $pcaSimdExe) {
            $pcaSimdRun = Invoke-Cmd $pcaSimdExe @() $vbPcaSimdDir $pcaSimdTemp
            Check "VB PCA SIMD demo exits 0" ($pcaSimdRun.ExitCode -eq 0)
            $pcaSimdOut = $pcaSimdRun.StdOut
            Check "VB PCA SIMD demo reads Iris 150x4" ($pcaSimdOut -like "*Rows: 150, Features (d): 4, Components (k): 4*")
            Check "VB PCA SIMD demo means" ($pcaSimdOut -like "*D1:     5.84333333*" -and $pcaSimdOut -like "*D4:     1.19933333*")
            Check "VB PCA SIMD demo PC1 ratio" ($pcaSimdOut -like "*PC1     4.20005343     0.92461872     0.92461872*")
            Check "VB PCA SIMD demo PC2 ratio" ($pcaSimdOut -like "*PC2     0.24105294     0.05306648     0.97768521*")
            Check "VB PCA SIMD demo loadings" ($pcaSimdOut -like "*PC1: 0.36138659  -0.08452251  0.85667061  0.35828920*")
            Check "VB PCA SIMD demo scores" ($pcaSimdOut -like "*-2.68412563*0.31939725*Iris-setosa*")
            Check "VB PCA SIMD demo self checks" ($pcaSimdOut -like "*PCA SIMD demo checks: 34, failures: 0*")
        }
    }
} finally {
    if (Test-Path $pcaSimdTemp) { Remove-Item $pcaSimdTemp -Recurse -Force }
}

# 16. Demo: AXIOM SIMD MLP library project + VB.NET training/inference demo.
$mlpSimdDir = Join-Path $demoDir "MlpSimdAxiom"
$mlpSimdProj = Join-Path $mlpSimdDir "MlpSimdDemo.axproj"
$vbMlpSimdDir = Join-Path $demoDir "VbMlpSimdDemo"
$vbMlpSimdProj = Join-Path $vbMlpSimdDir "VbMlpSimdDemo.vbproj"
$mlpSimdTemp = Join-Path $here "tmp_mlp_simd_dotnet"

try {
    if (Test-Path $mlpSimdTemp) { Remove-Item $mlpSimdTemp -Recurse -Force }
    New-Item -ItemType Directory -Path $mlpSimdTemp -Force | Out-Null
    if (Test-Path (Join-Path $mlpSimdDir "bin")) { Remove-Item (Join-Path $mlpSimdDir "bin") -Recurse -Force }

    $r = Invoke-Axc @("build", $mlpSimdProj, "--diags=json")
    Check "MLP SIMD axproj build exit 0" ($r.ExitCode -eq 0)
    $j = Convert-Json $r.StdOut
    Check "MLP SIMD axproj build ok" ($j.ok -eq $true -and $j.mode -eq "library")
    Check "MLP SIMD axproj sources" ((@($j.sources) -join ",") -eq "mlp_simd.axm")
    Check "MLP SIMD axproj dll/lib/ir/interop exist" ((Test-OutputPath $j.outputs.dll) -and (Test-OutputPath $j.outputs.staticLibrary) -and (Test-OutputPath $j.outputs.ir) -and (Test-OutputPath $j.outputs.interopModule))
    $mlpSimdExports = @($j.exports | ForEach-Object { $_.name })
    Check "MLP SIMD exports three APIs" (@($mlpSimdExports).Count -eq 3 -and ($mlpSimdExports -contains "mlp_init") -and ($mlpSimdExports -contains "mlp_train_epoch") -and ($mlpSimdExports -contains "mlp_predict_proba"))

    $mlpSimdIr = [System.IO.File]::ReadAllText($j.outputs.ir)
    Check "MLP SIMD IR contains vector ops" ($mlpSimdIr -like '*fmul <4 x double>*' -and $mlpSimdIr -like '*fsub <4 x double>*' -and $mlpSimdIr -like '*load <4 x double>, ptr*')
    $mlpSimdInterop = [System.IO.File]::ReadAllText($j.outputs.interopModule)
    Check "MLP SIMD interop training API" ($mlpSimdInterop -like "*Public Function mlp_train_epoch(*w1 As Double()*ws As Double()) As Double*")
    Check "MLP SIMD interop inference API" ($mlpSimdInterop -like "*Public Sub mlp_predict_proba(*probs As Double()*")

    if (Test-Path (Join-Path $vbMlpSimdDir "bin")) { Remove-Item (Join-Path $vbMlpSimdDir "bin") -Recurse -Force }
    if (Test-Path (Join-Path $vbMlpSimdDir "obj")) { Remove-Item (Join-Path $vbMlpSimdDir "obj") -Recurse -Force }
    $dotnetExe = (Get-Command dotnet).Source
    $mlpSimdBuild = Invoke-Cmd $dotnetExe @("build", $vbMlpSimdProj, "-v", "minimal", "--nologo", "-m:1") $here $mlpSimdTemp
    Check "VB MLP SIMD demo builds" ($mlpSimdBuild.ExitCode -eq 0)
    if ($mlpSimdBuild.ExitCode -ne 0) {
        Write-Host $mlpSimdBuild.StdOut
        Write-Host $mlpSimdBuild.StdErr
    } else {
        $mlpSimdExe = Join-Path $vbMlpSimdDir "bin\Debug\net10.0\VbMlpSimdDemo.exe"
        Check "VB MLP SIMD demo exe exists" (Test-Path $mlpSimdExe)
        if (Test-Path $mlpSimdExe) {
            $mlpSimdRun = Invoke-Cmd $mlpSimdExe @() $vbMlpSimdDir $mlpSimdTemp
            Check "VB MLP SIMD demo exits 0" ($mlpSimdRun.ExitCode -eq 0)
            $mlpSimdOut = $mlpSimdRun.StdOut
            Check "VB MLP SIMD demo split" ($mlpSimdOut -like "*Split: train=120, test=30*")
            Check "VB MLP SIMD demo check summary" ($mlpSimdOut -like "*MLP SIMD demo checks: 7, failures: 0*")
            Check "VB MLP SIMD demo predicts classes" ($mlpSimdOut -like "*Iris-setosa*" -and $mlpSimdOut -like "*Iris-versicolor*" -and $mlpSimdOut -like "*Iris-virginica*")
            if ($mlpSimdOut -match 'Test accuracy:\s+([0-9.]+)\s*%') {
                Check "VB MLP SIMD test accuracy >= 90%" ([double]$Matches[1] -ge 90.0)
            } else {
                Check "VB MLP SIMD test accuracy parsed" $false
            }
            if ($mlpSimdOut -match 'Train accuracy:\s+([0-9.]+)\s*%') {
                Check "VB MLP SIMD train accuracy >= 90%" ([double]$Matches[1] -ge 90.0)
            } else {
                Check "VB MLP SIMD train accuracy parsed" $false
            }
        }
    }
} finally {
    if (Test-Path $mlpSimdTemp) { Remove-Item $mlpSimdTemp -Recurse -Force }
}


# 18. BCL document libraries (Xml, Html, Yaml) and their DebugAudit test suite
$fmtTmp = Join-Path $here "_tmp_formats"
New-Item -ItemType Directory -Force -Path $fmtTmp | Out-Null
try {
    $repoRoot2 = Split-Path -Parent $here
    $xmlProj = Join-Path $repoRoot2 "bcl\src\Xml\Xml.axproj"
    $htmlProj = Join-Path $repoRoot2 "bcl\src\Html\Html.axproj"
    $yamlProj = Join-Path $repoRoot2 "bcl\src\Yaml\Yaml.axproj"
    $fmtAuditProj = Join-Path $here "Valid\BclFormatsAudit\BclFormatsAudit.axproj"

    foreach ($p in @($xmlProj, $htmlProj, $yamlProj)) {
        $pn = [System.IO.Path]::GetFileNameWithoutExtension($p)
        $b = Invoke-Axc @("build", $p, "--diags=json")
        Check "$pn BCL library builds" ($b.ExitCode -eq 0)
        if ($b.ExitCode -eq 0) {
            $bj = $b.StdOut | ConvertFrom-Json
            Check "$pn build ok" ($bj.ok -eq $true)
            Check "$pn static library exists" (Test-Path $bj.outputs.staticLibrary)
            Check "$pn header exists" (Test-Path $bj.outputs.header)
        }
    }

    $fmtReport = Join-Path $fmtTmp "formats_audit.json"
    $fmtAudit = Invoke-Axc @("audit", $fmtAuditProj, "--report", $fmtReport, "--out", (Join-Path $fmtTmp "formats_audit.exe"))
    Check "BCL formats DebugAudit suite exits 0" ($fmtAudit.ExitCode -eq 0)
    Check "BCL formats DebugAudit dump shows 0 failures" ($fmtAudit.StdOut -like "*DebugAudit: 0 capture(s), 0 failure(s)*")
    if (Test-Path $fmtReport) {
        $fr = [System.IO.File]::ReadAllText($fmtReport) | ConvertFrom-Json
        Check "BCL formats audit failureCount 0" ($fr.failureCount -eq 0)
        Check "BCL formats audit records >= 26" (@($fr.records).Count -ge 26)
        $titles = @($fr.records | Where-Object { $_.kind -eq "Mark" -and $_.message -like "test = *" } | ForEach-Object { $_.message })
        Check "BCL formats audit ran XML tests" (@($titles | Where-Object { $_ -like "*xml:*" }).Count -ge 5)
        Check "BCL formats audit ran HTML tests" (@($titles | Where-Object { $_ -like "*html:*" }).Count -ge 4)
        Check "BCL formats audit ran YAML tests" (@($titles | Where-Object { $_ -like "*yaml:*" }).Count -ge 5)
        Check "BCL formats audit honored @audit_skip" (@($titles | Where-Object { $_ -like "*skipped*" }).Count -eq 0)
    } else {
        Check "BCL formats audit report exists" $false
    }

    $fmtRelease = Invoke-Axc @("audit", $fmtAuditProj, "--release", "--out", (Join-Path $fmtTmp "formats_audit_release.exe"))
    Check "BCL formats DebugAudit suite passes in --release" ($fmtRelease.ExitCode -eq 0)
} finally {
    if (Test-Path $fmtTmp) { Remove-Item $fmtTmp -Recurse -Force }
}

# 18b. Optional CUDA BCL, embedded CUDA resources and Tensor backend
$cudaTmp = Join-Path $here "_tmp_cuda"
New-Item -ItemType Directory -Force -Path $cudaTmp | Out-Null
try {
    $repoRootCuda = Split-Path -Parent $here
    $cudaProj = Join-Path $repoRootCuda "bcl\src\Cuda\Cuda.axproj"
    $tensorProj = Join-Path $repoRootCuda "bcl\src\Tensor\Tensor.axproj"
    $cudaAuditProj = Join-Path $here "Valid\CudaGpuAudit\CudaGpuAudit.axproj"

    foreach ($p in @($cudaProj, $tensorProj)) {
        $pn = [System.IO.Path]::GetFileNameWithoutExtension($p)
        $b = Invoke-Axc @("build", $p, "--diags=json")
        Check "$pn BCL library builds" ($b.ExitCode -eq 0)
        if ($b.ExitCode -eq 0) {
            $bj = $b.StdOut | ConvertFrom-Json
            Check "$pn build ok" ($bj.ok -eq $true)
            Check "$pn static library exists" (Test-Path $bj.outputs.staticLibrary)
            Check "$pn header exists" (Test-Path $bj.outputs.header)
        }
    }

    $cudaReport = Join-Path $cudaTmp "cuda_audit.json"
    $cudaAudit = Invoke-Axc @("audit", $cudaAuditProj, "--report", $cudaReport, "--out", (Join-Path $cudaTmp "cuda_audit.exe"))
    Check "CUDA DebugAudit suite exits 0 (skips cleanly without CUDA)" ($cudaAudit.ExitCode -eq 0)
    Check "CUDA DebugAudit suite has 0 failures" ($cudaAudit.StdOut -like "*DebugAudit: * 0 failure(s)*")
    if (Test-Path $cudaReport) {
        $cr = [System.IO.File]::ReadAllText($cudaReport) | ConvertFrom-Json
        Check "CUDA audit failureCount 0" ($cr.failureCount -eq 0)
        $cudaTitles = @($cr.records | Where-Object { $_.kind -eq "Mark" -and $_.message -like "test = *" } | ForEach-Object { $_.message })
        Check "CUDA audit ran all six tests" (@($cudaTitles | Where-Object { $_ -like "*cuda:*" }).Count -ge 1 -and @($cudaTitles | Where-Object { $_ -like "*tensor:*" }).Count -ge 5)
    } else {
        Check "CUDA audit report exists" $false
    }
} finally {
    if (Test-Path $cudaTmp) { Remove-Item -Path $cudaTmp -Recurse -Force }
}

# 18c. CNN, GNN, SNN and LNN neural model BCL libraries
$nnTmp = Join-Path $here "_tmp_nn"
New-Item -ItemType Directory -Force -Path $nnTmp | Out-Null
try {
    $repoRootNn = Split-Path -Parent $here
    $nnProjects = @(
        (Join-Path $repoRootNn "bcl\src\Cnn\Cnn.axproj"),
        (Join-Path $repoRootNn "bcl\src\Gnn\Gnn.axproj"),
        (Join-Path $repoRootNn "bcl\src\Snn\Snn.axproj"),
        (Join-Path $repoRootNn "bcl\src\Lnn\Lnn.axproj")
    )
    foreach ($p in $nnProjects) {
        $pn = [System.IO.Path]::GetFileNameWithoutExtension($p)
        $b = Invoke-Axc @("build", $p, "--diags=json")
        Check "$pn BCL library builds" ($b.ExitCode -eq 0)
        if ($b.ExitCode -eq 0) {
            $bj = $b.StdOut | ConvertFrom-Json
            Check "$pn build ok" ($bj.ok -eq $true)
            Check "$pn static library exists" (Test-Path $bj.outputs.staticLibrary)
            Check "$pn header exists" (Test-Path $bj.outputs.header)
        }
    }

    $nnAuditProj = Join-Path $here "Valid\NeuralNetsAudit\NeuralNetsAudit.axproj"
    $nnReport = Join-Path $nnTmp "neural_audit.json"
    $nnAudit = Invoke-Axc @("audit", $nnAuditProj, "--report", $nnReport, "--out", (Join-Path $nnTmp "neural_audit.exe"))
    Check "CNN/GNN/SNN/LNN DebugAudit suite exits 0" ($nnAudit.ExitCode -eq 0)
    Check "CNN/GNN/SNN/LNN DebugAudit suite has 0 failures" ($nnAudit.StdOut -like "*DebugAudit: * 0 failure(s)*")
    if (Test-Path $nnReport) {
        $nr = [System.IO.File]::ReadAllText($nnReport) | ConvertFrom-Json
        Check "CNN/GNN/SNN/LNN audit failureCount 0" ($nr.failureCount -eq 0)
        $nnTitles = @($nr.records | Where-Object { $_.kind -eq "Mark" -and $_.message -like "test = *" } | ForEach-Object { $_.message })
        Check "Neural audit ran CNN test" (@($nnTitles | Where-Object { $_ -like "*cnn:*" }).Count -ge 1)
        Check "Neural audit ran GNN test" (@($nnTitles | Where-Object { $_ -like "*gnn:*" }).Count -ge 1)
        Check "Neural audit ran SNN test" (@($nnTitles | Where-Object { $_ -like "*snn:*" }).Count -ge 1)
        Check "Neural audit ran LNN test" (@($nnTitles | Where-Object { $_ -like "*lnn:*" }).Count -ge 1)
    } else {
        Check "CNN/GNN/SNN/LNN audit report exists" $false
    }
} finally {
    if (Test-Path $nnTmp) { Remove-Item -Path $nnTmp -Recurse -Force }
}

# 18d. Transformer, BERT, T5 and NLP tokenizer libraries
$tfTmp = Join-Path $here "_tmp_transformers"
New-Item -ItemType Directory -Force -Path $tfTmp | Out-Null
try {
    $repoRootTf = Split-Path -Parent $here
    $tfProjects = @(
        (Join-Path $repoRootTf "bcl\src\Transformer\Transformer.axproj"),
        (Join-Path $repoRootTf "bcl\src\Bert\Bert.axproj"),
        (Join-Path $repoRootTf "bcl\src\T5\T5.axproj"),
        (Join-Path $repoRootTf "bcl\src\Nlp\Nlp.axproj")
    )
    foreach ($p in $tfProjects) {
        $pn = [System.IO.Path]::GetFileNameWithoutExtension($p)
        $b = Invoke-Axc @("build", $p, "--diags=json")
        Check "$pn BCL library builds" ($b.ExitCode -eq 0)
        if ($b.ExitCode -eq 0) {
            $bj = $b.StdOut | ConvertFrom-Json
            Check "$pn build ok" ($bj.ok -eq $true)
            Check "$pn static library exists" (Test-Path $bj.outputs.staticLibrary)
            Check "$pn header exists" (Test-Path $bj.outputs.header)
        }
    }

    $tfAuditProj = Join-Path $here "Valid\TransformersNlpAudit\TransformersNlpAudit.axproj"
    $tfReport = Join-Path $tfTmp "transformers_audit.json"
    $tfAudit = Invoke-Axc @("audit", $tfAuditProj, "--report", $tfReport, "--out", (Join-Path $tfTmp "transformers_audit.exe"))
    Check "Transformer/BERT/T5/NLP DebugAudit suite exits 0" ($tfAudit.ExitCode -eq 0)
    Check "Transformer/BERT/T5/NLP DebugAudit suite has 0 failures" ($tfAudit.StdOut -like "*DebugAudit: * 0 failure(s)*")
    if (Test-Path $tfReport) {
        $tr = [System.IO.File]::ReadAllText($tfReport) | ConvertFrom-Json
        Check "Transformer/BERT/T5/NLP audit failureCount 0" ($tr.failureCount -eq 0)
        $tfTitles = @($tr.records | Where-Object { $_.kind -eq "Mark" -and $_.message -like "test = *" } | ForEach-Object { $_.message })
        Check "Transformer/BERT/T5/NLP audit ran all four tests" ($tfTitles.Count -ge 4 -and @($tfTitles | Where-Object { $_ -like "*nlp:*" }).Count -ge 1)
    } else {
        Check "Transformer/BERT/T5/NLP audit report exists" $false
    }
} finally {
    if (Test-Path $tfTmp) { Remove-Item -Path $tfTmp -Recurse -Force }
}

# 18e. DeepSeek-style LLM project (MoE, KV cache, training, agent tools)
$dsTmp = Join-Path $here "_tmp_deepseek"
New-Item -ItemType Directory -Force -Path $dsTmp | Out-Null
try {
    $repoRootDs = Split-Path -Parent $here
    $dsProj = Join-Path $repoRootDs "deepseek\src\Deepseek.axproj"
    $dsBuild = Invoke-Axc @("build", $dsProj, "--diags=json")
    Check "DeepSeek project builds" ($dsBuild.ExitCode -eq 0)
    if ($dsBuild.ExitCode -eq 0) {
        $dbj = $dsBuild.StdOut | ConvertFrom-Json
        Check "DeepSeek build ok" ($dbj.ok -eq $true)
        Check "DeepSeek static library exists" (Test-Path $dbj.outputs.staticLibrary)
        Check "DeepSeek header exists" (Test-Path $dbj.outputs.header)
    }
    $dsAuditProj = Join-Path $repoRootDs "deepseek\test\DeepseekAudit\DeepseekAudit.axproj"
    $dsReport = Join-Path $dsTmp "deepseek_audit.json"
    $dsAudit = Invoke-Axc @("audit", $dsAuditProj, "--report", $dsReport, "--out", (Join-Path $dsTmp "deepseek_audit.exe"))
    Check "DeepSeek DebugAudit suite exits 0" ($dsAudit.ExitCode -eq 0)
    Check "DeepSeek DebugAudit suite has 0 failures" ($dsAudit.StdOut -like "*DebugAudit: * 0 failure(s)*")
    if (Test-Path $dsReport) {
        $dr = [System.IO.File]::ReadAllText($dsReport) | ConvertFrom-Json
        Check "DeepSeek audit failureCount 0" ($dr.failureCount -eq 0)
        $dsTitles = @($dr.records | Where-Object { $_.kind -eq "Mark" -and $_.message -like "test = *" } | ForEach-Object { $_.message })
        Check "DeepSeek audit ran 4 tests" ($dsTitles.Count -ge 4 -and @($dsTitles | Where-Object { $_ -like "*agent loop*" }).Count -ge 1)
    } else {
        Check "DeepSeek audit report exists" $false
    }
} finally {
    if (Test-Path $dsTmp) { Remove-Item -Path $dsTmp -Recurse -Force }
}

# 17. Custom annotations ( [@name ...] ), JSON BCL and DebugAudit
$repoRoot = Split-Path -Parent $here
$annTmp = Join-Path $here "_tmp_annotations"
New-Item -ItemType Directory -Force -Path $annTmp | Out-Null
try {
    $annotationFixture = Join-Path $here "Valid\debug_audit_selfcheck.axm"
    $annotationInvalid = Join-Path $here "Invalid\annotation_misplaced.axm"
    $jsonProj = Join-Path $repoRoot "bcl\src\Json\Json.axproj"
    $auditProj = Join-Path $repoRoot "bcl\src\DebugAudit\DebugAudit.axproj"
    $jsonSrcDir = Join-Path $repoRoot "bcl\src\Json"
    $jsonFixture = Join-Path $here "Valid\json_roundtrip.axm"

    $annList = Invoke-Axc @("--annotations", $annotationFixture)
    Check "annotations manifest succeeds" ($annList.ExitCode -eq 0)
    if ($annList.ExitCode -eq 0) {
        $annJson = $annList.StdOut | ConvertFrom-Json
        Check "annotations manifest count" ($annJson.count -ge 4)
        Check "annotations manifest contains @test" (@($annJson.annotations | Where-Object { $_.name -eq "test" }).Count -ge 1)
        Check "annotations manifest contains @audit_setup" (@($annJson.annotations | Where-Object { $_.name -eq "audit_setup" }).Count -ge 1)
    }
    $annFmt = Invoke-Axc @("--fmt", $annotationFixture)
    Check "canonical fmt preserves annotations" ($annFmt.ExitCode -eq 0 -and $annFmt.StdOut -like '*[@test "check passes in DEBUG build"]*')
    $annBad = Invoke-Axc @("--diags=json", $annotationInvalid)
    Check "misplaced annotation reports P0109" ($annBad.ExitCode -ne 0 -and $annBad.StdOut -like '*P0109*')
    foreach ($code in @("L0010", "P0109", "P0110")) {
        $explain = Invoke-Axc @("explain", $code)
        Check "explain $code" ($explain.ExitCode -eq 0)
    }

    $jsonBuild = Invoke-Axc @("build", $jsonProj, "--diags=json")
    Check "JSON BCL static library builds" ($jsonBuild.ExitCode -eq 0)
    if ($jsonBuild.ExitCode -eq 0) {
        $jb = $jsonBuild.StdOut | ConvertFrom-Json
        Check "JSON BCL build ok" ($jb.ok -eq $true)
        Check "JSON BCL emits annotation manifest" ((Test-Path $jb.outputs.annotations))
    }
    $jsonCombined = Join-Path $annTmp "json_combined.axm"
    $jsonParts = New-Object System.Collections.Generic.List[string]
    foreach ($jf in (Get-ChildItem -Path $jsonSrcDir -Filter "*.axm" -File | Sort-Object Name)) {
        $jsonParts.Add([System.IO.File]::ReadAllText($jf.FullName))
    }
    $jsonParts.Add([System.IO.File]::ReadAllText($jsonFixture))
    $jsonParts.Add("(defn main -> Int (if (json_roundtrip_selfcheck) 0 1))")
    [System.IO.File]::WriteAllText($jsonCombined, (($jsonParts -join "`n") + "`n"), (New-Object System.Text.UTF8Encoding($false)))
    $jsonRun = Invoke-Axc @("run", $jsonCombined, "--out", (Join-Path $annTmp "json_combined.exe"))
    Check "JSON BCL roundtrip selfcheck passes" ($jsonRun.ExitCode -eq 0)

    $auditBuild = Invoke-Axc @("build", $auditProj, "--diags=json")
    Check "DebugAudit BCL static library builds" ($auditBuild.ExitCode -eq 0)

    $auditReport = Join-Path $annTmp "audit_report.json"
    $auditRun = Invoke-Axc @("audit", $annotationFixture, "--report", $auditReport, "--out", (Join-Path $annTmp "selfcheck.audit.exe"))
    Check "axc audit selfcheck exits 0" ($auditRun.ExitCode -eq 0)
    Check "axc audit prints dump" ($auditRun.StdOut -like '*DebugAudit: 1 capture(s), 0 failure(s)*')
    if (Test-Path $auditReport) {
        $ar = [System.IO.File]::ReadAllText($auditReport) | ConvertFrom-Json
        Check "axc audit report failureCount 0" ($ar.failureCount -eq 0)
        Check "axc audit report has records" (@($ar.records).Count -ge 4)
        Check "axc audit report captures expression text" ($ar.captures.PSObject.Properties.Name -contains "(str value)")
    } else {
        Check "axc audit report file exists" $false
    }

    $failFixture = Join-Path $annTmp "failing_audit.axm"
    [System.IO.File]::WriteAllText($failFixture, "[@test `"intentional failure`"]`n(defn failing_test -> Bool (debug_audit_test (= 1 2)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $failReport = Join-Path $annTmp "failing_report.json"
    $failRun = Invoke-Axc @("audit", $failFixture, "--report", $failReport, "--out", (Join-Path $annTmp "failing.audit.exe"))
    Check "axc audit failing test exits 1" ($failRun.ExitCode -eq 1)
    if (Test-Path $failReport) {
        $fr = [System.IO.File]::ReadAllText($failReport) | ConvertFrom-Json
        Check "axc audit failing report failureCount >= 1" ($fr.failureCount -ge 1)
        $assertion = @($fr.records | Where-Object { $_.kind -eq "Assertion" })[0]
        Check "axc audit assertion injects expression" ($assertion.expression -eq "(= 1 2)")
        Check "axc audit assertion injects member" ($assertion.member -eq "failing_test")
        Check "axc audit assertion injects line" ($assertion.line -ge 2)
    } else {
        Check "axc audit failing report file exists" $false
    }

    $condFixture = Join-Path $annTmp "conditional_check.axm"
    [System.IO.File]::WriteAllText($condFixture,
        "[@conditional `"DEBUG`"]`n(defn guarded (flag Bool) ([@caller_arg `"flag`"] expr Str) ([@caller_file] sourceFile Str) ([@caller_line] line Int) ([@caller_member] member Str) -> Unit (if (= flag true) () (panic expr)))`n(defn main -> Int (guarded false) 0)`n",
        (New-Object System.Text.UTF8Encoding($false)))
    $condRelease = Invoke-Axc @("run", $condFixture, "--out", (Join-Path $annTmp "cond_release.exe"))
    Check "conditional call elided in Release" ($condRelease.ExitCode -eq 0)
    $condDebug = Invoke-Axc @("run", $condFixture, "--define", "DEBUG", "--out", (Join-Path $annTmp "cond_debug.exe"))
    Check "conditional call active with --define DEBUG" ($condDebug.ExitCode -ne 0)
} finally {
    if (Test-Path $annTmp) { Remove-Item $annTmp -Recurse -Force }
}

# 20. Axiom.BCL.CommandLine: scibasic CLI v2 framework (annotations, axc cli, help, hooks)
function Invoke-Exe([string]$FilePath, [string[]]$Arguments) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $FilePath
    $psi.Arguments = (($Arguments | ForEach-Object { Quote-Arg $_ }) -join " ")
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true
    $proc = [System.Diagnostics.Process]::Start($psi)
    $stdout = $proc.StandardOutput.ReadToEnd()
    $stderr = $proc.StandardError.ReadToEnd()
    $proc.WaitForExit()
    return [pscustomobject]@{
        ExitCode = $proc.ExitCode
        StdOut = $stdout
        StdErr = $stderr
    }
}

$cliTmp = Join-Path $here "_tmp_cli"
New-Item -ItemType Directory -Force -Path $cliTmp | Out-Null
try {
    $repoRootCli = Split-Path -Parent $here
    $cliProj = Join-Path $repoRootCli "bcl\src\CommandLine\CommandLine.axproj"
    $cliAuditProj = Join-Path $here "Valid\CliFrameworkAudit\CliFrameworkAudit.axproj"
    $cliDemo = Join-Path $here "Valid\cli_v2_demo.axm"
    $cliHooks = Join-Path $here "Valid\cli_v2_hooks.axm"

    $b = Invoke-Axc @("build", $cliProj, "--diags=json")
    Check "CommandLine BCL builds" ($b.ExitCode -eq 0)
    if ($b.ExitCode -eq 0) {
        $bj = $b.StdOut | ConvertFrom-Json
        Check "CommandLine BCL ok with static library + header" ($bj.ok -eq $true -and (Test-Path $bj.outputs.staticLibrary) -and (Test-Path $bj.outputs.header))
        $cliHdrText = [System.IO.File]::ReadAllText($bj.outputs.header)
        Check "CommandLine header exports parser/query APIs" ($cliHdrText.Contains("void* axm_fn_cli_parse_string(const char* text);") -and $cliHdrText.Contains("const char* axm_fn_cli_get(void* cli, const char* name);") -and $cliHdrText.Contains("bool axm_fn_cli_has_flag(void* cli, const char* name);"))
    }

    $cliAuditReport = Join-Path $cliTmp "cli_audit.json"
    $ca = Invoke-Axc @("audit", $cliAuditProj, "--report", $cliAuditReport, "--out", (Join-Path $cliTmp "cli_audit.exe"))
    Check "CommandLine DebugAudit suite exits 0" ($ca.ExitCode -eq 0)
    Check "CommandLine DebugAudit 0 failures" ($ca.StdOut -like "*DebugAudit: 0 capture(s), 0 failure(s)*")
    if (Test-Path $cliAuditReport) {
        $car = [System.IO.File]::ReadAllText($cliAuditReport) | ConvertFrom-Json
        Check "CommandLine DebugAudit report failureCount 0" ($car.failureCount -eq 0)
        Check "CommandLine DebugAudit ran >= 6 tests" (@($car.records | Where-Object { $_.kind -eq "Mark" -and $_.message -like "test = *" }).Count -ge 6)
    } else {
        Check "CommandLine DebugAudit report exists" $false
    }

    $demoExe = Join-Path $cliTmp "cli_v2_demo.exe"
    $runner = Join-Path $cliTmp "cli_v2_runner.axm"
    $cb = Invoke-Axc @("cli", $cliDemo, "--out", $demoExe, "--emit-runner", $runner, "--diags=json")
    Check "axc cli builds v2 demo" ($cb.ExitCode -eq 0)
    if ($cb.ExitCode -eq 0) {
        $cj = $cb.StdOut | ConvertFrom-Json
        Check "axc cli JSON result mode=cli" ($cj.ok -eq $true -and $cj.mode -eq "cli" -and (Test-Path $cj.output))
        $runnerText = [System.IO.File]::ReadAllText($runner)
        Check "axc cli generated typed dispatcher" ($runnerText -like "*cli_bind_str*" -and $runnerText -like "*cli_bind_bool*" -and $runnerText -like "*cli_bind_int_or*" -and $runnerText -like "*cli_opt_str*")

        $r1 = Invoke-Exe $demoExe @("/greet", "--name", "Alice", "--loud", "--times", "2", "--title", "Dr")
        Check "CLI /greet typed params + bool + default + Opt" ($r1.ExitCode -eq 0 -and $r1.StdOut -like "*LOUD HELLO, Dr Alice!*LOUD HELLO, Dr Alice!*")
        $r2 = Invoke-Exe $demoExe @("/sum", "--a", "2", "--b", "3", "--scale", "2.5", "--limit", "9")
        Check "CLI /sum Int/F64 defaults + nullable" ($r2.ExitCode -eq 0 -and $r2.StdOut -like "*sum=12.5*" -and $r2.StdOut -like "*limit=9*")
        $r3 = Invoke-Exe $demoExe @("/echo", "--data-dir", "/tmp/x")
        Check "CLI derived --data-dir token binding" ($r3.ExitCode -eq 0 -and $r3.StdOut -like "*data_dir=/tmp/x*")
        $r4 = Invoke-Exe $demoExe @()
        Check "CLI no args prints command summary" ($r4.ExitCode -eq 0 -and $r4.StdOut -like "*GreetTool command*" -and $r4.StdOut -like "*  /greet:*")
        $r5 = Invoke-Exe $demoExe @("?", "/greet")
        Check "CLI ? /greet prints command help" ($r5.ExitCode -eq 0 -and $r5.StdOut -like "*Help for command ""/greet""*" -and $r5.StdOut -like "*Who to greet.*")
        $r6 = Invoke-Exe $demoExe @("/greet")
        Check "CLI missing required argument traps" ($r6.ExitCode -ne 0 -and $r6.StdErr -like "*missing the required argument(--name)*")
        $r7 = Invoke-Exe $demoExe @("/greet", "--name", "Bob", "--loud=false")
        Check "CLI explicit boolean=false" ($r7.ExitCode -eq 0 -and $r7.StdOut -like "*Hello, Bob!*" -and $r7.StdOut -notlike "*LOUD*")
        $r8 = Invoke-Exe $demoExe @("/gret")
        Check "CLI unknown command suggests related commands" ($r8.ExitCode -eq 0 -and $r8.StdOut -like "*Bad command*" -and $r8.StdOut -like "*   /greet*")
        $r9 = Invoke-Exe $demoExe @("man")
        Check "CLI man prints markdown manual" ($r9.ExitCode -eq 0 -and $r9.StdOut -like "*# GreetTool*" -and $r9.StdOut -like "*Help for command ""/sum""*")
        $r10 = Invoke-Exe $demoExe @("/sum", "--a", "bad", "--b", "1")
        Check "CLI invalid Int argument traps" ($r10.ExitCode -ne 0 -and $r10.StdErr -like "*invalid Int value*")
        $r11 = Invoke-Exe $demoExe @("/sum", "--a", "1", "--b", "2", "--a", "3")
        Check "CLI duplicate switch key traps" ($r11.ExitCode -ne 0 -and $r11.StdErr -like "*already been added*")
    }

    $hooksExe = Join-Path $cliTmp "cli_v2_hooks.exe"
    $hb = Invoke-Axc @("cli", $cliHooks, "--out", $hooksExe)
    Check "axc cli builds hooks demo" ($hb.ExitCode -eq 0)
    if ($hb.ExitCode -eq 0) {
        $h0 = Invoke-Exe $hooksExe @()
        Check "CLI execute_empty hook returns exit code" ($h0.ExitCode -eq 42 -and $h0.StdOut -like "*EMPTY-HOOK*")
        $hookFile = Join-Path $cliTmp "script.axm"
        [System.IO.File]::WriteAllText($hookFile, "x", (New-Object System.Text.UTF8Encoding($false)))
        $h1 = Invoke-Exe $hooksExe @($hookFile, "--debug")
        Check "CLI execute_file hook gets path + current cli" ($h1.ExitCode -eq 11 -and $h1.StdOut -like "*FILE-HOOK path=*debug=true*")
        $h2 = Invoke-Exe $hooksExe @("nosuchcmd", "--foo", "99")
        Check "CLI execute_not_found hook gets command + cli" ($h2.ExitCode -eq 12 -and $h2.StdOut -like "*NOTFOUND cmd=nosuchcmd foo=99*")
        $h3 = Invoke-Exe $hooksExe @("?", "/unknown", "--bar", "5")
        Check "CLI execute_query hook gets query term + cli" ($h3.ExitCode -eq 13 -and $h3.StdOut -like "*QUERY term=/unknown bar=5*")
        $h4 = Invoke-Exe $hooksExe @("/show", "--msg", "yo")
        Check "CLI command dispatch still works with hooks" ($h4.ExitCode -eq 0 -and $h4.StdOut -like "*show=yo*")
    }

    $badCli = Join-Path $cliTmp "bad_cli.axm"
    [System.IO.File]::WriteAllText($badCli, "(module bad_cli [@export_api ""/x""] (defn x ([@argument ""--n"" ""n"" ""oops""] n Int) -> Str ""x""))", (New-Object System.Text.UTF8Encoding($false)))
    $bad = Invoke-Axc @("cli", $badCli, "--diags=json")
    Check "axc cli reports P0111 for invalid CLI annotations" ($bad.ExitCode -ne 0 -and $bad.StdOut -like "*P0111*")
} finally {
    if (Test-Path $cliTmp) { Remove-Item $cliTmp -Recurse -Force }
}

# 21. v1 static checks, numeric traps and diagnostic catalog coverage.
$v1Tmp = Join-Path $here "tmp_v1_checks"
New-Item -ItemType Directory -Force -Path $v1Tmp | Out-Null
try {
    $nonEx = Join-Path $v1Tmp "match_non_exhaustive.axm"
    [System.IO.File]::WriteAllText($nonEx, "(defn f (x (Opt Int)) -> Int`n  (match x ((Some n) n)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $nonEx)
    Check "match non-exhaustive reports T2003" ($r.ExitCode -ne 0 -and $r.StdOut -like "*T2003*" -and $r.StdOut -like "*None*")

    $ex = Join-Path $v1Tmp "match_exhaustive.axm"
    [System.IO.File]::WriteAllText($ex, "(defn f (x (Opt Int)) -> Int`n  (match x ((Some n) n) (None 0)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $ex)
    Check "match exhaustive compiles" ($r.ExitCode -eq 0)

    $guard = Join-Path $v1Tmp "match_guard.axm"
    [System.IO.File]::WriteAllText($guard, "(defn f (x (Opt Int)) -> Int`n  (match x ((guard (Some n) (> n 0)) n) (None 0)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $guard)
    Check "guarded pattern does not count toward coverage" ($r.ExitCode -ne 0 -and $r.StdOut -like "*T2003*")

    $divz = Join-Path $v1Tmp "div_zero.axm"
    [System.IO.File]::WriteAllText($divz, "(println (div 1 0))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $divz)
    Check "integer div by zero traps with E1003" ($r.ExitCode -ne 0 -and $r.StdErr -like "*E1003*")

    $modz = Join-Path $v1Tmp "mod_zero.axm"
    [System.IO.File]::WriteAllText($modz, "(println (mod 1 0))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $modz)
    Check "integer mod by zero traps with E1003" ($r.ExitCode -ne 0 -and $r.StdErr -like "*E1003*")

    $ovf = Join-Path $v1Tmp "overflow_i8.axm"
    [System.IO.File]::WriteAllText($ovf, "(println (toInt (+ 127i8 1i8)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $ovf)
    Check "fixed-width overflow traps with E1004" ($r.ExitCode -ne 0 -and $r.StdErr -like "*E1004*")

    $ovfOk = Join-Path $v1Tmp "ok_i8.axm"
    [System.IO.File]::WriteAllText($ovfOk, "(println (toInt (+ 100i8 20i8)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $ovfOk)
    Check "fixed-width in-range arithmetic returns value" ($r.ExitCode -eq 0 -and $r.StdOut -like "*120*")

    $ovfU = Join-Path $v1Tmp "overflow_u8.axm"
    [System.IO.File]::WriteAllText($ovfU, "(println (toInt (+ 200u8 60u8)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $ovfU)
    Check "unsigned fixed-width overflow traps with E1004" ($r.ExitCode -ne 0 -and $r.StdErr -like "*E1004*")

    $divMin = Join-Path $v1Tmp "div_min_i8.axm"
    [System.IO.File]::WriteAllText($divMin, "(println (toInt (div -128i8 -1i8)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $divMin)
    Check "fixed-width minInt div -1 traps with E1004" ($r.ExitCode -ne 0 -and $r.StdErr -like "*E1004*")

    $oracleScript = Join-Path (Split-Path -Parent $here) "tools\oracle-diff.py"
    if ((Test-Path $oracleScript) -and (Get-Command python -ErrorAction SilentlyContinue)) {
        $oracleOut = & python $oracleScript --axc $Axc 2>&1
        Check "numeric oracle-diff matches Python reference model" ($LASTEXITCODE -eq 0)
    }

    $shadowFile = Join-Path $v1Tmp "shadow_local.axm"
    [System.IO.File]::WriteAllText($shadowFile, "(defn f (x Int) -> Int`n  (let ((x 1)) x))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $shadowFile)
    Check "local shadowing reports T2002" ($r.ExitCode -ne 0 -and $r.StdOut -like "*T2002*")

    $shadowPrelude = Join-Path $v1Tmp "shadow_prelude.axm"
    [System.IO.File]::WriteAllText($shadowPrelude, "(defn f (a Int) -> Int`n  (let ((neg a)) neg))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $shadowPrelude)
    Check "shadowing prelude name reports T2002" ($r.ExitCode -ne 0 -and $r.StdOut -like "*T2002*")

    $topPrelude = Join-Path $v1Tmp "top_prelude.axm"
    [System.IO.File]::WriteAllText($topPrelude, "(defn min (x Int) -> Int x)`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $topPrelude)
    Check "top-level name colliding with prelude reports T2004" ($r.ExitCode -ne 0 -and $r.StdOut -like "*T2004*")

    $safeOk = Join-Path $v1Tmp "safe_ok.axm"
    [System.IO.File]::WriteAllText($safeOk, "(defn f (v (Vec Int)) (i Int) -> Int`n  (if (and (>= i 0) (< i (len v))) (at v i) 0))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--safe", $safeOk)
    Check "safe accepts guarded index" ($r.ExitCode -eq 0 -and $r.StdOut -like "*""safe"":true*")

    $safeBad = Join-Path $v1Tmp "safe_unproven.axm"
    [System.IO.File]::WriteAllText($safeBad, "(defn f (v (Vec Int)) (i Int) -> Int`n  (at v i))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--safe", $safeBad)
    Check "safe rejects unguarded index with S0002" ($r.ExitCode -eq 1 -and $r.StdOut -like "*S0002*")

    $safeDiv = Join-Path $v1Tmp "safe_div.axm"
    [System.IO.File]::WriteAllText($safeDiv, "(defn f (x Int) -> Int`n  (div 10 x))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--safe", $safeDiv)
    Check "safe rejects unguarded div with S0002" ($r.ExitCode -eq 1 -and $r.StdOut -like "*S0002*")

    $rebindOk = Join-Path $v1Tmp "rebind_ok.axm"
    [System.IO.File]::WriteAllText($rebindOk, "(let ((x 1) (rebind x (+ x 41)))`n  (println x))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $rebindOk)
    Check "rebind updates binding value in order" ($r.ExitCode -eq 0 -and $r.StdOut -like "*42*")

    $rebindBad = Join-Path $v1Tmp "rebind_unbound.axm"
    [System.IO.File]::WriteAllText($rebindBad, "(let ((x 1) (rebind y 2)) (println x))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $rebindBad)
    Check "rebind of unbound name reports T2006" ($r.ExitCode -ne 0 -and $r.StdOut -like "*T2006*")

    $rebindLoop = Join-Path $v1Tmp "rebind_loop.axm"
    [System.IO.File]::WriteAllText($rebindLoop, "(loop ((x 0) (rebind x 1)) x)`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("--ir", $rebindLoop)
    Check "rebind inside loop reports T2006" ($r.ExitCode -ne 0 -and $r.StdOut -like "*T2006*")

    $arrBytes = Join-Path $v1Tmp "arr_bytes.axm"
    [System.IO.File]::WriteAllText($arrBytes, "(let ((a (arr 3 7))) (println (at a 1)) (set! (at a 2) 9) (println (at a 2)))`n(let ((b (str_to_bytes ""A""))) (println (bytes_get_u8 b 0)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $arrBytes)
    Check "arr constructor and byte codecs work" ($r.ExitCode -eq 0 -and $r.StdOut -like "*7*" -and $r.StdOut -like "*9*" -and $r.StdOut -like "*65*")

    $genRec = Join-Path $v1Tmp "generic_record.axm"
    [System.IO.File]::WriteAllText($genRec, "(record Box (t) (value t))`n(defn unbox (b (Box Int)) -> Int (.value b))`n(println (unbox (Box 7)))`n(println (.value (Box ""hi"")))`n(println (match (Box 5) ((Box n) (+ n 1))))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $genRec)
    Check "generic records instantiate, access and match" ($r.ExitCode -eq 0 -and $r.StdOut -like "*7*" -and $r.StdOut -like "*hi*" -and $r.StdOut -like "*6*")

    $ratLit = Join-Path $v1Tmp "rat_literals.axm"
    [System.IO.File]::WriteAllText($ratLit, "(let ((x Rat 1.5)) (println x) (println (+ x 1)) (println (= x (/ 3 2))) (println (< 1 (/ 3 2))))`n(defn half (d Int) -> Rat 0.5)`n(println (half 0))`n(let ((v (Vec Rat) [0.25 0.5])) (println v))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $ratLit)
    Check "Rat literal overloading and mixed compare" ($r.ExitCode -eq 0 -and $r.StdOut -like "*3/2*" -and $r.StdOut -like "*5/2*" -and $r.StdOut -like "*1/2*" -and $r.StdOut -like "*[1/4 1/2]*")

    $dataAdt = Join-Path $v1Tmp "data_adt.axm"
    [System.IO.File]::WriteAllText($dataAdt, "(data Expr () (Num (val Int)) (Add (lhs Expr) (rhs Expr)) (Neg (e Expr)))`n(defn ev (e Expr) -> Int (match e ((Num n) n) ((Add a b) (+ (ev a) (ev b))) ((Neg x) (neg (ev x)))))`n(println (ev (Add (Num 2) (Neg (Num 3)))))`n(println (= (Num 2) (Num 2)))`n(println (cmp (Num 1) (Num 2)))`n(data Color () Red Green Blue)`n(println (match Green (Red 1) (Green 2) (Blue 3)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $dataAdt)
    Check "data ADT constructors, match, equality, cmp and print work" ($r.ExitCode -eq 0 -and $r.StdOut -like "*-1*" -and $r.StdOut -like "*true*" -and $r.StdOut -like "*Lt*" -and $r.StdOut -like "*2*")

    $fnInfer = Join-Path $v1Tmp "fn_infer.axm"
    [System.IO.File]::WriteAllText($fnInfer, "(let ((f (fn (x) (* x 2)))) (println (f 5)))`n(let ((id (fn (x) x))) (println (id 42)))`n(println (map (fn (x) (+ x 1)) [1 2 3]))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $fnInfer)
    Check "unannotated fn parameters are inferred" ($r.ExitCode -eq 0 -and $r.StdOut -like "*10*" -and $r.StdOut -like "*42*" -and $r.StdOut -like "*[2 3 4]*")

    $arrLen = Join-Path $v1Tmp "arr_len.axm"
    [System.IO.File]::WriteAllText($arrLen, "(let ((a (arr 3 7))) (println (len a)) (set! (at a 2) 9) (println (at a 2)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $arrLen)
    Check "constructed Arr reports len and supports set!" ($r.ExitCode -eq 0 -and $r.StdOut -like "*3*" -and $r.StdOut -like "*9*")

    $arrOob = Join-Path $v1Tmp "arr_oob.axm"
    [System.IO.File]::WriteAllText($arrOob, "(let ((a (arr 3 7))) (println (at a 3)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $arrOob)
    Check "constructed Arr out-of-bounds traps E1005" ($r.ExitCode -ne 0 -and $r.StdErr -like "*E1005*")

    $polyFn = Join-Path $v1Tmp "poly_let_fn.axm"
    [System.IO.File]::WriteAllText($polyFn, "(let ((id (fn (x) x))) (println (id 42)) (println (id ""hi"")))`n(let ((const (fn (a b) a))) (println (const 7 ""x"")) (println (const ""s"" 9)))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $polyFn)
    Check "let-bound selector/identity lambdas generalize across types" ($r.ExitCode -eq 0 -and $r.StdOut -like "*42*" -and $r.StdOut -like "*hi*" -and $r.StdOut -like "*7*" -and $r.StdOut -like "*s*")

    $mono = Join-Path $v1Tmp "poly_mono.axm"
    [System.IO.File]::WriteAllText($mono, "(let ((twice (fn (x) (tuple x x)))) (println (twice 1)) (println (twice ""a"")))`n(let ((sq (fn (x) (* x x)))) (println (sq 4)) (println (sq 2.5)))`n(let ((id (fn (x) x))) (println (map id [1 2 3])))`n", (New-Object System.Text.UTF8Encoding($false)))
    $r = Invoke-Axc @("run", $mono)
    Check "let-bound polymorphic lambdas monomorphize per use" ($r.ExitCode -eq 0 -and $r.StdOut -like "*(1 1)*" -and $r.StdOut -like "*(a a)*" -and $r.StdOut -like "*16*" -and $r.StdOut -like "*6.25*" -and $r.StdOut -like "*[1 2 3]*")

    $catScript = Join-Path $here "check-diagnostic-catalog.ps1"
    $catOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $catScript 2>&1
    Check "diagnostic catalog covers all emitted codes" ($LASTEXITCODE -eq 0)
} finally {
    if (Test-Path $v1Tmp) { Remove-Item $v1Tmp -Recurse -Force }
}

# 22. Remaining BCL DebugAudit suites (MlSuite, Ode, Shap, SvgGraphics)
$plotTmp = Join-Path $here ".tmp"
$plotTmpExisted = Test-Path $plotTmp
if (-not $plotTmpExisted) { New-Item -ItemType Directory -Force -Path $plotTmp | Out-Null }
foreach ($suite in @("MlSuiteAudit", "OdeAudit", "ShapAudit", "SvgGraphicsAudit")) {
    $suiteTmp = Join-Path $here ("_tmp_" + $suite.ToLower())
    New-Item -ItemType Directory -Force -Path $suiteTmp | Out-Null
    try {
        $suiteProj = Join-Path $here ("Valid\" + $suite + "\" + $suite + ".axproj")
        $suiteReport = Join-Path $suiteTmp ($suite + ".json")
        $suiteExe = Join-Path $suiteTmp ($suite + ".exe")
        $suiteRun = Invoke-Axc @("audit", $suiteProj, "--report", $suiteReport, "--out", $suiteExe)
        Check ($suite + " audit exits 0") ($suiteRun.ExitCode -eq 0)
        Check ($suite + " audit reports 0 failures") ($suiteRun.StdOut -like "*DebugAudit: * 0 failure(s)*")
        if (Test-Path $suiteReport) {
            $sr = [System.IO.File]::ReadAllText($suiteReport) | ConvertFrom-Json
            Check ($suite + " failureCount 0") ($sr.failureCount -eq 0)
        } else {
            Check ($suite + " audit report exists") $false
        }
    } finally {
        if (Test-Path $suiteTmp) { Remove-Item -Path $suiteTmp -Recurse -Force }
    }
}

if (-not $plotTmpExisted -and (Test-Path $plotTmp)) { Remove-Item -Path $plotTmp -Recurse -Force }

# 23. v2 language forms: do, block/return_from, named record construction, trap, structural warnings.
$v2Tmp = Join-Path $here "_tmp_v2forms"
New-Item -ItemType Directory -Force -Path $v2Tmp | Out-Null
try {
    $utf8 = New-Object System.Text.UTF8Encoding($false)

    $doOk = Join-Path $v2Tmp "do_ok.axm"
    [System.IO.File]::WriteAllText($doOk, "(use io [println])`n(println (do (print ""a"") (print ""b"") (+ 1 2)))`n", $utf8)
    $r = Invoke-Axc @("run", $doOk)
    Check "do evaluates in order and returns last value" ($r.ExitCode -eq 0 -and $r.StdOut -like "*ab3*")

    $doBad = Join-Path $v2Tmp "do_bad.axm"
    [System.IO.File]::WriteAllText($doBad, "(use io [println])`n(do (+ 1 2) 3)`n", $utf8)
    $r = Invoke-Axc @("build", $doBad, "--out", (Join-Path $v2Tmp "do_bad.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "do rejects non-Unit intermediate expression" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "G0003")

    $blockOk = Join-Path $v2Tmp "block_ok.axm"
    [System.IO.File]::WriteAllText($blockOk, "(use io [println])`n(defn find_first (xs (Vec Int)) (p Int) -> Int`n  (block search`n    (for (i (range 0 (len xs)))`n      (when (= (at xs i) p) (return_from search i)))`n    -1))`n(println (find_first [5 3 9] 9))`n(println (find_first [5 3 9] 7))`n", $utf8)
    $r = Invoke-Axc @("run", $blockOk)
    Check "block/return_from early exit works" ($r.ExitCode -eq 0 -and $r.StdOut -match '(?m)^2\r?$' -and $r.StdOut -match '(?m)^-1\r?$')

    $blockLoop = Join-Path $v2Tmp "block_loop.axm"
    [System.IO.File]::WriteAllText($blockLoop, "(defn f (n Int) -> Int`n  (block out`n    (loop ((i 0))`n      (if (< i n) (return_from out i) 0))))`n", $utf8)
    $r = Invoke-Axc @("build", $blockLoop, "--out", (Join-Path $v2Tmp "block_loop.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "return_from cannot cross a loop boundary" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "G0001")

    $namedOk = Join-Path $v2Tmp "named_ok.axm"
    [System.IO.File]::WriteAllText($namedOk, "(use io [println])`n(record Point () (x Int) (y Int) (z Int))`n(defn main -> Int`n  (let ((p (Point :z 3 :x 1 :y 2)))`n    (println (+ (+ (.x p) (.y p)) (.z p))))`n  0)`n", $utf8)
    $r = Invoke-Axc @("run", $namedOk)
    Check "named record construction is order-free" ($r.ExitCode -eq 0 -and $r.StdOut -like "*6*")

    $namedBad = Join-Path $v2Tmp "named_bad.axm"
    [System.IO.File]::WriteAllText($namedBad, "(record Point () (x Int) (y Int))`n(defn main -> Int`n  (let ((p (Point :x 1))) (.y p))`n  0)`n", $utf8)
    $r = Invoke-Axc @("build", $namedBad, "--out", (Join-Path $v2Tmp "named_bad.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "named record construction reports missing field" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "G0003")

    $trapOk = Join-Path $v2Tmp "trap_ok.axm"
    [System.IO.File]::WriteAllText($trapOk, "(defn main -> Int`n  (trap E2013 ""shape mismatch"" [2 3] 5))`n", $utf8)
    $r = Invoke-Axc @("run", $trapOk)
    Check "trap exits non-zero with coded stderr" ($r.ExitCode -ne 0 -and $r.StdErr -match 'trap E2013: shape mismatch.*\[2 3\].*5')

    $trapBad = Join-Path $v2Tmp "trap_bad.axm"
    [System.IO.File]::WriteAllText($trapBad, "(defn main -> Int (trap E9999 ""bad code""))`n", $utf8)
    $r = Invoke-Axc @("build", $trapBad, "--out", (Join-Path $v2Tmp "trap_bad.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "trap rejects unregistered codes" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "E1008")

    $panicWarn = Join-Path $v2Tmp "panic_warn.axm"
    [System.IO.File]::WriteAllText($panicWarn, "(defn main -> Int (panic ""legacy""))`n", $utf8)
    $r = Invoke-Axc @("build", $panicWarn, "--out", (Join-Path $v2Tmp "panic_warn.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "panic emits W2005 deprecation warning" ($r.ExitCode -eq 0 -and (Get-Codes $j) -contains "W2005")

    $deepLet = Join-Path $v2Tmp "deep_let.axm"
    [System.IO.File]::WriteAllText($deepLet, "(use io [println])`n(println (let ((a 1)) (let ((b (+ a 1))) (let ((c (+ b 1))) (let ((d (+ c 1))) (let ((e (+ d 1))) e))))))`n", $utf8)
    $r = Invoke-Axc @("build", $deepLet, "--out", (Join-Path $v2Tmp "deep_let.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "deep let chain emits W2004" ($r.ExitCode -eq 0 -and (Get-Codes $j) -contains "W2004")

    $tupleIdx = Join-Path $v2Tmp "tuple_idx.axm"
    [System.IO.File]::WriteAllText($tupleIdx, "(use io [println])`n(println (at (tuple 1 2 3) 2))`n", $utf8)
    $r = Invoke-Axc @("build", $tupleIdx, "--out", (Join-Path $v2Tmp "tuple_idx.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "literal index into 3+-tuple emits W2001" ($r.ExitCode -eq 0 -and (Get-Codes $j) -contains "W2001")

    $nascent = Join-Path $v2Tmp "named_pos.axm"
    [System.IO.File]::WriteAllText($nascent, "(record Point () (x Int) (y Int))`n(defn main -> Int (.x (Point 1 :y 2)))", $utf8)
    $r = Invoke-Axc @("build", $nascent, "--out", (Join-Path $v2Tmp "named_pos.exe"), "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "named arguments cannot mix with positional" ($r.ExitCode -eq 1 -and (Get-Codes $j) -contains "P0104")

    $tensorProj = Join-Path $v2Tmp "TensorMutate.axproj"
    $tensorSrc = Join-Path $v2Tmp "tensor_mutate.axm"
    [System.IO.File]::WriteAllText($tensorProj, '{"name":"TensorMutate","outputType":"executable","outputName":"TensorMutate","outputDirectory":"bin","targetTriple":"x86_64-pc-windows-msvc","sources":{"include":["tensor_mutate.axm"]},"references":["../../bcl/src/Tensor/Tensor.axproj"]}', $utf8)
    [System.IO.File]::WriteAllText($tensorSrc, "(use io [println])`n(defn main -> Int`n  (let ((t (tensor_f64_from_rows [[1.0 2.0] [3.0 4.0]])))`n    (tensor_f64_set! t [1 0] 9.0)`n    (tensor_f64_acc! t [0 1] 0.5)`n    (println (tensor_f64_at t [1 0]))`n    (println (tensor_f64_at t [0 1])))`n  0)`n", $utf8)
    $r = Invoke-Axc @("run", $tensorProj)
    Check "tensor_f64_set!/acc! mutate in place" ($r.ExitCode -eq 0 -and $r.StdOut -match '(?m)^9\.0\r?$' -and $r.StdOut -match '(?m)^2\.5\r?$')

    $extWrite = Join-Path $v2Tmp "tensor_extwrite.axm"
    [System.IO.File]::WriteAllText($extWrite, "(use io [println])`n(defn main -> Int`n  (let ((t (tensor_f64_from_rows [[1.0 2.0]])))`n    (set! (at (.values t) 0) 5.0))`n  0)`n", $utf8)
    $extProj = Join-Path $v2Tmp "TensorExtWrite.axproj"
    [System.IO.File]::WriteAllText($extProj, '{"name":"TensorExtWrite","outputType":"executable","outputName":"TensorExtWrite","outputDirectory":"bin","targetTriple":"x86_64-pc-windows-msvc","sources":{"include":["tensor_extwrite.axm"]},"references":["../../bcl/src/Tensor/Tensor.axproj"]}', $utf8)
    $r = Invoke-Axc @("build", $extProj, "--diags=json")
    $j = Convert-Json $r.StdOut
    Check "external record field buffer write emits W2006" ($r.ExitCode -eq 0 -and (Get-Codes $j) -contains "W2006")

    # 23b. axc verify: annotation validation, invariant instrumentation, purity and verify.json.
    $invOk = Join-Path $v2Tmp "inv_ok.axm"
    [System.IO.File]::WriteAllText($invOk, "(use io [println])`n[@invariant ""(>= n 0)""]`n(defn fact (n Int) -> Int`n  (if (<= n 1) 1 (* n (fact (- n 1)))))`n[@test ""fact with invariant""]`n(defn test_fact -> Bool`n  (debug_audit_test (= (fact 5) 120)))`n", $utf8)
    $invReport = Join-Path $v2Tmp "inv_ok.json"
    $r = Invoke-Axc @("verify", $invOk, "--report", $invReport, "--out", (Join-Path $v2Tmp "inv_ok.exe"))
    Check "verify invariant ok exit 0" ($r.ExitCode -eq 0)
    if (Test-Path $invReport) {
        $vr = [System.IO.File]::ReadAllText($invReport) | ConvertFrom-Json
        Check "verify invariant ok json" ($vr.ok -eq $true -and $vr.invariants.checked -ge 1 -and $vr.audit.tests -ge 1)
    } else {
        Check "verify invariant ok report exists" $false
    }

    $invFail = Join-Path $v2Tmp "inv_fail.axm"
    [System.IO.File]::WriteAllText($invFail, "[@invariant ""(> n 100)""]`n(defn fact (n Int) -> Int`n  (if (<= n 1) 1 (* n (fact (- n 1)))))`n[@test ""impossible invariant""]`n(defn test_fact -> Bool`n  (debug_audit_test (= (fact 5) 120)))`n", $utf8)
    $r = Invoke-Axc @("verify", $invFail)
    Check "verify invariant violation exit 1" ($r.ExitCode -eq 1)

    $invBad = Join-Path $v2Tmp "inv_bad.axm"
    [System.IO.File]::WriteAllText($invBad, "[@invariant ""(>= n""]`n(defn f (n Int) -> Int n)`n", $utf8)
    $r = Invoke-Axc @("verify", $invBad)
    Check "verify malformed invariant exit 1" ($r.ExitCode -eq 1)

    $impure = Join-Path $v2Tmp "impure_check.axm"
    [System.IO.File]::WriteAllText($impure, "[@pure]`n(defn f (x Int) -> Int`n  (let ((v (Vec Int) (vec))) (push! v x) (at v 0)))`n", $utf8)
    $r = Invoke-Axc @("verify", $impure)
    Check "verify pure violation exit 1" ($r.ExitCode -eq 1)

    # shape verify requires a project referencing Tensor
    $shapeDir = Join-Path $v2Tmp "shape_verify"
    New-Item -ItemType Directory -Force -Path $shapeDir | Out-Null
    $shapeProj = Join-Path $shapeDir "ShapeVerify.axproj"
    $shapeSrc = Join-Path $shapeDir "shape_verify.axm"
    [System.IO.File]::WriteAllText($shapeProj, '{"name":"ShapeVerify","outputType":"executable","outputName":"ShapeVerify","outputDirectory":"bin","targetTriple":"x86_64-pc-windows-msvc","sources":{"include":["shape_verify.axm"]},"references":["../../../bcl/src/Tensor/Tensor.axproj"]}', $utf8)
    [System.IO.File]::WriteAllText($shapeSrc, "[@shape ""a [2 3]""]`n(defn shape_probe (a F64Tensor) -> Int`n  (tensor_f64_size a))`n[@test ""shape ok""]`n(defn test_shape -> Bool`n  (debug_audit_test (= (shape_probe (tensor_f64_from_rows [[1.0 2.0 3.0] [4.0 5.0 6.0]])) 6)))`n", $utf8)
    $r = Invoke-Axc @("verify", $shapeProj, "--out", (Join-Path $shapeDir "shape_verify.exe"))
    Check "verify shape ok exit 0" ($r.ExitCode -eq 0)
} finally {
    if (Test-Path $v2Tmp) { Remove-Item $v2Tmp -Recurse -Force }
}

Write-Host ("checks: " + $script:checks + ", failures: " + $script:failures)
if ($script:failures -gt 0) {
    exit 1
}
exit 0
