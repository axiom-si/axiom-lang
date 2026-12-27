Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Collections.Generic
Imports System.Globalization
Imports System.IO
Imports System.Text
Imports Axiom.Demo.NetCdf

Module Program
    Private _checks As Integer
    Private _failures As Integer

    Private Sub Check(name As String, cond As Boolean)
        _checks += 1
        If Not cond Then
            _failures += 1
            Console.WriteLine("FAIL: " & name)
        End If
    End Sub

    Private Sub CheckClose(name As String, actual As Double, expected As Double, eps As Double)
        _checks += 1
        If Double.IsNaN(actual) OrElse Math.Abs(actual - expected) > eps Then
            _failures += 1
            Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "FAIL: {0} actual={1:R} expected={2:R}", name, actual, expected))
        End If
    End Sub

    Private Function ReadCsvRows(path As String) As List(Of String())
        Dim rows As New List(Of String())
        For Each raw In File.ReadAllLines(path)
            If raw.Length = 0 Then Continue For
            rows.Add(raw.Split(","c))
        Next
        Return rows
    End Function

    ' ------------------------------------------------------------------
    ' Independent NetCDF classic writer used to exercise the AXIOM reader
    ' ------------------------------------------------------------------

    Private Class NcVarSpec
        Public Name As String
        Public DimIds As Integer()
        Public NcType As Integer
        Public VSize As Integer
        Public BeginOffset As Integer
        Public Data As Byte()
        Public Record As Boolean
        Public RecordData As Func(Of Integer, Byte())
        Public AttrName As String
        Public AttrValue As String
    End Class

    Private Function BeU16(v As Integer) As Byte()
        Return New Byte() {CByte((v >> 8) And &HFF), CByte(v And &HFF)}
    End Function

    Private Function BeI16(v As Integer) As Byte()
        Return BeU16(v And &HFFFF)
    End Function

    Private Function BeI8(v As Integer) As Byte()
        Return New Byte() {CByte(v And &HFF)}
    End Function

    Private Function BeU32(v As UInteger) As Byte()
        Return New Byte() {CByte((v >> 24) And &HFFUI), CByte((v >> 16) And &HFFUI), CByte((v >> 8) And &HFFUI), CByte(v And &HFFUI)}
    End Function

    Private Function BeI32(v As Integer) As Byte()
        Return BeU32(CUInt(BitConverter.ToUInt32(BitConverter.GetBytes(v), 0)))
    End Function

    Private Function BeI64(v As Long) As Byte()
        Dim raw = BitConverter.GetBytes(v)
        Array.Reverse(raw)
        Return raw
    End Function

    Private Function BeF32(v As Single) As Byte()
        Dim raw = BitConverter.GetBytes(v)
        Array.Reverse(raw)
        Return raw
    End Function

    Private Function BeF64(v As Double) As Byte()
        Dim raw = BitConverter.GetBytes(v)
        Array.Reverse(raw)
        Return raw
    End Function

    Private Function Pad4(data As Byte()) As Byte()
        Dim pad = (4 - (data.Length Mod 4)) Mod 4
        If pad = 0 Then Return data
        Dim r(data.Length + pad - 1) As Byte
        Array.Copy(data, r, data.Length)
        Return r
    End Function

    Private Function ConcatBytes(parts As Byte()()) As Byte()
        Dim ms As New MemoryStream()
        For Each p In parts
            ms.Write(p, 0, p.Length)
        Next
        Return ms.ToArray()
    End Function

    Private Function PadToWidth(data As Byte(), width As Integer) As Byte()
        If data.Length > width Then Throw New Exception("data exceeds width")
        Dim r(width - 1) As Byte
        Array.Copy(data, r, data.Length)
        Return r
    End Function

    Private Function NameBytes(s As String) As Byte()
        Dim raw = Encoding.UTF8.GetBytes(s)
        Return ConcatBytes(New Byte()() {BeU32(CUInt(raw.Length)), Pad4(raw)})
    End Function

    Private Function TypeSize(tp As Integer) As Integer
        Select Case tp
            Case 1, 2 : Return 1
            Case 3 : Return 2
            Case 4, 5 : Return 4
            Case Else : Return 8
        End Select
    End Function

    Private Function AttrBytes(name As String, ncType As Integer, value As Byte()) As Byte()
        Dim ms As New MemoryStream()
        Dim nm = NameBytes(name)
        ms.Write(nm, 0, nm.Length)
        Dim t = BeU32(CUInt(ncType))
        Dim cnt = BeU32(CUInt(value.Length \ TypeSize(ncType)))
        ms.Write(t, 0, 4)
        ms.Write(cnt, 0, 4)
        Dim pv = Pad4(value)
        ms.Write(pv, 0, pv.Length)
        Return ms.ToArray()
    End Function

    Private Sub WriteBytes(ms As MemoryStream, data As Byte())
        ms.Write(data, 0, data.Length)
    End Sub

    Private Sub WritePadded(ms As MemoryStream, data As Byte(), vsize As Integer)
        Dim d As Byte() = If(data Is Nothing, New Byte() {}, data)
        If d.Length > vsize Then Throw New Exception("data exceeds vsize")
        ms.Write(d, 0, d.Length)
        For i As Integer = d.Length To vsize - 1
            ms.WriteByte(0)
        Next
    End Sub

    Private Function BuildHeader(version As Integer, numrecs As Integer,
                                 dims As List(Of KeyValuePair(Of String, Integer)),
                                 vars As List(Of NcVarSpec),
                                 globalAttrs As List(Of Byte()),
                                 zeroBegins As Boolean) As Byte()
        Dim ms As New MemoryStream()
        WriteBytes(ms, Encoding.ASCII.GetBytes("CDF"))
        ms.WriteByte(CByte(version))
        WriteBytes(ms, BeU32(CUInt(numrecs)))
        If dims.Count = 0 Then
            WriteBytes(ms, BeU32(0))
            WriteBytes(ms, BeU32(0))
        Else
            WriteBytes(ms, BeU32(10))
            WriteBytes(ms, BeU32(CUInt(dims.Count)))
            For Each d In dims
                WriteBytes(ms, NameBytes(d.Key))
                WriteBytes(ms, BeU32(CUInt(d.Value)))
            Next
        End If
        If globalAttrs Is Nothing OrElse globalAttrs.Count = 0 Then
            WriteBytes(ms, BeU32(0))
            WriteBytes(ms, BeU32(0))
        Else
            WriteBytes(ms, BeU32(12))
            WriteBytes(ms, BeU32(CUInt(globalAttrs.Count)))
            For Each a In globalAttrs
                WriteBytes(ms, a)
            Next
        End If
        If vars.Count = 0 Then
            WriteBytes(ms, BeU32(0))
            WriteBytes(ms, BeU32(0))
        Else
            WriteBytes(ms, BeU32(11))
            WriteBytes(ms, BeU32(CUInt(vars.Count)))
            For Each v In vars
                WriteBytes(ms, NameBytes(v.Name))
                WriteBytes(ms, BeU32(CUInt(v.DimIds.Length)))
                For Each id In v.DimIds
                    WriteBytes(ms, BeU32(CUInt(id)))
                Next
                If String.IsNullOrEmpty(v.AttrName) Then
                    WriteBytes(ms, BeU32(0))
                    WriteBytes(ms, BeU32(0))
                Else
                    WriteBytes(ms, BeU32(12))
                    WriteBytes(ms, BeU32(1))
                    WriteBytes(ms, AttrBytes(v.AttrName, 2, Encoding.ASCII.GetBytes(v.AttrValue)))
                End If
                WriteBytes(ms, BeU32(CUInt(v.NcType)))
                WriteBytes(ms, BeU32(CUInt(v.VSize)))
                If version = 2 Then
                    WriteBytes(ms, BeI64(If(zeroBegins, 0L, CLng(v.BeginOffset))))
                Else
                    WriteBytes(ms, BeU32(CUInt(If(zeroBegins, 0, v.BeginOffset))))
                End If
            Next
        End If
        Return ms.ToArray()
    End Function

    Private Function BuildNetCdf(version As Integer, numrecs As Integer,
                                 dims As List(Of KeyValuePair(Of String, Integer)),
                                 vars As List(Of NcVarSpec),
                                 globalAttrs As List(Of Byte())) As Byte()
        Dim placeholder = BuildHeader(version, numrecs, dims, vars, globalAttrs, True)
        Dim off As Integer = placeholder.Length
        For Each v In vars
            If Not v.Record Then
                v.BeginOffset = off
                off += v.VSize
            End If
        Next
        For Each v In vars
            If v.Record Then
                v.BeginOffset = off
                off += v.VSize
            End If
        Next
        Dim hdr = BuildHeader(version, numrecs, dims, vars, globalAttrs, False)
        If hdr.Length <> placeholder.Length Then Throw New Exception("header size mismatch")
        Dim ms As New MemoryStream()
        WriteBytes(ms, hdr)
        For Each v In vars
            If Not v.Record Then WritePadded(ms, v.Data, v.VSize)
        Next
        Dim hasRecord = False
        For Each v In vars
            If v.Record Then hasRecord = True
        Next
        If hasRecord Then
            For r As Integer = 0 To numrecs - 1
                For Each v In vars
                    If v.Record Then WritePadded(ms, v.RecordData(r), v.VSize)
                Next
            Next
        End If
        Return ms.ToArray()
    End Function

    Private Function BuildExternalFixed() As Byte()
        Dim dims As New List(Of KeyValuePair(Of String, Integer))()
        dims.Add(New KeyValuePair(Of String, Integer)("row", 3))
        dims.Add(New KeyValuePair(Of String, Integer)("strlen", 5))
        dims.Add(New KeyValuePair(Of String, Integer)("k", 2))
        Dim gattrs As New List(Of Byte())()
        gattrs.Add(AttrBytes("title", 2, Encoding.ASCII.GetBytes("ext")))
        Dim vars As New List(Of NcVarSpec)()

        Dim vx As New NcVarSpec()
        vx.Name = "x" : vx.DimIds = New Integer() {0} : vx.NcType = 4 : vx.VSize = 12
        vx.AttrName = "units" : vx.AttrValue = "m"
        vx.Data = ConcatBytes(New Byte()() {BeI32(10), BeI32(-20), BeI32(30)})
        vars.Add(vx)

        Dim vy As New NcVarSpec()
        vy.Name = "y" : vy.DimIds = New Integer() {0} : vy.NcType = 3 : vy.VSize = 8
        vy.Data = ConcatBytes(New Byte()() {BeI16(-5), BeI16(6), BeI16(7)})
        vars.Add(vy)

        Dim vz As New NcVarSpec()
        vz.Name = "z" : vz.DimIds = New Integer() {0} : vz.NcType = 5 : vz.VSize = 12
        vz.Data = ConcatBytes(New Byte()() {BeF32(1.5F), BeF32(2.25F), BeF32(-0.5F)})
        vars.Add(vz)

        Dim vw As New NcVarSpec()
        vw.Name = "w" : vw.DimIds = New Integer() {0} : vw.NcType = 6 : vw.VSize = 24
        vw.Data = ConcatBytes(New Byte()() {BeF64(0.1), BeF64(2.5), BeF64(3.75)})
        vars.Add(vw)

        Dim vb As New NcVarSpec()
        vb.Name = "b" : vb.DimIds = New Integer() {0} : vb.NcType = 1 : vb.VSize = 4
        vb.Data = ConcatBytes(New Byte()() {BeI8(-1), BeI8(2), BeI8(127)})
        vars.Add(vb)

        Dim vname As New NcVarSpec()
        vname.Name = "name" : vname.DimIds = New Integer() {0, 1} : vname.NcType = 2 : vname.VSize = 16
        vname.Data = Encoding.ASCII.GetBytes("abc  de   fghi ")
        vars.Add(vname)

        Dim vmat As New NcVarSpec()
        vmat.Name = "mat" : vmat.DimIds = New Integer() {0, 2} : vmat.NcType = 6 : vmat.VSize = 48
        vmat.Data = ConcatBytes(New Byte()() {BeF64(1.0), BeF64(2.0), BeF64(3.0), BeF64(4.0), BeF64(5.0), BeF64(6.0)})
        vars.Add(vmat)

        Return BuildNetCdf(1, 0, dims, vars, gattrs)
    End Function

    Private Function BuildExternalRecord() As Byte()
        Dim dims As New List(Of KeyValuePair(Of String, Integer))()
        dims.Add(New KeyValuePair(Of String, Integer)("time", 0))
        dims.Add(New KeyValuePair(Of String, Integer)("strlen", 3))
        dims.Add(New KeyValuePair(Of String, Integer)("k", 2))
        Dim aVals As Integer() = New Integer() {1, 2, 3, 4}
        Dim bVals(3, 1) As Double
        bVals(0, 0) = 1.0 : bVals(0, 1) = 2.0
        bVals(1, 0) = 3.0 : bVals(1, 1) = 4.0
        bVals(2, 0) = 5.0 : bVals(2, 1) = 6.0
        bVals(3, 0) = 7.0 : bVals(3, 1) = 8.0
        Dim labels As String() = New String() {"x", "yy", "zzz", "w"}

        Dim vars As New List(Of NcVarSpec)()
        Dim va As New NcVarSpec()
        va.Name = "a" : va.DimIds = New Integer() {0} : va.NcType = 4 : va.VSize = 4 : va.Record = True
        va.RecordData = Function(r As Integer) BeI32(aVals(r))
        vars.Add(va)

        Dim vb As New NcVarSpec()
        vb.Name = "b" : vb.DimIds = New Integer() {0, 2} : vb.NcType = 6 : vb.VSize = 16 : vb.Record = True
        vb.RecordData = Function(r As Integer) ConcatBytes(New Byte()() {BeF64(bVals(r, 0)), BeF64(bVals(r, 1))})
        vars.Add(vb)

        Dim vl As New NcVarSpec()
        vl.Name = "label" : vl.DimIds = New Integer() {0, 1} : vl.NcType = 2 : vl.VSize = 4 : vl.Record = True
        vl.RecordData = Function(r As Integer) PadToWidth(Encoding.ASCII.GetBytes(labels(r)), 3)
        vars.Add(vl)

        Return BuildNetCdf(1, 4, dims, vars, New List(Of Byte())())
    End Function

    Private Function BuildExternalV2() As Byte()
        Dim dims As New List(Of KeyValuePair(Of String, Integer))()
        dims.Add(New KeyValuePair(Of String, Integer)("row", 2))
        Dim vars As New List(Of NcVarSpec)()
        Dim vv As New NcVarSpec()
        vv.Name = "v" : vv.DimIds = New Integer() {0} : vv.NcType = 6 : vv.VSize = 16
        vv.Data = ConcatBytes(New Byte()() {BeF64(1.25), BeF64(2.5)})
        vars.Add(vv)
        Return BuildNetCdf(2, 0, dims, vars, New List(Of Byte())())
    End Function

    ' ------------------------------------------------------------------
    ' Independent NetCDF classic reader used to validate AXIOM's writer
    ' ------------------------------------------------------------------

    Private Class ByteCursor
        Public Data As Byte()
        Public Pos As Integer

        Public Sub New(data As Byte())
            Me.Data = data
            Me.Pos = 0
        End Sub

        Public Function U8() As Integer
            Dim v = CInt(Data(Pos))
            Pos += 1
            Return v
        End Function

        Public Function U32() As UInteger
            Dim v As UInteger = (CUInt(Data(Pos)) << 24) Or (CUInt(Data(Pos + 1)) << 16) Or (CUInt(Data(Pos + 2)) << 8) Or CUInt(Data(Pos + 3))
            Pos += 4
            Return v
        End Function

        Public Function StrName() As String
            Dim n = CInt(U32())
            Dim s = Encoding.UTF8.GetString(Data, Pos, n)
            Pos += n
            Pos += (4 - (n Mod 4)) Mod 4
            Return s
        End Function

        Public Sub SkipAttrs()
            Dim tag = U32()
            Dim n = CInt(U32())
            If tag = 0UI Then Return
            If tag <> 12UI Then Throw New Exception("invalid attribute list tag")
            For i As Integer = 0 To n - 1
                StrName()
                Dim tp = CInt(U32())
                Dim ne = CInt(U32())
                Dim nb = ne * TypeSize(tp)
                Pos += nb
                Pos += (4 - (nb Mod 4)) Mod 4
            Next
        End Sub
    End Class

    Private Function ReadBeDouble(data As Byte(), offset As Integer) As Double
        Dim r(7) As Byte
        For i As Integer = 0 To 7
            r(i) = data(offset + 7 - i)
        Next
        Return BitConverter.ToDouble(r, 0)
    End Function

    Private Function ReadFixedChars(data As Byte(), offset As Integer, width As Integer) As String
        Dim n = width
        While n > 0 AndAlso data(offset + n - 1) = 0
            n -= 1
        End While
        Return Encoding.UTF8.GetString(data, offset, n)
    End Function

    Private Sub ValidateIrisNetCdf(path As String, csvRows As List(Of String()))
        Dim data = File.ReadAllBytes(path)
        Dim cur As New ByteCursor(data)
        Check("NC magic CDF", cur.U8() = 67 AndAlso cur.U8() = 68 AndAlso cur.U8() = 70)
        Check("NC version 1", cur.U8() = 1)
        Check("NC numrecs 0", cur.U32() = 0UI)
        Check("NC dim tag 10", cur.U32() = 10UI)
        Dim dimCount = CInt(cur.U32())
        Check("NC dim count 2", dimCount = 2)
        Dim dimNames As New List(Of String)()
        Dim dimLens As New List(Of Integer)()
        For i As Integer = 0 To dimCount - 1
            dimNames.Add(cur.StrName())
            dimLens.Add(CInt(cur.U32()))
        Next
        Check("NC dim row=150", dimNames(0) = "row" AndAlso dimLens(0) = 150)
        Check("NC dim strlen=15", dimNames(1) = "strlen" AndAlso dimLens(1) = 15)
        Check("NC global attrs absent", cur.U32() = 0UI AndAlso cur.U32() = 0UI)
        Check("NC var tag 11", cur.U32() = 11UI)
        Dim varCount = CInt(cur.U32())
        Check("NC var count 6", varCount = 6)
        Dim names As New List(Of String)()
        Dim types As New List(Of Integer)()
        Dim vsizes As New List(Of Integer)()
        Dim begins As New List(Of Integer)()
        Dim dimsOfVar As New List(Of Integer())
        For i As Integer = 0 To varCount - 1
            names.Add(cur.StrName())
            Dim nd = CInt(cur.U32())
            Dim ids(nd - 1) As Integer
            For k As Integer = 0 To nd - 1
                ids(k) = CInt(cur.U32())
            Next
            dimsOfVar.Add(ids)
            cur.SkipAttrs()
            types.Add(CInt(cur.U32()))
            vsizes.Add(CInt(cur.U32()))
            begins.Add(CInt(cur.U32()))
        Next
        Check("NC header size 284", cur.Pos = 284)
        Check("NC var names", names(0) = "" AndAlso names(1) = "D1" AndAlso names(2) = "D2" AndAlso names(3) = "D3" AndAlso names(4) = "D4" AndAlso names(5) = "class")
        Check("NC var types", types(0) = 2 AndAlso types(1) = 6 AndAlso types(2) = 6 AndAlso types(3) = 6 AndAlso types(4) = 6 AndAlso types(5) = 2)
        Check("NC var0 dims [0,1]", dimsOfVar(0).Length = 2 AndAlso dimsOfVar(0)(0) = 0 AndAlso dimsOfVar(0)(1) = 1)
        For i As Integer = 1 To 4
            Check("NC var D" & i.ToString() & " dims [0]", dimsOfVar(i).Length = 1 AndAlso dimsOfVar(i)(0) = 0)
            Check("NC var D" & i.ToString() & " vsize 1200", vsizes(i) = 1200)
        Next
        Check("NC var class dims [0,1]", dimsOfVar(5).Length = 2 AndAlso dimsOfVar(5)(0) = 0 AndAlso dimsOfVar(5)(1) = 1)
        Check("NC char vsize 2252", vsizes(0) = 2252 AndAlso vsizes(5) = 2252)
        Check("NC file size 9588", data.Length = 9588)
        Dim aligned = True
        Dim within = True
        For i As Integer = 0 To varCount - 1
            If begins(i) Mod 4 <> 0 Then aligned = False
            If begins(i) + vsizes(i) > data.Length Then within = False
        Next
        Check("NC begins 4-byte aligned", aligned)
        Check("NC data within file", within)
        Dim numOk = True
        Dim charOk = True
        For r As Integer = 0 To 149
            For c As Integer = 1 To 4
                Dim v = ReadBeDouble(data, begins(c) + r * 8)
                Dim exp = Double.Parse(csvRows(r + 1)(c), CultureInfo.InvariantCulture)
                If Math.Abs(v - exp) > 1.0E-12 Then numOk = False
            Next
            Dim lbl = ReadFixedChars(data, begins(0) + r * 15, 15)
            If lbl <> csvRows(r + 1)(0) Then charOk = False
            Dim cls = ReadFixedChars(data, begins(5) + r * 15, 15)
            If cls <> csvRows(r + 1)(5) Then charOk = False
        Next
        Check("NC numeric data matches CSV", numOk)
        Check("NC char data matches CSV", charOk)
    End Sub

    Private Function ComputePurity(labels As Double(), csvRows As List(Of String())) As Double
        Dim counts(2, 2) As Integer
        For i As Integer = 0 To labels.Length - 1
            Dim k = CInt(labels(i))
            Dim cls = 2
            If csvRows(i + 1)(5) = "Iris-setosa" Then
                cls = 0
            ElseIf csvRows(i + 1)(5) = "Iris-versicolor" Then
                cls = 1
            End If
            counts(k, cls) += 1
        Next
        Dim correct = 0
        For k As Integer = 0 To 2
            Dim best = 0
            For c As Integer = 0 To 2
                If counts(k, c) > best Then best = counts(k, c)
            Next
            correct += best
        Next
        Return CDbl(correct) / CDbl(labels.Length)
    End Function

    Sub Main(args As String())
        Dim csvPath As String = Path.Combine(AppContext.BaseDirectory, "bezdekIris.csv")
        If args.Length > 0 AndAlso Not String.IsNullOrWhiteSpace(args(0)) Then
            csvPath = args(0)
        End If
        If Not File.Exists(csvPath) Then
            Console.Error.WriteLine("Dataset not found: " & csvPath)
            Environment.Exit(2)
        End If
        Dim workDir = Path.Combine(Path.GetTempPath(), "axiom_netcdf_demo_" & System.Diagnostics.Process.GetCurrentProcess().Id.ToString())
        Directory.CreateDirectory(workDir)
        Try
            Console.WriteLine("AXIOM NetCDF BCL demo (NetCDF classic DataFrame read/write on Iris via NetCdfDemo API)")
            Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))
            Dim csvRows = ReadCsvRows(csvPath)
            Check("CSV has 151 rows", csvRows.Count = 151)

            ' 1. AXIOM-side self check on synthetic DataFrame round trip.
            Dim selfNc = Path.Combine(workDir, "selfcheck.nc")
            Check("NetCDF selfcheck", NetCdfDemoInterop.nc_demo_selfcheck(selfNc))
            Check("selfcheck file exists", File.Exists(selfNc))
            Dim selfBytes = File.ReadAllBytes(selfNc)
            Check("selfcheck magic CDF 1", selfBytes.Length >= 4 AndAlso selfBytes(0) = 67 AndAlso selfBytes(1) = 68 AndAlso selfBytes(2) = 70 AndAlso selfBytes(3) = 1)
            Check("selfcheck empty frame file exists", File.Exists(selfNc & ".empty.nc"))

            ' 2. Write Iris DataFrame to NetCDF and read metadata/cells back.
            Dim irisNc = Path.Combine(workDir, "iris.nc")
            Dim written = NetCdfDemoInterop.nc_demo_write_csv(csvPath, irisNc)
            Check("write_csv returns 150", written = 150L)
            Check("iris netcdf exists", File.Exists(irisNc))
            Check("is_netcdf true", NetCdfDemoInterop.nc_demo_is_netcdf(irisNc))
            Check("is_netcdf false for csv", Not NetCdfDemoInterop.nc_demo_is_netcdf(csvPath))

            Dim info(6) As Double
            Dim infoRet = NetCdfDemoInterop.nc_demo_read_info(irisNc, info)
            Check("read_info returns 150", infoRet = 150L)
            CheckClose("info nrow", info(0), 150.0, 0.0)
            CheckClose("info ncol", info(1), 6.0, 0.0)
            CheckClose("info version", info(2), 1.0, 0.0)
            CheckClose("info nvars", info(3), 6.0, 0.0)
            CheckClose("info ndims", info(4), 2.0, 0.0)
            CheckClose("info is_netcdf", info(5), 1.0, 0.0)
            CheckClose("info first dim", info(6), 150.0, 0.0)
            Check("colnames", NetCdfDemoInterop.nc_demo_colnames(irisNc) = "|D1|D2|D3|D4|class")
            Check("var_names", NetCdfDemoInterop.nc_demo_var_names(irisNc) = "|D1|D2|D3|D4|class")
            Check("dim_names", NetCdfDemoInterop.nc_demo_dim_names(irisNc) = "row|strlen")
            Check("dim_len row", NetCdfDemoInterop.nc_demo_dim_len(irisNc, "row") = 150L)
            Check("dim_len strlen", NetCdfDemoInterop.nc_demo_dim_len(irisNc, "strlen") = 15L)
            Check("version 1", NetCdfDemoInterop.nc_demo_version(irisNc) = 1L)
            Check("cell 0,0", NetCdfDemoInterop.nc_demo_cell(irisNc, 0L, 0L) = "Iris-setosa")
            Check("cell 0,1", NetCdfDemoInterop.nc_demo_cell(irisNc, 0L, 1L) = "5.1")
            Check("cell 0,5", NetCdfDemoInterop.nc_demo_cell(irisNc, 0L, 5L) = "Iris-setosa")
            Check("cell 1,1", NetCdfDemoInterop.nc_demo_cell(irisNc, 1L, 1L) = "4.9")
            Check("cell 1,2 normalized 3.0", NetCdfDemoInterop.nc_demo_cell(irisNc, 1L, 2L) = "3.0")
            Check("cell 149,4", NetCdfDemoInterop.nc_demo_cell(irisNc, 149L, 4L) = "1.8")
            Check("cell 149,5", NetCdfDemoInterop.nc_demo_cell(irisNc, 149L, 5L) = "Iris-virginica")

            Dim d1(149) As Double
            Dim cnt1 = NetCdfDemoInterop.nc_demo_col_f64(irisNc, "D1", d1)
            Check("col_f64 D1 count 150", cnt1 = 150L)
            CheckClose("D1[0]=5.1", d1(0), 5.1, 1.0E-12)
            CheckClose("D1[1]=4.9", d1(1), 4.9, 1.0E-12)
            CheckClose("D1[149]=5.9", d1(149), 5.9, 1.0E-12)
            Dim d3(149) As Double
            Dim cnt3 = NetCdfDemoInterop.nc_demo_var_f64(irisNc, "D3", d3)
            Check("var_f64 D3 count 150", cnt3 = 150L)
            Dim d3Ok = True
            For i As Integer = 0 To 149
                Dim exp = Double.Parse(csvRows(i + 1)(3), CultureInfo.InvariantCulture)
                If Math.Abs(d3(i) - exp) > 1.0E-12 Then d3Ok = False
            Next
            Check("var_f64 D3 matches CSV", d3Ok)

            ' 3. Independent VB parser validates the generated classic file.
            ValidateIrisNetCdf(irisNc, csvRows)

            ' 4. External fixed-dimension CDF-1 file (all numeric types + attrs + 2D matrix).
            Dim ext1 = Path.Combine(workDir, "external1.nc")
            File.WriteAllBytes(ext1, BuildExternalFixed())
            Dim e1Info(6) As Double
            Dim e1Ret = NetCdfDemoInterop.nc_demo_read_info(ext1, e1Info)
            Check("ext1 nrow 3", e1Ret = 3L)
            CheckClose("ext1 ncol 8", e1Info(1), 8.0, 0.0)
            CheckClose("ext1 version 1", e1Info(2), 1.0, 0.0)
            CheckClose("ext1 nvars 7", e1Info(3), 7.0, 0.0)
            CheckClose("ext1 ndims 3", e1Info(4), 3.0, 0.0)
            CheckClose("ext1 first dim 3", e1Info(6), 3.0, 0.0)
            Check("ext1 colnames", NetCdfDemoInterop.nc_demo_colnames(ext1) = "x|y|z|w|b|name|mat_0|mat_1")
            Check("ext1 var_names", NetCdfDemoInterop.nc_demo_var_names(ext1) = "x|y|z|w|b|name|mat")
            Check("ext1 dim_names", NetCdfDemoInterop.nc_demo_dim_names(ext1) = "row|strlen|k")
            Check("ext1 dim_len strlen 5", NetCdfDemoInterop.nc_demo_dim_len(ext1, "strlen") = 5L)
            Check("ext1 cell x0", NetCdfDemoInterop.nc_demo_cell(ext1, 0L, 0L) = "10")
            Check("ext1 cell x1", NetCdfDemoInterop.nc_demo_cell(ext1, 1L, 0L) = "-20")
            Check("ext1 cell x2", NetCdfDemoInterop.nc_demo_cell(ext1, 2L, 0L) = "30")
            Check("ext1 cell y0", NetCdfDemoInterop.nc_demo_cell(ext1, 0L, 1L) = "-5")
            Check("ext1 cell y2", NetCdfDemoInterop.nc_demo_cell(ext1, 2L, 1L) = "7")
            Check("ext1 cell z0", NetCdfDemoInterop.nc_demo_cell(ext1, 0L, 2L) = "1.5")
            Check("ext1 cell z2", NetCdfDemoInterop.nc_demo_cell(ext1, 2L, 2L) = "-0.5")
            Check("ext1 cell w0", NetCdfDemoInterop.nc_demo_cell(ext1, 0L, 3L) = "0.1")
            Check("ext1 cell w2", NetCdfDemoInterop.nc_demo_cell(ext1, 2L, 3L) = "3.75")
            Check("ext1 cell b0", NetCdfDemoInterop.nc_demo_cell(ext1, 0L, 4L) = "-1")
            Check("ext1 cell b2", NetCdfDemoInterop.nc_demo_cell(ext1, 2L, 4L) = "127")
            Check("ext1 cell name0", NetCdfDemoInterop.nc_demo_cell(ext1, 0L, 5L) = "abc")
            Check("ext1 cell name1", NetCdfDemoInterop.nc_demo_cell(ext1, 1L, 5L) = "de")
            Check("ext1 cell name2", NetCdfDemoInterop.nc_demo_cell(ext1, 2L, 5L) = "fghi")
            Check("ext1 cell mat_0", NetCdfDemoInterop.nc_demo_cell(ext1, 0L, 6L) = "1.0")
            Check("ext1 cell mat_1", NetCdfDemoInterop.nc_demo_cell(ext1, 2L, 7L) = "6.0")
            Dim xv(2) As Double
            Check("ext1 var_f64 x count 3", NetCdfDemoInterop.nc_demo_var_f64(ext1, "x", xv) = 3L)
            CheckClose("ext1 x[0]", xv(0), 10.0, 0.0)
            CheckClose("ext1 x[1]", xv(1), -20.0, 0.0)
            CheckClose("ext1 x[2]", xv(2), 30.0, 0.0)
            Dim wv(2) As Double
            Check("ext1 var_f64 w count 3", NetCdfDemoInterop.nc_demo_var_f64(ext1, "w", wv) = 3L)
            CheckClose("ext1 w[0]", wv(0), 0.1, 1.0E-15)
            CheckClose("ext1 w[1]", wv(1), 2.5, 0.0)
            CheckClose("ext1 w[2]", wv(2), 3.75, 0.0)
            Dim mv(5) As Double
            Check("ext1 var_f64 mat count 6", NetCdfDemoInterop.nc_demo_var_f64(ext1, "mat", mv) = 6L)
            For i As Integer = 0 To 5
                CheckClose("ext1 mat[" & i.ToString() & "]", mv(i), CDbl(i + 1), 0.0)
            Next
            Dim m1(2) As Double
            Check("ext1 col mat_1 count 3", NetCdfDemoInterop.nc_demo_col_f64(ext1, "mat_1", m1) = 3L)
            CheckClose("ext1 mat_1[0]", m1(0), 2.0, 0.0)
            CheckClose("ext1 mat_1[1]", m1(1), 4.0, 0.0)
            CheckClose("ext1 mat_1[2]", m1(2), 6.0, 0.0)

            ' 5. External record-variable CDF-1 file (unlimited dim, interleaved records).
            Dim extRec = Path.Combine(workDir, "external_rec.nc")
            File.WriteAllBytes(extRec, BuildExternalRecord())
            Dim rInfo(6) As Double
            Dim rRet = NetCdfDemoInterop.nc_demo_read_info(extRec, rInfo)
            Check("rec nrow 4", rRet = 4L)
            CheckClose("rec ncol 4", rInfo(1), 4.0, 0.0)
            CheckClose("rec version 1", rInfo(2), 1.0, 0.0)
            CheckClose("rec nvars 3", rInfo(3), 3.0, 0.0)
            CheckClose("rec ndims 3", rInfo(4), 3.0, 0.0)
            CheckClose("rec first dim 4", rInfo(6), 4.0, 0.0)
            Check("rec colnames", NetCdfDemoInterop.nc_demo_colnames(extRec) = "a|b_0|b_1|label")
            Check("rec row0", NetCdfDemoInterop.nc_demo_cell(extRec, 0L, 0L) = "1" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 0L, 1L) = "1.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 0L, 2L) = "2.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 0L, 3L) = "x")
            Check("rec row1", NetCdfDemoInterop.nc_demo_cell(extRec, 1L, 0L) = "2" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 1L, 1L) = "3.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 1L, 2L) = "4.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 1L, 3L) = "yy")
            Check("rec row2", NetCdfDemoInterop.nc_demo_cell(extRec, 2L, 0L) = "3" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 2L, 1L) = "5.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 2L, 2L) = "6.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 2L, 3L) = "zzz")
            Check("rec row3", NetCdfDemoInterop.nc_demo_cell(extRec, 3L, 0L) = "4" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 3L, 1L) = "7.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 3L, 2L) = "8.0" AndAlso NetCdfDemoInterop.nc_demo_cell(extRec, 3L, 3L) = "w")
            Dim bv(7) As Double
            Check("rec var b count 8", NetCdfDemoInterop.nc_demo_var_f64(extRec, "b", bv) = 8L)
            Dim bOk = True
            For i As Integer = 0 To 7
                If Math.Abs(bv(i) - CDbl(i + 1)) > 1.0E-12 Then bOk = False
            Next
            Check("rec var b values 1..8", bOk)
            Dim av(3) As Double
            Check("rec var a count 4", NetCdfDemoInterop.nc_demo_var_f64(extRec, "a", av) = 4L)
            Check("rec var a values 1..4", av(0) = 1.0 AndAlso av(1) = 2.0 AndAlso av(2) = 3.0 AndAlso av(3) = 4.0)

            ' 6. External CDF-2 (64-bit offset) file.
            Dim ext2 = Path.Combine(workDir, "external2.nc")
            File.WriteAllBytes(ext2, BuildExternalV2())
            Check("v2 version 2", NetCdfDemoInterop.nc_demo_version(ext2) = 2L)
            Check("v2 colnames", NetCdfDemoInterop.nc_demo_colnames(ext2) = "v")
            Dim vv(1) As Double
            Check("v2 var v count 2", NetCdfDemoInterop.nc_demo_var_f64(ext2, "v", vv) = 2L)
            CheckClose("v2 v[0]", vv(0), 1.25, 0.0)
            CheckClose("v2 v[1]", vv(1), 2.5, 0.0)

            ' 7. BCL algorithms fed from the NetCDF-loaded DataFrame.
            Dim stNc(2) As Double
            Dim stCsv(2) As Double
            Check("stats nc call", NetCdfDemoInterop.nc_demo_stats_ttest(irisNc, 1L, 5L, "Iris-setosa", "Iris-versicolor", True, stNc))
            Check("stats csv call", NetCdfDemoInterop.nc_demo_stats_csv_ttest(csvPath, 1L, 5L, "Iris-setosa", "Iris-versicolor", True, stCsv))
            For i As Integer = 0 To 2
                CheckClose("stats nc==csv [" & i.ToString() & "]", stNc(i), stCsv(i), 1.0E-12)
            Next
            CheckClose("stats df = 98", stNc(2), 98.0, 1.0E-9)
            Check("stats p in (0,1)", stNc(1) > 0.0 AndAlso stNc(1) < 1.0)
            Dim wNc(2) As Double
            Dim wCsv(2) As Double
            Check("welch nc call", NetCdfDemoInterop.nc_demo_stats_ttest(irisNc, 1L, 5L, "Iris-setosa", "Iris-versicolor", False, wNc))
            Check("welch csv call", NetCdfDemoInterop.nc_demo_stats_csv_ttest(csvPath, 1L, 5L, "Iris-setosa", "Iris-versicolor", False, wCsv))
            For i As Integer = 0 To 2
                CheckClose("welch nc==csv [" & i.ToString() & "]", wNc(i), wCsv(i), 1.0E-12)
            Next

            Dim labelsNc(149) As Double
            Dim labelsCsv(149) As Double
            Dim centNc(11) As Double
            Dim centCsv(11) As Double
            Dim kStatsNc(3) As Double
            Dim kStatsCsv(3) As Double
            Dim kmNc = NetCdfDemoInterop.nc_demo_kmeans(irisNc, 3L, 100L, 42L, labelsNc, centNc, kStatsNc)
            Dim kmCsv = NetCdfDemoInterop.nc_demo_kmeans_csv(csvPath, 3L, 100L, 42L, labelsCsv, centCsv, kStatsCsv)
            Check("kmeans nc returns 150", kmNc = 150L)
            Check("kmeans csv returns 150", kmCsv = 150L)
            Dim labelsEqual = True
            Dim labelsRange = True
            For i As Integer = 0 To 149
                If labelsNc(i) <> labelsCsv(i) Then labelsEqual = False
                If labelsNc(i) < 0.0 OrElse labelsNc(i) > 2.0 Then labelsRange = False
            Next
            Check("kmeans labels identical nc vs csv", labelsEqual)
            Check("kmeans labels in [0,2]", labelsRange)
            Dim centEqual = True
            For i As Integer = 0 To 11
                If Math.Abs(centNc(i) - centCsv(i)) > 1.0E-12 Then centEqual = False
            Next
            Check("kmeans centroids identical nc vs csv", centEqual)
            CheckClose("kmeans inertia identical", kStatsNc(0), kStatsCsv(0), 1.0E-12)
            CheckClose("kmeans n=150", kStatsNc(2), 150.0, 0.0)
            CheckClose("kmeans d=4", kStatsNc(3), 4.0, 0.0)
            Dim purity = ComputePurity(labelsNc, csvRows)
            Check("kmeans purity >= 0.85", purity >= 0.85)
            Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "NetCDF: nrow={0}, ncol={1}, t={2:R}, p={3:R}, kmeans_inertia={4:R}, purity={5:R}", info(0), info(1), stNc(0), stNc(1), kStatsNc(0), purity))
        Finally
            Try
                If Directory.Exists(workDir) Then Directory.Delete(workDir, True)
            Catch
            End Try
        End Try
        Console.WriteLine()
        Console.WriteLine("NetCdf BCL demo checks: " & _checks & ", failures: " & _failures)
        If _failures > 0 Then Environment.Exit(1)
    End Sub
End Module
