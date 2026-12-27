Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.Nmf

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

    Private Function LoadIrisMatrix(path As String) As Double()
        Dim lines = File.ReadAllLines(path)
        Dim out(599) As Double
        Dim idx = 0
        For Each raw In lines
            Dim parts = raw.Split(","c)
            If parts.Length < 6 Then Continue For
            Dim v0 As Double
            If Not Double.TryParse(parts(1), NumberStyles.Float, CultureInfo.InvariantCulture, v0) Then Continue For
            out(idx * 4) = v0
            out(idx * 4 + 1) = Double.Parse(parts(2), CultureInfo.InvariantCulture)
            out(idx * 4 + 2) = Double.Parse(parts(3), CultureInfo.InvariantCulture)
            out(idx * 4 + 3) = Double.Parse(parts(4), CultureInfo.InvariantCulture)
            idx += 1
        Next
        If idx <> 150 Then Throw New InvalidOperationException("Expected 150 iris rows")
        Return out
    End Function

    Private Function ComputeLoss(v As Double(), w As Double(), h As Double(), m As Integer, n As Integer, k As Integer) As Double
        Dim acc As Double = 0.0
        For i As Integer = 0 To m - 1
            For j As Integer = 0 To n - 1
                Dim s As Double = 0.0
                For p As Integer = 0 To k - 1
                    s += w(i * k + p) * h(p * n + j)
                Next
                Dim d = v(i * n + j) - s
                acc += d * d
            Next
        Next
        Return 0.5 * acc
    End Function

    Sub Main(args As String())
        Dim csvPath As String = Path.Combine(AppContext.BaseDirectory, "bezdekIris.csv")
        If args.Length > 0 AndAlso Not String.IsNullOrWhiteSpace(args(0)) Then csvPath = args(0)
        If Not File.Exists(csvPath) Then
            Console.Error.WriteLine("Dataset not found: " & csvPath)
            Environment.Exit(2)
        End If
        Console.WriteLine("AXIOM NMF BCL demo (tensor-based Non-negative Matrix Factorization on Iris via NmfDemo API)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        Check("NMF BCL selfcheck", NmfDemoInterop.nmf_demo_selfcheck())

        ' 1. Exact rank-2 non-negative matrix V = W0 * H0.
        Dim v(8) As Double
        v(0) = 2.0 : v(1) = 1.0 : v(2) = 0.0
        v(3) = 4.0 : v(4) = 3.0 : v(5) = 2.0
        v(6) = 0.0 : v(7) = 3.0 : v(8) = 6.0
        Dim w(5) As Double
        Dim h(5) As Double
        Dim stats(4) As Double
        Dim ret = NmfDemoInterop.nmf_demo_fit_arrays(v, 3L, 3L, 2L, 3000L, 0.0, 42L, w, h, stats)
        Check("small NMF returns m=3", ret = 3L)
        CheckClose("small NMF stats m", stats(2), 3.0, 0.0)
        CheckClose("small NMF stats n", stats(3), 3.0, 0.0)
        CheckClose("small NMF stats k", stats(4), 2.0, 0.0)
        CheckClose("small NMF iterations", stats(1), 3000.0, 0.0)
        Check("small NMF loss small (< 1e-5)", stats(0) >= 0.0 AndAlso stats(0) < 1.0E-5)
        Dim nonneg = True
        For i As Integer = 0 To 5
            If w(i) < 0.0 OrElse h(i) < 0.0 Then nonneg = False
        Next
        Check("small NMF factors non-negative", nonneg)
        CheckClose("small NMF reported loss matches independent loss", stats(0), ComputeLoss(v, w, h, 3, 3, 2), 1.0E-12)
        Dim rec(8) As Double
        Check("small NMF reconstruct returns m=3", NmfDemoInterop.nmf_demo_reconstruct_arrays(w, h, 3L, 3L, 2L, rec) = 3L)
        Dim recOk = True
        Dim recNear = True
        For i As Integer = 0 To 8
            Dim s As Double = 0.0
            Dim row = i \ 3
            Dim col = i Mod 3
            For p As Integer = 0 To 1
                s += w(row * 2 + p) * h(p * 3 + col)
            Next
            If Math.Abs(rec(i) - s) > 1.0E-9 Then recOk = False
            If Math.Abs(rec(i) - v(i)) > 0.01 Then recNear = False
        Next
        Check("small NMF reconstruct matches W*H", recOk)
        Check("small NMF reconstruction close to V", recNear)

        ' Determinism: same seed/params gives identical factors.
        Dim w2(5) As Double
        Dim h2(5) As Double
        Dim stats2(4) As Double
        NmfDemoInterop.nmf_demo_fit_arrays(v, 3L, 3L, 2L, 3000L, 0.0, 42L, w2, h2, stats2)
        Dim deterministic = True
        For i As Integer = 0 To 5
            If w(i) <> w2(i) OrElse h(i) <> h2(i) Then deterministic = False
        Next
        Check("small NMF deterministic for same seed", deterministic)

        ' 2. Iris NMF: non-negativity, loss identity, more iterations reduce loss.
        Dim iris = LoadIrisMatrix(csvPath)
        Dim wIris(449) As Double
        Dim hIris(11) As Double
        Dim sIris(4) As Double
        Dim irisRet = NmfDemoInterop.nmf_demo_iris_fit(csvPath, 3L, 100L, 0.0, 42L, wIris, hIris, sIris)
        Check("iris NMF returns m=150", irisRet = 150L)
        CheckClose("iris NMF stats n=4", sIris(3), 4.0, 0.0)
        CheckClose("iris NMF stats k=3", sIris(4), 3.0, 0.0)
        Dim irisNonneg = True
        For i As Integer = 0 To 449
            If wIris(i) < 0.0 Then irisNonneg = False
        Next
        For i As Integer = 0 To 11
            If hIris(i) < 0.0 Then irisNonneg = False
        Next
        Check("iris NMF factors non-negative", irisNonneg)
        CheckClose("iris NMF loss matches independent computation", sIris(0), ComputeLoss(iris, wIris, hIris, 150, 4, 3), 1.0E-9)

        Dim wShort(449) As Double
        Dim hShort(11) As Double
        Dim sShort(4) As Double
        NmfDemoInterop.nmf_demo_iris_fit(csvPath, 3L, 20L, 0.0, 42L, wShort, hShort, sShort)
        Check("iris NMF loss decreases with iterations", sIris(0) < sShort(0))
        CheckClose("iris NMF short run iterations", sShort(1), 20.0, 0.0)

        Dim wTol(449) As Double
        Dim hTol(11) As Double
        Dim sTol(4) As Double
        NmfDemoInterop.nmf_demo_iris_fit(csvPath, 2L, 1000L, 1.0E-4, 7L, wTol, hTol, sTol)
        Check("iris NMF tolerance early stop within max_iters", sTol(1) > 0.0 AndAlso sTol(1) <= 1000.0)
        Check("iris NMF tolerance loss finite", Not Double.IsNaN(sTol(0)) AndAlso Not Double.IsInfinity(sTol(0)))

        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "NMF: iris(k=3,100it) loss={0:R}, iterations={1:R}, small(k=2,3000it) loss={2:R}", sIris(0), sIris(1), stats(0)))
        Console.WriteLine()
        Console.WriteLine("Nmf BCL demo checks: " & _checks & ", failures: " & _failures)
        If _failures > 0 Then Environment.Exit(1)
    End Sub
End Module
