#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""Differential oracle for AXIOM numeric semantics.

Compares compiled `axc run` results against a Python reference model
(Python int / fractions.Fraction).  Default groups cover euclid, arithmetic,
fixed-width, bignum and rat semantics; the `bignum` and `rat` groups are
enabled by default now that arbitrary-precision Int and exact Rat are wired
into the compiler.

Usage:
    python tools/oracle-diff.py [--axc path/to/axc.exe] [--groups euclid,arithmetic,fixed]
    python tools/oracle-diff.py --groups all
"""
from __future__ import print_function

import argparse
import os
import random
import subprocess
import sys
import tempfile

try:
    from fractions import Fraction
except Exception:  # pragma: no cover
    Fraction = None


ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_AXC = os.path.join(ROOT, "dist", "bin", "axc.exe" if os.name == "nt" else "axc")


def run_program(axc, source, workdir, name):
    path = os.path.join(workdir, name + ".axm")
    with open(path, "w") as f:
        f.write(source)
    proc = subprocess.Popen([axc, "run", path], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    out, err = proc.communicate()
    if not isinstance(out, str):
        out = out.decode("utf-8", "replace")
    if not isinstance(err, str):
        err = err.decode("utf-8", "replace")
    return proc.returncode, out, err


def euclid_divmod(a, b):
    """Euclidean division: a = b*q + r, 0 <= r < |b|."""
    if b == 0:
        raise ZeroDivisionError
    ab = abs(b)
    r = a % ab
    q = (a - r) // b
    return q, r


def group_euclid(axc, workdir):
    rng = random.Random(20261229)
    pairs = [
        (0, 1), (0, -1), (5, 3), (-5, 3), (5, -3), (-5, -3),
        (-7, 3), (7, -3), (-7, -3), (7, 3), (1, -1), (-1, -1),
        (-1, 1), (123456, 97), (-123456, 97), (123456, -97), (-123456, -97),
    ]
    for _ in range(60):
        a = rng.randint(-100000, 100000)
        b = rng.randint(-1000, 1000)
        if b == 0:
            b = 7
        pairs.append((a, b))

    source = []
    expected = []
    for a, b in pairs:
        q, r = euclid_divmod(a, b)
        source.append("(println (div %d %d))" % (a, b))
        source.append("(println (mod %d %d))" % (a, b))
        expected.append(str(q))
        expected.append(str(r))

    code, out, err = run_program(axc, "\n".join(source) + "\n", workdir, "euclid")
    if code != 0:
        return False, "compile/run failed (exit %d): %s" % (code, err.strip()[:300])
    actual = [line.strip() for line in out.splitlines() if line.strip() != ""]
    if actual != expected:
        for i, (got, want) in enumerate(zip(actual, expected)):
            if got != want:
                return False, "mismatch at line %d: got %r expected %r" % (i + 1, got, want)
        return False, "line count mismatch: got %d expected %d" % (len(actual), len(expected))
    return True, "%d div/mod pairs match Python Euclidean model" % len(pairs)


def group_arithmetic(axc, workdir):
    rng = random.Random(20261230)
    cases = []
    # (expression, expected integer)
    for _ in range(80):
        a = rng.randint(-1000000, 1000000)
        b = rng.randint(-1000000, 1000000)
        c = rng.randint(-1000, 1000)
        cases.append(("(+ %d %d)" % (a, b), a + b))
        cases.append(("(- %d %d)" % (a, b), a - b))
        cases.append(("(* %d %d)" % (a, b), a * b))
        cases.append(("(neg %d)" % a, -a))
        cases.append(("(abs %d)" % a, abs(a)))
        cases.append(("(if (< %d %d) 1 0)" % (a, b), 1 if a < b else 0))
        cases.append(("(if (= %d %d) 1 0)" % (a, b), 1 if a == b else 0))
        if c != 0:
            cases.append(("(min %d %d)" % (a, b), min(a, b)))
            cases.append(("(max %d %d)" % (a, b), max(a, b)))
            cases.append(("(if (even? %d) 1 0)" % a, 1 if a % 2 == 0 else 0))
            cases.append(("(pow %d 3)" % (a % 100), (a % 100) ** 3))

    source = []
    expected = []
    for expr, want in cases:
        source.append("(println %s)" % expr)
        expected.append(str(want))

    code, out, err = run_program(axc, "\n".join(source) + "\n", workdir, "arith")
    if code != 0:
        return False, "compile/run failed (exit %d): %s" % (code, err.strip()[:300])
    actual = [line.strip() for line in out.splitlines() if line.strip() != ""]
    if actual != expected:
        for i, (got, want) in enumerate(zip(actual, expected)):
            if got != want:
                return False, "case %d %s: got %r expected %r" % (i + 1, cases[i][0], got, want)
        return False, "line count mismatch: got %d expected %d" % (len(actual), len(expected))
    return True, "%d arithmetic/comparison cases match Python int model" % len(cases)


def group_fixed(axc, workdir):
    # (name, source, expected_exit_zero, expected_stdout_line or expected trap code substring)
    cases = [
        ("i8_ok", "(println (toInt (+ 100i8 20i8)))", True, "120"),
        ("i8_add_overflow", "(println (toInt (+ 127i8 1i8)))", False, "E1004"),
        ("i8_sub_overflow", "(println (toInt (- -128i8 1i8)))", False, "E1004"),
        ("i8_mul_overflow", "(println (toInt (* 16i8 8i8)))", False, "E1004"),
        ("i8_neg_overflow", "(println (toInt (neg -128i8)))", False, "E1004"),
        ("i8_abs_overflow", "(println (toInt (abs -128i8)))", False, "E1004"),
        ("i8_div_min", "(println (toInt (div -128i8 -1i8)))", False, "E1004"),
        ("u8_ok", "(println (toInt (+ 200u8 50u8)))", True, "250"),
        ("u8_add_overflow", "(println (toInt (+ 200u8 60u8)))", False, "E1004"),
        ("u8_sub_overflow", "(println (toInt (- 1u8 2u8)))", False, "E1004"),
        ("u8_mul_overflow", "(println (toInt (* 16u8 16u8)))", False, "E1004"),
        ("div_zero", "(println (div 1 0))", False, "E1003"),
        ("mod_zero", "(println (mod 1 0))", False, "E1003"),
        ("mod_min_ok", "(println (toInt (mod -128i8 -1i8)))", False, "E1004"),
        ("i16_ok", "(println (toInt (+ 30000i16 2000i16)))", True, "32000"),
        ("i16_overflow", "(println (toInt (+ 32767i16 1i16)))", False, "E1004"),
        ("i32_overflow", "(println (toInt (* 100000i32 100000i32)))", False, "E1004"),
    ]
    failures = []
    for name, line, expect_ok, marker in cases:
        code, out, err = run_program(axc, line + "\n", workdir, "fixed_" + name)
        if expect_ok:
            if code != 0 or out.strip() != marker:
                failures.append("%s: want exit 0 / %r, got exit %d / %r %r" %
                                (name, marker, code, out.strip(), err.strip()[:120]))
        else:
            if code == 0 or marker not in err:
                failures.append("%s: want trap %s, got exit %d / %r" %
                                (name, marker, code, err.strip()[:120]))
    if failures:
        return False, "; ".join(failures)
    return True, "%d fixed-width/trap cases match specification" % len(cases)


def group_bignum(axc, workdir):
    values = [
        (123456789012345678901234567890, 987654321098765432109876543210),
        (2 ** 100, 3 ** 60),
        (-(2 ** 96), 7 ** 30),
    ]
    source = []
    expected = []
    for a, b in values:
        for expr, want in [
            ("(+ %d %d)" % (a, b), a + b),
            ("(- %d %d)" % (a, b), a - b),
            ("(* %d %d)" % (a, b), a * b),
            ("(div %d %d)" % (a, b), euclid_divmod(a, b)[0]),
            ("(mod %d %d)" % (a, b), euclid_divmod(a, b)[1]),
        ]:
            source.append("(println %s)" % expr)
            expected.append(str(want))
    code, out, err = run_program(axc, "\n".join(source) + "\n", workdir, "bignum")
    if code != 0:
        return False, "not available yet (exit %d): %s" % (code, err.strip()[:200])
    actual = [line.strip() for line in out.splitlines() if line.strip() != ""]
    if actual != expected:
        return False, "bignum mismatch"
    return True, "%d arbitrary-precision cases match Python int model" % len(expected)


def group_rat(axc, workdir):
    if Fraction is None:
        return False, "fractions module unavailable in this Python"
    cases = [
        ("(println (/ 1 3))", "1/3"),
        ("(println (+ (/ 1 3) (/ 1 6)))", "1/2"),
        ("(println (/ 4 2))", "2"),
        ("(println (* (/ 2 3) (/ 3 4)))", "1/2"),
        ("(println (toF64 (/ 1 8)))", "0.125"),
        ("(println (floor (/ 7 3)))", "2"),
        ("(println (ceil (/ 7 3)))", "3"),
        ("(println (round (/ 5 2)))", "2"),
    ]
    source = "\n".join(c[0] for c in cases) + "\n"
    expected = [c[1] for c in cases]
    code, out, err = run_program(axc, source, workdir, "rat")
    if code != 0:
        return False, "not available yet (exit %d): %s" % (code, err.strip()[:200])
    actual = [line.strip() for line in out.splitlines() if line.strip() != ""]
    if actual != expected:
        return False, "rat mismatch: got %r expected %r" % (actual, expected)
    return True, "%d exact-Rat cases match Python fractions" % len(cases)


GROUPS = {
    "euclid": group_euclid,
    "arithmetic": group_arithmetic,
    "fixed": group_fixed,
    "bignum": group_bignum,
    "rat": group_rat,
}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--axc", default=DEFAULT_AXC, help="path to axc executable")
    parser.add_argument("--groups", default="euclid,arithmetic,fixed,bignum,rat",
                        help="comma-separated groups (default: euclid,arithmetic,fixed,bignum,rat; use 'all' for all)")
    args = parser.parse_args(argv)

    if not os.path.exists(args.axc):
        print("axc not found at %s (build src/Axc or pass --axc)" % args.axc)
        return 2
    if args.groups == "all":
        names = list(GROUPS.keys())
    else:
        names = [n.strip() for n in args.groups.split(",") if n.strip()]
    unknown = [n for n in names if n not in GROUPS]
    if unknown:
        print("unknown group(s): %s" % ", ".join(unknown))
        return 2

    workdir = tempfile.mkdtemp(prefix="axm-oracle-")
    failed = 0
    try:
        for name in names:
            ok, message = GROUPS[name](args.axc, workdir)
            print("%s %s: %s" % ("PASS" if ok else "FAIL", name, message))
            if not ok:
                failed += 1
    finally:
        try:
            for f in os.listdir(workdir):
                os.remove(os.path.join(workdir, f))
            os.rmdir(workdir)
        except OSError:
            pass
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
