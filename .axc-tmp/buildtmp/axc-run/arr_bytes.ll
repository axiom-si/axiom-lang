; AXIOM annotations: {"ok":true,"count":0,"annotations":[]}
; ModuleID = 'arr_bytes'
source_filename = "G:\\axiom-lang\\test\\tmp_v1_checks\\arr_bytes.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_str_3 = internal unnamed_addr constant [2 x i8] c"3\00"
@axm_str_4 = internal unnamed_addr constant [2 x i8] c"7\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c"1\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_7 = internal unnamed_addr constant [2 x i8] c"2\00"
@axm_str_8 = internal unnamed_addr constant [2 x i8] c"9\00"
@axm_str_9 = internal unnamed_addr constant [2 x i8] c"A\00"
@axm_str_10 = internal unnamed_addr constant [2 x i8] c"0\00"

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
  %a36 = alloca ptr
  %a15 = alloca ptr
  %a6 = alloca i64
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_4)
  %call3 = call i64 @axm_int_to_i64(i64 %call1)
  %bin4 = mul i64 %call3, 8
  %call5 = call ptr @axm_arr_new(i64 %bin4, i64 %call3, i64 8)
  store i64 0, ptr %a6
  br label %arr_hdr7
arr_hdr7:
  %ld10 = load i64, ptr %a6
  %cmp11 = icmp slt i64 %ld10, %call3
  br i1 %cmp11, label %arr_body8, label %arr_done9
arr_body8:
  %ld12 = load i64, ptr %a6
  %gep13 = getelementptr inbounds i64, ptr %call5, i64 %ld12
  store i64 %call2, ptr %gep13
  %bin14 = add i64 %ld12, 1
  store i64 %bin14, ptr %a6
  br label %arr_hdr7
arr_done9:
  store ptr %call5, ptr %a15
  %ld16 = load ptr, ptr %a15
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_5)
  %call18 = call i64 @axm_int_to_index(i64 %call17)
  call void @axm_arr_check(ptr %ld16, i64 %call18, i64 8)
  %gep19 = getelementptr inbounds i64, ptr %ld16, i64 %call18
  %ld20 = load i64, ptr %gep19
  %call21 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call21, i64 %ld20)
  %call22 = call ptr @axm_sb_finish(ptr %call21)
  call void @axm_print_str(ptr %call22)
  call void @axm_print_str(ptr @axm_str_6)
  %ld23 = load ptr, ptr %a15
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  call void @axm_arr_check(ptr %ld23, i64 %call25, i64 8)
  %gep26 = getelementptr inbounds i64, ptr %ld23, i64 %call25
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call27, ptr %gep26
  %ld28 = load ptr, ptr %a15
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call30 = call i64 @axm_int_to_index(i64 %call29)
  call void @axm_arr_check(ptr %ld28, i64 %call30, i64 8)
  %gep31 = getelementptr inbounds i64, ptr %ld28, i64 %call30
  %ld32 = load i64, ptr %gep31
  %call33 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call33, i64 %ld32)
  %call34 = call ptr @axm_sb_finish(ptr %call33)
  call void @axm_print_str(ptr %call34)
  call void @axm_print_str(ptr @axm_str_6)
  %call35 = call ptr @axm_str_to_bytes(ptr @axm_str_9)
  store ptr %call35, ptr %a36
  %ld37 = load ptr, ptr %a36
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_10)
  %call39 = call i64 @axm_int_to_index(i64 %call38)
  %call40 = call i64 @axm_bytes_get_u8(ptr %ld37, i64 %call39)
  %call41 = call i64 @axm_int_from_i64(i64 %call40)
  %call42 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call42, i64 %call41)
  %call43 = call ptr @axm_sb_finish(ptr %call42)
  call void @axm_print_str(ptr %call43)
  call void @axm_print_str(ptr @axm_str_6)
  ret i32 0
}


declare i64 @axm_int_from_str(ptr)

declare i64 @axm_int_to_i64(i64)

declare ptr @axm_arr_new(i64, i64, i64)

declare i64 @axm_int_to_index(i64)

declare void @axm_arr_check(ptr, i64, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare void @axm_print_str(ptr)

declare ptr @axm_str_to_bytes(ptr)

declare i64 @axm_bytes_get_u8(ptr, i64)
