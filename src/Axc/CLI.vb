Imports System.ComponentModel
Imports System.Globalization
Imports System.IO
Imports System.Text
Imports Axiom.CodeGen
Imports Axiom.CodeGen.Annotations
Imports Axiom.CodeGen.CommandLine
Imports Axiom.CodeGen.Models
Imports Axiom.CodeGen.Verification
Imports Axiom.Diagnostics
Imports Axiom.Formatter
Imports Axiom.Project
Imports Axiom.Project.Compiler
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.CommandLine
Imports Microsoft.VisualBasic.CommandLine.InteropService.SharedORM
Imports Microsoft.VisualBasic.CommandLine.Reflection

''' <summary>
''' AXIOM compiler command line interface (axc). Commands emit README-compatible diagnostics
''' and debug data for the lexer, S-expression reader and AST parser.
''' </summary>
<CLI>
Public Module CLI

    ''' <summary>Parse an AXIOM file and emit structured or text diagnostics.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 when parsing succeeds; 1 when diagnostics contain errors.</returns>
    <ExportAPI("--diags")>
    <Description("Parse an AXIOM source file and output diagnostics (JSON by default).")>
    <Usage("axc --diags=json &lt;file.axm&gt; [--ast] [--tokens]")>
    <Argument("--diags", False, CLITypes.String, Description:="Diagnostic output format: json or text.")>
    <Argument("--file", True, CLITypes.File, Description:="Input .axm source file.")>
    <Argument("--ast", True, CLITypes.Boolean, Description:="Include the JSON AST in debug output.")>
    <Argument("--tokens", True, CLITypes.Boolean, Description:="Include JSON tokens in debug output.")>
    Public Function DiagsCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=True)
        If cliArgs.HasFlag("--ast") OrElse cliArgs.HasFlag("--tokens") OrElse cliArgs.HasFlag("--debug") Then
            Dim includeTokens = cliArgs.HasFlag("--tokens") OrElse cliArgs.HasFlag("--debug")
            Dim includeAst = cliArgs.HasFlag("--ast") OrElse cliArgs.HasFlag("--debug")
            Return RunDebugCommand(cliArgs, includeTokens, includeAst)
        End If
        Return RunParseCommand(cliArgs)
    End Function

    ''' <summary>Alias for --diags using the slash command style.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Exit code.</returns>
    <ExportAPI("/diags")>
    <Description("Alias of --diags.")>
    <Usage("axc /diags [--file &lt;file.axm&gt;] [--json]")>
    Public Function SlashDiagsCommand(args As CommandLine) As Integer
        Return DiagsCommand(args)
    End Function

    ''' <summary>Parse an AXIOM file and report syntax/lexical diagnostics.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 on errors.</returns>
    <ExportAPI("parse")>
    <Description("Parse an AXIOM source file and print diagnostics.")>
    <Usage("axc parse &lt;file.axm&gt; [--json] [--text]")>
    Public Function ParseCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "text", allowLeadingFormat:=True)
        Return RunParseCommand(cliArgs)
    End Function

    ''' <summary>Slash-style parse alias.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 on errors.</returns>
    <ExportAPI("/parse")>
    <Description("Alias of parse.")>
    <Usage("axc /parse &lt;file.axm&gt; [--json]")>
    Public Function SlashParseCommand(args As CommandLine) As Integer
        Return ParseCommand(args)
    End Function

    ''' <summary>Parse an AXIOM file and emit a JSON AST + diagnostics debug document.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 on errors.</returns>
    <ExportAPI("--ast")>
    <Description("Parse an AXIOM file and output JSON AST, tokens and diagnostics for debugging.")>
    <Usage("axc --ast &lt;file.axm&gt;")>
    Public Function AstCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=True)
        Return RunDebugCommand(cliArgs, includeTokens:=False, includeAst:=True)
    End Function

    ''' <summary>Lex an AXIOM file and emit JSON tokens + diagnostics.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 on errors.</returns>
    <ExportAPI("--tokens")>
    <Description("Lex an AXIOM file and output JSON tokens + diagnostics.")>
    <Usage("axc --tokens &lt;file.axm&gt;")>
    Public Function TokensCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=True)
        Return RunTokensCommand(cliArgs)
    End Function

    ''' <summary>Emit combined tokens, AST and diagnostics debug JSON.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 on errors.</returns>
    <ExportAPI("--debug")>
    <Description("Parse an AXIOM file and output tokens, AST and diagnostics as one JSON document.")>
    <Usage("axc --debug &lt;file.axm&gt;")>
    Public Function DebugCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=True)
        Return RunDebugCommand(cliArgs, includeTokens:=True, includeAst:=True)
    End Function

    ''' <summary>Format an AXIOM file in canonical form.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 when the file has diagnostics.</returns>
    <ExportAPI("--fmt")>
    <Description("Canonical formatting: parse -> print -> parse yields an identical AST.")>
    <Usage("axc --fmt &lt;file.axm&gt; [--out &lt;formatted.axm&gt;]")>
    <Argument("--out", True, CLITypes.File, Description:="Write canonical output to this file instead of stdout.")>
    Public Function FmtCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "text", allowLeadingFormat:=False)
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodesInvalidArg(), "missing input file", "usage: axc --fmt <file.axm>")
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input file: " & readError, "check that the path exists and is readable")
        End If

        Dim formatted = AxiomCanonicalFormatter.Format(source, file)
        If Not formatted.Ok Then
            WriteDiagnosticsList(cliArgs.OutputFormat, file, formatted.Diagnostics, ok:=False)
            Return 1
        End If

        Dim outPath = cliArgs.GetOption("out")
        If Not String.IsNullOrEmpty(outPath) Then
            Try
                System.IO.File.WriteAllText(outPath, formatted.Output, New UTF8Encoding(False))
            Catch ex As Exception
                Return EmitCliError(cliArgs.OutputFormat, outPath, DiagnosticCodes.OutputWriteFailure, "unable to write output file: " & ex.Message, "check the output path and permissions")
            End Try
        Else
            Console.Write(formatted.Output)
        End If
        Return 0
    End Function

    ''' <summary>Slash alias for --fmt.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Exit code.</returns>
    <ExportAPI("/fmt")>
    <Description("Alias of --fmt.")>
    <Usage("axc /fmt &lt;file.axm&gt; [--out &lt;file.axm&gt;]")>
    Public Function SlashFmtCommand(args As CommandLine) As Integer
        Return FmtCommand(args)
    End Function

    ''' <summary>Export the complete AXIOM grammar and diagnostic catalog as JSON.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success.</returns>
    <ExportAPI("--grammar")>
    <Description("Export the complete AXIOM grammar and diagnostic reference as JSON.")>
    <Usage("axc --grammar [--out &lt;grammar.json&gt;]")>
    Public Function GrammarCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=False)
        Dim json = GrammarProvider.GetGrammarJson()
        Dim outPath = cliArgs.GetOption("out")
        If Not String.IsNullOrEmpty(outPath) Then
            Try
                System.IO.File.WriteAllText(outPath, json, New UTF8Encoding(False))
            Catch ex As Exception
                Return EmitCliError("text", outPath, DiagnosticCodes.OutputWriteFailure, "unable to write output file: " & ex.Message, "check the output path and permissions")
            End Try
        Else
            Console.WriteLine(json)
        End If
        Return 0
    End Function

    ''' <summary>Slash alias for --grammar.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Exit code.</returns>
    <ExportAPI("/grammar")>
    <Description("Alias of --grammar.")>
    <Usage("axc /grammar [--out &lt;grammar.json&gt;]")>
    Public Function SlashGrammarCommand(args As CommandLine) As Integer
        Return GrammarCommand(args)
    End Function

    ''' <summary>Emit the JSON manifest of custom annotations ([@name ...]) found in an AXIOM source file.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 on errors.</returns>
    <ExportAPI("--annotations")>
    <Description("Parse an AXIOM file and output a JSON manifest of all custom annotations.")>
    <Usage("axc --annotations &lt;file.axm&gt; [--out &lt;manifest.json&gt;]")>
    Public Function AnnotationsCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=True)
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file", "usage: axc --annotations <file.axm> [--out <manifest.json>]")
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input file: " & readError, "check that the path exists and is readable")
        End If

        Dim parsed = AxiomParser.Parse(source, file)
        If parsed.HasErrors Then
            WriteDiagnosticsList(cliArgs.OutputFormat, file, parsed.Diagnostics, ok:=False)
            Return 1
        End If

        Dim records = AnnotationCollector.Collect(New KeyValuePair(Of String, ProgramNode)() {
            New KeyValuePair(Of String, ProgramNode)(file, parsed.Program)
        })
        Dim json = AnnotationCollector.ManifestJson(records)
        Dim outPath = cliArgs.GetOption("out")
        If Not String.IsNullOrEmpty(outPath) Then
            Try
                System.IO.File.WriteAllText(outPath, json, New UTF8Encoding(False))
            Catch ex As Exception
                Return EmitCliError("text", outPath, DiagnosticCodes.OutputWriteFailure, "unable to write manifest file: " & ex.Message, "check the output path and permissions")
            End Try
        Else
            Console.WriteLine(json)
        End If
        Return 0
    End Function

    ''' <summary>Discover [@test] annotations, synthesize a DebugAudit runner, compile and execute it.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Exit code of the audit runner (0 = all tests passed, 1 = failures).</returns>
    <ExportAPI("audit")>
    <Description("Discover [@test]/[@audit_setup]/[@audit_teardown] annotations, generate a DebugAudit runner, compile and execute it.")>
    <Usage("axc audit &lt;file.axm|file.axproj&gt; [--report &lt;report.json&gt;] [--out &lt;exe&gt;] [--emit-runner &lt;runner.axm&gt;] [--release] [--define SYM]")>
    Public Function AuditCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "text", allowLeadingFormat:=False)
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file",
                                "usage: axc audit <file.axm|file.axproj> [--report <report.json>]")
        End If

        Dim sourcePaths As New List(Of String)()
        Dim auditResources As New List(Of AxiomProjectResource)()
        Try
            If String.Equals(Path.GetExtension(file), ".axproj", StringComparison.OrdinalIgnoreCase) Then
                Dim loadResult = AxiomProjectLoader.LoadProject(file)
                If Not loadResult.Success Then
                    WriteDiagnosticsList(cliArgs.OutputFormat, file, loadResult.Diagnostics, ok:=False)
                    Return 1
                End If
                Dim refDiags As New List(Of AxiomDiagnostic)()
                CollectAuditProjectSources(loadResult.Project, sourcePaths, auditResources, New HashSet(Of String)(StringComparer.OrdinalIgnoreCase), refDiags)
                If refDiags.Count > 0 Then
                    WriteDiagnosticsList(cliArgs.OutputFormat, file, refDiags, ok:=False)
                    Return 1
                End If
                If sourcePaths.Count = 0 Then
                    Return EmitCliError(cliArgs.OutputFormat, file, "J0003", "no AXIOM source files found", "adjust sources.include/exclude in the .axproj file")
                End If
            Else
                sourcePaths.Add(Path.GetFullPath(file))
            End If
        Catch ex As Exception
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input: " & ex.Message, "check the path and permissions")
        End Try

        Dim bclJson = ResolveBclSourceDir(Path.Combine("bcl", "src", "Json"))
        Dim bclAudit = ResolveBclSourceDir(Path.Combine("bcl", "src", "DebugAudit"))
        If bclJson.Count = 0 OrElse bclAudit.Count = 0 Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.BclSourcesNotFound,
                                "cannot locate AXIOM BCL sources (bcl/src/Json and bcl/src/DebugAudit)",
                                "run axc audit from inside the axiom-lang repository or set AXIOM_BCL_DIR")
        End If
        For Each candidate In bclJson
            Dim full = Path.GetFullPath(candidate)
            If Not ContainsPath(sourcePaths, full) Then sourcePaths.Add(full)
        Next
        For Each candidate In bclAudit
            Dim full = Path.GetFullPath(candidate)
            If Not ContainsPath(sourcePaths, full) Then sourcePaths.Add(full)
        Next

        Dim units As New List(Of AxiomSourceUnit)()
        Dim parsedUnits As New List(Of KeyValuePair(Of String, ProgramNode))()
        Dim parseDiags As New List(Of AxiomDiagnostic)()
        For Each sourcePath In sourcePaths
            Dim text = System.IO.File.ReadAllText(sourcePath, Encoding.UTF8)
            Dim unitName = Path.GetFileName(sourcePath)
            units.Add(New AxiomSourceUnit(unitName, text))
            Dim parsed = AxiomParser.Parse(text, unitName)
            parseDiags.AddRange(parsed.Diagnostics)
            parsedUnits.Add(New KeyValuePair(Of String, ProgramNode)(unitName, parsed.Program))
        Next
        If parseDiags.Count > 0 Then
            WriteDiagnosticsList(cliArgs.OutputFormat, file, parseDiags, ok:=False)
            Return 1
        End If

        Dim annotations = AnnotationCollector.Collect(parsedUnits)
        Dim runnerSource = AuditRunner.Generate(annotations, cliArgs.GetOption("report"))
        Dim emitRunner = cliArgs.GetOption("emitrunner")
        If Not String.IsNullOrEmpty(emitRunner) Then
            Try
                System.IO.File.WriteAllText(emitRunner, runnerSource, New UTF8Encoding(False))
            Catch ex As Exception
                Return EmitCliError("text", emitRunner, DiagnosticCodes.OutputWriteFailure, "unable to write runner: " & ex.Message, "check the output path and permissions")
            End Try
        End If

        Dim allUnits As New List(Of AxiomSourceUnit)(units)
        allUnits.Add(New AxiomSourceUnit("__axc_audit_runner.axm", runnerSource))

        Dim defines As New List(Of String)(cliArgs.Defines)
        If Not cliArgs.HasFlag("--release") Then defines.Add("DEBUG")

        Dim outPath = cliArgs.GetOption("out")
        If String.IsNullOrEmpty(outPath) Then
            Dim fullFile = Path.GetFullPath(file)
            outPath = Path.Combine(Path.GetDirectoryName(fullFile), PlatformTarget.ExecutableFileName(Path.GetFileNameWithoutExtension(fullFile) & ".audit"))
        End If
        Dim irOut = cliArgs.GetOption("irout")
        Dim build = AxiomLLVMCompiler.CompileToExecutable(allUnits, file, outPath, irOut, Nothing, defines, auditResources)
        If Not build.Success Then
            WriteBuildFailure(cliArgs.OutputFormat, file, build, "audit")
            Return 1
        End If

        Try
            Dim psi As New ProcessStartInfo With {
                .FileName = build.OutputFile,
                .UseShellExecute = False
            }
            Using proc As Process = Process.Start(psi)
                If proc Is Nothing Then Throw New InvalidOperationException("Process.Start returned no process")
                proc.WaitForExit()
                Return proc.ExitCode
            End Using
        Catch ex As Exception
            Dim pos As New SourcePosition(1, 1, 0)
            Dim diag As New AxiomDiagnostic(file, DiagnosticCodes.ProgramExecutionFailure, "error", New SourceSpan(pos, pos),
                                            "failed to start audit runner '" & build.OutputFile & "': " & ex.Message,
                                            "check that the output executable exists and is runnable")
            WriteDiagnosticsList(cliArgs.OutputFormat, file, New List(Of AxiomDiagnostic)() From {diag}, ok:=False)
            Return 1
        End Try
    End Function

    ''' <summary>
    ''' Verify: validate self-verification annotations, check [@pure] claims, instrument
    ''' [@invariant]/[@shape] checks, run audit tests and produce a verify.json verdict.
    ''' </summary>
    <ExportAPI("verify")>
    <Description("Validate [@invariant]/[@shape]/[@pure] annotations, instrument checks, run audit tests and emit a verify.json verdict.")>
    <Usage("axc verify &lt;file.axm|file.axproj&gt; [--report &lt;verify.json&gt;] [--out &lt;exe&gt;] [--define SYM]")>
    Public Function VerifyCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=False)
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file",
                                "usage: axc verify <file.axm|file.axproj> [--report verify.json]")
        End If

        ' 1. Collect sources (project references recursively, plus BCL for DebugAudit/Json).
        Dim sourcePaths As New List(Of String)()
        Dim verifyResources As New List(Of AxiomProjectResource)()
        Try
            If String.Equals(Path.GetExtension(file), ".axproj", StringComparison.OrdinalIgnoreCase) Then
                Dim loadResult = AxiomProjectLoader.LoadProject(file)
                If Not loadResult.Success Then
                    WriteDiagnosticsList(cliArgs.OutputFormat, file, loadResult.Diagnostics, ok:=False)
                    Return 1
                End If
                Dim refDiags As New List(Of AxiomDiagnostic)()
                CollectAuditProjectSources(loadResult.Project, sourcePaths, verifyResources, New HashSet(Of String)(StringComparer.OrdinalIgnoreCase), refDiags)
                If refDiags.Count > 0 Then
                    WriteDiagnosticsList(cliArgs.OutputFormat, file, refDiags, ok:=False)
                    Return 1
                End If
            Else
                sourcePaths.Add(Path.GetFullPath(file))
            End If
        Catch ex As Exception
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input: " & ex.Message, "check the path and permissions")
        End Try

        ' Add BCL DebugAudit + Json sources when audit tests may need them.
        Dim hasTestAnnotations As Boolean = False
        For Each sourcePath In sourcePaths
            Dim preview = System.IO.File.ReadAllText(sourcePath, Encoding.UTF8)
            If preview.Contains("[@test]") OrElse preview.Contains("[@test ") Then hasTestAnnotations = True
        Next
        If hasTestAnnotations Then
            For Each bclDir In {Path.Combine("bcl", "src", "Json"), Path.Combine("bcl", "src", "DebugAudit")}
                For Each candidate In ResolveBclSourceDir(bclDir)
                    Dim full = Path.GetFullPath(candidate)
                    If Not ContainsPath(sourcePaths, full) Then sourcePaths.Add(full)
                Next
            Next
        End If

        ' 2. Parse all sources.
        Dim parsedUnits As New List(Of KeyValuePair(Of String, ProgramNode))()
        Dim sourceTexts As New Dictionary(Of String, String)(StringComparer.OrdinalIgnoreCase)
        Dim allDiags As New List(Of AxiomDiagnostic)()
        For Each sourcePath In sourcePaths
            Dim text = System.IO.File.ReadAllText(sourcePath, Encoding.UTF8)
            Dim unitName = Path.GetFileName(sourcePath)
            Dim parsed = AxiomParser.Parse(text, unitName)
            allDiags.AddRange(parsed.Diagnostics)
            parsedUnits.Add(New KeyValuePair(Of String, ProgramNode)(unitName, parsed.Program))
            sourceTexts(unitName) = text
        Next

        ' 3. Annotation validation (T2005).
        Dim annDiags As New List(Of AxiomDiagnostic)()
        Dim annBag As New DiagnosticBag(file)
        AnnotationVerifier.Validate(parsedUnits, annBag)
        annDiags.AddRange(annBag.Items)
        allDiags.AddRange(annDiags)

        ' 4. Purity analysis.
        Dim pureFns = PurityAnalysis.Analyze(parsedUnits)
        Dim pureChecked As Integer = 0
        Dim pureViolations As Integer = 0
        Dim invariantCount As Integer = 0
        Dim shapeCount As Integer = 0
        Dim gradcheckCount As Integer = 0
        Dim propertyCount As Integer = 0
        Dim testCount As Integer = 0
        For Each unit In parsedUnits
            For Each form In unit.Value.Forms
                Dim defn = TryCast(form, DefnDeclaration)
                If defn Is Nothing Then Continue For
                For Each ann In defn.Annotations
                    Select Case ann.Name
                        Case "pure"
                            pureChecked += 1
                            If Not pureFns.Contains(defn.Name) Then pureViolations += 1
                        Case "invariant" : invariantCount += 1
                        Case "shape" : shapeCount += ann.Arguments.Count
                        Case "gradcheck" : gradcheckCount += 1
                        Case "property" : propertyCount += 1
                        Case "test" : testCount += 1
                    End Select
                Next
                For Each p In defn.Parameters
                    For Each ann In p.Annotations
                        If String.Equals(ann.Name, "invariant", StringComparison.Ordinal) Then invariantCount += 1
                    Next
                Next
            Next
        Next

        ' 5. fmt idempotence.
        Dim fmtIdempotent As Boolean = True
        For Each kvp In sourceTexts
            Dim f1 = Formatter.AxiomCanonicalFormatter.Format(kvp.Value, kvp.Key)
            If Not f1.Ok Then fmtIdempotent = False : Continue For
            Dim f2 = Formatter.AxiomCanonicalFormatter.Format(f1.Output, kvp.Key)
            If Not f2.Ok OrElse f2.Output <> f1.Output Then fmtIdempotent = False
        Next

        ' 6. SHA-256 over sorted source paths + bytes.
        Dim sha256 As New System.Security.Cryptography.SHA256Managed()
        Dim sortedPaths As New List(Of String)(sourceTexts.Keys)
        sortedPaths.Sort(StringComparer.Ordinal)
        Dim hashInput As New MemoryStream()
        For Each key In sortedPaths
            Dim pathBytes = Encoding.UTF8.GetBytes(key & ":"c)
            hashInput.Write(pathBytes, 0, pathBytes.Length)
            Dim contentBytes = Encoding.UTF8.GetBytes(sourceTexts(key))
            hashInput.Write(contentBytes, 0, contentBytes.Length)
        Next
        Dim hashBytes = sha256.ComputeHash(hashInput.ToArray())
        Dim sourcesSha As New StringBuilder()
        For Each b In hashBytes : sourcesSha.Append(b.ToString("x2")) : Next

        ' 7. Instrument and compile+run if there are tests or invariant/shape annotations to exercise.
        Dim auditFailures As Integer = -1
        Dim compileOk As Boolean = True
        If testCount > 0 OrElse invariantCount > 0 OrElse shapeCount > 0 Then
            Dim instrumented = InvariantInstrumenter.Instrument(parsedUnits)
            Dim compileUnits As New List(Of AxiomSourceUnit)()
            For Each kvp In instrumented
                compileUnits.Add(New AxiomSourceUnit(kvp.Key, kvp.Value))
            Next
            If testCount > 0 Then
                Dim annotations = AnnotationCollector.Collect(parsedUnits)
                Dim runnerReport = cliArgs.GetOption("report")
                Dim runnerSource = AuditRunner.Generate(annotations, runnerReport)
                compileUnits.Add(New AxiomSourceUnit("__axc_verify_runner.axm", runnerSource))
            End If
            Dim defines As New List(Of String)(cliArgs.Defines)
            defines.Add("DEBUG")
            Dim outPath = cliArgs.GetOption("out")
            If String.IsNullOrEmpty(outPath) Then
                outPath = Path.Combine(Path.GetTempPath(), "axc_verify_" & Guid.NewGuid().ToString("N").Substring(0, 8) & ".exe")
            End If
            Dim build = AxiomLLVMCompiler.CompileToExecutable(compileUnits, file, outPath, Nothing, Nothing, defines, verifyResources)
            If Not build.Success Then
                allDiags.AddRange(build.Diagnostics)
                compileOk = False
            ElseIf testCount > 0 Then
                Try
                    Dim psi As New ProcessStartInfo With {.FileName = build.OutputFile, .UseShellExecute = False}
                    Using proc As Process = Process.Start(psi)
                        proc.WaitForExit()
                        auditFailures = proc.ExitCode
                    End Using
                Catch ex As Exception
                    auditFailures = 1
                End Try
            End If
        End If

        ' 8. Determine overall verdict.
        Dim hasErrors As Boolean = False
        For Each d In allDiags
            If String.Equals(d.Severity, "error", StringComparison.OrdinalIgnoreCase) Then hasErrors = True
        Next
        Dim ok = Not hasErrors AndAlso compileOk AndAlso pureViolations = 0 AndAlso (auditFailures <= 0)

        ' 9. Build verify.json.
        Dim json As New StringBuilder()
        json.Append("{""ok"":").Append(If(ok, "true", "false"))
        json.Append(",""project"":").Append(AnnotationCollector.JsonQuote(file))
        json.Append(",""sources_sha256"":""").Append(sourcesSha.ToString()).Append("""")
        json.Append(",""fmt_idempotent"":").Append(If(fmtIdempotent, "true", "false"))
        json.Append(",""audit"":{""tests"":").Append(testCount).Append(",""failed"":").Append(If(auditFailures < 0, "null", auditFailures.ToString())).Append("}")
        json.Append(",""invariants"":{""checked"":").Append(invariantCount).Append("}")
        json.Append(",""shapes"":{""checked"":").Append(shapeCount).Append("}")
        json.Append(",""gradcheck"":{""functions"":").Append(gradcheckCount).Append("}")
        json.Append(",""properties"":{""checked"":").Append(propertyCount).Append("}")
        json.Append(",""pure"":{""checked"":").Append(pureChecked).Append(",""violations"":").Append(pureViolations).Append("}")
        json.Append("}")

        ' 10. Report.
        Dim reportPath = cliArgs.GetOption("report")
        If Not String.IsNullOrEmpty(reportPath) Then
            Try
                System.IO.File.WriteAllText(reportPath, json.ToString(), New UTF8Encoding(False))
            Catch ex As Exception
                ' Report write failure is non-fatal; still output to stdout.
            End Try
        End If
        If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(json.ToString())
        Else
            Console.WriteLine("verify " & If(ok, "ok", "FAILED") & ": " & file)
            Console.WriteLine("  sources_sha256: " & sourcesSha.ToString())
            Console.WriteLine("  fmt_idempotent: " & fmtIdempotent)
            Console.WriteLine("  audit tests: " & testCount & ", failures: " & If(auditFailures < 0, "n/a", auditFailures.ToString()))
            Console.WriteLine("  invariants: " & invariantCount & ", shapes: " & shapeCount & ", gradcheck: " & gradcheckCount & ", properties: " & propertyCount)
            Console.WriteLine("  pure: " & pureChecked & " checked, " & pureViolations & " violations")
            If Not ok Then
                For Each d In allDiags
                    If String.Equals(d.Severity, "error", StringComparison.OrdinalIgnoreCase) Then
                        Console.Error.WriteLine(d.ToString())
                    End If
                Next
            End If
        End If
        Return If(ok, 0, 1)
    End Function

    ''' <summary>Discover CLI v2 annotations, synthesize a typed dispatcher and compile a native CLI executable.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 when compilation succeeds; 1 on annotation/parse/build errors.</returns>
    <ExportAPI("cli")>
    <Description("Discover [@cli]/[@export_api]/[@argument] annotations, generate a scibasic-style CLI v2 dispatcher and compile a native executable.")>
    <Usage("axc cli &lt;file.axm|file.axproj&gt; [--out &lt;exe&gt;] [--emit-runner &lt;runner.axm&gt;] [--ir-out &lt;file.ll&gt;] [--diags=json]")>
    Public Function CliCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "text", allowLeadingFormat:=False)
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file",
                                "usage: axc cli <file.axm|file.axproj> [--out <exe>] [--emit-runner <runner.axm>]")
        End If

        Dim userSourcePaths As New List(Of String)()
        Dim compileSourcePaths As New List(Of String)()
        Dim cliResources As New List(Of AxiomProjectResource)()
        Dim projectInfo As AxiomProject = Nothing
        Try
            If String.Equals(Path.GetExtension(file), ".axproj", StringComparison.OrdinalIgnoreCase) Then
                Dim loadResult = AxiomProjectLoader.LoadProject(file)
                If Not loadResult.Success Then
                    WriteDiagnosticsList(cliArgs.OutputFormat, file, loadResult.Diagnostics, ok:=False)
                    Return 1
                End If
                projectInfo = loadResult.Project
                Dim bag As New DiagnosticBag(file)
                Dim ownSources = AxiomProjectLoader.DiscoverSources(projectInfo, bag)
                If bag.HasErrors Then
                    WriteDiagnosticsList(cliArgs.OutputFormat, file, bag.Items, ok:=False)
                    Return 1
                End If
                For Each sf In ownSources
                    Dim fullPath = Path.GetFullPath(sf.FullPath)
                    If Not ContainsPath(userSourcePaths, fullPath) Then userSourcePaths.Add(fullPath)
                    If Not ContainsPath(compileSourcePaths, fullPath) Then compileSourcePaths.Add(fullPath)
                Next
                For Each res In projectInfo.Resources
                    cliResources.Add(res)
                Next
                Dim refDiags As New List(Of AxiomDiagnostic)()
                Dim visited As New HashSet(Of String)(StringComparer.OrdinalIgnoreCase) From {Path.GetFullPath(projectInfo.ProjectFile)}
                For Each refEntry In projectInfo.References
                    Dim refFull = projectInfo.ResolveProjectPath(refEntry)
                    Dim refLoad = AxiomProjectLoader.LoadProject(refFull)
                    If Not refLoad.Success Then
                        refDiags.AddRange(refLoad.Diagnostics)
                        Continue For
                    End If
                    Dim refPaths As New List(Of String)()
                    CollectAuditProjectSources(refLoad.Project, refPaths, cliResources, visited, refDiags)
                    For Each rp In refPaths
                        Dim rpFull = Path.GetFullPath(rp)
                        If Not ContainsPath(compileSourcePaths, rpFull) Then compileSourcePaths.Add(rpFull)
                    Next
                Next
                If refDiags.Count > 0 Then
                    WriteDiagnosticsList(cliArgs.OutputFormat, file, refDiags, ok:=False)
                    Return 1
                End If
                If userSourcePaths.Count = 0 Then
                    Return EmitCliError(cliArgs.OutputFormat, file, "J0003", "no AXIOM source files found", "adjust sources.include/exclude in the .axproj file")
                End If
            Else
                Dim fullFileInput = Path.GetFullPath(file)
                userSourcePaths.Add(fullFileInput)
                compileSourcePaths.Add(fullFileInput)
            End If
        Catch ex As Exception
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input: " & ex.Message, "check the path and permissions")
        End Try

        Dim bclCli = ResolveBclSourceDir(Path.Combine("bcl", "src", "CommandLine"))
        If bclCli.Count = 0 Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.BclSourcesNotFound,
                                "cannot locate AXIOM BCL sources in bcl/src/CommandLine",
                                "run axc cli from inside the axiom-lang repository or set AXIOM_BCL_DIR")
        End If
        Dim compileAll As New List(Of String)(compileSourcePaths)
        For Each bclFile In bclCli
            Dim bclFull = Path.GetFullPath(bclFile)
            If Not ContainsPath(compileAll, bclFull) Then compileAll.Add(bclFull)
        Next

        Dim units As New List(Of AxiomSourceUnit)()
        Dim userParsed As New List(Of KeyValuePair(Of String, ProgramNode))()
        Dim parseDiags As New List(Of AxiomDiagnostic)()
        For Each sourcePath In compileAll
            Dim text As String
            Try
                text = System.IO.File.ReadAllText(sourcePath, Encoding.UTF8)
            Catch ex As Exception
                Return EmitCliError(cliArgs.OutputFormat, sourcePath, DiagnosticCodes.InputReadFailure, "unable to read source file: " & ex.Message, "check the path and permissions")
            End Try
            Dim unitName = Path.GetFileName(sourcePath)
            units.Add(New AxiomSourceUnit(unitName, text))
            Dim parsed = AxiomParser.Parse(text, unitName)
            parseDiags.AddRange(parsed.Diagnostics)
            Dim pair As New KeyValuePair(Of String, ProgramNode)(unitName, parsed.Program)
            If ContainsPath(userSourcePaths, sourcePath) Then userParsed.Add(pair)
        Next
        If parseDiags.Count > 0 Then
            WriteDiagnosticsList(cliArgs.OutputFormat, file, parseDiags, ok:=False)
            Return 1
        End If

        Dim defaultTool = Path.GetFileNameWithoutExtension(file)
        If projectInfo IsNot Nothing AndAlso Not String.IsNullOrWhiteSpace(projectInfo.OutputName) Then defaultTool = projectInfo.OutputName
        Dim cliDiags As New List(Of AxiomDiagnostic)()
        Dim model = CliModelBuilder.Build(userParsed, defaultTool, cliDiags)
        If cliDiags.Count > 0 Then
            WriteDiagnosticsList(cliArgs.OutputFormat, file, cliDiags, ok:=False)
            Return 1
        End If
        If model.Commands.Count = 0 Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InvalidCliAnnotation,
                                "no CLI commands found: annotate at least one defn with [@export_api ""/command""]",
                                "see bcl/skill/command-line.md for the AXIOM CLI v2 annotation conventions")
        End If

        Dim runnerSource As String
        Try
            runnerSource = CliRunner.Generate(model)
        Catch ex As Exception
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.OutputWriteFailure, "unable to generate CLI runner: " & ex.Message, "check the CLI annotations")
        End Try
        Dim emitRunner = cliArgs.GetOption("emitrunner")
        If Not String.IsNullOrEmpty(emitRunner) Then
            Try
                System.IO.File.WriteAllText(emitRunner, runnerSource, New UTF8Encoding(False))
            Catch ex As Exception
                Return EmitCliError("text", emitRunner, DiagnosticCodes.OutputWriteFailure, "unable to write runner: " & ex.Message, "check the output path and permissions")
            End Try
        End If

        Dim allUnits As New List(Of AxiomSourceUnit)(units)
        allUnits.Add(New AxiomSourceUnit("__axc_cli_runner.axm", runnerSource))

        Dim outPath = cliArgs.GetOption("out")
        Dim fullFile = Path.GetFullPath(file)
        If String.IsNullOrWhiteSpace(outPath) Then
            outPath = Path.Combine(Path.GetDirectoryName(fullFile), PlatformTarget.ExecutableFileName(Path.GetFileNameWithoutExtension(fullFile) & ".cli"))
        End If
        Dim irOut = cliArgs.GetOption("irout")
        Dim build = AxiomLLVMCompiler.CompileToExecutable(allUnits, file, outPath, irOut, Nothing, cliArgs.Defines, cliResources)
        If Not build.Success Then
            WriteBuildFailure(cliArgs.OutputFormat, file, build, "cli")
            Return 1
        End If
        If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(JsonDebug.Envelope(True, file, build.Diagnostics,
                New KeyValuePair(Of String, Object)() {
                    New KeyValuePair(Of String, Object)("mode", "cli"),
                    New KeyValuePair(Of String, Object)("output", build.OutputFile),
                    New KeyValuePair(Of String, Object)("ir", build.IrFile)
                }))
        Else
            Console.WriteLine("cli build ok: " & file & " -> " & build.OutputFile & " (IR: " & build.IrFile & ")")
            Console.WriteLine("  commands: " & String.Join(", ", model.Commands.Select(Function(c) c.Name)))
        End If
        Return 0
    End Function

    Private Function ContainsPath(paths As List(Of String), fullPath As String) As Boolean
        For Each p In paths
            If String.Equals(Path.GetFullPath(p), fullPath, StringComparison.OrdinalIgnoreCase) Then Return True
        Next
        Return False
    End Function

    ''' <summary>Recursively collects the .axm sources of an audit project and its referenced BCL projects.</summary>
    Private Sub CollectAuditProjectSources(project As AxiomProject, sourcePaths As List(Of String),
                                           resources As List(Of AxiomProjectResource),
                                           visited As HashSet(Of String), diagnostics As List(Of AxiomDiagnostic))
        Dim key = Path.GetFullPath(project.ProjectFile)
        If Not visited.Add(key) Then Return
        Dim bag As New DiagnosticBag(project.ProjectFile)
        Dim sourceFiles = AxiomProjectLoader.DiscoverSources(project, bag)
        If bag.HasErrors Then
            diagnostics.AddRange(bag.Items)
            Return
        End If
        For Each resource In project.Resources
            Dim existing As AxiomProjectResource = Nothing
            For Each r In resources
                If String.Equals(r.Name, resource.Name, StringComparison.Ordinal) Then
                    existing = r
                    Exit For
                End If
            Next
            If existing Is Nothing Then
                resources.Add(resource)
            ElseIf Not String.Equals(existing.FullPath, resource.FullPath, StringComparison.OrdinalIgnoreCase) Then
                diagnostics.Add(New AxiomDiagnostic(project.ProjectFile, DiagnosticCodes.ProjectMetadataInvalid, "error",
                                                    New SourceSpan(New SourcePosition(1, 1, 0), New SourcePosition(1, 1, 0)),
                                                    "audit combines projects that declare the same resource name '" & resource.Name & "'",
                                                    "rename one of the embedded resources"))
            End If
        Next
        For Each sf In sourceFiles
            Dim full = Path.GetFullPath(sf.FullPath)
            If Not ContainsPath(sourcePaths, full) Then sourcePaths.Add(full)
        Next
        For Each refEntry In project.References
            Dim refFull As String
            Try
                refFull = project.ResolveProjectPath(refEntry)
            Catch ex As Exception
                diagnostics.Add(New AxiomDiagnostic(project.ProjectFile, DiagnosticCodes.ProjectMetadataInvalid, "error",
                                                    New SourceSpan(New SourcePosition(1, 1, 0), New SourcePosition(1, 1, 0)),
                                                    "invalid reference path '" & refEntry & "': " & ex.Message,
                                                    "use a path relative to the .axproj file"))
                Continue For
            End Try
            Dim refLoad = AxiomProjectLoader.LoadProject(refFull)
            If Not refLoad.Success Then
                diagnostics.AddRange(refLoad.Diagnostics)
                Continue For
            End If
            CollectAuditProjectSources(refLoad.Project, sourcePaths, resources, visited, diagnostics)
        Next
    End Sub

    Private Function ResolveBclSourceDir(relativeDir As String) As List(Of String)
        Dim envDir = Environment.GetEnvironmentVariable("AXIOM_BCL_DIR")
        If Not String.IsNullOrWhiteSpace(envDir) Then
            Dim candidate = Path.Combine(envDir, relativeDir)
            If Directory.Exists(candidate) Then Return ListBclSources(candidate)
        End If
        Dim roots As New List(Of String)()
        roots.Add(Directory.GetCurrentDirectory())
        roots.Add(AppContext.BaseDirectory)
        For Each root In roots
            Dim current = root
            While Not String.IsNullOrEmpty(current)
                Dim candidate = Path.Combine(current, relativeDir)
                If Directory.Exists(candidate) Then Return ListBclSources(candidate)
                Dim parent = Directory.GetParent(current)
                If parent Is Nothing Then Exit While
                current = parent.FullName
            End While
        Next
        Return New List(Of String)()
    End Function

    Private Function ListBclSources(directoryPath As String) As List(Of String)
        Dim files As New List(Of String)()
        For Each f In Directory.GetFiles(directoryPath, "*.axm", SearchOption.TopDirectoryOnly)
            files.Add(Path.GetFullPath(f))
        Next
        files.Sort(StringComparer.OrdinalIgnoreCase)
        Return files
    End Function

    Private Function ResolveBclSource(relative As String) As String
        Dim envDir = Environment.GetEnvironmentVariable("AXIOM_BCL_DIR")
        If Not String.IsNullOrWhiteSpace(envDir) Then
            Dim candidate = Path.Combine(envDir, relative)
            If System.IO.File.Exists(candidate) Then Return candidate
        End If
        Dim roots As New List(Of String)()
        roots.Add(Directory.GetCurrentDirectory())
        roots.Add(AppContext.BaseDirectory)
        For Each root In roots
            Dim current = root
            While Not String.IsNullOrEmpty(current)
                Dim candidate = Path.Combine(current, relative)
                If System.IO.File.Exists(candidate) Then Return candidate
                Dim parent = Directory.GetParent(current)
                If parent Is Nothing Then Exit While
                current = parent.FullName
            End While
        Next
        Return Nothing
    End Function

    ''' <summary>Explain a diagnostic code and print its repair plan.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 if the code is known; 1 otherwise.</returns>
    <ExportAPI("explain")>
    <Description("Print the full explanation and repair plan for a diagnostic code.")>
    <Usage("axc explain &lt;CODE&gt; [--list] [--json]")>
    Public Function ExplainCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "text", allowLeadingFormat:=False)
        If cliArgs.HasFlag("--list") OrElse cliArgs.HasFlag("-list") Then
            For Each entry In DiagnosticCatalog.AllEntries()
                Console.WriteLine(entry.Code & "  " & entry.Title)
            Next
            Return 0
        End If

        Dim code = cliArgs.GetOption("code")
        If String.IsNullOrWhiteSpace(code) AndAlso cliArgs.Files.Count > 0 Then
            code = cliArgs.Files(0)
        End If
        If String.IsNullOrWhiteSpace(code) Then
            Console.Error.WriteLine("missing diagnostic code. usage: axc explain <CODE>")
            Return 1
        End If

        Dim helpEntry = DiagnosticCatalog.Find(code)
        If helpEntry Is Nothing Then
            Console.Error.WriteLine("unknown diagnostic code '" & code & "'. Run 'axc explain --list' to list known codes.")
            Return 1
        End If

        If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine("{""code"":" & JsonDebug.Quote(helpEntry.Code) &
                              ",""title"":" & JsonDebug.Quote(helpEntry.Title) &
                              ",""explanation"":" & JsonDebug.Quote(helpEntry.Explanation) &
                              ",""repair_plan"":" & JsonDebug.Quote(helpEntry.RepairPlan) & "}")
        Else
            Console.WriteLine(helpEntry.FormatText())
        End If
        Return 0
    End Function

    ''' <summary>Alias for explain with a -- prefix.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Exit code.</returns>
    <ExportAPI("--explain")>
    <Description("Alias of explain.")>
    <Usage("axc --explain &lt;CODE&gt;")>
    Public Function DashExplainCommand(args As CommandLine) As Integer
        Return ExplainCommand(args)
    End Function

    ''' <summary>Run --safe mode (parse plus M6 trap-elimination placeholder).</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Non-zero in this build because M6 is not implemented.</returns>
    <ExportAPI("--safe")>
    <Description("Run --safe mode: reject expressions that may trap using a conservative trap-elimination analysis.")>
    <Usage("axc --safe &lt;file.axm&gt;")>
    Public Function SafeCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=True)
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file", "usage: axc --safe <file.axm>")
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input file: " & readError, "check that the path exists and is readable")
        End If

        Dim diags As New List(Of AxiomDiagnostic)(AxiomLLVMCompiler.CheckSafe(source, file))
        Dim safeOk = True
        For Each d In diags
            If String.Equals(d.Severity, "error", StringComparison.OrdinalIgnoreCase) Then safeOk = False
        Next

        If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(JsonDebug.Envelope(safeOk, file, diags,
                New KeyValuePair(Of String, Object)() {
                    New KeyValuePair(Of String, Object)("mode", "safe"),
                    New KeyValuePair(Of String, Object)("safe", safeOk),
                    New KeyValuePair(Of String, Object)("implemented", True)
                }))
        ElseIf safeOk Then
            Console.WriteLine(file & ": safe (no potentially trapping operations)")
        Else
            For Each d In diags
                Console.Error.WriteLine(d.ToString())
            Next
        End If
        If safeOk Then Return 0
        Return 1
    End Function

    ''' <summary>Parse an AXIOM file and emit textual LLVM IR (or write it with --out).</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 on success; 1 when lexing/parsing/IR generation fails.</returns>
    <ExportAPI("--ir")>
    <Description("Parse AXIOM, lower the AST to LLVM IR objects, and output textual LLVM IR.")>
    <Usage("axc --ir &lt;file.axm&gt; [--out &lt;file.ll&gt;] [--diags=json]")>
    Public Function IrCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "json", allowLeadingFormat:=True)
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file", "usage: axc --ir <file.axm> [--out <file.ll>]")
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input file: " & readError, "check that the path exists and is readable")
        End If

        Dim moduleName = Path.GetFileNameWithoutExtension(file)
        If String.IsNullOrWhiteSpace(moduleName) Then moduleName = "axiom_module"
        Dim irResult = AxiomLLVMCompiler.EmitIR(source, file, moduleName, cliArgs.Defines)
        If Not irResult.Success Then
            If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
                Console.WriteLine(JsonDebug.Envelope(False, file, irResult.Diagnostics))
            Else
                For Each d In irResult.Diagnostics
                    Console.Error.WriteLine(d.ToString())
                Next
            End If
            Return 1
        End If

        Dim outPath = cliArgs.GetOption("out")
        If Not String.IsNullOrWhiteSpace(outPath) Then
            Try
                Dim dir = Path.GetDirectoryName(Path.GetFullPath(outPath))
                If Not String.IsNullOrEmpty(dir) AndAlso Not Directory.Exists(dir) Then Directory.CreateDirectory(dir)
                System.IO.File.WriteAllText(outPath, irResult.IRText, New UTF8Encoding(False))
            Catch ex As Exception
                Return EmitCliError(cliArgs.OutputFormat, outPath, DiagnosticCodes.OutputWriteFailure, "unable to write IR file: " & ex.Message, "check the output path and permissions")
            End Try
        Else
            Console.Write(irResult.IRText)
        End If
        Return 0
    End Function

    ''' <summary>Alias for --ir.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Exit code.</returns>
    <ExportAPI("--emit-ir")>
    <Description("Alias of --ir.")>
    <Usage("axc --emit-ir &lt;file.axm&gt; [--out &lt;file.ll&gt;]")>
    Public Function EmitIrCommand(args As CommandLine) As Integer
        Return IrCommand(args)
    End Function

    ''' <summary>Parse and compile an AXIOM source file to a native x64 executable with LLVM.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0 when compilation succeeds; 1 on lexer/parser/IR/LLVM errors.</returns>
    <ExportAPI("build")>
    <Description("Parse AXIOM, lower to LLVM IR, emit .ll and compile/link to a native x86-64 executable using LLVM.")>
    <Usage("axc build &lt;file.axm|file.axproj&gt; [--out &lt;program.exe&gt;] [--ir-out &lt;file.ll&gt;] [--diags=json]")>
    Public Function BuildCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "text", allowLeadingFormat:=True)
        Return RunBuildOrRunCommand(cliArgs, "build")
    End Function

    ''' <summary>Compile an AXIOM file with LLVM and run the resulting native executable.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>Exit code of the compiled program; 1 on compile/start failure.</returns>
    <ExportAPI("run")>
    <Description("Compile AXIOM to a native x86-64 executable with LLVM, then execute it and return its exit code.")>
    <Usage("axc run &lt;file.axm|file.axproj&gt; [--out &lt;program.exe&gt;] [--ir-out &lt;file.ll&gt;] [--diags=json]")>
    Public Function RunCommand(args As CommandLine) As Integer
        Dim cliArgs = CliArgumentParser.Parse(args, "text", allowLeadingFormat:=True)
        Return RunBuildOrRunCommand(cliArgs, "run")
    End Function

    ''' <summary>Print the axc version.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0.</returns>
    <ExportAPI("--version")>
    <Description("Print the axc version and current compiler stage.")>
    <Usage("axc --version")>
    Public Function VersionCommand(args As CommandLine) As Integer
        Console.WriteLine("axc 0.4.0 (AXIOM parser + LLVM x64 backend + axproj library projects/VB interop + custom annotations/DebugAudit)")
        Return 0
    End Function

    ''' <summary>Alias for --version.</summary>
    ''' <param name="args">Framework command line container.</param>
    ''' <returns>0.</returns>
    <ExportAPI("version")>
    <Description("Alias of --version.")>
    <Usage("axc version")>
    Public Function TextVersionCommand(args As CommandLine) As Integer
        Return VersionCommand(args)
    End Function

    ' -----------------------------------------------------------------
    ' Command implementations
    ' -----------------------------------------------------------------

    Private Function RunParseCommand(cliArgs As CliArgumentSet) As Integer
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file",
                                "usage: axc --diags=json <file.axm>")
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure,
                                "unable to read input file: " & readError,
                                "check that the path exists and is readable")
        End If

        Dim parsed = AxiomParser.Parse(source, file)
        If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(parsed.ToJson())
        Else
            For Each d In parsed.Diagnostics
                Console.Error.WriteLine(d.ToString())
            Next
            If Not parsed.HasErrors Then
                Console.WriteLine(file & ": ok (" & parsed.Program.Forms.Count & " forms, " & parsed.Tokens.Count & " tokens, 0 diagnostics)")
            End If
        End If
        If parsed.HasErrors Then Return 1
        Return 0
    End Function

    Private Function RunDebugCommand(cliArgs As CliArgumentSet, includeTokens As Boolean, includeAst As Boolean) As Integer
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError("json", "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file",
                                "usage: axc --ast <file.axm> or axc --debug <file.axm>")
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError("json", file, DiagnosticCodes.InputReadFailure, "unable to read input file: " & readError, "check that the path exists and is readable")
        End If

        Dim parsed = AxiomParser.Parse(source, file)
        Console.WriteLine(JsonDebug.WriteParseDebug(parsed, file, includeTokens, includeAst))
        If parsed.HasErrors Then Return 1
        Return 0
    End Function

    Private Function RunTokensCommand(cliArgs As CliArgumentSet) As Integer
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError("json", "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file", "usage: axc --tokens <file.axm>")
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError("json", file, DiagnosticCodes.InputReadFailure, "unable to read input file: " & readError, "check that the path exists and is readable")
        End If

        Dim lexed = AxiomLexer.Tokenize(source, file)
        Dim sb As New StringBuilder()
        sb.Append("{""ok"":").Append(If(lexed.HasErrors, "false", "true"))
        sb.Append(",""file"":").Append(JsonDebug.Quote(file))
        sb.Append(",""count"":").Append(lexed.Tokens.Count.ToString(CultureInfo.InvariantCulture))
        sb.Append(",""diags"":").Append(JsonDebug.DiagnosticsArray(lexed.Diagnostics))
        sb.Append(",""tokens"":[")
        For i As Integer = 0 To lexed.Tokens.Count - 1
            If i > 0 Then sb.Append(",")
            sb.Append(JsonDebug.TokenJson(lexed.Tokens(i)))
        Next
        sb.Append("]}")
        Console.WriteLine(sb.ToString())
        If lexed.HasErrors Then Return 1
        Return 0
    End Function

    Private Function RunBuildOrRunCommand(cliArgs As CliArgumentSet, mode As String) As Integer
        Dim file = cliArgs.FirstFile()
        If String.IsNullOrWhiteSpace(file) Then
            Return EmitCliError(cliArgs.OutputFormat, "<command-line>", DiagnosticCodes.InvalidCommandLine, "missing input file",
                                "usage: axc " & mode & " <file.axm|file.axproj>")
        End If

        If String.Equals(System.IO.Path.GetExtension(file), ".axproj", StringComparison.OrdinalIgnoreCase) Then
            If String.Equals(mode, "build", StringComparison.OrdinalIgnoreCase) Then
                Return RunProjectBuild(cliArgs, file, runAfter:=False)
            End If
            If String.Equals(mode, "run", StringComparison.OrdinalIgnoreCase) Then
                Return RunProjectBuild(cliArgs, file, runAfter:=True)
            End If
        End If

        Dim source As String = Nothing
        Dim readError As String = Nothing
        If Not TryReadSource(file, source, readError) Then
            Return EmitCliError(cliArgs.OutputFormat, file, DiagnosticCodes.InputReadFailure, "unable to read input file: " & readError, "check that the path exists and is readable")
        End If

        Dim outPath = cliArgs.GetOption("out")
        Dim fullSource = System.IO.Path.GetFullPath(file)
        If String.IsNullOrWhiteSpace(outPath) Then
            If String.Equals(mode, "build", StringComparison.OrdinalIgnoreCase) Then
                outPath = PlatformTarget.DefaultExecutablePath(fullSource)
            Else
                Dim runDir = System.IO.Path.Combine(System.IO.Path.GetTempPath(), "axc-run")
                outPath = System.IO.Path.Combine(runDir, PlatformTarget.ExecutableFileName(System.IO.Path.GetFileNameWithoutExtension(fullSource)))
            End If
        End If
        Dim irOut = cliArgs.GetOption("irout")

        Dim buildResult = AxiomLLVMCompiler.CompileToExecutable(source, file, outPath, irOut, Nothing, cliArgs.Defines)
        If Not buildResult.Success Then
            WriteBuildFailure(cliArgs.OutputFormat, file, buildResult, mode)
            Return 1
        End If

        If String.Equals(mode, "build", StringComparison.OrdinalIgnoreCase) Then
            If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
                Console.WriteLine(JsonDebug.Envelope(True, file, buildResult.Diagnostics,
                    New KeyValuePair(Of String, Object)() {
                        New KeyValuePair(Of String, Object)("mode", "build"),
                        New KeyValuePair(Of String, Object)("output", buildResult.OutputFile),
                        New KeyValuePair(Of String, Object)("ir", buildResult.IrFile)
                    }))
            Else
                Console.WriteLine("build ok: " & file & " -> " & buildResult.OutputFile & " (IR: " & buildResult.IrFile & ")")
            End If
            Return 0
        End If

        Try
            Dim psi As New ProcessStartInfo With {
                .FileName = buildResult.OutputFile,
                .UseShellExecute = False
            }
            Using proc As Process = Process.Start(psi)
                If proc Is Nothing Then
                    Throw New InvalidOperationException("Process.Start returned no process")
                End If
                proc.WaitForExit()
                Return proc.ExitCode
            End Using
        Catch ex As Exception
            Dim pos As New SourcePosition(1, 1, 0)
            Dim diag As New AxiomDiagnostic(file, DiagnosticCodes.ProgramExecutionFailure, "error", New SourceSpan(pos, pos),
                                            "failed to start compiled program '" & buildResult.OutputFile & "': " & ex.Message,
                                            "check that the output executable exists and is runnable")
            Dim diags As New List(Of AxiomDiagnostic)()
            diags.Add(diag)
            If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
                Console.WriteLine(JsonDebug.Envelope(False, file, diags,
                    New KeyValuePair(Of String, Object)() {
                        New KeyValuePair(Of String, Object)("mode", "run"),
                        New KeyValuePair(Of String, Object)("output", buildResult.OutputFile),
                        New KeyValuePair(Of String, Object)("ir", buildResult.IrFile)
                    }))
            Else
                For Each d In diags
                    Console.Error.WriteLine(d.ToString())
                Next
            End If
            Return 1
        End Try
    End Function

    Private Function RunProjectBuild(cliArgs As CliArgumentSet, projectFile As String, runAfter As Boolean) As Integer
        Dim result = AxiomProjectCompiler.CompileProject(projectFile, cliArgs.Defines)
        If runAfter Then
            If Not result.Success Then
                If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
                    Console.WriteLine(BuildProjectJson(result))
                Else
                    For Each d In result.Diagnostics
                        Console.Error.WriteLine(d.ToString())
                    Next
                End If
                Return 1
            End If
            If result.Project Is Nothing OrElse Not result.Project.IsExecutable OrElse String.IsNullOrEmpty(result.ExecutableFile) Then
                Return EmitCliError(cliArgs.OutputFormat, projectFile, DiagnosticCodes.InvalidCommandLine, "project is not an executable AXIOM program",
                                    "use 'axc build <project.axproj>' for libraries, or declare ""outputType"": ""executable"" for a native AXIOM program")
            End If
            Try
                Dim psi As New ProcessStartInfo With {
                    .FileName = result.ExecutableFile,
                    .UseShellExecute = False
                }
                Using proc As Process = Process.Start(psi)
                    If proc Is Nothing Then Throw New InvalidOperationException("Process.Start returned no process")
                    proc.WaitForExit()
                    Return proc.ExitCode
                End Using
            Catch ex As Exception
                Return EmitCliError(cliArgs.OutputFormat, projectFile, DiagnosticCodes.ProgramExecutionFailure,
                                    "failed to start AXIOM executable '" & result.ExecutableFile & "': " & ex.Message,
                                    "check that the output executable exists and is runnable")
            End Try
        End If
        If String.Equals(cliArgs.OutputFormat, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(BuildProjectJson(result))
        ElseIf result.Success Then
            If result.Project IsNot Nothing AndAlso result.Project.IsExecutable Then
                Console.WriteLine("executable build ok: " & result.Project.Name & " (" & result.SourceFiles.Count & " sources)")
            ElseIf result.Project IsNot Nothing AndAlso result.Project.IsStaticLibrary Then
                Console.WriteLine("static library build ok: " & result.Project.Name & " (" & result.SourceFiles.Count & " sources)")
            Else
                Console.WriteLine("library build ok: " & result.Project.Name & " (" & result.SourceFiles.Count & " sources, " & result.ExportedFunctions.Count & " API functions)")
            End If
            If Not String.IsNullOrEmpty(result.ExecutableFile) Then Console.WriteLine("  exe:     " & result.ExecutableFile)
            If Not String.IsNullOrEmpty(result.DllFile) Then Console.WriteLine("  dll:     " & result.DllFile)
            If Not String.IsNullOrEmpty(result.StaticLibraryFile) Then Console.WriteLine("  lib:     " & result.StaticLibraryFile)
            Console.WriteLine("  obj:     " & result.ObjectFile)
            Console.WriteLine("  ir:      " & result.IrFile)
            If Not String.IsNullOrEmpty(result.InteropFile) Then Console.WriteLine("  interop: " & result.InteropFile)
            If Not String.IsNullOrEmpty(result.HeaderFile) Then Console.WriteLine("  header:  " & result.HeaderFile)
            If Not String.IsNullOrEmpty(result.AnnotationManifestFile) Then Console.WriteLine("  annotations: " & result.AnnotationManifestFile)
        Else
            For Each d In result.Diagnostics
                Console.Error.WriteLine(d.ToString())
            Next
        End If
        If result.Success Then Return 0
        Return 1
    End Function

    Private Function BuildProjectJson(result As AxiomProjectBuildResult) As String
        Dim sb As New System.Text.StringBuilder()
        sb.Append("{""ok"":").Append(If(result.Success, "true", "false"))
        Dim projectFile = If(result.Project IsNot Nothing AndAlso result.Project.ProjectFile IsNot Nothing, result.Project.ProjectFile, "")
        sb.Append(",""file"":").Append(JsonDebug.Quote(projectFile))
        Dim isStatic = (result.Project IsNot Nothing AndAlso result.Project.IsStaticLibrary)
        Dim isExecutable = (result.Project IsNot Nothing AndAlso result.Project.IsExecutable)
        sb.Append(",""mode"":").Append(JsonDebug.Quote(If(isStatic, "staticlibrary", If(isExecutable, "executable", "library"))))
        If result.Project IsNot Nothing Then
            sb.Append(",""project"":{")
            sb.Append("""name"":").Append(JsonDebug.Quote(result.Project.Name)).Append(",")
            sb.Append("""version"":").Append(JsonDebug.Quote(result.Project.Version)).Append(",")
            sb.Append("""description"":").Append(JsonDebug.Quote(result.Project.Description)).Append(",")
            sb.Append("""author"":").Append(JsonDebug.Quote(result.Project.Author)).Append(",")
            sb.Append("""outputType"":").Append(JsonDebug.Quote(result.Project.OutputType))
            sb.Append("}")
        End If
        sb.Append(",""sources"":[")
        If result.SourceFiles IsNot Nothing Then
            For i As Integer = 0 To result.SourceFiles.Count - 1
                If i > 0 Then sb.Append(",")
                sb.Append(JsonDebug.Quote(result.SourceFiles(i)))
            Next
        End If
        sb.Append("]")
        sb.Append(",""outputs"":{")
        sb.Append("""ir"":").Append(JsonDebug.Quote(If(result.IrFile, ""))).Append(",")
        sb.Append("""object"":").Append(JsonDebug.Quote(If(result.ObjectFile, ""))).Append(",")
        sb.Append("""staticLibrary"":").Append(JsonDebug.Quote(If(result.StaticLibraryFile, ""))).Append(",")
        sb.Append("""dll"":").Append(JsonDebug.Quote(If(result.DllFile, ""))).Append(",")
        sb.Append("""executable"":").Append(JsonDebug.Quote(If(result.ExecutableFile, ""))).Append(",")
        sb.Append("""interopModule"":").Append(JsonDebug.Quote(If(result.InteropFile, ""))).Append(",")
        sb.Append("""header"":").Append(JsonDebug.Quote(If(result.HeaderFile, ""))).Append(",")
        sb.Append("""annotations"":").Append(JsonDebug.Quote(If(result.AnnotationManifestFile, "")))
        sb.Append("}")
        sb.Append(",""exports"":[")
        If result.ExportedFunctions IsNot Nothing Then
            For i As Integer = 0 To result.ExportedFunctions.Count - 1
                If i > 0 Then sb.Append(",")
                Dim fn = result.ExportedFunctions(i)
                sb.Append("{""name"":").Append(JsonDebug.Quote(fn.Name))
                sb.Append(",""symbol"":").Append(JsonDebug.Quote(fn.SymbolName))
                sb.Append(",""returnType"":").Append(JsonDebug.Quote(fn.ReturnType.ToString()))
                sb.Append(",""parameters"":[")
                For j As Integer = 0 To fn.Parameters.Count - 1
                    If j > 0 Then sb.Append(",")
                    Dim p = fn.Parameters(j)
                    sb.Append("{""name"":").Append(JsonDebug.Quote(p.Name))
                    sb.Append(",""type"":").Append(JsonDebug.Quote(p.Type.ToString())).Append("}")
                Next
                sb.Append("]}")
            Next
        End If
        sb.Append("]")
        sb.Append(",""diags"":").Append(JsonDebug.DiagnosticsArray(result.Diagnostics))
        sb.Append("}")
        Return sb.ToString()
    End Function

    Private Sub WriteBuildFailure(format As String, file As String, buildResult As AxiomBuildResult, mode As String)
        If String.Equals(format, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(JsonDebug.Envelope(False, file, buildResult.Diagnostics,
                New KeyValuePair(Of String, Object)() {
                    New KeyValuePair(Of String, Object)("mode", mode),
                    New KeyValuePair(Of String, Object)("output", If(buildResult.OutputFile, "")),
                    New KeyValuePair(Of String, Object)("ir", If(buildResult.IrFile, ""))
                }))
        Else
            For Each d In buildResult.Diagnostics
                Console.Error.WriteLine(d.ToString())
            Next
        End If
    End Sub

    Private Function EmitCliError(format As String, file As String, code As String, message As String, hint As String) As Integer
        Dim bag As New DiagnosticBag(file)
        Dim pos As New SourcePosition(1, 1, 0)
        Dim span As New SourceSpan(pos, pos)
        bag.AddError(code, span, message, hint)
        If String.Equals(format, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(bag.ToJson())
        Else
            For Each d In bag.Items
                Console.Error.WriteLine(d.ToString())
            Next
        End If
        Return 1
    End Function

    Private Sub WriteDiagnosticsList(format As String, file As String, diags As IReadOnlyList(Of AxiomDiagnostic), ok As Boolean)
        If String.Equals(format, "json", StringComparison.OrdinalIgnoreCase) Then
            Console.WriteLine(JsonDebug.Envelope(ok, file, diags))
        Else
            For Each d In diags
                Console.Error.WriteLine(d.ToString())
            Next
        End If
    End Sub

    Private Function TryReadSource(file As String, ByRef source As String, ByRef errorMessage As String) As Boolean
        Try
            source = System.IO.File.ReadAllText(file, Encoding.UTF8)
            Return True
        Catch ex As Exception
            source = Nothing
            errorMessage = ex.Message
            Return False
        End Try
    End Function

    Private Function DiagnosticCodesInvalidArg() As String
        Return DiagnosticCodes.InvalidCommandLine
    End Function

End Module
