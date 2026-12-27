using System;
using System.Globalization;
using System.Linq;
using System.Numerics;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;

namespace Axiom.DotNetHost.Managed;

/// <summary>
/// BCL bridge resolved by the AXIOM .NET host through hostfxr/load_assembly_and_get_function_pointer.
/// Every entry point is public static [UnmanagedCallersOnly] and uses AXIOM's closure word ABI:
/// <c>long Method(IntPtr closure, long word0, long word1, ...)</c>
/// (Int = i64, Bool = 0/1, F64 = IEEE bits in i64, Str = UTF-8 <c>const char*</c> in i64).
/// Returned strings are allocated with <see cref="Marshal.StringToCoTaskMemUTF8"/>; AXIOM strings are
/// immutable and process-lifetime, so the buffers intentionally live for the process lifetime.
/// </summary>
public static class Bridge
{
    private static string FromUtf8(long ptr)
        => ptr == 0 ? string.Empty : (Marshal.PtrToStringUTF8(new IntPtr(ptr)) ?? string.Empty);

    private static long ToUtf8(string text)
        => Marshal.StringToCoTaskMemUTF8(text ?? string.Empty).ToInt64();

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Framework(IntPtr closure)
        => ToUtf8($"{RuntimeInformation.FrameworkDescription}|{Environment.Version}|{RuntimeInformation.ProcessArchitecture}");

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Sqrt(IntPtr closure, long bits)
        => BitConverter.DoubleToInt64Bits(Math.Sqrt(BitConverter.Int64BitsToDouble(bits)));

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Upper(IntPtr closure, long textPtr)
        => ToUtf8(FromUtf8(textPtr).ToUpperInvariant());

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Join(IntPtr closure, long sepPtr, long aPtr, long bPtr, long cPtr)
        => ToUtf8(string.Join(FromUtf8(sepPtr), FromUtf8(aPtr), FromUtf8(bPtr), FromUtf8(cPtr)));

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long Sha256Hex(IntPtr closure, long textPtr)
        => ToUtf8(Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(FromUtf8(textPtr)))).ToLowerInvariant());

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long BigFactorial(IntPtr closure, long n)
    {
        var acc = BigInteger.One;
        for (long i = 2; i <= n; i++)
        {
            acc *= i;
        }
        return ToUtf8(acc.ToString(CultureInfo.InvariantCulture));
    }

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long JsonArraySum(IntPtr closure, long jsonPtr)
    {
        using var doc = JsonDocument.Parse(FromUtf8(jsonPtr));
        long sum = 0;
        foreach (var item in doc.RootElement.EnumerateArray())
        {
            sum += item.GetInt64();
        }
        return sum;
    }

    [UnmanagedCallersOnly(CallConvs = new[] { typeof(CallConvCdecl) })]
    public static long LinqEvenSquareSum(IntPtr closure, long n)
        => Enumerable.Range(1, (int)n).Where(x => (x & 1) == 0).Sum(x => (long)x * x);
}
