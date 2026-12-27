Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.PcaTensor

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

    Private Function LoadIris(path As String) As Double(,)
        Dim lines = File.ReadAllLines(path)
        Dim x(149, 3) As Double
        Dim idx = 0
        For Each raw In lines
            Dim parts = raw.Split(","c)
            If parts.Length < 6 Then Continue For
            Dim v0 As Double
            If Not Double.TryParse(parts(1), NumberStyles.Float, CultureInfo.InvariantCulture, v0) Then Continue For
            x(idx, 0) = v0
            x(idx, 1) = Double.Parse(parts(2), CultureInfo.InvariantCulture)
            x(idx, 2) = Double.Parse(parts(3), CultureInfo.InvariantCulture)
            x(idx, 3) = Double.Parse(parts(4), CultureInfo.InvariantCulture)
            idx += 1
        Next
        If idx <> 150 Then Throw New InvalidOperationException("Expected 150 iris rows")
        Return x
    End Function

    Sub Main(args As String())
        Dim csvPath As String = Path.Combine(AppContext.BaseDirectory, "bezdekIris.csv")
        If args.Length > 0 AndAlso Not String.IsNullOrWhiteSpace(args(0)) Then csvPath = args(0)
        If Not File.Exists(csvPath) Then
            Console.Error.WriteLine("Dataset not found: " & csvPath)
            Environment.Exit(2)
        End If
        Console.WriteLine("AXIOM PCA BCL demo (tensor-based PCA on Iris via PcaTensorDemo API)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        Check("PCA BCL selfcheck", PcaTensorDemoInterop.pca_demo_selfcheck())
        Dim x = LoadIris(csvPath)

        ' Independent mean / sample covariance from CSV.
        Dim mean(3) As Double
        For j As Integer = 0 To 3
            Dim s As Double = 0.0
            For i As Integer = 0 To 149
                s += x(i, j)
            Next
            mean(j) = s / 150.0
        Next
        Dim cov(3, 3) As Double
        For a As Integer = 0 To 3
            For b As Integer = 0 To 3
                Dim s As Double = 0.0
                For i As Integer = 0 To 149
                    s += (x(i, a) - mean(a)) * (x(i, b) - mean(b))
                Next
                cov(a, b) = s / 149.0
            Next
        Next
        Dim trace As Double = cov(0, 0) + cov(1, 1) + cov(2, 2) + cov(3, 3)

        ' 1. Covariance tensor matches independent sample covariance.
        Dim covOut(15) As Double
        Check("iris covariance returns d=4", PcaTensorDemoInterop.pca_demo_iris_covariance(csvPath, covOut) = 4L)
        Dim covOk = True
        For a As Integer = 0 To 3
            For b As Integer = 0 To 3
                If Math.Abs(covOut(a * 4 + b) - cov(a, b)) > 1.0E-12 Then covOk = False
            Next
        Next
        Check("iris covariance matches independent computation", covOk)

        ' 2. PCA k=4: full spectrum.
        Dim scores4(599) As Double
        Dim load4(15) As Double
        Dim means4(3) As Double
        Dim expl4(3) As Double
        Dim eig4(3) As Double
        Dim n4 = PcaTensorDemoInterop.pca_demo_iris_fit(csvPath, 4L, scores4, load4, means4, expl4, eig4)
        Check("iris fit k=4 returns 150", n4 = 150L)
        For j As Integer = 0 To 3
            CheckClose("mean[" & j.ToString() & "]", means4(j), mean(j), 1.0E-12)
        Next
        CheckClose("eigenvalue[0]", eig4(0), 4.228241706034862, 1.0E-8)
        CheckClose("eigenvalue[1]", eig4(1), 0.24267074792863316, 1.0E-8)
        CheckClose("eigenvalue[2]", eig4(2), 0.07820950004291868, 1.0E-8)
        CheckClose("eigenvalue[3]", eig4(3), 0.02383509297345014, 1.0E-8)
        Dim eigSum As Double = eig4(0) + eig4(1) + eig4(2) + eig4(3)
        CheckClose("sum of eigenvalues equals covariance trace", eigSum, trace, 1.0E-8)
        Check("eigenvalues sorted descending", eig4(0) >= eig4(1) AndAlso eig4(1) >= eig4(2) AndAlso eig4(2) >= eig4(3) AndAlso eig4(3) >= 0.0)
        Dim explSum As Double = expl4(0) + expl4(1) + expl4(2) + expl4(3)
        CheckClose("explained ratios sum to 1", explSum, 1.0, 1.0E-12)
        For j As Integer = 0 To 3
            CheckClose("explained ratio [" & j.ToString() & "]", expl4(j), eig4(j) / eigSum, 1.0E-12)
        Next
        CheckClose("first two explained ratio", expl4(0) + expl4(1), 0.9776852063187949, 1.0E-8)
        ' Loadings orthonormal.
        Dim ortho = True
        For a As Integer = 0 To 3
            For b As Integer = 0 To 3
                Dim d As Double = 0.0
                For c As Integer = 0 To 3
                    d += load4(a * 4 + c) * load4(b * 4 + c)
                Next
                Dim target = If(a = b, 1.0, 0.0)
                If Math.Abs(d - target) > 1.0E-9 Then ortho = False
            Next
        Next
        Check("loadings orthonormal (k=4)", ortho)
        ' Score means zero and score variance equals eigenvalue.
        Dim scoreOk = True
        For j As Integer = 0 To 3
            Dim sm As Double = 0.0
            For i As Integer = 0 To 149
                sm += scores4(i * 4 + j)
            Next
            sm /= 150.0
            If Math.Abs(sm) > 1.0E-9 Then scoreOk = False
            Dim sv As Double = 0.0
            For i As Integer = 0 To 149
                Dim d = scores4(i * 4 + j) - sm
                sv += d * d
            Next
            sv /= 149.0
            If Math.Abs(sv - eig4(j)) > 1.0E-8 Then scoreOk = False
        Next
        Check("scores have zero mean and variance equal to eigenvalues", scoreOk)

        ' 3. PCA k=2 + transform consistency.
        Dim scores2(299) As Double
        Dim load2(7) As Double
        Dim means2(3) As Double
        Dim expl2(1) As Double
        Dim eig2(1) As Double
        Check("iris fit k=2 returns 150", PcaTensorDemoInterop.pca_demo_iris_fit(csvPath, 2L, scores2, load2, means2, expl2, eig2) = 150L)
        CheckClose("k=2 eigenvalue[0]", eig2(0), eig4(0), 1.0E-8)
        CheckClose("k=2 eigenvalue[1]", eig2(1), eig4(1), 1.0E-8)
        Dim trans(299) As Double
        Check("iris transform returns 150", PcaTensorDemoInterop.pca_demo_iris_transform(csvPath, 2L, load2, means2, trans) = 150L)
        Dim transOk = True
        For i As Integer = 0 To 299
            If Math.Abs(trans(i) - scores2(i)) > 1.0E-12 Then transOk = False
        Next
        Check("pca_transform matches fit scores", transOk)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "PCA: eig=[{0:R}, {1:R}, {2:R}, {3:R}], explained2={4:R}, loadings0=[{5:R}, {6:R}, {7:R}, {8:R}]", eig4(0), eig4(1), eig4(2), eig4(3), expl4(0) + expl4(1), load2(0), load2(1), load2(2), load2(3)))

        Console.WriteLine()
        Console.WriteLine("PcaTensor BCL demo checks: " & _checks & ", failures: " & _failures)
        If _failures > 0 Then Environment.Exit(1)
    End Sub
End Module
