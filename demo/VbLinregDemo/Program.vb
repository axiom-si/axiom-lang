Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.Linreg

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

    ' Independent Gaussian elimination with partial pivoting.
    Private Function SolveLinear(a As Double(,), b As Double(), n As Integer) As Double()
        Dim m(n - 1, n) As Double
        For i As Integer = 0 To n - 1
            For j As Integer = 0 To n - 1
                m(i, j) = a(i, j)
            Next
            m(i, n) = b(i)
        Next
        For col As Integer = 0 To n - 1
            Dim piv As Integer = col
            Dim best As Double = Math.Abs(m(col, col))
            For r As Integer = col + 1 To n - 1
                Dim v = Math.Abs(m(r, col))
                If v > best Then
                    best = v
                    piv = r
                End If
            Next
            If best < 1.0E-14 Then Throw New Exception("singular matrix")
            If piv <> col Then
                For c As Integer = col To n
                    Dim tmp = m(col, c)
                    m(col, c) = m(piv, c)
                    m(piv, c) = tmp
                Next
            End If
            For r As Integer = col + 1 To n - 1
                Dim f = m(r, col) / m(col, col)
                For c As Integer = col To n
                    m(r, c) -= f * m(col, c)
                Next
            Next
        Next
        Dim x(n - 1) As Double
        For i As Integer = n - 1 To 0 Step -1
            Dim s = m(i, n)
            For j As Integer = i + 1 To n - 1
                s -= m(i, j) * x(j)
            Next
            x(i) = s / m(i, i)
        Next
        Return x
    End Function

    Private Function FitMultiple(x As Double(,), y As Double(), n As Integer, p As Integer, ridge As Double) As Double()
        ' design matrix with intercept as first column
        Dim q = p + 1
        Dim xtx(q - 1, q - 1) As Double
        Dim xty(q - 1) As Double
        For i As Integer = 0 To n - 1
            Dim row(q - 1) As Double
            row(0) = 1.0
            For j As Integer = 0 To p - 1
                row(j + 1) = x(i, j)
            Next
            For a As Integer = 0 To q - 1
                xty(a) += row(a) * y(i)
                For b As Integer = 0 To q - 1
                    xtx(a, b) += row(a) * row(b)
                Next
            Next
        Next
        For a As Integer = 1 To q - 1
            xtx(a, a) += ridge
        Next
        Return SolveLinear(xtx, xty, q)
    End Function

    Private Function R2AndRmse(y As Double(), fitted As Double(), n As Integer) As Double()
        Dim ybar As Double = 0.0
        For i As Integer = 0 To n - 1
            ybar += y(i)
        Next
        ybar /= CDbl(n)
        Dim sst As Double = 0.0
        Dim sse As Double = 0.0
        For i As Integer = 0 To n - 1
            Dim d1 = y(i) - ybar
            Dim d2 = y(i) - fitted(i)
            sst += d1 * d1
            sse += d2 * d2
        Next
        Dim r2 As Double = If(sst <= 1.0E-15, If(sse <= 1.0E-15, 1.0, 0.0), 1.0 - sse / sst)
        Return New Double() {r2, Math.Sqrt(sse / CDbl(n))}
    End Function

    Sub Main(args As String())
        Dim csvPath As String = Path.Combine(AppContext.BaseDirectory, "bezdekIris.csv")
        If args.Length > 0 AndAlso Not String.IsNullOrWhiteSpace(args(0)) Then csvPath = args(0)
        If Not File.Exists(csvPath) Then
            Console.Error.WriteLine("Dataset not found: " & csvPath)
            Environment.Exit(2)
        End If
        Console.WriteLine("AXIOM linear fitting BCL demo (least-squares regression on Iris via LinregDemo API)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        Check("Linreg BCL selfcheck", LinregDemoInterop.linreg_demo_selfcheck())

        ' 1. Simple linear regression exact y = 1.5 + 2.5x.
        Dim xs(4) As Double
        Dim ys(4) As Double
        For i As Integer = 0 To 4
            xs(i) = CDbl(i)
            ys(i) = 1.5 + 2.5 * CDbl(i)
        Next
        Dim simple(2) As Double
        Check("simple returns n=5", LinregDemoInterop.linreg_demo_simple_arrays(xs, ys, 5L, simple) = 5L)
        CheckClose("simple intercept 1.5", simple(0), 1.5, 1.0E-12)
        CheckClose("simple slope 2.5", simple(1), 2.5, 1.0E-12)
        CheckClose("simple r2 1.0", simple(2), 1.0, 1.0E-12)

        ' 2. Multiple regression with intercept: y = 1 + 2*x1 - 3*x2.
        Dim xm(7) As Double
        xm(0) = 1.0 : xm(1) = 2.0
        xm(2) = 3.0 : xm(3) = 1.0
        xm(4) = 2.0 : xm(5) = 4.0
        xm(6) = 5.0 : xm(7) = 0.0
        Dim ym(3) As Double
        ym(0) = -3.0 : ym(1) = 4.0 : ym(2) = -7.0 : ym(3) = 11.0
        Dim beta(2) As Double
        Dim fitted(3) As Double
        Dim stats(1) As Double
        Check("fit returns n=4", LinregDemoInterop.linreg_demo_fit_arrays(xm, ym, 4L, 2L, 0.0, beta, fitted, stats) = 4L)
        CheckClose("fit intercept 1", beta(0), 1.0, 1.0E-10)
        CheckClose("fit beta1 2", beta(1), 2.0, 1.0E-10)
        CheckClose("fit beta2 -3", beta(2), -3.0, 1.0E-10)
        For i As Integer = 0 To 3
            CheckClose("fit fitted[" & i.ToString() & "]", fitted(i), ym(i), 1.0E-9)
        Next
        CheckClose("fit r2 1", stats(0), 1.0, 1.0E-12)
        CheckClose("fit rmse 0", stats(1), 0.0, 1.0E-9)

        Dim pred(3) As Double
        Check("predict returns n=4", LinregDemoInterop.linreg_demo_predict_arrays(xm, 4L, 2L, beta, pred) = 4L)
        Dim predOk = True
        For i As Integer = 0 To 3
            If Math.Abs(pred(i) - ym(i)) > 1.0E-9 Then predOk = False
        Next
        Check("predict matches fitted values", predOk)

        ' 3. Design-matrix least squares with explicit intercept column.
        Dim xd(11) As Double
        xd(0) = 1.0 : xd(1) = 1.0 : xd(2) = 2.0
        xd(3) = 1.0 : xd(4) = 3.0 : xd(5) = 1.0
        xd(6) = 1.0 : xd(7) = 2.0 : xd(8) = 4.0
        xd(9) = 1.0 : xd(10) = 5.0 : xd(11) = 0.0
        Dim betaD(2) As Double
        Dim fittedD(3) As Double
        Dim statsD(1) As Double
        Check("lstsq returns n=4", LinregDemoInterop.linreg_demo_lstsq_arrays(xd, ym, 4L, 3L, 0.0, betaD, fittedD, statsD) = 4L)
        CheckClose("lstsq beta0 1", betaD(0), 1.0, 1.0E-10)
        CheckClose("lstsq beta1 2", betaD(1), 2.0, 1.0E-10)
        CheckClose("lstsq beta2 -3", betaD(2), -3.0, 1.0E-10)
        CheckClose("lstsq r2 1", statsD(0), 1.0, 1.0E-12)

        ' 4. Ridge regression compared with an independent normal-equation solver.
        Dim xr(11) As Double
        xr(0) = 1.0 : xr(1) = 0.0
        xr(2) = 0.0 : xr(3) = 1.0
        xr(4) = 2.0 : xr(5) = 1.0
        xr(6) = 1.0 : xr(7) = 2.0
        xr(8) = 3.0 : xr(9) = 1.0
        xr(10) = 2.0 : xr(11) = 3.0
        Dim yr(5) As Double
        yr(0) = 2.3 : yr(1) = 0.7 : yr(2) = 6.9 : yr(3) = 4.4 : yr(4) = 9.2 : yr(5) = 5.8
        Dim betaR(2) As Double
        Dim fittedR(5) As Double
        Dim statsR(1) As Double
        Dim ridge As Double = 0.5
        LinregDemoInterop.linreg_demo_fit_arrays(xr, yr, 6L, 2L, ridge, betaR, fittedR, statsR)
        Dim xr2(5, 1) As Double
        For i As Integer = 0 To 5
            xr2(i, 0) = xr(i * 2)
            xr2(i, 1) = xr(i * 2 + 1)
        Next
        Dim betaExp = FitMultiple(xr2, yr, 6, 2, ridge)
        Dim fittedExp(5) As Double
        For i As Integer = 0 To 5
            fittedExp(i) = betaExp(0) + betaExp(1) * xr2(i, 0) + betaExp(2) * xr2(i, 1)
        Next
        Dim statsExp = R2AndRmse(yr, fittedExp, 6)
        Dim ridgeOk = True
        For i As Integer = 0 To 2
            If Math.Abs(betaR(i) - betaExp(i)) > 1.0E-10 Then ridgeOk = False
        Next
        For i As Integer = 0 To 5
            If Math.Abs(fittedR(i) - fittedExp(i)) > 1.0E-9 Then ridgeOk = False
        Next
        Check("ridge beta/fitted match independent solver", ridgeOk)
        CheckClose("ridge r2 matches independent", statsR(0), statsExp(0), 1.0E-12)
        CheckClose("ridge rmse matches independent", statsR(1), statsExp(1), 1.0E-12)

        ' 5. Polynomial fit y = 1 - 2x + 0.5x^2.
        Dim xp(5) As Double
        Dim yp(5) As Double
        For i As Integer = 0 To 5
            xp(i) = CDbl(i)
            yp(i) = 1.0 - 2.0 * CDbl(i) + 0.5 * CDbl(i) * CDbl(i)
        Next
        Dim coeff(2) As Double
        Dim pstats(1) As Double
        Check("polyfit returns n=6", LinregDemoInterop.linreg_demo_polyfit_arrays(xp, yp, 6L, 2L, coeff, pstats) = 6L)
        CheckClose("poly c0 1", coeff(0), 1.0, 1.0E-9)
        CheckClose("poly c1 -2", coeff(1), -2.0, 1.0E-9)
        CheckClose("poly c2 0.5", coeff(2), 0.5, 1.0E-9)
        CheckClose("poly r2 1", pstats(0), 1.0, 1.0E-12)
        CheckClose("poly rmse 0", pstats(1), 0.0, 1.0E-8)
        Dim pvals(5) As Double
        Check("polyval returns n=6", LinregDemoInterop.linreg_demo_polyval_arrays(xp, 6L, coeff, 2L, pvals) = 6L)
        Dim polyOk = True
        For i As Integer = 0 To 5
            If Math.Abs(pvals(i) - yp(i)) > 1.0E-8 Then polyOk = False
        Next
        Check("polyval matches y", polyOk)

        ' 6. Iris: simple regression D1 ~ D2 and multiple regression D1 ~ D2 + D3 + D4.
        Dim iris = LoadIris(csvPath)
        Dim simpleIris(2) As Double
        Check("iris simple returns n=150", LinregDemoInterop.linreg_demo_iris_simple(csvPath, 2L, 1L, simpleIris) = 150L)
        ' independent simple regression: y = col1 (D1), x = col2 (D2)
        Dim mx As Double = 0.0
        Dim my As Double = 0.0
        For i As Integer = 0 To 149
            mx += iris(i, 1)
            my += iris(i, 0)
        Next
        mx /= 150.0
        my /= 150.0
        Dim sxx As Double = 0.0
        Dim sxy As Double = 0.0
        Dim sst As Double = 0.0
        For i As Integer = 0 To 149
            Dim dx = iris(i, 1) - mx
            Dim dy = iris(i, 0) - my
            sxx += dx * dx
            sxy += dx * dy
            sst += dy * dy
        Next
        Dim bExp = sxy / sxx
        Dim aExp = my - bExp * mx
        Dim sse As Double = 0.0
        For i As Integer = 0 To 149
            Dim d = iris(i, 0) - (aExp + bExp * iris(i, 1))
            sse += d * d
        Next
        Dim r2Exp = 1.0 - sse / sst
        CheckClose("iris simple intercept", simpleIris(0), aExp, 1.0E-10)
        CheckClose("iris simple slope", simpleIris(1), bExp, 1.0E-10)
        CheckClose("iris simple r2", simpleIris(2), r2Exp, 1.0E-10)

        Dim betaIris(3) As Double
        Dim fittedIris(149) As Double
        Dim statsIris(1) As Double
        Check("iris multiple returns n=150", LinregDemoInterop.linreg_demo_iris_multiple(csvPath, 0.0, betaIris, fittedIris, statsIris) = 150L)
        Dim xi(149, 2) As Double
        Dim yi(149) As Double
        For i As Integer = 0 To 149
            xi(i, 0) = iris(i, 1)
            xi(i, 1) = iris(i, 2)
            xi(i, 2) = iris(i, 3)
            yi(i) = iris(i, 0)
        Next
        Dim betaIrisExp = FitMultiple(xi, yi, 150, 3, 0.0)
        Dim fittedIrisExp(149) As Double
        For i As Integer = 0 To 149
            fittedIrisExp(i) = betaIrisExp(0) + betaIrisExp(1) * xi(i, 0) + betaIrisExp(2) * xi(i, 1) + betaIrisExp(3) * xi(i, 2)
        Next
        Dim statsIrisExp = R2AndRmse(yi, fittedIrisExp, 150)
        Dim irisOk = True
        For i As Integer = 0 To 3
            If Math.Abs(betaIris(i) - betaIrisExp(i)) > 1.0E-8 Then irisOk = False
        Next
        For i As Integer = 0 To 149
            If Math.Abs(fittedIris(i) - fittedIrisExp(i)) > 1.0E-7 Then irisOk = False
        Next
        Check("iris multiple beta/fitted match independent solver", irisOk)
        CheckClose("iris multiple r2 matches independent", statsIris(0), statsIrisExp(0), 1.0E-10)
        CheckClose("iris multiple rmse matches independent", statsIris(1), statsIrisExp(1), 1.0E-10)

        Console.WriteLine(String.Format(CultureInfo.InvariantCulture, "Linreg: iris simple a={0:R}, b={1:R}, r2={2:R}; iris multiple beta=[{3:R}, {4:R}, {5:R}, {6:R}], r2={7:R}, rmse={8:R}", simpleIris(0), simpleIris(1), simpleIris(2), betaIris(0), betaIris(1), betaIris(2), betaIris(3), statsIris(0), statsIris(1)))
        Console.WriteLine()
        Console.WriteLine("Linreg BCL demo checks: " & _checks & ", failures: " & _failures)
        If _failures > 0 Then Environment.Exit(1)
    End Sub
End Module
