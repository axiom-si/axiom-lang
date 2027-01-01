; AXIOM annotations: {"ok":true,"count":0,"annotations":[]}
; ModuleID = 'stdlib_features'
source_filename = "test/Valid/stdlib_features.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_str_3 = internal unnamed_addr constant [3 x i8] c"48\00"
@axm_str_4 = internal unnamed_addr constant [3 x i8] c"18\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"6\00"
@axm_str_7 = internal unnamed_addr constant [2 x i8] c"8\00"
@axm_str_8 = internal unnamed_addr constant [5 x i8] c"1000\00"
@axm_str_9 = internal unnamed_addr constant [2 x i8] c"3\00"
@axm_str_10 = internal unnamed_addr constant [3 x i8] c"13\00"
@axm_str_11 = internal unnamed_addr constant [2 x i8] c"7\00"
@axm_str_12 = internal unnamed_addr constant [2 x i8] c"5\00"
@axm_str_13 = internal unnamed_addr constant [3 x i8] c"11\00"
@axm_str_14 = internal unnamed_addr constant [3 x i8] c"-1\00"
@axm_str_15 = internal unnamed_addr constant [25 x i8] c"match: no clause matched\00"
@axm_str_16 = internal unnamed_addr constant [3 x i8] c"97\00"
@axm_str_17 = internal unnamed_addr constant [4 x i8] c"100\00"
@axm_str_18 = internal unnamed_addr constant [3 x i8] c"84\00"
@axm_str_19 = internal unnamed_addr constant [3 x i8] c"15\00"
@axm_str_20 = internal unnamed_addr constant [2 x i8] c"2\00"
@axm_str_21 = internal unnamed_addr constant [2 x i8] c"4\00"
@axm_str_22 = internal unnamed_addr constant [3 x i8] c"12\00"
@axm_str_23 = internal unnamed_addr constant [2 x i8] c"1\00"
@axm_str_24 = internal unnamed_addr constant [15 x i8] c"assert! failed\00"
@axm_str_25 = internal unnamed_addr constant [37 x i8] c"assert= failed: values are not equal\00"
@axm_str_26 = internal unnamed_addr constant [13 x i8] c"{} + {} = {}\00"
@axm_str_27 = internal unnamed_addr constant [2 x i8] c",\00"
@axm_str_28 = internal unnamed_addr constant [6 x i8] c"a,b,c\00"
@axm_str_29 = internal unnamed_addr constant [6 x i8] c"  x  \00"
@axm_str_30 = internal unnamed_addr constant [4 x i8] c"-42\00"
@axm_str_31 = internal unnamed_addr constant [2 x i8] c"0\00"
@axm_str_32 = internal unnamed_addr constant [3 x i8] c"4x\00"
@axm_str_33 = internal unnamed_addr constant [4 x i8] c"1.5\00"
@axm_str_34 = internal unnamed_addr constant [3 x i8] c"hi\00"
@axm_str_35 = internal unnamed_addr constant [4 x i8] c"abc\00"
@axm_str_36 = internal unnamed_addr constant [3 x i8] c"ab\00"
@axm_str_37 = internal unnamed_addr constant [3 x i8] c"bc\00"
@axm_str_38 = internal unnamed_addr constant [7 x i8] c"banana\00"
@axm_str_39 = internal unnamed_addr constant [3 x i8] c"na\00"
@axm_str_40 = internal unnamed_addr constant [7 x i8] c"abcdef\00"
@axm_str_41 = internal unnamed_addr constant [3 x i8] c"cd\00"
@axm_str_42 = internal unnamed_addr constant [2 x i8] c"9\00"
@axm_str_43 = internal unnamed_addr constant [2 x i8] c"a\00"
@axm_str_44 = internal unnamed_addr constant [2 x i8] c"b\00"
@axm_str_45 = internal unnamed_addr constant [2 x i8] c"(\00"
@axm_str_46 = internal unnamed_addr constant [2 x i8] c" \00"
@axm_str_47 = internal unnamed_addr constant [2 x i8] c")\00"
@axm_str_48 = internal unnamed_addr constant [2 x i8] c"x\00"
@axm_str_49 = internal unnamed_addr constant [2 x i8] c"y\00"
@axm_str_50 = internal unnamed_addr constant [2 x i8] c"c\00"
@axm_str_51 = internal unnamed_addr constant [2 x i8] c"B\00"
@axm_str_52 = internal unnamed_addr constant [3 x i8] c"42\00"

declare i32 @putchar(i32)

declare i32 @getchar()

declare void @abort()

define internal void @axm_rt_print_str(ptr %s) {
entry:
  %a1 = alloca ptr
  store ptr %s, ptr %a1
  br label %loop2
loop2:
  %ld5 = load ptr, ptr %a1
  %ld6 = load i8, ptr %ld5
  %cmp7 = icmp eq i8 %ld6, 0
  br i1 %cmp7, label %exit4, label %body3
body3:
  %cast8 = zext i8 %ld6 to i32
  %call9 = call i32 @putchar(i32 %cast8)
  %ld10 = load ptr, ptr %a1
  %gep11 = getelementptr inbounds i8, ptr %ld10, i64 1
  store ptr %gep11, ptr %a1
  br label %loop2
exit4:
  ret void
}


define internal void @axm_rt_print_u64(i64 %x) {
entry:
  %cmp3 = icmp ult i64 %x, 10
  br i1 %cmp3, label %print1, label %recur2
print1:
  %d6 = phi i64 [ %x, %entry ], [ %bin5, %recur2 ]
  %cast7 = trunc i64 %d6 to i32
  %bin8 = add i32 %cast7, 48
  %call9 = call i32 @putchar(i32 %bin8)
  ret void
recur2:
  %bin4 = udiv i64 %x, 10
  call void @axm_rt_print_u64(i64 %bin4)
  %bin5 = urem i64 %x, 10
  br label %print1
}


define internal void @axm_rt_print_i64(i64 %x) {
entry:
  %cmp5 = icmp eq i64 %x, 0
  br i1 %cmp5, label %zero1, label %nonzero2
zero1:
  %call6 = call i32 @putchar(i32 48)
  ret void
nonzero2:
  %cmp7 = icmp slt i64 %x, 0
  br i1 %cmp7, label %neg3, label %pos4
neg3:
  %call8 = call i32 @putchar(i32 45)
  %bin9 = sub i64 0, %x
  call void @axm_rt_print_u64(i64 %bin9)
  ret void
pos4:
  call void @axm_rt_print_u64(i64 %x)
  ret void
}


define internal void @axm_rt_print_bool(i1 %b) {
entry:
  br i1 %b, label %true1, label %false2
true1:
  call void @axm_rt_print_str(ptr @axm_str_1)
  ret void
false2:
  call void @axm_rt_print_str(ptr @axm_str_2)
  ret void
}


define internal i64 @axm_rt_read_int() {
entry:
  %a3 = alloca i1
  %a2 = alloca i64
  %a1 = alloca i32
  store i64 0, ptr %a2
  store i1 false, ptr %a3
  br label %skip4
skip4:
  %call10 = call i32 @getchar()
  store i32 %call10, ptr %a1
  %cmp11 = icmp sle i32 %call10, 32
  %cmp12 = icmp slt i32 %call10, 0
  %bin13 = xor i1 %cmp12, true
  %bin14 = and i1 %cmp11, %bin13
  br i1 %bin14, label %skip4, label %sign5
sign5:
  %ld15 = load i32, ptr %a1
  %cmp16 = icmp eq i32 %ld15, 45
  store i1 %cmp16, ptr %a3
  br i1 %cmp16, label %read6, label %digits7
read6:
  %call17 = call i32 @getchar()
  store i32 %call17, ptr %a1
  br label %digits7
digits7:
  %ld18 = load i32, ptr %a1
  %cmp19 = icmp sge i32 %ld18, 48
  %cmp20 = icmp sle i32 %ld18, 57
  %bin21 = and i1 %cmp19, %cmp20
  br i1 %bin21, label %body8, label %done9
body8:
  %ld22 = load i64, ptr %a2
  %ld23 = load i32, ptr %a1
  %bin24 = sub i32 %ld23, 48
  %cast25 = sext i32 %bin24 to i64
  %bin26 = mul i64 %ld22, 10
  %bin27 = add i64 %bin26, %cast25
  store i64 %bin27, ptr %a2
  %call28 = call i32 @getchar()
  store i32 %call28, ptr %a1
  br label %digits7
done9:
  %ld29 = load i64, ptr %a2
  %ld30 = load i1, ptr %a3
  %bin31 = sub i64 0, %ld29
  %sel32 = select i1 %ld30, i64 %bin31, i64 %ld29
  %call33 = call i64 @axm_int_from_i64(i64 %sel32)
  ret i64 %call33
}


declare i64 @axm_int_from_i64(i64)

define dso_local i32 @main() {
entry:
  %a864 = alloca ptr
  %a846 = alloca ptr
  %a822 = alloca ptr
  %a801 = alloca i64
  %a793 = alloca i64
  %a792 = alloca ptr
  %a785 = alloca ptr
  %a764 = alloca ptr
  %a734 = alloca ptr
  %a724 = alloca ptr
  %a709 = alloca ptr
  %a692 = alloca ptr
  %a643 = alloca i1
  %a640 = alloca ptr
  %a637 = alloca i64
  %a623 = alloca i64
  %a622 = alloca ptr
  %a608 = alloca ptr
  %a597 = alloca ptr
  %a584 = alloca ptr
  %a541 = alloca ptr
  %a495 = alloca ptr
  %a281 = alloca ptr
  %a222 = alloca double
  %a213 = alloca i64
  %a212 = alloca ptr
  %a196 = alloca i64
  %a188 = alloca i64
  %a187 = alloca ptr
  %a41 = alloca i64
  %a33 = alloca i64
  %a32 = alloca ptr
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call3 = call i64 @axm_int_gcd(i64 %call1, i64 %call2)
  %call4 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call4, i64 %call3)
  %call5 = call ptr @axm_sb_finish(ptr %call4)
  call void @axm_print_str(ptr %call5)
  call void @axm_print_str(ptr @axm_str_5)
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_6)
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i64 @axm_int_lcm(i64 %call6, i64 %call7)
  %call9 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call9, i64 %call8)
  %call10 = call ptr @axm_sb_finish(ptr %call9)
  call void @axm_print_str(ptr %call10)
  call void @axm_print_str(ptr @axm_str_5)
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call12 = call i64 @axm_int_to_i64(i64 %call11)
  %call13 = call i64 @axm_isqrt(i64 %call12)
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  %call15 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call15, i64 %call14)
  %call16 = call ptr @axm_sb_finish(ptr %call15)
  call void @axm_print_str(ptr %call16)
  call void @axm_print_str(ptr @axm_str_5)
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_10)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call20 = call i64 @axm_int_to_i64(i64 %call17)
  %call21 = call i64 @axm_int_to_i64(i64 %call18)
  %call22 = call i64 @axm_int_to_i64(i64 %call19)
  %call23 = call i64 @axm_powmod(i64 %call20, i64 %call21, i64 %call22)
  %call24 = call i64 @axm_int_from_i64(i64 %call23)
  %call25 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call25, i64 %call24)
  %call26 = call ptr @axm_sb_finish(ptr %call25)
  call void @axm_print_str(ptr %call26)
  call void @axm_print_str(ptr @axm_str_5)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_13)
  %call29 = call i64 @axm_int_to_i64(i64 %call27)
  %call30 = call i64 @axm_int_to_i64(i64 %call28)
  %call31 = call ptr @axm_invmod_opt(i64 %call29, i64 %call30)
  store ptr %call31, ptr %a32
  %ld35 = load ptr, ptr %a32
  %call36 = call i64 @axm_opt_is_some(ptr %ld35)
  %cmp37 = icmp ne i64 %call36, 0
  br i1 %cmp37, label %match_case38, label %match_next39
match_end34:
  %ld49 = load i64, ptr %a33
  %call50 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call50, i64 %ld49)
  %call51 = call ptr @axm_sb_finish(ptr %call50)
  call void @axm_print_str(ptr %call51)
  call void @axm_print_str(ptr @axm_str_5)
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_16)
  %call53 = call i64 @axm_int_to_i64(i64 %call52)
  %call54 = call i64 @axm_is_prime(i64 %call53)
  %cmp55 = icmp ne i64 %call54, 0
  %call56 = call ptr @axm_sb_new()
  %cast57 = zext i1 %cmp55 to i64
  call void @axm_tf_2(ptr %call56, i64 %cast57)
  %call58 = call ptr @axm_sb_finish(ptr %call56)
  call void @axm_print_str(ptr %call58)
  call void @axm_print_str(ptr @axm_str_5)
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_17)
  %call60 = call i64 @axm_int_to_i64(i64 %call59)
  %call61 = call i64 @axm_is_prime(i64 %call60)
  %cmp62 = icmp ne i64 %call61, 0
  %call63 = call ptr @axm_sb_new()
  %cast64 = zext i1 %cmp62 to i64
  call void @axm_tf_2(ptr %call63, i64 %cast64)
  %call65 = call ptr @axm_sb_finish(ptr %call63)
  call void @axm_print_str(ptr %call65)
  call void @axm_print_str(ptr @axm_str_5)
  %call66 = call i64 @axm_int_from_str(ptr @axm_str_18)
  %call67 = call i64 @axm_int_to_i64(i64 %call66)
  %call68 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call69 = call ptr @axm_factorize(i64 %call67, ptr %call68)
  %call70 = call ptr @axm_sb_new()
  %cast71 = ptrtoint ptr %call69 to i64
  call void @axm_tf_4(ptr %call70, i64 %cast71)
  %call72 = call ptr @axm_sb_finish(ptr %call70)
  call void @axm_print_str(ptr %call72)
  call void @axm_print_str(ptr @axm_str_5)
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_19)
  %call74 = call i64 @axm_int_to_i64(i64 %call73)
  %call75 = call ptr @axm_sieve(i64 %call74)
  %call76 = call ptr @axm_sb_new()
  %cast77 = ptrtoint ptr %call75 to i64
  call void @axm_tf_5(ptr %call76, i64 %cast77)
  %call78 = call ptr @axm_sb_finish(ptr %call76)
  call void @axm_print_str(ptr %call78)
  call void @axm_print_str(ptr @axm_str_5)
  %call79 = call i64 @axm_int_from_str(ptr @axm_str_6)
  %call80 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call81 = call i64 @axm_int_to_i64(i64 %call79)
  %call82 = call i64 @axm_int_to_i64(i64 %call80)
  %call83 = call i64 @axm_ncr(i64 %call81, i64 %call82)
  %call84 = call i64 @axm_int_from_i64(i64 %call83)
  %call85 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call85, i64 %call84)
  %call86 = call ptr @axm_sb_finish(ptr %call85)
  call void @axm_print_str(ptr %call86)
  call void @axm_print_str(ptr @axm_str_5)
  %call87 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call88 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call89 = call i64 @axm_int_to_i64(i64 %call87)
  %call90 = call i64 @axm_int_to_i64(i64 %call88)
  %call91 = call i64 @axm_npr(i64 %call89, i64 %call90)
  %call92 = call i64 @axm_int_from_i64(i64 %call91)
  %call93 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call93, i64 %call92)
  %call94 = call ptr @axm_sb_finish(ptr %call93)
  call void @axm_print_str(ptr %call94)
  call void @axm_print_str(ptr @axm_str_5)
  %call95 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call96 = call i64 @axm_int_to_i64(i64 %call95)
  %call97 = call i64 @axm_catalan(i64 %call96)
  %call98 = call i64 @axm_int_from_i64(i64 %call97)
  %call99 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call99, i64 %call98)
  %call100 = call ptr @axm_sb_finish(ptr %call99)
  call void @axm_print_str(ptr %call100)
  call void @axm_print_str(ptr @axm_str_5)
  %call101 = call i64 @axm_int_from_str(ptr @axm_str_22)
  %call102 = call i64 @axm_int_to_i64(i64 %call101)
  %call103 = call i64 @axm_fib(i64 %call102)
  %call104 = call i64 @axm_int_from_i64(i64 %call103)
  %call105 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call105, i64 %call104)
  %call106 = call ptr @axm_sb_finish(ptr %call105)
  call void @axm_print_str(ptr %call106)
  call void @axm_print_str(ptr @axm_str_5)
  %call107 = call double @axm_floor_f64(double 2.9)
  %call108 = call ptr @axm_sb_new()
  %cast109 = bitcast double %call107 to i64
  call void @axm_tf_6(ptr %call108, i64 %cast109)
  %call110 = call ptr @axm_sb_finish(ptr %call108)
  call void @axm_print_str(ptr %call110)
  call void @axm_print_str(ptr @axm_str_5)
  %call111 = call double @axm_ceil_f64(double 2.1)
  %call112 = call ptr @axm_sb_new()
  %cast113 = bitcast double %call111 to i64
  call void @axm_tf_6(ptr %call112, i64 %cast113)
  %call114 = call ptr @axm_sb_finish(ptr %call112)
  call void @axm_print_str(ptr %call114)
  call void @axm_print_str(ptr @axm_str_5)
  %call115 = call double @axm_round_f64(double 2.5)
  %call116 = call ptr @axm_sb_new()
  %cast117 = bitcast double %call115 to i64
  call void @axm_tf_6(ptr %call116, i64 %cast117)
  %call118 = call ptr @axm_sb_finish(ptr %call116)
  call void @axm_print_str(ptr %call118)
  call void @axm_print_str(ptr @axm_str_5)
  %call119 = call double @axm_round_f64(double 3.5)
  %call120 = call ptr @axm_sb_new()
  %cast121 = bitcast double %call119 to i64
  call void @axm_tf_6(ptr %call120, i64 %cast121)
  %call122 = call ptr @axm_sb_finish(ptr %call120)
  call void @axm_print_str(ptr %call122)
  call void @axm_print_str(ptr @axm_str_5)
  %call123 = call double @axm_trunc_f64(double -2.9)
  %call124 = call ptr @axm_sb_new()
  %cast125 = bitcast double %call123 to i64
  call void @axm_tf_6(ptr %call124, i64 %cast125)
  %call126 = call ptr @axm_sb_finish(ptr %call124)
  call void @axm_print_str(ptr %call126)
  call void @axm_print_str(ptr @axm_str_5)
  %call127 = call i64 @axm_nan(double 0x7FF8000000000000)
  %cmp128 = icmp ne i64 %call127, 0
  %call129 = call ptr @axm_sb_new()
  %cast130 = zext i1 %cmp128 to i64
  call void @axm_tf_2(ptr %call129, i64 %cast130)
  %call131 = call ptr @axm_sb_finish(ptr %call129)
  call void @axm_print_str(ptr %call131)
  call void @axm_print_str(ptr @axm_str_5)
  %call132 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call133 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call134 = call i32 @axm_int_cmp(i64 %call132, i64 %call133)
  %call135 = call ptr @axm_sb_new()
  %cast136 = zext i32 %call134 to i64
  call void @axm_tf_7(ptr %call135, i64 %cast136)
  %call137 = call ptr @axm_sb_finish(ptr %call135)
  call void @axm_print_str(ptr %call137)
  call void @axm_print_str(ptr @axm_str_5)
  %call138 = call i32 @axm_total_cmp(double -0.0, double 0.0)
  %call139 = call ptr @axm_sb_new()
  %cast140 = zext i32 %call138 to i64
  call void @axm_tf_7(ptr %call139, i64 %cast140)
  %call141 = call ptr @axm_sb_finish(ptr %call139)
  call void @axm_print_str(ptr %call141)
  call void @axm_print_str(ptr @axm_str_5)
  %call142 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call143 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call144 = call i64 @axm_int_pow(i64 %call142, i64 %call143)
  %call145 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call145, i64 %call144)
  %call146 = call ptr @axm_sb_finish(ptr %call145)
  call void @axm_print_str(ptr %call146)
  call void @axm_print_str(ptr @axm_str_5)
  %call147 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call148 = call double @axm_pow_f64(double 2.0, i64 %call147)
  %call149 = call ptr @axm_sb_new()
  %cast150 = bitcast double %call148 to i64
  call void @axm_tf_6(ptr %call149, i64 %cast150)
  %call151 = call ptr @axm_sb_finish(ptr %call149)
  call void @axm_print_str(ptr %call151)
  call void @axm_print_str(ptr @axm_str_5)
  %call152 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call153 = call i64 @axm_int_to_fixed(i64 %call152, i64 32, i64 0)
  %cast154 = trunc i64 %call153 to i32
  %call155 = call ptr @axm_sb_new()
  %cast156 = sext i32 %cast154 to i64
  call void @axm_tf_8(ptr %call155, i64 %cast156)
  %call157 = call ptr @axm_sb_finish(ptr %call155)
  call void @axm_print_str(ptr %call157)
  call void @axm_print_str(ptr @axm_str_5)
  %call158 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call159 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call160 = call i64 @axm_int_add(i64 %call158, i64 %call159)
  %call161 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call161, i64 %call160)
  %call162 = call ptr @axm_sb_finish(ptr %call161)
  call void @axm_print_str(ptr %call162)
  call void @axm_print_str(ptr @axm_str_5)
  %cast163 = zext i1 true to i64
  call void @axm_assert(i64 %cast163, ptr @axm_str_24)
  %call164 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call165 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call166 = call i64 @axm_int_eq(i64 %call164, i64 %call165)
  %cmp167 = icmp ne i64 %call166, 0
  %cast168 = zext i1 %cmp167 to i64
  call void @axm_assert(i64 %cast168, ptr @axm_str_25)
  call void @axm_assert_close(double 1.0, double 1.001, double 0.01)
  %call169 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call170 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call171 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call172 = call ptr @axm_vec_new(i64 0)
  %call173 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call173, i64 %call169)
  %call174 = call ptr @axm_sb_finish(ptr %call173)
  %cast175 = ptrtoint ptr %call174 to i64
  call void @axm_vec_push(ptr %call172, i64 %cast175)
  %call176 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call176, i64 %call170)
  %call177 = call ptr @axm_sb_finish(ptr %call176)
  %cast178 = ptrtoint ptr %call177 to i64
  call void @axm_vec_push(ptr %call172, i64 %cast178)
  %call179 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call179, i64 %call171)
  %call180 = call ptr @axm_sb_finish(ptr %call179)
  %cast181 = ptrtoint ptr %call180 to i64
  call void @axm_vec_push(ptr %call172, i64 %cast181)
  %call182 = call ptr @axm_fmt(ptr @axm_str_26, ptr %call172)
  call void @axm_print_str(ptr %call182)
  call void @axm_print_str(ptr @axm_str_5)
  %call183 = call ptr @axm_str_split(ptr @axm_str_28, ptr @axm_str_27)
  %call184 = call ptr @axm_str_join(ptr @axm_str_27, ptr %call183)
  call void @axm_print_str(ptr %call184)
  call void @axm_print_str(ptr @axm_str_5)
  %call185 = call ptr @axm_str_trim(ptr @axm_str_29)
  call void @axm_print_str(ptr %call185)
  call void @axm_print_str(ptr @axm_str_5)
  %call186 = call ptr @axm_parse_int_opt(ptr @axm_str_30)
  store ptr %call186, ptr %a187
  %ld190 = load ptr, ptr %a187
  %call191 = call i64 @axm_opt_is_some(ptr %ld190)
  %cmp192 = icmp ne i64 %call191, 0
  br i1 %cmp192, label %match_case193, label %match_next194
match_case38:
  %call40 = call i64 @axm_opt_get(ptr %ld35)
  store i64 %call40, ptr %a41
  %ld42 = load i64, ptr %a41
  store i64 %ld42, ptr %a33
  br label %match_end34
match_next39:
  %ld43 = load ptr, ptr %a32
  %call44 = call i64 @axm_opt_is_some(ptr %ld43)
  %cmp45 = icmp eq i64 %call44, 0
  br i1 %cmp45, label %match_case46, label %match_next47
match_case46:
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_14)
  store i64 %call48, ptr %a33
  br label %match_end34
match_next47:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
match_end189:
  %ld204 = load i64, ptr %a188
  %call205 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call205, i64 %ld204)
  %call206 = call ptr @axm_sb_finish(ptr %call205)
  call void @axm_print_str(ptr %call206)
  call void @axm_print_str(ptr @axm_str_5)
  %call207 = call ptr @axm_parse_int_opt(ptr @axm_str_32)
  %call208 = call ptr @axm_sb_new()
  %cast209 = ptrtoint ptr %call207 to i64
  call void @axm_tf_9(ptr %call208, i64 %cast209)
  %call210 = call ptr @axm_sb_finish(ptr %call208)
  call void @axm_print_str(ptr %call210)
  call void @axm_print_str(ptr @axm_str_5)
  %call211 = call ptr @axm_parse_f64_opt(ptr @axm_str_33)
  store ptr %call211, ptr %a212
  %ld215 = load ptr, ptr %a212
  %call216 = call i64 @axm_opt_is_some(ptr %ld215)
  %cmp217 = icmp ne i64 %call216, 0
  br i1 %cmp217, label %match_case218, label %match_next219
match_case193:
  %call195 = call i64 @axm_opt_get(ptr %ld190)
  store i64 %call195, ptr %a196
  %ld197 = load i64, ptr %a196
  store i64 %ld197, ptr %a188
  br label %match_end189
match_next194:
  %ld198 = load ptr, ptr %a187
  %call199 = call i64 @axm_opt_is_some(ptr %ld198)
  %cmp200 = icmp eq i64 %call199, 0
  br i1 %cmp200, label %match_case201, label %match_next202
match_case201:
  %call203 = call i64 @axm_int_from_str(ptr @axm_str_31)
  store i64 %call203, ptr %a188
  br label %match_end189
match_next202:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
match_end214:
  %ld233 = load i64, ptr %a213
  %call234 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call234, i64 %ld233)
  %call235 = call ptr @axm_sb_finish(ptr %call234)
  call void @axm_print_str(ptr %call235)
  call void @axm_print_str(ptr @axm_str_5)
  %call236 = call i64 @axm_ord(i32 97)
  %call237 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call237, i64 %call236)
  %call238 = call ptr @axm_sb_finish(ptr %call237)
  call void @axm_print_str(ptr %call238)
  call void @axm_print_str(ptr @axm_str_5)
  %call239 = call i64 @axm_int_from_str(ptr @axm_str_16)
  %call240 = call i64 @axm_int_to_index(i64 %call239)
  %call241 = call i32 @axm_chr(i64 %call240)
  %call242 = call ptr @axm_sb_new()
  %cast243 = zext i32 %call241 to i64
  call void @axm_tf_10(ptr %call242, i64 %cast243)
  %call244 = call ptr @axm_sb_finish(ptr %call242)
  call void @axm_print_str(ptr %call244)
  call void @axm_print_str(ptr @axm_str_5)
  %call245 = call ptr @axm_str_chars(ptr @axm_str_34)
  %call246 = call ptr @axm_sb_new()
  %cast247 = ptrtoint ptr %call245 to i64
  call void @axm_tf_11(ptr %call246, i64 %cast247)
  %call248 = call ptr @axm_sb_finish(ptr %call246)
  call void @axm_print_str(ptr %call248)
  call void @axm_print_str(ptr @axm_str_5)
  %call249 = call i64 @axm_str_starts_with(ptr @axm_str_35, ptr @axm_str_36)
  %cmp250 = icmp ne i64 %call249, 0
  %call251 = call ptr @axm_sb_new()
  %cast252 = zext i1 %cmp250 to i64
  call void @axm_tf_2(ptr %call251, i64 %cast252)
  %call253 = call ptr @axm_sb_finish(ptr %call251)
  call void @axm_print_str(ptr %call253)
  call void @axm_print_str(ptr @axm_str_5)
  %call254 = call i64 @axm_str_ends_with(ptr @axm_str_35, ptr @axm_str_37)
  %cmp255 = icmp ne i64 %call254, 0
  %call256 = call ptr @axm_sb_new()
  %cast257 = zext i1 %cmp255 to i64
  call void @axm_tf_2(ptr %call256, i64 %cast257)
  %call258 = call ptr @axm_sb_finish(ptr %call256)
  call void @axm_print_str(ptr %call258)
  call void @axm_print_str(ptr @axm_str_5)
  %call259 = call ptr @axm_str_find_opt(ptr @axm_str_38, ptr @axm_str_39)
  %call260 = call ptr @axm_sb_new()
  %cast261 = ptrtoint ptr %call259 to i64
  call void @axm_tf_9(ptr %call260, i64 %cast261)
  %call262 = call ptr @axm_sb_finish(ptr %call260)
  call void @axm_print_str(ptr %call262)
  call void @axm_print_str(ptr @axm_str_5)
  %call263 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call264 = call i64 @axm_int_to_index(i64 %call263)
  %call265 = call ptr @axm_str_get_opt(ptr @axm_str_35, i64 %call264)
  %call266 = call ptr @axm_sb_new()
  %cast267 = ptrtoint ptr %call265 to i64
  call void @axm_tf_12(ptr %call266, i64 %cast267)
  %call268 = call ptr @axm_sb_finish(ptr %call266)
  call void @axm_print_str(ptr %call268)
  call void @axm_print_str(ptr @axm_str_5)
  %call269 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call270 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call271 = call i64 @axm_int_to_index(i64 %call269)
  %call272 = call i64 @axm_int_to_index(i64 %call270)
  %call273 = call ptr @axm_str_slice(ptr @axm_str_40, i64 %call271, i64 %call272)
  call void @axm_print_str(ptr %call273)
  call void @axm_print_str(ptr @axm_str_5)
  %call274 = call ptr @axm_str_concat(ptr @axm_str_36, ptr @axm_str_41)
  call void @axm_print_str(ptr %call274)
  call void @axm_print_str(ptr @axm_str_5)
  %call275 = call ptr @axm_vec_new(i64 0)
  %call276 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call275, i64 %call276)
  %call277 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call275, i64 %call277)
  %call278 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call275, i64 %call278)
  %call279 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call275, i64 %call279)
  %call280 = call i64 @axm_int_from_str(ptr @axm_str_12)
  call void @axm_vec_push(ptr %call275, i64 %call280)
  store ptr %call275, ptr %a281
  %ld282 = load ptr, ptr %a281
  %call283 = call i64 @axm_vec_len(ptr %ld282)
  %call284 = call i64 @axm_int_from_i64(i64 %call283)
  %call285 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call285, i64 %call284)
  %call286 = call ptr @axm_sb_finish(ptr %call285)
  call void @axm_print_str(ptr %call286)
  call void @axm_print_str(ptr @axm_str_5)
  %ld287 = load ptr, ptr %a281
  %call288 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___13)
  %call289 = call i64 @axm_int_from_i64(i64 0)
  %call290 = call i64 @axm_vec_fold(ptr %ld287, i64 %call289, ptr %call288)
  %call291 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call291, i64 %call290)
  %call292 = call ptr @axm_sb_finish(ptr %call291)
  call void @axm_print_str(ptr %call292)
  call void @axm_print_str(ptr @axm_str_5)
  %ld293 = load ptr, ptr %a281
  %call294 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___14)
  %call295 = call i64 @axm_int_from_i64(i64 1)
  %call296 = call i64 @axm_vec_fold(ptr %ld293, i64 %call295, ptr %call294)
  %call297 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call297, i64 %call296)
  %call298 = call ptr @axm_sb_finish(ptr %call297)
  call void @axm_print_str(ptr %call298)
  call void @axm_print_str(ptr @axm_str_5)
  %ld299 = load ptr, ptr %a281
  %call300 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___13)
  %call301 = call i64 @axm_int_from_i64(i64 0)
  %call302 = call ptr @axm_vec_accumulate(ptr %ld299, i64 %call301, ptr %call300)
  %call303 = call ptr @axm_sb_new()
  %cast304 = ptrtoint ptr %call302 to i64
  call void @axm_tf_5(ptr %call303, i64 %cast304)
  %call305 = call ptr @axm_sb_finish(ptr %call303)
  call void @axm_print_str(ptr %call305)
  call void @axm_print_str(ptr @axm_str_5)
  %call306 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_1)
  %ld307 = load ptr, ptr %a281
  %call308 = call ptr @axm_vec_map(ptr %ld307, ptr %call306)
  %call309 = call ptr @axm_sb_new()
  %cast310 = ptrtoint ptr %call308 to i64
  call void @axm_tf_5(ptr %call309, i64 %cast310)
  %call311 = call ptr @axm_sb_finish(ptr %call309)
  call void @axm_print_str(ptr %call311)
  call void @axm_print_str(ptr @axm_str_5)
  %call312 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_2)
  %ld313 = load ptr, ptr %a281
  %call314 = call ptr @axm_vec_filter(ptr %ld313, ptr %call312)
  %call315 = call ptr @axm_sb_new()
  %cast316 = ptrtoint ptr %call314 to i64
  call void @axm_tf_5(ptr %call315, i64 %cast316)
  %call317 = call ptr @axm_sb_finish(ptr %call315)
  call void @axm_print_str(ptr %call317)
  call void @axm_print_str(ptr @axm_str_5)
  %call318 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___13)
  %call319 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %ld320 = load ptr, ptr %a281
  %call321 = call i64 @axm_vec_fold(ptr %ld320, i64 %call319, ptr %call318)
  %call322 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call322, i64 %call321)
  %call323 = call ptr @axm_sb_finish(ptr %call322)
  call void @axm_print_str(ptr %call323)
  call void @axm_print_str(ptr @axm_str_5)
  %call324 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___15)
  %call325 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %ld326 = load ptr, ptr %a281
  %call327 = call i64 @axm_vec_fold_right(ptr %ld326, i64 %call325, ptr %call324)
  %call328 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call328, i64 %call327)
  %call329 = call ptr @axm_sb_finish(ptr %call328)
  call void @axm_print_str(ptr %call329)
  call void @axm_print_str(ptr @axm_str_5)
  %call330 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_3)
  %ld331 = load ptr, ptr %a281
  %call332 = call i64 @axm_vec_count(ptr %ld331, ptr %call330)
  %call333 = call i64 @axm_int_from_i64(i64 %call332)
  %call334 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call334, i64 %call333)
  %call335 = call ptr @axm_sb_finish(ptr %call334)
  call void @axm_print_str(ptr %call335)
  call void @axm_print_str(ptr @axm_str_5)
  %call336 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_4)
  %ld337 = load ptr, ptr %a281
  %call338 = call ptr @axm_vec_find_opt(ptr %ld337, ptr %call336)
  %call339 = call ptr @axm_sb_new()
  %cast340 = ptrtoint ptr %call338 to i64
  call void @axm_tf_9(ptr %call339, i64 %cast340)
  %call341 = call ptr @axm_sb_finish(ptr %call339)
  call void @axm_print_str(ptr %call341)
  call void @axm_print_str(ptr @axm_str_5)
  %ld342 = load ptr, ptr %a281
  %call343 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call344 = call ptr @axm_closure_new(i64 0, ptr @axm_te_16)
  %call345 = call ptr @axm_vec_index_of_opt(ptr %ld342, i64 %call343, ptr %call344)
  %call346 = call ptr @axm_sb_new()
  %cast347 = ptrtoint ptr %call345 to i64
  call void @axm_tf_9(ptr %call346, i64 %cast347)
  %call348 = call ptr @axm_sb_finish(ptr %call346)
  call void @axm_print_str(ptr %call348)
  call void @axm_print_str(ptr @axm_str_5)
  %ld349 = load ptr, ptr %a281
  %call350 = call i64 @axm_int_from_str(ptr @axm_str_42)
  %call351 = call ptr @axm_closure_new(i64 0, ptr @axm_te_16)
  %call352 = call i64 @axm_vec_contains(ptr %ld349, i64 %call350, ptr %call351)
  %cmp353 = icmp ne i64 %call352, 0
  %call354 = call ptr @axm_sb_new()
  %cast355 = zext i1 %cmp353 to i64
  call void @axm_tf_2(ptr %call354, i64 %cast355)
  %call356 = call ptr @axm_sb_finish(ptr %call354)
  call void @axm_print_str(ptr %call356)
  call void @axm_print_str(ptr @axm_str_5)
  %ld357 = load ptr, ptr %a281
  %call358 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call359 = call ptr @axm_vec_min_opt(ptr %ld357, ptr %call358)
  %call360 = call ptr @axm_sb_new()
  %cast361 = ptrtoint ptr %call359 to i64
  call void @axm_tf_9(ptr %call360, i64 %cast361)
  %call362 = call ptr @axm_sb_finish(ptr %call360)
  call void @axm_print_str(ptr %call362)
  call void @axm_print_str(ptr @axm_str_5)
  %ld363 = load ptr, ptr %a281
  %call364 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call365 = call ptr @axm_vec_max_opt(ptr %ld363, ptr %call364)
  %call366 = call ptr @axm_sb_new()
  %cast367 = ptrtoint ptr %call365 to i64
  call void @axm_tf_9(ptr %call366, i64 %cast367)
  %call368 = call ptr @axm_sb_finish(ptr %call366)
  call void @axm_print_str(ptr %call368)
  call void @axm_print_str(ptr @axm_str_5)
  %call369 = call ptr @axm_vec_new(i64 0)
  %call370 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call369, i64 %call370)
  %call371 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call369, i64 %call371)
  %call372 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call369, i64 %call372)
  %call373 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call369, i64 %call373)
  %call374 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call369, i64 %call374)
  %call375 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call376 = call ptr @axm_vec_unique(ptr %call369, ptr %call375)
  %call377 = call ptr @axm_sb_new()
  %cast378 = ptrtoint ptr %call376 to i64
  call void @axm_tf_5(ptr %call377, i64 %cast378)
  %call379 = call ptr @axm_sb_finish(ptr %call377)
  call void @axm_print_str(ptr %call379)
  call void @axm_print_str(ptr @axm_str_5)
  %ld380 = load ptr, ptr %a281
  %call381 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call382 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call383 = call i64 @axm_int_to_index(i64 %call381)
  %call384 = call i64 @axm_int_to_index(i64 %call382)
  %call385 = call ptr @axm_vec_slice(ptr %ld380, i64 %call383, i64 %call384)
  %call386 = call ptr @axm_sb_new()
  %cast387 = ptrtoint ptr %call385 to i64
  call void @axm_tf_5(ptr %call386, i64 %cast387)
  %call388 = call ptr @axm_sb_finish(ptr %call386)
  call void @axm_print_str(ptr %call388)
  call void @axm_print_str(ptr @axm_str_5)
  %ld389 = load ptr, ptr %a281
  %call390 = call ptr @axm_vec_new(i64 0)
  %call391 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call390, i64 %call391)
  %call392 = call ptr @axm_vec_append(ptr %ld389, ptr %call390)
  %call393 = call ptr @axm_sb_new()
  %cast394 = ptrtoint ptr %call392 to i64
  call void @axm_tf_5(ptr %call393, i64 %cast394)
  %call395 = call ptr @axm_sb_finish(ptr %call393)
  call void @axm_print_str(ptr %call395)
  call void @axm_print_str(ptr @axm_str_5)
  %call396 = call ptr @axm_vec_new(i64 0)
  %call397 = call ptr @axm_vec_new(i64 0)
  %call398 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call397, i64 %call398)
  %call399 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call397, i64 %call399)
  %cast400 = ptrtoint ptr %call397 to i64
  call void @axm_vec_push(ptr %call396, i64 %cast400)
  %call401 = call ptr @axm_vec_new(i64 0)
  %call402 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call401, i64 %call402)
  %cast403 = ptrtoint ptr %call401 to i64
  call void @axm_vec_push(ptr %call396, i64 %cast403)
  %call404 = call ptr @axm_vec_concat(ptr %call396)
  %call405 = call ptr @axm_sb_new()
  %cast406 = ptrtoint ptr %call404 to i64
  call void @axm_tf_5(ptr %call405, i64 %cast406)
  %call407 = call ptr @axm_sb_finish(ptr %call405)
  call void @axm_print_str(ptr %call407)
  call void @axm_print_str(ptr @axm_str_5)
  %call408 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_5)
  %call409 = call ptr @axm_vec_new(i64 0)
  %call410 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call409, i64 %call410)
  %call411 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call409, i64 %call411)
  %call412 = call ptr @axm_vec_flat(ptr %call409, ptr %call408)
  %call413 = call ptr @axm_sb_new()
  %cast414 = ptrtoint ptr %call412 to i64
  call void @axm_tf_5(ptr %call413, i64 %cast414)
  %call415 = call ptr @axm_sb_finish(ptr %call413)
  call void @axm_print_str(ptr %call415)
  call void @axm_print_str(ptr @axm_str_5)
  %call416 = call ptr @axm_vec_new(i64 0)
  %call417 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call416, i64 %call417)
  %call418 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call416, i64 %call418)
  %call419 = call ptr @axm_vec_new(i64 0)
  %cast420 = ptrtoint ptr @axm_str_43 to i64
  call void @axm_vec_push(ptr %call419, i64 %cast420)
  %cast421 = ptrtoint ptr @axm_str_44 to i64
  call void @axm_vec_push(ptr %call419, i64 %cast421)
  %call422 = call ptr @axm_vec_zip(ptr %call416, ptr %call419)
  %call423 = call ptr @axm_sb_new()
  %cast424 = ptrtoint ptr %call422 to i64
  call void @axm_tf_17(ptr %call423, i64 %cast424)
  %call425 = call ptr @axm_sb_finish(ptr %call423)
  call void @axm_print_str(ptr %call425)
  call void @axm_print_str(ptr @axm_str_5)
  %call426 = call ptr @axm_vec_new(i64 0)
  %cast427 = ptrtoint ptr @axm_str_48 to i64
  call void @axm_vec_push(ptr %call426, i64 %cast427)
  %cast428 = ptrtoint ptr @axm_str_49 to i64
  call void @axm_vec_push(ptr %call426, i64 %cast428)
  %call429 = call ptr @axm_vec_enumerate(ptr %call426)
  %call430 = call ptr @axm_sb_new()
  %cast431 = ptrtoint ptr %call429 to i64
  call void @axm_tf_17(ptr %call430, i64 %cast431)
  %call432 = call ptr @axm_sb_finish(ptr %call430)
  call void @axm_print_str(ptr %call432)
  call void @axm_print_str(ptr @axm_str_5)
  %call433 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_6)
  %call434 = call ptr @axm_vec_new(i64 0)
  %call435 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call434, i64 %call435)
  %call436 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call434, i64 %call436)
  %call437 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call434, i64 %call437)
  %call438 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call434, i64 %call438)
  %call439 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call440 = call ptr @axm_vec_group_by(ptr %call434, ptr %call433, ptr %call439)
  %call441 = call ptr @axm_sb_new()
  %cast442 = ptrtoint ptr %call440 to i64
  call void @axm_tf_19(ptr %call441, i64 %cast442)
  %call443 = call ptr @axm_sb_finish(ptr %call441)
  call void @axm_print_str(ptr %call443)
  call void @axm_print_str(ptr @axm_str_5)
  %ld444 = load ptr, ptr %a281
  %call445 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call446 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call447 = call i64 @axm_vec_lower_bound(ptr %ld444, i64 %call445, ptr %call446)
  %call448 = call i64 @axm_int_from_i64(i64 %call447)
  %call449 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call449, i64 %call448)
  %call450 = call ptr @axm_sb_finish(ptr %call449)
  call void @axm_print_str(ptr %call450)
  call void @axm_print_str(ptr @axm_str_5)
  %ld451 = load ptr, ptr %a281
  %call452 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call453 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call454 = call i64 @axm_vec_upper_bound(ptr %ld451, i64 %call452, ptr %call453)
  %call455 = call i64 @axm_int_from_i64(i64 %call454)
  %call456 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call456, i64 %call455)
  %call457 = call ptr @axm_sb_finish(ptr %call456)
  call void @axm_print_str(ptr %call457)
  call void @axm_print_str(ptr @axm_str_5)
  %ld458 = load ptr, ptr %a281
  %call459 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call460 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call461 = call i64 @axm_vec_binary_search(ptr %ld458, i64 %call459, ptr %call460)
  %cmp462 = icmp ne i64 %call461, 0
  %call463 = call ptr @axm_sb_new()
  %cast464 = zext i1 %cmp462 to i64
  call void @axm_tf_2(ptr %call463, i64 %cast464)
  %call465 = call ptr @axm_sb_finish(ptr %call463)
  call void @axm_print_str(ptr %call465)
  call void @axm_print_str(ptr @axm_str_5)
  %call466 = call ptr @axm_vec_new(i64 0)
  %call467 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call466, i64 %call467)
  %call468 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call466, i64 %call468)
  %call469 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call466, i64 %call469)
  %call470 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call471 = call ptr @axm_vec_sorted(ptr %call466, ptr %call470)
  %call472 = call ptr @axm_sb_new()
  %cast473 = ptrtoint ptr %call471 to i64
  call void @axm_tf_5(ptr %call472, i64 %cast473)
  %call474 = call ptr @axm_sb_finish(ptr %call472)
  call void @axm_print_str(ptr %call474)
  call void @axm_print_str(ptr @axm_str_5)
  %call475 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_7)
  %call476 = call ptr @axm_vec_new(i64 0)
  %call477 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call476, i64 %call477)
  %call478 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call476, i64 %call478)
  %call479 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call476, i64 %call479)
  %call480 = call i64 @axm_vec_len(ptr %call476)
  %call481 = call ptr @axm_vec_slice(ptr %call476, i64 0, i64 %call480)
  %call482 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  call void @axm_vec_sort_by_key(ptr %call481, ptr %call475, ptr %call482)
  %call483 = call ptr @axm_sb_new()
  %cast484 = ptrtoint ptr %call481 to i64
  call void @axm_tf_5(ptr %call483, i64 %cast484)
  %call485 = call ptr @axm_sb_finish(ptr %call483)
  call void @axm_print_str(ptr %call485)
  call void @axm_print_str(ptr @axm_str_5)
  %call486 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call487 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call488 = call i64 @axm_int_from_i64(i64 0)
  %call489 = call i64 @axm_int_from_i64(i64 1)
  %call490 = call ptr @axm_range(i64 %call486, i64 %call487, i64 %call489)
  %call491 = call ptr @axm_sb_new()
  %cast492 = ptrtoint ptr %call490 to i64
  call void @axm_tf_5(ptr %call491, i64 %cast492)
  %call493 = call ptr @axm_sb_finish(ptr %call491)
  call void @axm_print_str(ptr %call493)
  call void @axm_print_str(ptr @axm_str_5)
  %call494 = call ptr @axm_vec_new(i64 0)
  store ptr %call494, ptr %a495
  %ld496 = load ptr, ptr %a495
  %call497 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %ld496, i64 %call497)
  %ld498 = load ptr, ptr %a495
  %call499 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call500 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call501 = call i64 @axm_int_to_index(i64 %call499)
  call void @axm_vec_insert(ptr %ld498, i64 %call501, i64 %call500)
  %ld502 = load ptr, ptr %a495
  %call503 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call504 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call505 = call i64 @axm_int_to_index(i64 %call503)
  call void @axm_vec_insert(ptr %ld502, i64 %call505, i64 %call504)
  %ld506 = load ptr, ptr %a495
  %call507 = call ptr @axm_sb_new()
  %cast508 = ptrtoint ptr %ld506 to i64
  call void @axm_tf_5(ptr %call507, i64 %cast508)
  %call509 = call ptr @axm_sb_finish(ptr %call507)
  call void @axm_print_str(ptr %call509)
  call void @axm_print_str(ptr @axm_str_5)
  %ld510 = load ptr, ptr %a495
  %call511 = call ptr @axm_vec_pop_opt(ptr %ld510)
  %call512 = call ptr @axm_sb_new()
  %cast513 = ptrtoint ptr %call511 to i64
  call void @axm_tf_9(ptr %call512, i64 %cast513)
  %call514 = call ptr @axm_sb_finish(ptr %call512)
  call void @axm_print_str(ptr %call514)
  call void @axm_print_str(ptr @axm_str_5)
  %ld515 = load ptr, ptr %a495
  %call516 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call517 = call i64 @axm_int_to_index(i64 %call516)
  call void @axm_vec_erase(ptr %ld515, i64 %call517)
  %ld518 = load ptr, ptr %a495
  %call519 = call ptr @axm_sb_new()
  %cast520 = ptrtoint ptr %ld518 to i64
  call void @axm_tf_5(ptr %call519, i64 %cast520)
  %call521 = call ptr @axm_sb_finish(ptr %call519)
  call void @axm_print_str(ptr %call521)
  call void @axm_print_str(ptr @axm_str_5)
  %ld522 = load ptr, ptr %a495
  call void @axm_vec_reverse(ptr %ld522)
  %ld523 = load ptr, ptr %a495
  %call524 = call ptr @axm_sb_new()
  %cast525 = ptrtoint ptr %ld523 to i64
  call void @axm_tf_5(ptr %call524, i64 %cast525)
  %call526 = call ptr @axm_sb_finish(ptr %call524)
  call void @axm_print_str(ptr %call526)
  call void @axm_print_str(ptr @axm_str_5)
  %ld527 = load ptr, ptr %a495
  call void @axm_vec_clear(ptr %ld527)
  %ld528 = load ptr, ptr %a495
  %call529 = call i64 @axm_vec_len(ptr %ld528)
  %call530 = call i64 @axm_int_from_i64(i64 %call529)
  %call531 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call531, i64 %call530)
  %call532 = call ptr @axm_sb_finish(ptr %call531)
  call void @axm_print_str(ptr %call532)
  call void @axm_print_str(ptr @axm_str_5)
  %call533 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call534 = call ptr @axm_map_new(ptr %call533)
  %call535 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %cast536 = ptrtoint ptr @axm_str_44 to i64
  call void @axm_map_set(ptr %call534, i64 %call535, i64 %cast536)
  %call537 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %cast538 = ptrtoint ptr @axm_str_43 to i64
  call void @axm_map_set(ptr %call534, i64 %call537, i64 %cast538)
  %call539 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %cast540 = ptrtoint ptr @axm_str_50 to i64
  call void @axm_map_set(ptr %call534, i64 %call539, i64 %cast540)
  store ptr %call534, ptr %a541
  %ld542 = load ptr, ptr %a541
  %call543 = call ptr @axm_sb_new()
  %cast544 = ptrtoint ptr %ld542 to i64
  call void @axm_tf_20(ptr %call543, i64 %cast544)
  %call545 = call ptr @axm_sb_finish(ptr %call543)
  call void @axm_print_str(ptr %call545)
  call void @axm_print_str(ptr @axm_str_5)
  %ld546 = load ptr, ptr %a541
  %call547 = call ptr @axm_map_keys(ptr %ld546)
  %call548 = call ptr @axm_sb_new()
  %cast549 = ptrtoint ptr %call547 to i64
  call void @axm_tf_5(ptr %call548, i64 %cast549)
  %call550 = call ptr @axm_sb_finish(ptr %call548)
  call void @axm_print_str(ptr %call550)
  call void @axm_print_str(ptr @axm_str_5)
  %ld551 = load ptr, ptr %a541
  %call552 = call ptr @axm_map_values(ptr %ld551)
  %call553 = call ptr @axm_sb_new()
  %cast554 = ptrtoint ptr %call552 to i64
  call void @axm_tf_22(ptr %call553, i64 %cast554)
  %call555 = call ptr @axm_sb_finish(ptr %call553)
  call void @axm_print_str(ptr %call555)
  call void @axm_print_str(ptr @axm_str_5)
  %ld556 = load ptr, ptr %a541
  %call557 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %cast558 = ptrtoint ptr @axm_str_51 to i64
  call void @axm_map_set(ptr %ld556, i64 %call557, i64 %cast558)
  %ld559 = load ptr, ptr %a541
  %call560 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_map_erase(ptr %ld559, i64 %call560)
  %ld561 = load ptr, ptr %a541
  %call562 = call ptr @axm_sb_new()
  %cast563 = ptrtoint ptr %ld561 to i64
  call void @axm_tf_20(ptr %call562, i64 %cast563)
  %call564 = call ptr @axm_sb_finish(ptr %call562)
  call void @axm_print_str(ptr %call564)
  call void @axm_print_str(ptr @axm_str_5)
  %ld565 = load ptr, ptr %a541
  %call566 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call567 = call i64 @axm_map_contains(ptr %ld565, i64 %call566)
  %cmp568 = icmp ne i64 %call567, 0
  %call569 = call ptr @axm_sb_new()
  %cast570 = zext i1 %cmp568 to i64
  call void @axm_tf_2(ptr %call569, i64 %cast570)
  %call571 = call ptr @axm_sb_finish(ptr %call569)
  call void @axm_print_str(ptr %call571)
  call void @axm_print_str(ptr @axm_str_5)
  %ld572 = load ptr, ptr %a541
  %call573 = call i64 @axm_int_from_str(ptr @axm_str_42)
  %call574 = call ptr @axm_map_get_opt(ptr %ld572, i64 %call573)
  %call575 = call ptr @axm_sb_new()
  %cast576 = ptrtoint ptr %call574 to i64
  call void @axm_tf_23(ptr %call575, i64 %cast576)
  %call577 = call ptr @axm_sb_finish(ptr %call575)
  call void @axm_print_str(ptr %call577)
  call void @axm_print_str(ptr @axm_str_5)
  %call578 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call579 = call ptr @axm_set_new(ptr %call578)
  %call580 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_set_insert(ptr %call579, i64 %call580)
  %call581 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_set_insert(ptr %call579, i64 %call581)
  %call582 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_set_insert(ptr %call579, i64 %call582)
  %call583 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_set_insert(ptr %call579, i64 %call583)
  store ptr %call579, ptr %a584
  %ld585 = load ptr, ptr %a584
  %call586 = call ptr @axm_sb_new()
  %cast587 = ptrtoint ptr %ld585 to i64
  call void @axm_tf_24(ptr %call586, i64 %cast587)
  %call588 = call ptr @axm_sb_finish(ptr %call586)
  call void @axm_print_str(ptr %call588)
  call void @axm_print_str(ptr @axm_str_5)
  %ld589 = load ptr, ptr %a584
  %call590 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_set_erase(ptr %ld589, i64 %call590)
  %ld591 = load ptr, ptr %a584
  %call592 = call ptr @axm_sb_new()
  %cast593 = ptrtoint ptr %ld591 to i64
  call void @axm_tf_24(ptr %call592, i64 %cast593)
  %call594 = call ptr @axm_sb_finish(ptr %call592)
  call void @axm_print_str(ptr %call594)
  call void @axm_print_str(ptr @axm_str_5)
  %call595 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call596 = call ptr @axm_ref_new(i64 %call595)
  store ptr %call596, ptr %a597
  %ld598 = load ptr, ptr %a597
  %call599 = call i64 @axm_int_from_str(ptr @axm_str_11)
  call void @axm_ref_set(ptr %ld598, i64 %call599)
  %ld600 = load ptr, ptr %a597
  %call601 = call i64 @axm_ref_get(ptr %ld600)
  %call602 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call602, i64 %call601)
  %call603 = call ptr @axm_sb_finish(ptr %call602)
  call void @axm_print_str(ptr %call603)
  call void @axm_print_str(ptr @axm_str_5)
  %call604 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call605 = call ptr @axm_tuple_new(i64 3)
  call void @axm_tuple_set(ptr %call605, i64 0, i64 %call604)
  %cast606 = ptrtoint ptr @axm_str_43 to i64
  call void @axm_tuple_set(ptr %call605, i64 1, i64 %cast606)
  %cast607 = zext i1 true to i64
  call void @axm_tuple_set(ptr %call605, i64 2, i64 %cast607)
  store ptr %call605, ptr %a608
  %ld609 = load ptr, ptr %a608
  %call610 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call611 = call i64 @axm_int_to_index(i64 %call610)
  %call612 = call i64 @axm_tuple_get(ptr %ld609, i64 1)
  %cast613 = inttoptr i64 %call612 to ptr
  call void @axm_print_str(ptr %cast613)
  call void @axm_print_str(ptr @axm_str_5)
  %ld614 = load ptr, ptr %a608
  %call615 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call616 = call i64 @axm_tuple_get(ptr %ld614, i64 0)
  %call617 = call ptr @axm_opt_some(i64 %call616)
  %call618 = call ptr @axm_sb_new()
  %cast619 = ptrtoint ptr %call617 to i64
  call void @axm_tf_9(ptr %call618, i64 %cast619)
  %call620 = call ptr @axm_sb_finish(ptr %call618)
  call void @axm_print_str(ptr %call620)
  call void @axm_print_str(ptr @axm_str_5)
  %ld621 = load ptr, ptr %a608
  store ptr %ld621, ptr %a622
  %ld625 = load ptr, ptr %a622
  %call626 = call i64 @axm_tuple_get(ptr %ld625, i64 0)
  %bin627 = and i1 true, true
  %call628 = call i64 @axm_tuple_get(ptr %ld625, i64 1)
  %cast629 = inttoptr i64 %call628 to ptr
  %bin630 = and i1 %bin627, true
  %call631 = call i64 @axm_tuple_get(ptr %ld625, i64 2)
  %cast632 = trunc i64 %call631 to i1
  %bin633 = and i1 %bin630, true
  br i1 %bin633, label %match_case634, label %match_next635
match_case218:
  %call220 = call i64 @axm_opt_get(ptr %ld215)
  %cast221 = bitcast i64 %call220 to double
  store double %cast221, ptr %a222
  %ld223 = load double, ptr %a222
  %bin224 = fmul double %ld223, 10.0
  %call225 = call i64 @axm_f64_to_i64(double %bin224)
  %call226 = call i64 @axm_int_from_i64(i64 %call225)
  store i64 %call226, ptr %a213
  br label %match_end214
match_next219:
  %ld227 = load ptr, ptr %a212
  %call228 = call i64 @axm_opt_is_some(ptr %ld227)
  %cmp229 = icmp eq i64 %call228, 0
  br i1 %cmp229, label %match_case230, label %match_next231
match_case230:
  %call232 = call i64 @axm_int_from_str(ptr @axm_str_14)
  store i64 %call232, ptr %a213
  br label %match_end214
match_next231:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
match_end624:
  %ld647 = load i64, ptr %a623
  %call648 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call648, i64 %ld647)
  %call649 = call ptr @axm_sb_finish(ptr %call648)
  call void @axm_print_str(ptr %call649)
  call void @axm_print_str(ptr @axm_str_5)
  %call650 = call ptr @axm_vec_new(i64 0)
  %call651 = call ptr @axm_vec_new(i64 0)
  %call652 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call651, i64 %call652)
  %call653 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call651, i64 %call653)
  %cast654 = ptrtoint ptr %call651 to i64
  call void @axm_vec_push(ptr %call650, i64 %cast654)
  %call655 = call ptr @axm_vec_new(i64 0)
  %call656 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call655, i64 %call656)
  %call657 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call655, i64 %call657)
  %cast658 = ptrtoint ptr %call655 to i64
  call void @axm_vec_push(ptr %call650, i64 %cast658)
  %call659 = call ptr @axm_vec_new(i64 0)
  %call660 = call ptr @axm_vec_new(i64 0)
  %call661 = call i64 @axm_int_from_str(ptr @axm_str_12)
  call void @axm_vec_push(ptr %call660, i64 %call661)
  %call662 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call660, i64 %call662)
  %cast663 = ptrtoint ptr %call660 to i64
  call void @axm_vec_push(ptr %call659, i64 %cast663)
  %call664 = call ptr @axm_vec_new(i64 0)
  %call665 = call i64 @axm_int_from_str(ptr @axm_str_11)
  call void @axm_vec_push(ptr %call664, i64 %call665)
  %call666 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %call664, i64 %call666)
  %cast667 = ptrtoint ptr %call664 to i64
  call void @axm_vec_push(ptr %call659, i64 %cast667)
  %call668 = call ptr @axm_matmul_i64(ptr %call650, ptr %call659)
  %call669 = call ptr @axm_sb_new()
  %cast670 = ptrtoint ptr %call668 to i64
  call void @axm_tf_25(ptr %call669, i64 %cast670)
  %call671 = call ptr @axm_sb_finish(ptr %call669)
  call void @axm_print_str(ptr %call671)
  call void @axm_print_str(ptr @axm_str_5)
  %call672 = call ptr @axm_vec_new(i64 0)
  %call673 = call ptr @axm_vec_new(i64 0)
  %call674 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call673, i64 %call674)
  %call675 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call673, i64 %call675)
  %call676 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call673, i64 %call676)
  %cast677 = ptrtoint ptr %call673 to i64
  call void @axm_vec_push(ptr %call672, i64 %cast677)
  %call678 = call ptr @axm_vec_new(i64 0)
  %call679 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call678, i64 %call679)
  %call680 = call i64 @axm_int_from_str(ptr @axm_str_12)
  call void @axm_vec_push(ptr %call678, i64 %call680)
  %call681 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call678, i64 %call681)
  %cast682 = ptrtoint ptr %call678 to i64
  call void @axm_vec_push(ptr %call672, i64 %cast682)
  %call683 = call ptr @axm_mat_transpose(ptr %call672)
  %call684 = call ptr @axm_sb_new()
  %cast685 = ptrtoint ptr %call683 to i64
  call void @axm_tf_25(ptr %call684, i64 %cast685)
  %call686 = call ptr @axm_sb_finish(ptr %call684)
  call void @axm_print_str(ptr %call686)
  call void @axm_print_str(ptr @axm_str_5)
  %call687 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %cast688 = bitcast double 0.0 to i64
  %cast689 = bitcast double 1.0 to i64
  %call690 = call i64 @axm_int_to_i64(i64 %call687)
  %call691 = call ptr @axm_mat_identity(i64 %call690, i64 %cast688, i64 %cast689)
  store ptr %call691, ptr %a692
  %ld693 = load ptr, ptr %a692
  %call694 = call ptr @axm_sb_new()
  %cast695 = ptrtoint ptr %ld693 to i64
  call void @axm_tf_26(ptr %call694, i64 %cast695)
  %call696 = call ptr @axm_sb_finish(ptr %call694)
  call void @axm_print_str(ptr %call696)
  call void @axm_print_str(ptr @axm_str_5)
  %call697 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call698 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call699 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call700 = call i64 @axm_int_to_i64(i64 %call697)
  %call701 = call i64 @axm_int_to_i64(i64 %call698)
  %call702 = call ptr @axm_mat_new(i64 %call700, i64 %call701, i64 %call699)
  %call703 = call ptr @axm_sb_new()
  %cast704 = ptrtoint ptr %call702 to i64
  call void @axm_tf_25(ptr %call703, i64 %cast704)
  %call705 = call ptr @axm_sb_finish(ptr %call703)
  call void @axm_print_str(ptr %call705)
  call void @axm_print_str(ptr @axm_str_5)
  %call706 = call i64 @axm_int_from_str(ptr @axm_str_52)
  %call707 = call i64 @axm_int_to_index(i64 %call706)
  %call708 = call ptr @axm_rng_new(i64 %call707)
  store ptr %call708, ptr %a709
  %ld710 = load ptr, ptr %a709
  %call711 = call i64 @axm_rng_next_int(ptr %ld710)
  %call712 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call712, i64 %call711)
  %call713 = call ptr @axm_sb_finish(ptr %call712)
  call void @axm_print_str(ptr %call713)
  call void @axm_print_str(ptr @axm_str_5)
  %ld714 = load ptr, ptr %a709
  %call715 = call double @axm_rng_next_f64(ptr %ld714)
  %call716 = call ptr @axm_sb_new()
  %cast717 = bitcast double %call715 to i64
  call void @axm_tf_6(ptr %call716, i64 %cast717)
  %call718 = call ptr @axm_sb_finish(ptr %call716)
  call void @axm_print_str(ptr %call718)
  call void @axm_print_str(ptr @axm_str_5)
  %call719 = call ptr @axm_vec_new(i64 0)
  %call720 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call719, i64 %call720)
  %call721 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call719, i64 %call721)
  %call722 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call719, i64 %call722)
  %call723 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call719, i64 %call723)
  store ptr %call719, ptr %a724
  %ld725 = load ptr, ptr %a709
  %ld726 = load ptr, ptr %a724
  call void @axm_rng_shuffle(ptr %ld725, ptr %ld726)
  %ld727 = load ptr, ptr %a724
  %call728 = call ptr @axm_sb_new()
  %cast729 = ptrtoint ptr %ld727 to i64
  call void @axm_tf_5(ptr %call728, i64 %cast729)
  %call730 = call ptr @axm_sb_finish(ptr %call728)
  call void @axm_print_str(ptr %call730)
  call void @axm_print_str(ptr @axm_str_5)
  %call731 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call732 = call i64 @axm_int_to_i64(i64 %call731)
  %call733 = call ptr @axm_dsu_new(i64 %call732)
  store ptr %call733, ptr %a734
  %ld735 = load ptr, ptr %a734
  %call736 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call737 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call738 = call i64 @axm_int_to_i64(i64 %call736)
  %call739 = call i64 @axm_int_to_i64(i64 %call737)
  %call740 = call i64 @axm_dsu_union(ptr %ld735, i64 %call738, i64 %call739)
  %cmp741 = icmp ne i64 %call740, 0
  %call742 = call ptr @axm_sb_new()
  %cast743 = zext i1 %cmp741 to i64
  call void @axm_tf_2(ptr %call742, i64 %cast743)
  %call744 = call ptr @axm_sb_finish(ptr %call742)
  call void @axm_print_str(ptr %call744)
  call void @axm_print_str(ptr @axm_str_5)
  %ld745 = load ptr, ptr %a734
  %call746 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call747 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call748 = call i64 @axm_int_to_i64(i64 %call746)
  %call749 = call i64 @axm_int_to_i64(i64 %call747)
  %call750 = call i64 @axm_dsu_union(ptr %ld745, i64 %call748, i64 %call749)
  %cmp751 = icmp ne i64 %call750, 0
  %call752 = call ptr @axm_sb_new()
  %cast753 = zext i1 %cmp751 to i64
  call void @axm_tf_2(ptr %call752, i64 %cast753)
  %call754 = call ptr @axm_sb_finish(ptr %call752)
  call void @axm_print_str(ptr %call754)
  call void @axm_print_str(ptr @axm_str_5)
  %ld755 = load ptr, ptr %a734
  %call756 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call757 = call i64 @axm_int_to_i64(i64 %call756)
  %call758 = call i64 @axm_dsu_find(ptr %ld755, i64 %call757)
  %call759 = call i64 @axm_int_from_i64(i64 %call758)
  %call760 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call760, i64 %call759)
  %call761 = call ptr @axm_sb_finish(ptr %call760)
  call void @axm_print_str(ptr %call761)
  call void @axm_print_str(ptr @axm_str_5)
  %call762 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call763 = call ptr @axm_heap_new(ptr %call762)
  store ptr %call763, ptr %a764
  %ld765 = load ptr, ptr %a764
  %call766 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_heap_push(ptr %ld765, i64 %call766)
  %ld767 = load ptr, ptr %a764
  %call768 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_heap_push(ptr %ld767, i64 %call768)
  %ld769 = load ptr, ptr %a764
  %call770 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_heap_push(ptr %ld769, i64 %call770)
  %ld771 = load ptr, ptr %a764
  %call772 = call i64 @axm_heap_peek(ptr %ld771)
  %call773 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call773, i64 %call772)
  %call774 = call ptr @axm_sb_finish(ptr %call773)
  call void @axm_print_str(ptr %call774)
  call void @axm_print_str(ptr @axm_str_5)
  %ld775 = load ptr, ptr %a764
  %call776 = call i64 @axm_heap_pop(ptr %ld775)
  %call777 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call777, i64 %call776)
  %call778 = call ptr @axm_sb_finish(ptr %call777)
  call void @axm_print_str(ptr %call778)
  call void @axm_print_str(ptr @axm_str_5)
  %ld779 = load ptr, ptr %a764
  %call780 = call i64 @axm_heap_len(ptr %ld779)
  %call781 = call i64 @axm_int_from_i64(i64 %call780)
  %call782 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call782, i64 %call781)
  %call783 = call ptr @axm_sb_finish(ptr %call782)
  call void @axm_print_str(ptr %call783)
  call void @axm_print_str(ptr @axm_str_5)
  %call784 = call ptr @axm_deque_new()
  store ptr %call784, ptr %a785
  %ld786 = load ptr, ptr %a785
  %call787 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_deque_push_back(ptr %ld786, i64 %call787)
  %ld788 = load ptr, ptr %a785
  %call789 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_deque_push_front(ptr %ld788, i64 %call789)
  %ld790 = load ptr, ptr %a785
  %call791 = call ptr @axm_deque_pop_front(ptr %ld790)
  store ptr %call791, ptr %a792
  %ld795 = load ptr, ptr %a792
  %call796 = call i64 @axm_opt_is_some(ptr %ld795)
  %cmp797 = icmp ne i64 %call796, 0
  br i1 %cmp797, label %match_case798, label %match_next799
match_case634:
  %call636 = call i64 @axm_tuple_get(ptr %ld625, i64 0)
  store i64 %call636, ptr %a637
  %call638 = call i64 @axm_tuple_get(ptr %ld625, i64 1)
  %cast639 = inttoptr i64 %call638 to ptr
  store ptr %cast639, ptr %a640
  %call641 = call i64 @axm_tuple_get(ptr %ld625, i64 2)
  %cast642 = trunc i64 %call641 to i1
  store i1 %cast642, ptr %a643
  %ld644 = load i64, ptr %a637
  %call645 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call646 = call i64 @axm_int_add(i64 %ld644, i64 %call645)
  store i64 %call646, ptr %a623
  br label %match_end624
match_next635:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
match_end794:
  %ld809 = load i64, ptr %a793
  %call810 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call810, i64 %ld809)
  %call811 = call ptr @axm_sb_finish(ptr %call810)
  call void @axm_print_str(ptr %call811)
  call void @axm_print_str(ptr @axm_str_5)
  %ld812 = load ptr, ptr %a785
  %call813 = call i64 @axm_deque_len(ptr %ld812)
  %call814 = call i64 @axm_int_from_i64(i64 %call813)
  %call815 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call815, i64 %call814)
  %call816 = call ptr @axm_sb_finish(ptr %call815)
  call void @axm_print_str(ptr %call816)
  call void @axm_print_str(ptr @axm_str_5)
  %call817 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call818 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_8)
  %call819 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call820 = call i64 @axm_int_to_i64(i64 %call817)
  %call821 = call ptr @axm_segtree_new(i64 %call820, ptr %call818, i64 %call819)
  store ptr %call821, ptr %a822
  %ld823 = load ptr, ptr %a822
  %call824 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call825 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call826 = call i64 @axm_int_to_i64(i64 %call824)
  call void @axm_segtree_set(ptr %ld823, i64 %call826, i64 %call825)
  %ld827 = load ptr, ptr %a822
  %call828 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call829 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call830 = call i64 @axm_int_to_i64(i64 %call828)
  call void @axm_segtree_set(ptr %ld827, i64 %call830, i64 %call829)
  %ld831 = load ptr, ptr %a822
  %call832 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call833 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call834 = call i64 @axm_int_to_i64(i64 %call832)
  call void @axm_segtree_set(ptr %ld831, i64 %call834, i64 %call833)
  %ld835 = load ptr, ptr %a822
  %call836 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call837 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call838 = call i64 @axm_int_to_i64(i64 %call836)
  %call839 = call i64 @axm_int_to_i64(i64 %call837)
  %call840 = call i64 @axm_segtree_fold(ptr %ld835, i64 %call838, i64 %call839)
  %call841 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call841, i64 %call840)
  %call842 = call ptr @axm_sb_finish(ptr %call841)
  call void @axm_print_str(ptr %call842)
  call void @axm_print_str(ptr @axm_str_5)
  %call843 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call844 = call i64 @axm_int_to_i64(i64 %call843)
  %call845 = call ptr @axm_fenwick_new(i64 %call844)
  store ptr %call845, ptr %a846
  %ld847 = load ptr, ptr %a846
  %call848 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call849 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call850 = call i64 @axm_int_to_i64(i64 %call848)
  call void @axm_bit_add_i64(ptr %ld847, i64 %call850, i64 %call849)
  %ld851 = load ptr, ptr %a846
  %call852 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call853 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call854 = call i64 @axm_int_to_i64(i64 %call852)
  call void @axm_bit_add_i64(ptr %ld851, i64 %call854, i64 %call853)
  %ld855 = load ptr, ptr %a846
  %call856 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call857 = call i64 @axm_int_to_i64(i64 %call856)
  %call858 = call i64 @axm_bit_sum_i64(ptr %ld855, i64 %call857)
  %call859 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call859, i64 %call858)
  %call860 = call ptr @axm_sb_finish(ptr %call859)
  call void @axm_print_str(ptr %call860)
  call void @axm_print_str(ptr @axm_str_5)
  %call861 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call862 = call i64 @axm_int_to_i64(i64 %call861)
  %call863 = call ptr @axm_graph_new(i64 %call862)
  store ptr %call863, ptr %a864
  %ld865 = load ptr, ptr %a864
  %call866 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call867 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call868 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call869 = call i64 @axm_int_to_i64(i64 %call866)
  %call870 = call i64 @axm_int_to_i64(i64 %call867)
  %call871 = call i64 @axm_int_to_i64(i64 %call868)
  call void @axm_graph_set_edge(ptr %ld865, i64 %call869, i64 %call870, i64 %call871)
  %ld872 = load ptr, ptr %a864
  %call873 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call874 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call875 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call876 = call i64 @axm_int_to_i64(i64 %call873)
  %call877 = call i64 @axm_int_to_i64(i64 %call874)
  %call878 = call i64 @axm_int_to_i64(i64 %call875)
  call void @axm_graph_set_edge(ptr %ld872, i64 %call876, i64 %call877, i64 %call878)
  %ld879 = load ptr, ptr %a864
  %call880 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call881 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call882 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call883 = call i64 @axm_int_to_i64(i64 %call880)
  %call884 = call i64 @axm_int_to_i64(i64 %call881)
  %call885 = call i64 @axm_int_to_i64(i64 %call882)
  call void @axm_graph_set_edge(ptr %ld879, i64 %call883, i64 %call884, i64 %call885)
  %ld886 = load ptr, ptr %a864
  %call887 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call888 = call i64 @axm_int_to_i64(i64 %call887)
  %call889 = call ptr @axm_bfs(ptr %ld886, i64 %call888)
  %call890 = call ptr @axm_sb_new()
  %cast891 = ptrtoint ptr %call889 to i64
  call void @axm_tf_5(ptr %call890, i64 %cast891)
  %call892 = call ptr @axm_sb_finish(ptr %call890)
  call void @axm_print_str(ptr %call892)
  call void @axm_print_str(ptr @axm_str_5)
  %ld893 = load ptr, ptr %a864
  %call894 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call895 = call i64 @axm_int_to_i64(i64 %call894)
  %call896 = call ptr @axm_dfs(ptr %ld893, i64 %call895)
  %call897 = call ptr @axm_sb_new()
  %cast898 = ptrtoint ptr %call896 to i64
  call void @axm_tf_5(ptr %call897, i64 %cast898)
  %call899 = call ptr @axm_sb_finish(ptr %call897)
  call void @axm_print_str(ptr %call899)
  call void @axm_print_str(ptr @axm_str_5)
  %ld900 = load ptr, ptr %a864
  %call901 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call902 = call i64 @axm_int_to_i64(i64 %call901)
  %call903 = call ptr @axm_dijkstra(ptr %ld900, i64 %call902)
  %call904 = call ptr @axm_sb_new()
  %cast905 = ptrtoint ptr %call903 to i64
  call void @axm_tf_28(ptr %call904, i64 %cast905)
  %call906 = call ptr @axm_sb_finish(ptr %call904)
  call void @axm_print_str(ptr %call906)
  call void @axm_print_str(ptr @axm_str_5)
  %ld907 = load ptr, ptr %a864
  %call908 = call ptr @axm_topo_sort(ptr %ld907)
  %call909 = call ptr @axm_sb_new()
  %cast910 = ptrtoint ptr %call908 to i64
  call void @axm_tf_29(ptr %call909, i64 %cast910)
  %call911 = call ptr @axm_sb_finish(ptr %call909)
  call void @axm_print_str(ptr %call911)
  call void @axm_print_str(ptr @axm_str_5)
  %ld912 = load ptr, ptr %a864
  %call913 = call ptr @axm_scc(ptr %ld912)
  %call914 = call ptr @axm_sb_new()
  %cast915 = ptrtoint ptr %call913 to i64
  call void @axm_tf_25(ptr %call914, i64 %cast915)
  %call916 = call ptr @axm_sb_finish(ptr %call914)
  call void @axm_print_str(ptr %call916)
  call void @axm_print_str(ptr @axm_str_5)
  ret i32 0
match_case798:
  %call800 = call i64 @axm_opt_get(ptr %ld795)
  store i64 %call800, ptr %a801
  %ld802 = load i64, ptr %a801
  store i64 %ld802, ptr %a793
  br label %match_end794
match_next799:
  %ld803 = load ptr, ptr %a792
  %call804 = call i64 @axm_opt_is_some(ptr %ld803)
  %cmp805 = icmp eq i64 %call804, 0
  br i1 %cmp805, label %match_case806, label %match_next807
match_case806:
  %call808 = call i64 @axm_int_from_str(ptr @axm_str_31)
  store i64 %call808, ptr %a793
  br label %match_end794
match_next807:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
}


declare i64 @axm_int_from_str(ptr)

declare i64 @axm_int_gcd(i64, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare void @axm_print_str(ptr)

declare i64 @axm_int_lcm(i64, i64)

declare i64 @axm_int_to_i64(i64)

declare i64 @axm_isqrt(i64)

declare i64 @axm_powmod(i64, i64, i64)

declare ptr @axm_invmod_opt(i64, i64)

declare i64 @axm_opt_is_some(ptr)

declare i64 @axm_opt_get(ptr)

declare void @axm_trap(ptr)

declare i64 @axm_is_prime(i64)

define internal void @axm_tf_2(ptr %sb, i64 %w) {
entry:
  %cmp1 = icmp ne i64 %w, 0
  %sel2 = select i1 %cmp1, ptr @axm_str_1, ptr @axm_str_2
  call void @axm_sb_add_str(ptr %sb, ptr %sel2)
  ret void
}


declare void @axm_sb_add_str(ptr, ptr)

define internal i64 @axm_tc_3(ptr %clos, i64 %a, i64 %b) {
entry:
  %call1 = call i32 @axm_int_cmp(i64 %a, i64 %b)
  %cast2 = zext i32 %call1 to i64
  ret i64 %cast2
}


declare i32 @axm_int_cmp(i64, i64)

declare ptr @axm_closure_new(i64, ptr)

declare ptr @axm_factorize(i64, ptr)

define internal void @axm_tf_4(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_map(ptr %sb, ptr %cast1, ptr @axm_tf_1, ptr @axm_tf_1)
  ret void
}


declare void @axm_fmt_map(ptr, ptr, ptr, ptr)

declare ptr @axm_sieve(i64)

define internal void @axm_tf_5(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_1)
  ret void
}


declare void @axm_fmt_vec(ptr, ptr, ptr)

declare i64 @axm_ncr(i64, i64)

declare i64 @axm_npr(i64, i64)

declare i64 @axm_catalan(i64)

declare i64 @axm_fib(i64)

declare double @axm_floor_f64(double)

define internal void @axm_tf_6(ptr %sb, i64 %w) {
entry:
  %cast1 = bitcast i64 %w to double
  %call2 = call ptr @axm_str_f64(double %cast1)
  call void @axm_sb_add_str(ptr %sb, ptr %call2)
  ret void
}


declare ptr @axm_str_f64(double)

declare double @axm_ceil_f64(double)

declare double @axm_round_f64(double)

declare double @axm_trunc_f64(double)

declare i64 @axm_nan(double)

define internal void @axm_tf_7(ptr %sb, i64 %w) {
entry:
  %cast1 = trunc i64 %w to i32
  %call2 = call ptr @axm_str_ordering(i32 %cast1)
  call void @axm_sb_add_str(ptr %sb, ptr %call2)
  ret void
}


declare ptr @axm_str_ordering(i32)

declare i32 @axm_total_cmp(double, double)

declare i64 @axm_int_pow(i64, i64)

declare double @axm_pow_f64(double, i64)

declare i64 @axm_int_to_fixed(i64, i64, i64)

define internal void @axm_tf_8(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_i64(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_i64(ptr, i64)

declare i64 @axm_int_add(i64, i64)

declare void @axm_assert(i64, ptr)

declare i64 @axm_int_eq(i64, i64)

declare void @axm_assert_close(double, double, double)

declare ptr @axm_vec_new(i64)

declare void @axm_vec_push(ptr, i64)

declare ptr @axm_fmt(ptr, ptr)

declare ptr @axm_str_split(ptr, ptr)

declare ptr @axm_str_join(ptr, ptr)

declare ptr @axm_str_trim(ptr)

declare ptr @axm_parse_int_opt(ptr)

define internal void @axm_tf_9(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_opt(ptr %sb, ptr %cast1, ptr @axm_tf_1)
  ret void
}


declare void @axm_fmt_opt(ptr, ptr, ptr)

declare ptr @axm_parse_f64_opt(ptr)

declare i64 @axm_f64_to_i64(double)

declare i64 @axm_ord(i32)

declare i64 @axm_int_to_index(i64)

declare i32 @axm_chr(i64)

define internal void @axm_tf_10(ptr %sb, i64 %w) {
entry:
  %cast1 = trunc i64 %w to i32
  call void @axm_sb_add_char(ptr %sb, i32 %cast1)
  ret void
}


declare void @axm_sb_add_char(ptr, i32)

declare ptr @axm_str_chars(ptr)

define internal void @axm_tf_11(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_10)
  ret void
}


declare i64 @axm_str_starts_with(ptr, ptr)

declare i64 @axm_str_ends_with(ptr, ptr)

declare ptr @axm_str_find_opt(ptr, ptr)

declare ptr @axm_str_get_opt(ptr, i64)

define internal void @axm_tf_12(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_opt(ptr %sb, ptr %cast1, ptr @axm_tf_10)
  ret void
}


declare ptr @axm_str_slice(ptr, i64, i64)

declare ptr @axm_str_concat(ptr, ptr)

declare i64 @axm_vec_len(ptr)

define internal i64 @axm_thunk_op___13(ptr %env, i64 %w0, i64 %w1) {
entry:
  %call1 = call i64 @axm_int_add(i64 %w0, i64 %w1)
  ret i64 %call1
}


declare i64 @axm_vec_fold(ptr, i64, ptr)

define internal i64 @axm_thunk_op___14(ptr %env, i64 %w0, i64 %w1) {
entry:
  %call1 = call i64 @axm_int_mul(i64 %w0, i64 %w1)
  ret i64 %call1
}


declare i64 @axm_int_mul(i64, i64)

declare ptr @axm_vec_accumulate(ptr, i64, ptr)

define internal i64 @axm_fn_lambda_1(ptr %env, i64 %w0) {
entry:
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call4 = call i64 @axm_int_mul(i64 %ld2, i64 %call3)
  ret i64 %call4
}


declare ptr @axm_vec_map(ptr, ptr)

define internal i64 @axm_fn_lambda_2(ptr %env, i64 %w0) {
entry:
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call4 = call i32 @axm_int_cmp(i64 %ld2, i64 %call3)
  %cmp5 = icmp eq i32 %call4, 2
  %cast6 = zext i1 %cmp5 to i64
  ret i64 %cast6
}


declare ptr @axm_vec_filter(ptr, ptr)

define internal i64 @axm_thunk_op___15(ptr %env, i64 %w0, i64 %w1) {
entry:
  %call1 = call i64 @axm_int_sub(i64 %w0, i64 %w1)
  ret i64 %call1
}


declare i64 @axm_int_sub(i64, i64)

declare i64 @axm_vec_fold_right(ptr, i64, ptr)

define internal i64 @axm_fn_lambda_3(ptr %env, i64 %w0) {
entry:
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_is_even(i64 %ld2)
  %cmp4 = icmp ne i64 %call3, 0
  %bin5 = xor i1 %cmp4, true
  %cast6 = zext i1 %bin5 to i64
  ret i64 %cast6
}


declare i64 @axm_int_is_even(i64)

declare i64 @axm_vec_count(ptr, ptr)

define internal i64 @axm_fn_lambda_4(ptr %env, i64 %w0) {
entry:
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call4 = call i32 @axm_int_cmp(i64 %ld2, i64 %call3)
  %cmp5 = icmp eq i32 %call4, 2
  %cast6 = zext i1 %cmp5 to i64
  ret i64 %cast6
}


declare ptr @axm_vec_find_opt(ptr, ptr)

define internal i64 @axm_te_16(ptr %clos, i64 %a, i64 %b) {
entry:
  %call1 = call i64 @axm_int_eq(i64 %a, i64 %b)
  %cmp2 = icmp ne i64 %call1, 0
  %cast3 = zext i1 %cmp2 to i64
  ret i64 %cast3
}


declare ptr @axm_vec_index_of_opt(ptr, i64, ptr)

declare i64 @axm_vec_contains(ptr, i64, ptr)

declare ptr @axm_vec_min_opt(ptr, ptr)

declare ptr @axm_vec_max_opt(ptr, ptr)

declare ptr @axm_vec_unique(ptr, ptr)

declare ptr @axm_vec_slice(ptr, i64, i64)

declare ptr @axm_vec_append(ptr, ptr)

declare ptr @axm_vec_concat(ptr)

define internal i64 @axm_fn_lambda_5(ptr %env, i64 %w0) {
entry:
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  %ld3 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call2, i64 %ld3)
  %ld4 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call2, i64 %ld4)
  %cast5 = ptrtoint ptr %call2 to i64
  ret i64 %cast5
}


declare ptr @axm_vec_flat(ptr, ptr)

declare ptr @axm_vec_zip(ptr, ptr)

define internal void @axm_tf_17(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_18)
  ret void
}


define internal void @axm_tf_18(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_sb_add_str(ptr %sb, ptr @axm_str_45)
  %call2 = call i64 @axm_tuple_get(ptr %cast1, i64 0)
  call void @axm_sb_add_int(ptr %sb, i64 %call2)
  call void @axm_sb_add_str(ptr %sb, ptr @axm_str_46)
  %call3 = call i64 @axm_tuple_get(ptr %cast1, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  call void @axm_sb_add_str(ptr %sb, ptr %cast4)
  call void @axm_sb_add_str(ptr %sb, ptr @axm_str_47)
  ret void
}


declare i64 @axm_tuple_get(ptr, i64)

declare ptr @axm_vec_enumerate(ptr)

define internal i64 @axm_fn_lambda_6(ptr %env, i64 %w0) {
entry:
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call4 = call i64 @axm_int_mod(i64 %ld2, i64 %call3)
  ret i64 %call4
}


declare i64 @axm_int_mod(i64, i64)

declare ptr @axm_vec_group_by(ptr, ptr, ptr)

define internal void @axm_tf_19(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_map(ptr %sb, ptr %cast1, ptr @axm_tf_1, ptr @axm_tf_5)
  ret void
}


declare i64 @axm_vec_lower_bound(ptr, i64, ptr)

declare i64 @axm_vec_upper_bound(ptr, i64, ptr)

declare i64 @axm_vec_binary_search(ptr, i64, ptr)

declare ptr @axm_vec_sorted(ptr, ptr)

define internal i64 @axm_fn_lambda_7(ptr %env, i64 %w0) {
entry:
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %ld3 = load i64, ptr %a1
  %call4 = call i64 @axm_int_sub(i64 %call2, i64 %ld3)
  ret i64 %call4
}


declare void @axm_vec_sort_by_key(ptr, ptr, ptr)

declare ptr @axm_range(i64, i64, i64)

declare void @axm_vec_insert(ptr, i64, i64)

declare ptr @axm_vec_pop_opt(ptr)

declare void @axm_vec_erase(ptr, i64)

declare void @axm_vec_reverse(ptr)

declare void @axm_vec_clear(ptr)

declare ptr @axm_map_new(ptr)

declare void @axm_map_set(ptr, i64, i64)

define internal void @axm_tf_20(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_map(ptr %sb, ptr %cast1, ptr @axm_tf_1, ptr @axm_tf_21)
  ret void
}


define internal void @axm_tf_21(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_sb_add_str(ptr %sb, ptr %cast1)
  ret void
}


declare ptr @axm_map_keys(ptr)

declare ptr @axm_map_values(ptr)

define internal void @axm_tf_22(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_21)
  ret void
}


declare void @axm_map_erase(ptr, i64)

declare i64 @axm_map_contains(ptr, i64)

declare ptr @axm_map_get_opt(ptr, i64)

define internal void @axm_tf_23(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_opt(ptr %sb, ptr %cast1, ptr @axm_tf_21)
  ret void
}


declare ptr @axm_set_new(ptr)

declare void @axm_set_insert(ptr, i64)

define internal void @axm_tf_24(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_set(ptr %sb, ptr %cast1, ptr @axm_tf_1)
  ret void
}


declare void @axm_fmt_set(ptr, ptr, ptr)

declare void @axm_set_erase(ptr, i64)

declare ptr @axm_ref_new(i64)

declare void @axm_ref_set(ptr, i64)

declare i64 @axm_ref_get(ptr)

declare ptr @axm_tuple_new(i64)

declare void @axm_tuple_set(ptr, i64, i64)

declare ptr @axm_opt_some(i64)

declare ptr @axm_matmul_i64(ptr, ptr)

define internal void @axm_tf_25(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_5)
  ret void
}


declare ptr @axm_mat_transpose(ptr)

declare ptr @axm_mat_identity(i64, i64, i64)

define internal void @axm_tf_26(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_27)
  ret void
}


define internal void @axm_tf_27(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_6)
  ret void
}


declare ptr @axm_mat_new(i64, i64, i64)

declare ptr @axm_rng_new(i64)

declare i64 @axm_rng_next_int(ptr)

declare double @axm_rng_next_f64(ptr)

declare void @axm_rng_shuffle(ptr, ptr)

declare ptr @axm_dsu_new(i64)

declare i64 @axm_dsu_union(ptr, i64, i64)

declare i64 @axm_dsu_find(ptr, i64)

declare ptr @axm_heap_new(ptr)

declare void @axm_heap_push(ptr, i64)

declare i64 @axm_heap_peek(ptr)

declare i64 @axm_heap_pop(ptr)

declare i64 @axm_heap_len(ptr)

declare ptr @axm_deque_new()

declare void @axm_deque_push_back(ptr, i64)

declare void @axm_deque_push_front(ptr, i64)

declare ptr @axm_deque_pop_front(ptr)

declare i64 @axm_deque_len(ptr)

define internal i64 @axm_fn_lambda_8(ptr %env, i64 %w0, i64 %w1) {
entry:
  %a2 = alloca i64
  %a1 = alloca i64
  store i64 %w0, ptr %a1
  store i64 %w1, ptr %a2
  %ld3 = load i64, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_int_add(i64 %ld3, i64 %ld4)
  ret i64 %call5
}


declare ptr @axm_segtree_new(i64, ptr, i64)

declare void @axm_segtree_set(ptr, i64, i64)

declare i64 @axm_segtree_fold(ptr, i64, i64)

declare ptr @axm_fenwick_new(i64)

declare void @axm_bit_add_i64(ptr, i64, i64)

declare i64 @axm_bit_sum_i64(ptr, i64)

declare ptr @axm_graph_new(i64)

declare void @axm_graph_set_edge(ptr, i64, i64, i64)

declare ptr @axm_bfs(ptr, i64)

declare ptr @axm_dfs(ptr, i64)

declare ptr @axm_dijkstra(ptr, i64)

define internal void @axm_tf_28(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_vec(ptr %sb, ptr %cast1, ptr @axm_tf_9)
  ret void
}


declare ptr @axm_topo_sort(ptr)

define internal void @axm_tf_29(ptr %sb, i64 %w) {
entry:
  %cast1 = inttoptr i64 %w to ptr
  call void @axm_fmt_opt(ptr %sb, ptr %cast1, ptr @axm_tf_5)
  ret void
}


declare ptr @axm_scc(ptr)
