; AXIOM annotations: {"ok":true,"count":0,"annotations":[]}
; ModuleID = 'rat'
source_filename = "g:\\axiom-lang\\.axc-tmp\\buildtmp\\axm-oracle-jdckn6\\rat.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_str_3 = internal unnamed_addr constant [2 x i8] c"1\00"
@axm_str_4 = internal unnamed_addr constant [2 x i8] c"3\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"6\00"
@axm_str_7 = internal unnamed_addr constant [2 x i8] c"4\00"
@axm_str_8 = internal unnamed_addr constant [2 x i8] c"2\00"
@axm_str_9 = internal unnamed_addr constant [2 x i8] c"8\00"
@axm_str_10 = internal unnamed_addr constant [2 x i8] c"7\00"
@axm_str_11 = internal unnamed_addr constant [2 x i8] c"5\00"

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
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call3 = call i64 @axm_rat_from_int(i64 %call1)
  %call4 = call i64 @axm_rat_from_int(i64 %call2)
  %call5 = call i64 @axm_rat_div(i64 %call3, i64 %call4)
  %call6 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call6, i64 %call5)
  %call7 = call ptr @axm_sb_finish(ptr %call6)
  call void @axm_print_str(ptr %call7)
  call void @axm_print_str(ptr @axm_str_5)
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call10 = call i64 @axm_rat_from_int(i64 %call8)
  %call11 = call i64 @axm_rat_from_int(i64 %call9)
  %call12 = call i64 @axm_rat_div(i64 %call10, i64 %call11)
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_6)
  %call15 = call i64 @axm_rat_from_int(i64 %call13)
  %call16 = call i64 @axm_rat_from_int(i64 %call14)
  %call17 = call i64 @axm_rat_div(i64 %call15, i64 %call16)
  %call18 = call i64 @axm_rat_add(i64 %call12, i64 %call17)
  %call19 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call19, i64 %call18)
  %call20 = call ptr @axm_sb_finish(ptr %call19)
  call void @axm_print_str(ptr %call20)
  call void @axm_print_str(ptr @axm_str_5)
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call23 = call i64 @axm_rat_from_int(i64 %call21)
  %call24 = call i64 @axm_rat_from_int(i64 %call22)
  %call25 = call i64 @axm_rat_div(i64 %call23, i64 %call24)
  %call26 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call26, i64 %call25)
  %call27 = call ptr @axm_sb_finish(ptr %call26)
  call void @axm_print_str(ptr %call27)
  call void @axm_print_str(ptr @axm_str_5)
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call30 = call i64 @axm_rat_from_int(i64 %call28)
  %call31 = call i64 @axm_rat_from_int(i64 %call29)
  %call32 = call i64 @axm_rat_div(i64 %call30, i64 %call31)
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call35 = call i64 @axm_rat_from_int(i64 %call33)
  %call36 = call i64 @axm_rat_from_int(i64 %call34)
  %call37 = call i64 @axm_rat_div(i64 %call35, i64 %call36)
  %call38 = call i64 @axm_rat_mul(i64 %call32, i64 %call37)
  %call39 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call39, i64 %call38)
  %call40 = call ptr @axm_sb_finish(ptr %call39)
  call void @axm_print_str(ptr %call40)
  call void @axm_print_str(ptr @axm_str_5)
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call43 = call i64 @axm_rat_from_int(i64 %call41)
  %call44 = call i64 @axm_rat_from_int(i64 %call42)
  %call45 = call i64 @axm_rat_div(i64 %call43, i64 %call44)
  %call46 = call double @axm_rat_to_f64(i64 %call45)
  %call47 = call ptr @axm_sb_new()
  %cast48 = bitcast double %call46 to i64
  call void @axm_tf_2(ptr %call47, i64 %cast48)
  %call49 = call ptr @axm_sb_finish(ptr %call47)
  call void @axm_print_str(ptr %call49)
  call void @axm_print_str(ptr @axm_str_5)
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_10)
  %call51 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call52 = call i64 @axm_rat_from_int(i64 %call50)
  %call53 = call i64 @axm_rat_from_int(i64 %call51)
  %call54 = call i64 @axm_rat_div(i64 %call52, i64 %call53)
  %call55 = call i64 @axm_rat_floor(i64 %call54)
  %call56 = call ptr @axm_sb_new()
  call void @axm_tf_3(ptr %call56, i64 %call55)
  %call57 = call ptr @axm_sb_finish(ptr %call56)
  call void @axm_print_str(ptr %call57)
  call void @axm_print_str(ptr @axm_str_5)
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_10)
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call60 = call i64 @axm_rat_from_int(i64 %call58)
  %call61 = call i64 @axm_rat_from_int(i64 %call59)
  %call62 = call i64 @axm_rat_div(i64 %call60, i64 %call61)
  %call63 = call i64 @axm_rat_ceil(i64 %call62)
  %call64 = call ptr @axm_sb_new()
  call void @axm_tf_3(ptr %call64, i64 %call63)
  %call65 = call ptr @axm_sb_finish(ptr %call64)
  call void @axm_print_str(ptr %call65)
  call void @axm_print_str(ptr @axm_str_5)
  %call66 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call67 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call68 = call i64 @axm_rat_from_int(i64 %call66)
  %call69 = call i64 @axm_rat_from_int(i64 %call67)
  %call70 = call i64 @axm_rat_div(i64 %call68, i64 %call69)
  %call71 = call i64 @axm_rat_round(i64 %call70)
  %call72 = call ptr @axm_sb_new()
  call void @axm_tf_3(ptr %call72, i64 %call71)
  %call73 = call ptr @axm_sb_finish(ptr %call72)
  call void @axm_print_str(ptr %call73)
  call void @axm_print_str(ptr @axm_str_5)
  ret i32 0
}


declare i64 @axm_int_from_str(ptr)

declare i64 @axm_rat_from_int(i64)

declare i64 @axm_rat_div(i64, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_rat(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_rat(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare void @axm_print_str(ptr)

declare i64 @axm_rat_add(i64, i64)

declare i64 @axm_rat_mul(i64, i64)

declare double @axm_rat_to_f64(i64)

define internal void @axm_tf_2(ptr %sb, i64 %w) {
entry:
  %cast1 = bitcast i64 %w to double
  %call2 = call ptr @axm_str_f64(double %cast1)
  call void @axm_sb_add_str(ptr %sb, ptr %call2)
  ret void
}


declare ptr @axm_str_f64(double)

declare void @axm_sb_add_str(ptr, ptr)

declare i64 @axm_rat_floor(i64)

define internal void @axm_tf_3(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare i64 @axm_rat_ceil(i64)

declare i64 @axm_rat_round(i64)
