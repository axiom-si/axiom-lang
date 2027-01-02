/*
 * AXIOM standard library runtime (compiled once by clang and linked into every
 * AXIOM executable / DLL). Values crossing the LLVM boundary use uniform
 * 64-bit machine words; dynamic containers and boxed values are heap pointers.
 */
#if !defined(_WIN32) && !defined(_GNU_SOURCE)
#define _GNU_SOURCE
#endif
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <math.h>
#include <float.h>
#include <limits.h>
#include <wchar.h>

#if defined(_WIN32)
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#define AXM_EXPORT __declspec(dllexport)
#define AXM_CDECL __cdecl
#define AXM_STDCALL __stdcall
#else
#include <unistd.h>
#include <dlfcn.h>
#include <dirent.h>
#include <sys/stat.h>
#include <time.h>
#include <errno.h>
#define AXM_EXPORT __attribute__((visibility("default")))
#define AXM_CDECL
#define AXM_STDCALL
#endif

typedef struct { int64_t len; int64_t cap; int64_t* data; } AxVec;
typedef struct { int64_t len; int64_t cap; int64_t* data; void* cmp; } AxSet;
typedef struct { int64_t k; int64_t v; } AxEntry;
typedef struct { int64_t len; int64_t cap; AxEntry* data; void* cmp; } AxMap;
typedef struct AxCons { int64_t head; struct AxCons* tail; } AxCons;
typedef struct { int64_t len; int64_t* data; } AxTuple;
typedef struct { int64_t tag; int64_t val; } AxRes;

AXM_EXPORT void* axm_opt_some(int64_t word);
AXM_EXPORT int64_t axm_opt_get(void* box);
AXM_EXPORT void* axm_vec_new(int64_t cap);
AXM_EXPORT void axm_vec_push(void* vec, int64_t word);
AXM_EXPORT void* axm_map_new(void* cmp);
AXM_EXPORT void* axm_vec_new(int64_t cap);

AXM_EXPORT void axm_trap(const char* msg) {
    fprintf(stderr, "trap E1007: %s\n", msg ? msg : "unclassified trap");
    fflush(NULL);
    exit(1);
}

AXM_EXPORT void axm_trap_code(const char* code, const char* msg) {
    fprintf(stderr, "trap %s: %s\n", code ? code : "E0000", msg ? msg : "");
    fflush(NULL);
    exit(1);
}

/* ------------------------------------------------------------------ */
/* Checked fixed-width integer arithmetic (I8..I64 / U8..U64)          */
/* ------------------------------------------------------------------ */

static void axm_trap_overflow(void) {
    axm_trap_code("E1004", "integer overflow");
}

static __int128 axm_smin(int64_t bits) {
    return -((__int128)1 << (bits - 1));
}

static __int128 axm_smax(int64_t bits) {
    return (((__int128)1 << (bits - 1)) - 1);
}

static uint64_t axm_umax(int64_t bits) {
    if (bits >= 64) return UINT64_MAX;
    return ((uint64_t)1 << bits) - 1;
}

AXM_EXPORT int64_t axm_chk_add_s(int64_t a, int64_t b, int64_t bits) {
    __int128 r = (__int128)a + (__int128)b;
    if (r < axm_smin(bits) || r > axm_smax(bits)) axm_trap_overflow();
    return (int64_t)r;
}

AXM_EXPORT int64_t axm_chk_sub_s(int64_t a, int64_t b, int64_t bits) {
    __int128 r = (__int128)a - (__int128)b;
    if (r < axm_smin(bits) || r > axm_smax(bits)) axm_trap_overflow();
    return (int64_t)r;
}

AXM_EXPORT int64_t axm_chk_mul_s(int64_t a, int64_t b, int64_t bits) {
    __int128 r = (__int128)a * (__int128)b;
    if (r < axm_smin(bits) || r > axm_smax(bits)) axm_trap_overflow();
    return (int64_t)r;
}

AXM_EXPORT int64_t axm_chk_neg_s(int64_t a, int64_t bits) {
    __int128 r = -(__int128)a;
    if (r < axm_smin(bits) || r > axm_smax(bits)) axm_trap_overflow();
    return (int64_t)r;
}

AXM_EXPORT int64_t axm_chk_abs_s(int64_t a, int64_t bits) {
    __int128 r = a < 0 ? -(__int128)a : (__int128)a;
    if (r > axm_smax(bits)) axm_trap_overflow();
    return (int64_t)r;
}

AXM_EXPORT int64_t axm_chk_add_u(int64_t a, int64_t b, int64_t bits) {
    unsigned __int128 r = (unsigned __int128)(uint64_t)a + (uint64_t)b;
    if (r > axm_umax(bits)) axm_trap_overflow();
    return (int64_t)(uint64_t)r;
}

AXM_EXPORT int64_t axm_chk_sub_u(int64_t a, int64_t b, int64_t bits) {
    if ((uint64_t)a < (uint64_t)b) axm_trap_overflow();
    return (int64_t)((uint64_t)a - (uint64_t)b);
}

AXM_EXPORT int64_t axm_chk_mul_u(int64_t a, int64_t b, int64_t bits) {
    unsigned __int128 r = (unsigned __int128)(uint64_t)a * (uint64_t)b;
    if (r > axm_umax(bits)) axm_trap_overflow();
    return (int64_t)(uint64_t)r;
}

AXM_EXPORT int64_t axm_chk_neg_u(int64_t a, int64_t bits) {
    if ((uint64_t)a != 0) axm_trap_overflow();
    return 0;
}

AXM_EXPORT int64_t axm_chk_abs_u(int64_t a) {
    return a;
}

/* ------------------------------------------------------------------ */
/* Arbitrary-precision integers (Int handle = pointer bits in int64)   */
/* ------------------------------------------------------------------ */

typedef struct AxBigInt {
    int32_t sign;   /* -1, 0, +1 (0 only for zero, len=0) */
    int32_t len;    /* number of 32-bit limbs, no leading zero limb */
    uint32_t limbs[1];
} AxBigInt;

AXM_EXPORT void axm_sb_add_str(void* sb, const char* s);

/* Immutable singleton cache for small integers. Extending the cached range to
 * 2^26 - 1 keeps hot-loop index arithmetic (loop counters, offsets, products)
 * allocation-free: cache pages are filled lazily on first touch, so only
 * values actually used consume physical memory. Without this, every Int
 * operation producing a value above 1024 heap-allocates and - because the
 * runtime has no garbage collector - leaks for the lifetime of the process. */
#define AXM_SMALL_MIN (-128)
#define AXM_SMALL_MAX 67108863 /* 2^26 - 1 */
#define AXM_SMALL_SIZE (AXM_SMALL_MAX - AXM_SMALL_MIN + 1)
#define AXM_SMALL_PAGE_BITS 12
#define AXM_SMALL_PAGE (1 << AXM_SMALL_PAGE_BITS)
#define AXM_SMALL_PAGES ((AXM_SMALL_SIZE + AXM_SMALL_PAGE - 1) / AXM_SMALL_PAGE)
#define AXM_SMALL_EAGER_MAX 1024 /* eagerly filled range: [-128, 1024] */

static AxBigInt g_small[AXM_SMALL_SIZE];
static uint8_t g_small_page_ready[AXM_SMALL_PAGES];
static int g_small_ready = 0;

static void axm_big_fill_page(int64_t page) {
    int64_t start = page * AXM_SMALL_PAGE;
    int64_t end = start + AXM_SMALL_PAGE;
    if (end > AXM_SMALL_SIZE) end = AXM_SMALL_SIZE;
    for (int64_t i = start; i < end; ++i) {
        int64_t v = i + AXM_SMALL_MIN;
        AxBigInt* b = &g_small[i];
        b->len = (v == 0) ? 0 : 1;
        b->sign = (v > 0) ? 1 : (v < 0 ? -1 : 0);
        b->limbs[0] = (uint32_t)(v < 0 ? -v : v);
    }
    g_small_page_ready[page] = 1;
}

static AxBigInt* axm_small_entry(int64_t idx) {
    int64_t page = idx >> AXM_SMALL_PAGE_BITS;
    if (!g_small_page_ready[page]) axm_big_fill_page(page);
    return &g_small[idx];
}

static void axm_big_init_small(void) {
    if (g_small_ready) return;
    for (int64_t idx = 0; idx <= (AXM_SMALL_EAGER_MAX - AXM_SMALL_MIN); ++idx) {
        int64_t v = idx + AXM_SMALL_MIN;
        AxBigInt* b = &g_small[idx];
        b->len = (v == 0) ? 0 : 1;
        b->sign = (v > 0) ? 1 : (v < 0 ? -1 : 0);
        b->limbs[0] = (uint32_t)(v < 0 ? -v : v);
    }
    g_small_page_ready[0] = 1;
    g_small_page_ready[1] = 1;
    g_small_ready = 1;
}

static AxBigInt* axm_big_of(int64_t h) {
    axm_big_init_small();
    return (AxBigInt*)(uintptr_t)h;
}

static int64_t axm_big_handle(AxBigInt* b) {
    return (int64_t)(uintptr_t)b;
}

static int64_t axm_big_cached(int sign, uint64_t mag) {
    axm_big_init_small();
    if (sign >= 0 && mag <= (uint64_t)AXM_SMALL_MAX)
        return axm_big_handle(axm_small_entry((int64_t)mag - AXM_SMALL_MIN));
    if (sign < 0 && mag <= (uint64_t)(-AXM_SMALL_MIN))
        return axm_big_handle(axm_small_entry(-(int64_t)mag - AXM_SMALL_MIN));
    return axm_big_handle(&g_small[0 - AXM_SMALL_MIN]); /* zero placeholder; not used */
}

static AxBigInt* axm_big_alloc(int len) {
    size_t bytes = sizeof(AxBigInt) + (len > 1 ? (size_t)(len - 1) * sizeof(uint32_t) : 0);
    AxBigInt* b = (AxBigInt*)calloc(1, bytes);
    if (!b) axm_trap("out of memory");
    b->sign = 0;
    b->len = 0;
    return b;
}

static void axm_big_trim(AxBigInt* b) {
    while (b->len > 0 && b->limbs[b->len - 1] == 0) b->len--;
    if (b->len == 0) b->sign = 0;
}

static int64_t axm_big_wrap(AxBigInt* b) {
    axm_big_trim(b);
    if (b->len <= 1) {
        int64_t cached;
        if (b->sign >= 0 && b->limbs[0] <= (uint32_t)AXM_SMALL_MAX) {
            cached = axm_big_cached(1, b->limbs[0]); free(b); return cached;
        }
        if (b->sign < 0 && b->limbs[0] <= (uint32_t)(-AXM_SMALL_MIN)) {
            cached = axm_big_cached(-1, b->limbs[0]); free(b); return cached;
        }
    }
    return axm_big_handle(b);
}

static int64_t axm_big_from_mag(int sign, uint64_t mag) {
    axm_big_init_small();
    if (mag == 0) return axm_big_handle(&g_small[0 - AXM_SMALL_MIN]);
    if (sign > 0 && mag <= (uint64_t)AXM_SMALL_MAX)
        return axm_big_handle(axm_small_entry((int64_t)mag - AXM_SMALL_MIN));
    if (sign < 0 && mag <= (uint64_t)(-AXM_SMALL_MIN))
        return axm_big_handle(axm_small_entry(-(int64_t)mag - AXM_SMALL_MIN));
    AxBigInt* b = axm_big_alloc(mag > 0xFFFFFFFFULL ? 2 : 1);
    b->limbs[0] = (uint32_t)(mag & 0xFFFFFFFFULL);
    b->len = 1;
    if (mag > 0xFFFFFFFFULL) { b->limbs[1] = (uint32_t)(mag >> 32); b->len = 2; }
    b->sign = sign;
    return axm_big_handle(b);
}

AXM_EXPORT int64_t axm_int_from_i64(int64_t v) {
    if (v == 0) { axm_big_init_small(); return axm_big_handle(&g_small[128]); }
    if (v > 0) return axm_big_from_mag(1, (uint64_t)v);
    uint64_t mag = (uint64_t)(-(v + 1)) + 1ULL;
    return axm_big_from_mag(-1, mag);
}

AXM_EXPORT int64_t axm_int_from_u64(uint64_t v) {
    return axm_big_from_mag(1, v);
}

AXM_EXPORT int64_t axm_int_from_str(const char* s) {
    if (!s) axm_trap("invalid integer literal");
    const char* p = s;
    while (*p == ' ' || *p == '\t') p++;
    int sign = 1;
    if (*p == '-' || *p == '+') { if (*p == '-') sign = -1; p++; }
    while (*p == '0') p++;
    if (*p == 0) { axm_big_init_small(); return axm_big_handle(&g_small[128]); }
    int digits = 0;
    const char* q = p;
    while (*q >= '0' && *q <= '9') { digits++; q++; }
    if (digits == 0) axm_trap_code("E1006", "invalid integer literal");
    int nlimbs = (digits * 3322) / 32000 + 2;
    AxBigInt* r = axm_big_alloc(nlimbs);
    r->sign = 1; r->len = 1; r->limbs[0] = 0;
    for (const char* c = p; c < q; ++c) {
        uint64_t carry = (uint64_t)(*c - '0');
        for (int i = 0; i < r->len; ++i) {
            uint64_t cur = (uint64_t)r->limbs[i] * 10ULL + carry;
            r->limbs[i] = (uint32_t)(cur & 0xFFFFFFFFULL);
            carry = cur >> 32;
        }
        while (carry) {
            if (r->len >= nlimbs) axm_trap("integer literal too large");
            r->limbs[r->len++] = (uint32_t)carry;
            carry >>= 32;
        }
    }
    axm_big_trim(r);
    r->sign = (r->len == 0) ? 0 : sign;
    return axm_big_wrap(r);
}

static int axm_big_cmp_mag(const AxBigInt* a, const AxBigInt* b) {
    if (a->len != b->len) return a->len < b->len ? -1 : 1;
    for (int i = a->len - 1; i >= 0; --i) {
        if (a->limbs[i] != b->limbs[i]) return a->limbs[i] < b->limbs[i] ? -1 : 1;
    }
    return 0;
}

static AxBigInt* axm_big_add_mag(const AxBigInt* a, const AxBigInt* b) {
    int n = (a->len > b->len ? a->len : b->len) + 1;
    AxBigInt* r = axm_big_alloc(n);
    uint64_t carry = 0;
    for (int i = 0; i < n; ++i) {
        uint64_t av = i < a->len ? a->limbs[i] : 0;
        uint64_t bv = i < b->len ? b->limbs[i] : 0;
        uint64_t cur = av + bv + carry;
        r->limbs[i] = (uint32_t)(cur & 0xFFFFFFFFULL);
        carry = cur >> 32;
    }
    r->len = n;
    r->sign = 1;
    axm_big_trim(r);
    return r;
}

/* requires |a| >= |b| */
static AxBigInt* axm_big_sub_mag(const AxBigInt* a, const AxBigInt* b) {
    AxBigInt* r = axm_big_alloc(a->len);
    int64_t borrow = 0;
    for (int i = 0; i < a->len; ++i) {
        int64_t av = (int64_t)a->limbs[i] - (i < b->len ? (int64_t)b->limbs[i] : 0) - borrow;
        if (av < 0) { av += ((int64_t)1 << 32); borrow = 1; } else borrow = 0;
        r->limbs[i] = (uint32_t)av;
    }
    r->len = a->len;
    r->sign = 1;
    axm_big_trim(r);
    return r;
}

static AxBigInt* axm_big_mul_mag(const AxBigInt* a, const AxBigInt* b) {
    if (a->len == 0 || b->len == 0) { axm_big_init_small(); return &g_small[128]; }
    AxBigInt* r = axm_big_alloc(a->len + b->len);
    r->len = a->len + b->len;
    r->sign = 1;
    for (int i = 0; i < a->len; ++i) {
        uint64_t carry = 0;
        for (int j = 0; j < b->len; ++j) {
            uint64_t cur = (uint64_t)a->limbs[i] * (uint64_t)b->limbs[j] +
                           (uint64_t)r->limbs[i + j] + carry;
            r->limbs[i + j] = (uint32_t)(cur & 0xFFFFFFFFULL);
            carry = cur >> 32;
        }
        int k = i + b->len;
        while (carry) {
            uint64_t cur = (uint64_t)r->limbs[k] + carry;
            r->limbs[k] = (uint32_t)(cur & 0xFFFFFFFFULL);
            carry = cur >> 32;
            k++;
        }
    }
    axm_big_trim(r);
    return r;
}

static int axm_big_bit(const AxBigInt* a, int bit) {
    int limb = bit / 32, off = bit % 32;
    if (limb >= a->len) return 0;
    return (int)((a->limbs[limb] >> off) & 1U);
}

static void axm_big_shl1(AxBigInt* a) {
    if (a->len == 0) return;
    uint32_t carry = 0;
    for (int i = 0; i < a->len; ++i) {
        uint32_t next = a->limbs[i] >> 31;
        a->limbs[i] = (a->limbs[i] << 1) | carry;
        carry = next;
    }
    if (carry) a->limbs[a->len++] = carry;
}

static void axm_big_divmod_mag(const AxBigInt* a, const AxBigInt* b, AxBigInt** qout, AxBigInt** rout) {
    if (b->len == 0) axm_trap_code("E1003", "division by zero");
    if (axm_big_cmp_mag(a, b) < 0) {
        AxBigInt* r = axm_big_alloc(a->len > 0 ? a->len : 1);
        for (int i = 0; i < a->len; ++i) r->limbs[i] = a->limbs[i];
        r->len = a->len; r->sign = (r->len == 0) ? 0 : 1;
        AxBigInt* q = axm_big_alloc(1);
        *qout = q; *rout = r;
        return;
    }
    int bits = a->len * 32;
    AxBigInt* q = axm_big_alloc(a->len);
    q->len = a->len;
    q->sign = 1;
    AxBigInt* r = axm_big_alloc(b->len + 2);
    r->sign = 1;
    for (int bit = bits - 1; bit >= 0; --bit) {
        axm_big_shl1(r);
        if (axm_big_bit(a, bit)) {
            if (r->len == 0) { r->len = 1; r->limbs[0] = 1; }
            else r->limbs[0] |= 1U;
        }
        if (axm_big_cmp_mag(r, b) >= 0) {
            AxBigInt* nr = axm_big_sub_mag(r, b);
            free(r);
            r = nr;
            q->limbs[bit / 32] |= (1U << (bit % 32));
        }
    }
    axm_big_trim(q);
    axm_big_trim(r);
    if (q->len > 0) q->sign = 1;
    if (r->len > 0) r->sign = 1;
    *qout = q; *rout = r;
}

static int64_t axm_big_add_handle(int64_t ha, int64_t hb) {
    AxBigInt* a = axm_big_of(ha);
    AxBigInt* b = axm_big_of(hb);
    if (a->len == 0) return hb;
    if (b->len == 0) return ha;
    if (a->sign == b->sign) {
        AxBigInt* r = axm_big_add_mag(a, b);
        r->sign = a->sign;
        return axm_big_wrap(r);
    }
    int c = axm_big_cmp_mag(a, b);
    if (c == 0) { axm_big_init_small(); return axm_big_handle(&g_small[128]); }
    if (c > 0) {
        AxBigInt* r = axm_big_sub_mag(a, b);
        r->sign = a->sign;
        return axm_big_wrap(r);
    }
    AxBigInt* r = axm_big_sub_mag(b, a);
    r->sign = b->sign;
    return axm_big_wrap(r);
}

AXM_EXPORT int64_t axm_int_add(int64_t a, int64_t b) { return axm_big_add_handle(a, b); }

AXM_EXPORT int64_t axm_int_neg(int64_t ha) {
    AxBigInt* a = axm_big_of(ha);
    if (a->len == 0) return ha;
    AxBigInt* r = axm_big_alloc(a->len);
    r->len = a->len;
    r->sign = -a->sign;
    for (int i = 0; i < a->len; ++i) r->limbs[i] = a->limbs[i];
    return axm_big_wrap(r);
}

AXM_EXPORT int64_t axm_int_sub(int64_t a, int64_t b) { return axm_big_add_handle(a, axm_int_neg(b)); }

AXM_EXPORT int64_t axm_int_abs(int64_t ha) {
    AxBigInt* a = axm_big_of(ha);
    if (a->sign >= 0) return ha;
    return axm_int_neg(ha);
}

AXM_EXPORT int64_t axm_int_mul(int64_t ha, int64_t hb) {
    AxBigInt* a = axm_big_of(ha);
    AxBigInt* b = axm_big_of(hb);
    if (a->len == 0 || b->len == 0) { axm_big_init_small(); return axm_big_handle(&g_small[128]); }
    AxBigInt* r = axm_big_mul_mag(a, b);
    r->sign = a->sign * b->sign;
    return axm_big_wrap(r);
}

static int axm_int_cmp_raw(int64_t ha, int64_t hb) {
    AxBigInt* a = axm_big_of(ha);
    AxBigInt* b = axm_big_of(hb);
    if (a->len == 0 && b->len == 0) return 0;
    if (a->sign != b->sign) return a->sign < b->sign ? -1 : 1;
    int c = axm_big_cmp_mag(a, b);
    return a->sign >= 0 ? c : -c;
}

/* Ordering tag convention used by generated code: 0=Lt, 1=Eq, 2=Gt. */
AXM_EXPORT int axm_int_cmp(int64_t ha, int64_t hb) {
    return axm_int_cmp_raw(ha, hb) + 1;
}

AXM_EXPORT int64_t axm_int_eq(int64_t ha, int64_t hb) {
    return axm_int_cmp_raw(ha, hb) == 0 ? 1 : 0;
}

AXM_EXPORT int64_t axm_int_min(int64_t a, int64_t b) { return axm_int_cmp_raw(a, b) <= 0 ? a : b; }
AXM_EXPORT int64_t axm_int_max(int64_t a, int64_t b) { return axm_int_cmp_raw(a, b) >= 0 ? a : b; }

static int64_t axm_big_divmod(int64_t ha, int64_t hb, int want_div) {
    AxBigInt* a = axm_big_of(ha);
    AxBigInt* b = axm_big_of(hb);
    if (b->len == 0) axm_trap_code("E1003", "division by zero");
    AxBigInt* q0 = NULL; AxBigInt* r0 = NULL;
    axm_big_divmod_mag(a, b, &q0, &r0);
    int sa = a->sign, sb = b->sign;
    AxBigInt* q = q0;
    AxBigInt* r = r0;
    if (sa >= 0) {
        if (q->len > 0) q->sign = sb > 0 ? 1 : -1;
        if (r->len > 0) r->sign = 1;
    } else {
        if (r->len == 0) {
            if (q->len > 0) q->sign = sb > 0 ? -1 : 1;
        } else {
            /* r = |b| - r0, q = -sb * (q0 + 1) */
            AxBigInt* one = axm_big_of(axm_big_from_mag(1, 1));
            AxBigInt* q1 = axm_big_add_mag(q, one);
            free(q);
            q = q1;
            if (q->len > 0) q->sign = sb > 0 ? -1 : 1;
            AxBigInt* nr = axm_big_sub_mag(b, r);
            free(r);
            r = nr;
            if (r->len > 0) r->sign = 1;
        }
    }
    int64_t result;
    if (want_div) { result = axm_big_wrap(q); free(r); }
    else { free(q); result = axm_big_wrap(r); }
    return result;
}

AXM_EXPORT int64_t axm_int_div(int64_t a, int64_t b) { return axm_big_divmod(a, b, 1); }
AXM_EXPORT int64_t axm_int_mod(int64_t a, int64_t b) { return axm_big_divmod(a, b, 0); }

AXM_EXPORT int64_t axm_int_to_i64(int64_t h) {
    AxBigInt* a = axm_big_of(h);
    if (a->len == 0) return 0;
    if (a->len > 2) axm_trap_code("E1006", "integer out of Int64 range");
    uint64_t mag = a->limbs[0];
    if (a->len == 2) mag |= ((uint64_t)a->limbs[1]) << 32;
    if (a->sign > 0) {
        if (mag > (uint64_t)INT64_MAX) axm_trap_code("E1006", "integer out of Int64 range");
        return (int64_t)mag;
    }
    if (mag > (uint64_t)INT64_MAX + 1ULL) axm_trap_code("E1006", "integer out of Int64 range");
    if (mag == (uint64_t)INT64_MAX + 1ULL) return INT64_MIN;
    return -(int64_t)mag;
}

AXM_EXPORT int64_t axm_int_to_index(int64_t h) {
    AxBigInt* a = axm_big_of(h);
    if (a->len > 2) axm_trap_code("E1005", "index out of range");
    return axm_int_to_i64(h);
}

AXM_EXPORT double axm_int_to_f64(int64_t h) {
    AxBigInt* a = axm_big_of(h);
    if (a->len == 0) return 0.0;
    double r = 0.0;
    for (int i = a->len - 1; i >= 0; --i) {
        r = r * 4294967296.0 + (double)a->limbs[i];
    }
    return a->sign < 0 ? -r : r;
}

AXM_EXPORT char* axm_int_to_str(int64_t h) {
    AxBigInt* a = axm_big_of(h);
    if (a->len == 0) {
        char* z = (char*)malloc(2);
        if (!z) axm_trap("out of memory");
        z[0] = '0'; z[1] = 0; return z;
    }
    uint32_t* acc = (uint32_t*)malloc(sizeof(uint32_t) * (size_t)a->len);
    if (!acc) axm_trap("out of memory");
    for (int i = 0; i < a->len; ++i) acc[i] = a->limbs[i];
    int alen = a->len;
    size_t cap = (size_t)alen * 10 + 3;
    char* tmp = (char*)malloc(cap);
    if (!tmp) axm_trap("out of memory");
    size_t pos = 0;
    while (alen > 0) {
        uint64_t rem = 0;
        for (int i = alen - 1; i >= 0; --i) {
            uint64_t cur = (rem << 32) | acc[i];
            acc[i] = (uint32_t)(cur / 10ULL);
            rem = cur % 10ULL;
        }
        tmp[pos++] = (char)('0' + (int)rem);
        while (alen > 0 && acc[alen - 1] == 0) alen--;
    }
    if (a->sign < 0) tmp[pos++] = '-';
    char* out = (char*)malloc(pos + 1);
    if (!out) axm_trap("out of memory");
    for (size_t i = 0; i < pos; ++i) out[i] = tmp[pos - 1 - i];
    out[pos] = 0;
    free(tmp); free(acc);
    return out;
}

AXM_EXPORT void axm_int_print(int64_t h) {
    char* s = axm_int_to_str(h);
    fputs(s, stdout);
    free(s);
}

AXM_EXPORT void axm_sb_add_int(void* sb, int64_t h) {
    char* s = axm_int_to_str(h);
    axm_sb_add_str(sb, s);
    free(s);
}

AXM_EXPORT int64_t axm_int_pow(int64_t hbase, int64_t hexp) {
    AxBigInt* e = axm_big_of(hexp);
    if (e->sign < 0) axm_trap_code("E1007", "pow: negative exponent");
    if (e->len > 2) axm_trap_code("E1007", "pow: exponent too large");
    uint64_t exp = e->len == 0 ? 0 : ((e->len == 2 ? ((uint64_t)e->limbs[1] << 32) : 0) | e->limbs[0]);
    AxBigInt* base = axm_big_of(hbase);
    int64_t result = axm_big_from_mag(1, 1);
    int64_t b = hbase;
    while (exp > 0) {
        if (exp & 1ULL) result = axm_int_mul(result, b);
        exp >>= 1;
        if (exp) b = axm_int_mul(b, b);
    }
    (void)base;
    return result;
}

AXM_EXPORT int64_t axm_int_gcd(int64_t ha, int64_t hb) {
    int64_t a = axm_int_abs(ha), b = axm_int_abs(hb);
    while (axm_big_of(b)->len != 0) {
        int64_t r = axm_int_mod(a, b);
        a = b; b = r;
    }
    return a;
}

AXM_EXPORT int64_t axm_int_lcm(int64_t ha, int64_t hb) {
    if (axm_big_of(ha)->len == 0 || axm_big_of(hb)->len == 0) {
        axm_big_init_small(); return axm_big_handle(&g_small[128]);
    }
    int64_t g = axm_int_gcd(ha, hb);
    return axm_int_mul(axm_int_abs(axm_int_div(ha, g)), axm_int_abs(hb));
}

AXM_EXPORT int64_t axm_int_is_even(int64_t h) {
    AxBigInt* a = axm_big_of(h);
    if (a->len == 0) return 1;
    return (a->limbs[0] & 1U) ? 0 : 1;
}

AXM_EXPORT int64_t axm_int_to_fixed(int64_t h, int64_t bits, int64_t is_unsigned) {
    AxBigInt* a = axm_big_of(h);
    if (a->len == 0) return 0;
    if (is_unsigned) {
        if (a->sign < 0) axm_trap_code("E1006", "fixed-width conversion out of range");
        if (a->len > 2) axm_trap_code("E1006", "fixed-width conversion out of range");
        uint64_t mag = a->limbs[0];
        if (a->len == 2) mag |= ((uint64_t)a->limbs[1]) << 32;
        uint64_t maxv = (bits >= 64) ? UINT64_MAX : (((uint64_t)1 << bits) - 1);
        if (mag > maxv) axm_trap_code("E1006", "fixed-width conversion out of range");
        return (int64_t)mag;
    } else {
        if (a->len > 2) axm_trap_code("E1006", "fixed-width conversion out of range");
        uint64_t mag = a->limbs[0];
        if (a->len == 2) mag |= ((uint64_t)a->limbs[1]) << 32;
        uint64_t maxPos = (bits >= 64) ? (uint64_t)INT64_MAX : (((uint64_t)1 << (bits - 1)) - 1);
        uint64_t maxNeg = maxPos + 1ULL;
        if (a->sign > 0) {
            if (mag > maxPos) axm_trap_code("E1006", "fixed-width conversion out of range");
            return (int64_t)mag;
        } else {
            if (mag > maxNeg) axm_trap_code("E1006", "fixed-width conversion out of range");
            if (mag == ((uint64_t)1 << 63)) return INT64_MIN;
            return -(int64_t)mag;
        }
    }
}

AXM_EXPORT int64_t axm_fixed_to_int(int64_t v, int64_t bits, int64_t is_unsigned) {
    if (!is_unsigned) {
        if (bits < 64) {
            int shift = 64 - (int)bits;
            v = (v << shift) >> shift;
        }
        return axm_int_from_i64(v);
    }
    uint64_t u = (uint64_t)v;
    if (bits < 64) u &= ((uint64_t)1 << bits) - 1;
    return axm_int_from_u64(u);
}

/* ------------------------------------------------------------------ */
/* Exact rational numbers (Rat handle = pointer bits to AxRat)         */
/* ------------------------------------------------------------------ */

typedef struct AxRat {
    int64_t num; /* Int handle */
    int64_t den; /* Int handle, always > 0 */
} AxRat;

static AxRat* axm_rat_of(int64_t h) { return (AxRat*)(uintptr_t)h; }
static int64_t axm_rat_h(AxRat* r) { return (int64_t)(uintptr_t)r; }

static int64_t axm_rat_make(int64_t num, int64_t den) {
    int64_t zero = axm_int_from_i64(0);
    if (axm_int_cmp_raw(den, zero) == 0) axm_trap_code("E1003", "division by zero");
    if (axm_int_cmp_raw(den, zero) < 0) { num = axm_int_neg(num); den = axm_int_neg(den); }
    if (axm_int_cmp_raw(num, zero) == 0) {
        AxRat* r = (AxRat*)malloc(sizeof(AxRat));
        if (!r) axm_trap("out of memory");
        r->num = zero;
        r->den = axm_int_from_i64(1);
        return axm_rat_h(r);
    }
    int64_t g = axm_int_gcd(num, den);
    int64_t one = axm_int_from_i64(1);
    if (axm_int_cmp_raw(g, one) != 0) {
        num = axm_int_div(num, g);
        den = axm_int_div(den, g);
    }
    AxRat* r = (AxRat*)malloc(sizeof(AxRat));
    if (!r) axm_trap("out of memory");
    r->num = num; r->den = den;
    return axm_rat_h(r);
}

AXM_EXPORT int64_t axm_rat_from_int(int64_t h) {
    return axm_rat_make(h, axm_int_from_i64(1));
}

AXM_EXPORT int64_t axm_rat_neg(int64_t hr) {
    AxRat* a = axm_rat_of(hr);
    return axm_rat_make(axm_int_neg(a->num), a->den);
}
AXM_EXPORT int64_t axm_rat_abs(int64_t hr) {
    AxRat* a = axm_rat_of(hr);
    return axm_rat_make(axm_int_abs(a->num), a->den);
}

AXM_EXPORT int64_t axm_rat_add(int64_t hx, int64_t hy) {
    AxRat* a = axm_rat_of(hx); AxRat* b = axm_rat_of(hy);
    int64_t num = axm_int_add(axm_int_mul(a->num, b->den), axm_int_mul(b->num, a->den));
    int64_t den = axm_int_mul(a->den, b->den);
    return axm_rat_make(num, den);
}
AXM_EXPORT int64_t axm_rat_sub(int64_t hx, int64_t hy) {
    AxRat* a = axm_rat_of(hx); AxRat* b = axm_rat_of(hy);
    int64_t num = axm_int_sub(axm_int_mul(a->num, b->den), axm_int_mul(b->num, a->den));
    int64_t den = axm_int_mul(a->den, b->den);
    return axm_rat_make(num, den);
}
AXM_EXPORT int64_t axm_rat_mul(int64_t hx, int64_t hy) {
    AxRat* a = axm_rat_of(hx); AxRat* b = axm_rat_of(hy);
    return axm_rat_make(axm_int_mul(a->num, b->num), axm_int_mul(a->den, b->den));
}
AXM_EXPORT int64_t axm_rat_div(int64_t hx, int64_t hy) {
    AxRat* a = axm_rat_of(hx); AxRat* b = axm_rat_of(hy);
    if (axm_int_cmp_raw(b->num, axm_int_from_i64(0)) == 0) axm_trap_code("E1003", "division by zero");
    return axm_rat_make(axm_int_mul(a->num, b->den), axm_int_mul(a->den, b->num));
}

AXM_EXPORT int axm_rat_cmp(int64_t hx, int64_t hy) {
    AxRat* a = axm_rat_of(hx); AxRat* b = axm_rat_of(hy);
    int c = axm_int_cmp_raw(axm_int_mul(a->num, b->den), axm_int_mul(b->num, a->den));
    return c + 1; /* 0=Lt,1=Eq,2=Gt */
}
AXM_EXPORT int64_t axm_rat_eq(int64_t hx, int64_t hy) {
    return axm_rat_cmp(hx, hy) == 1 ? 1 : 0;
}
AXM_EXPORT int64_t axm_rat_min(int64_t a, int64_t b) { return axm_rat_cmp(a, b) == 1 ? a : (axm_rat_cmp(a, b) == 0 ? a : b); }
AXM_EXPORT int64_t axm_rat_max(int64_t a, int64_t b) { return axm_rat_cmp(a, b) >= 1 ? a : b; }

AXM_EXPORT double axm_rat_to_f64(int64_t hr) {
    AxRat* a = axm_rat_of(hr);
    return axm_int_to_f64(a->num) / axm_int_to_f64(a->den);
}

AXM_EXPORT char* axm_rat_to_str(int64_t hr) {
    AxRat* a = axm_rat_of(hr);
    char* n = axm_int_to_str(a->num);
    if (axm_int_cmp_raw(a->den, axm_int_from_i64(1)) == 0) return n;
    char* d = axm_int_to_str(a->den);
    size_t ln = strlen(n), ld = strlen(d);
    char* out = (char*)malloc(ln + ld + 2);
    if (!out) axm_trap("out of memory");
    memcpy(out, n, ln);
    out[ln] = '/';
    memcpy(out + ln + 1, d, ld);
    out[ln + 1 + ld] = 0;
    free(n); free(d);
    return out;
}
AXM_EXPORT void axm_rat_print(int64_t hr) {
    char* s = axm_rat_to_str(hr); fputs(s, stdout); free(s);
}
AXM_EXPORT void axm_sb_add_rat(void* sb, int64_t hr) {
    char* s = axm_rat_to_str(hr); axm_sb_add_str(sb, s); free(s);
}

static int64_t axm_rat_int_result(int64_t hr, int kind) { /* 0=floor 1=ceil 2=trunc 3=round */
    AxRat* a = axm_rat_of(hr);
    int64_t zero = axm_int_from_i64(0);
    int64_t one = axm_int_from_i64(1);
    int64_t q = axm_int_div(a->num, a->den);
    int64_t r = axm_int_mod(a->num, a->den);
    if (kind == 0) return q;
    if (kind == 2) { /* trunc toward zero */
        if (axm_int_cmp_raw(q, zero) < 0 && axm_int_cmp_raw(r, zero) != 0) return axm_int_add(q, one);
        return q;
    }
    int hasRem = axm_int_cmp_raw(r, zero) != 0;
    if (kind == 1) { return hasRem ? axm_int_add(q, one) : q; }
    /* round half to even */
    if (!hasRem) return q;
    int64_t twice = axm_int_add(r, r);
    int c = axm_int_cmp_raw(twice, a->den);
    if (c > 0) return axm_int_add(q, one);
    if (c < 0) return q;
    /* tie: choose even q */
    int even = axm_int_is_even(q);
    return even ? q : axm_int_add(q, one);
}
AXM_EXPORT int64_t axm_rat_floor(int64_t hr) { return axm_rat_int_result(hr, 0); }
AXM_EXPORT int64_t axm_rat_ceil(int64_t hr) { return axm_rat_int_result(hr, 1); }
AXM_EXPORT int64_t axm_rat_trunc(int64_t hr) { return axm_rat_int_result(hr, 2); }
AXM_EXPORT int64_t axm_rat_round(int64_t hr) { return axm_rat_int_result(hr, 3); }

AXM_EXPORT int64_t axm_rat_from_str(const char* s) {
    if (!s) axm_trap_code("E1006", "invalid rational literal");
    const char* p = s;
    while (*p == ' ' || *p == '\t') p++;
    int sign = 1;
    if (*p == '-' || *p == '+') { if (*p == '-') sign = -1; p++; }
    /* p/q form */
    const char* slash = strchr(p, '/');
    if (slash) {
        char* np = (char*)malloc((size_t)(slash - p) + 1);
        if (!np) axm_trap("out of memory");
        memcpy(np, p, (size_t)(slash - p)); np[slash - p] = 0;
        char* dp = (char*)malloc(strlen(slash + 1) + 1);
        if (!dp) axm_trap("out of memory");
        strcpy(dp, slash + 1);
        int64_t num = axm_int_from_str(np);
        int64_t den = axm_int_from_str(dp);
        free(np); free(dp);
        if (sign < 0) num = axm_int_neg(num);
        return axm_rat_make(num, den);
    }
    const char* dot = strchr(p, '.');
    size_t intLen = dot ? (size_t)(dot - p) : strlen(p);
    size_t fracLen = dot ? strlen(dot + 1) : 0;
    size_t total = intLen + fracLen;
    char* digits = (char*)malloc(total + 2);
    if (!digits) axm_trap("out of memory");
    if (intLen > 0) memcpy(digits, p, intLen);
    if (fracLen > 0) memcpy(digits + intLen, dot + 1, fracLen);
    digits[total] = 0;
    if (total == 0) { free(digits); axm_trap_code("E1006", "invalid rational literal"); }
    for (size_t i = 0; i < total; ++i) {
        if (!(digits[i] >= '0' && digits[i] <= '9')) { free(digits); axm_trap_code("E1006", "invalid rational literal"); }
    }
    int64_t num = axm_int_from_str(digits);
    free(digits);
    int64_t den = axm_int_from_i64(1);
    if (fracLen > 0) {
        int64_t ten = axm_int_from_i64(10);
        den = axm_int_pow(ten, axm_int_from_i64((int64_t)fracLen));
    }
    if (sign < 0) num = axm_int_neg(num);
    return axm_rat_make(num, den);
}

AXM_EXPORT int64_t axm_rat_from_f64(double d) {
    if (isnan(d) || isinf(d)) axm_trap_code("E1006", "toRat: NaN or infinity");
    if (d == 0.0) return axm_rat_make(axm_int_from_i64(0), axm_int_from_i64(1));
    int sign = d < 0 ? -1 : 1;
    double ad = d < 0 ? -d : d;
    int exp = 0;
    double mant = frexp(ad, &exp); /* ad = mant * 2^exp, 0.5<=mant<1 */
    uint64_t frac = (uint64_t)(mant * 9007199254740992.0); /* * 2^53 */
    exp -= 53;
    int64_t num = axm_int_from_u64(frac);
    if (sign < 0) num = axm_int_neg(num);
    int64_t den = axm_int_from_i64(1);
    int64_t two = axm_int_from_i64(2);
    if (exp > 0) num = axm_int_mul(num, axm_int_pow(two, axm_int_from_i64(exp)));
    else if (exp < 0) den = axm_int_pow(two, axm_int_from_i64(-exp));
    return axm_rat_make(num, den);
    (void)num; (void)den;
}


typedef struct AxArrMeta {
    void* ptr;
    int64_t len;
    int64_t elemSize;
    struct AxArrMeta* next;
} AxArrMeta;

static AxArrMeta* g_arr_meta = NULL;

AXM_EXPORT void* axm_arr_new(int64_t bytes, int64_t n, int64_t elemSize) {
    if (n < 0 || bytes < 0) axm_trap_code("E1007", "arr: negative length");
    void* p = calloc(1, (size_t)(bytes > 0 ? bytes : 1));
    if (!p) axm_trap("out of memory");
    AxArrMeta* meta = (AxArrMeta*)malloc(sizeof(AxArrMeta));
    if (!meta) axm_trap("out of memory");
    meta->ptr = p;
    meta->len = n;
    meta->elemSize = elemSize;
    meta->next = g_arr_meta;
    g_arr_meta = meta;
    return p;
}

AXM_EXPORT void axm_arr_check(void* p, int64_t idx, int64_t elemSize) {
    for (AxArrMeta* m = g_arr_meta; m != NULL; m = m->next) {
        if (m->ptr == p) {
            if (idx < 0 || idx >= m->len) axm_trap_code("E1005", "arr: index out of bounds");
            return;
        }
    }
    (void)elemSize; /* external caller-provided buffer: no length metadata */
}

AXM_EXPORT int64_t axm_arr_len(void* p) {
    for (AxArrMeta* m = g_arr_meta; m != NULL; m = m->next) {
        if (m->ptr == p) return m->len;
    }
    axm_trap_code("E1007", "len: external Arr buffer has no length metadata");
    return 0;
}

AXM_EXPORT void* axm_alloc(int64_t bytes) {
    if (bytes < 0) axm_trap("negative allocation size");
    size_t n = (size_t)(bytes > 0 ? bytes : 1);
    void* p = calloc(1, n);
    if (!p) axm_trap("out of memory");
    return p;
}

AXM_EXPORT void* axm_realloc(void* p, int64_t bytes) {
    if (bytes < 0) axm_trap("negative reallocation size");
    size_t n = (size_t)(bytes > 0 ? bytes : 1);
    void* q = realloc(p, n);
    if (!q) axm_trap("out of memory");
    return q;
}

/* ------------------------------------------------------------------ */
/* String builder                                                      */
/* ------------------------------------------------------------------ */

typedef struct {
    char* buf;
    int64_t len;
    int64_t cap;
} AxSb;

static void sb_reserve(AxSb* sb, int64_t extra) {
    int64_t need = sb->len + extra + 1;
    if (need <= sb->cap) return;
    int64_t cap = sb->cap ? sb->cap : 32;
    while (cap < need) cap *= 2;
    sb->buf = (char*)axm_realloc(sb->buf, cap);
    sb->cap = cap;
}

AXM_EXPORT void* axm_sb_new(void) {
    AxSb* sb = (AxSb*)axm_alloc(sizeof(AxSb));
    sb->buf = NULL;
    sb->len = 0;
    sb->cap = 0;
    sb_reserve(sb, 16);
    sb->buf[0] = 0;
    return sb;
}

AXM_EXPORT void axm_sb_add_str(void* p, const char* s) {
    if (!p) return;
    if (!s) s = "";
    AxSb* sb = (AxSb*)p;
    int64_t n = (int64_t)strlen(s);
    sb_reserve(sb, n);
    memcpy(sb->buf + sb->len, s, (size_t)n);
    sb->len += n;
    sb->buf[sb->len] = 0;
}

/* Append n raw bytes (used for UTF-8 encoded code points). */
static void sb_add_bytes(AxSb* sb, const char* data, int64_t n) {
    sb_reserve(sb, n);
    memcpy(sb->buf + sb->len, data, (size_t)n);
    sb->len += n;
    sb->buf[sb->len] = 0;
}

static int utf8_encode(int32_t cp, char out[4]) {
    uint32_t c = (uint32_t)cp;
    if (c <= 0x7F) {
        out[0] = (char)c;
        return 1;
    } else if (c <= 0x7FF) {
        out[0] = (char)(0xC0 | (c >> 6));
        out[1] = (char)(0x80 | (c & 0x3F));
        return 2;
    } else if (c <= 0xFFFF) {
        out[0] = (char)(0xE0 | (c >> 12));
        out[1] = (char)(0x80 | ((c >> 6) & 0x3F));
        out[2] = (char)(0x80 | (c & 0x3F));
        return 3;
    } else if (c <= 0x10FFFF) {
        out[0] = (char)(0xF0 | (c >> 18));
        out[1] = (char)(0x80 | ((c >> 12) & 0x3F));
        out[2] = (char)(0x80 | ((c >> 6) & 0x3F));
        out[3] = (char)(0x80 | (c & 0x3F));
        return 4;
    }
    return 0;
}

AXM_EXPORT void axm_sb_add_char(void* p, int32_t cp) {
    AxSb* sb = (AxSb*)p;
    char tmp[4];
    int n = utf8_encode(cp, tmp);
    if (n > 0) sb_add_bytes(sb, tmp, n);
}

AXM_EXPORT void axm_sb_add_i64(void* p, int64_t x) {
    char tmp[32];
    snprintf(tmp, sizeof(tmp), "%lld", (long long)x);
    axm_sb_add_str(p, tmp);
}

AXM_EXPORT const char* axm_sb_finish(void* p) {
    AxSb* sb = (AxSb*)p;
    if (!sb->buf) sb_reserve(sb, 0);
    sb->buf[sb->len] = 0;
    return sb->buf;
}

/* ------------------------------------------------------------------ */
/* UTF-8 string helpers                                                */
/* ------------------------------------------------------------------ */

static int utf8_decode(const char* s, int64_t len, int64_t* pos, int32_t* out) {
    unsigned char c = (unsigned char)s[*pos];
    if (c < 0x80) {
        *out = c;
        *pos += 1;
        return 1;
    }
    int32_t cp = 0;
    int need = 0;
    if ((c & 0xE0) == 0xC0) { cp = c & 0x1F; need = 1; }
    else if ((c & 0xF0) == 0xE0) { cp = c & 0x0F; need = 2; }
    else if ((c & 0xF8) == 0xF0) { cp = c & 0x07; need = 3; }
    else { cp = c; need = 0; }
    int64_t p = *pos + 1;
    for (int i = 0; i < need && p < len; ++i) {
        unsigned char cc = (unsigned char)s[p];
        if ((cc & 0xC0) != 0x80) { *out = cp; *pos += 1; return 0; }
        cp = (cp << 6) | (cc & 0x3F);
        ++p;
    }
    *out = cp;
    *pos = p;
    return 1;
}

AXM_EXPORT int64_t axm_str_len_bytes(const char* s) {
    return s ? (int64_t)strlen(s) : 0;
}

AXM_EXPORT int64_t axm_str_len(const char* s) {
    if (!s) return 0;
    int64_t len = (int64_t)strlen(s);
    int64_t pos = 0;
    int64_t count = 0;
    while (pos < len) {
        int32_t cp;
        utf8_decode(s, len, &pos, &cp);
        ++count;
    }
    return count;
}

static int64_t utf8_byte_offset(const char* s, int64_t cpIndex, int64_t* outCount) {
    int64_t len = s ? (int64_t)strlen(s) : 0;
    int64_t pos = 0;
    int64_t count = 0;
    while (pos < len && count < cpIndex) {
        int32_t cp;
        utf8_decode(s, len, &pos, &cp);
        ++count;
    }
    if (outCount) *outCount = count;
    return pos;
}

AXM_EXPORT const char* axm_str_dup(const char* s) {
    if (!s) return "";
    int64_t n = (int64_t)strlen(s);
    char* p = (char*)axm_alloc(n + 1);
    memcpy(p, s, (size_t)n);
    p[n] = 0;
    return p;
}

AXM_EXPORT const char* axm_str_concat(const char* a, const char* b) {
    if (!a) a = "";
    if (!b) b = "";
    int64_t na = (int64_t)strlen(a);
    int64_t nb = (int64_t)strlen(b);
    char* p = (char*)axm_alloc(na + nb + 1);
    memcpy(p, a, (size_t)na);
    memcpy(p + na, b, (size_t)nb);
    p[na + nb] = 0;
    return p;
}

AXM_EXPORT int32_t axm_str_at(const char* s, int64_t index) {
    if (!s) s = "";
    if (index < 0) axm_trap_code("E1005", "at: string index out of bounds");
    int64_t actual = 0;
    int64_t len = (int64_t)strlen(s);
    int64_t pos = utf8_byte_offset(s, index, &actual);
    if (actual != index || pos >= len) axm_trap_code("E1005", "at: string index out of bounds");
    int32_t cp;
    utf8_decode(s, len, &pos, &cp);
    return cp;
}

AXM_EXPORT void* axm_str_get_opt(const char* s, int64_t index) {
    if (!s) s = "";
    if (index < 0) return NULL;
    int64_t actual = 0;
    int64_t len = (int64_t)strlen(s);
    int64_t pos = utf8_byte_offset(s, index, &actual);
    if (actual != index || pos >= len) return NULL;
    int32_t cp;
    utf8_decode(s, len, &pos, &cp);
    return axm_opt_some((int64_t)(uint32_t)cp);
}

AXM_EXPORT const char* axm_str_slice(const char* s, int64_t start, int64_t end) {
    if (!s) s = "";
    int64_t len = (int64_t)strlen(s);
    int64_t ncp = axm_str_len(s);
    if (start < 0 || end < start || end > ncp) axm_trap_code("E1005", "slice: string range out of bounds");
    int64_t b0 = utf8_byte_offset(s, start, NULL);
    int64_t b1 = utf8_byte_offset(s, end, NULL);
    if (b0 > len) b0 = len;
    if (b1 > len) b1 = len;
    int64_t n = b1 - b0;
    char* p = (char*)axm_alloc(n + 1);
    memcpy(p, s + b0, (size_t)n);
    p[n] = 0;
    return p;
}

AXM_EXPORT void* axm_str_find_opt(const char* hay, const char* needle) {
    /* returns boxed Opt Int (code point index) or NULL */
    if (!hay) hay = "";
    if (!needle) needle = "";
    int64_t nl = (int64_t)strlen(needle);
    if (nl == 0) return axm_opt_some(axm_int_from_i64(0));
    const char* p = strstr(hay, needle);
    if (!p) return NULL;
    int64_t byteOff = (int64_t)(p - hay);
    int64_t cp = 0, pos = 0, len = (int64_t)strlen(hay);
    while (pos < byteOff && pos < len) {
        int32_t c;
        utf8_decode(hay, len, &pos, &c);
        ++cp;
    }
    return axm_opt_some(axm_int_from_i64(cp));
}

AXM_EXPORT int64_t axm_str_starts_with(const char* s, const char* prefix) {
    if (!s) s = "";
    if (!prefix) prefix = "";
    size_t n = strlen(prefix);
    return strncmp(s, prefix, n) == 0 ? 1 : 0;
}

AXM_EXPORT int64_t axm_str_ends_with(const char* s, const char* suffix) {
    if (!s) s = "";
    if (!suffix) suffix = "";
    size_t ls = strlen(s);
    size_t lp = strlen(suffix);
    if (lp > ls) return 0;
    return memcmp(s + ls - lp, suffix, lp) == 0 ? 1 : 0;
}

static int is_unicode_space(int32_t cp) {
    if (cp == 0x20 || (cp >= 0x09 && cp <= 0x0D)) return 1;
    if (cp == 0x85 || cp == 0xA0 || cp == 0x1680) return 1;
    if (cp >= 0x2000 && cp <= 0x200A) return 1;
    if (cp == 0x2028 || cp == 0x2029 || cp == 0x202F || cp == 0x205F || cp == 0x3000) return 1;
    return 0;
}

AXM_EXPORT const char* axm_str_trim(const char* s) {
    if (!s) return "";
    int64_t len = (int64_t)strlen(s);
    int64_t start = 0;
    while (start < len) {
        int64_t p = start;
        int32_t cp;
        utf8_decode(s, len, &p, &cp);
        if (!is_unicode_space(cp)) break;
        start = p;
    }
    int64_t end = len;
    /* scan backward code points */
    while (end > start) {
        int64_t q = start;
        int64_t lastStart = start;
        int32_t cp = 0;
        while (q < end) {
            lastStart = q;
            utf8_decode(s, len, &q, &cp);
            if (q > end) break;
        }
        if (q != end) break;
        if (!is_unicode_space(cp)) break;
        end = lastStart;
    }
    int64_t n = end - start;
    if (n <= 0) return axm_str_dup("");
    char* p = (char*)axm_alloc(n + 1);
    memcpy(p, s + start, (size_t)n);
    p[n] = 0;
    return p;
}

AXM_EXPORT void* axm_str_split(const char* s, const char* sep) {
    if (!s) s = "";
    if (!sep) sep = "";
    int64_t sl = (int64_t)strlen(sep);
    if (sl == 0) axm_trap_code("E1007", "split: empty separator");
    AxVec* res = (AxVec*)axm_vec_new(0);
    const char* p = s;
    for (;;) {
        const char* q = strstr(p, sep);
        int64_t n = q ? (int64_t)(q - p) : (int64_t)strlen(p);
        char* part = (char*)axm_alloc(n + 1);
        memcpy(part, p, (size_t)n);
        part[n] = 0;
        axm_vec_push(res, (int64_t)(uintptr_t)part);
        if (!q) break;
        p = q + sl;
    }
    return res;
}

AXM_EXPORT const char* axm_str_join(const char* sep, void* vec) {
    if (!sep) sep = "";
    AxVec* v = (AxVec*)vec;
    AxSb* sb = (AxSb*)axm_sb_new();
    for (int64_t i = 0; i < v->len; ++i) {
        if (i > 0) axm_sb_add_str(sb, sep);
        const char* item = (const char*)(uintptr_t)v->data[i];
        if (item) axm_sb_add_str(sb, item);
    }
    return axm_sb_finish(sb);
}

AXM_EXPORT void* axm_parse_int_opt(const char* s) {
    if (!s) return NULL;
    const char* p = s;
    if (*p == '+' || *p == '-') ++p;
    if (*p == 0) return NULL;
    for (const char* q = p; *q; ++q) {
        if (*q < '0' || *q > '9') return NULL;
    }
    return axm_opt_some(axm_int_from_str(s));
}

AXM_EXPORT void* axm_parse_f64_opt(const char* s) {
    if (!s) return NULL;
    int64_t len = (int64_t)strlen(s);
    if (len == 0) return NULL;
    if (s[0] == ' ' || s[0] == '\t' || s[0] == '\n' || s[0] == '\r' || s[0] == '\v' || s[0] == '\f') return NULL;
    char* endp = NULL;
    double v = strtod(s, &endp);
    if (!endp || *endp != 0) return NULL;
    int64_t bits;
    memcpy(&bits, &v, sizeof(bits));
    return axm_opt_some(bits);
}

AXM_EXPORT int64_t axm_ord(int32_t cp) { return axm_int_from_i64((int64_t)(uint32_t)cp); }

AXM_EXPORT int32_t axm_chr(int64_t cp) {
    if (cp < 0 || cp > 0x10FFFF || (cp >= 0xD800 && cp <= 0xDFFF)) axm_trap_code("E1007", "chr: invalid Unicode scalar value");
    return (int32_t)cp;
}

/* ------------------------------------------------------------------ */
/* Canonical scalar formatting                                         */
/* ------------------------------------------------------------------ */

static void format_f64(double x, char* out, size_t cap) {
    if (isnan(x)) { snprintf(out, cap, "nan"); return; }
    if (isinf(x)) { snprintf(out, cap, "%s", signbit(x) ? "-inf" : "inf"); return; }
    if (x == 0.0) { snprintf(out, cap, "%s", signbit(x) ? "-0.0" : "0.0"); return; }
    char buf[64];
    for (int p = 1; p <= 17; ++p) {
        snprintf(buf, sizeof(buf), "%.*g", p, x);
        if (strtod(buf, NULL) == x) break;
    }
    if (!strchr(buf, '.') && !strchr(buf, 'e') && !strchr(buf, 'E')) {
        size_t n = strlen(buf);
        if (n + 2 < sizeof(buf)) { buf[n] = '.'; buf[n + 1] = '0'; buf[n + 2] = 0; }
    }
    snprintf(out, cap, "%s", buf);
}

AXM_EXPORT const char* axm_str_i64(int64_t x) {
    AxSb* sb = (AxSb*)axm_sb_new();
    axm_sb_add_i64(sb, x);
    return axm_sb_finish(sb);
}

AXM_EXPORT const char* axm_str_f64(double x) {
    char buf[64];
    format_f64(x, buf, sizeof(buf));
    return axm_str_dup(buf);
}

AXM_EXPORT const char* axm_str_f32(float xf) {
    double x = (double)xf;
    if (isnan(x)) return "nan";
    if (isinf(x)) return signbit(x) ? "-inf" : "inf";
    if (x == 0.0f) return signbit(x) ? "-0.0" : "0.0";
    char buf[64];
    for (int p = 1; p <= 9; ++p) {
        snprintf(buf, sizeof(buf), "%.*g", p, x);
        if (strtof(buf, NULL) == xf) break;
    }
    if (!strchr(buf, '.') && !strchr(buf, 'e') && !strchr(buf, 'E')) {
        size_t n = strlen(buf);
        if (n + 2 < sizeof(buf)) { buf[n] = '.'; buf[n + 1] = '0'; buf[n + 2] = 0; }
    }
    return axm_str_dup(buf);
}

AXM_EXPORT const char* axm_str_bool(int64_t b) {
    return b ? "true" : "false";
}

AXM_EXPORT const char* axm_str_char(int32_t cp) {
    char tmp[4];
    int n = utf8_encode(cp, tmp);
    char* p = (char*)axm_alloc(n + 1);
    memcpy(p, tmp, (size_t)n);
    p[n] = 0;
    return p;
}

AXM_EXPORT const char* axm_str_ordering(int32_t tag) {
    if (tag <= 0) return "Lt";
    if (tag == 1) return "Eq";
    return "Gt";
}

AXM_EXPORT const char* axm_fmt(const char* fmt, void* args_vec) {
    if (!fmt) fmt = "";
    AxVec* args = (AxVec*)args_vec;
    int64_t len = (int64_t)strlen(fmt);
    AxSb* sb = (AxSb*)axm_sb_new();
    int64_t argi = 0;
    int64_t i = 0;
    while (i < len) {
        char c = fmt[i];
        if (c == '{') {
            if (i + 1 < len && fmt[i + 1] == '{') { axm_sb_add_str(sb, "{"); i += 2; continue; }
            if (i + 1 < len && fmt[i + 1] == '}') {
                if (argi >= args->len) axm_trap_code("E1007", "fmt: too few arguments");
                const char* a = (const char*)(uintptr_t)args->data[argi++];
                axm_sb_add_str(sb, a ? a : "");
                i += 2;
                continue;
            }
            axm_trap_code("E1007", "fmt: invalid placeholder");
        } else if (c == '}') {
            if (i + 1 < len && fmt[i + 1] == '}') { axm_sb_add_str(sb, "}"); i += 2; continue; }
            axm_trap_code("E1007", "fmt: unmatched '}'");
        } else {
            char tmp[2] = { c, 0 };
            axm_sb_add_str(sb, tmp);
            ++i;
        }
    }
    if (argi != args->len) axm_trap_code("E1007", "fmt: too many arguments");
    return axm_sb_finish(sb);
}

AXM_EXPORT void axm_print_str(const char* s) { if (s) fputs(s, stdout); }
AXM_EXPORT void axm_eprint_str(const char* s) { if (s) fputs(s, stderr); }
AXM_EXPORT void axm_flush(void) { fflush(NULL); }

#if defined(_WIN32)
#include <windows.h>
AXM_EXPORT int64_t axm_now_ms(void) {
    static LARGE_INTEGER freq = {0};
    LARGE_INTEGER counter;
    if (freq.QuadPart == 0) QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&counter);
    return axm_int_from_i64((int64_t)(counter.QuadPart * 1000 / freq.QuadPart));
}
#else
#include <time.h>
AXM_EXPORT int64_t axm_now_ms(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return axm_int_from_i64((int64_t)ts.tv_sec * 1000 + ts.tv_nsec / 1000000);
}
#endif

AXM_EXPORT void* axm_read_line_opt(void) {
    int64_t cap = 64, len = 0;
    char* buf = (char*)axm_alloc(cap);
    int c;
    int any = 0;
    while ((c = getchar()) != EOF) {
        any = 1;
        if (c == '\n') break;
        if (len + 2 >= cap) { cap *= 2; buf = (char*)axm_realloc(buf, cap); }
        buf[len++] = (char)c;
    }
    if (!any) return NULL;
    if (len > 0 && buf[len - 1] == '\r') --len;
    buf[len] = 0;
    return axm_opt_some((int64_t)(uintptr_t)buf);
}

static char* read_all_stdin(int64_t* outLen) {
    int64_t cap = 256, len = 0;
    char* buf = (char*)axm_alloc(cap);
    int c;
    while ((c = getchar()) != EOF) {
        if (len + 2 >= cap) { cap *= 2; buf = (char*)axm_realloc(buf, cap); }
        buf[len++] = (char)c;
    }
    buf[len] = 0;
    if (outLen) *outLen = len;
    return buf;
}

AXM_EXPORT const char* axm_read_all(void) {
    char* b = read_all_stdin(NULL);
    return b;
}

AXM_EXPORT void* axm_read_ints(void) {
    char* text = read_all_stdin(NULL);
    AxVec* v = (AxVec*)axm_vec_new(0);
    const char* p = text;
    while (*p) {
        while (*p && (*p == ' ' || *p == '\t' || *p == '\n' || *p == '\r' || *p == '\v' || *p == '\f')) ++p;
        if (!*p) break;
        const char* start = p;
        if (*p == '+' || *p == '-') ++p;
        if (!(*p >= '0' && *p <= '9')) axm_trap_code("E1007", "read_ints: malformed integer token");
        while (*p >= '0' && *p <= '9') ++p;
        if (*p && !(*p == ' ' || *p == '\t' || *p == '\n' || *p == '\r' || *p == '\v' || *p == '\f')) axm_trap_code("E1007", "read_ints: malformed integer token");
        int64_t n = (int64_t)(p - start);
        char* tmp = (char*)malloc((size_t)n + 1);
        if (!tmp) axm_trap("out of memory");
        memcpy(tmp, start, (size_t)n);
        tmp[n] = 0;
        void* opt = axm_parse_int_opt(tmp);
        free(tmp);
        if (!opt) axm_trap_code("E1007", "read_ints: malformed integer token");
        axm_vec_push(v, axm_opt_get(opt));
    }
    return v;
}

/* ------------------------------------------------------------------ */
/* Boxed Opt / Res / List / Tuple                                      */
/* ------------------------------------------------------------------ */

AXM_EXPORT void* axm_opt_some(int64_t word) {
    int64_t* box = (int64_t*)axm_alloc(sizeof(int64_t));
    *box = word;
    return box;
}

AXM_EXPORT int64_t axm_opt_get(void* box) {
    if (!box) axm_trap("Option is None");
    return *(int64_t*)box;
}

AXM_EXPORT int64_t axm_opt_is_some(void* box) {
    return box != NULL ? 1 : 0;
}

AXM_EXPORT void* axm_res_ok(int64_t word) {
    AxRes* r = (AxRes*)axm_alloc(sizeof(AxRes));
    r->tag = 0;
    r->val = word;
    return r;
}

AXM_EXPORT void* axm_res_err(int64_t word) {
    AxRes* r = (AxRes*)axm_alloc(sizeof(AxRes));
    r->tag = 1;
    r->val = word;
    return r;
}

AXM_EXPORT int64_t axm_res_tag(void* p) {
    if (!p) axm_trap("invalid Res value");
    return ((AxRes*)p)->tag;
}

AXM_EXPORT int64_t axm_res_val(void* p) {
    if (!p) axm_trap("invalid Res value");
    return ((AxRes*)p)->val;
}

AXM_EXPORT void* axm_list_cons(int64_t head, void* tail) {
    AxCons* c = (AxCons*)axm_alloc(sizeof(AxCons));
    c->head = head;
    c->tail = (AxCons*)tail;
    return c;
}

AXM_EXPORT int64_t axm_list_head(void* list) {
    if (!list) axm_trap("Nil has no head");
    return ((AxCons*)list)->head;
}

AXM_EXPORT void* axm_list_tail(void* list) {
    if (!list) axm_trap("Nil has no tail");
    return ((AxCons*)list)->tail;
}

AXM_EXPORT int64_t axm_list_len(void* list) {
    int64_t n = 0;
    AxCons* c = (AxCons*)list;
    while (c) { ++n; c = c->tail; }
    return n;
}

AXM_EXPORT int64_t axm_list_nth(void* list, int64_t index) {
    if (index < 0) axm_trap_code("E1005", "at: list index out of bounds");
    AxCons* c = (AxCons*)list;
    int64_t i = 0;
    while (c && i < index) { c = c->tail; ++i; }
    if (!c) axm_trap_code("E1005", "at: list index out of bounds");
    return c->head;
}

AXM_EXPORT void* axm_tuple_new(int64_t n) {
    if (n < 0) axm_trap_code("E1007", "negative tuple size");
    AxTuple* t = (AxTuple*)axm_alloc(sizeof(AxTuple));
    t->len = n;
    t->data = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    return t;
}

AXM_EXPORT void axm_tuple_set(void* tup, int64_t i, int64_t word) {
    AxTuple* t = (AxTuple*)tup;
    if (!t || i < 0 || i >= t->len) axm_trap_code("E1005", "tuple index out of bounds");
    t->data[i] = word;
}

AXM_EXPORT int64_t axm_tuple_get(void* tup, int64_t i) {
    AxTuple* t = (AxTuple*)tup;
    if (!t || i < 0 || i >= t->len) axm_trap_code("E1005", "tuple index out of bounds");
    return t->data[i];
}

AXM_EXPORT int64_t axm_tuple_len(void* tup) {
    AxTuple* t = (AxTuple*)tup;
    return t ? t->len : 0;
}

/* ------------------------------------------------------------------ */
/* Dynamic Vec                                                         */
/* ------------------------------------------------------------------ */

AXM_EXPORT void* axm_vec_new(int64_t cap) {
    if (cap < 0) axm_trap_code("E1007", "vec: negative capacity");
    AxVec* v = (AxVec*)axm_alloc(sizeof(AxVec));
    v->len = 0;
    v->cap = cap;
    v->data = cap > 0 ? (int64_t*)axm_alloc(cap * (int64_t)sizeof(int64_t)) : NULL;
    return v;
}

AXM_EXPORT void* axm_vec_fill(int64_t n, int64_t word) {
    if (n < 0) axm_trap_code("E1007", "vec: negative length");
    AxVec* v = (AxVec*)axm_vec_new(n);
    for (int64_t i = 0; i < n; ++i) v->data[i] = word;
    v->len = n;
    return v;
}

AXM_EXPORT int64_t axm_vec_len(void* p) { return p ? ((AxVec*)p)->len : 0; }

AXM_EXPORT void axm_vec_reserve(void* p, int64_t need) {
    AxVec* v = (AxVec*)p;
    if (need <= v->cap) return;
    int64_t cap = v->cap ? v->cap : 4;
    while (cap < need) cap *= 2;
    v->data = (int64_t*)axm_realloc(v->data, cap * (int64_t)sizeof(int64_t));
    v->cap = cap;
}

AXM_EXPORT void axm_vec_push(void* p, int64_t word) {
    AxVec* v = (AxVec*)p;
    axm_vec_reserve(v, v->len + 1);
    v->data[v->len++] = word;
}

AXM_EXPORT int64_t axm_vec_at(void* p, int64_t i) {
    AxVec* v = (AxVec*)p;
    if (i < 0 || i >= v->len) axm_trap_code("E1005", "at: index out of bounds");
    return v->data[i];
}

AXM_EXPORT void axm_vec_set(void* p, int64_t i, int64_t word) {
    AxVec* v = (AxVec*)p;
    if (i < 0 || i >= v->len) axm_trap_code("E1005", "set!: index out of bounds");
    v->data[i] = word;
}

AXM_EXPORT void axm_vec_insert(void* p, int64_t i, int64_t word) {
    AxVec* v = (AxVec*)p;
    if (i < 0 || i > v->len) axm_trap_code("E1005", "insert!: index out of bounds");
    axm_vec_reserve(v, v->len + 1);
    if (i < v->len) memmove(v->data + i + 1, v->data + i, (size_t)(v->len - i) * sizeof(int64_t));
    v->data[i] = word;
    v->len++;
}

AXM_EXPORT void axm_vec_erase(void* p, int64_t i) {
    AxVec* v = (AxVec*)p;
    if (i < 0 || i >= v->len) axm_trap_code("E1005", "erase!: index out of bounds");
    if (i + 1 < v->len) memmove(v->data + i, v->data + i + 1, (size_t)(v->len - i - 1) * sizeof(int64_t));
    v->len--;
}

AXM_EXPORT void axm_vec_clear(void* p) { ((AxVec*)p)->len = 0; }

AXM_EXPORT void* axm_vec_get_opt(void* p, int64_t i) {
    AxVec* v = (AxVec*)p;
    if (i < 0 || i >= v->len) return NULL;
    return axm_opt_some(v->data[i]);
}

AXM_EXPORT void* axm_vec_pop_opt(void* p) {
    AxVec* v = (AxVec*)p;
    if (v->len == 0) return NULL;
    return axm_opt_some(v->data[--v->len]);
}

AXM_EXPORT void* axm_vec_slice(void* p, int64_t start, int64_t end) {
    AxVec* v = (AxVec*)p;
    if (start < 0 || end < start || end > v->len) axm_trap_code("E1005", "slice: range out of bounds");
    AxVec* r = (AxVec*)axm_vec_new(end - start);
    for (int64_t i = start; i < end; ++i) r->data[r->len++] = v->data[i];
    return r;
}

AXM_EXPORT void* axm_vec_append(void* a, void* b) {
    AxVec* va = (AxVec*)a;
    AxVec* vb = (AxVec*)b;
    AxVec* r = (AxVec*)axm_vec_new(va->len + vb->len);
    if (va->len > 0) memcpy(r->data, va->data, (size_t)va->len * sizeof(int64_t));
    if (vb->len > 0) memcpy(r->data + va->len, vb->data, (size_t)vb->len * sizeof(int64_t));
    r->len = va->len + vb->len;
    return r;
}

AXM_EXPORT void* axm_vec_concat(void* vecOfVecs) {
    AxVec* outer = (AxVec*)vecOfVecs;
    AxVec* r = (AxVec*)axm_vec_new(0);
    for (int64_t i = 0; i < outer->len; ++i) {
        AxVec* inner = (AxVec*)(uintptr_t)outer->data[i];
        if (!inner) continue;
        axm_vec_reserve(r, r->len + inner->len);
        if (inner->len > 0) memcpy(r->data + r->len, inner->data, (size_t)inner->len * sizeof(int64_t));
        r->len += inner->len;
    }
    return r;
}

AXM_EXPORT void axm_vec_reverse(void* p) {
    AxVec* v = (AxVec*)p;
    for (int64_t i = 0, j = v->len - 1; i < j; ++i, --j) {
        int64_t t = v->data[i];
        v->data[i] = v->data[j];
        v->data[j] = t;
    }
}

/* Closure layout: first word is the code pointer; remaining words are captures. */
static int64_t call0(void* clos) {
    typedef int64_t (*F)(void*);
    return ((F)(*(void**)clos))(clos);
}
static int64_t call1(void* clos, int64_t a) {
    typedef int64_t (*F)(void*, int64_t);
    return ((F)(*(void**)clos))(clos, a);
}
static int64_t call2(void* clos, int64_t a, int64_t b) {
    typedef int64_t (*F)(void*, int64_t, int64_t);
    return ((F)(*(void**)clos))(clos, a, b);
}

/* Parallel index loop: __par_for(start, end, fn) invokes fn(i) for
 * i in [start, end) across worker threads with static chunk scheduling.
 * Captured state must be read-only and writes must be to disjoint indices. */
#if defined(_WIN32)
typedef struct {
    int64_t start;
    int64_t end;
    void* fn;
} AxParForTask;

static DWORD WINAPI axm_par_for_worker(LPVOID arg) {
    AxParForTask* task = (AxParForTask*)arg;
    for (int64_t i = task->start; i < task->end; ++i) {
        call1(task->fn, axm_int_from_i64(i));
    }
    return 0;
}

AXM_EXPORT void axm_par_for(int64_t start, int64_t end, void* fn) {
    if (end <= start) return;
    axm_big_init_small();
    SYSTEM_INFO si;
    GetSystemInfo(&si);
    int nthreads = (int)si.dwNumberOfProcessors;
    if (nthreads < 1) nthreads = 1;
    if (nthreads > 16) nthreads = 16;
    int64_t total = end - start;
    if (total < nthreads) nthreads = (int)total;
    HANDLE handles[16];
    AxParForTask tasks[16];
    int spawned = 0;
    for (int t = 0; t < nthreads; ++t) {
        tasks[t].start = start + (total * t) / nthreads;
        tasks[t].end = start + (total * (t + 1)) / nthreads;
        tasks[t].fn = fn;
        handles[t] = CreateThread(NULL, 0, axm_par_for_worker, &tasks[t], 0, NULL);
        if (!handles[t]) axm_trap("par_for: CreateThread failed");
        spawned++;
    }
    if (spawned > 1) {
        WaitForMultipleObjects((DWORD)spawned, handles, TRUE, INFINITE);
    } else if (spawned == 1) {
        WaitForSingleObject(handles[0], INFINITE);
    }
    for (int t = 0; t < spawned; ++t) CloseHandle(handles[t]);
}
#else
AXM_EXPORT void axm_par_for(int64_t start, int64_t end, void* fn) {
    if (end <= start) return;
    axm_big_init_small();
    for (int64_t i = start; i < end; ++i) call1(fn, axm_int_from_i64(i));
}
#endif

static int cmp_sign(int64_t ord) {
    if (ord <= 0) return -1;
    if (ord == 1) return 0;
    return 1;
}

static void merge_sort_rec(int64_t* a, int64_t* tmp, int64_t n, void* cmp) {
    if (n <= 1) return;
    int64_t mid = n / 2;
    merge_sort_rec(a, tmp, mid, cmp);
    merge_sort_rec(a + mid, tmp, n - mid, cmp);
    int64_t i = 0, j = mid, k = 0;
    while (i < mid && j < n) {
        /* stable: left wins on <= */
        if (cmp_sign(call2(cmp, a[i], a[j])) <= 0) tmp[k++] = a[i++];
        else tmp[k++] = a[j++];
    }
    while (i < mid) tmp[k++] = a[i++];
    while (j < n) tmp[k++] = a[j++];
    memcpy(a, tmp, (size_t)n * sizeof(int64_t));
}

AXM_EXPORT void axm_vec_sort(void* p, void* cmp) {
    AxVec* v = (AxVec*)p;
    if (v->len <= 1) return;
    int64_t* tmp = (int64_t*)axm_alloc(v->len * (int64_t)sizeof(int64_t));
    merge_sort_rec(v->data, tmp, v->len, cmp);
}

AXM_EXPORT void* axm_vec_sorted(void* p, void* cmp) {
    AxVec* v = (AxVec*)p;
    AxVec* r = (AxVec*)axm_vec_slice(v, 0, v->len);
    axm_vec_sort(r, cmp);
    return r;
}

typedef struct { int64_t key; int64_t val; } AxKV;
static void merge_sort_kv(AxKV* a, AxKV* tmp, int64_t n, void* cmp) {
    if (n <= 1) return;
    int64_t mid = n / 2;
    merge_sort_kv(a, tmp, mid, cmp);
    merge_sort_kv(a + mid, tmp, n - mid, cmp);
    int64_t i = 0, j = mid, k = 0;
    while (i < mid && j < n) {
        if (cmp_sign(call2(cmp, a[i].key, a[j].key)) <= 0) tmp[k++] = a[i++];
        else tmp[k++] = a[j++];
    }
    while (i < mid) tmp[k++] = a[i++];
    while (j < n) tmp[k++] = a[j++];
    memcpy(a, tmp, (size_t)n * sizeof(AxKV));
}

AXM_EXPORT void axm_vec_sort_by_key(void* p, void* keyfn, void* cmp) {
    AxVec* v = (AxVec*)p;
    if (v->len <= 1) return;
    AxKV* kv = (AxKV*)axm_alloc(v->len * (int64_t)sizeof(AxKV));
    for (int64_t i = 0; i < v->len; ++i) {
        kv[i].val = v->data[i];
        kv[i].key = call1(keyfn, v->data[i]); /* key evaluated once, left-to-right */
    }
    AxKV* tmp = (AxKV*)axm_alloc(v->len * (int64_t)sizeof(AxKV));
    merge_sort_kv(kv, tmp, v->len, cmp);
    for (int64_t i = 0; i < v->len; ++i) v->data[i] = kv[i].val;
}

AXM_EXPORT void* axm_vec_map(void* p, void* fn) {
    AxVec* v = (AxVec*)p;
    AxVec* r = (AxVec*)axm_vec_new(v->len);
    for (int64_t i = 0; i < v->len; ++i) r->data[i] = call1(fn, v->data[i]);
    r->len = v->len;
    return r;
}

AXM_EXPORT void* axm_vec_filter(void* p, void* pred) {
    AxVec* v = (AxVec*)p;
    AxVec* r = (AxVec*)axm_vec_new(0);
    for (int64_t i = 0; i < v->len; ++i) {
        if (call1(pred, v->data[i])) axm_vec_push(r, v->data[i]);
    }
    return r;
}

AXM_EXPORT int64_t axm_vec_count(void* p, void* pred) {
    AxVec* v = (AxVec*)p;
    int64_t n = 0;
    for (int64_t i = 0; i < v->len; ++i) if (call1(pred, v->data[i])) ++n;
    return n;
}

AXM_EXPORT void* axm_vec_find_opt(void* p, void* pred) {
    AxVec* v = (AxVec*)p;
    for (int64_t i = 0; i < v->len; ++i) {
        if (call1(pred, v->data[i])) return axm_opt_some(v->data[i]);
    }
    return NULL;
}

AXM_EXPORT int64_t axm_vec_fold(void* p, int64_t init, void* fn) {
    AxVec* v = (AxVec*)p;
    int64_t acc = init;
    for (int64_t i = 0; i < v->len; ++i) acc = call2(fn, acc, v->data[i]);
    return acc;
}

AXM_EXPORT int64_t axm_vec_fold_right(void* p, int64_t init, void* fn) {
    AxVec* v = (AxVec*)p;
    int64_t acc = init;
    for (int64_t i = v->len - 1; i >= 0; --i) acc = call2(fn, v->data[i], acc);
    return acc;
}

AXM_EXPORT void* axm_vec_flat(void* p, void* fn) {
    AxVec* v = (AxVec*)p;
    AxVec* r = (AxVec*)axm_vec_new(0);
    for (int64_t i = 0; i < v->len; ++i) {
        int64_t w = call1(fn, v->data[i]);
        AxVec* inner = (AxVec*)(uintptr_t)w;
        if (!inner) continue;
        axm_vec_reserve(r, r->len + inner->len);
        if (inner->len > 0) memcpy(r->data + r->len, inner->data, (size_t)inner->len * sizeof(int64_t));
        r->len += inner->len;
    }
    return r;
}

AXM_EXPORT void* axm_vec_accumulate(void* p, int64_t init, void* fn) {
    AxVec* v = (AxVec*)p;
    AxVec* r = (AxVec*)axm_vec_new(v->len + 1);
    r->data[0] = init;
    int64_t acc = init;
    for (int64_t i = 0; i < v->len; ++i) {
        acc = call2(fn, acc, v->data[i]);
        r->data[i + 1] = acc;
    }
    r->len = v->len + 1;
    return r;
}

AXM_EXPORT int64_t axm_vec_lower_bound(void* p, int64_t key, void* cmp) {
    AxVec* v = (AxVec*)p;
    int64_t lo = 0, hi = v->len;
    while (lo < hi) {
        int64_t mid = lo + (hi - lo) / 2;
        /* first index with cmp(v[mid], key) != Lt */
        if (call2(cmp, v->data[mid], key) == 0) lo = mid + 1;
        else hi = mid;
    }
    return lo;
}

AXM_EXPORT int64_t axm_vec_upper_bound(void* p, int64_t key, void* cmp) {
    AxVec* v = (AxVec*)p;
    int64_t lo = 0, hi = v->len;
    while (lo < hi) {
        int64_t mid = lo + (hi - lo) / 2;
        if (call2(cmp, v->data[mid], key) == 2) hi = mid;
        else lo = mid + 1;
    }
    return lo;
}

AXM_EXPORT int64_t axm_vec_binary_search(void* p, int64_t key, void* cmp) {
    AxVec* v = (AxVec*)p;
    int64_t i = axm_vec_lower_bound(p, key, cmp);
    if (i < v->len && call2(cmp, v->data[i], key) == 1) return 1;
    return 0;
}

AXM_EXPORT void* axm_vec_min_opt(void* p, void* cmp) {
    AxVec* v = (AxVec*)p;
    if (v->len == 0) return NULL;
    int64_t best = v->data[0];
    for (int64_t i = 1; i < v->len; ++i) {
        if (call2(cmp, v->data[i], best) == 0) best = v->data[i];
    }
    return axm_opt_some(best);
}

AXM_EXPORT void* axm_vec_max_opt(void* p, void* cmp) {
    AxVec* v = (AxVec*)p;
    if (v->len == 0) return NULL;
    int64_t best = v->data[0];
    for (int64_t i = 1; i < v->len; ++i) {
        if (call2(cmp, v->data[i], best) == 2) best = v->data[i];
    }
    return axm_opt_some(best);
}

AXM_EXPORT void* axm_vec_unique(void* p, void* cmp) {
    AxVec* v = (AxVec*)p;
    AxVec* r = (AxVec*)axm_vec_new(0);
    for (int64_t i = 0; i < v->len; ++i) {
        int found = 0;
        for (int64_t j = 0; j < r->len; ++j) {
            if (call2(cmp, r->data[j], v->data[i]) == 1) { found = 1; break; }
        }
        if (!found) axm_vec_push(r, v->data[i]);
    }
    return r;
}

AXM_EXPORT void* axm_vec_enumerate(void* p) {
    AxVec* v = (AxVec*)p;
    AxVec* r = (AxVec*)axm_vec_new(v->len);
    for (int64_t i = 0; i < v->len; ++i) {
        AxTuple* t = (AxTuple*)axm_tuple_new(2);
        t->data[0] = axm_int_from_i64(i);
        t->data[1] = v->data[i];
        r->data[i] = (int64_t)(uintptr_t)t;
    }
    r->len = v->len;
    return r;
}

AXM_EXPORT void* axm_vec_zip(void* pa, void* pb) {
    AxVec* a = (AxVec*)pa;
    AxVec* b = (AxVec*)pb;
    int64_t n = a->len < b->len ? a->len : b->len;
    AxVec* r = (AxVec*)axm_vec_new(n);
    for (int64_t i = 0; i < n; ++i) {
        AxTuple* t = (AxTuple*)axm_tuple_new(2);
        t->data[0] = a->data[i];
        t->data[1] = b->data[i];
        r->data[i] = (int64_t)(uintptr_t)t;
    }
    r->len = n;
    return r;
}

AXM_EXPORT void* axm_range(int64_t ha, int64_t hb, int64_t hstep) {
    int64_t zero = axm_int_from_i64(0);
    if (axm_int_cmp_raw(hstep, zero) == 0) axm_trap_code("E1007", "range: step must be non-zero");
    AxVec* r = (AxVec*)axm_vec_new(0);
    int forward = axm_int_cmp_raw(hstep, zero) > 0;
    int64_t x = ha;
    while (forward ? axm_int_cmp_raw(x, hb) < 0 : axm_int_cmp_raw(x, hb) > 0) {
        axm_vec_push(r, x);
        x = axm_int_add(x, hstep);
    }
    return r;
}

/* ------------------------------------------------------------------ */
/* Ordered Set / Map (sorted array + comparator closure)               */
/* ------------------------------------------------------------------ */

AXM_EXPORT void* axm_set_new(void* cmp) {
    AxSet* s = (AxSet*)axm_alloc(sizeof(AxSet));
    s->cmp = cmp;
    return s;
}

static int64_t set_lower(AxSet* s, int64_t v) {
    int64_t lo = 0, hi = s->len;
    while (lo < hi) {
        int64_t mid = lo + (hi - lo) / 2;
        if (call2(s->cmp, s->data[mid], v) == 0) lo = mid + 1;
        else hi = mid;
    }
    return lo;
}

static void set_reserve(AxSet* s, int64_t need) {
    if (need <= s->cap) return;
    int64_t cap = s->cap ? s->cap : 8;
    while (cap < need) cap *= 2;
    s->data = (int64_t*)axm_realloc(s->data, cap * (int64_t)sizeof(int64_t));
    s->cap = cap;
}

AXM_EXPORT void axm_set_insert(void* p, int64_t v) {
    AxSet* s = (AxSet*)p;
    int64_t i = set_lower(s, v);
    if (i < s->len && call2(s->cmp, s->data[i], v) == 1) return;
    set_reserve(s, s->len + 1);
    if (i < s->len) memmove(s->data + i + 1, s->data + i, (size_t)(s->len - i) * sizeof(int64_t));
    s->data[i] = v;
    s->len++;
}

AXM_EXPORT int64_t axm_set_contains(void* p, int64_t v) {
    AxSet* s = (AxSet*)p;
    int64_t i = set_lower(s, v);
    return (i < s->len && call2(s->cmp, s->data[i], v) == 1) ? 1 : 0;
}

AXM_EXPORT void axm_set_erase(void* p, int64_t v) {
    AxSet* s = (AxSet*)p;
    int64_t i = set_lower(s, v);
    if (i < s->len && call2(s->cmp, s->data[i], v) == 1) {
        if (i + 1 < s->len) memmove(s->data + i, s->data + i + 1, (size_t)(s->len - i - 1) * sizeof(int64_t));
        s->len--;
    }
}

AXM_EXPORT void axm_set_clear(void* p) { ((AxSet*)p)->len = 0; }
AXM_EXPORT int64_t axm_set_len(void* p) { return p ? ((AxSet*)p)->len : 0; }

AXM_EXPORT int64_t axm_set_at(void* p, int64_t i) {
    AxSet* s = (AxSet*)p;
    if (i < 0 || i >= s->len) axm_trap_code("E1005", "at: set index out of bounds");
    return s->data[i];
}

AXM_EXPORT void* axm_map_new(void* cmp) {
    AxMap* m = (AxMap*)axm_alloc(sizeof(AxMap));
    m->cmp = cmp;
    return m;
}

static int64_t map_lower(AxMap* m, int64_t key) {
    int64_t lo = 0, hi = m->len;
    while (lo < hi) {
        int64_t mid = lo + (hi - lo) / 2;
        if (call2(m->cmp, m->data[mid].k, key) == 0) lo = mid + 1;
        else hi = mid;
    }
    return lo;
}

static void map_reserve(AxMap* m, int64_t need) {
    if (need <= m->cap) return;
    int64_t cap = m->cap ? m->cap : 8;
    while (cap < need) cap *= 2;
    m->data = (AxEntry*)axm_realloc(m->data, cap * (int64_t)sizeof(AxEntry));
    m->cap = cap;
}

AXM_EXPORT void axm_map_set(void* p, int64_t key, int64_t val) {
    AxMap* m = (AxMap*)p;
    int64_t i = map_lower(m, key);
    if (i < m->len && call2(m->cmp, m->data[i].k, key) == 1) {
        m->data[i].v = val;
        return;
    }
    map_reserve(m, m->len + 1);
    if (i < m->len) memmove(m->data + i + 1, m->data + i, (size_t)(m->len - i) * sizeof(AxEntry));
    m->data[i].k = key;
    m->data[i].v = val;
    m->len++;
}

AXM_EXPORT int64_t axm_map_contains(void* p, int64_t key) {
    AxMap* m = (AxMap*)p;
    int64_t i = map_lower(m, key);
    return (i < m->len && call2(m->cmp, m->data[i].k, key) == 1) ? 1 : 0;
}

AXM_EXPORT void* axm_map_get_opt(void* p, int64_t key) {
    AxMap* m = (AxMap*)p;
    int64_t i = map_lower(m, key);
    if (i < m->len && call2(m->cmp, m->data[i].k, key) == 1) return axm_opt_some(m->data[i].v);
    return NULL;
}

AXM_EXPORT int64_t axm_map_at(void* p, int64_t key) {
    AxMap* m = (AxMap*)p;
    int64_t i = map_lower(m, key);
    if (i < m->len && call2(m->cmp, m->data[i].k, key) == 1) return m->data[i].v;
    axm_trap_code("E1005", "at: map key not found");
    return 0;
}

AXM_EXPORT void axm_map_erase(void* p, int64_t key) {
    AxMap* m = (AxMap*)p;
    int64_t i = map_lower(m, key);
    if (i < m->len && call2(m->cmp, m->data[i].k, key) == 1) {
        if (i + 1 < m->len) memmove(m->data + i, m->data + i + 1, (size_t)(m->len - i - 1) * sizeof(AxEntry));
        m->len--;
    }
}

AXM_EXPORT void axm_map_clear(void* p) { ((AxMap*)p)->len = 0; }
AXM_EXPORT int64_t axm_map_len(void* p) { return p ? ((AxMap*)p)->len : 0; }

AXM_EXPORT void* axm_map_keys(void* p) {
    AxMap* m = (AxMap*)p;
    AxVec* r = (AxVec*)axm_vec_new(m->len);
    for (int64_t i = 0; i < m->len; ++i) r->data[i] = m->data[i].k;
    r->len = m->len;
    return r;
}

AXM_EXPORT void* axm_map_values(void* p) {
    AxMap* m = (AxMap*)p;
    AxVec* r = (AxVec*)axm_vec_new(m->len);
    for (int64_t i = 0; i < m->len; ++i) r->data[i] = m->data[i].v;
    r->len = m->len;
    return r;
}

AXM_EXPORT int64_t axm_map_key_at(void* p, int64_t i) {
    AxMap* m = (AxMap*)p;
    if (i < 0 || i >= m->len) axm_trap_code("E1005", "at: map index out of bounds");
    return m->data[i].k;
}

AXM_EXPORT int64_t axm_map_val_at(void* p, int64_t i) {
    AxMap* m = (AxMap*)p;
    if (i < 0 || i >= m->len) axm_trap_code("E1005", "at: map index out of bounds");
    return m->data[i].v;
}

AXM_EXPORT void* axm_vec_group_by(void* p, void* keyfn, void* keycmp) {
    AxVec* v = (AxVec*)p;
    AxMap* m = (AxMap*)axm_map_new(keycmp);
    for (int64_t i = 0; i < v->len; ++i) {
        int64_t key = call1(keyfn, v->data[i]);
        int64_t idx = map_lower(m, key);
        if (idx < m->len && call2(m->cmp, m->data[idx].k, key) == 1) {
            AxVec* g = (AxVec*)(uintptr_t)m->data[idx].v;
            axm_vec_push(g, v->data[i]);
        } else {
            AxVec* g = (AxVec*)axm_vec_new(0);
            axm_vec_push(g, v->data[i]);
            /* insert sorted at idx */
            map_reserve(m, m->len + 1);
            if (idx < m->len) memmove(m->data + idx + 1, m->data + idx, (size_t)(m->len - idx) * sizeof(AxEntry));
            m->data[idx].k = key;
            m->data[idx].v = (int64_t)(uintptr_t)g;
            m->len++;
        }
    }
    return m;
}

/* ------------------------------------------------------------------ */
/* Closures                                                            */
/* ------------------------------------------------------------------ */

AXM_EXPORT void* axm_closure_new(int64_t ncaptures, void* code) {
    if (ncaptures < 0) axm_trap("negative closure size");
    int64_t* obj = (int64_t*)axm_alloc((1 + ncaptures) * (int64_t)sizeof(int64_t));
    obj[0] = (int64_t)(uintptr_t)code;
    return obj;
}

AXM_EXPORT void axm_closure_set(void* clos, int64_t index, int64_t word) {
    ((int64_t*)clos)[1 + index] = word;
}

AXM_EXPORT int64_t axm_closure_get(void* clos, int64_t index) {
    return ((int64_t*)clos)[1 + index];
}

AXM_EXPORT void* axm_closure_code(void* clos) {
    return (void*)(uintptr_t)((int64_t*)clos)[0];
}

/* ------------------------------------------------------------------ */
/* Ordering / comparison helpers                                       */
/* ------------------------------------------------------------------ */

AXM_EXPORT int32_t axm_cmp_i64(int64_t a, int64_t b) {
    return a < b ? 0 : (a > b ? 2 : 1);
}

AXM_EXPORT int32_t axm_cmp_bool(int64_t a, int64_t b) {
    return axm_cmp_i64(a ? 1 : 0, b ? 1 : 0);
}

AXM_EXPORT int32_t axm_cmp_char(int32_t a, int32_t b) {
    uint32_t ua = (uint32_t)a, ub = (uint32_t)b;
    return ua < ub ? 0 : (ua > ub ? 2 : 1);
}

AXM_EXPORT int32_t axm_cmp_f64_bits(int64_t aBits, int64_t bBits) {
    uint64_t ua = (uint64_t)aBits, ub = (uint64_t)bBits;
    uint64_t ka = (ua >> 63) ? ~ua : (ua ^ 0x8000000000000000ULL);
    uint64_t kb = (ub >> 63) ? ~ub : (ub ^ 0x8000000000000000ULL);
    return ka < kb ? 0 : (ka > kb ? 2 : 1);
}

AXM_EXPORT int32_t axm_cmp_str(const char* a, const char* b) {
    if (!a) a = "";
    if (!b) b = "";
    int c = strcmp(a, b);
    return c < 0 ? 0 : (c > 0 ? 2 : 1);
}

AXM_EXPORT int32_t axm_total_cmp(double a, double b) {
    int64_t ab, bb;
    memcpy(&ab, &a, sizeof(ab));
    memcpy(&bb, &b, sizeof(bb));
    return axm_cmp_f64_bits(ab, bb);
}

AXM_EXPORT int64_t axm_nan(double x) {
    return isnan(x) ? 1 : 0;
}

/* ------------------------------------------------------------------ */
/* Numeric prelude helpers                                             */
/* ------------------------------------------------------------------ */

AXM_EXPORT int64_t axm_pow_i64(int64_t base, int64_t exp) {
    if (exp < 0) axm_trap_code("E1007", "pow: negative exponent");
    uint64_t result = 1;
    uint64_t b = (uint64_t)base;
    uint64_t e = (uint64_t)exp;
    while (e > 0) {
        if (e & 1) result *= b;
        b *= b;
        e >>= 1;
    }
    return (int64_t)result;
}

AXM_EXPORT double axm_pow_f64(double base, int64_t exp) {
    if (exp < 0) axm_trap_code("E1007", "pow: negative exponent");
    double result = 1.0;
    double b = base;
    uint64_t e = (uint64_t)exp;
    while (e > 0) {
        if (e & 1) result *= b;
        b *= b;
        e >>= 1;
    }
    return result;
}

AXM_EXPORT int64_t axm_gcd_i64(int64_t a, int64_t b) {
    uint64_t ua = a < 0 ? (uint64_t)(-a) : (uint64_t)a;
    uint64_t ub = b < 0 ? (uint64_t)(-b) : (uint64_t)b;
    while (ub != 0) {
        uint64_t t = ua % ub;
        ua = ub;
        ub = t;
    }
    return (int64_t)ua;
}

AXM_EXPORT int64_t axm_lcm_i64(int64_t a, int64_t b) {
    if (a == 0 || b == 0) return 0;
    int64_t g = axm_gcd_i64(a, b);
    int64_t q = a / g;
    return q * b;
}

AXM_EXPORT double axm_floor_f64(double x) { return floor(x); }
AXM_EXPORT double axm_ceil_f64(double x) { return ceil(x); }
AXM_EXPORT double axm_trunc_f64(double x) { return trunc(x); }
AXM_EXPORT double axm_round_f64(double x) { return rint(x); }
AXM_EXPORT double axm_exp_f64(double x) { return exp(x); }
AXM_EXPORT double axm_log_f64(double x) { return log(x); }
AXM_EXPORT double axm_sin_f64(double x) { return sin(x); }
AXM_EXPORT double axm_cos_f64(double x) { return cos(x); }
AXM_EXPORT double axm_tan_f64(double x) { return tan(x); }
AXM_EXPORT double axm_sqrt_f64(double x) { return sqrt(x); }
AXM_EXPORT double axm_fabs_f64(double x) { return fabs(x); }

AXM_EXPORT int64_t axm_isqrt(int64_t n) {
    if (n < 0) axm_trap_code("E1007", "isqrt: negative argument");
    if (n == 0) return 0;
    uint64_t x = (uint64_t)n;
    uint64_t r = (uint64_t)sqrt((double)x);
    while ((r + 1) <= x / (r + 1)) ++r;
    while (r > x / r) --r;
    return (int64_t)r;
}

static uint64_t axm_mul_mod(uint64_t a, uint64_t b, uint64_t m) {
    uint64_t res = 0;
    a %= m;
    while (b > 0) {
        if (b & 1) res = (res >= m - a) ? (res - (m - a)) : (res + a);
        b >>= 1;
        if (b > 0) a = (a >= m - a) ? (a - (m - a)) : (a + a);
    }
    return res;
}

AXM_EXPORT int64_t axm_powmod(int64_t a, int64_t e, int64_t m) {
    if (e < 0) axm_trap_code("E1007", "powmod: negative exponent");
    if (m < 1) axm_trap_code("E1007", "powmod: modulus must be >= 1");
    uint64_t mod = (uint64_t)m;
    uint64_t base = (uint64_t)(a % m);
    if (a < 0) base = (base + mod) % mod;
    uint64_t result = 1 % mod;
    uint64_t exp = (uint64_t)e;
    while (exp > 0) {
        if (exp & 1) result = axm_mul_mod(result, base, mod);
        base = axm_mul_mod(base, base, mod);
        exp >>= 1;
    }
    return (int64_t)result;
}

AXM_EXPORT void* axm_invmod_opt(int64_t a, int64_t m) {
    if (m < 1) axm_trap_code("E1007", "invmod: modulus must be >= 1");
    int64_t old_r = a % m, r = m;
    if (old_r < 0) old_r += m;
    int64_t old_s = 1, s = 0;
    while (r != 0) {
        int64_t q = old_r / r;
        int64_t tr = old_r - q * r; old_r = r; r = tr;
        int64_t ts = old_s - q * s; old_s = s; s = ts;
    }
    if (old_r != 1) return NULL;
    int64_t inv = old_s % m;
    if (inv < 0) inv += m;
    return axm_opt_some(axm_int_from_i64(inv));
}

AXM_EXPORT int64_t axm_is_prime(int64_t n) {
    if (n < 2) return 0;
    if (n < 4) return 1;
    if ((n & 1) == 0) return 0;
    for (int64_t d = 3; d <= n / d; d += 2) {
        if (n % d == 0) return 0;
    }
    return 1;
}

AXM_EXPORT void* axm_factorize(int64_t n, void* cmp) {
    if (n < 1) axm_trap_code("E1007", "factorize: argument must be >= 1");
    AxMap* m = (AxMap*)axm_map_new(cmp);
    int64_t x = n;
    for (int64_t p = 2; p <= x / p; ++p) {
        if (x % p == 0) {
            int64_t cnt = 0;
            while (x % p == 0) { x /= p; ++cnt; }
            axm_map_set(m, axm_int_from_i64(p), axm_int_from_i64(cnt));
        }
    }
    if (x > 1) axm_map_set(m, axm_int_from_i64(x), axm_int_from_i64(1));
    return m;
}

AXM_EXPORT void* axm_sieve(int64_t n) {
    AxVec* v = (AxVec*)axm_vec_new(0);
    if (n < 2) return v;
    char* composite = (char*)axm_alloc(n + 1);
    for (int64_t i = 2; i <= n; ++i) {
        if (!composite[i]) {
            axm_vec_push(v, axm_int_from_i64(i));
            if (i <= n / i) {
                for (int64_t j = i * i; j <= n; j += i) composite[j] = 1;
            }
        }
    }
    return v;
}

AXM_EXPORT int64_t axm_ncr(int64_t n, int64_t k) {
    if (n < 0) axm_trap_code("E1007", "ncr: negative n");
    if (k < 0 || k > n) return 0;
    if (k > n - k) k = n - k;
    uint64_t result = 1;
    for (int64_t i = 1; i <= k; ++i) {
        uint64_t x = (uint64_t)(n - k + i);
        uint64_t d = (uint64_t)i;
        uint64_t g = (uint64_t)axm_gcd_i64((int64_t)x, (int64_t)d);
        x /= g; d /= g;
        g = (uint64_t)axm_gcd_i64((int64_t)result, (int64_t)d);
        result /= g; d /= g;
        if (d != 1) result /= d;
        result *= x;
    }
    return (int64_t)result;
}

AXM_EXPORT int64_t axm_npr(int64_t n, int64_t k) {
    if (n < 0) axm_trap_code("E1007", "npr: negative n");
    if (k < 0 || k > n) return 0;
    uint64_t result = 1;
    for (int64_t i = 0; i < k; ++i) result *= (uint64_t)(n - i);
    return (int64_t)result;
}

AXM_EXPORT int64_t axm_catalan(int64_t n) {
    if (n < 0) axm_trap_code("E1007", "catalan: negative n");
    if (n == 0) return 1;
    return axm_ncr(2 * n, n) / (n + 1);
}

AXM_EXPORT int64_t axm_fib(int64_t n) {
    if (n < 0) axm_trap_code("E1007", "fib: negative n");
    int64_t a = 0, b = 1;
    for (int64_t i = 0; i < n; ++i) {
        int64_t t = a + b;
        a = b;
        b = t;
    }
    return a;
}

/* ------------------------------------------------------------------ */
/* Random number generator: SplitMix64 seeding + xoshiro256**           */
/* ------------------------------------------------------------------ */

typedef struct { uint64_t s[4]; } AxRng;

static uint64_t splitmix64(uint64_t* x) {
    uint64_t z = (*x += 0x9e3779b97f4a7c15ULL);
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}

static uint64_t rotl64(uint64_t x, int k) {
    return (x << k) | (x >> (64 - k));
}

static uint64_t xoshiro_next(AxRng* r) {
    uint64_t* s = r->s;
    uint64_t result = rotl64(s[1] * 5, 7) * 9;
    uint64_t t = s[1] << 17;
    s[2] ^= s[0];
    s[3] ^= s[1];
    s[1] ^= s[2];
    s[0] ^= s[3];
    s[2] ^= t;
    s[3] = rotl64(s[3], 45);
    return result;
}

AXM_EXPORT void* axm_rng_new(int64_t seed) {
    AxRng* r = (AxRng*)axm_alloc(sizeof(AxRng));
    uint64_t x = (uint64_t)seed;
    r->s[0] = splitmix64(&x);
    r->s[1] = splitmix64(&x);
    r->s[2] = splitmix64(&x);
    r->s[3] = splitmix64(&x);
    return r;
}

AXM_EXPORT int64_t axm_rng_next_int(void* p) {
    return axm_int_from_i64((int64_t)xoshiro_next((AxRng*)p));
}

AXM_EXPORT double axm_rng_next_f64(void* p) {
    uint64_t u = xoshiro_next((AxRng*)p);
    return (double)(u >> 11) * (1.0 / 9007199254740992.0);
}

AXM_EXPORT void axm_rng_shuffle(void* p, void* vec) {
    AxVec* v = (AxVec*)vec;
    for (int64_t i = v->len - 1; i >= 1; --i) {
        uint64_t j = xoshiro_next((AxRng*)p) % (uint64_t)(i + 1);
        int64_t t = v->data[i];
        v->data[i] = v->data[j];
        v->data[j] = t;
    }
}

/* ------------------------------------------------------------------ */
/* Composite formatting helpers (formatter callbacks append to sb)      */
/* ------------------------------------------------------------------ */

typedef void (*AxFmt)(void* sb, int64_t word);

AXM_EXPORT void axm_fmt_vec(void* sb, void* vec, void* fn) {
    AxVec* v = (AxVec*)vec;
    AxFmt f = (AxFmt)fn;
    axm_sb_add_str(sb, "[");
    for (int64_t i = 0; i < v->len; ++i) {
        if (i > 0) axm_sb_add_str(sb, " ");
        f(sb, v->data[i]);
    }
    axm_sb_add_str(sb, "]");
}

AXM_EXPORT void axm_fmt_list(void* sb, void* list, void* fn) {
    AxCons* c = (AxCons*)list;
    AxFmt f = (AxFmt)fn;
    axm_sb_add_str(sb, "(list");
    while (c) {
        axm_sb_add_str(sb, " ");
        f(sb, c->head);
        c = c->tail;
    }
    axm_sb_add_str(sb, ")");
}

AXM_EXPORT void axm_fmt_set(void* sb, void* set, void* fn) {
    AxSet* s = (AxSet*)set;
    AxFmt f = (AxFmt)fn;
    axm_sb_add_str(sb, "#{");
    for (int64_t i = 0; i < s->len; ++i) {
        if (i > 0) axm_sb_add_str(sb, " ");
        f(sb, s->data[i]);
    }
    axm_sb_add_str(sb, "}");
}

AXM_EXPORT void axm_fmt_map(void* sb, void* map, void* keyfn, void* valfn) {
    AxMap* m = (AxMap*)map;
    AxFmt kf = (AxFmt)keyfn;
    AxFmt vf = (AxFmt)valfn;
    axm_sb_add_str(sb, "{");
    for (int64_t i = 0; i < m->len; ++i) {
        if (i > 0) axm_sb_add_str(sb, " ");
        kf(sb, m->data[i].k);
        axm_sb_add_str(sb, " ");
        vf(sb, m->data[i].v);
    }
    axm_sb_add_str(sb, "}");
}

/* ------------------------------------------------------------------ */
/* Additional comparison / equality / reference helpers                 */
/* ------------------------------------------------------------------ */

AXM_EXPORT int32_t axm_cmp_f32_bits(int64_t aBits, int64_t bBits) {
    uint32_t ua = (uint32_t)aBits, ub = (uint32_t)bBits;
    uint32_t ka = (ua >> 31) ? ~ua : (ua ^ 0x80000000u);
    uint32_t kb = (ub >> 31) ? ~ub : (ub ^ 0x80000000u);
    return ka < kb ? 0 : (ka > kb ? 2 : 1);
}

AXM_EXPORT int64_t axm_str_eq(const char* a, const char* b) {
    if (!a) a = "";
    if (!b) b = "";
    return strcmp(a, b) == 0 ? 1 : 0;
}

AXM_EXPORT void* axm_vec_index_of_opt(void* p, int64_t word, void* eq) {
    AxVec* v = (AxVec*)p;
    for (int64_t i = 0; i < v->len; ++i) {
        if (call2(eq, v->data[i], word)) return axm_opt_some(axm_int_from_i64(i));
    }
    return NULL;
}

AXM_EXPORT int64_t axm_vec_contains(void* p, int64_t word, void* eq) {
    AxVec* v = (AxVec*)p;
    for (int64_t i = 0; i < v->len; ++i) {
        if (call2(eq, v->data[i], word)) return 1;
    }
    return 0;
}

AXM_EXPORT int64_t axm_vec_eq(void* pa, void* pb, void* eq) {
    AxVec* a = (AxVec*)pa;
    AxVec* b = (AxVec*)pb;
    if (a == b) return 1;
    if (a->len != b->len) return 0;
    for (int64_t i = 0; i < a->len; ++i) {
        if (!call2(eq, a->data[i], b->data[i])) return 0;
    }
    return 1;
}

AXM_EXPORT int32_t axm_cmp_vec(void* pa, void* pb, void* cmp) {
    AxVec* a = (AxVec*)pa;
    AxVec* b = (AxVec*)pb;
    int64_t n = a->len < b->len ? a->len : b->len;
    for (int64_t i = 0; i < n; ++i) {
        int64_t c = call2(cmp, a->data[i], b->data[i]);
        if (c != 1) return (int32_t)c;
    }
    return a->len < b->len ? 0 : (a->len > b->len ? 2 : 1);
}

AXM_EXPORT int64_t axm_list_eq(void* pa, void* pb, void* eq) {
    AxCons* a = (AxCons*)pa;
    AxCons* b = (AxCons*)pb;
    if (a == b) return 1;
    while (a && b) {
        if (!call2(eq, a->head, b->head)) return 0;
        a = a->tail;
        b = b->tail;
    }
    return (!a && !b) ? 1 : 0;
}

AXM_EXPORT int32_t axm_cmp_list(void* pa, void* pb, void* cmp) {
    AxCons* a = (AxCons*)pa;
    AxCons* b = (AxCons*)pb;
    while (a && b) {
        int64_t c = call2(cmp, a->head, b->head);
        if (c != 1) return (int32_t)c;
        a = a->tail;
        b = b->tail;
    }
    if (!a && !b) return 1;
    return !a ? 0 : 2;
}

AXM_EXPORT int64_t axm_set_eq(void* pa, void* pb, void* eq) {
    AxSet* a = (AxSet*)pa;
    AxSet* b = (AxSet*)pb;
    if (a == b) return 1;
    if (a->len != b->len) return 0;
    for (int64_t i = 0; i < a->len; ++i) {
        if (!call2(eq, a->data[i], b->data[i])) return 0;
    }
    return 1;
}

AXM_EXPORT int32_t axm_cmp_set(void* pa, void* pb, void* cmp) {
    AxSet* a = (AxSet*)pa;
    AxSet* b = (AxSet*)pb;
    int64_t n = a->len < b->len ? a->len : b->len;
    for (int64_t i = 0; i < n; ++i) {
        int64_t c = call2(cmp, a->data[i], b->data[i]);
        if (c != 1) return (int32_t)c;
    }
    return a->len < b->len ? 0 : (a->len > b->len ? 2 : 1);
}

AXM_EXPORT int64_t axm_map_eq(void* pa, void* pb, void* keyeq, void* valeq) {
    AxMap* a = (AxMap*)pa;
    AxMap* b = (AxMap*)pb;
    if (a == b) return 1;
    if (a->len != b->len) return 0;
    for (int64_t i = 0; i < a->len; ++i) {
        if (!call2(keyeq, a->data[i].k, b->data[i].k)) return 0;
        if (!call2(valeq, a->data[i].v, b->data[i].v)) return 0;
    }
    return 1;
}

AXM_EXPORT int32_t axm_cmp_map(void* pa, void* pb, void* keycmp, void* valcmp) {
    AxMap* a = (AxMap*)pa;
    AxMap* b = (AxMap*)pb;
    int64_t n = a->len < b->len ? a->len : b->len;
    for (int64_t i = 0; i < n; ++i) {
        int64_t c = call2(keycmp, a->data[i].k, b->data[i].k);
        if (c != 1) return (int32_t)c;
        c = call2(valcmp, a->data[i].v, b->data[i].v);
        if (c != 1) return (int32_t)c;
    }
    return a->len < b->len ? 0 : (a->len > b->len ? 2 : 1);
}

typedef struct { int64_t val; } AxRef;

AXM_EXPORT void* axm_ref_new(int64_t word) {
    AxRef* r = (AxRef*)axm_alloc(sizeof(AxRef));
    r->val = word;
    return r;
}

AXM_EXPORT int64_t axm_ref_get(void* p) {
    if (!p) axm_trap("invalid Ref");
    return ((AxRef*)p)->val;
}

AXM_EXPORT void axm_ref_set(void* p, int64_t word) {
    if (!p) axm_trap("invalid Ref");
    ((AxRef*)p)->val = word;
}

AXM_EXPORT void axm_free(void* p) {
    /* Reserved for future use; AXIOM containers live for the process lifetime. */
    (void)p;
}

AXM_EXPORT void axm_fmt_opt(void* sb, void* opt, void* fn) {
    if (!opt) {
        axm_sb_add_str(sb, "None");
        return;
    }
    AxFmt f = (AxFmt)fn;
    axm_sb_add_str(sb, "(Some ");
    f(sb, *(int64_t*)opt);
    axm_sb_add_str(sb, ")");
}

AXM_EXPORT void axm_fmt_res(void* sb, void* res, void* okfn, void* errfn) {
    if (!res) axm_trap("invalid Res value");
    AxRes* r = (AxRes*)res;
    AxFmt f = (AxFmt)(r->tag == 0 ? okfn : errfn);
    axm_sb_add_str(sb, r->tag == 0 ? "(Ok " : "(Err ");
    f(sb, r->val);
    axm_sb_add_str(sb, ")");
}

AXM_EXPORT int64_t axm_eq_opt(void* a, void* b, void* eq) {
    if (a == b) return 1;
    if (!a || !b) return 0;
    return call2(eq, *(int64_t*)a, *(int64_t*)b);
}

AXM_EXPORT int64_t axm_eq_res(void* a, void* b, void* okeq, void* erreq) {
    if (a == b) return 1;
    if (!a || !b) return 0;
    AxRes* ra = (AxRes*)a;
    AxRes* rb = (AxRes*)b;
    if (ra->tag != rb->tag) return 0;
    return call2(ra->tag == 0 ? okeq : erreq, ra->val, rb->val);
}

AXM_EXPORT int32_t axm_cmp_opt(void* a, void* b, void* cmp) {
    if (a == b) return 1;
    if (!a) return 0;
    if (!b) return 2;
    return (int32_t)call2(cmp, *(int64_t*)a, *(int64_t*)b);
}

AXM_EXPORT int32_t axm_cmp_res(void* a, void* b, void* okcmp, void* errcmp) {
    if (a == b) return 1;
    if (!a) return 0;
    if (!b) return 2;
    AxRes* ra = (AxRes*)a;
    AxRes* rb = (AxRes*)b;
    if (ra->tag != rb->tag) return ra->tag < rb->tag ? 0 : 2;
    return (int32_t)call2(ra->tag == 0 ? okcmp : errcmp, ra->val, rb->val);
}

AXM_EXPORT void axm_assert(int64_t cond, const char* msg) {
    if (!cond) axm_trap(msg ? msg : "assertion failed");
}

AXM_EXPORT void axm_assert_close(double a, double b, double eps) {
    if (isnan(eps) || isinf(eps) || eps < 0.0 || isnan(a) || isnan(b)) axm_trap_code("E1007", "assert_close!: invalid arguments");
    double d = a - b;
    if (d < 0) d = -d;
    if (!(d <= eps)) axm_trap_code("E1007", "assert_close!: |a-b| > eps");
}

AXM_EXPORT void* axm_str_chars(const char* s) {
    if (!s) s = "";
    int64_t len = (int64_t)strlen(s);
    AxVec* v = (AxVec*)axm_vec_new(0);
    int64_t pos = 0;
    while (pos < len) {
        int32_t cp;
        utf8_decode(s, len, &pos, &cp);
        axm_vec_push(v, (int64_t)(uint32_t)cp);
    }
    return v;
}

/* ------------------------------------------------------------------ */
/* Matrix helpers (Vec of Vec of words)                                 */
/* ------------------------------------------------------------------ */

AXM_EXPORT void* axm_mat_new(int64_t n, int64_t m, int64_t word) {
    if (n < 0 || m < 0) axm_trap_code("E1007", "mat: negative dimension");
    AxVec* outer = (AxVec*)axm_vec_new(n);
    for (int64_t i = 0; i < n; ++i) {
        AxVec* row = (AxVec*)axm_vec_fill(m, word);
        axm_vec_push(outer, (int64_t)(uintptr_t)row);
    }
    return outer;
}

AXM_EXPORT void* axm_mat_transpose(void* pm) {
    AxVec* m = (AxVec*)pm;
    int64_t n = m->len;
    int64_t cols = -1;
    for (int64_t i = 0; i < n; ++i) {
        AxVec* row = (AxVec*)(uintptr_t)m->data[i];
        if (!row) axm_trap_code("E1007", "transpose: null row");
        if (cols < 0) cols = row->len;
        else if (row->len != cols) axm_trap_code("E1007", "transpose: rows must have equal length");
    }
    if (cols < 0) cols = 0;
    AxVec* r = (AxVec*)axm_vec_new(cols);
    for (int64_t c = 0; c < cols; ++c) {
        AxVec* row = (AxVec*)axm_vec_new(n);
        for (int64_t i = 0; i < n; ++i) {
            AxVec* src = (AxVec*)(uintptr_t)m->data[i];
            axm_vec_push(row, src->data[c]);
        }
        axm_vec_push(r, (int64_t)(uintptr_t)row);
    }
    return r;
}

AXM_EXPORT void* axm_mat_identity(int64_t n, int64_t zeroWord, int64_t oneWord) {
    if (n < 0) axm_trap_code("E1007", "identity: negative dimension");
    AxVec* outer = (AxVec*)axm_vec_new(n);
    for (int64_t i = 0; i < n; ++i) {
        AxVec* row = (AxVec*)axm_vec_fill(n, zeroWord);
        row->data[i] = oneWord;
        axm_vec_push(outer, (int64_t)(uintptr_t)row);
    }
    return outer;
}

static void mat_dims(void* pm, int64_t* rows, int64_t* cols) {
    AxVec* m = (AxVec*)pm;
    *rows = m->len;
    if (m->len == 0) { *cols = 0; return; }
    AxVec* first = (AxVec*)(uintptr_t)m->data[0];
    if (!first) axm_trap_code("E1007", "matrix has null row");
    *cols = first->len;
    for (int64_t i = 1; i < m->len; ++i) {
        AxVec* row = (AxVec*)(uintptr_t)m->data[i];
        if (!row || row->len != *cols) axm_trap_code("E1007", "matrix rows must have equal length");
    }
}

AXM_EXPORT void* axm_matmul_i64(void* pa, void* pb) {
    int64_t an, am, bn, bm;
    mat_dims(pa, &an, &am);
    mat_dims(pb, &bn, &bm);
    if (am != bn) axm_trap_code("E1007", "matmul: inner dimensions do not match");
    AxVec* a = (AxVec*)pa;
    AxVec* b = (AxVec*)pb;
    AxVec* r = (AxVec*)axm_mat_new(an, bm, axm_int_from_i64(0));
    for (int64_t i = 0; i < an; ++i) {
        AxVec* ai = (AxVec*)(uintptr_t)a->data[i];
        AxVec* ri = (AxVec*)(uintptr_t)r->data[i];
        for (int64_t j = 0; j < bm; ++j) {
            int64_t sum = axm_int_from_i64(0);
            for (int64_t k = 0; k < am; ++k) {
                AxVec* bk = (AxVec*)(uintptr_t)b->data[k];
                sum = axm_int_add(sum, axm_int_mul(ai->data[k], bk->data[j]));
            }
            ri->data[j] = sum;
        }
    }
    return r;
}

AXM_EXPORT void* axm_matmul_f64(void* pa, void* pb) {
    int64_t an, am, bn, bm;
    mat_dims(pa, &an, &am);
    mat_dims(pb, &bn, &bm);
    if (am != bn) axm_trap_code("E1007", "matmul: inner dimensions do not match");
    AxVec* a = (AxVec*)pa;
    AxVec* b = (AxVec*)pb;
    AxVec* r = (AxVec*)axm_mat_new(an, bm, 0);
    for (int64_t i = 0; i < an; ++i) {
        AxVec* ai = (AxVec*)(uintptr_t)a->data[i];
        AxVec* ri = (AxVec*)(uintptr_t)r->data[i];
        for (int64_t j = 0; j < bm; ++j) {
            double sum = 0.0;
            for (int64_t k = 0; k < am; ++k) {
                AxVec* bk = (AxVec*)(uintptr_t)b->data[k];
                double x, y;
                memcpy(&x, &ai->data[k], sizeof(x));
                memcpy(&y, &bk->data[j], sizeof(y));
                sum += x * y;
            }
            ri->data[j] = 0;
            memcpy(&ri->data[j], &sum, sizeof(sum));
        }
    }
    return r;
}

static void* matpow_common(void* pa, int64_t e, int isF64, int64_t zeroWord, int64_t oneWord) {
    if (e < 0) axm_trap_code("E1007", "matpow: negative exponent");
    int64_t n, m;
    mat_dims(pa, &n, &m);
    if (n != m) axm_trap_code("E1007", "matpow: matrix must be square");
    void* result = axm_mat_identity(n, zeroWord, oneWord);
    void* base = pa;
    int64_t exp = e;
    while (exp > 0) {
        if (exp & 1) result = isF64 ? axm_matmul_f64(result, base) : axm_matmul_i64(result, base);
        exp >>= 1;
        if (exp > 0) base = isF64 ? axm_matmul_f64(base, base) : axm_matmul_i64(base, base);
    }
    return result;
}

AXM_EXPORT void* axm_matpow_i64(void* pa, int64_t e) {
    return matpow_common(pa, e, 0, axm_int_from_i64(0), axm_int_from_i64(1));
}

AXM_EXPORT void* axm_matpow_f64(void* pa, int64_t e) {
    int64_t zeroBits = 0, oneBits = 0;
    double one = 1.0;
    memcpy(&oneBits, &one, sizeof(oneBits));
    return matpow_common(pa, e, 1, zeroBits, oneBits);
}

AXM_EXPORT int64_t axm_opt_get_or(void* box, int64_t def) {
    return box ? *(int64_t*)box : def;
}

AXM_EXPORT int64_t axm_res_val_or(void* p, int64_t def) {
    return p ? ((AxRes*)p)->val : def;
}

AXM_EXPORT int64_t axm_list_head_or(void* p, int64_t def) {
    return p ? ((AxCons*)p)->head : def;
}

AXM_EXPORT void* axm_list_tail_or(void* p, void* def) {
    return p ? (void*)((AxCons*)p)->tail : def;
}

/* ------------------------------------------------------------------ */
/* algo module: Dsu, Heap, Deque, SegTree, Fenwick, Graph               */
/* ------------------------------------------------------------------ */

typedef struct { int64_t n; int64_t* parent; int64_t* size; } AxDsu;

AXM_EXPORT void* axm_dsu_new(int64_t n) {
    if (n < 0) axm_trap_code("E1007", "dsu: negative size");
    AxDsu* d = (AxDsu*)axm_alloc(sizeof(AxDsu));
    d->n = n;
    d->parent = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    d->size = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i < n; ++i) { d->parent[i] = i; d->size[i] = 1; }
    return d;
}

static int64_t dsu_find_root(AxDsu* d, int64_t x) {
    if (!d || x < 0 || x >= d->n) axm_trap_code("E1005", "dsu: index out of range");
    int64_t r = x;
    while (d->parent[r] != r) r = d->parent[r];
    while (d->parent[x] != x) {
        int64_t nxt = d->parent[x];
        d->parent[x] = r;
        x = nxt;
    }
    return r;
}

AXM_EXPORT int64_t axm_dsu_find(void* p, int64_t x) {
    return dsu_find_root((AxDsu*)p, x);
}

AXM_EXPORT int64_t axm_dsu_union(void* p, int64_t a, int64_t b) {
    AxDsu* d = (AxDsu*)p;
    int64_t ra = dsu_find_root(d, a);
    int64_t rb = dsu_find_root(d, b);
    if (ra == rb) return 0;
    if (d->size[ra] < d->size[rb]) { int64_t tmp = ra; ra = rb; rb = tmp; }
    d->parent[rb] = ra;
    d->size[ra] += d->size[rb];
    return 1;
}

typedef struct { int64_t len, cap; int64_t* data; void* cmp; } AxHeap;

AXM_EXPORT void* axm_heap_new(void* cmp) {
    AxHeap* h = (AxHeap*)axm_alloc(sizeof(AxHeap));
    h->cmp = cmp;
    return h;
}

static void heap_reserve(AxHeap* h, int64_t need) {
    if (need <= h->cap) return;
    int64_t cap = h->cap ? h->cap : 8;
    while (cap < need) cap *= 2;
    h->data = (int64_t*)axm_realloc(h->data, cap * (int64_t)sizeof(int64_t));
    h->cap = cap;
}

AXM_EXPORT void axm_heap_push(void* p, int64_t v) {
    AxHeap* h = (AxHeap*)p;
    heap_reserve(h, h->len + 1);
    int64_t i = h->len++;
    h->data[i] = v;
    while (i > 0) {
        int64_t par = (i - 1) / 2;
        if (call2(h->cmp, h->data[i], h->data[par]) != 0) break; /* not Lt */
        int64_t t = h->data[i]; h->data[i] = h->data[par]; h->data[par] = t;
        i = par;
    }
}

AXM_EXPORT int64_t axm_heap_pop(void* p) {
    AxHeap* h = (AxHeap*)p;
    if (h->len == 0) axm_trap_code("E1007", "heap_pop!: empty heap");
    int64_t top = h->data[0];
    h->len--;
    if (h->len > 0) {
        h->data[0] = h->data[h->len];
        int64_t i = 0;
        for (;;) {
            int64_t l = 2 * i + 1, r = 2 * i + 2, best = i;
            if (l < h->len && call2(h->cmp, h->data[l], h->data[best]) == 0) best = l;
            if (r < h->len && call2(h->cmp, h->data[r], h->data[best]) == 0) best = r;
            if (best == i) break;
            int64_t t = h->data[i]; h->data[i] = h->data[best]; h->data[best] = t;
            i = best;
        }
    }
    return top;
}

AXM_EXPORT int64_t axm_heap_peek(void* p) {
    AxHeap* h = (AxHeap*)p;
    if (h->len == 0) axm_trap_code("E1007", "heap_peek: empty heap");
    return h->data[0];
}

AXM_EXPORT int64_t axm_heap_len(void* p) { return p ? ((AxHeap*)p)->len : 0; }
AXM_EXPORT void axm_heap_clear(void* p) { ((AxHeap*)p)->len = 0; }

typedef struct { int64_t len, cap, head; int64_t* data; } AxDeque;

AXM_EXPORT void* axm_deque_new(void) {
    return axm_alloc(sizeof(AxDeque));
}

static void deque_reserve(AxDeque* d, int64_t need) {
    if (need <= d->cap) return;
    int64_t cap = d->cap ? d->cap : 8;
    while (cap < need) cap *= 2;
    int64_t* nd = (int64_t*)axm_alloc(cap * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i < d->len; ++i) nd[i] = d->data[(d->head + i) % d->cap];
    d->data = nd;
    d->cap = cap;
    d->head = 0;
}

AXM_EXPORT void axm_deque_push_front(void* p, int64_t v) {
    AxDeque* d = (AxDeque*)p;
    deque_reserve(d, d->len + 1);
    d->head = (d->head - 1 + d->cap) % d->cap;
    d->data[d->head] = v;
    d->len++;
}

AXM_EXPORT void axm_deque_push_back(void* p, int64_t v) {
    AxDeque* d = (AxDeque*)p;
    deque_reserve(d, d->len + 1);
    d->data[(d->head + d->len) % d->cap] = v;
    d->len++;
}

AXM_EXPORT void* axm_deque_pop_front(void* p) {
    AxDeque* d = (AxDeque*)p;
    if (d->len == 0) return NULL;
    int64_t v = d->data[d->head];
    d->head = (d->head + 1) % d->cap;
    d->len--;
    return axm_opt_some(v);
}

AXM_EXPORT void* axm_deque_pop_back(void* p) {
    AxDeque* d = (AxDeque*)p;
    if (d->len == 0) return NULL;
    int64_t idx = (d->head + d->len - 1) % d->cap;
    int64_t v = d->data[idx];
    d->len--;
    return axm_opt_some(v);
}

AXM_EXPORT int64_t axm_deque_len(void* p) { return p ? ((AxDeque*)p)->len : 0; }
AXM_EXPORT void axm_deque_clear(void* p) { AxDeque* d = (AxDeque*)p; d->len = 0; d->head = 0; }

typedef struct { int64_t n, size; int64_t* tree; void* op; int64_t identity; } AxSegTree;

AXM_EXPORT void* axm_segtree_new(int64_t n, void* op, int64_t identity) {
    if (n < 0) axm_trap_code("E1007", "segtree: negative size");
    AxSegTree* st = (AxSegTree*)axm_alloc(sizeof(AxSegTree));
    st->n = n; st->op = op; st->identity = identity;
    int64_t size = 1;
    while (size < n) size <<= 1;
    st->size = size;
    st->tree = (int64_t*)axm_alloc((2 * size) * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i < 2 * size; ++i) st->tree[i] = identity;
    return st;
}

AXM_EXPORT void axm_segtree_set(void* p, int64_t i, int64_t v) {
    AxSegTree* st = (AxSegTree*)p;
    if (i < 0 || i >= st->n) axm_trap_code("E1005", "segtree_set!: index out of range");
    int64_t idx = st->size + i;
    st->tree[idx] = v;
    while (idx > 1) {
        idx >>= 1;
        st->tree[idx] = call2(st->op, st->tree[2 * idx], st->tree[2 * idx + 1]);
    }
}

AXM_EXPORT int64_t axm_segtree_fold(void* p, int64_t l, int64_t r) {
    AxSegTree* st = (AxSegTree*)p;
    if (l < 0 || l > r || r > st->n) axm_trap_code("E1005", "segtree_fold: invalid range");
    int64_t left = st->identity, right = st->identity;
    int64_t a = l + st->size, b = r + st->size;
    while (a < b) {
        if (a & 1) left = call2(st->op, left, st->tree[a++]);
        if (b & 1) right = call2(st->op, st->tree[--b], right);
        a >>= 1; b >>= 1;
    }
    return call2(st->op, left, right);
}

typedef struct { int64_t n; int64_t* tree; } AxFenwick;

AXM_EXPORT void* axm_fenwick_new(int64_t n) {
    if (n < 0) axm_trap_code("E1007", "fenwick: negative size");
    AxFenwick* f = (AxFenwick*)axm_alloc(sizeof(AxFenwick));
    f->n = n;
    f->tree = (int64_t*)axm_alloc((n + 1) * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i <= n; ++i) f->tree[i] = axm_int_from_i64(0);
    return f;
}

AXM_EXPORT void axm_bit_add_i64(void* p, int64_t i, int64_t delta) {
    AxFenwick* f = (AxFenwick*)p;
    if (i < 0 || i >= f->n) axm_trap_code("E1005", "bit_add!: index out of range");
    for (int64_t j = i + 1; j <= f->n; j += (j & -j)) f->tree[j] = axm_int_add(f->tree[j], delta);
}

AXM_EXPORT int64_t axm_bit_sum_i64(void* p, int64_t i) {
    AxFenwick* f = (AxFenwick*)p;
    if (i < 0 || i > f->n) axm_trap_code("E1005", "bit_sum: index out of range");
    int64_t s = axm_int_from_i64(0);
    for (int64_t j = i; j > 0; j -= (j & -j)) s = axm_int_add(s, f->tree[j]);
    return s;
}

AXM_EXPORT void axm_bit_add_f64(void* p, int64_t i, int64_t deltaBits) {
    AxFenwick* f = (AxFenwick*)p;
    if (i < 0 || i >= f->n) axm_trap_code("E1005", "bit_add!: index out of range");
    double delta;
    memcpy(&delta, &deltaBits, sizeof(delta));
    for (int64_t j = i + 1; j <= f->n; j += (j & -j)) {
        double cur;
        memcpy(&cur, &f->tree[j], sizeof(cur));
        cur += delta;
        memcpy(&f->tree[j], &cur, sizeof(cur));
    }
}

AXM_EXPORT int64_t axm_bit_sum_f64(void* p, int64_t i) {
    AxFenwick* f = (AxFenwick*)p;
    if (i < 0 || i > f->n) axm_trap_code("E1005", "bit_sum: index out of range");
    double s = 0.0;
    for (int64_t j = i; j > 0; j -= (j & -j)) {
        double cur;
        memcpy(&cur, &f->tree[j], sizeof(cur));
        s += cur;
    }
    int64_t bits;
    memcpy(&bits, &s, sizeof(bits));
    return bits;
}

/* Graph: adjacency matrix of Int weights; INT64_MIN = no edge */
#define AXM_NO_EDGE INT64_MIN
typedef struct { int64_t n; int64_t* w; } AxGraph;

AXM_EXPORT void* axm_graph_new(int64_t n) {
    if (n < 0) axm_trap("graph: negative vertex count");
    AxGraph* g = (AxGraph*)axm_alloc(sizeof(AxGraph));
    g->n = n;
    g->w = (int64_t*)axm_alloc((n > 0 ? n * n : 1) * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i < n * n; ++i) g->w[i] = AXM_NO_EDGE;
    return g;
}

AXM_EXPORT void axm_graph_set_edge(void* p, int64_t u, int64_t v, int64_t w) {
    AxGraph* g = (AxGraph*)p;
    if (u < 0 || u >= g->n || v < 0 || v >= g->n) axm_trap_code("E1005", "add_edge!: vertex out of range");
    g->w[u * g->n + v] = w;
}

static int64_t graph_edge(AxGraph* g, int64_t u, int64_t v) {
    return g->w[u * g->n + v];
}

AXM_EXPORT void* axm_bfs(void* p, int64_t s) {
    AxGraph* g = (AxGraph*)p;
    int64_t n = g->n;
    if (s < 0 || s >= n) axm_trap_code("E1005", "bfs: source out of range");
    AxVec* dist = (AxVec*)axm_vec_fill(n, -1);
    AxVec* q = (AxVec*)axm_vec_new(n);
    dist->data[s] = 0;
    axm_vec_push(q, s);
    int64_t qi = 0;
    while (qi < q->len) {
        int64_t u = q->data[qi++];
        for (int64_t v = 0; v < n; ++v) {
            if (graph_edge(g, u, v) != AXM_NO_EDGE && dist->data[v] == -1) {
                dist->data[v] = dist->data[u] + 1;
                axm_vec_push(q, v);
            }
        }
    }
    for (int64_t i = 0; i < n; ++i) dist->data[i] = axm_int_from_i64(dist->data[i]);
    return dist;
}

AXM_EXPORT void* axm_dfs(void* p, int64_t s) {
    AxGraph* g = (AxGraph*)p;
    int64_t n = g->n;
    if (s < 0 || s >= n) axm_trap_code("E1005", "dfs: source out of range");
    char* seen = (char*)axm_alloc(n > 0 ? n : 1);
    AxVec* stack = (AxVec*)axm_vec_new(n);
    AxVec* res = (AxVec*)axm_vec_new(0);
    axm_vec_push(stack, s);
    while (stack->len > 0) {
        int64_t u = stack->data[--stack->len];
        if (seen[u]) continue;
        seen[u] = 1;
        axm_vec_push(res, axm_int_from_i64(u));
        for (int64_t v = n - 1; v >= 0; --v) {
            if (graph_edge(g, u, v) != AXM_NO_EDGE && !seen[v]) axm_vec_push(stack, v);
        }
    }
    return res;
}

static void graph_check_no_negative(AxGraph* g) {
    for (int64_t i = 0; i < g->n * g->n; ++i) {
        if (g->w[i] != AXM_NO_EDGE && g->w[i] < 0) axm_trap("dijkstra: graph has a negative-weight edge");
    }
}

AXM_EXPORT void* axm_dijkstra(void* p, int64_t s) {
    AxGraph* g = (AxGraph*)p;
    int64_t n = g->n;
    if (s < 0 || s >= n) axm_trap_code("E1005", "dijkstra: source out of range");
    graph_check_no_negative(g);
    const int64_t INF = INT64_MAX;
    int64_t* dist = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    char* used = (char*)axm_alloc(n > 0 ? n : 1);
    for (int64_t i = 0; i < n; ++i) dist[i] = INF;
    dist[s] = 0;
    for (int64_t it = 0; it < n; ++it) {
        int64_t u = -1;
        for (int64_t i = 0; i < n; ++i) {
            if (!used[i] && dist[i] != INF && (u < 0 || dist[i] < dist[u])) u = i;
        }
        if (u < 0) break;
        used[u] = 1;
        for (int64_t v = 0; v < n; ++v) {
            int64_t w = graph_edge(g, u, v);
            if (w != AXM_NO_EDGE && dist[u] + w < dist[v]) dist[v] = dist[u] + w;
        }
    }
    AxVec* res = (AxVec*)axm_vec_new(n);
    for (int64_t i = 0; i < n; ++i) {
        if (dist[i] == INF) res->data[i] = 0;
        else res->data[i] = (int64_t)(uintptr_t)axm_opt_some(axm_int_from_i64(dist[i]));
    }
    res->len = n;
    return res;
}

AXM_EXPORT void* axm_bellman_ford(void* p, int64_t s) {
    AxGraph* g = (AxGraph*)p;
    int64_t n = g->n;
    if (s < 0 || s >= n) axm_trap_code("E1005", "bellman_ford: source out of range");
    const int64_t INF = INT64_MAX;
    int64_t* dist = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i < n; ++i) dist[i] = INF;
    dist[s] = 0;
    for (int64_t it = 0; it < n - 1; ++it) {
        int changed = 0;
        for (int64_t u = 0; u < n; ++u) {
            if (dist[u] == INF) continue;
            for (int64_t v = 0; v < n; ++v) {
                int64_t w = graph_edge(g, u, v);
                if (w != AXM_NO_EDGE && dist[u] + w < dist[v]) { dist[v] = dist[u] + w; changed = 1; }
            }
        }
        if (!changed) break;
    }
    for (int64_t u = 0; u < n; ++u) {
        if (dist[u] == INF) continue;
        for (int64_t v = 0; v < n; ++v) {
            int64_t w = graph_edge(g, u, v);
            if (w != AXM_NO_EDGE && dist[u] + w < dist[v]) return NULL;
        }
    }
    AxVec* res = (AxVec*)axm_vec_new(n);
    for (int64_t i = 0; i < n; ++i) {
        res->data[i] = (dist[i] == INF) ? 0 : (int64_t)(uintptr_t)axm_opt_some(axm_int_from_i64(dist[i]));
    }
    res->len = n;
    return axm_opt_some((int64_t)(uintptr_t)res);
}

AXM_EXPORT void* axm_floyd(void* p) {
    AxGraph* g = (AxGraph*)p;
    int64_t n = g->n;
    const int64_t INF = INT64_MAX;
    int64_t* d = (int64_t*)axm_alloc((n > 0 ? n * n : 1) * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i < n; ++i) {
        for (int64_t j = 0; j < n; ++j) {
            if (i == j) d[i * n + j] = 0;
            else {
                int64_t w = graph_edge(g, i, j);
                d[i * n + j] = (w == AXM_NO_EDGE) ? INF : w;
            }
        }
    }
    for (int64_t k = 0; k < n; ++k) {
        for (int64_t i = 0; i < n; ++i) {
            if (d[i * n + k] == INF) continue;
            for (int64_t j = 0; j < n; ++j) {
                if (d[k * n + j] == INF) continue;
                int64_t cand = d[i * n + k] + d[k * n + j];
                if (cand < d[i * n + j]) d[i * n + j] = cand;
            }
        }
    }
    for (int64_t i = 0; i < n; ++i) if (d[i * n + i] < 0) return NULL;
    AxVec* outer = (AxVec*)axm_vec_new(n);
    for (int64_t i = 0; i < n; ++i) {
        AxVec* row = (AxVec*)axm_vec_new(n);
        for (int64_t j = 0; j < n; ++j) {
            row->data[j] = (d[i * n + j] == INF) ? 0 : (int64_t)(uintptr_t)axm_opt_some(axm_int_from_i64(d[i * n + j]));
        }
        row->len = n;
        axm_vec_push(outer, (int64_t)(uintptr_t)row);
    }
    return axm_opt_some((int64_t)(uintptr_t)outer);
}

AXM_EXPORT void* axm_topo_sort(void* p) {
    AxGraph* g = (AxGraph*)p;
    int64_t n = g->n;
    int64_t* indeg = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    for (int64_t u = 0; u < n; ++u)
        for (int64_t v = 0; v < n; ++v)
            if (graph_edge(g, u, v) != AXM_NO_EDGE) indeg[v]++;
    char* done = (char*)axm_alloc(n > 0 ? n : 1);
    AxVec* res = (AxVec*)axm_vec_new(0);
    for (int64_t it = 0; it < n; ++it) {
        int64_t pick = -1;
        for (int64_t v = 0; v < n; ++v) {
            if (!done[v] && indeg[v] == 0) { pick = v; break; }
        }
        if (pick < 0) return NULL;
        done[pick] = 1;
        axm_vec_push(res, axm_int_from_i64(pick));
        for (int64_t v = 0; v < n; ++v)
            if (graph_edge(g, pick, v) != AXM_NO_EDGE) indeg[v]--;
    }
    return axm_opt_some((int64_t)(uintptr_t)res);
}

static int cmp_i64_asc(const void* a, const void* b) {
    int64_t x = *(const int64_t*)a, y = *(const int64_t*)b;
    return x < y ? -1 : (x > y ? 1 : 0);
}

AXM_EXPORT void* axm_scc(void* p) {
    AxGraph* g = (AxGraph*)p;
    int64_t n = g->n;
    char* seen = (char*)axm_alloc(n > 0 ? n : 1);
    int64_t* order = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    int64_t olen = 0;
    int64_t* su = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    int64_t* sn = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    for (int64_t s = 0; s < n; ++s) {
        if (seen[s]) continue;
        int64_t top = 0;
        su[0] = s; sn[0] = 0; top = 1; seen[s] = 1;
        while (top > 0) {
            int64_t u = su[top - 1];
            int64_t v = sn[top - 1];
            while (v < n && !(graph_edge(g, u, v) != AXM_NO_EDGE && !seen[v])) ++v;
            if (v < n) {
                sn[top - 1] = v + 1;
                seen[v] = 1;
                su[top] = v; sn[top] = 0; top++;
            } else {
                top--;
                order[olen++] = u;
            }
        }
    }
    int64_t* comp = (int64_t*)axm_alloc((n > 0 ? n : 1) * (int64_t)sizeof(int64_t));
    for (int64_t i = 0; i < n; ++i) comp[i] = -1;
    AxVec* groups = (AxVec*)axm_vec_new(0);
    for (int64_t oi = olen - 1; oi >= 0; --oi) {
        int64_t start = order[oi];
        if (comp[start] != -1) continue;
        int64_t cid = groups->len;
        AxVec* members = (AxVec*)axm_vec_new(0);
        int64_t top = 0;
        su[top++] = start; comp[start] = cid;
        while (top > 0) {
            int64_t u = su[--top];
            axm_vec_push(members, axm_int_from_i64(u));
            for (int64_t v = n - 1; v >= 0; --v) {
                if (graph_edge(g, v, u) != AXM_NO_EDGE && comp[v] == -1) {
                    comp[v] = cid;
                    su[top++] = v;
                }
            }
        }
        qsort(members->data, (size_t)members->len, sizeof(int64_t), cmp_i64_asc);
        axm_vec_push(groups, (int64_t)(uintptr_t)members);
    }
    /* sort component groups by smallest vertex ascending */
    for (int64_t i = 1; i < groups->len; ++i) {
        int64_t cur = groups->data[i];
        int64_t curMin = ((AxVec*)(uintptr_t)cur)->data[0];
        int64_t j = i - 1;
        while (j >= 0) {
            int64_t prev = groups->data[j];
            int64_t prevMin = ((AxVec*)(uintptr_t)prev)->data[0];
            if (prevMin <= curMin) break;
            groups->data[j + 1] = prev;
            --j;
        }
        groups->data[j + 1] = cur;
    }
    return groups;
}

AXM_EXPORT int64_t axm_read_int(void) {
    int c;
    do { c = getchar(); } while (c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\v' || c == '\f');
    if (c == EOF) axm_trap_code("E1007", "read_int: unexpected end of input");
    char buf[512];
    int len = 0;
    if (c == '+' || c == '-') { buf[len++] = (char)c; c = getchar(); }
    if (!(c >= '0' && c <= '9')) axm_trap_code("E1007", "read_int: malformed integer");
    while (c >= '0' && c <= '9') {
        if (len < (int)sizeof(buf) - 1) buf[len++] = (char)c;
        c = getchar();
    }
    buf[len] = 0;
    if (c != EOF) ungetc(c, stdin);
    return axm_int_from_str(buf);
}

AXM_EXPORT int64_t axm_f64_to_i64(double x) {
    if (isnan(x) || isinf(x)) axm_trap_code("E1006", "toInt: NaN or infinity");
    if (x < -9223372036854775808.0 || x >= 9223372036854775808.0) axm_trap_code("E1006", "toInt: value out of Int range");
    return (int64_t)trunc(x);
}

/* ------------------------------------------------------------------ */
/* File I/O helpers (UTF-8 path / text content)                        */
/* ------------------------------------------------------------------ */

AXM_EXPORT const char* axm_resource_text(const char* data, int64_t len) {
    if (!data || len < 0) axm_trap("resource_text: invalid embedded resource");
    char* buf = (char*)axm_alloc(len + 1);
    if (len > 0) memcpy(buf, data, (size_t)len);
    buf[len] = 0;
    return buf;
}

AXM_EXPORT const char* axm_read_file(const char* path) {
    if (!path) axm_trap("read_file: null path");
    FILE* f = fopen(path, "rb");
    if (!f) axm_trap("read_file: unable to open file");
    if (fseek(f, 0, SEEK_END) != 0) { fclose(f); axm_trap("read_file: unable to seek file"); }
    long sz = ftell(f);
    if (sz < 0) { fclose(f); axm_trap("read_file: unable to determine file size"); }
    rewind(f);
    char* buf = (char*)axm_alloc((int64_t)sz + 1);
    size_t got = fread(buf, 1, (size_t)sz, f);
    fclose(f);
    buf[got] = 0;
    return buf;
}

AXM_EXPORT void axm_write_file(const char* path, const char* content) {
    if (!path) axm_trap("write_file: null path");
    FILE* f = fopen(path, "wb");
    if (!f) axm_trap("write_file: unable to open file for writing");
    if (content) {
        size_t n = strlen(content);
        if (n > 0 && fwrite(content, 1, n, f) != n) { fclose(f); axm_trap("write_file: write failed"); }
    }
    if (fclose(f) != 0) axm_trap("write_file: close failed");
}

AXM_EXPORT int64_t axm_file_exists(const char* path) {
    if (!path) return 0;
    FILE* f = fopen(path, "rb");
    if (!f) return 0;
    fclose(f);
    return 1;
}

/* ------------------------------------------------------------------ */
/* Binary buffers: (Vec Int) byte buffers + big-endian scalar codecs   */
/* ------------------------------------------------------------------ */

static void bytes_need(AxVec* v, int64_t off, int64_t count) {
    if (!v || off < 0 || count < 0 || off > v->len || count > v->len - off) {
        axm_trap_code("E1005", "bytes: access out of bounds");
    }
}

AXM_EXPORT void* axm_read_binary(const char* path) {
    if (!path) axm_trap("read_binary: null path");
    FILE* f = fopen(path, "rb");
    if (!f) axm_trap("read_binary: unable to open file");
    if (fseek(f, 0, SEEK_END) != 0) { fclose(f); axm_trap("read_binary: unable to seek file"); }
    long sz = ftell(f);
    if (sz < 0) { fclose(f); axm_trap("read_binary: unable to determine file size"); }
    rewind(f);
    AxVec* v = (AxVec*)axm_vec_new((int64_t)sz);
    if (sz > 0) {
        unsigned char* tmp = (unsigned char*)malloc((size_t)sz);
        if (!tmp) { fclose(f); axm_trap("read_binary: out of memory"); }
        size_t got = fread(tmp, 1, (size_t)sz, f);
        fclose(f);
        for (size_t i = 0; i < got; ++i) axm_vec_push(v, axm_int_from_i64((int64_t)tmp[i]));
        free(tmp);
    } else {
        fclose(f);
    }
    return v;
}

AXM_EXPORT void axm_write_binary(const char* path, void* vec) {
    if (!path) axm_trap("write_binary: null path");
    AxVec* v = (AxVec*)vec;
    FILE* f = fopen(path, "wb");
    if (!f) axm_trap("write_binary: unable to open file for writing");
    if (v && v->len > 0) {
        size_t n = (size_t)v->len;
        unsigned char* tmp = (unsigned char*)malloc(n);
        if (!tmp) { fclose(f); axm_trap("write_binary: out of memory"); }
        for (int64_t i = 0; i < v->len; ++i) tmp[i] = (unsigned char)(axm_int_to_i64(v->data[i]) & 0xFF);
        if (fwrite(tmp, 1, n, f) != n) { free(tmp); fclose(f); axm_trap("write_binary: write failed"); }
        free(tmp);
    }
    if (fclose(f) != 0) axm_trap("write_binary: close failed");
}

static void bytes_push_byte(void* vec, int b) {
    axm_vec_push(vec, axm_int_from_i64((int64_t)(b & 0xFF)));
}
static int bytes_read_byte(AxVec* v, int64_t i) {
    return (int)(axm_int_to_i64(v->data[i]) & 0xFF);
}

AXM_EXPORT const char* axm_bytes_to_str_range(void* vec, int64_t off, int64_t len) {
    AxVec* v = (AxVec*)vec;
    if (!v || off < 0 || len < 0 || off > v->len || len > v->len - off) {
        axm_trap_code("E1005", "bytes_slice_str: access out of bounds");
    }
    char* buf = (char*)axm_alloc(len + 1);
    for (int64_t i = 0; i < len; ++i) buf[i] = (char)(bytes_read_byte(v, off + i));
    buf[len] = 0;
    return buf;
}

AXM_EXPORT void* axm_str_to_bytes(const char* s) {
    AxVec* v = (AxVec*)axm_vec_new(0);
    if (s) {
        size_t n = strlen(s);
        for (size_t i = 0; i < n; ++i) bytes_push_byte(v, (unsigned char)s[i]);
    }
    return v;
}

AXM_EXPORT void axm_bytes_push_u8(void* vec, int64_t v) {
    if (!vec) axm_trap("bytes_push: null buffer");
    bytes_push_byte(vec, (int)(v & 0xFF));
}

AXM_EXPORT void axm_bytes_push_u16(void* vec, int64_t v) {
    if (!vec) axm_trap("bytes_push: null buffer");
    uint16_t u = (uint16_t)(v & 0xFFFF);
    bytes_push_byte(vec, (u >> 8) & 0xFF);
    bytes_push_byte(vec, u & 0xFF);
}

AXM_EXPORT void axm_bytes_push_u32(void* vec, int64_t v) {
    if (!vec) axm_trap("bytes_push: null buffer");
    uint32_t u = (uint32_t)(v & 0xFFFFFFFFLL);
    bytes_push_byte(vec, (u >> 24) & 0xFF);
    bytes_push_byte(vec, (u >> 16) & 0xFF);
    bytes_push_byte(vec, (u >> 8) & 0xFF);
    bytes_push_byte(vec, u & 0xFF);
}

AXM_EXPORT void axm_bytes_push_i32(void* vec, int64_t v) {
    axm_bytes_push_u32(vec, (int64_t)(int32_t)(v & 0xFFFFFFFFLL));
}

AXM_EXPORT void axm_bytes_push_i64(void* vec, int64_t v) {
    if (!vec) axm_trap("bytes_push: null buffer");
    uint64_t u = (uint64_t)v;
    for (int shift = 56; shift >= 0; shift -= 8) {
        bytes_push_byte(vec, (int)((u >> shift) & 0xFF));
    }
}

AXM_EXPORT void axm_bytes_push_f32(void* vec, double v) {
    float f = (float)v;
    uint32_t u;
    memcpy(&u, &f, sizeof(u));
    axm_bytes_push_u32(vec, (int64_t)u);
}

AXM_EXPORT void axm_bytes_push_f64(void* vec, double v) {
    uint64_t u;
    memcpy(&u, &v, sizeof(u));
    if (!vec) axm_trap("bytes_push: null buffer");
    for (int shift = 56; shift >= 0; shift -= 8) {
        bytes_push_byte(vec, (int)((u >> shift) & 0xFF));
    }
}

AXM_EXPORT void axm_bytes_push_bytes(void* vec, void* src) {
    if (!vec) axm_trap("bytes_push: null buffer");
    AxVec* s = (AxVec*)src;
    if (!s) return;
    for (int64_t i = 0; i < s->len; ++i) {
        bytes_push_byte(vec, bytes_read_byte(s, i));
    }
}

AXM_EXPORT void axm_bytes_push_str(void* vec, const char* s) {
    if (!vec) axm_trap("bytes_push: null buffer");
    if (!s) return;
    size_t n = strlen(s);
    for (size_t i = 0; i < n; ++i) bytes_push_byte(vec, (unsigned char)s[i]);
}

AXM_EXPORT int64_t axm_bytes_get_u8(void* vec, int64_t off) {
    AxVec* v = (AxVec*)vec;
    bytes_need(v, off, 1);
    return bytes_read_byte(v, off);
}

AXM_EXPORT int64_t axm_bytes_get_i8(void* vec, int64_t off) {
    AxVec* v = (AxVec*)vec;
    bytes_need(v, off, 1);
    return (int64_t)(int8_t)(bytes_read_byte(v, off));
}

AXM_EXPORT int64_t axm_bytes_get_u16(void* vec, int64_t off) {
    AxVec* v = (AxVec*)vec;
    bytes_need(v, off, 2);
    uint16_t u = (uint16_t)(((uint8_t)bytes_read_byte(v, off) << 8) | (uint8_t)bytes_read_byte(v, off + 1));
    return (int64_t)u;
}

AXM_EXPORT int64_t axm_bytes_get_i16(void* vec, int64_t off) {
    AxVec* v = (AxVec*)vec;
    bytes_need(v, off, 2);
    uint16_t u = (uint16_t)(((uint8_t)bytes_read_byte(v, off) << 8) | (uint8_t)bytes_read_byte(v, off + 1));
    return (int64_t)(int16_t)u;
}

AXM_EXPORT int64_t axm_bytes_get_u32(void* vec, int64_t off) {
    AxVec* v = (AxVec*)vec;
    bytes_need(v, off, 4);
    uint32_t u = ((uint32_t)(uint8_t)bytes_read_byte(v, off) << 24)
               | ((uint32_t)(uint8_t)bytes_read_byte(v, off + 1) << 16)
               | ((uint32_t)(uint8_t)bytes_read_byte(v, off + 2) << 8)
               | ((uint32_t)(uint8_t)bytes_read_byte(v, off + 3));
    return (int64_t)u;
}

AXM_EXPORT int64_t axm_bytes_get_i32(void* vec, int64_t off) {
    AxVec* v = (AxVec*)vec;
    bytes_need(v, off, 4);
    uint32_t u = ((uint32_t)(uint8_t)bytes_read_byte(v, off) << 24)
               | ((uint32_t)(uint8_t)bytes_read_byte(v, off + 1) << 16)
               | ((uint32_t)(uint8_t)bytes_read_byte(v, off + 2) << 8)
               | ((uint32_t)(uint8_t)bytes_read_byte(v, off + 3));
    return (int64_t)(int32_t)u;
}

AXM_EXPORT int64_t axm_bytes_get_i64(void* vec, int64_t off) {
    AxVec* v = (AxVec*)vec;
    bytes_need(v, off, 8);
    uint64_t u = 0;
    for (int i = 0; i < 8; ++i) {
        u = (u << 8) | (uint64_t)(uint8_t)bytes_read_byte(v, off + i);
    }
    return (int64_t)u;
}

AXM_EXPORT double axm_bytes_get_f32(void* vec, int64_t off) {
    uint32_t u = (uint32_t)axm_bytes_get_u32(vec, off);
    float f;
    memcpy(&f, &u, sizeof(f));
    return (double)f;
}

AXM_EXPORT double axm_bytes_get_f64(void* vec, int64_t off) {
    uint64_t u = (uint64_t)axm_bytes_get_i64(vec, off);
    double d;
    memcpy(&d, &u, sizeof(d));
    return d;
}

/* ------------------------------------------------------------------ */
/* Integer bitwise helpers (image/compression codecs)                  */
/* ------------------------------------------------------------------ */

AXM_EXPORT int64_t axm_bit_and(int64_t a, int64_t b) { return a & b; }
AXM_EXPORT int64_t axm_bit_or(int64_t a, int64_t b) { return a | b; }
AXM_EXPORT int64_t axm_bit_xor(int64_t a, int64_t b) { return a ^ b; }
AXM_EXPORT int64_t axm_bit_shl(int64_t a, int64_t n) { return (int64_t)((uint64_t)a << ((uint64_t)n & 63U)); }
AXM_EXPORT int64_t axm_bit_shr(int64_t a, int64_t n) { return a >> (int)((uint64_t)n & 63U); }
AXM_EXPORT int64_t axm_bit_ushr(int64_t a, int64_t n) { return (int64_t)((uint64_t)a >> ((uint64_t)n & 63U)); }

/* ------------------------------------------------------------------ */
/* Optional CUDA bridge: dynamic driver + NVRTC, no CUDA link imports  */
/* ------------------------------------------------------------------ */

#if !defined(_WIN32)
/* The CUDA bridge loads nvcuda.dll/nvrtc64*.dll on Windows; on other platforms it is unavailable. */
AXM_EXPORT const char* axm_cuda_probe(void) { return "unavailable: CUDA bridge is only available on Windows"; }
AXM_EXPORT const char* axm_cuda_error(void) { return axm_str_dup("unavailable: CUDA bridge is only available on Windows"); }
AXM_EXPORT int64_t axm_cuda_compile(const char* name, const char* source) { (void)name; (void)source; return 0; }
AXM_EXPORT int64_t axm_cuda_launch(int64_t moduleId, const char* kernelName,
    int64_t gx, int64_t gy, int64_t gz, int64_t bx, int64_t by, int64_t bz, int64_t sharedBytes,
    int64_t dtype, const void* inputs, const void* inputLengths, void* output, const void* outputLengths,
    const void* intArgs, const void* floatArgs) {
    (void)moduleId; (void)kernelName; (void)gx; (void)gy; (void)gz; (void)bx; (void)by; (void)bz;
    (void)sharedBytes; (void)dtype; (void)inputs; (void)inputLengths; (void)output; (void)outputLengths;
    (void)intArgs; (void)floatArgs;
    return 1;
}
#else

typedef int CUresult;
typedef int CUdevice;
typedef void* CUcontext;
typedef void* CUmodule;
typedef void* CUfunction;
typedef unsigned long long CUdeviceptr;
typedef int nvrtcResult;
typedef void* nvrtcProgram;

#define CUDA_SUCCESS 0
#define NVRTC_SUCCESS 0
#define CUDA_DTYPE_F64 0
#define CUDA_DTYPE_F32 1
#define CUDA_DTYPE_F16 2
#define CUDA_MAX_SEGMENTS 64

typedef CUresult (*PFN_cuInit)(unsigned int);
typedef CUresult (*PFN_cuDeviceGetCount)(int*);
typedef CUresult (*PFN_cuDeviceGet)(CUdevice*, int);
typedef CUresult (*PFN_cuDeviceGetName)(char*, int, CUdevice);
typedef CUresult (*PFN_cuDeviceGetAttribute)(int*, int, CUdevice);
typedef CUresult (*PFN_cuDevicePrimaryCtxRetain)(CUcontext*, CUdevice);
typedef CUresult (*PFN_cuCtxSetCurrent)(CUcontext);
typedef CUresult (*PFN_cuModuleLoadData)(CUmodule*, const void*);
typedef CUresult (*PFN_cuModuleGetFunction)(CUfunction*, CUmodule, const char*);
typedef CUresult (*PFN_cuMemAlloc)(CUdeviceptr*, size_t);
typedef CUresult (*PFN_cuMemFree)(CUdeviceptr);
typedef CUresult (*PFN_cuMemcpyHtoD)(CUdeviceptr, const void*, size_t);
typedef CUresult (*PFN_cuMemcpyDtoH)(void*, CUdeviceptr, size_t);
typedef CUresult (*PFN_cuLaunchKernel)(CUfunction, unsigned int, unsigned int, unsigned int,
    unsigned int, unsigned int, unsigned int, unsigned int, void*, void**, void**);
typedef CUresult (*PFN_cuCtxSynchronize)(void);
typedef CUresult (*PFN_cuGetErrorString)(CUresult, const char**);

typedef nvrtcResult (*PFN_nvrtcCreateProgram)(nvrtcProgram*, const char*, const char*, int, const char* const*, const char* const*);
typedef nvrtcResult (*PFN_nvrtcCompileProgram)(nvrtcProgram, int, const char* const*);
typedef nvrtcResult (*PFN_nvrtcGetCUBINSize)(nvrtcProgram, size_t*);
typedef nvrtcResult (*PFN_nvrtcGetCUBIN)(nvrtcProgram, char*);
typedef nvrtcResult (*PFN_nvrtcGetProgramLogSize)(nvrtcProgram, size_t*);
typedef nvrtcResult (*PFN_nvrtcGetProgramLog)(nvrtcProgram, char*);
typedef nvrtcResult (*PFN_nvrtcGetErrorString)(nvrtcResult, const char**);
typedef nvrtcResult (*PFN_nvrtcDestroyProgram)(nvrtcProgram*);

typedef struct {
    HMODULE driver;
    HMODULE nvrtc;
    PFN_cuInit cuInit;
    PFN_cuDeviceGetCount cuDeviceGetCount;
    PFN_cuDeviceGet cuDeviceGet;
    PFN_cuDeviceGetName cuDeviceGetName;
    PFN_cuDeviceGetAttribute cuDeviceGetAttribute;
    PFN_cuDevicePrimaryCtxRetain cuDevicePrimaryCtxRetain;
    PFN_cuCtxSetCurrent cuCtxSetCurrent;
    PFN_cuModuleLoadData cuModuleLoadData;
    PFN_cuModuleGetFunction cuModuleGetFunction;
    PFN_cuMemAlloc cuMemAlloc;
    PFN_cuMemFree cuMemFree;
    PFN_cuMemcpyHtoD cuMemcpyHtoD;
    PFN_cuMemcpyDtoH cuMemcpyDtoH;
    PFN_cuLaunchKernel cuLaunchKernel;
    PFN_cuCtxSynchronize cuCtxSynchronize;
    PFN_cuGetErrorString cuGetErrorString;
    PFN_nvrtcCreateProgram nvrtcCreateProgram;
    PFN_nvrtcCompileProgram nvrtcCompileProgram;
    PFN_nvrtcGetCUBINSize nvrtcGetCUBINSize;
    PFN_nvrtcGetCUBIN nvrtcGetCUBIN;
    PFN_nvrtcGetProgramLogSize nvrtcGetProgramLogSize;
    PFN_nvrtcGetProgramLog nvrtcGetProgramLog;
    PFN_nvrtcGetErrorString nvrtcGetErrorString;
    PFN_nvrtcDestroyProgram nvrtcDestroyProgram;
    CUdevice device;
    CUcontext context;
    int major;
    int minor;
    char device_name[256];
} AxCudaApi;

typedef struct {
    uint64_t hash;
    int major;
    int minor;
    CUmodule module;
} AxCudaModule;

#define AXM_CUDA_MAX_MODULES 128
static AxCudaApi g_cuda;
static int g_cuda_state = 0; /* 0 uninitialized, 1 ready, -1 unavailable */
static char g_cuda_status[4096];
static char g_cuda_error[8192];
static AxCudaModule g_cuda_modules[AXM_CUDA_MAX_MODULES];
static int g_cuda_module_count = 0;

static void cuda_clear_error(void) { g_cuda_error[0] = 0; }
static void cuda_set_error(const char* message) {
    if (!message) message = "unknown CUDA error";
    snprintf(g_cuda_error, sizeof(g_cuda_error), "%s", message);
}
static void cuda_set_ok(const char* message) {
    if (!message) message = "unknown CUDA error";
    if (g_cuda_error[0]) {
        char previous[8192];
        snprintf(previous, sizeof(previous), "%s", g_cuda_error);
        snprintf(g_cuda_error, sizeof(g_cuda_error), "%s (%s)", message, previous);
    } else {
        snprintf(g_cuda_error, sizeof(g_cuda_error), "%s", message);
    }
}
static void cuda_driver_error(CUresult code, const char* where) {
    const char* text = NULL;
    if (g_cuda.cuGetErrorString) g_cuda.cuGetErrorString(code, &text);
    char buf[512];
    if (text && text[0]) snprintf(buf, sizeof(buf), "%s failed (CUDA error %d: %s)", where, code, text);
    else snprintf(buf, sizeof(buf), "%s failed (CUDA error %d)", where, code);
    cuda_set_error(buf);
}
static void cuda_nvrtc_error(nvrtcResult code, const char* where) {
    const char* text = NULL;
    if (g_cuda.nvrtcGetErrorString) g_cuda.nvrtcGetErrorString(code, &text);
    char buf[512];
    if (text && text[0]) snprintf(buf, sizeof(buf), "%s failed (NVRTC error %d: %s)", where, code, text);
    else snprintf(buf, sizeof(buf), "%s failed (NVRTC error %d)", where, code);
    cuda_set_error(buf);
}

static int cuda_env_disabled(void) {
    char value[32];
    DWORD n = GetEnvironmentVariableA("AXIOM_CUDA_DISABLE", value, (DWORD)sizeof(value));
    return n > 0 && value[0] && value[0] != '0';
}

static int cuda_try_nvrtc_dir(const char* dir, char* found, size_t foundSize) {
    if (!dir || !dir[0]) return 0;
    char pattern[1024];
    snprintf(pattern, sizeof(pattern), "%s\\nvrtc64*.dll", dir);
    WIN32_FIND_DATAA data;
    HANDLE h = FindFirstFileA(pattern, &data);
    if (h == INVALID_HANDLE_VALUE) return 0;
    int ok = 0;
    do {
        if (!(data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY)) {
            snprintf(found, foundSize, "%s\\%s", dir, data.cFileName);
            ok = 1;
            break;
        }
    } while (FindNextFileA(h, &data));
    FindClose(h);
    return ok;
}

static int cuda_find_nvrtc(char* found, size_t foundSize) {
    char dir[1024];
    DWORD n = GetEnvironmentVariableA("AXIOM_CUDA_LIBDIR", dir, (DWORD)sizeof(dir));
    if (n > 0 && n < sizeof(dir) && cuda_try_nvrtc_dir(dir, found, foundSize)) return 1;
    n = GetEnvironmentVariableA("CUDA_PATH", dir, (DWORD)sizeof(dir));
    if (n > 0 && n < sizeof(dir)) {
        char sub[1100];
        snprintf(sub, sizeof(sub), "%s\\bin\\x64", dir);
        if (cuda_try_nvrtc_dir(sub, found, foundSize)) return 1;
        snprintf(sub, sizeof(sub), "%s\\bin", dir);
        if (cuda_try_nvrtc_dir(sub, found, foundSize)) return 1;
    }
    n = GetEnvironmentVariableA("ProgramFiles", dir, (DWORD)sizeof(dir));
    if (n > 0 && n < sizeof(dir)) {
        char root[1100];
        snprintf(root, sizeof(root), "%s\\NVIDIA GPU Computing Toolkit\\CUDA", dir);
        char pattern[1200];
        snprintf(pattern, sizeof(pattern), "%s\\v*", root);
        WIN32_FIND_DATAA data;
        HANDLE h = FindFirstFileA(pattern, &data);
        if (h != INVALID_HANDLE_VALUE) {
            do {
                if (data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) {
                    char sub[1400];
                    snprintf(sub, sizeof(sub), "%s\\%s\\bin\\x64", root, data.cFileName);
                    if (cuda_try_nvrtc_dir(sub, found, foundSize)) { FindClose(h); return 1; }
                    snprintf(sub, sizeof(sub), "%s\\%s\\bin", root, data.cFileName);
                    if (cuda_try_nvrtc_dir(sub, found, foundSize)) { FindClose(h); return 1; }
                }
            } while (FindNextFileA(h, &data));
            FindClose(h);
        }
    }
    return 0;
}

#define CUDA_LOAD(api, module, field, name) \
    do { *(FARPROC*)&(api).field = GetProcAddress((module), (name)); \
         if (!(api).field) { snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: missing CUDA symbol %s", (name)); goto unavailable; } } while (0)

static int cuda_ensure(void) {
    if (g_cuda_state == 1) return 1;
    if (g_cuda_state < 0) return 0;
    cuda_clear_error();
    if (cuda_env_disabled()) {
        snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: disabled by AXIOM_CUDA_DISABLE");
        goto unavailable;
    }
    memset(&g_cuda, 0, sizeof(g_cuda));
    g_cuda.driver = LoadLibraryA("nvcuda.dll");
    if (!g_cuda.driver) {
        snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: nvcuda.dll was not found");
        goto unavailable;
    }
    CUDA_LOAD(g_cuda, g_cuda.driver, cuInit, "cuInit");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuDeviceGetCount, "cuDeviceGetCount");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuDeviceGet, "cuDeviceGet");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuDeviceGetName, "cuDeviceGetName");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuDeviceGetAttribute, "cuDeviceGetAttribute");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuDevicePrimaryCtxRetain, "cuDevicePrimaryCtxRetain");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuCtxSetCurrent, "cuCtxSetCurrent");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuModuleLoadData, "cuModuleLoadData");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuModuleGetFunction, "cuModuleGetFunction");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuMemAlloc, "cuMemAlloc_v2");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuMemFree, "cuMemFree_v2");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuMemcpyHtoD, "cuMemcpyHtoD_v2");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuMemcpyDtoH, "cuMemcpyDtoH_v2");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuLaunchKernel, "cuLaunchKernel");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuCtxSynchronize, "cuCtxSynchronize");
    CUDA_LOAD(g_cuda, g_cuda.driver, cuGetErrorString, "cuGetErrorString");

    char nvrtcPath[1024];
    if (!cuda_find_nvrtc(nvrtcPath, sizeof(nvrtcPath))) {
        snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: NVRTC DLL (nvrtc64*.dll) was not found; set AXIOM_CUDA_LIBDIR");
        goto unavailable;
    }
    g_cuda.nvrtc = LoadLibraryExA(nvrtcPath, NULL, LOAD_WITH_ALTERED_SEARCH_PATH);
    if (!g_cuda.nvrtc) {
        snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: unable to load %s", nvrtcPath);
        goto unavailable;
    }
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcCreateProgram, "nvrtcCreateProgram");
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcCompileProgram, "nvrtcCompileProgram");
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcGetCUBINSize, "nvrtcGetCUBINSize");
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcGetCUBIN, "nvrtcGetCUBIN");
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcGetProgramLogSize, "nvrtcGetProgramLogSize");
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcGetProgramLog, "nvrtcGetProgramLog");
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcGetErrorString, "nvrtcGetErrorString");
    CUDA_LOAD(g_cuda, g_cuda.nvrtc, nvrtcDestroyProgram, "nvrtcDestroyProgram");

    CUresult rc = g_cuda.cuInit(0);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuInit"); goto unavailable; }
    int count = 0;
    rc = g_cuda.cuDeviceGetCount(&count);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuDeviceGetCount"); goto unavailable; }
    if (count < 1) { snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: no CUDA devices"); goto unavailable; }
    int wanted = 0;
    char devText[32];
    DWORD dn = GetEnvironmentVariableA("AXIOM_CUDA_DEVICE", devText, (DWORD)sizeof(devText));
    if (dn > 0) {
        int parsed = atoi(devText);
        if (parsed < 0 || parsed >= count) {
            snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: AXIOM_CUDA_DEVICE=%s is outside 0..%d", devText, count - 1);
            goto unavailable;
        }
        wanted = parsed;
    }
    rc = g_cuda.cuDeviceGet(&g_cuda.device, wanted);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuDeviceGet"); goto unavailable; }
    rc = g_cuda.cuDeviceGetName(g_cuda.device_name, (int)sizeof(g_cuda.device_name), g_cuda.device);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuDeviceGetName"); goto unavailable; }
    rc = g_cuda.cuDeviceGetAttribute(&g_cuda.major, 75, g_cuda.device);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuDeviceGetAttribute(major)"); goto unavailable; }
    rc = g_cuda.cuDeviceGetAttribute(&g_cuda.minor, 76, g_cuda.device);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuDeviceGetAttribute(minor)"); goto unavailable; }
    rc = g_cuda.cuDevicePrimaryCtxRetain(&g_cuda.context, g_cuda.device);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuDevicePrimaryCtxRetain"); goto unavailable; }
    rc = g_cuda.cuCtxSetCurrent(g_cuda.context);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuCtxSetCurrent"); goto unavailable; }
    snprintf(g_cuda_status, sizeof(g_cuda_status), "ok: %s (compute %d.%d)", g_cuda.device_name, g_cuda.major, g_cuda.minor);
    g_cuda_state = 1;
    return 1;

unavailable:
    g_cuda_state = -1;
    if (!g_cuda_status[0]) snprintf(g_cuda_status, sizeof(g_cuda_status), "unavailable: CUDA initialization failed");
    cuda_set_error(g_cuda_status);
    return 0;
}
#undef CUDA_LOAD

const char* axm_cuda_probe(void) {
    cuda_ensure();
    return g_cuda_status;
}

const char* axm_cuda_error(void) {
    size_t n = strlen(g_cuda_error);
    char* copy = (char*)axm_alloc((int64_t)n + 1);
    memcpy(copy, g_cuda_error, n + 1);
    return copy;
}

static uint64_t cuda_hash_source(const char* name, const char* source) {
    uint64_t h = 1469598103934665603ULL;
    const unsigned char* p;
    if (name) for (p = (const unsigned char*)name; *p; ++p) { h ^= *p; h *= 1099511628211ULL; }
    h ^= 0xff; h *= 1099511628211ULL;
    if (source) for (p = (const unsigned char*)source; *p; ++p) { h ^= *p; h *= 1099511628211ULL; }
    return h ? h : 1;
}

int64_t axm_cuda_compile(const char* name, const char* source) {
    cuda_clear_error();
    if (!cuda_ensure()) return 0;
    if (!source) { cuda_set_error("CUDA compile: embedded source is null"); return 0; }
    uint64_t hash = cuda_hash_source(name, source);
    for (int i = 0; i < g_cuda_module_count; ++i) {
        if (g_cuda_modules[i].hash == hash && g_cuda_modules[i].major == g_cuda.major && g_cuda_modules[i].minor == g_cuda.minor) {
            return (int64_t)(i + 1);
        }
    }
    if (g_cuda_module_count >= AXM_CUDA_MAX_MODULES) {
        cuda_set_error("CUDA compile: module cache is full");
        return 0;
    }
    nvrtcProgram program = NULL;
    nvrtcResult nrc = g_cuda.nvrtcCreateProgram(&program, source, name && name[0] ? name : "axiom_kernel.cu", 0, NULL, NULL);
    if (nrc != NVRTC_SUCCESS) { cuda_nvrtc_error(nrc, "nvrtcCreateProgram"); return 0; }
    char archOption[64];
    snprintf(archOption, sizeof(archOption), "--gpu-architecture=sm_%d%d", g_cuda.major, g_cuda.minor);
    const char* options[2];
    options[0] = archOption;
    options[1] = "--fmad=false";
    nrc = g_cuda.nvrtcCompileProgram(program, 2, options);
    if (nrc != NVRTC_SUCCESS) {
        size_t logSize = 0;
        cuda_nvrtc_error(nrc, "nvrtcCompileProgram");
        if (g_cuda.nvrtcGetProgramLogSize(program, &logSize) == NVRTC_SUCCESS && logSize > 1) {
            char* log = (char*)malloc(logSize + 1);
            if (log) {
                if (g_cuda.nvrtcGetProgramLog(program, log) == NVRTC_SUCCESS) {
                    log[logSize] = 0;
                    char message[8192];
                    snprintf(message, sizeof(message), "CUDA compile failed for %s: %s", name && name[0] ? name : "axiom_kernel.cu", log);
                    cuda_set_error(message);
                }
                free(log);
            }
        }
        g_cuda.nvrtcDestroyProgram(&program);
        return 0;
    }
    size_t ptxSize = 0;
    nrc = g_cuda.nvrtcGetCUBINSize(program, &ptxSize);
    if (nrc != NVRTC_SUCCESS || ptxSize == 0) { cuda_nvrtc_error(nrc, "nvrtcGetCUBINSize"); g_cuda.nvrtcDestroyProgram(&program); return 0; }
    char* ptx = (char*)malloc(ptxSize + 1);
    if (!ptx) { cuda_set_error("CUDA compile: out of memory for CUBIN"); g_cuda.nvrtcDestroyProgram(&program); return 0; }
    nrc = g_cuda.nvrtcGetCUBIN(program, ptx);
    g_cuda.nvrtcDestroyProgram(&program);
    if (nrc != NVRTC_SUCCESS) { cuda_nvrtc_error(nrc, "nvrtcGetCUBIN"); free(ptx); return 0; }
    ptx[ptxSize] = 0;
    CUmodule module = NULL;
    CUresult rc = g_cuda.cuModuleLoadData(&module, ptx);
    free(ptx);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuModuleLoadData"); return 0; }
    int index = g_cuda_module_count++;
    g_cuda_modules[index].hash = hash;
    g_cuda_modules[index].major = g_cuda.major;
    g_cuda_modules[index].minor = g_cuda.minor;
    g_cuda_modules[index].module = module;
    return (int64_t)(index + 1);
}

static int cuda_pack_host(const int64_t* words, int64_t count, int dtype, void* dst) {
    if (count <= 0) return 1;
    if (dtype == CUDA_DTYPE_F64) {
        memcpy(dst, words, (size_t)count * 8);
        return 1;
    }
    if (dtype == CUDA_DTYPE_F32) {
        float* out = (float*)dst;
        for (int64_t i = 0; i < count; ++i) {
            uint32_t bits = (uint32_t)((uint64_t)words[i]);
            float value;
            memcpy(&value, &bits, 4);
            out[i] = value;
        }
        return 1;
    }
    if (dtype == CUDA_DTYPE_F16) {
        uint16_t* out = (uint16_t*)dst;
        for (int64_t i = 0; i < count; ++i) out[i] = (uint16_t)((uint64_t)words[i]);
        return 1;
    }
    return 0;
}

static int cuda_unpack_host(const void* src, int64_t count, int dtype, int64_t* words) {
    if (count <= 0) return 1;
    if (dtype == CUDA_DTYPE_F64) {
        memcpy(words, src, (size_t)count * 8);
        return 1;
    }
    if (dtype == CUDA_DTYPE_F32) {
        const float* in = (const float*)src;
        for (int64_t i = 0; i < count; ++i) {
            uint32_t bits;
            memcpy(&bits, &in[i], 4);
            words[i] = (int64_t)(uint64_t)bits;
        }
        return 1;
    }
    if (dtype == CUDA_DTYPE_F16) {
        const uint16_t* in = (const uint16_t*)src;
        for (int64_t i = 0; i < count; ++i) words[i] = (int64_t)(uint64_t)in[i];
        return 1;
    }
    return 0;
}

static size_t cuda_dtype_bytes(int dtype) {
    return dtype == CUDA_DTYPE_F64 ? 8u : (dtype == CUDA_DTYPE_F32 ? 4u : 2u);
}

int64_t axm_cuda_launch(int64_t moduleId, const char* kernelName,
    int64_t gx, int64_t gy, int64_t gz, int64_t bx, int64_t by, int64_t bz, int64_t sharedBytes,
    int64_t dtype, const AxVec* inputs, const AxVec* inputLengths, AxVec* output, const AxVec* outputLengths,
    const AxVec* intArgs, const AxVec* floatArgs) {
    cuda_clear_error();
    if (!cuda_ensure()) return 1;
    if (moduleId < 1 || moduleId > g_cuda_module_count) { cuda_set_error("CUDA launch: invalid module handle"); return 1; }
    if (!kernelName || !kernelName[0]) { cuda_set_error("CUDA launch: empty kernel name"); return 1; }
    if (!inputs || !inputLengths || !output || !outputLengths || !intArgs || !floatArgs) { cuda_set_error("CUDA launch: missing vector argument"); return 1; }
    if (dtype != CUDA_DTYPE_F64 && dtype != CUDA_DTYPE_F32 && dtype != CUDA_DTYPE_F16) { cuda_set_error("CUDA launch: unsupported element type"); return 1; }
    if (gx < 1 || gy < 1 || gz < 1 || bx < 1 || by < 1 || bz < 1 || sharedBytes < 0) { cuda_set_error("CUDA launch: invalid launch dimensions"); return 1; }
    int64_t ni = inputLengths->len;
    int64_t no = outputLengths->len;
    if (ni < 0 || no < 0 || ni > CUDA_MAX_SEGMENTS || no > CUDA_MAX_SEGMENTS) { cuda_set_error("CUDA launch: too many buffer segments"); return 1; }
    if (intArgs->len > 32 || floatArgs->len > 32) { cuda_set_error("CUDA launch: too many scalar arguments"); return 1; }
    int64_t totalIn = 0, totalOut = 0;
    for (int64_t i = 0; i < ni; ++i) { int64_t n = inputLengths->data[i]; if (n <= 0 || totalIn > INT64_MAX - n) { cuda_set_error("CUDA launch: invalid input length"); return 1; } totalIn += n; }
    for (int64_t i = 0; i < no; ++i) { int64_t n = outputLengths->data[i]; if (n <= 0 || totalOut > INT64_MAX - n) { cuda_set_error("CUDA launch: invalid output length"); return 1; } totalOut += n; }
    if (totalIn != inputs->len) { cuda_set_error("CUDA launch: input lengths do not match flattened data"); return 1; }
    if (totalOut > output->len) { cuda_set_error("CUDA launch: output vector is too small"); return 1; }
    if (gx > INT_MAX || gy > 65535 || gz > 65535 || bx > 1024 || by > 1024 || bz > 64) { cuda_set_error("CUDA launch: launch dimensions exceed CUDA limits"); return 1; }

    CUfunction fn = NULL;
    CUresult rc = g_cuda.cuModuleGetFunction(&fn, g_cuda_modules[moduleId - 1].module, kernelName);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuModuleGetFunction"); return 1; }

    CUdeviceptr* dIn = ni ? (CUdeviceptr*)calloc((size_t)ni, sizeof(CUdeviceptr)) : NULL;
    CUdeviceptr* dOut = no ? (CUdeviceptr*)calloc((size_t)no, sizeof(CUdeviceptr)) : NULL;
    void** hIn = ni ? (void**)calloc((size_t)ni, sizeof(void*)) : NULL;
    void** hOut = no ? (void**)calloc((size_t)no, sizeof(void*)) : NULL;
    int64_t* iArgs = intArgs->len ? (int64_t*)calloc((size_t)intArgs->len, sizeof(int64_t)) : NULL;
    double* fArgs = floatArgs->len ? (double*)calloc((size_t)floatArgs->len, sizeof(double)) : NULL;
    void** params = (void**)calloc((size_t)(ni + no + intArgs->len + floatArgs->len + 1), sizeof(void*));
    int64_t failure = 0;
    int64_t inBase = 0, outBase = 0;

    if ((ni && (!dIn || !hIn)) || (no && (!dOut || !hOut)) || (intArgs->len && !iArgs) || (floatArgs->len && !fArgs) || !params) {
        cuda_set_error("CUDA launch: out of host memory"); failure = 1; goto cleanup;
    }
    for (int64_t i = 0; i < ni; ++i) {
        int64_t n = inputLengths->data[i];
        size_t bytes = (size_t)n * cuda_dtype_bytes(dtype);
        hIn[i] = malloc(bytes);
        if (!hIn[i] || !cuda_pack_host(inputs->data + inBase, n, dtype, hIn[i])) { cuda_set_error("CUDA launch: unable to pack input"); failure = 1; goto cleanup; }
        rc = g_cuda.cuMemAlloc(&dIn[i], bytes);
        if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuMemAlloc"); failure = 1; goto cleanup; }
        rc = g_cuda.cuMemcpyHtoD(dIn[i], hIn[i], bytes);
        if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuMemcpyHtoD"); failure = 1; goto cleanup; }
        inBase += n;
    }
    for (int64_t i = 0; i < no; ++i) {
        int64_t n = outputLengths->data[i];
        size_t bytes = (size_t)n * cuda_dtype_bytes(dtype);
        hOut[i] = malloc(bytes);
        if (!hOut[i]) { cuda_set_error("CUDA launch: out of host memory"); failure = 1; goto cleanup; }
        rc = g_cuda.cuMemAlloc(&dOut[i], bytes);
        if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuMemAlloc"); failure = 1; goto cleanup; }
    }
    for (int64_t i = 0; i < intArgs->len; ++i) iArgs[i] = intArgs->data[i];
    if (!cuda_pack_host(floatArgs->data, floatArgs->len, CUDA_DTYPE_F64, fArgs)) { cuda_set_error("CUDA launch: unable to pack scalar arguments"); failure = 1; goto cleanup; }

    int64_t p = 0;
    for (int64_t i = 0; i < ni; ++i) params[p++] = &dIn[i];
    for (int64_t i = 0; i < no; ++i) params[p++] = &dOut[i];
    for (int64_t i = 0; i < intArgs->len; ++i) params[p++] = &iArgs[i];
    for (int64_t i = 0; i < floatArgs->len; ++i) params[p++] = &fArgs[i];
    rc = g_cuda.cuLaunchKernel(fn, (unsigned int)gx, (unsigned int)gy, (unsigned int)gz,
        (unsigned int)bx, (unsigned int)by, (unsigned int)bz, (unsigned int)sharedBytes, NULL, params, NULL);
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuLaunchKernel"); failure = 1; goto cleanup; }
    rc = g_cuda.cuCtxSynchronize();
    if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuCtxSynchronize"); failure = 1; goto cleanup; }
    for (int64_t i = 0; i < no; ++i) {
        int64_t n = outputLengths->data[i];
        size_t bytes = (size_t)n * cuda_dtype_bytes(dtype);
        rc = g_cuda.cuMemcpyDtoH(hOut[i], dOut[i], bytes);
        if (rc != CUDA_SUCCESS) { cuda_driver_error(rc, "cuMemcpyDtoH"); failure = 1; goto cleanup; }
        if (!cuda_unpack_host(hOut[i], n, dtype, output->data + outBase)) { cuda_set_error("CUDA launch: unable to unpack output"); failure = 1; goto cleanup; }
        outBase += n;
    }

cleanup:
    if (dIn) for (int64_t i = 0; i < ni; ++i) if (dIn[i]) g_cuda.cuMemFree(dIn[i]);
    if (dOut) for (int64_t i = 0; i < no; ++i) if (dOut[i]) g_cuda.cuMemFree(dOut[i]);
    if (hIn) for (int64_t i = 0; i < ni; ++i) free(hIn[i]);
    if (hOut) for (int64_t i = 0; i < no; ++i) free(hOut[i]);
    free(dIn); free(dOut); free(hIn); free(hOut); free(iArgs); free(fArgs); free(params);
    return failure;
}
#endif /* _WIN32 CUDA bridge */

/* ------------------------------------------------------------------ */
/* Optional .NET (CoreCLR) hosting bridge (netcore-hosting)             */
/*                                                                      */
/* The bridge locates hostfxr.dll (DOTNET_ROOT / AXM_DOTNET_ROOT /      */
/* AXM_DOTNET_HOSTFXR / default .NET install), initializes the runtime  */
/* for a runtimeconfig.json, acquires the                                */
/* load_assembly_and_get_function_pointer delegate and resolves public   */
/* static [UnmanagedCallersOnly] managed methods to native function     */
/* pointers. All COM-style hosting calls are loaded dynamically so      */
/* AXIOM programs do not link against nethost/hostfxr at build time.    */
/* ------------------------------------------------------------------ */

#if defined(_WIN32)
typedef void* axm_hostfxr_handle;
typedef int32_t (__cdecl *axm_hostfxr_init_fn)(const wchar_t* runtimeConfigPath, const void* parameters, axm_hostfxr_handle* hostContext);
typedef int32_t (__cdecl *axm_hostfxr_get_delegate_fn)(axm_hostfxr_handle hostContext, int32_t type, void** delegateOut);
typedef int32_t (__cdecl *axm_hostfxr_close_fn)(axm_hostfxr_handle hostContext);
typedef int32_t (__stdcall *axm_load_assembly_fn)(const wchar_t* assemblyPath, const wchar_t* typeName, const wchar_t* methodName,
                                                  const wchar_t* delegateTypeName, void* reserved, void** delegateOut);

#define AXM_HOSTFXR_HDT_LOAD_ASSEMBLY_AND_GET_FUNCTION_POINTER 5
#define AXM_UNMANAGEDCALLERSONLY_METHOD ((const wchar_t*)(intptr_t)-1)

static HMODULE g_dotnet_hostfxr_lib;
static axm_hostfxr_init_fn g_dotnet_hostfxr_init;
static axm_hostfxr_get_delegate_fn g_dotnet_hostfxr_get_delegate;
static axm_hostfxr_close_fn g_dotnet_hostfxr_close;
static axm_load_assembly_fn g_dotnet_load_assembly;
static axm_hostfxr_handle g_dotnet_context;
static int g_dotnet_fns_loaded;
static int g_dotnet_state; /* 0 = not started, 1 = runtime ready, -1 = failed */
static wchar_t g_dotnet_hostfxr_path[4096];
static char g_dotnet_error[4096];
static char g_dotnet_probe_text[4096];

static void axm_dotnet_clear_error(void) {
    g_dotnet_error[0] = 0;
}

static int axm_dotnet_narrow(const wchar_t* wide, char* out, int cap) {
    if (cap <= 0) return 0;
    if (!wide) { out[0] = 0; return 0; }
    int n = WideCharToMultiByte(CP_UTF8, 0, wide, -1, out, cap, NULL, NULL);
    if (n <= 0) { out[0] = 0; return 0; }
    out[cap - 1] = 0;
    return 1;
}

static int axm_dotnet_widen(const char* utf8, wchar_t* out, int cap) {
    if (cap <= 0) return 0;
    if (!utf8) { out[0] = 0; return 0; }
    int n = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, utf8, -1, out, cap);
    if (n <= 0) { out[0] = 0; return 0; }
    out[cap - 1] = 0;
    return 1;
}

static unsigned long axm_dotnet_next_version_part(const wchar_t** cursor) {
    const wchar_t* p = *cursor;
    while (*p && (*p < L'0' || *p > L'9')) p++;
    unsigned long value = 0;
    while (*p >= L'0' && *p <= L'9') {
        value = value * 10 + (unsigned long)(*p - L'0');
        p++;
    }
    if (*p == L'.') p++;
    *cursor = p;
    return value;
}

static int axm_dotnet_version_greater(const wchar_t* a, const wchar_t* b) {
    const wchar_t* pa = a;
    const wchar_t* pb = b;
    for (int i = 0; i < 8; i++) {
        unsigned long na = axm_dotnet_next_version_part(&pa);
        unsigned long nb = axm_dotnet_next_version_part(&pb);
        if (na != nb) return na > nb;
        if (!*pa && !*pb) return 0;
    }
    return 0;
}

static int axm_dotnet_probe_root(const wchar_t* root, wchar_t* bestDll, int bestDllCap, wchar_t* bestVersion, int bestVersionCap) {
    wchar_t pattern[4096];
    if (swprintf(pattern, 4096, L"%ls\\host\\fxr\\*", root) < 0) return 0;
    WIN32_FIND_DATAW data;
    HANDLE find = FindFirstFileW(pattern, &data);
    if (find == INVALID_HANDLE_VALUE) return 0;
    int found = 0;
    do {
        if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) == 0) continue;
        if (wcscmp(data.cFileName, L".") == 0 || wcscmp(data.cFileName, L"..") == 0) continue;
        wchar_t dll[4096];
        if (swprintf(dll, 4096, L"%ls\\host\\fxr\\%ls\\hostfxr.dll", root, data.cFileName) < 0) continue;
        DWORD attrs = GetFileAttributesW(dll);
        if (attrs == INVALID_FILE_ATTRIBUTES || (attrs & FILE_ATTRIBUTE_DIRECTORY)) continue;
        if (!found || axm_dotnet_version_greater(data.cFileName, bestVersion)) {
            found = 1;
            wcsncpy(bestVersion, data.cFileName, (size_t)bestVersionCap - 1);
            bestVersion[bestVersionCap - 1] = 0;
            wcsncpy(bestDll, dll, (size_t)bestDllCap - 1);
            bestDll[bestDllCap - 1] = 0;
        }
    } while (FindNextFileW(find, &data));
    FindClose(find);
    return found;
}

static int axm_dotnet_find_hostfxr(wchar_t* out, int outCap, char* err, size_t errCap) {
    wchar_t envPath[4096];
    DWORD n = GetEnvironmentVariableW(L"AXM_DOTNET_HOSTFXR", envPath, 4096);
    if (n > 0 && n < 4096) {
        DWORD attrs = GetFileAttributesW(envPath);
        if (attrs != INVALID_FILE_ATTRIBUTES && (attrs & FILE_ATTRIBUTE_DIRECTORY) == 0) {
            wcsncpy(out, envPath, (size_t)outCap - 1);
            out[outCap - 1] = 0;
            return 1;
        }
        snprintf(err, errCap, "AXM_DOTNET_HOSTFXR does not point to an existing hostfxr.dll");
        return 0;
    }

    wchar_t roots[8][4096];
    int rootCount = 0;
    const wchar_t* envRoots[3] = { L"AXM_DOTNET_ROOT", L"DOTNET_ROOT_X64", L"DOTNET_ROOT" };
    for (int i = 0; i < 3; i++) {
        DWORD rn = GetEnvironmentVariableW(envRoots[i], roots[rootCount], 4096);
        if (rn > 0 && rn < 4096) rootCount++;
    }
    int explicitRootCount = rootCount;

    wchar_t programFiles[1024];
    DWORD pf = GetEnvironmentVariableW(L"ProgramFiles", programFiles, 1024);
    if (pf > 0 && pf < 1024 && rootCount < 8) swprintf(roots[rootCount++], 4096, L"%ls\\dotnet", programFiles);
    DWORD pfx86 = GetEnvironmentVariableW(L"ProgramFiles(x86)", programFiles, 1024);
    if (pfx86 > 0 && pfx86 < 1024 && rootCount < 8) swprintf(roots[rootCount++], 4096, L"%ls\\dotnet", programFiles);
    wchar_t searchBuf[4096];
    DWORD sn = SearchPathW(NULL, L"dotnet.exe", NULL, 4096, searchBuf, NULL);
    if (sn > 0 && sn < 4096 && rootCount < 8) {
        wchar_t* slash = wcsrchr(searchBuf, L'\\');
        if (slash) {
            *slash = 0;
            wcsncpy(roots[rootCount], searchBuf, 4095);
            roots[rootCount][4095] = 0;
            rootCount++;
        }
    }

    wchar_t bestDll[4096];
    wchar_t bestVersion[256];
    int found = 0;
    for (int i = 0; i < rootCount; i++) {
        wchar_t dll[4096];
        wchar_t version[256];
        if (!axm_dotnet_probe_root(roots[i], dll, 4096, version, 256)) continue;
        if (!found || axm_dotnet_version_greater(version, bestVersion)) {
            found = 1;
            wcsncpy(bestDll, dll, 4095);
            bestDll[4095] = 0;
            wcsncpy(bestVersion, version, 255);
            bestVersion[255] = 0;
        }
        if (i < explicitRootCount) break; /* explicit roots take priority */
    }
    if (!found) {
        snprintf(err, errCap, "hostfxr.dll was not found; install the .NET runtime or set DOTNET_ROOT / AXM_DOTNET_ROOT / AXM_DOTNET_HOSTFXR");
        return 0;
    }
    wcsncpy(out, bestDll, (size_t)outCap - 1);
    out[outCap - 1] = 0;
    return 1;
}

static int axm_dotnet_ensure_hostfxr(void) {
    if (g_dotnet_fns_loaded) return 1;
    wchar_t path[4096];
    char err[512];
    if (!axm_dotnet_find_hostfxr(path, 4096, err, sizeof(err))) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "%s", err);
        return 0;
    }
    HMODULE lib = LoadLibraryExW(path, NULL, LOAD_WITH_ALTERED_SEARCH_PATH);
    if (!lib) lib = LoadLibraryW(path);
    if (!lib) {
        char narrow[4096];
        if (!axm_dotnet_narrow(path, narrow, sizeof(narrow))) strcpy(narrow, "<hostfxr.dll>");
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "unable to load hostfxr '%s' (win32 error %lu)", narrow, (unsigned long)GetLastError());
        return 0;
    }
    g_dotnet_hostfxr_lib = lib;
    g_dotnet_hostfxr_init = (axm_hostfxr_init_fn)(void*)GetProcAddress(lib, "hostfxr_initialize_for_runtime_config");
    g_dotnet_hostfxr_get_delegate = (axm_hostfxr_get_delegate_fn)(void*)GetProcAddress(lib, "hostfxr_get_runtime_delegate");
    g_dotnet_hostfxr_close = (axm_hostfxr_close_fn)(void*)GetProcAddress(lib, "hostfxr_close");
    if (!g_dotnet_hostfxr_init || !g_dotnet_hostfxr_get_delegate) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "hostfxr.dll is missing hostfxr_initialize_for_runtime_config / hostfxr_get_runtime_delegate");
        return 0;
    }
    wcsncpy(g_dotnet_hostfxr_path, path, 4095);
    g_dotnet_hostfxr_path[4095] = 0;
    g_dotnet_fns_loaded = 1;
    return 1;
}

AXM_EXPORT const char* axm_dotnet_error(void) {
    return g_dotnet_error;
}

AXM_EXPORT const char* axm_dotnet_probe(void) {
    wchar_t path[4096];
    char narrow[4096];
    char err[512];
    if (!axm_dotnet_find_hostfxr(path, 4096, err, sizeof(err))) {
        snprintf(g_dotnet_probe_text, sizeof(g_dotnet_probe_text), "unavailable: %s", err);
        return g_dotnet_probe_text;
    }
    if (!axm_dotnet_narrow(path, narrow, sizeof(narrow))) {
        snprintf(g_dotnet_probe_text, sizeof(g_dotnet_probe_text), "unavailable: hostfxr path is not valid UTF-8");
        return g_dotnet_probe_text;
    }
    snprintf(g_dotnet_probe_text, sizeof(g_dotnet_probe_text), "ok: %s", narrow);
    return g_dotnet_probe_text;
}

AXM_EXPORT int64_t axm_dotnet_start(const char* runtime_config_path) {
    if (g_dotnet_state == 1) return 0;
    axm_dotnet_clear_error();
    if (!runtime_config_path || !runtime_config_path[0]) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "runtime config path is empty");
        return -1;
    }
    if (!axm_dotnet_ensure_hostfxr()) return -1;

    char full[4096];
    DWORD len = GetFullPathNameA(runtime_config_path, (DWORD)sizeof(full), full, NULL);
    if (len == 0 || len >= (DWORD)sizeof(full)) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "unable to resolve runtime config path '%s'", runtime_config_path);
        return -1;
    }
    wchar_t fullWide[4096];
    if (!axm_dotnet_widen(full, fullWide, 4096)) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "runtime config path is not valid UTF-8: %s", full);
        return -1;
    }
    DWORD attrs = GetFileAttributesW(fullWide);
    if (attrs == INVALID_FILE_ATTRIBUTES || (attrs & FILE_ATTRIBUTE_DIRECTORY) != 0) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "runtime config file not found: %s", full);
        return -1;
    }

    axm_hostfxr_handle ctx = NULL;
    int32_t rc = g_dotnet_hostfxr_init(fullWide, NULL, &ctx);
    if (rc < 0 || ctx == NULL) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error),
                 "hostfxr_initialize_for_runtime_config failed (rc=0x%08X) for '%s'; verify the runtimeconfig.json targets an installed .NET runtime",
                 (unsigned)rc, full);
        if (ctx && g_dotnet_hostfxr_close) g_dotnet_hostfxr_close(ctx);
        g_dotnet_state = -1;
        return (int64_t)rc != 0 ? (int64_t)rc : -1;
    }

    void* loadFn = NULL;
    int32_t rc2 = g_dotnet_hostfxr_get_delegate(ctx, AXM_HOSTFXR_HDT_LOAD_ASSEMBLY_AND_GET_FUNCTION_POINTER, &loadFn);
    if (rc2 < 0 || loadFn == NULL) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "hostfxr_get_runtime_delegate(load_assembly_and_get_function_pointer) failed (rc=0x%08X)", (unsigned)rc2);
        if (g_dotnet_hostfxr_close) g_dotnet_hostfxr_close(ctx);
        g_dotnet_state = -1;
        return (int64_t)rc2 != 0 ? (int64_t)rc2 : -1;
    }

    g_dotnet_context = ctx;
    g_dotnet_load_assembly = (axm_load_assembly_fn)loadFn;
    g_dotnet_state = 1;
    return 0;
}

AXM_EXPORT int64_t axm_dotnet_resolve(const char* assembly_path, const char* type_name, const char* method_name) {
    if (g_dotnet_state != 1 || !g_dotnet_load_assembly) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "the .NET runtime is not started; call __dotnet_start before __dotnet_resolve");
        return 0;
    }
    axm_dotnet_clear_error();
    if (!assembly_path || !assembly_path[0] || !type_name || !type_name[0] || !method_name || !method_name[0]) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "__dotnet_resolve requires non-empty assembly path, type name and method name");
        return 0;
    }

    char full[4096];
    DWORD len = GetFullPathNameA(assembly_path, (DWORD)sizeof(full), full, NULL);
    if (len == 0 || len >= (DWORD)sizeof(full)) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "unable to resolve managed assembly path '%s'", assembly_path);
        return 0;
    }
    wchar_t fullWide[4096], typeWide[1024], methodWide[512];
    if (!axm_dotnet_widen(full, fullWide, 4096) || !axm_dotnet_widen(type_name, typeWide, 1024) || !axm_dotnet_widen(method_name, methodWide, 512)) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "managed assembly/type/method name is not valid UTF-8");
        return 0;
    }
    DWORD attrs = GetFileAttributesW(fullWide);
    if (attrs == INVALID_FILE_ATTRIBUTES || (attrs & FILE_ATTRIBUTE_DIRECTORY) != 0) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "managed assembly not found: %s", full);
        return 0;
    }

    void* fn = NULL;
    int32_t rc = g_dotnet_load_assembly(fullWide, typeWide, methodWide, AXM_UNMANAGEDCALLERSONLY_METHOD, NULL, &fn);
    if (rc != 0 || fn == NULL) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error),
                 "load_assembly_and_get_function_pointer failed (rc=0x%08X) for [%s]::%s in '%s'; the method must be public static and [UnmanagedCallersOnly]",
                 (unsigned)rc, type_name, method_name, full);
        return 0;
    }
    return (int64_t)(intptr_t)fn;
}

#else /* non-Windows: hostfxr loaded from libhostfxr.so via dlopen */

typedef void* axm_hostfxr_handle;
typedef int32_t (*axm_hostfxr_init_fn)(const char* runtimeConfigPath, const void* parameters, axm_hostfxr_handle* hostContext);
typedef int32_t (*axm_hostfxr_get_delegate_fn)(axm_hostfxr_handle hostContext, int32_t type, void** delegateOut);
typedef int32_t (*axm_hostfxr_close_fn)(axm_hostfxr_handle hostContext);
typedef int32_t (*axm_load_assembly_fn)(const char* assemblyPath, const char* typeName, const char* methodName,
                                        const char* delegateTypeName, void* reserved, void** delegateOut);

#define AXM_HOSTFXR_HDT_LOAD_ASSEMBLY_AND_GET_FUNCTION_POINTER 5
#define AXM_UNMANAGEDCALLERSONLY_METHOD ((const char*)(intptr_t)-1)

static void* g_dotnet_hostfxr_lib;
static axm_hostfxr_init_fn g_dotnet_hostfxr_init;
static axm_hostfxr_get_delegate_fn g_dotnet_hostfxr_get_delegate;
static axm_hostfxr_close_fn g_dotnet_hostfxr_close;
static axm_load_assembly_fn g_dotnet_load_assembly;
static axm_hostfxr_handle g_dotnet_context;
static int g_dotnet_fns_loaded;
static int g_dotnet_state; /* 0 = not started, 1 = runtime ready, -1 = failed */
static char g_dotnet_error[4096];
static char g_dotnet_probe_text[4096];

static void axm_dotnet_clear_error(void) {
    g_dotnet_error[0] = 0;
}

static unsigned long axm_dotnet_next_version_part_c(const char** cursor) {
    const char* p = *cursor;
    while (*p && (*p < '0' || *p > '9')) p++;
    unsigned long value = 0;
    while (*p >= '0' && *p <= '9') {
        value = value * 10 + (unsigned long)(*p - '0');
        p++;
    }
    if (*p == '.') p++;
    *cursor = p;
    return value;
}

static int axm_dotnet_version_greater_c(const char* a, const char* b) {
    const char* pa = a;
    const char* pb = b;
    for (int i = 0; i < 8; i++) {
        unsigned long na = axm_dotnet_next_version_part_c(&pa);
        unsigned long nb = axm_dotnet_next_version_part_c(&pb);
        if (na != nb) return na > nb;
        if (!*pa && !*pb) return 0;
    }
    return 0;
}

static int axm_dotnet_probe_root(const char* root, char* bestLib, int bestLibCap, char* bestVersion, int bestVersionCap) {
    char fxrDir[4096];
    if (snprintf(fxrDir, sizeof(fxrDir), "%s/host/fxr", root) >= (int)sizeof(fxrDir)) return 0;
    DIR* dir = opendir(fxrDir);
    if (!dir) return 0;
    int found = 0;
    struct dirent* ent;
    while ((ent = readdir(dir)) != NULL) {
        if (ent->d_name[0] == '.') continue;
        char candidate[4096];
        if (snprintf(candidate, sizeof(candidate), "%s/%s/libhostfxr.so", fxrDir, ent->d_name) >= (int)sizeof(candidate)) continue;
        struct stat st;
        if (stat(candidate, &st) != 0 || !S_ISREG(st.st_mode)) continue;
        if (!found || axm_dotnet_version_greater_c(ent->d_name, bestVersion)) {
            found = 1;
            snprintf(bestVersion, (size_t)bestVersionCap, "%s", ent->d_name);
            snprintf(bestLib, (size_t)bestLibCap, "%s", candidate);
        }
    }
    closedir(dir);
    return found;
}

static int axm_dotnet_find_hostfxr(char* out, int outCap, char* err, size_t errCap) {
    const char* explicitPath = getenv("AXM_DOTNET_HOSTFXR");
    if (explicitPath && explicitPath[0]) {
        struct stat st;
        if (stat(explicitPath, &st) == 0 && S_ISREG(st.st_mode)) {
            snprintf(out, (size_t)outCap, "%s", explicitPath);
            return 1;
        }
        snprintf(err, errCap, "AXM_DOTNET_HOSTFXR does not point to an existing libhostfxr.so");
        return 0;
    }

    const char* roots[12];
    int rootCount = 0;
    const char* envNames[3] = {"AXM_DOTNET_ROOT", "DOTNET_ROOT_X64", "DOTNET_ROOT"};
    for (int i = 0; i < 3; i++) {
        const char* value = getenv(envNames[i]);
        if (value && value[0]) roots[rootCount++] = value;
    }
    int explicitRootCount = rootCount;
    const char* defaults[5] = {"/usr/lib/dotnet", "/usr/share/dotnet", "/usr/local/share/dotnet", "/opt/dotnet", "/usr/lib64/dotnet"};
    for (int i = 0; i < 5 && rootCount < 12; i++) roots[rootCount++] = defaults[i];

    char bestLib[4096];
    char bestVersion[256];
    int found = 0;
    for (int i = 0; i < rootCount; i++) {
        char lib[4096];
        char version[256];
        if (!axm_dotnet_probe_root(roots[i], lib, (int)sizeof(lib), version, (int)sizeof(version))) continue;
        if (!found || axm_dotnet_version_greater_c(version, bestVersion)) {
            found = 1;
            snprintf(bestLib, sizeof(bestLib), "%s", lib);
            snprintf(bestVersion, sizeof(bestVersion), "%s", version);
        }
        if (i < explicitRootCount) break;
    }
    if (!found) {
        snprintf(err, errCap, "libhostfxr.so was not found; install the .NET runtime or set DOTNET_ROOT / AXM_DOTNET_ROOT / AXM_DOTNET_HOSTFXR");
        return 0;
    }
    snprintf(out, (size_t)outCap, "%s", bestLib);
    return 1;
}

static int axm_dotnet_ensure_hostfxr(void) {
    if (g_dotnet_fns_loaded) return 1;
    char path[4096];
    char err[512];
    if (!axm_dotnet_find_hostfxr(path, (int)sizeof(path), err, sizeof(err))) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "%s", err);
        return 0;
    }
    void* lib = dlopen(path, RTLD_NOW | RTLD_LOCAL);
    if (!lib) {
        const char* dlerr = dlerror();
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "unable to load hostfxr '%s' (%s)", path, dlerr ? dlerr : "dlopen failed");
        return 0;
    }
    g_dotnet_hostfxr_lib = lib;
    g_dotnet_hostfxr_init = (axm_hostfxr_init_fn)(void*)dlsym(lib, "hostfxr_initialize_for_runtime_config");
    g_dotnet_hostfxr_get_delegate = (axm_hostfxr_get_delegate_fn)(void*)dlsym(lib, "hostfxr_get_runtime_delegate");
    g_dotnet_hostfxr_close = (axm_hostfxr_close_fn)(void*)dlsym(lib, "hostfxr_close");
    if (!g_dotnet_hostfxr_init || !g_dotnet_hostfxr_get_delegate) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "libhostfxr.so is missing hostfxr_initialize_for_runtime_config / hostfxr_get_runtime_delegate");
        dlclose(lib);
        g_dotnet_hostfxr_lib = NULL;
        return 0;
    }
    g_dotnet_fns_loaded = 1;
    return 1;
}

AXM_EXPORT const char* axm_dotnet_error(void) {
    return g_dotnet_error;
}

AXM_EXPORT const char* axm_dotnet_probe(void) {
    char path[4096];
    char err[512];
    if (!axm_dotnet_find_hostfxr(path, (int)sizeof(path), err, sizeof(err))) {
        snprintf(g_dotnet_probe_text, sizeof(g_dotnet_probe_text), "unavailable: %s", err);
        return g_dotnet_probe_text;
    }
    snprintf(g_dotnet_probe_text, sizeof(g_dotnet_probe_text), "ok: %s", path);
    return g_dotnet_probe_text;
}

static int axm_dotnet_resolve_file(const char* path, char* out, size_t outCap, const char* what, char* err, size_t errCap) {
    char full[4096];
    if (!realpath(path, full)) {
        snprintf(err, errCap, "%s not found: %s", what, path);
        return 0;
    }
    struct stat st;
    if (stat(full, &st) != 0 || !S_ISREG(st.st_mode)) {
        snprintf(err, errCap, "%s not found: %s", what, full);
        return 0;
    }
    snprintf(out, outCap, "%s", full);
    return 1;
}

AXM_EXPORT int64_t axm_dotnet_start(const char* runtime_config_path) {
    if (g_dotnet_state == 1) return 0;
    axm_dotnet_clear_error();
    if (!runtime_config_path || !runtime_config_path[0]) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "runtime config path is empty");
        return -1;
    }
    if (!axm_dotnet_ensure_hostfxr()) return -1;

    char full[4096];
    if (!axm_dotnet_resolve_file(runtime_config_path, full, sizeof(full), "runtime config file", g_dotnet_error, sizeof(g_dotnet_error))) return -1;

    axm_hostfxr_handle ctx = NULL;
    int32_t rc = g_dotnet_hostfxr_init(full, NULL, &ctx);
    if (rc < 0 || ctx == NULL) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error),
                 "hostfxr_initialize_for_runtime_config failed (rc=0x%08X) for '%s'; verify the runtimeconfig.json targets an installed .NET runtime",
                 (unsigned)rc, full);
        if (ctx && g_dotnet_hostfxr_close) g_dotnet_hostfxr_close(ctx);
        g_dotnet_state = -1;
        return (int64_t)rc != 0 ? (int64_t)rc : -1;
    }

    void* loadFn = NULL;
    int32_t rc2 = g_dotnet_hostfxr_get_delegate(ctx, AXM_HOSTFXR_HDT_LOAD_ASSEMBLY_AND_GET_FUNCTION_POINTER, &loadFn);
    if (rc2 < 0 || loadFn == NULL) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "hostfxr_get_runtime_delegate(load_assembly_and_get_function_pointer) failed (rc=0x%08X)", (unsigned)rc2);
        if (g_dotnet_hostfxr_close) g_dotnet_hostfxr_close(ctx);
        g_dotnet_state = -1;
        return (int64_t)rc2 != 0 ? (int64_t)rc2 : -1;
    }

    g_dotnet_context = ctx;
    g_dotnet_load_assembly = (axm_load_assembly_fn)loadFn;
    g_dotnet_state = 1;
    return 0;
}

AXM_EXPORT int64_t axm_dotnet_resolve(const char* assembly_path, const char* type_name, const char* method_name) {
    if (g_dotnet_state != 1 || !g_dotnet_load_assembly) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "the .NET runtime is not started; call __dotnet_start before __dotnet_resolve");
        return 0;
    }
    axm_dotnet_clear_error();
    if (!assembly_path || !assembly_path[0] || !type_name || !type_name[0] || !method_name || !method_name[0]) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error), "__dotnet_resolve requires non-empty assembly path, type name and method name");
        return 0;
    }

    char full[4096];
    if (!axm_dotnet_resolve_file(assembly_path, full, sizeof(full), "managed assembly", g_dotnet_error, sizeof(g_dotnet_error))) return 0;

    void* fn = NULL;
    int32_t rc = g_dotnet_load_assembly(full, type_name, method_name, AXM_UNMANAGEDCALLERSONLY_METHOD, NULL, &fn);
    if (rc != 0 || fn == NULL) {
        snprintf(g_dotnet_error, sizeof(g_dotnet_error),
                 "load_assembly_and_get_function_pointer failed (rc=0x%08X) for [%s]::%s in '%s'; the method must be public static and [UnmanagedCallersOnly]",
                 (unsigned)rc, type_name, method_name, full);
        return 0;
    }
    return (int64_t)(intptr_t)fn;
}

#endif /* _WIN32 dotnet bridge */

/* ------------------------------------------------------------------ */
/* Process command line helpers (for command-line frameworks)          */
/* ------------------------------------------------------------------ */

#if defined(_WIN32)
typedef wchar_t** (WINAPI *axm_command_line_to_argv_w_fn)(const wchar_t* cmdLine, int* argc);

static char* axm_utf8_from_wide_alloc(const wchar_t* wide) {
    if (!wide) return (char*)axm_str_dup("");
    int need = WideCharToMultiByte(CP_UTF8, 0, wide, -1, NULL, 0, NULL, NULL);
    if (need <= 0) return (char*)axm_str_dup("");
    char* buf = (char*)axm_alloc((int64_t)need);
    if (WideCharToMultiByte(CP_UTF8, 0, wide, -1, buf, need, NULL, NULL) <= 0) buf[0] = 0;
    return buf;
}

/* Returns all process arguments after the executable name as a (Vec Str). */
AXM_EXPORT void* axm_command_line_args(void) {
    AxVec* out = (AxVec*)axm_vec_new(0);
    HMODULE shell32 = LoadLibraryW(L"shell32.dll");
    if (!shell32) return out;
    axm_command_line_to_argv_w_fn splitter = (axm_command_line_to_argv_w_fn)(void*)GetProcAddress(shell32, "CommandLineToArgvW");
    if (!splitter) return out;
    int argc = 0;
    wchar_t** argv = splitter(GetCommandLineW(), &argc);
    if (!argv) return out;
    for (int i = 1; i < argc; ++i) {
        char* arg = axm_utf8_from_wide_alloc(argv[i]);
        axm_vec_push(out, (int64_t)(uintptr_t)arg);
    }
    LocalFree(argv);
    return out;
}
#else
/* Returns all process arguments after the executable name as a (Vec Str). */
AXM_EXPORT void* axm_command_line_args(void) {
    AxVec* out = (AxVec*)axm_vec_new(0);
    FILE* f = fopen("/proc/self/cmdline", "rb");
    if (!f) return out;
    size_t cap = 4096;
    size_t len = 0;
    char* data = (char*)malloc(cap);
    if (!data) { fclose(f); return out; }
    for (;;) {
        if (len + 1024 > cap) {
            cap *= 2;
            char* grown = (char*)realloc(data, cap);
            if (!grown) { free(data); fclose(f); return out; }
            data = grown;
        }
        size_t got = fread(data + len, 1, cap - len, f);
        len += got;
        if (got == 0) break;
    }
    fclose(f);
    int index = 0;
    size_t start = 0;
    for (size_t i = 0; i <= len; ++i) {
        if (i == len || data[i] == 0) {
            if (i > start) {
                if (index > 0) {
                    size_t n = i - start;
                    char* arg = (char*)malloc(n + 1);
                    if (arg) {
                        memcpy(arg, data + start, n);
                        arg[n] = 0;
                        axm_vec_push(out, (int64_t)(uintptr_t)arg);
                    }
                }
                index++;
            }
            start = i + 1;
        }
    }
    free(data);
    return out;
}
#endif
