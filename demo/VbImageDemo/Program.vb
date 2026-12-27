Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Collections.Generic
Imports System.Globalization
Imports System.IO
Imports System.Text
Imports Axiom.Demo.Image

Module Program
    Private _checks As Integer
    Private _failures As Integer
    Private Const W As Integer = 16
    Private Const H As Integer = 12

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

    Private Function PatR(x As Integer, y As Integer) As Integer
        Return (x * 7 + y * 3) Mod 256
    End Function

    Private Function PatG(x As Integer, y As Integer) As Integer
        Return (x * 5 + y * 11) Mod 256
    End Function

    Private Function PatB(x As Integer, y As Integer) As Integer
        Return (x * 13 + y * 17) Mod 256
    End Function

    Private Function GrayValue(x As Integer, y As Integer) As Integer
        Return (x * 11 + y * 7) Mod 256
    End Function

    Private Function PaletteValue(x As Integer, y As Integer, channel As Integer) As Integer
        Dim idx = (x + y) Mod 4
        Select Case idx
            Case 0 : Return If(channel = 0, 255, 0)
            Case 1 : Return If(channel = 1, 255, 0)
            Case 2 : Return If(channel = 2, 255, 0)
            Case Else : Return If(channel < 2, 255, 0)
        End Select
    End Function

    Private Function PatternPixels() As Double()
        Dim p(W * H * 3 - 1) As Double
        For y As Integer = 0 To H - 1
            For x As Integer = 0 To W - 1
                Dim idx = (y * W + x) * 3
                p(idx) = PatR(x, y)
                p(idx + 1) = PatG(x, y)
                p(idx + 2) = PatB(x, y)
            Next
        Next
        Return p
    End Function

    Private Function LoadImage(filePath As String, ByRef meta As Double()) As Double()
        Dim pixels(W * H * 3 - 1) As Double
        meta = New Double(3) {}
        Dim ret = ImageDemoInterop.img_demo_load(filePath, pixels, meta)
        Check("load " & System.IO.Path.GetFileName(filePath) & " returns W*H", ret = CLng(W * H))
        Return pixels
    End Function

    Private Function CheckPatternExact(pixels As Double(), label As String) As Boolean
        For y As Integer = 0 To H - 1
            For x As Integer = 0 To W - 1
                Dim idx = (y * W + x) * 3
                If pixels(idx) <> PatR(x, y) OrElse pixels(idx + 1) <> PatG(x, y) OrElse pixels(idx + 2) <> PatB(x, y) Then
                    Return False
                End If
            Next
        Next
        Return True
    End Function

    Private Function CheckGrayExact(pixels As Double(), label As String) As Boolean
        For y As Integer = 0 To H - 1
            For x As Integer = 0 To W - 1
                Dim idx = (y * W + x) * 3
                Dim g = GrayValue(x, y)
                If pixels(idx) <> g OrElse pixels(idx + 1) <> g OrElse pixels(idx + 2) <> g Then Return False
            Next
        Next
        Return True
    End Function

    Private Function CheckPaletteExact(pixels As Double()) As Boolean
        For y As Integer = 0 To H - 1
            For x As Integer = 0 To W - 1
                Dim idx = (y * W + x) * 3
                For c As Integer = 0 To 2
                    If pixels(idx + c) <> PaletteValue(x, y, c) Then Return False
                Next
            Next
        Next
        Return True
    End Function

    Private Function MaePattern(pixels As Double()) As Double
        Dim s As Double = 0.0
        For y As Integer = 0 To H - 1
            For x As Integer = 0 To W - 1
                Dim idx = (y * W + x) * 3
                s += Math.Abs(pixels(idx) - PatR(x, y))
                s += Math.Abs(pixels(idx + 1) - PatG(x, y))
                s += Math.Abs(pixels(idx + 2) - PatB(x, y))
            Next
        Next
        Return s / CDbl(W * H * 3)
    End Function

    Private Function MaeGray(pixels As Double()) As Double
        Dim s As Double = 0.0
        For y As Integer = 0 To H - 1
            For x As Integer = 0 To W - 1
                Dim idx = (y * W + x) * 3
                Dim g = CDbl(GrayValue(x, y))
                s += Math.Abs(pixels(idx) - g) + Math.Abs(pixels(idx + 1) - g) + Math.Abs(pixels(idx + 2) - g)
            Next
        Next
        Return s / CDbl(W * H * 3)
    End Function

    Private Function ReadU32LE(b As Byte(), off As Integer) As UInteger
        Return CUInt(b(off)) Or (CUInt(b(off + 1)) << 8) Or (CUInt(b(off + 2)) << 16) Or (CUInt(b(off + 3)) << 24)
    End Function

    Private Function ReadI32LE(b As Byte(), off As Integer) As Integer
        Return CInt(b(off)) Or (CInt(b(off + 1)) << 8) Or (CInt(b(off + 2)) << 16) Or (CInt(b(off + 3)) << 24)
    End Function

    Private Function ReadU32BE(b As Byte(), off As Integer) As UInteger
        Return (CUInt(b(off)) << 24) Or (CUInt(b(off + 1)) << 16) Or (CUInt(b(off + 2)) << 8) Or CUInt(b(off + 3))
    End Function

    Private Function Crc32(data As Byte(), start As Integer, count As Integer) As UInteger
        Dim crc As UInteger = &HFFFFFFFFUI
        For i As Integer = 0 To count - 1
            crc = crc Xor CUInt(data(start + i))
            For k As Integer = 0 To 7
                If (crc And 1UI) <> 0UI Then
                    crc = (crc >> 1) Xor &HEDB88320UI
                Else
                    crc = crc >> 1
                End If
            Next
        Next
        Return crc Xor &HFFFFFFFFUI
    End Function

    Private Function Adler32(data As Byte()) As UInteger
        Dim s1 As UInteger = 1UI
        Dim s2 As UInteger = 0UI
        For Each v In data
            s1 = (s1 + CUInt(v)) Mod 65521UI
            s2 = (s2 + s1) Mod 65521UI
        Next
        Return (s2 << 16) Or s1
    End Function

    Private Sub ValidateBmp(path As String, expected As Double())
        Dim b = File.ReadAllBytes(path)
        Check("BMP signature", b.Length > 54 AndAlso b(0) = 66 AndAlso b(1) = 77)
        Check("BMP pixel offset 54", ReadU32LE(b, 10) = 54UI)
        Check("BMP DIB header 40", ReadU32LE(b, 14) = 40UI)
        Check("BMP width", ReadI32LE(b, 18) = W)
        Check("BMP height", ReadI32LE(b, 22) = H)
        Check("BMP bpp 24", (CInt(b(28)) Or (CInt(b(29)) << 8)) = 24)
        Check("BMP compression 0", ReadU32LE(b, 30) = 0UI)
        Dim stride = ((W * 3 + 3) \ 4) * 4
        Check("BMP file size", b.Length = 54 + stride * H)
        Dim ok = True
        For y As Integer = 0 To H - 1
            Dim row = H - 1 - y
            Dim off = 54 + row * stride
            For x As Integer = 0 To W - 1
                Dim idx = (y * W + x) * 3
                If CInt(b(off + x * 3)) <> CInt(expected(idx + 2)) OrElse
                   CInt(b(off + x * 3 + 1)) <> CInt(expected(idx + 1)) OrElse
                   CInt(b(off + x * 3 + 2)) <> CInt(expected(idx)) Then ok = False
            Next
        Next
        Check("BMP BGR bottom-up pixels match pattern", ok)
    End Sub

    Private Sub ValidatePng(path As String, expected As Double())
        Dim b = File.ReadAllBytes(path)
        Dim sig() As Byte = {137, 80, 78, 71, 13, 10, 26, 10}
        Dim sigOk = b.Length > 8
        For i As Integer = 0 To 7
            If b(i) <> sig(i) Then sigOk = False
        Next
        Check("PNG signature", sigOk)
        Dim pos = 8
        Dim idat As New List(Of Byte)()
        Dim sawIhdr = False
        Dim sawIend = False
        Dim crcOk = True
        Dim ihdrOk = False
        While pos + 12 <= b.Length
            Dim clen = CInt(ReadU32BE(b, pos))
            Dim chunkType = Encoding.ASCII.GetString(b, pos + 4, 4)
            Dim stored = ReadU32BE(b, pos + 8 + clen)
            Dim actual = Crc32(b, pos + 4, 4 + clen)
            If stored <> actual Then crcOk = False
            If chunkType = "IHDR" Then
                sawIhdr = True
                Dim w = ReadU32BE(b, pos + 8)
                Dim h = ReadU32BE(b, pos + 12)
                ihdrOk = (w = CUInt(W) AndAlso h = CUInt(H) AndAlso b(pos + 16) = 8 AndAlso b(pos + 17) = 2 AndAlso b(pos + 18) = 0 AndAlso b(pos + 19) = 0 AndAlso b(pos + 20) = 0)
            ElseIf chunkType = "IDAT" Then
                For i As Integer = 0 To clen - 1
                    idat.Add(b(pos + 8 + i))
                Next
            ElseIf chunkType = "IEND" Then
                sawIend = True
            End If
            pos += 12 + clen
        End While
        Check("PNG IHDR fields", sawIhdr AndAlso ihdrOk)
        Check("PNG chunk CRCs valid", crcOk)
        Check("PNG IEND present", sawIend)
        Check("PNG IDAT present", idat.Count > 0)
        If idat.Count > 7 Then
            Dim ia = idat.ToArray()
            Check("PNG zlib header", ia(0) = &H78 AndAlso ia(1) = &H1)
            Dim blen = CInt(ia(3)) Or (CInt(ia(4)) << 8)
            Dim nlen = CInt(ia(5)) Or (CInt(ia(6)) << 8)
            Check("PNG stored block length", blen = H * (1 + W * 3) AndAlso ((blen Xor nlen) And &HFFFF) = &HFFFF)
            If 7 + blen + 4 <= ia.Length Then
                Dim raw(blen - 1) As Byte
                Array.Copy(ia, 7, raw, 0, blen)
                Dim rawOk = True
                For y As Integer = 0 To H - 1
                    If raw(y * (1 + W * 3)) <> 0 Then rawOk = False
                    For x As Integer = 0 To W - 1
                        Dim idx = (y * W + x) * 3
                        Dim ro = y * (1 + W * 3) + 1 + x * 3
                        If CInt(raw(ro)) <> CInt(expected(idx)) OrElse
                           CInt(raw(ro + 1)) <> CInt(expected(idx + 1)) OrElse
                           CInt(raw(ro + 2)) <> CInt(expected(idx + 2)) Then rawOk = False
                    Next
                Next
                Check("PNG raw filter-0 rows match pattern", rawOk)
                Check("PNG Adler32 trailer valid", ReadU32BE(ia, 7 + blen) = Adler32(raw))
            Else
                Check("PNG IDAT length", False)
            End If
        End If
    End Sub

    Private Sub ValidateJpeg(path As String)
        Dim b = File.ReadAllBytes(path)
        Check("JPEG SOI", b.Length > 4 AndAlso b(0) = &HFF AndAlso b(1) = &HD8)
        Check("JPEG EOI", b(b.Length - 2) = &HFF AndAlso b(b.Length - 1) = &HD9)
        Dim pos = 2
        Dim sawSof0 = False
        Dim sawDqt = False
        Dim sawDht = False
        Dim sawSos = False
        Dim dimsOk = False
        While pos + 3 < b.Length
            If b(pos) <> &HFF Then
                pos += 1
                Continue While
            End If
            Dim m = CInt(b(pos + 1))
            If m = &HD9 Then Exit While
            If m = &HD8 OrElse (m >= &HD0 AndAlso m <= &HD7) Then
                pos += 2
                Continue While
            End If
            Dim ln = (CInt(b(pos + 2)) << 8) Or CInt(b(pos + 3))
            If m = &HC0 Then
                sawSof0 = True
                Dim hh = (CInt(b(pos + 5)) << 8) Or CInt(b(pos + 6))
                Dim ww = (CInt(b(pos + 7)) << 8) Or CInt(b(pos + 8))
                dimsOk = (ww = W AndAlso hh = H)
            ElseIf m = &HDB Then
                sawDqt = True
            ElseIf m = &HC4 Then
                sawDht = True
            ElseIf m = &HDA Then
                sawSos = True
                Exit While
            End If
            pos += 2 + ln
        End While
        Check("JPEG markers SOF0/DQT/DHT/SOS", sawSof0 AndAlso sawDqt AndAlso sawDht AndAlso sawSos)
        Check("JPEG SOF0 dimensions", dimsOk)
    End Sub

    Sub Main(args As String())
        Dim fixtureDir = Path.Combine(AppContext.BaseDirectory, "fixtures")
        If args.Length > 0 AndAlso Not String.IsNullOrWhiteSpace(args(0)) Then fixtureDir = args(0)
        If Not Directory.Exists(fixtureDir) Then
            Console.Error.WriteLine("Fixture directory not found: " & fixtureDir)
            Environment.Exit(2)
        End If
        Dim workDir = Path.Combine(Path.GetTempPath(), "axiom_image_demo_" & System.Diagnostics.Process.GetCurrentProcess().Id.ToString())
        Directory.CreateDirectory(workDir)
        Try
            Console.WriteLine("AXIOM Image BCL demo (BMP/PNG/JPEG codecs via ImageDemo API)")
            Console.WriteLine("Fixtures: " & Path.GetFullPath(fixtureDir))

            Check("Image BCL selfcheck", ImageDemoInterop.img_demo_selfcheck(workDir))

            ' 1. Decode external Pillow-generated fixtures (auto format detection).
            Dim meta As Double() = New Double(3) {}
            Dim pixels As Double()

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_rgb.png"), meta)
            Check("RGB PNG meta", meta(0) = W AndAlso meta(1) = H AndAlso meta(2) = 2.0 AndAlso meta(3) = W * H * 3)
            Check("RGB PNG exact pixels", CheckPatternExact(pixels, "rgb"))

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_rgba.png"), meta)
            Check("RGBA PNG meta format png", meta(2) = 2.0)
            Check("RGBA PNG drops alpha exact RGB", CheckPatternExact(pixels, "rgba"))

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_gray.png"), meta)
            Check("Gray PNG exact pixels", CheckGrayExact(pixels, "gray"))

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_palette.png"), meta)
            Check("Palette PNG exact pixels", CheckPaletteExact(pixels))

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern.bmp"), meta)
            Check("RGB BMP meta", meta(2) = 1.0 AndAlso meta(0) = W AndAlso meta(1) = H)
            Check("RGB BMP exact pixels", CheckPatternExact(pixels, "bmp"))

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_palette.bmp"), meta)
            Check("Palette BMP exact pixels", CheckPaletteExact(pixels))

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_gray.jpg"), meta)
            Check("Gray JPEG meta", meta(2) = 3.0)
            Check("Gray JPEG MAE < 6", MaeGray(pixels) < 6.0)

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_q95.jpg"), meta)
            Check("JPEG q95 4:4:4 MAE < 8", MaePattern(pixels) < 8.0)

            pixels = LoadImage(Path.Combine(fixtureDir, "pattern_420.jpg"), meta)
            Check("JPEG 4:2:0 MAE < 12", MaePattern(pixels) < 12.0)

            ' 2. Explicit load_format matches auto load.
            Dim fmtPixels(W * H * 3 - 1) As Double
            Dim fmtMeta(3) As Double
            Check("load_format PNG returns W*H", ImageDemoInterop.img_demo_load_format(Path.Combine(fixtureDir, "pattern_rgb.png"), 2L, fmtPixels, fmtMeta) = CLng(W * H))
            Check("load_format PNG matches pattern", CheckPatternExact(fmtPixels, "fmt"))
            Check("load_format meta format", fmtMeta(2) = 2.0)

            ' 3. Write images from AXIOM and validate structure + round trip.
            Dim pattern = PatternPixels()
            Dim bmpOut = Path.Combine(workDir, "axiom_pattern.bmp")
            Dim pngOut = Path.Combine(workDir, "axiom_pattern.png")
            Dim jpgOut = Path.Combine(workDir, "axiom_pattern.jpg")
            Check("save_format BMP returns pixel count", ImageDemoInterop.img_demo_save_format(bmpOut, 1L, pattern, W, H, 90L) = CLng(W * H * 3))
            Check("save_format PNG returns pixel count", ImageDemoInterop.img_demo_save_format(pngOut, 2L, pattern, W, H, 90L) = CLng(W * H * 3))
            Check("save_format JPEG returns pixel count", ImageDemoInterop.img_demo_save_format(jpgOut, 3L, pattern, W, H, 95L) = CLng(W * H * 3))
            ValidateBmp(bmpOut, pattern)
            ValidatePng(pngOut, pattern)
            ValidateJpeg(jpgOut)

            Dim loaded As Double()
            Dim lmeta As Double() = New Double(3) {}
            loaded = LoadImage(bmpOut, lmeta)
            Check("written BMP reload exact", CheckPatternExact(loaded, "bmp"))
            loaded = LoadImage(pngOut, lmeta)
            Check("written PNG reload exact", CheckPatternExact(loaded, "png"))
            loaded = LoadImage(jpgOut, lmeta)
            Check("written JPEG reload MAE < 8", MaePattern(loaded) < 8.0)

            ' 4. Auto save by extension and format conversion.
            Dim autoPng = Path.Combine(workDir, "auto.png")
            Check("auto save png returns pixel count", ImageDemoInterop.img_demo_save(autoPng, pattern, W, H) = CLng(W * H * 3))
            Dim convBmp = Path.Combine(workDir, "converted.bmp")
            Check("convert png->bmp", ImageDemoInterop.img_demo_convert(autoPng, convBmp))
            loaded = LoadImage(convBmp, lmeta)
            Check("converted bmp exact", CheckPatternExact(loaded, "conv"))

            Dim infoMeta(3) As Double
            Check("info returns W*H", ImageDemoInterop.img_demo_info(Path.Combine(fixtureDir, "pattern_rgb.png"), infoMeta) = CLng(W * H))
            Check("info fields", infoMeta(0) = W AndAlso infoMeta(1) = H AndAlso infoMeta(2) = 2.0 AndAlso infoMeta(3) = W * H * 3)

            ' 5. Create pattern through demo API and reload.
            Dim created = Path.Combine(workDir, "created.png")
            Check("create_pattern png returns pixel count", ImageDemoInterop.img_demo_create_pattern(created, 2L, W, H, 90L) = CLng(W * H * 3))
            loaded = LoadImage(created, lmeta)
            Check("created pattern exact", CheckPatternExact(loaded, "created"))
        Finally
            Try
                If Directory.Exists(workDir) Then Directory.Delete(workDir, True)
            Catch
            End Try
        End Try
        Console.WriteLine()
        Console.WriteLine("Image BCL demo checks: " & _checks & ", failures: " & _failures)
        If _failures > 0 Then Environment.Exit(1)
    End Sub
End Module
