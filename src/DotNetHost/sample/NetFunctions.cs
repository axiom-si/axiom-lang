using System;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;

namespace Axiom.DotNetHost.Sample;

/// <summary>
/// A separately compiled .NET class library whose public static [UnmanagedCallersOnly]
/// functions are called from AXIOM via hostfxr/load_assembly_and_get_function_pointer.
/// Signatures follow AXIOM's closure word ABI: (IntPtr closure, long word0, ...) -> long.
/// </summary>
public static class NetFunctions
{
    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Add(IntPtr closure, long a, long b) => a + b;

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Fibonacci(IntPtr closure, long n)
    {
        long a = 0, b = 1;
        for (long i = 0; i < n; i++)
        {
            long next = a + b;
            a = b;
            b = next;
        }
        return a;
    }

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Gcd(IntPtr closure, long a, long b)
    {
        a = Math.Abs(a);
        b = Math.Abs(b);
        while (b != 0)
        {
            long t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Mean3(IntPtr closure, long aBits, long bBits, long cBits)
    {
        double a = BitConverter.Int64BitsToDouble(aBits);
        double b = BitConverter.Int64BitsToDouble(bBits);
        double c = BitConverter.Int64BitsToDouble(cBits);
        return BitConverter.DoubleToInt64Bits((a + b + c) / 3.0);
    }

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Reverse(IntPtr closure, long textPtr)
    {
        string text = textPtr == 0 ? string.Empty : (Marshal.PtrToStringUTF8(new IntPtr(textPtr)) ?? string.Empty);
        char[] chars = text.ToCharArray();
        Array.Reverse(chars);
        return Marshal.StringToCoTaskMemUTF8(new string(chars)).ToInt64();
    }
}
