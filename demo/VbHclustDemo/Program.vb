Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.Hclust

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

    Private Function CountClusters(labels As Double(), n As Integer) As Integer
        Dim seen As New System.Collections.Generic.HashSet(Of Integer)()
        For i As Integer = 0 To n - 1
            seen.Add(CInt(labels(i)))
        Next
        Return seen.Count
    End Function

    Private Function ClusterSizes(labels As Double(), n As Integer, k As Integer) As Integer()
        Dim sizes(k - 1) As Integer
        For i As Integer = 0 To n - 1
            sizes(CInt(labels(i))) += 1
        Next
        Return sizes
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

        Console.WriteLine("AXIOM Hclust BCL demo (tensor-based hierarchical clustering / dendrogram on Iris)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        ' 1. AXIOM-side self check on synthetic 1D points.
        Check("Hclust BCL selfcheck", HclustDemoInterop.hclust_demo_selfcheck())

        Dim iris = LoadIris(csvPath)
        Dim n As Integer = 150
        Dim linkage(595) As Double
        Dim stats(5) As Double

        ' 2. Average-linkage dendrogram (method 2) on all 150 Iris samples.
        Dim ret = HclustDemoInterop.hclust_demo_iris_linkage(csvPath, 2L, linkage, stats)
        Check("iris linkage returns 150", ret = 150L)
        CheckClose("stats n = 150", stats(0), 150.0, 0.0)
        CheckClose("stats d = 4", stats(1), 4.0, 0.0)
        CheckClose("stats method = 2", stats(2), 2.0, 0.0)
        CheckClose("stats linkage length = 596", stats(5), 596.0, 0.0)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "Average linkage: first=0, last={0:R}, root_size={1}", stats(3), linkage(148 * 4 + 3)))
        CheckRel("average last merge distance", stats(3), 4.062682686118028, 1.0E-9)
        CheckRel("average first merge distance = 0", stats(4), 0.0, 0.0)

        ' 3. Dendrogram structural validation.
        Dim nodeSizes(2 * n - 2) As Integer
        For i As Integer = 0 To n - 1
            nodeSizes(i) = 1
        Next
        Dim idsOk As Boolean = True
        Dim sizesOk As Boolean = True
        Dim monoOk As Boolean = True
        Dim prevDist As Double = -1.0
        For r As Integer = 0 To n - 2
            Dim left = CInt(linkage(r * 4 + 0))
            Dim right = CInt(linkage(r * 4 + 1))
            Dim dist = linkage(r * 4 + 2)
            Dim sz = CInt(linkage(r * 4 + 3))
            Dim newNode = n + r
            If left < 0 OrElse right < 0 OrElse left >= newNode OrElse right >= newNode OrElse left = right Then idsOk = False
            If left < right Then
                ' expected sorted child ids
            Else
                idsOk = False
            End If
            If dist < prevDist - 1.0E-9 Then monoOk = False
            prevDist = dist
            If Math.Abs(linkage(r * 4 + 0) - left) > 0.0 OrElse Math.Abs(linkage(r * 4 + 1) - right) > 0.0 OrElse Math.Abs(linkage(r * 4 + 3) - sz) > 0.0 Then idsOk = False
            If sz <> nodeSizes(left) + nodeSizes(right) Then sizesOk = False
            nodeSizes(newNode) = sz
        Next
        Check("dendrogram child ids valid/sorted", idsOk)
        Check("dendrogram merge sizes consistent", sizesOk)
        Check("dendrogram merge distances non-decreasing", monoOk)
        Check("dendrogram root size = 150", nodeSizes(2 * n - 2) = 150)
        CheckRel("dendrogram root distance matches stats", linkage(148 * 4 + 2), stats(3), 1.0E-12)

        ' 4. Cut dendrogram into k=3 clusters (average linkage).
        Dim labelsK3(149) As Double
        Dim ck = HclustDemoInterop.hclust_demo_cut_k(linkage, 150L, 3L, labelsK3)
        Check("cut_k(3) returns 150", ck = 150L)
        Dim labelsK3Ok As Boolean = True
        For i As Integer = 0 To 149
            Dim l = CInt(labelsK3(i))
            If Math.Abs(labelsK3(i) - l) > 0.0 OrElse l < 0 OrElse l >= 3 Then labelsK3Ok = False
        Next
        Check("cut_k(3) labels in 0..2", labelsK3Ok)
        Dim sizesK3 = ClusterSizes(labelsK3, 150, 3)
        Check("cut_k(3) sizes = 50/64/36", sizesK3(0) = 50 AndAlso sizesK3(1) = 64 AndAlso sizesK3(2) = 36)
        Dim purityAvg = HclustDemoInterop.hclust_demo_iris_purity(csvPath, labelsK3, 150L, 3L)
        Dim purityAvgCalc = CalcPurity(iris, labelsK3, 3)
        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "Average k=3: sizes={0}/{1}/{2}, purity={3:R}", sizesK3(0), sizesK3(1), sizesK3(2), purityAvg))
        CheckRel("average purity matches recomputed", purityAvg, purityAvgCalc, 1.0E-12)
        CheckRel("average k=3 purity = 0.9066666666666666", purityAvg, 0.9066666666666666, 1.0E-9)
        Check("average purity >= 0.9", purityAvg >= 0.9)

        Dim labelsK1(149) As Double
        HclustDemoInterop.hclust_demo_cut_k(linkage, 150L, 1L, labelsK1)
        Dim allZero As Boolean = True
        For i As Integer = 0 To 149
            If labelsK1(i) <> 0.0 Then allZero = False
        Next
        Check("cut_k(1) all labels 0", allZero)
        Dim labelsKN(149) As Double
        HclustDemoInterop.hclust_demo_cut_k(linkage, 150L, 150L, labelsKN)
        Check("cut_k(150) yields 150 clusters", CountClusters(labelsKN, 150) = 150)

        ' 5. Cut dendrogram by height.
        Dim labelsH0(149) As Double
        HclustDemoInterop.hclust_demo_cut_height(linkage, 150L, -1.0, labelsH0)
        Check("cut_height(-1) yields 150 clusters", CountClusters(labelsH0, 150) = 150)
        Dim labelsHBig(149) As Double
        HclustDemoInterop.hclust_demo_cut_height(linkage, 150L, 1000.0, labelsHBig)
        Check("cut_height(1000) yields 1 cluster", CountClusters(labelsHBig, 150) = 1)
        Dim hMid As Double = 2.0
        Dim mergesAtMid As Integer = 0
        For r As Integer = 0 To 148
            If linkage(r * 4 + 2) <= hMid Then mergesAtMid += 1
        Next
        Dim labelsHMid(149) As Double
        HclustDemoInterop.hclust_demo_cut_height(linkage, 150L, hMid, labelsHMid)
        Check("cut_height(2.0) cluster count matches merge count", CountClusters(labelsHMid, 150) = 150 - mergesAtMid)
        Dim purityMid = HclustDemoInterop.hclust_demo_iris_purity(csvPath, labelsHMid, 150L, 150 - mergesAtMid)
        CheckRel("cut_height(2.0) purity matches recomputed", purityMid, CalcPurity(iris, labelsHMid, 150 - mergesAtMid), 1.0E-12)

        ' 6. Determinism: same method reproduces linkage exactly.
        Dim linkage2(595) As Double
        Dim stats2(5) As Double
        HclustDemoInterop.hclust_demo_iris_linkage(csvPath, 2L, linkage2, stats2)
        Dim sameLink As Boolean = True
        For i As Integer = 0 To 595
            If linkage2(i) <> linkage(i) Then sameLink = False
        Next
        Check("repeat linkage identical", sameLink)
        Check("repeat stats identical", stats2(3) = stats(3) AndAlso stats2(4) = stats(4))

        ' 7. Other linkage methods: valid dendrograms and expected k=3 purity.
        Dim methodNames As String() = {"single", "complete", "ward"}
        Dim methodIds As Integer() = {0, 1, 3}
        Dim expLast As Double() = {1.6401219466856727, 7.085195833567341, 32.44760699959244}
        Dim expPurity As Double() = {0.68, 0.84, 0.8933333333333333}
        For m As Integer = 0 To 2
            Dim lm(595) As Double
            Dim sm(5) As Double
            Dim rm = HclustDemoInterop.hclust_demo_iris_linkage(csvPath, CLng(methodIds(m)), lm, sm)
            Check(methodNames(m) & " linkage returns 150", rm = 150L)
            CheckRel(methodNames(m) & " last merge distance", sm(3), expLast(m), 1.0E-9)
            Check(methodNames(m) & " root size = 150", CInt(lm(148 * 4 + 3)) = 150)
            Dim lmLabels(149) As Double
            HclustDemoInterop.hclust_demo_cut_k(lm, 150L, 3L, lmLabels)
            Dim pm = HclustDemoInterop.hclust_demo_iris_purity(csvPath, lmLabels, 150L, 3L)
            CheckRel(methodNames(m) & " k=3 purity", pm, expPurity(m), 1.0E-9)
            Dim lvalid As Boolean = True
            For i As Integer = 0 To 149
                Dim l = CInt(lmLabels(i))
                If l < 0 OrElse l >= 3 Then lvalid = False
            Next
            Check(methodNames(m) & " k=3 labels valid", lvalid)
        Next

        Console.WriteLine()
        Console.WriteLine("Hclust BCL demo checks: " & _checks & ", failures: " & _failures)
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
