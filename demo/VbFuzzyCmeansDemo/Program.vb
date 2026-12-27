Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.FuzzyCmeans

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
        For i As Integer = 0 To iris.N - 1
            counts(CInt(labels(i)), ClassIndex(iris.Classes(i))) += 1
        Next
        Dim total As Integer = 0
        For j As Integer = 0 To k - 1
            total += Math.Max(counts(j, 0), Math.Max(counts(j, 1), counts(j, 2)))
        Next
        Return CDbl(total) / CDbl(iris.N)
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

        Console.WriteLine("AXIOM Fuzzy C-Means BCL demo (tensor-based FCM on Iris via FuzzyCmeansDemo API)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        ' 1. AXIOM-side self check on synthetic blobs.
        Check("FCM BCL selfcheck", FuzzyCmeansDemoInterop.fcm_demo_selfcheck())

        Dim iris = LoadIris(csvPath)
        Dim c As Integer = 3
        Dim m As Double = 2.0
        Dim maxIters As Integer = 100
        Dim eps As Double = 1.0E-6
        Dim seed As Long = 7

        ' 2. Fit FCM on all 150 Iris samples (features D1..D4 from bezdekIris.csv).
        Dim memberships(449) As Double
        Dim centers(11) As Double
        Dim stats(5) As Double
        Dim n = FuzzyCmeansDemoInterop.fcm_demo_iris_fit(csvPath, CLng(c), m, CLng(maxIters), eps, seed, memberships, centers, stats)
        Check("iris fit returns 150", n = 150L)
        CheckClose("stats n = 150", stats(2), 150.0, 0.0)
        CheckClose("stats d = 4", stats(3), 4.0, 0.0)
        CheckClose("stats c = 3", stats(4), 3.0, 0.0)
        CheckClose("stats m = 2", stats(5), 2.0, 0.0)
        Check("objective > 0", stats(0) > 0.0)
        Check("iterations in 1..100", stats(1) >= 1.0 AndAlso stats(1) <= 100.0)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "FCM(c={0}, m={1}, seed={2}): objective={3:R}, iterations={4}", c, m, seed, stats(0), stats(1)))

        ' 3. Membership matrix validity: [0,1], each row sums to 1, row max >= 1/c.
        Dim memOk As Boolean = True
        Dim labelsVb(149) As Double
        Dim clusterSizes(c - 1) As Integer
        For i As Integer = 0 To 149
            Dim rowSum As Double = 0.0
            Dim bestJ As Integer = 0
            Dim bestV As Double = -1.0
            For j As Integer = 0 To c - 1
                Dim u = memberships(i * c + j)
                If Double.IsNaN(u) OrElse u < 0.0 OrElse u > 1.0 Then memOk = False
                rowSum += u
                If u > bestV Then
                    bestV = u
                    bestJ = j
                End If
            Next
            If Math.Abs(rowSum - 1.0) > 1.0E-9 Then memOk = False
            If bestV < (1.0 / CDbl(c)) - 1.0E-9 Then memOk = False
            labelsVb(i) = CDbl(bestJ)
            clusterSizes(bestJ) += 1
        Next
        Check("memberships in [0,1], rows sum to 1, max >= 1/c", memOk)
        Check("cluster sizes sum to 150", clusterSizes(0) + clusterSizes(1) + clusterSizes(2) = 150)
        Check("all 3 clusters non-empty", clusterSizes(0) > 0 AndAlso clusterSizes(1) > 0 AndAlso clusterSizes(2) > 0)
        Console.WriteLine("cluster sizes: " & String.Join(",", clusterSizes))

        ' 4. Membership-to-label API equals VB argmax of membership rows.
        Dim labelsApi(149) As Double
        Dim ln = FuzzyCmeansDemoInterop.fcm_demo_iris_labels(memberships, 150L, CLng(c), labelsApi)
        Check("labels API returns 150", ln = 150L)
        Dim labelsSame As Boolean = True
        For i As Integer = 0 To 149
            If labelsApi(i) <> labelsVb(i) Then labelsSame = False
        Next
        Check("labels API equals membership argmax", labelsSame)

        ' 5. Centers equal independently computed fuzzy weighted means.
        Dim centersOk As Boolean = True
        For j As Integer = 0 To c - 1
            Dim wsum As Double = 0.0
            For i As Integer = 0 To 149
                wsum += Math.Pow(memberships(i * c + j), m)
            Next
            For k As Integer = 0 To 3
                Dim num As Double = 0.0
                For i As Integer = 0 To 149
                    num += Math.Pow(memberships(i * c + j), m) * iris.Features(i, k)
                Next
                Dim expected = num / wsum
                If Math.Abs(centers(j * 4 + k) - expected) > 1.0E-8 Then centersOk = False
            Next
        Next
        Check("centers equal weighted feature means", centersOk)

        ' 6. Objective equals independently recomputed fuzzy objective J_m.
        Dim objCalc As Double = 0.0
        For i As Integer = 0 To 149
            For j As Integer = 0 To c - 1
                Dim w = Math.Pow(memberships(i * c + j), m)
                Dim d2 As Double = 0.0
                For k As Integer = 0 To 3
                    Dim diff = iris.Features(i, k) - centers(j * 4 + k)
                    d2 += diff * diff
                Next
                objCalc += w * d2
            Next
        Next
        CheckRel("objective matches recomputed J_m", stats(0), objCalc, 1.0E-8)

        ' 7. Purity and prediction APIs.
        Dim purity = FuzzyCmeansDemoInterop.fcm_demo_iris_purity(csvPath, labelsApi, 150L, CLng(c))
        Dim purityCalc = CalcPurity(iris, labelsApi, c)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "purity={0:R}", purity))
        CheckRel("demo purity matches recomputed", purity, purityCalc, 1.0E-12)
        CheckRel("purity ~ 0.8933333333333333", purity, 0.8933333333333333, 1.0E-9)
        Check("purity >= 0.88", purity >= 0.88)

        Dim predLabels(149) As Double
        Dim pn = FuzzyCmeansDemoInterop.fcm_demo_iris_predict(csvPath, centers, CLng(c), m, predLabels)
        Check("predict returns 150", pn = 150L)
        Dim predValid As Boolean = True
        Dim mismatch As Integer = 0
        For i As Integer = 0 To 149
            Dim p = CInt(predLabels(i))
            If Math.Abs(predLabels(i) - p) > 0.0 OrElse p < 0 OrElse p >= c Then predValid = False
            If predLabels(i) <> labelsApi(i) Then mismatch += 1
        Next
        Check("predicted labels in 0..c-1", predValid)
        Console.WriteLine("predict label mismatches vs fit argmax: " & mismatch)
        Dim purityPred = FuzzyCmeansDemoInterop.fcm_demo_iris_purity(csvPath, predLabels, 150L, CLng(c))
        Check("predicted purity >= 0.88", purityPred >= 0.88)
        Check("predicted labels mostly match fit labels", mismatch <= 5)

        ' 8. Determinism: same seed reproduces memberships, centers, objective, iterations.
        Dim memberships2(449) As Double
        Dim centers2(11) As Double
        Dim stats2(5) As Double
        n = FuzzyCmeansDemoInterop.fcm_demo_iris_fit(csvPath, CLng(c), m, CLng(maxIters), eps, seed, memberships2, centers2, stats2)
        Check("repeat fit returns 150", n = 150L)
        Check("same seed same objective/iterations", stats2(0) = stats(0) AndAlso stats2(1) = stats(1))
        Dim sameMem As Boolean = True
        For i As Integer = 0 To 449
            If memberships2(i) <> memberships(i) Then sameMem = False
        Next
        Check("same seed reproduces memberships", sameMem)
        Dim sameCenters As Boolean = True
        For i As Integer = 0 To 11
            If centers2(i) <> centers(i) Then sameCenters = False
        Next
        Check("same seed reproduces centers", sameCenters)

        ' 9. Different seed still produces a valid fuzzy partition.
        Dim memberships3(449) As Double
        Dim centers3(11) As Double
        Dim stats3(5) As Double
        n = FuzzyCmeansDemoInterop.fcm_demo_iris_fit(csvPath, CLng(c), m, CLng(maxIters), eps, 42L, memberships3, centers3, stats3)
        Check("seed 42 returns 150", n = 150L)
        Dim mem3ok As Boolean = True
        For i As Integer = 0 To 149
            Dim s As Double = 0.0
            For j As Integer = 0 To c - 1
                s += memberships3(i * c + j)
            Next
            If Math.Abs(s - 1.0) > 1.0E-9 Then mem3ok = False
        Next
        Check("seed 42 memberships valid", mem3ok)
        Dim labels3(149) As Double
        FuzzyCmeansDemoInterop.fcm_demo_iris_labels(memberships3, 150L, CLng(c), labels3)
        Dim purity3 = FuzzyCmeansDemoInterop.fcm_demo_iris_purity(csvPath, labels3, 150L, CLng(c))
        Check("seed 42 purity >= 0.88", purity3 >= 0.88)
        Check("seed 42 objective > 0", stats3(0) > 0.0)

        Console.WriteLine()
        Console.WriteLine("FuzzyCmeans BCL demo checks: " & _checks & ", failures: " & _failures)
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
