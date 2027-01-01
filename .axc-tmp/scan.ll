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
  %a865 = alloca ptr
  %a847 = alloca ptr
  %a823 = alloca ptr
  %a802 = alloca i64
  %a794 = alloca i64
  %a793 = alloca ptr
  %a786 = alloca ptr
  %a765 = alloca ptr
  %a735 = alloca ptr
  %a725 = alloca ptr
  %a710 = alloca ptr
  %a693 = alloca ptr
  %a644 = alloca i1
  %a641 = alloca ptr
  %a638 = alloca i64
  %a624 = alloca i64
  %a623 = alloca ptr
  %a609 = alloca ptr
  %a598 = alloca ptr
  %a585 = alloca ptr
  %a542 = alloca ptr
  %a496 = alloca ptr
  %a282 = alloca ptr
  %a223 = alloca double
  %a214 = alloca i64
  %a213 = alloca ptr
  %a197 = alloca i64
  %a189 = alloca i64
  %a188 = alloca ptr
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
  %call148 = call i64 @axm_int_to_i64(i64 %call147)
  %call149 = call double @axm_pow_f64(double 2.0, i64 %call148)
  %call150 = call ptr @axm_sb_new()
  %cast151 = bitcast double %call149 to i64
  call void @axm_tf_6(ptr %call150, i64 %cast151)
  %call152 = call ptr @axm_sb_finish(ptr %call150)
  call void @axm_print_str(ptr %call152)
  call void @axm_print_str(ptr @axm_str_5)
  %call153 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call154 = call i64 @axm_int_to_fixed(i64 %call153, i64 32, i64 0)
  %cast155 = trunc i64 %call154 to i32
  %call156 = call ptr @axm_sb_new()
  %cast157 = sext i32 %cast155 to i64
  call void @axm_tf_8(ptr %call156, i64 %cast157)
  %call158 = call ptr @axm_sb_finish(ptr %call156)
  call void @axm_print_str(ptr %call158)
  call void @axm_print_str(ptr @axm_str_5)
  %call159 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call160 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call161 = call i64 @axm_int_add(i64 %call159, i64 %call160)
  %call162 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call162, i64 %call161)
  %call163 = call ptr @axm_sb_finish(ptr %call162)
  call void @axm_print_str(ptr %call163)
  call void @axm_print_str(ptr @axm_str_5)
  %cast164 = zext i1 true to i64
  call void @axm_assert(i64 %cast164, ptr @axm_str_24)
  %call165 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call166 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call167 = call i64 @axm_int_eq(i64 %call165, i64 %call166)
  %cmp168 = icmp ne i64 %call167, 0
  %cast169 = zext i1 %cmp168 to i64
  call void @axm_assert(i64 %cast169, ptr @axm_str_25)
  call void @axm_assert_close(double 1.0, double 1.001, double 0.01)
  %call170 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call171 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call172 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call173 = call ptr @axm_vec_new(i64 0)
  %call174 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call174, i64 %call170)
  %call175 = call ptr @axm_sb_finish(ptr %call174)
  %cast176 = ptrtoint ptr %call175 to i64
  call void @axm_vec_push(ptr %call173, i64 %cast176)
  %call177 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call177, i64 %call171)
  %call178 = call ptr @axm_sb_finish(ptr %call177)
  %cast179 = ptrtoint ptr %call178 to i64
  call void @axm_vec_push(ptr %call173, i64 %cast179)
  %call180 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call180, i64 %call172)
  %call181 = call ptr @axm_sb_finish(ptr %call180)
  %cast182 = ptrtoint ptr %call181 to i64
  call void @axm_vec_push(ptr %call173, i64 %cast182)
  %call183 = call ptr @axm_fmt(ptr @axm_str_26, ptr %call173)
  call void @axm_print_str(ptr %call183)
  call void @axm_print_str(ptr @axm_str_5)
  %call184 = call ptr @axm_str_split(ptr @axm_str_28, ptr @axm_str_27)
  %call185 = call ptr @axm_str_join(ptr @axm_str_27, ptr %call184)
  call void @axm_print_str(ptr %call185)
  call void @axm_print_str(ptr @axm_str_5)
  %call186 = call ptr @axm_str_trim(ptr @axm_str_29)
  call void @axm_print_str(ptr %call186)
  call void @axm_print_str(ptr @axm_str_5)
  %call187 = call ptr @axm_parse_int_opt(ptr @axm_str_30)
  store ptr %call187, ptr %a188
  %ld191 = load ptr, ptr %a188
  %call192 = call i64 @axm_opt_is_some(ptr %ld191)
  %cmp193 = icmp ne i64 %call192, 0
  br i1 %cmp193, label %match_case194, label %match_next195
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
match_end190:
  %ld205 = load i64, ptr %a189
  %call206 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call206, i64 %ld205)
  %call207 = call ptr @axm_sb_finish(ptr %call206)
  call void @axm_print_str(ptr %call207)
  call void @axm_print_str(ptr @axm_str_5)
  %call208 = call ptr @axm_parse_int_opt(ptr @axm_str_32)
  %call209 = call ptr @axm_sb_new()
  %cast210 = ptrtoint ptr %call208 to i64
  call void @axm_tf_9(ptr %call209, i64 %cast210)
  %call211 = call ptr @axm_sb_finish(ptr %call209)
  call void @axm_print_str(ptr %call211)
  call void @axm_print_str(ptr @axm_str_5)
  %call212 = call ptr @axm_parse_f64_opt(ptr @axm_str_33)
  store ptr %call212, ptr %a213
  %ld216 = load ptr, ptr %a213
  %call217 = call i64 @axm_opt_is_some(ptr %ld216)
  %cmp218 = icmp ne i64 %call217, 0
  br i1 %cmp218, label %match_case219, label %match_next220
match_case194:
  %call196 = call i64 @axm_opt_get(ptr %ld191)
  store i64 %call196, ptr %a197
  %ld198 = load i64, ptr %a197
  store i64 %ld198, ptr %a189
  br label %match_end190
match_next195:
  %ld199 = load ptr, ptr %a188
  %call200 = call i64 @axm_opt_is_some(ptr %ld199)
  %cmp201 = icmp eq i64 %call200, 0
  br i1 %cmp201, label %match_case202, label %match_next203
match_case202:
  %call204 = call i64 @axm_int_from_str(ptr @axm_str_31)
  store i64 %call204, ptr %a189
  br label %match_end190
match_next203:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
match_end215:
  %ld234 = load i64, ptr %a214
  %call235 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call235, i64 %ld234)
  %call236 = call ptr @axm_sb_finish(ptr %call235)
  call void @axm_print_str(ptr %call236)
  call void @axm_print_str(ptr @axm_str_5)
  %call237 = call i64 @axm_ord(i32 97)
  %call238 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call238, i64 %call237)
  %call239 = call ptr @axm_sb_finish(ptr %call238)
  call void @axm_print_str(ptr %call239)
  call void @axm_print_str(ptr @axm_str_5)
  %call240 = call i64 @axm_int_from_str(ptr @axm_str_16)
  %call241 = call i64 @axm_int_to_index(i64 %call240)
  %call242 = call i32 @axm_chr(i64 %call241)
  %call243 = call ptr @axm_sb_new()
  %cast244 = zext i32 %call242 to i64
  call void @axm_tf_10(ptr %call243, i64 %cast244)
  %call245 = call ptr @axm_sb_finish(ptr %call243)
  call void @axm_print_str(ptr %call245)
  call void @axm_print_str(ptr @axm_str_5)
  %call246 = call ptr @axm_str_chars(ptr @axm_str_34)
  %call247 = call ptr @axm_sb_new()
  %cast248 = ptrtoint ptr %call246 to i64
  call void @axm_tf_11(ptr %call247, i64 %cast248)
  %call249 = call ptr @axm_sb_finish(ptr %call247)
  call void @axm_print_str(ptr %call249)
  call void @axm_print_str(ptr @axm_str_5)
  %call250 = call i64 @axm_str_starts_with(ptr @axm_str_35, ptr @axm_str_36)
  %cmp251 = icmp ne i64 %call250, 0
  %call252 = call ptr @axm_sb_new()
  %cast253 = zext i1 %cmp251 to i64
  call void @axm_tf_2(ptr %call252, i64 %cast253)
  %call254 = call ptr @axm_sb_finish(ptr %call252)
  call void @axm_print_str(ptr %call254)
  call void @axm_print_str(ptr @axm_str_5)
  %call255 = call i64 @axm_str_ends_with(ptr @axm_str_35, ptr @axm_str_37)
  %cmp256 = icmp ne i64 %call255, 0
  %call257 = call ptr @axm_sb_new()
  %cast258 = zext i1 %cmp256 to i64
  call void @axm_tf_2(ptr %call257, i64 %cast258)
  %call259 = call ptr @axm_sb_finish(ptr %call257)
  call void @axm_print_str(ptr %call259)
  call void @axm_print_str(ptr @axm_str_5)
  %call260 = call ptr @axm_str_find_opt(ptr @axm_str_38, ptr @axm_str_39)
  %call261 = call ptr @axm_sb_new()
  %cast262 = ptrtoint ptr %call260 to i64
  call void @axm_tf_9(ptr %call261, i64 %cast262)
  %call263 = call ptr @axm_sb_finish(ptr %call261)
  call void @axm_print_str(ptr %call263)
  call void @axm_print_str(ptr @axm_str_5)
  %call264 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call265 = call i64 @axm_int_to_index(i64 %call264)
  %call266 = call ptr @axm_str_get_opt(ptr @axm_str_35, i64 %call265)
  %call267 = call ptr @axm_sb_new()
  %cast268 = ptrtoint ptr %call266 to i64
  call void @axm_tf_12(ptr %call267, i64 %cast268)
  %call269 = call ptr @axm_sb_finish(ptr %call267)
  call void @axm_print_str(ptr %call269)
  call void @axm_print_str(ptr @axm_str_5)
  %call270 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call271 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call272 = call i64 @axm_int_to_index(i64 %call270)
  %call273 = call i64 @axm_int_to_index(i64 %call271)
  %call274 = call ptr @axm_str_slice(ptr @axm_str_40, i64 %call272, i64 %call273)
  call void @axm_print_str(ptr %call274)
  call void @axm_print_str(ptr @axm_str_5)
  %call275 = call ptr @axm_str_concat(ptr @axm_str_36, ptr @axm_str_41)
  call void @axm_print_str(ptr %call275)
  call void @axm_print_str(ptr @axm_str_5)
  %call276 = call ptr @axm_vec_new(i64 0)
  %call277 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call276, i64 %call277)
  %call278 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call276, i64 %call278)
  %call279 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call276, i64 %call279)
  %call280 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call276, i64 %call280)
  %call281 = call i64 @axm_int_from_str(ptr @axm_str_12)
  call void @axm_vec_push(ptr %call276, i64 %call281)
  store ptr %call276, ptr %a282
  %ld283 = load ptr, ptr %a282
  %call284 = call i64 @axm_vec_len(ptr %ld283)
  %call285 = call i64 @axm_int_from_i64(i64 %call284)
  %call286 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call286, i64 %call285)
  %call287 = call ptr @axm_sb_finish(ptr %call286)
  call void @axm_print_str(ptr %call287)
  call void @axm_print_str(ptr @axm_str_5)
  %ld288 = load ptr, ptr %a282
  %call289 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___13)
  %call290 = call i64 @axm_int_from_i64(i64 0)
  %call291 = call i64 @axm_vec_fold(ptr %ld288, i64 %call290, ptr %call289)
  %call292 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call292, i64 %call291)
  %call293 = call ptr @axm_sb_finish(ptr %call292)
  call void @axm_print_str(ptr %call293)
  call void @axm_print_str(ptr @axm_str_5)
  %ld294 = load ptr, ptr %a282
  %call295 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___14)
  %call296 = call i64 @axm_int_from_i64(i64 1)
  %call297 = call i64 @axm_vec_fold(ptr %ld294, i64 %call296, ptr %call295)
  %call298 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call298, i64 %call297)
  %call299 = call ptr @axm_sb_finish(ptr %call298)
  call void @axm_print_str(ptr %call299)
  call void @axm_print_str(ptr @axm_str_5)
  %ld300 = load ptr, ptr %a282
  %call301 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___13)
  %call302 = call i64 @axm_int_from_i64(i64 0)
  %call303 = call ptr @axm_vec_accumulate(ptr %ld300, i64 %call302, ptr %call301)
  %call304 = call ptr @axm_sb_new()
  %cast305 = ptrtoint ptr %call303 to i64
  call void @axm_tf_5(ptr %call304, i64 %cast305)
  %call306 = call ptr @axm_sb_finish(ptr %call304)
  call void @axm_print_str(ptr %call306)
  call void @axm_print_str(ptr @axm_str_5)
  %call307 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_1)
  %ld308 = load ptr, ptr %a282
  %call309 = call ptr @axm_vec_map(ptr %ld308, ptr %call307)
  %call310 = call ptr @axm_sb_new()
  %cast311 = ptrtoint ptr %call309 to i64
  call void @axm_tf_5(ptr %call310, i64 %cast311)
  %call312 = call ptr @axm_sb_finish(ptr %call310)
  call void @axm_print_str(ptr %call312)
  call void @axm_print_str(ptr @axm_str_5)
  %call313 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_2)
  %ld314 = load ptr, ptr %a282
  %call315 = call ptr @axm_vec_filter(ptr %ld314, ptr %call313)
  %call316 = call ptr @axm_sb_new()
  %cast317 = ptrtoint ptr %call315 to i64
  call void @axm_tf_5(ptr %call316, i64 %cast317)
  %call318 = call ptr @axm_sb_finish(ptr %call316)
  call void @axm_print_str(ptr %call318)
  call void @axm_print_str(ptr @axm_str_5)
  %call319 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___13)
  %call320 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %ld321 = load ptr, ptr %a282
  %call322 = call i64 @axm_vec_fold(ptr %ld321, i64 %call320, ptr %call319)
  %call323 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call323, i64 %call322)
  %call324 = call ptr @axm_sb_finish(ptr %call323)
  call void @axm_print_str(ptr %call324)
  call void @axm_print_str(ptr @axm_str_5)
  %call325 = call ptr @axm_closure_new(i64 0, ptr @axm_thunk_op___15)
  %call326 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %ld327 = load ptr, ptr %a282
  %call328 = call i64 @axm_vec_fold_right(ptr %ld327, i64 %call326, ptr %call325)
  %call329 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call329, i64 %call328)
  %call330 = call ptr @axm_sb_finish(ptr %call329)
  call void @axm_print_str(ptr %call330)
  call void @axm_print_str(ptr @axm_str_5)
  %call331 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_3)
  %ld332 = load ptr, ptr %a282
  %call333 = call i64 @axm_vec_count(ptr %ld332, ptr %call331)
  %call334 = call i64 @axm_int_from_i64(i64 %call333)
  %call335 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call335, i64 %call334)
  %call336 = call ptr @axm_sb_finish(ptr %call335)
  call void @axm_print_str(ptr %call336)
  call void @axm_print_str(ptr @axm_str_5)
  %call337 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_4)
  %ld338 = load ptr, ptr %a282
  %call339 = call ptr @axm_vec_find_opt(ptr %ld338, ptr %call337)
  %call340 = call ptr @axm_sb_new()
  %cast341 = ptrtoint ptr %call339 to i64
  call void @axm_tf_9(ptr %call340, i64 %cast341)
  %call342 = call ptr @axm_sb_finish(ptr %call340)
  call void @axm_print_str(ptr %call342)
  call void @axm_print_str(ptr @axm_str_5)
  %ld343 = load ptr, ptr %a282
  %call344 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call345 = call ptr @axm_closure_new(i64 0, ptr @axm_te_16)
  %call346 = call ptr @axm_vec_index_of_opt(ptr %ld343, i64 %call344, ptr %call345)
  %call347 = call ptr @axm_sb_new()
  %cast348 = ptrtoint ptr %call346 to i64
  call void @axm_tf_9(ptr %call347, i64 %cast348)
  %call349 = call ptr @axm_sb_finish(ptr %call347)
  call void @axm_print_str(ptr %call349)
  call void @axm_print_str(ptr @axm_str_5)
  %ld350 = load ptr, ptr %a282
  %call351 = call i64 @axm_int_from_str(ptr @axm_str_42)
  %call352 = call ptr @axm_closure_new(i64 0, ptr @axm_te_16)
  %call353 = call i64 @axm_vec_contains(ptr %ld350, i64 %call351, ptr %call352)
  %cmp354 = icmp ne i64 %call353, 0
  %call355 = call ptr @axm_sb_new()
  %cast356 = zext i1 %cmp354 to i64
  call void @axm_tf_2(ptr %call355, i64 %cast356)
  %call357 = call ptr @axm_sb_finish(ptr %call355)
  call void @axm_print_str(ptr %call357)
  call void @axm_print_str(ptr @axm_str_5)
  %ld358 = load ptr, ptr %a282
  %call359 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call360 = call ptr @axm_vec_min_opt(ptr %ld358, ptr %call359)
  %call361 = call ptr @axm_sb_new()
  %cast362 = ptrtoint ptr %call360 to i64
  call void @axm_tf_9(ptr %call361, i64 %cast362)
  %call363 = call ptr @axm_sb_finish(ptr %call361)
  call void @axm_print_str(ptr %call363)
  call void @axm_print_str(ptr @axm_str_5)
  %ld364 = load ptr, ptr %a282
  %call365 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call366 = call ptr @axm_vec_max_opt(ptr %ld364, ptr %call365)
  %call367 = call ptr @axm_sb_new()
  %cast368 = ptrtoint ptr %call366 to i64
  call void @axm_tf_9(ptr %call367, i64 %cast368)
  %call369 = call ptr @axm_sb_finish(ptr %call367)
  call void @axm_print_str(ptr %call369)
  call void @axm_print_str(ptr @axm_str_5)
  %call370 = call ptr @axm_vec_new(i64 0)
  %call371 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call370, i64 %call371)
  %call372 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call370, i64 %call372)
  %call373 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call370, i64 %call373)
  %call374 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call370, i64 %call374)
  %call375 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call370, i64 %call375)
  %call376 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call377 = call ptr @axm_vec_unique(ptr %call370, ptr %call376)
  %call378 = call ptr @axm_sb_new()
  %cast379 = ptrtoint ptr %call377 to i64
  call void @axm_tf_5(ptr %call378, i64 %cast379)
  %call380 = call ptr @axm_sb_finish(ptr %call378)
  call void @axm_print_str(ptr %call380)
  call void @axm_print_str(ptr @axm_str_5)
  %ld381 = load ptr, ptr %a282
  %call382 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call383 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call384 = call i64 @axm_int_to_index(i64 %call382)
  %call385 = call i64 @axm_int_to_index(i64 %call383)
  %call386 = call ptr @axm_vec_slice(ptr %ld381, i64 %call384, i64 %call385)
  %call387 = call ptr @axm_sb_new()
  %cast388 = ptrtoint ptr %call386 to i64
  call void @axm_tf_5(ptr %call387, i64 %cast388)
  %call389 = call ptr @axm_sb_finish(ptr %call387)
  call void @axm_print_str(ptr %call389)
  call void @axm_print_str(ptr @axm_str_5)
  %ld390 = load ptr, ptr %a282
  %call391 = call ptr @axm_vec_new(i64 0)
  %call392 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call391, i64 %call392)
  %call393 = call ptr @axm_vec_append(ptr %ld390, ptr %call391)
  %call394 = call ptr @axm_sb_new()
  %cast395 = ptrtoint ptr %call393 to i64
  call void @axm_tf_5(ptr %call394, i64 %cast395)
  %call396 = call ptr @axm_sb_finish(ptr %call394)
  call void @axm_print_str(ptr %call396)
  call void @axm_print_str(ptr @axm_str_5)
  %call397 = call ptr @axm_vec_new(i64 0)
  %call398 = call ptr @axm_vec_new(i64 0)
  %call399 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call398, i64 %call399)
  %call400 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call398, i64 %call400)
  %cast401 = ptrtoint ptr %call398 to i64
  call void @axm_vec_push(ptr %call397, i64 %cast401)
  %call402 = call ptr @axm_vec_new(i64 0)
  %call403 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call402, i64 %call403)
  %cast404 = ptrtoint ptr %call402 to i64
  call void @axm_vec_push(ptr %call397, i64 %cast404)
  %call405 = call ptr @axm_vec_concat(ptr %call397)
  %call406 = call ptr @axm_sb_new()
  %cast407 = ptrtoint ptr %call405 to i64
  call void @axm_tf_5(ptr %call406, i64 %cast407)
  %call408 = call ptr @axm_sb_finish(ptr %call406)
  call void @axm_print_str(ptr %call408)
  call void @axm_print_str(ptr @axm_str_5)
  %call409 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_5)
  %call410 = call ptr @axm_vec_new(i64 0)
  %call411 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call410, i64 %call411)
  %call412 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call410, i64 %call412)
  %call413 = call ptr @axm_vec_flat(ptr %call410, ptr %call409)
  %call414 = call ptr @axm_sb_new()
  %cast415 = ptrtoint ptr %call413 to i64
  call void @axm_tf_5(ptr %call414, i64 %cast415)
  %call416 = call ptr @axm_sb_finish(ptr %call414)
  call void @axm_print_str(ptr %call416)
  call void @axm_print_str(ptr @axm_str_5)
  %call417 = call ptr @axm_vec_new(i64 0)
  %call418 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call417, i64 %call418)
  %call419 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call417, i64 %call419)
  %call420 = call ptr @axm_vec_new(i64 0)
  %cast421 = ptrtoint ptr @axm_str_43 to i64
  call void @axm_vec_push(ptr %call420, i64 %cast421)
  %cast422 = ptrtoint ptr @axm_str_44 to i64
  call void @axm_vec_push(ptr %call420, i64 %cast422)
  %call423 = call ptr @axm_vec_zip(ptr %call417, ptr %call420)
  %call424 = call ptr @axm_sb_new()
  %cast425 = ptrtoint ptr %call423 to i64
  call void @axm_tf_17(ptr %call424, i64 %cast425)
  %call426 = call ptr @axm_sb_finish(ptr %call424)
  call void @axm_print_str(ptr %call426)
  call void @axm_print_str(ptr @axm_str_5)
  %call427 = call ptr @axm_vec_new(i64 0)
  %cast428 = ptrtoint ptr @axm_str_48 to i64
  call void @axm_vec_push(ptr %call427, i64 %cast428)
  %cast429 = ptrtoint ptr @axm_str_49 to i64
  call void @axm_vec_push(ptr %call427, i64 %cast429)
  %call430 = call ptr @axm_vec_enumerate(ptr %call427)
  %call431 = call ptr @axm_sb_new()
  %cast432 = ptrtoint ptr %call430 to i64
  call void @axm_tf_17(ptr %call431, i64 %cast432)
  %call433 = call ptr @axm_sb_finish(ptr %call431)
  call void @axm_print_str(ptr %call433)
  call void @axm_print_str(ptr @axm_str_5)
  %call434 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_6)
  %call435 = call ptr @axm_vec_new(i64 0)
  %call436 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call435, i64 %call436)
  %call437 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call435, i64 %call437)
  %call438 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call435, i64 %call438)
  %call439 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call435, i64 %call439)
  %call440 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call441 = call ptr @axm_vec_group_by(ptr %call435, ptr %call434, ptr %call440)
  %call442 = call ptr @axm_sb_new()
  %cast443 = ptrtoint ptr %call441 to i64
  call void @axm_tf_19(ptr %call442, i64 %cast443)
  %call444 = call ptr @axm_sb_finish(ptr %call442)
  call void @axm_print_str(ptr %call444)
  call void @axm_print_str(ptr @axm_str_5)
  %ld445 = load ptr, ptr %a282
  %call446 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call447 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call448 = call i64 @axm_vec_lower_bound(ptr %ld445, i64 %call446, ptr %call447)
  %call449 = call i64 @axm_int_from_i64(i64 %call448)
  %call450 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call450, i64 %call449)
  %call451 = call ptr @axm_sb_finish(ptr %call450)
  call void @axm_print_str(ptr %call451)
  call void @axm_print_str(ptr @axm_str_5)
  %ld452 = load ptr, ptr %a282
  %call453 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call454 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call455 = call i64 @axm_vec_upper_bound(ptr %ld452, i64 %call453, ptr %call454)
  %call456 = call i64 @axm_int_from_i64(i64 %call455)
  %call457 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call457, i64 %call456)
  %call458 = call ptr @axm_sb_finish(ptr %call457)
  call void @axm_print_str(ptr %call458)
  call void @axm_print_str(ptr @axm_str_5)
  %ld459 = load ptr, ptr %a282
  %call460 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call461 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call462 = call i64 @axm_vec_binary_search(ptr %ld459, i64 %call460, ptr %call461)
  %cmp463 = icmp ne i64 %call462, 0
  %call464 = call ptr @axm_sb_new()
  %cast465 = zext i1 %cmp463 to i64
  call void @axm_tf_2(ptr %call464, i64 %cast465)
  %call466 = call ptr @axm_sb_finish(ptr %call464)
  call void @axm_print_str(ptr %call466)
  call void @axm_print_str(ptr @axm_str_5)
  %call467 = call ptr @axm_vec_new(i64 0)
  %call468 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call467, i64 %call468)
  %call469 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call467, i64 %call469)
  %call470 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call467, i64 %call470)
  %call471 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call472 = call ptr @axm_vec_sorted(ptr %call467, ptr %call471)
  %call473 = call ptr @axm_sb_new()
  %cast474 = ptrtoint ptr %call472 to i64
  call void @axm_tf_5(ptr %call473, i64 %cast474)
  %call475 = call ptr @axm_sb_finish(ptr %call473)
  call void @axm_print_str(ptr %call475)
  call void @axm_print_str(ptr @axm_str_5)
  %call476 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_7)
  %call477 = call ptr @axm_vec_new(i64 0)
  %call478 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call477, i64 %call478)
  %call479 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call477, i64 %call479)
  %call480 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call477, i64 %call480)
  %call481 = call i64 @axm_vec_len(ptr %call477)
  %call482 = call ptr @axm_vec_slice(ptr %call477, i64 0, i64 %call481)
  %call483 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  call void @axm_vec_sort_by_key(ptr %call482, ptr %call476, ptr %call483)
  %call484 = call ptr @axm_sb_new()
  %cast485 = ptrtoint ptr %call482 to i64
  call void @axm_tf_5(ptr %call484, i64 %cast485)
  %call486 = call ptr @axm_sb_finish(ptr %call484)
  call void @axm_print_str(ptr %call486)
  call void @axm_print_str(ptr @axm_str_5)
  %call487 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call488 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call489 = call i64 @axm_int_from_i64(i64 0)
  %call490 = call i64 @axm_int_from_i64(i64 1)
  %call491 = call ptr @axm_range(i64 %call487, i64 %call488, i64 %call490)
  %call492 = call ptr @axm_sb_new()
  %cast493 = ptrtoint ptr %call491 to i64
  call void @axm_tf_5(ptr %call492, i64 %cast493)
  %call494 = call ptr @axm_sb_finish(ptr %call492)
  call void @axm_print_str(ptr %call494)
  call void @axm_print_str(ptr @axm_str_5)
  %call495 = call ptr @axm_vec_new(i64 0)
  store ptr %call495, ptr %a496
  %ld497 = load ptr, ptr %a496
  %call498 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %ld497, i64 %call498)
  %ld499 = load ptr, ptr %a496
  %call500 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call501 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call502 = call i64 @axm_int_to_index(i64 %call500)
  call void @axm_vec_insert(ptr %ld499, i64 %call502, i64 %call501)
  %ld503 = load ptr, ptr %a496
  %call504 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call505 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call506 = call i64 @axm_int_to_index(i64 %call504)
  call void @axm_vec_insert(ptr %ld503, i64 %call506, i64 %call505)
  %ld507 = load ptr, ptr %a496
  %call508 = call ptr @axm_sb_new()
  %cast509 = ptrtoint ptr %ld507 to i64
  call void @axm_tf_5(ptr %call508, i64 %cast509)
  %call510 = call ptr @axm_sb_finish(ptr %call508)
  call void @axm_print_str(ptr %call510)
  call void @axm_print_str(ptr @axm_str_5)
  %ld511 = load ptr, ptr %a496
  %call512 = call ptr @axm_vec_pop_opt(ptr %ld511)
  %call513 = call ptr @axm_sb_new()
  %cast514 = ptrtoint ptr %call512 to i64
  call void @axm_tf_9(ptr %call513, i64 %cast514)
  %call515 = call ptr @axm_sb_finish(ptr %call513)
  call void @axm_print_str(ptr %call515)
  call void @axm_print_str(ptr @axm_str_5)
  %ld516 = load ptr, ptr %a496
  %call517 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call518 = call i64 @axm_int_to_index(i64 %call517)
  call void @axm_vec_erase(ptr %ld516, i64 %call518)
  %ld519 = load ptr, ptr %a496
  %call520 = call ptr @axm_sb_new()
  %cast521 = ptrtoint ptr %ld519 to i64
  call void @axm_tf_5(ptr %call520, i64 %cast521)
  %call522 = call ptr @axm_sb_finish(ptr %call520)
  call void @axm_print_str(ptr %call522)
  call void @axm_print_str(ptr @axm_str_5)
  %ld523 = load ptr, ptr %a496
  call void @axm_vec_reverse(ptr %ld523)
  %ld524 = load ptr, ptr %a496
  %call525 = call ptr @axm_sb_new()
  %cast526 = ptrtoint ptr %ld524 to i64
  call void @axm_tf_5(ptr %call525, i64 %cast526)
  %call527 = call ptr @axm_sb_finish(ptr %call525)
  call void @axm_print_str(ptr %call527)
  call void @axm_print_str(ptr @axm_str_5)
  %ld528 = load ptr, ptr %a496
  call void @axm_vec_clear(ptr %ld528)
  %ld529 = load ptr, ptr %a496
  %call530 = call i64 @axm_vec_len(ptr %ld529)
  %call531 = call i64 @axm_int_from_i64(i64 %call530)
  %call532 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call532, i64 %call531)
  %call533 = call ptr @axm_sb_finish(ptr %call532)
  call void @axm_print_str(ptr %call533)
  call void @axm_print_str(ptr @axm_str_5)
  %call534 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call535 = call ptr @axm_map_new(ptr %call534)
  %call536 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %cast537 = ptrtoint ptr @axm_str_44 to i64
  call void @axm_map_set(ptr %call535, i64 %call536, i64 %cast537)
  %call538 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %cast539 = ptrtoint ptr @axm_str_43 to i64
  call void @axm_map_set(ptr %call535, i64 %call538, i64 %cast539)
  %call540 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %cast541 = ptrtoint ptr @axm_str_50 to i64
  call void @axm_map_set(ptr %call535, i64 %call540, i64 %cast541)
  store ptr %call535, ptr %a542
  %ld543 = load ptr, ptr %a542
  %call544 = call ptr @axm_sb_new()
  %cast545 = ptrtoint ptr %ld543 to i64
  call void @axm_tf_20(ptr %call544, i64 %cast545)
  %call546 = call ptr @axm_sb_finish(ptr %call544)
  call void @axm_print_str(ptr %call546)
  call void @axm_print_str(ptr @axm_str_5)
  %ld547 = load ptr, ptr %a542
  %call548 = call ptr @axm_map_keys(ptr %ld547)
  %call549 = call ptr @axm_sb_new()
  %cast550 = ptrtoint ptr %call548 to i64
  call void @axm_tf_5(ptr %call549, i64 %cast550)
  %call551 = call ptr @axm_sb_finish(ptr %call549)
  call void @axm_print_str(ptr %call551)
  call void @axm_print_str(ptr @axm_str_5)
  %ld552 = load ptr, ptr %a542
  %call553 = call ptr @axm_map_values(ptr %ld552)
  %call554 = call ptr @axm_sb_new()
  %cast555 = ptrtoint ptr %call553 to i64
  call void @axm_tf_22(ptr %call554, i64 %cast555)
  %call556 = call ptr @axm_sb_finish(ptr %call554)
  call void @axm_print_str(ptr %call556)
  call void @axm_print_str(ptr @axm_str_5)
  %ld557 = load ptr, ptr %a542
  %call558 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %cast559 = ptrtoint ptr @axm_str_51 to i64
  call void @axm_map_set(ptr %ld557, i64 %call558, i64 %cast559)
  %ld560 = load ptr, ptr %a542
  %call561 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_map_erase(ptr %ld560, i64 %call561)
  %ld562 = load ptr, ptr %a542
  %call563 = call ptr @axm_sb_new()
  %cast564 = ptrtoint ptr %ld562 to i64
  call void @axm_tf_20(ptr %call563, i64 %cast564)
  %call565 = call ptr @axm_sb_finish(ptr %call563)
  call void @axm_print_str(ptr %call565)
  call void @axm_print_str(ptr @axm_str_5)
  %ld566 = load ptr, ptr %a542
  %call567 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call568 = call i64 @axm_map_contains(ptr %ld566, i64 %call567)
  %cmp569 = icmp ne i64 %call568, 0
  %call570 = call ptr @axm_sb_new()
  %cast571 = zext i1 %cmp569 to i64
  call void @axm_tf_2(ptr %call570, i64 %cast571)
  %call572 = call ptr @axm_sb_finish(ptr %call570)
  call void @axm_print_str(ptr %call572)
  call void @axm_print_str(ptr @axm_str_5)
  %ld573 = load ptr, ptr %a542
  %call574 = call i64 @axm_int_from_str(ptr @axm_str_42)
  %call575 = call ptr @axm_map_get_opt(ptr %ld573, i64 %call574)
  %call576 = call ptr @axm_sb_new()
  %cast577 = ptrtoint ptr %call575 to i64
  call void @axm_tf_23(ptr %call576, i64 %cast577)
  %call578 = call ptr @axm_sb_finish(ptr %call576)
  call void @axm_print_str(ptr %call578)
  call void @axm_print_str(ptr @axm_str_5)
  %call579 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call580 = call ptr @axm_set_new(ptr %call579)
  %call581 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_set_insert(ptr %call580, i64 %call581)
  %call582 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_set_insert(ptr %call580, i64 %call582)
  %call583 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_set_insert(ptr %call580, i64 %call583)
  %call584 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_set_insert(ptr %call580, i64 %call584)
  store ptr %call580, ptr %a585
  %ld586 = load ptr, ptr %a585
  %call587 = call ptr @axm_sb_new()
  %cast588 = ptrtoint ptr %ld586 to i64
  call void @axm_tf_24(ptr %call587, i64 %cast588)
  %call589 = call ptr @axm_sb_finish(ptr %call587)
  call void @axm_print_str(ptr %call589)
  call void @axm_print_str(ptr @axm_str_5)
  %ld590 = load ptr, ptr %a585
  %call591 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_set_erase(ptr %ld590, i64 %call591)
  %ld592 = load ptr, ptr %a585
  %call593 = call ptr @axm_sb_new()
  %cast594 = ptrtoint ptr %ld592 to i64
  call void @axm_tf_24(ptr %call593, i64 %cast594)
  %call595 = call ptr @axm_sb_finish(ptr %call593)
  call void @axm_print_str(ptr %call595)
  call void @axm_print_str(ptr @axm_str_5)
  %call596 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call597 = call ptr @axm_ref_new(i64 %call596)
  store ptr %call597, ptr %a598
  %ld599 = load ptr, ptr %a598
  %call600 = call i64 @axm_int_from_str(ptr @axm_str_11)
  call void @axm_ref_set(ptr %ld599, i64 %call600)
  %ld601 = load ptr, ptr %a598
  %call602 = call i64 @axm_ref_get(ptr %ld601)
  %call603 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call603, i64 %call602)
  %call604 = call ptr @axm_sb_finish(ptr %call603)
  call void @axm_print_str(ptr %call604)
  call void @axm_print_str(ptr @axm_str_5)
  %call605 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call606 = call ptr @axm_tuple_new(i64 3)
  call void @axm_tuple_set(ptr %call606, i64 0, i64 %call605)
  %cast607 = ptrtoint ptr @axm_str_43 to i64
  call void @axm_tuple_set(ptr %call606, i64 1, i64 %cast607)
  %cast608 = zext i1 true to i64
  call void @axm_tuple_set(ptr %call606, i64 2, i64 %cast608)
  store ptr %call606, ptr %a609
  %ld610 = load ptr, ptr %a609
  %call611 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call612 = call i64 @axm_int_to_index(i64 %call611)
  %call613 = call i64 @axm_tuple_get(ptr %ld610, i64 1)
  %cast614 = inttoptr i64 %call613 to ptr
  call void @axm_print_str(ptr %cast614)
  call void @axm_print_str(ptr @axm_str_5)
  %ld615 = load ptr, ptr %a609
  %call616 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call617 = call i64 @axm_tuple_get(ptr %ld615, i64 0)
  %call618 = call ptr @axm_opt_some(i64 %call617)
  %call619 = call ptr @axm_sb_new()
  %cast620 = ptrtoint ptr %call618 to i64
  call void @axm_tf_9(ptr %call619, i64 %cast620)
  %call621 = call ptr @axm_sb_finish(ptr %call619)
  call void @axm_print_str(ptr %call621)
  call void @axm_print_str(ptr @axm_str_5)
  %ld622 = load ptr, ptr %a609
  store ptr %ld622, ptr %a623
  %ld626 = load ptr, ptr %a623
  %call627 = call i64 @axm_tuple_get(ptr %ld626, i64 0)
  %bin628 = and i1 true, true
  %call629 = call i64 @axm_tuple_get(ptr %ld626, i64 1)
  %cast630 = inttoptr i64 %call629 to ptr
  %bin631 = and i1 %bin628, true
  %call632 = call i64 @axm_tuple_get(ptr %ld626, i64 2)
  %cast633 = trunc i64 %call632 to i1
  %bin634 = and i1 %bin631, true
  br i1 %bin634, label %match_case635, label %match_next636
match_case219:
  %call221 = call i64 @axm_opt_get(ptr %ld216)
  %cast222 = bitcast i64 %call221 to double
  store double %cast222, ptr %a223
  %ld224 = load double, ptr %a223
  %bin225 = fmul double %ld224, 10.0
  %call226 = call i64 @axm_f64_to_i64(double %bin225)
  %call227 = call i64 @axm_int_from_i64(i64 %call226)
  store i64 %call227, ptr %a214
  br label %match_end215
match_next220:
  %ld228 = load ptr, ptr %a213
  %call229 = call i64 @axm_opt_is_some(ptr %ld228)
  %cmp230 = icmp eq i64 %call229, 0
  br i1 %cmp230, label %match_case231, label %match_next232
match_case231:
  %call233 = call i64 @axm_int_from_str(ptr @axm_str_14)
  store i64 %call233, ptr %a214
  br label %match_end215
match_next232:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
match_end625:
  %ld648 = load i64, ptr %a624
  %call649 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call649, i64 %ld648)
  %call650 = call ptr @axm_sb_finish(ptr %call649)
  call void @axm_print_str(ptr %call650)
  call void @axm_print_str(ptr @axm_str_5)
  %call651 = call ptr @axm_vec_new(i64 0)
  %call652 = call ptr @axm_vec_new(i64 0)
  %call653 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call652, i64 %call653)
  %call654 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call652, i64 %call654)
  %cast655 = ptrtoint ptr %call652 to i64
  call void @axm_vec_push(ptr %call651, i64 %cast655)
  %call656 = call ptr @axm_vec_new(i64 0)
  %call657 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call656, i64 %call657)
  %call658 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call656, i64 %call658)
  %cast659 = ptrtoint ptr %call656 to i64
  call void @axm_vec_push(ptr %call651, i64 %cast659)
  %call660 = call ptr @axm_vec_new(i64 0)
  %call661 = call ptr @axm_vec_new(i64 0)
  %call662 = call i64 @axm_int_from_str(ptr @axm_str_12)
  call void @axm_vec_push(ptr %call661, i64 %call662)
  %call663 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call661, i64 %call663)
  %cast664 = ptrtoint ptr %call661 to i64
  call void @axm_vec_push(ptr %call660, i64 %cast664)
  %call665 = call ptr @axm_vec_new(i64 0)
  %call666 = call i64 @axm_int_from_str(ptr @axm_str_11)
  call void @axm_vec_push(ptr %call665, i64 %call666)
  %call667 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %call665, i64 %call667)
  %cast668 = ptrtoint ptr %call665 to i64
  call void @axm_vec_push(ptr %call660, i64 %cast668)
  %call669 = call ptr @axm_matmul_i64(ptr %call651, ptr %call660)
  %call670 = call ptr @axm_sb_new()
  %cast671 = ptrtoint ptr %call669 to i64
  call void @axm_tf_25(ptr %call670, i64 %cast671)
  %call672 = call ptr @axm_sb_finish(ptr %call670)
  call void @axm_print_str(ptr %call672)
  call void @axm_print_str(ptr @axm_str_5)
  %call673 = call ptr @axm_vec_new(i64 0)
  %call674 = call ptr @axm_vec_new(i64 0)
  %call675 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call674, i64 %call675)
  %call676 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call674, i64 %call676)
  %call677 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call674, i64 %call677)
  %cast678 = ptrtoint ptr %call674 to i64
  call void @axm_vec_push(ptr %call673, i64 %cast678)
  %call679 = call ptr @axm_vec_new(i64 0)
  %call680 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call679, i64 %call680)
  %call681 = call i64 @axm_int_from_str(ptr @axm_str_12)
  call void @axm_vec_push(ptr %call679, i64 %call681)
  %call682 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call679, i64 %call682)
  %cast683 = ptrtoint ptr %call679 to i64
  call void @axm_vec_push(ptr %call673, i64 %cast683)
  %call684 = call ptr @axm_mat_transpose(ptr %call673)
  %call685 = call ptr @axm_sb_new()
  %cast686 = ptrtoint ptr %call684 to i64
  call void @axm_tf_25(ptr %call685, i64 %cast686)
  %call687 = call ptr @axm_sb_finish(ptr %call685)
  call void @axm_print_str(ptr %call687)
  call void @axm_print_str(ptr @axm_str_5)
  %call688 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %cast689 = bitcast double 0.0 to i64
  %cast690 = bitcast double 1.0 to i64
  %call691 = call i64 @axm_int_to_i64(i64 %call688)
  %call692 = call ptr @axm_mat_identity(i64 %call691, i64 %cast689, i64 %cast690)
  store ptr %call692, ptr %a693
  %ld694 = load ptr, ptr %a693
  %call695 = call ptr @axm_sb_new()
  %cast696 = ptrtoint ptr %ld694 to i64
  call void @axm_tf_26(ptr %call695, i64 %cast696)
  %call697 = call ptr @axm_sb_finish(ptr %call695)
  call void @axm_print_str(ptr %call697)
  call void @axm_print_str(ptr @axm_str_5)
  %call698 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call699 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call700 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call701 = call i64 @axm_int_to_i64(i64 %call698)
  %call702 = call i64 @axm_int_to_i64(i64 %call699)
  %call703 = call ptr @axm_mat_new(i64 %call701, i64 %call702, i64 %call700)
  %call704 = call ptr @axm_sb_new()
  %cast705 = ptrtoint ptr %call703 to i64
  call void @axm_tf_25(ptr %call704, i64 %cast705)
  %call706 = call ptr @axm_sb_finish(ptr %call704)
  call void @axm_print_str(ptr %call706)
  call void @axm_print_str(ptr @axm_str_5)
  %call707 = call i64 @axm_int_from_str(ptr @axm_str_52)
  %call708 = call i64 @axm_int_to_index(i64 %call707)
  %call709 = call ptr @axm_rng_new(i64 %call708)
  store ptr %call709, ptr %a710
  %ld711 = load ptr, ptr %a710
  %call712 = call i64 @axm_rng_next_int(ptr %ld711)
  %call713 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call713, i64 %call712)
  %call714 = call ptr @axm_sb_finish(ptr %call713)
  call void @axm_print_str(ptr %call714)
  call void @axm_print_str(ptr @axm_str_5)
  %ld715 = load ptr, ptr %a710
  %call716 = call double @axm_rng_next_f64(ptr %ld715)
  %call717 = call ptr @axm_sb_new()
  %cast718 = bitcast double %call716 to i64
  call void @axm_tf_6(ptr %call717, i64 %cast718)
  %call719 = call ptr @axm_sb_finish(ptr %call717)
  call void @axm_print_str(ptr %call719)
  call void @axm_print_str(ptr @axm_str_5)
  %call720 = call ptr @axm_vec_new(i64 0)
  %call721 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_vec_push(ptr %call720, i64 %call721)
  %call722 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_vec_push(ptr %call720, i64 %call722)
  %call723 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_vec_push(ptr %call720, i64 %call723)
  %call724 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_vec_push(ptr %call720, i64 %call724)
  store ptr %call720, ptr %a725
  %ld726 = load ptr, ptr %a710
  %ld727 = load ptr, ptr %a725
  call void @axm_rng_shuffle(ptr %ld726, ptr %ld727)
  %ld728 = load ptr, ptr %a725
  %call729 = call ptr @axm_sb_new()
  %cast730 = ptrtoint ptr %ld728 to i64
  call void @axm_tf_5(ptr %call729, i64 %cast730)
  %call731 = call ptr @axm_sb_finish(ptr %call729)
  call void @axm_print_str(ptr %call731)
  call void @axm_print_str(ptr @axm_str_5)
  %call732 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call733 = call i64 @axm_int_to_i64(i64 %call732)
  %call734 = call ptr @axm_dsu_new(i64 %call733)
  store ptr %call734, ptr %a735
  %ld736 = load ptr, ptr %a735
  %call737 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call738 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call739 = call i64 @axm_int_to_i64(i64 %call737)
  %call740 = call i64 @axm_int_to_i64(i64 %call738)
  %call741 = call i64 @axm_dsu_union(ptr %ld736, i64 %call739, i64 %call740)
  %cmp742 = icmp ne i64 %call741, 0
  %call743 = call ptr @axm_sb_new()
  %cast744 = zext i1 %cmp742 to i64
  call void @axm_tf_2(ptr %call743, i64 %cast744)
  %call745 = call ptr @axm_sb_finish(ptr %call743)
  call void @axm_print_str(ptr %call745)
  call void @axm_print_str(ptr @axm_str_5)
  %ld746 = load ptr, ptr %a735
  %call747 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call748 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call749 = call i64 @axm_int_to_i64(i64 %call747)
  %call750 = call i64 @axm_int_to_i64(i64 %call748)
  %call751 = call i64 @axm_dsu_union(ptr %ld746, i64 %call749, i64 %call750)
  %cmp752 = icmp ne i64 %call751, 0
  %call753 = call ptr @axm_sb_new()
  %cast754 = zext i1 %cmp752 to i64
  call void @axm_tf_2(ptr %call753, i64 %cast754)
  %call755 = call ptr @axm_sb_finish(ptr %call753)
  call void @axm_print_str(ptr %call755)
  call void @axm_print_str(ptr @axm_str_5)
  %ld756 = load ptr, ptr %a735
  %call757 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call758 = call i64 @axm_int_to_i64(i64 %call757)
  %call759 = call i64 @axm_dsu_find(ptr %ld756, i64 %call758)
  %call760 = call i64 @axm_int_from_i64(i64 %call759)
  %call761 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call761, i64 %call760)
  %call762 = call ptr @axm_sb_finish(ptr %call761)
  call void @axm_print_str(ptr %call762)
  call void @axm_print_str(ptr @axm_str_5)
  %call763 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_3)
  %call764 = call ptr @axm_heap_new(ptr %call763)
  store ptr %call764, ptr %a765
  %ld766 = load ptr, ptr %a765
  %call767 = call i64 @axm_int_from_str(ptr @axm_str_21)
  call void @axm_heap_push(ptr %ld766, i64 %call767)
  %ld768 = load ptr, ptr %a765
  %call769 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_heap_push(ptr %ld768, i64 %call769)
  %ld770 = load ptr, ptr %a765
  %call771 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_heap_push(ptr %ld770, i64 %call771)
  %ld772 = load ptr, ptr %a765
  %call773 = call i64 @axm_heap_peek(ptr %ld772)
  %call774 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call774, i64 %call773)
  %call775 = call ptr @axm_sb_finish(ptr %call774)
  call void @axm_print_str(ptr %call775)
  call void @axm_print_str(ptr @axm_str_5)
  %ld776 = load ptr, ptr %a765
  %call777 = call i64 @axm_heap_pop(ptr %ld776)
  %call778 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call778, i64 %call777)
  %call779 = call ptr @axm_sb_finish(ptr %call778)
  call void @axm_print_str(ptr %call779)
  call void @axm_print_str(ptr @axm_str_5)
  %ld780 = load ptr, ptr %a765
  %call781 = call i64 @axm_heap_len(ptr %ld780)
  %call782 = call i64 @axm_int_from_i64(i64 %call781)
  %call783 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call783, i64 %call782)
  %call784 = call ptr @axm_sb_finish(ptr %call783)
  call void @axm_print_str(ptr %call784)
  call void @axm_print_str(ptr @axm_str_5)
  %call785 = call ptr @axm_deque_new()
  store ptr %call785, ptr %a786
  %ld787 = load ptr, ptr %a786
  %call788 = call i64 @axm_int_from_str(ptr @axm_str_20)
  call void @axm_deque_push_back(ptr %ld787, i64 %call788)
  %ld789 = load ptr, ptr %a786
  %call790 = call i64 @axm_int_from_str(ptr @axm_str_23)
  call void @axm_deque_push_front(ptr %ld789, i64 %call790)
  %ld791 = load ptr, ptr %a786
  %call792 = call ptr @axm_deque_pop_front(ptr %ld791)
  store ptr %call792, ptr %a793
  %ld796 = load ptr, ptr %a793
  %call797 = call i64 @axm_opt_is_some(ptr %ld796)
  %cmp798 = icmp ne i64 %call797, 0
  br i1 %cmp798, label %match_case799, label %match_next800
match_case635:
  %call637 = call i64 @axm_tuple_get(ptr %ld626, i64 0)
  store i64 %call637, ptr %a638
  %call639 = call i64 @axm_tuple_get(ptr %ld626, i64 1)
  %cast640 = inttoptr i64 %call639 to ptr
  store ptr %cast640, ptr %a641
  %call642 = call i64 @axm_tuple_get(ptr %ld626, i64 2)
  %cast643 = trunc i64 %call642 to i1
  store i1 %cast643, ptr %a644
  %ld645 = load i64, ptr %a638
  %call646 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call647 = call i64 @axm_int_add(i64 %ld645, i64 %call646)
  store i64 %call647, ptr %a624
  br label %match_end625
match_next636:
  call void @axm_trap(ptr @axm_str_15)
  unreachable
match_end795:
  %ld810 = load i64, ptr %a794
  %call811 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call811, i64 %ld810)
  %call812 = call ptr @axm_sb_finish(ptr %call811)
  call void @axm_print_str(ptr %call812)
  call void @axm_print_str(ptr @axm_str_5)
  %ld813 = load ptr, ptr %a786
  %call814 = call i64 @axm_deque_len(ptr %ld813)
  %call815 = call i64 @axm_int_from_i64(i64 %call814)
  %call816 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call816, i64 %call815)
  %call817 = call ptr @axm_sb_finish(ptr %call816)
  call void @axm_print_str(ptr %call817)
  call void @axm_print_str(ptr @axm_str_5)
  %call818 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call819 = call ptr @axm_closure_new(i64 0, ptr @axm_fn_lambda_8)
  %call820 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call821 = call i64 @axm_int_to_i64(i64 %call818)
  %call822 = call ptr @axm_segtree_new(i64 %call821, ptr %call819, i64 %call820)
  store ptr %call822, ptr %a823
  %ld824 = load ptr, ptr %a823
  %call825 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call826 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call827 = call i64 @axm_int_to_i64(i64 %call825)
  call void @axm_segtree_set(ptr %ld824, i64 %call827, i64 %call826)
  %ld828 = load ptr, ptr %a823
  %call829 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call830 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call831 = call i64 @axm_int_to_i64(i64 %call829)
  call void @axm_segtree_set(ptr %ld828, i64 %call831, i64 %call830)
  %ld832 = load ptr, ptr %a823
  %call833 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call834 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call835 = call i64 @axm_int_to_i64(i64 %call833)
  call void @axm_segtree_set(ptr %ld832, i64 %call835, i64 %call834)
  %ld836 = load ptr, ptr %a823
  %call837 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call838 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call839 = call i64 @axm_int_to_i64(i64 %call837)
  %call840 = call i64 @axm_int_to_i64(i64 %call838)
  %call841 = call i64 @axm_segtree_fold(ptr %ld836, i64 %call839, i64 %call840)
  %call842 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call842, i64 %call841)
  %call843 = call ptr @axm_sb_finish(ptr %call842)
  call void @axm_print_str(ptr %call843)
  call void @axm_print_str(ptr @axm_str_5)
  %call844 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call845 = call i64 @axm_int_to_i64(i64 %call844)
  %call846 = call ptr @axm_fenwick_new(i64 %call845)
  store ptr %call846, ptr %a847
  %ld848 = load ptr, ptr %a847
  %call849 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call850 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call851 = call i64 @axm_int_to_i64(i64 %call849)
  call void @axm_bit_add_i64(ptr %ld848, i64 %call851, i64 %call850)
  %ld852 = load ptr, ptr %a847
  %call853 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call854 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call855 = call i64 @axm_int_to_i64(i64 %call853)
  call void @axm_bit_add_i64(ptr %ld852, i64 %call855, i64 %call854)
  %ld856 = load ptr, ptr %a847
  %call857 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call858 = call i64 @axm_int_to_i64(i64 %call857)
  %call859 = call i64 @axm_bit_sum_i64(ptr %ld856, i64 %call858)
  %call860 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call860, i64 %call859)
  %call861 = call ptr @axm_sb_finish(ptr %call860)
  call void @axm_print_str(ptr %call861)
  call void @axm_print_str(ptr @axm_str_5)
  %call862 = call i64 @axm_int_from_str(ptr @axm_str_21)
  %call863 = call i64 @axm_int_to_i64(i64 %call862)
  %call864 = call ptr @axm_graph_new(i64 %call863)
  store ptr %call864, ptr %a865
  %ld866 = load ptr, ptr %a865
  %call867 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call868 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call869 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call870 = call i64 @axm_int_to_i64(i64 %call867)
  %call871 = call i64 @axm_int_to_i64(i64 %call868)
  %call872 = call i64 @axm_int_to_i64(i64 %call869)
  call void @axm_graph_set_edge(ptr %ld866, i64 %call870, i64 %call871, i64 %call872)
  %ld873 = load ptr, ptr %a865
  %call874 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call875 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call876 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call877 = call i64 @axm_int_to_i64(i64 %call874)
  %call878 = call i64 @axm_int_to_i64(i64 %call875)
  %call879 = call i64 @axm_int_to_i64(i64 %call876)
  call void @axm_graph_set_edge(ptr %ld873, i64 %call877, i64 %call878, i64 %call879)
  %ld880 = load ptr, ptr %a865
  %call881 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call882 = call i64 @axm_int_from_str(ptr @axm_str_20)
  %call883 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call884 = call i64 @axm_int_to_i64(i64 %call881)
  %call885 = call i64 @axm_int_to_i64(i64 %call882)
  %call886 = call i64 @axm_int_to_i64(i64 %call883)
  call void @axm_graph_set_edge(ptr %ld880, i64 %call884, i64 %call885, i64 %call886)
  %ld887 = load ptr, ptr %a865
  %call888 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call889 = call i64 @axm_int_to_i64(i64 %call888)
  %call890 = call ptr @axm_bfs(ptr %ld887, i64 %call889)
  %call891 = call ptr @axm_sb_new()
  %cast892 = ptrtoint ptr %call890 to i64
  call void @axm_tf_5(ptr %call891, i64 %cast892)
  %call893 = call ptr @axm_sb_finish(ptr %call891)
  call void @axm_print_str(ptr %call893)
  call void @axm_print_str(ptr @axm_str_5)
  %ld894 = load ptr, ptr %a865
  %call895 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call896 = call i64 @axm_int_to_i64(i64 %call895)
  %call897 = call ptr @axm_dfs(ptr %ld894, i64 %call896)
  %call898 = call ptr @axm_sb_new()
  %cast899 = ptrtoint ptr %call897 to i64
  call void @axm_tf_5(ptr %call898, i64 %cast899)
  %call900 = call ptr @axm_sb_finish(ptr %call898)
  call void @axm_print_str(ptr %call900)
  call void @axm_print_str(ptr @axm_str_5)
  %ld901 = load ptr, ptr %a865
  %call902 = call i64 @axm_int_from_str(ptr @axm_str_31)
  %call903 = call i64 @axm_int_to_i64(i64 %call902)
  %call904 = call ptr @axm_dijkstra(ptr %ld901, i64 %call903)
  %call905 = call ptr @axm_sb_new()
  %cast906 = ptrtoint ptr %call904 to i64
  call void @axm_tf_28(ptr %call905, i64 %cast906)
  %call907 = call ptr @axm_sb_finish(ptr %call905)
  call void @axm_print_str(ptr %call907)
  call void @axm_print_str(ptr @axm_str_5)
  %ld908 = load ptr, ptr %a865
  %call909 = call ptr @axm_topo_sort(ptr %ld908)
  %call910 = call ptr @axm_sb_new()
  %cast911 = ptrtoint ptr %call909 to i64
  call void @axm_tf_29(ptr %call910, i64 %cast911)
  %call912 = call ptr @axm_sb_finish(ptr %call910)
  call void @axm_print_str(ptr %call912)
  call void @axm_print_str(ptr @axm_str_5)
  %ld913 = load ptr, ptr %a865
  %call914 = call ptr @axm_scc(ptr %ld913)
  %call915 = call ptr @axm_sb_new()
  %cast916 = ptrtoint ptr %call914 to i64
  call void @axm_tf_25(ptr %call915, i64 %cast916)
  %call917 = call ptr @axm_sb_finish(ptr %call915)
  call void @axm_print_str(ptr %call917)
  call void @axm_print_str(ptr @axm_str_5)
  ret i32 0
match_case799:
  %call801 = call i64 @axm_opt_get(ptr %ld796)
  store i64 %call801, ptr %a802
  %ld803 = load i64, ptr %a802
  store i64 %ld803, ptr %a794
  br label %match_end795
match_next800:
  %ld804 = load ptr, ptr %a793
  %call805 = call i64 @axm_opt_is_some(ptr %ld804)
  %cmp806 = icmp eq i64 %call805, 0
  br i1 %cmp806, label %match_case807, label %match_next808
match_case807:
  %call809 = call i64 @axm_int_from_str(ptr @axm_str_31)
  store i64 %call809, ptr %a794
  br label %match_end795
match_next808:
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
