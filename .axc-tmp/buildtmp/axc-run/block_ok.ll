; AXIOM annotations: {"ok":true,"count":0,"annotations":[]}
; ModuleID = 'block_ok'
source_filename = "G:\\axiom-lang\\test\\_tmp_v2forms\\block_ok.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_str_3 = internal unnamed_addr constant [2 x i8] c"0\00"
@axm_str_4 = internal unnamed_addr constant [3 x i8] c"-1\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c"5\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"3\00"
@axm_str_7 = internal unnamed_addr constant [2 x i8] c"9\00"
@axm_str_8 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_9 = internal unnamed_addr constant [2 x i8] c"7\00"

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

define internal i64 @axm_fn_find_first(ptr %p0, i64 %p1) {
entry:
  %a22 = alloca i64
  %a14 = alloca i64
  %a12 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  %call9 = call i64 @axm_int_from_i64(i64 0)
  %call10 = call i64 @axm_int_from_i64(i64 1)
  %call11 = call ptr @axm_range(i64 %call5, i64 %call8, i64 %call10)
  store ptr %call11, ptr %a12
  %call13 = call i64 @axm_vec_len(ptr %call11)
  store i64 0, ptr %a14
  br label %iter_hdr15
block_exit4:
  %ld36 = load i64, ptr %a3
  ret i64 %ld36
iter_hdr15:
  %ld18 = load i64, ptr %a14
  %cmp19 = icmp slt i64 %ld18, %call13
  br i1 %cmp19, label %iter_body16, label %iter_exit17
iter_body16:
  %ld20 = load ptr, ptr %a12
  %call21 = call i64 @axm_vec_at(ptr %ld20, i64 %ld18)
  store i64 %call21, ptr %a22
  %ld23 = load ptr, ptr %a1
  %ld24 = load i64, ptr %a22
  %call25 = call i64 @axm_int_to_index(i64 %ld24)
  %call26 = call i64 @axm_vec_at(ptr %ld23, i64 %call25)
  %ld27 = load i64, ptr %a2
  %call28 = call i64 @axm_int_eq(i64 %call26, i64 %ld27)
  %cmp29 = icmp ne i64 %call28, 0
  br i1 %cmp29, label %when_then30, label %when_end31
iter_exit17:
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_4)
  store i64 %call35, ptr %a3
  br label %block_exit4
when_then30:
  %ld32 = load i64, ptr %a22
  store i64 %ld32, ptr %a3
  br label %block_exit4
when_end31:
  %ld33 = load i64, ptr %a14
  %bin34 = add i64 %ld33, 1
  store i64 %bin34, ptr %a14
  br label %iter_hdr15
}


declare i64 @axm_int_from_str(ptr)

declare i64 @axm_vec_len(ptr)

declare ptr @axm_range(i64, i64, i64)

declare i64 @axm_vec_at(ptr, i64)

declare i64 @axm_int_to_index(i64)

declare i64 @axm_int_eq(i64, i64)

define dso_local i32 @main() {
entry:
  %call1 = call ptr @axm_vec_new(i64 0)
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_5)
  call void @axm_vec_push(ptr %call1, i64 %call2)
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call1, i64 %call3)
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %call1, i64 %call4)
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call i64 @axm_fn_find_first(ptr %call1, i64 %call5)
  %call7 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call7, i64 %call6)
  %call8 = call ptr @axm_sb_finish(ptr %call7)
  call void @axm_print_str(ptr %call8)
  call void @axm_print_str(ptr @axm_str_8)
  %call9 = call ptr @axm_vec_new(i64 0)
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_5)
  call void @axm_vec_push(ptr %call9, i64 %call10)
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_vec_push(ptr %call9, i64 %call11)
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %call9, i64 %call12)
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call14 = call i64 @axm_fn_find_first(ptr %call9, i64 %call13)
  %call15 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call15, i64 %call14)
  %call16 = call ptr @axm_sb_finish(ptr %call15)
  call void @axm_print_str(ptr %call16)
  call void @axm_print_str(ptr @axm_str_8)
  ret i32 0
}


declare ptr @axm_vec_new(i64)

declare void @axm_vec_push(ptr, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare void @axm_print_str(ptr)
