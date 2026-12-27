Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.Umap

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

    Private Function CentroidAccuracy(iris As IrisData, emb As Double()) As Double
        Dim sx(2) As Double
        Dim sy(2) As Double
        Dim cnt(2) As Integer
        For i As Integer = 0 To iris.N - 1
            Dim c = ClassIndex(iris.Classes(i))
            sx(c) += emb(i * 2)
            sy(c) += emb(i * 2 + 1)
            cnt(c) += 1
        Next
        For c As Integer = 0 To 2
            sx(c) /= CDbl(cnt(c))
            sy(c) /= CDbl(cnt(c))
        Next
        Dim correct As Integer = 0
        For i As Integer = 0 To iris.N - 1
            Dim bestC As Integer = 0
            Dim bestD As Double = Double.MaxValue
            For c As Integer = 0 To 2
                Dim dx = emb(i * 2) - sx(c)
                Dim dy = emb(i * 2 + 1) - sy(c)
                Dim d = dx * dx + dy * dy
                If d < bestD Then
                    bestD = d
                    bestC = c
                End If
            Next
            If bestC = ClassIndex(iris.Classes(i)) Then correct += 1
        Next
        Return CDbl(correct) / CDbl(iris.N)
    End Function

    Private Function Knn5Agreement(iris As IrisData, emb As Double()) As Double
        Dim total As Double = 0.0
        For i As Integer = 0 To iris.N - 1
            Dim bestIdx(4) As Integer
            Dim bestD(4) As Double
            For t As Integer = 0 To 4
                bestIdx(t) = -1
                bestD(t) = Double.MaxValue
            Next
            For j As Integer = 0 To iris.N - 1
                If j = i Then Continue For
                Dim dx = emb(i * 2) - emb(j * 2)
                Dim dy = emb(i * 2 + 1) - emb(j * 2 + 1)
                Dim d = dx * dx + dy * dy
                If d < bestD(4) Then
                    bestD(4) = d
                    bestIdx(4) = j
                    For t As Integer = 4 To 1 Step -1
                        If bestD(t) < bestD(t - 1) Then
                            Dim td = bestD(t - 1)
                            bestD(t - 1) = bestD(t)
                            bestD(t) = td
                            Dim ti = bestIdx(t - 1)
                            bestIdx(t - 1) = bestIdx(t)
                            bestIdx(t) = ti
                        End If
                    Next
                End If
            Next
            Dim ci = ClassIndex(iris.Classes(i))
            Dim agree As Integer = 0
            For t As Integer = 0 To 4
                If ClassIndex(iris.Classes(bestIdx(t))) = ci Then agree += 1
            Next
            total += CDbl(agree) / 5.0
        Next
        Return total / CDbl(iris.N)
    End Function

    Private Function EmbeddingFinite(emb As Double(), count As Integer) As Boolean
        For i As Integer = 0 To count - 1
            If Double.IsNaN(emb(i)) OrElse Double.IsInfinity(emb(i)) Then Return False
        Next
        Return True
    End Function

    Private Function EmbeddingVariance(emb As Double(), n As Integer) As Double
        Dim mx As Double = 0.0
        Dim my As Double = 0.0
        For i As Integer = 0 To n - 1
            mx += emb(i * 2)
            my += emb(i * 2 + 1)
        Next
        mx /= CDbl(n)
        my /= CDbl(n)
        Dim s As Double = 0.0
        For i As Integer = 0 To n - 1
            Dim dx = emb(i * 2) - mx
            Dim dy = emb(i * 2 + 1) - my
            s += dx * dx + dy * dy
        Next
        Return s / CDbl(n)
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

        Console.WriteLine("AXIOM UMAP BCL demo (tensor-based UMAP on Iris via UmapDemo API)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        ' 1. AXIOM-side self check on synthetic data.
        Check("Umap BCL selfcheck", UmapDemoInterop.umap_demo_selfcheck())

        Dim iris = LoadIris(csvPath)

        ' 2. Fuzzy simplicial-set graph on Iris (k=15).
        Dim gOut(22499) As Double
        Dim gr = UmapDemoInterop.umap_demo_iris_graph(csvPath, 15L, gOut)
        Check("graph returns n = 150", gr = 150L)
        Dim gSum As Double = 0.0
        Dim gMin As Double = Double.MaxValue
        Dim gMax As Double = Double.MinValue
        Dim diagZero As Boolean = True
        Dim symOk As Boolean = True
        For i As Integer = 0 To 149
            Dim rowNonZero As Integer = 0
            For j As Integer = 0 To 149
                Dim v = gOut(i * 150 + j)
                gSum += v
                If v < gMin Then gMin = v
                If v > gMax Then gMax = v
                If v > 0.0 Then rowNonZero += 1
                If i = j AndAlso v <> 0.0 Then diagZero = False
                If i < j AndAlso Math.Abs(v - gOut(j * 150 + i)) > 1.0E-15 Then symOk = False
            Next
            If rowNonZero < 15 Then symOk = False
        Next
        Check("graph diagonal is zero", diagZero)
        Check("graph is symmetric and each row has >= k nonzeros", symOk)
        Check("graph weights are in [0,1]", gMin >= 0.0 AndAlso gMax <= 1.0)
        CheckRel("graph total weight = 922.0247902356528", gSum, 922.0247902356528, 1.0E-6)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "UMAP graph: sum={0:R}, min={1:R}, max={2:R}", gSum, gMin, gMax))

        ' 3. UMAP embedding on Iris: k=15, 300 iterations, lr=0.1, seed=42.
        Dim emb(299) As Double
        Dim stats(6) As Double
        Dim ret = UmapDemoInterop.umap_demo_iris_embed(csvPath, 15L, 300L, 0.1, 42L, emb, stats)
        Check("iris embed returns 150", ret = 150L)
        CheckClose("stats n = 150", stats(1), 150.0, 0.0)
        CheckClose("stats d = 4", stats(2), 4.0, 0.0)
        CheckClose("stats k = 15", stats(3), 15.0, 0.0)
        CheckClose("stats iterations = 300", stats(4), 300.0, 0.0)
        CheckClose("stats learning rate = 0.1", stats(5), 0.1, 0.0)
        CheckClose("stats seed = 42", stats(6), 42.0, 0.0)
        Check("embedding finite", EmbeddingFinite(emb, 300))
        Dim variance = EmbeddingVariance(emb, 150)
        Check("embedding non-degenerate", variance > 1.0E-6)
        Check("cross-entropy finite and >= 0", Not Double.IsNaN(stats(0)) AndAlso Not Double.IsInfinity(stats(0)) AndAlso stats(0) >= 0.0)
        Dim accCentroid = CentroidAccuracy(iris, emb)
        Dim accKnn = Knn5Agreement(iris, emb)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "UMAP: loss={0:R}, centroid_acc={1:R}, 5nn_agree={2:R}, var={3:R}", stats(0), accCentroid, accKnn, variance))
        Check("centroid accuracy >= 0.9", accCentroid >= 0.9)
        Check("5-NN label agreement >= 0.9", accKnn >= 0.9)
        Check("cross-entropy <= 1200", stats(0) <= 1200.0)

        ' 4. Determinism: same parameters reproduce embedding and loss exactly.
        Dim emb2(299) As Double
        Dim stats2(6) As Double
        Dim ret2 = UmapDemoInterop.umap_demo_iris_embed(csvPath, 15L, 300L, 0.1, 42L, emb2, stats2)
        Check("repeat embed returns 150", ret2 = 150L)
        Dim maxDiff As Double = 0.0
        For i As Integer = 0 To 299
            Dim d = Math.Abs(emb2(i) - emb(i))
            If d > maxDiff Then maxDiff = d
        Next
        Check("same seed reproduces embedding", maxDiff = 0.0)
        Check("same seed reproduces loss", stats2(0) = stats(0))

        ' 5. Different neighbor count/iterations/seed still yields a valid embedding.
        Dim emb3(299) As Double
        Dim stats3(6) As Double
        Dim ret3 = UmapDemoInterop.umap_demo_iris_embed(csvPath, 10L, 150L, 0.1, 7L, emb3, stats3)
        Check("second run returns 150", ret3 = 150L)
        Check("second run embedding finite", EmbeddingFinite(emb3, 300))
        Check("second run loss finite >= 0", Not Double.IsNaN(stats3(0)) AndAlso stats3(0) >= 0.0)
        Dim acc3 = CentroidAccuracy(iris, emb3)
        Dim knn3 = Knn5Agreement(iris, emb3)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "UMAP(k=10,it=150,seed=7): loss={0:R}, centroid_acc={1:R}, 5nn_agree={2:R}", stats3(0), acc3, knn3))
        Check("second run centroid accuracy >= 0.6", acc3 >= 0.6)
        Check("second run 5-NN agreement >= 0.9", knn3 >= 0.9)

        Console.WriteLine()
        Console.WriteLine("Umap BCL demo checks: " & _checks & ", failures: " & _failures)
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
