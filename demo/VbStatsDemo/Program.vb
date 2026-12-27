Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Globalization
Imports System.IO
Imports Axiom.Demo.Stats

Module Program
    Private _checks As Integer
    Private _failures As Integer

    Sub Main(args As String())
        Dim csvPath As String = Path.Combine(AppContext.BaseDirectory, "bezdekIris.csv")
        If args.Length > 0 AndAlso Not String.IsNullOrWhiteSpace(args(0)) Then
            csvPath = args(0)
        End If
        If Not File.Exists(csvPath) Then
            Console.Error.WriteLine("Dataset not found: " & csvPath)
            Environment.Exit(2)
        End If

        Console.WriteLine("AXIOM Stats BCL demo (t-tests + BH FDR via StatsDemo API)")
        Console.WriteLine("Dataset: " & Path.GetFullPath(csvPath))

        ' 1. Direct t-distribution p-values (t=2, df=10; and t=-2 for one-sided symmetry).
        Dim pBuf(2) As Double
        StatsDemoInterop.stats_demo_pvalues(2.0, 10.0, pBuf)
        CheckRel("p_two(2,10)", pBuf(0), 0.07338803477074006, 1.0E-8)
        CheckRel("p_one_upper(2,10)", pBuf(1), 0.03669401738537003, 1.0E-8)
        StatsDemoInterop.stats_demo_pvalues(-2.0, 10.0, pBuf)
        CheckRel("p_two(-2,10)", pBuf(0), 0.07338803477074006, 1.0E-8)
        CheckRel("p_one_upper(-2,10)", pBuf(1), 0.96330598261463, 1.0E-8)

        ' 2. CSV/DataFrame group t-test helper: setosa vs versicolor, feature D1 (col 1) by class (col 5).
        Dim res(2) As Double
        Check("t_test_csv called (Student)", StatsDemoInterop.stats_demo_t_test_csv(csvPath, 1L, 5L, "Iris-setosa", "Iris-versicolor", True, res) = True)
        CheckRel("student t D1", res(0), -10.5209862675491, 1.0E-10)
        CheckRel("student p D1", res(1), 8.98523503748666E-18, 1.0E-6)
        CheckClose("student df D1", res(2), 98.0, 1.0E-12)

        Check("t_test_csv called (Welch)", StatsDemoInterop.stats_demo_t_test_csv(csvPath, 1L, 5L, "Iris-setosa", "Iris-versicolor", False, res) = True)
        CheckRel("welch t D1", res(0), -10.5209862675491, 1.0E-10)
        CheckRel("welch p D1", res(1), 3.74674261398369E-17, 1.0E-6)
        CheckClose("welch df D1", res(2), 86.5380017976549, 1.0E-9)

        ' 3. Explicit DataFrame API + Stats BCL: 4 feature Student t-tests setosa vs versicolor.
        Dim feat(11) As Double
        Dim featCount = StatsDemoInterop.stats_demo_feature_ttests(csvPath, "Iris-setosa", "Iris-versicolor", True, feat)
        Check("feature_ttests returns 12 values", featCount = 12L)
        Dim expStudentT As Double() = {-10.5209862675491, 9.45497584812861, -39.4927193915381, -34.0803415435772}
        Dim expStudentP As Double() = {8.98523503748666E-18, 1.8452599454768E-15, 5.40491051344173E-62, 3.83109538824813E-56}
        For c As Integer = 0 To 3
            CheckRel("feature D" & (c + 1) & " t", feat(c * 3 + 0), expStudentT(c), 1.0E-10)
            CheckRel("feature D" & (c + 1) & " p", feat(c * 3 + 1), expStudentP(c), 1.0E-6)
            CheckClose("feature D" & (c + 1) & " df", feat(c * 3 + 2), 98.0, 1.0E-12)
        Next

        ' 4. Welch variant of feature tests (check fractional df for all 4 features).
        Dim featW(11) As Double
        StatsDemoInterop.stats_demo_feature_ttests(csvPath, "Iris-setosa", "Iris-versicolor", False, featW)
        Dim expWelchDf As Double() = {86.5380017976549, 94.6977736612371, 62.1397678955388, 74.7546945494692}
        Dim expWelchP As Double() = {3.74674261398369E-17, 2.48422789574749E-15, 9.93443295758752E-46, 2.71700778263492E-47}
        For c As Integer = 0 To 3
            CheckRel("welch D" & (c + 1) & " t", featW(c * 3 + 0), expStudentT(c), 1.0E-10)
            CheckRel("welch D" & (c + 1) & " p", featW(c * 3 + 1), expWelchP(c), 1.0E-6)
            CheckClose("welch D" & (c + 1) & " df", featW(c * 3 + 2), expWelchDf(c), 1.0E-9)
        Next

        ' 5. One-sample t-tests (whole column D1 of all 150 samples).
        Dim one(2) As Double
        Check("one_sample all D1 vs 5.0", StatsDemoInterop.stats_demo_one_sample(csvPath, 1L, 5.0, one) = True)
        CheckRel("one_sample t all vs 5.0", one(0), 12.473257146694774, 1.0E-10)
        CheckRel("one_sample p all vs 5.0", one(1), 6.670742299801295E-25, 1.0E-6)
        CheckClose("one_sample df all vs 5.0", one(2), 149.0, 1.0E-12)
        Check("one_sample all D1 vs 5.5", StatsDemoInterop.stats_demo_one_sample(csvPath, 1L, 5.5, one) = True)
        CheckRel("one_sample t all vs 5.5", one(0), 5.078045399642548, 1.0E-10)
        CheckRel("one_sample p all vs 5.5", one(1), 1.123111950833998E-06, 1.0E-6)
        CheckClose("one_sample df all vs 5.5", one(2), 149.0, 1.0E-12)

        ' 6. Paired t-tests (whole columns, all 150 samples).
        Dim pairRes(2) As Double
        Check("paired all D1 vs D2", StatsDemoInterop.stats_demo_paired(csvPath, 1L, 2L, pairRes) = True)
        CheckRel("paired t all D1 vs D2", pairRes(0), 34.81519257082819, 1.0E-10)
        CheckRel("paired p all D1 vs D2", pairRes(1), 1.84955373479873E-73, 1.0E-6)
        CheckClose("paired df all D1 vs D2", pairRes(2), 149.0, 1.0E-12)

        Check("paired all D1 vs D3", StatsDemoInterop.stats_demo_paired(csvPath, 1L, 3L, pairRes) = True)
        CheckRel("paired t all", pairRes(0), 22.81321951765913, 1.0E-10)
        CheckRel("paired p all", pairRes(1), 1.7996292277334793E-50, 1.0E-6)
        CheckClose("paired df all", pairRes(2), 149.0, 1.0E-12)

        ' 7. 12 pairwise Student t-tests (3 class pairs x 4 features) + Benjamini-Hochberg FDR.
        Dim fdrBuf(23) As Double
        Dim testsCount = StatsDemoInterop.stats_demo_pairwise_fdr(csvPath, True, fdrBuf)
        Check("pairwise_fdr returns 12 tests", testsCount = 12L)
        Dim expP As Double() = {
            8.98523503748666E-18, 1.8452599454768E-15, 5.40491051344173E-62, 3.83109538824813E-56,
            6.89254606067363E-28, 4.24635538184453E-09, 1.50480069924279E-71, 3.23037481843187E-65,
            1.72485630245478E-07, 0.00181910042388952, 3.17881954780623E-22, 2.23040907102492E-26
        }
        Dim expQ As Double() = {
            1.347785255623E-17, 2.46034659396906E-15, 2.16196420537669E-61, 1.14932861647444E-55,
            1.65421105456167E-27, 5.09562645821344E-09, 1.80576083909135E-70, 1.93822489105912E-64,
            1.88166142085976E-07, 0.00181910042388952, 5.4494049390964E-22, 4.46081814204984E-26
        }
        For i As Integer = 0 To 11
            CheckRel("pairwise p[" & i & "]", fdrBuf(i), expP(i), 1.0E-6)
            CheckRel("BH q[" & i & "]", fdrBuf(12 + i), expQ(i), 1.0E-6)
        Next

        ' 8. BH FDR on explicit p-values (checks sorting, tie/monotonic correction, original order).
        Dim pInput As Double() = {0.01, 0.04, 0.03, 0.002, 0.5}
        Dim qOut(4) As Double
        Dim qCount = StatsDemoInterop.stats_demo_fdr(pInput, 5L, qOut)
        Check("custom fdr returns 5", qCount = 5L)
        Dim expCustom As Double() = {0.025, 0.05, 0.05, 0.01, 0.5}
        For i As Integer = 0 To 4
            CheckCloseRel("custom BH q[" & i & "]", qOut(i), expCustom(i), 1.0E-12)
        Next

        Console.WriteLine()
        ' 9. Fisher exact test on 2x2 contingency tables.
        Dim fisherBuf(2) As Double
        Check("fisher(1,1,1,1) called", StatsDemoInterop.stats_demo_fisher(1L, 1L, 1L, 1L, fisherBuf))
        CheckRel("fisher(1,1,1,1) p2", fisherBuf(0), 1.0, 1.0E-9)
        CheckRel("fisher(1,1,1,1) pless", fisherBuf(1), 5.0 / 6.0, 1.0E-9)
        CheckRel("fisher(1,1,1,1) pgreater", fisherBuf(2), 5.0 / 6.0, 1.0E-9)
        Check("fisher(3,1,1,3) called", StatsDemoInterop.stats_demo_fisher(3L, 1L, 1L, 3L, fisherBuf))
        CheckRel("fisher(3,1,1,3) p2", fisherBuf(0), 17.0 / 35.0, 1.0E-9)
        CheckRel("fisher(3,1,1,3) pless", fisherBuf(1), 69.0 / 70.0, 1.0E-9)
        CheckRel("fisher(3,1,1,3) pgreater", fisherBuf(2), 17.0 / 70.0, 1.0E-9)
        Check("fisher(8,2,1,5) called", StatsDemoInterop.stats_demo_fisher(8L, 2L, 1L, 5L, fisherBuf))
        CheckRel("fisher(8,2,1,5) p2", fisherBuf(0), 0.03496503496503497, 1.0E-9)
        CheckRel("fisher(8,2,1,5) pless", fisherBuf(1), 0.9991258741258742, 1.0E-9)
        CheckRel("fisher(8,2,1,5) pgreater", fisherBuf(2), 0.024475524475524476, 1.0E-9)
        Check("fisher(10,0,0,10) called", StatsDemoInterop.stats_demo_fisher(10L, 0L, 0L, 10L, fisherBuf))
        CheckRel("fisher(10,0,0,10) p2", fisherBuf(0), 1.082508822446903E-05, 1.0E-9)
        CheckRel("fisher(10,0,0,10) pless", fisherBuf(1), 1.0, 1.0E-9)
        CheckRel("fisher(10,0,0,10) pgreater", fisherBuf(2), 5.412544112234515E-06, 1.0E-9)

        ' 10. F distribution p-values (closed-form cases d1=2) and variance-ratio F-test.
        Dim fBuf(4) As Double
        Check("f_pvalues(3,2,2) called", StatsDemoInterop.stats_demo_f_pvalues(3.0, 2.0, 2.0, fBuf))
        CheckRel("f upper(3;2,2)", fBuf(0), 0.25, 1.0E-9)
        CheckRel("f two-sided(3;2,2)", fBuf(1), 0.5, 1.0E-9)
        Check("f_pvalues(2,2,4) called", StatsDemoInterop.stats_demo_f_pvalues(2.0, 2.0, 4.0, fBuf))
        CheckRel("f upper(2;2,4)", fBuf(0), 0.25, 1.0E-9)
        CheckRel("f two-sided(2;2,4)", fBuf(1), 0.5, 1.0E-9)
        Check("f_pvalues(1,2,2) called", StatsDemoInterop.stats_demo_f_pvalues(1.0, 2.0, 2.0, fBuf))
        CheckRel("f upper(1;2,2)", fBuf(0), 0.5, 1.0E-9)
        CheckRel("f two-sided(1;2,2)", fBuf(1), 1.0, 1.0E-9)

        Dim fa As Double() = {1.0, 2.0, 3.0}
        Dim fb As Double() = {2.0, 4.0, 6.0}
        Dim ftBuf(4) As Double
        Check("f_test(1,2,3 vs 2,4,6) called", StatsDemoInterop.stats_demo_f_test(fa, 3L, fb, 3L, ftBuf))
        CheckRel("f_test f = 0.25", ftBuf(0), 0.25, 1.0E-9)
        CheckRel("f_test p_two = 0.4", ftBuf(1), 0.4, 1.0E-9)
        CheckRel("f_test p_upper = 0.8", ftBuf(2), 0.8, 1.0E-9)
        CheckClose("f_test df1 = 2", ftBuf(3), 2.0, 0.0)
        CheckClose("f_test df2 = 2", ftBuf(4), 2.0, 0.0)
        Check("f_test reversed called", StatsDemoInterop.stats_demo_f_test(fb, 3L, fa, 3L, ftBuf))
        CheckRel("f_test reversed f = 4", ftBuf(0), 4.0, 1.0E-9)
        CheckRel("f_test reversed p_two = 0.4", ftBuf(1), 0.4, 1.0E-9)
        CheckRel("f_test reversed p_upper = 0.2", ftBuf(2), 0.2, 1.0E-9)
        CheckClose("f_test reversed df1 = 2", ftBuf(3), 2.0, 0.0)
        CheckClose("f_test reversed df2 = 2", ftBuf(4), 2.0, 0.0)

        ' 11. Chi-square upper-tail p-values (closed-form df=2 and df=4 cases).
        Dim csBuf(2) As Double
        Check("chisq_pvalue(2,2) called", StatsDemoInterop.stats_demo_chisq_pvalue(2.0, 2.0, csBuf))
        CheckRel("chisq p(2;df=2) = exp(-1)", csBuf(0), 0.36787944117144233, 1.0E-9)
        Check("chisq_pvalue(4,4) called", StatsDemoInterop.stats_demo_chisq_pvalue(4.0, 4.0, csBuf))
        CheckRel("chisq p(4;df=4) = 3*exp(-2)", csBuf(0), 0.4060058497098381, 1.0E-9)
        Check("chisq_pvalue(0,3) called", StatsDemoInterop.stats_demo_chisq_pvalue(0.0, 3.0, csBuf))
        CheckRel("chisq p(0;df=3) = 1", csBuf(0), 1.0, 1.0E-9)

        ' 12. Chi-square goodness-of-fit test.
        Dim obs1 As Double() = {10.0, 20.0, 30.0}
        Dim exp1 As Double() = {20.0, 20.0, 20.0}
        Dim gofBuf(2) As Double
        Check("chisq_gof called", StatsDemoInterop.stats_demo_chisq_gof(obs1, 3L, exp1, 3L, gofBuf))
        CheckRel("gof chi2 = 10", gofBuf(0), 10.0, 1.0E-12)
        CheckRel("gof p = exp(-5)", gofBuf(1), 0.006737946999085467, 1.0E-9)
        CheckClose("gof df = 2", gofBuf(2), 2.0, 0.0)
        Dim obs2 As Double() = {18.0, 22.0, 20.0}
        Check("chisq_gof 2 called", StatsDemoInterop.stats_demo_chisq_gof(obs2, 3L, exp1, 3L, gofBuf))
        CheckRel("gof2 chi2 = 0.4", gofBuf(0), 0.4, 1.0E-12)
        CheckRel("gof2 p = exp(-0.2)", gofBuf(1), 0.8187307530779818, 1.0E-9)
        CheckClose("gof2 df = 2", gofBuf(2), 2.0, 0.0)

        ' 13. Chi-square test of independence on 2x2 and 2x3 contingency tables.
        Dim tbl2x2 As Double() = {10.0, 20.0, 30.0, 40.0}
        Dim indBuf(2) As Double
        Check("chisq_independence 2x2 called", StatsDemoInterop.stats_demo_chisq_independence(tbl2x2, 2L, 2L, indBuf))
        CheckRel("2x2 chi2 = 50/63", indBuf(0), 50.0 / 63.0, 1.0E-12)
        CheckRel("2x2 p = erfc(sqrt(25/126))", indBuf(1), 0.3729984836134872, 1.0E-9)
        CheckClose("2x2 df = 1", indBuf(2), 1.0, 0.0)
        Dim tbl2x3 As Double() = {10.0, 20.0, 30.0, 20.0, 10.0, 10.0}
        Check("chisq_independence 2x3 called", StatsDemoInterop.stats_demo_chisq_independence(tbl2x3, 2L, 3L, indBuf))
        CheckRel("2x3 chi2 = 475/36", indBuf(0), 475.0 / 36.0, 1.0E-12)
        CheckRel("2x3 p = exp(-475/72)", indBuf(1), 0.0013641520908486157, 1.0E-9)
        CheckClose("2x3 df = 2", indBuf(2), 2.0, 0.0)

        Console.WriteLine("Stats BCL demo checks: " & _checks & ", failures: " & _failures)
        If _failures > 0 Then Environment.Exit(1)
    End Sub

    Private Sub Check(name As String, condition As Boolean)
        _checks += 1
        If Not condition Then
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

    Private Sub CheckCloseRel(name As String, actual As Double, expected As Double, tol As Double)
        CheckClose(name, actual, expected, tol)
    End Sub
End Module
