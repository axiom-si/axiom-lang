; AXIOM annotations: {"ok":true,"count":0,"annotations":[]}
; ModuleID = 'f1'
source_filename = ".axc-tmp/f1.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_str_3 = internal unnamed_addr constant [2 x i8] c"1\00"
@axm_str_4 = internal unnamed_addr constant [2 x i8] c"2\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"0\00"
@axm_str_7 = internal unnamed_addr constant [2 x i8] c"5\00"
@axm_str_8 = internal unnamed_addr constant [2 x i8] c"3\00"
@axm_str_9 = internal unnamed_addr constant [3 x i8] c"10\00"
@axm_str_10 = internal unnamed_addr constant [3 x i8] c"-1\00"
@axm_str_11 = internal unnamed_addr constant [2 x i8] c"a\00"
@axm_str_12 = internal unnamed_addr constant [2 x i8] c"b\00"
@axm_str_13 = internal unnamed_addr constant [2 x i8] c"7\00"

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

define internal i64 @axm_fn_main() {
entry:
  %a29 = alloca i64
  %a21 = alloca i64
  %a19 = alloca ptr
  %a12 = alloca i64
  %a4 = alloca ptr
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call3 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call3, i64 0, i64 %call1)
  call void @axm_tuple_set(ptr %call3, i64 1, i64 %call2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_tuple_get(ptr %ld5, i64 0)
  %ld7 = load ptr, ptr %a4
  %call8 = call i64 @axm_tuple_get(ptr %ld7, i64 1)
  %call9 = call i64 @axm_int_add(i64 %call6, i64 %call8)
  %call10 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call10, i64 %call9)
  %call11 = call ptr @axm_sb_finish(ptr %call10)
  call void @axm_print_str(ptr %call11)
  call void @axm_print_str(ptr @axm_str_5)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_6)
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i64 @axm_int_from_i64(i64 0)
  %call17 = call i64 @axm_int_from_i64(i64 1)
  %call18 = call ptr @axm_range(i64 %call14, i64 %call15, i64 %call17)
  store ptr %call18, ptr %a19
  %call20 = call i64 @axm_vec_len(ptr %call18)
  store i64 0, ptr %a21
  br label %iter_hdr22
block_exit13:
  %ld42 = load i64, ptr %a12
  %call43 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call43, i64 %ld42)
  %call44 = call ptr @axm_sb_finish(ptr %call43)
  call void @axm_print_str(ptr %call44)
  call void @axm_print_str(ptr @axm_str_5)
  call void @axm_print_str(ptr @axm_str_11)
  call void @axm_print_str(ptr @axm_str_12)
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_13)
  %call46 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call46, i64 %call45)
  %call47 = call ptr @axm_sb_finish(ptr %call46)
  call void @axm_print_str(ptr %call47)
  call void @axm_print_str(ptr @axm_str_5)
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_6)
  ret i64 %call48
iter_hdr22:
  %ld25 = load i64, ptr %a21
  %cmp26 = icmp slt i64 %ld25, %call20
  br i1 %cmp26, label %iter_body23, label %iter_exit24
iter_body23:
  %ld27 = load ptr, ptr %a19
  %call28 = call i64 @axm_vec_at(ptr %ld27, i64 %ld25)
  store i64 %call28, ptr %a29
  %ld30 = load i64, ptr %a29
  %call31 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call32 = call i64 @axm_int_eq(i64 %ld30, i64 %call31)
  %cmp33 = icmp ne i64 %call32, 0
  br i1 %cmp33, label %when_then34, label %when_end35
iter_exit24:
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_10)
  store i64 %call41, ptr %a12
  br label %block_exit13
when_then34:
  %ld36 = load i64, ptr %a29
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call38 = call i64 @axm_int_mul(i64 %ld36, i64 %call37)
  store i64 %call38, ptr %a12
  br label %block_exit13
when_end35:
  %ld39 = load i64, ptr %a21
  %bin40 = add i64 %ld39, 1
  store i64 %bin40, ptr %a21
  br label %iter_hdr22
}


declare i64 @axm_int_from_str(ptr)

declare ptr @axm_tuple_new(i64)

declare void @axm_tuple_set(ptr, i64, i64)

declare i64 @axm_tuple_get(ptr, i64)

declare i64 @axm_int_add(i64, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare void @axm_print_str(ptr)

declare ptr @axm_range(i64, i64, i64)

declare i64 @axm_vec_len(ptr)

declare i64 @axm_vec_at(ptr, i64)

declare i64 @axm_int_eq(i64, i64)

declare i64 @axm_int_mul(i64, i64)

define dso_local i32 @main() {
entry:
  %call1 = call i64 @axm_fn_main()
  %call2 = call i64 @axm_int_to_i64(i64 %call1)
  %cast3 = trunc i64 %call2 to i32
  ret i32 %cast3
}


declare i64 @axm_int_to_i64(i64)
