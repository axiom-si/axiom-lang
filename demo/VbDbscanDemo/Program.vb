Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.Dbscan

Module Program
    Private _checks As Integer
    Private _failures As Integer

    Private Class IrisData
        Public Features As Double(,)
        Public Classes As String()
        Public N As Integer
    End Class

    Private Function LoadIris(path As String) As IrisData
        Dim lines = File.ReadAllLines(path)
        Dim features(149, 3) As Double
        Dim classes(149) As String
        Dim idx = 0
        For Each raw In lines
            Dim parts = raw.Split(","c)
            If parts.Length < 6 Then Continue For
            Dim v0 As Double
            If Not Double.TryParse(parts(1), NumberStyles.Float, CultureInfo.InvariantCulture, v0) Then Continue For
            features(idx, 0) = v0
            features(idx, 1) = Double.Parse(parts(2), CultureInfo.InvariantCulture)
            features(idx, 2) = Double.Parse(parts(3), CultureInfo.InvariantCulture)
            features(idx, 3) = Double.Parse(parts(4), CultureInfo.InvariantCulture)
            classes(idx) = parts(5)
            idx += 1
        Next
        If idx <> 150 Then Throw New InvalidOperationException("Expected 150 iris rows, found " & idx)
        Dim data As New IrisData()
        data.Features = features
        data.Classes = classes
        data.N = idx
        Return data
    End Function

    Private Function ClassIndex(name As String) As Integer
        If name = "Iris-setosa" Then Return 0
        If name = "Iris-versicolor" Then Return 1
        Return 2
    End Function

    Private Function CalcPurity(iris As IrisData, labels As Double(), k As Integer) As Double
        Dim counts(k - 1, 2) As Integer
        Dim clustered As Integer = 0
        For i As Integer = 0 To iris.N - 1
            Dim lbl = CInt(labels(i))
            If lbl >= 0 Then
                counts(lbl, ClassIndex(iris.Classes(i))) += 1
                clustered += 1
            End If
        Next
        If clustered = 0 Then Return 0.0
        Dim total As Integer = 0
        For j As Integer = 0 To k - 1
            total += Math.Max(counts(j, 0), Math.Max(counts(j, 1), counts(j, 2)))
        Next
        Return CDbl(total) / CDbl(clustered)
    End Function

    Private Function Dist2(iris As IrisData, a As Integer, b As Integer) As Double
        Dim s As Double = 0.0
        For k As Integer = 0 To 3
            Dim d = iris.Features(a, k) - iris.Features(b, k)
            s += d * d
        Next
        Return s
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

        Console.WriteLine("AXIOM DBSCAN BCL demo (tensor-based density clustering on Iris via DbscanDemo API)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        ' 1. AXIOM-side self check on synthetic blobs + noise.
        Check("DBSCAN BCL selfcheck", DbscanDemoInterop.dbscan_demo_selfcheck())

        Dim iris = LoadIris(csvPath)
        Dim eps As Double = 0.4
        Dim minPts As Long = 4
        Dim eps2 = eps * eps

        ' 2. Fit DBSCAN on all 150 Iris samples (features D1..D4 from bezdekIris.csv).
        Dim labels(149) As Double
        Dim stats(5) As Double
        Dim n = DbscanDemoInterop.dbscan_demo_iris_fit(csvPath, eps, minPts, labels, stats)
        Check("iris fit returns 150", n = 150L)
        CheckClose("stats n = 150", stats(2), 150.0, 0.0)
        CheckClose("stats d = 4", stats(3), 4.0, 0.0)
        CheckClose("stats eps = 0.4", stats(4), eps, 0.0)
        CheckClose("stats min_pts = 4", stats(5), 4.0, 0.0)
        Dim k = CInt(stats(0))
        Dim noiseCount = CInt(stats(1))
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "DBSCAN(eps={0}, min_pts={1}): clusters={2}, noise={3}", eps, minPts, k, noiseCount))
        Check("4 clusters discovered", k = 4)
        Check("25 noise points", noiseCount = 25)

        ' 3. Labels are valid: -1 noise or contiguous cluster ids 0..k-1, all non-empty.
        Dim clusterSizes(k - 1) As Integer
        Dim labelsValid As Boolean = True
        Dim labelNoise As Integer = 0
        For i As Integer = 0 To 149
            Dim lbl = CInt(labels(i))
            If Math.Abs(labels(i) - lbl) > 0.0 OrElse lbl < -1 OrElse lbl >= k Then
                labelsValid = False
            ElseIf lbl = -1 Then
                labelNoise += 1
            Else
                clusterSizes(lbl) += 1
            End If
        Next
        Check("labels are -1 or 0..k-1", labelsValid)
        Check("label noise count matches stats", labelNoise = noiseCount)
        Dim allNonEmpty As Boolean = True
        For j As Integer = 0 To k - 1
            If clusterSizes(j) <= 0 Then allNonEmpty = False
        Next
        Check("all clusters non-empty", allNonEmpty)
        Console.WriteLine("cluster sizes: " & String.Join(",", clusterSizes))

        ' 4. Independent DBSCAN structural validation from CSV features and labels.
        Dim core(149) As Boolean
        For i As Integer = 0 To 149
            Dim cnt As Integer = 0
            For j As Integer = 0 To 149
                If Dist2(iris, i, j) <= eps2 Then cnt += 1
            Next
            core(i) = (cnt >= minPts)
        Next
        Dim coreLabelOk As Boolean = True
        Dim clusterPointOk As Boolean = True
        Dim noiseOk As Boolean = True
        Dim coreConnectOk As Boolean = True
        For i As Integer = 0 To 149
            Dim li = CInt(labels(i))
            If core(i) Then
                If li < 0 Then coreLabelOk = False
            Else
                If li >= 0 Then
                    Dim foundCore As Boolean = False
                    For q As Integer = 0 To 149
                        If core(q) AndAlso CInt(labels(q)) = li AndAlso Dist2(iris, i, q) <= eps2 Then foundCore = True
                    Next
                    If Not foundCore Then clusterPointOk = False
                End If
            End If
            If li = -1 Then
                For q As Integer = 0 To 149
                    If core(q) AndAlso Dist2(iris, i, q) <= eps2 Then noiseOk = False
                Next
            End If
        Next
        For i As Integer = 0 To 149
            If core(i) Then
                For j As Integer = i + 1 To 149
                    If core(j) AndAlso Dist2(iris, i, j) <= eps2 AndAlso CInt(labels(i)) <> CInt(labels(j)) Then coreConnectOk = False
                Next
            End If
        Next
        Check("all core points are clustered", coreLabelOk)
        Check("all clustered points near a same-cluster core point", clusterPointOk)
        Check("noise points are not near any core point", noiseOk)
        Check("eps-connected core points share cluster", coreConnectOk)

        ' 5. Purity ignoring noise: compare demo API with independent VB calculation.
        Dim purity = DbscanDemoInterop.dbscan_demo_iris_purity(csvPath, labels, 150L, CLng(k))
        Dim purityCalc = CalcPurity(iris, labels, k)
        Dim clusteredCount = 150 - noiseCount
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "clustered={0}/150, purity={1:R}", clusteredCount, purity))
        CheckRel("demo purity matches recomputed", purity, purityCalc, 1.0E-12)
        CheckRel("purity = 0.976", purity, 0.976, 1.0E-12)
        Check("purity >= 0.95", purity >= 0.95)
        Check("clustered coverage >= 100 points", clusteredCount >= 100)

        ' 6. Determinism: same parameters reproduce labels/stats.
        Dim labels2(149) As Double
        Dim stats2(5) As Double
        n = DbscanDemoInterop.dbscan_demo_iris_fit(csvPath, eps, minPts, labels2, stats2)
        Check("repeat fit returns 150", n = 150L)
        Dim sameLabels As Boolean = True
        For i As Integer = 0 To 149
            If labels2(i) <> labels(i) Then sameLabels = False
        Next
        Check("same parameters reproduce labels", sameLabels)
        Check("same parameters reproduce stats", stats2(0) = stats(0) AndAlso stats2(1) = stats(1))

        ' 7. Different density parameter changes clustering but remains structurally valid.
        Dim labelsB(149) As Double
        Dim statsB(5) As Double
        n = DbscanDemoInterop.dbscan_demo_iris_fit(csvPath, 0.3, 2L, labelsB, statsB)
        Check("eps=0.3 min_pts=2 returns 150", n = 150L)
        Check("eps=0.3 min_pts=2 finds 21 clusters", CInt(statsB(0)) = 21)
        Check("eps=0.3 min_pts=2 noise=43", CInt(statsB(1)) = 43)
        Dim purityB = DbscanDemoInterop.dbscan_demo_iris_purity(csvPath, labelsB, 150L, CLng(CInt(statsB(0))))
        CheckRel("eps=0.3 min_pts=2 purity ~ 106/107", purityB, 106.0 / 107.0, 1.0E-12)

        Console.WriteLine()
        Console.WriteLine("DBSCAN BCL demo checks: " & _checks & ", failures: " & _failures)
        If _failures > 0 Then Environment.Exit(1)
    End Sub

    Private Sub Check(name As String, cond As Boolean)
        _checks += 1
        If Not cond Then
            _failures += 1
            Console.WriteLine("FAIL: " & name)
        End If
    End Sub

    Private Sub CheckClose(name As String, actual As Double, expected As Double, tol As Double)
        _checks += 1
        If Double.IsNaN(actual) OrElse Math.Abs(actual - expected) > tol Then
            _failures += 1
            Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "FAIL: {0} actual={1:R} expected={2:R}", name, actual, expected))
        End If
    End Sub

    Private Sub CheckRel(name As String, actual As Double, expected As Double, relTol As Double)
        _checks += 1
        Dim scale = Math.Max(Math.Abs(expected), 1.0E-300)
        If Double.IsNaN(actual) OrElse Math.Abs(actual - expected) > relTol * scale Then
            _failures += 1
            Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "FAIL: {0} actual={1:R} expected={2:R}", name, actual, expected))
        End If
    End Sub
End Module
