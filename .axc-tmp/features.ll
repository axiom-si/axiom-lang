; AXIOM annotations: {"ok":true,"count":0,"annotations":[]}
; ModuleID = 'features'
source_filename = "test/Valid/features.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_g_limit = internal global i64 zeroinitializer
@axm_str_3 = internal unnamed_addr constant [3 x i8] c"ok\00"
@axm_str_4 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c"1\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"0\00"
@axm_str_7 = internal unnamed_addr constant [25 x i8] c"match: no clause matched\00"
@axm_str_8 = internal unnamed_addr constant [5 x i8] c"1000\00"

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

define internal void @axm_fn_main() {
entry:
  call void @axm_print_str(ptr @axm_str_3)
  call void @axm_print_str(ptr @axm_str_4)
  ret void
}


define internal i64 @axm_fn_eval_opt(ptr %p0) {
entry:
  %a12 = alloca i64
  %a4 = alloca i64
  %a3 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  store ptr %ld2, ptr %a3
  %ld6 = load ptr, ptr %a3
  %call7 = call i64 @axm_opt_is_some(ptr %ld6)
  %cmp8 = icmp ne i64 %call7, 0
  br i1 %cmp8, label %match_case9, label %match_next10
match_end5:
  %ld22 = load i64, ptr %a4
  ret i64 %ld22
match_case9:
  %call11 = call i64 @axm_opt_get(ptr %ld6)
  store i64 %call11, ptr %a12
  %ld13 = load i64, ptr %a12
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_5)
  %call15 = call i64 @axm_int_add(i64 %ld13, i64 %call14)
  store i64 %call15, ptr %a4
  br label %match_end5
match_next10:
  %ld16 = load ptr, ptr %a3
  %call17 = call i64 @axm_opt_is_some(ptr %ld16)
  %cmp18 = icmp eq i64 %call17, 0
  br i1 %cmp18, label %match_case19, label %match_next20
match_case19:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_6)
  store i64 %call21, ptr %a4
  br label %match_end5
match_next20:
  call void @axm_trap(ptr @axm_str_7)
  unreachable
}


define internal i64 @axm_fn_sum_to(i64 %p0) {
entry:
  %a23 = alloca i64
  %a11 = alloca i64
  %a5 = alloca i64
  %a3 = alloca i64
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_6)
  store i64 %call2, ptr %a3
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_6)
  store i64 %call4, ptr %a5
  br label %loop_header6
loop_header6:
  %ld7 = load i64, ptr %a3
  %ld8 = load i64, ptr %a1
  %call9 = call i64 @axm_int_eq(i64 %ld7, i64 %ld8)
  %cmp10 = icmp ne i64 %call9, 0
  br i1 %cmp10, label %then12, label %else13
then12:
  %ld15 = load i64, ptr %a5
  store i64 %ld15, ptr %a11
  br label %ifend14
else13:
  %ld16 = load i64, ptr %a3
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_5)
  %call18 = call i64 @axm_int_add(i64 %ld16, i64 %call17)
  %ld19 = load i64, ptr %a5
  %ld20 = load i64, ptr %a3
  %call21 = call i64 @axm_int_add(i64 %ld19, i64 %ld20)
  store i64 %call18, ptr %a3
  store i64 %call21, ptr %a5
  br label %loop_header6
ifend14:
  %ld22 = load i64, ptr %a11
  store i64 %ld22, ptr %a23
  br label %loop_exit24
loop_exit24:
  %ld25 = load i64, ptr %a23
  ret i64 %ld25
}


define internal ptr @axm_fn_process(ptr %p0) {
entry:
  %a15 = alloca i64
  %a7 = alloca i64
  %a5 = alloca ptr
  %a3 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  store ptr %call2, ptr %a3
  %ld4 = load ptr, ptr %a1
  store ptr %ld4, ptr %a5
  %call6 = call i64 @axm_vec_len(ptr %ld4)
  store i64 0, ptr %a7
  br label %iter_hdr8
iter_hdr8:
  %ld11 = load i64, ptr %a7
  %cmp12 = icmp slt i64 %ld11, %call6
  br i1 %cmp12, label %iter_body9, label %iter_exit10
iter_body9:
  %ld13 = load ptr, ptr %a5
  %call14 = call i64 @axm_vec_at(ptr %ld13, i64 %ld11)
  store i64 %call14, ptr %a15
  %ld16 = load i64, ptr %a15
  %ld17 = load i64, ptr %a15
  %call18 = call i64 @axm_int_mul(i64 %ld16, i64 %ld17)
  %ld19 = load ptr, ptr %a3
  call void @axm_vec_push(ptr %ld19, i64 %call18)
  %ld20 = load i64, ptr %a7
  %bin21 = add i64 %ld20, 1
  store i64 %bin21, ptr %a7
  br label %iter_hdr8
iter_exit10:
  %ld22 = load ptr, ptr %a3
  ret ptr %ld22
}


declare void @axm_print_str(ptr)

declare i64 @axm_opt_is_some(ptr)

declare i64 @axm_opt_get(ptr)

declare i64 @axm_int_from_str(ptr)

declare i64 @axm_int_add(i64, i64)

declare void @axm_trap(ptr)

declare i64 @axm_int_eq(i64, i64)

declare ptr @axm_vec_new(i64)

declare i64 @axm_vec_len(ptr)

declare i64 @axm_vec_at(ptr, i64)

declare i64 @axm_int_mul(i64, i64)

declare void @axm_vec_push(ptr, i64)

define dso_local i32 @main() {
entry:
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call1, ptr @axm_g_limit
  call void @axm_fn_main()
  ret i32 0
}

