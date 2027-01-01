; AXIOM annotations: {"ok":true,"count":0,"annotations":[]}
; ModuleID = 'data_adt'
source_filename = "G:\\axiom-lang\\test\\tmp_v1_checks\\data_adt.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_str_3 = internal unnamed_addr constant [25 x i8] c"match: no clause matched\00"
@axm_str_4 = internal unnamed_addr constant [6 x i8] c"E1007\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c"2\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"3\00"
@axm_str_7 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_8 = internal unnamed_addr constant [2 x i8] c"1\00"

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

define internal i64 @axm_fn_ev(ptr %p0) {
entry:
  %a60 = alloca ptr
  %a49 = alloca i1
  %a40 = alloca ptr
  %a37 = alloca ptr
  %a23 = alloca i1
  %a18 = alloca i64
  %a9 = alloca i1
  %a4 = alloca i64
  %a3 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  store ptr %ld2, ptr %a3
  %ld6 = load ptr, ptr %a3
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 0)
  %cmp8 = icmp eq i64 %call7, 0
  store i1 false, ptr %a9
  br i1 %cmp8, label %pcond_match10, label %pcond_end11
match_end5:
  %ld64 = load i64, ptr %a4
  ret i64 %ld64
pcond_match10:
  %call12 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  %bin13 = and i1 true, true
  store i1 %bin13, ptr %a9
  br label %pcond_end11
pcond_end11:
  %ld14 = load i1, ptr %a9
  br i1 %ld14, label %match_case15, label %match_next16
match_case15:
  %call17 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  store i64 %call17, ptr %a18
  %ld19 = load i64, ptr %a18
  store i64 %ld19, ptr %a4
  br label %match_end5
match_next16:
  %ld20 = load ptr, ptr %a3
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cmp22 = icmp eq i64 %call21, 1
  store i1 false, ptr %a23
  br i1 %cmp22, label %pcond_match24, label %pcond_end25
pcond_match24:
  %call26 = call i64 @axm_tuple_get(ptr %ld20, i64 1)
  %cast27 = inttoptr i64 %call26 to ptr
  %bin28 = and i1 true, true
  %call29 = call i64 @axm_tuple_get(ptr %ld20, i64 2)
  %cast30 = inttoptr i64 %call29 to ptr
  %bin31 = and i1 %bin28, true
  store i1 %bin31, ptr %a23
  br label %pcond_end25
pcond_end25:
  %ld32 = load i1, ptr %a23
  br i1 %ld32, label %match_case33, label %match_next34
match_case33:
  %call35 = call i64 @axm_tuple_get(ptr %ld20, i64 1)
  %cast36 = inttoptr i64 %call35 to ptr
  store ptr %cast36, ptr %a37
  %call38 = call i64 @axm_tuple_get(ptr %ld20, i64 2)
  %cast39 = inttoptr i64 %call38 to ptr
  store ptr %cast39, ptr %a40
  %ld41 = load ptr, ptr %a37
  %call42 = call i64 @axm_fn_ev(ptr %ld41)
  %ld43 = load ptr, ptr %a40
  %call44 = call i64 @axm_fn_ev(ptr %ld43)
  %call45 = call i64 @axm_int_add(i64 %call42, i64 %call44)
  store i64 %call45, ptr %a4
  br label %match_end5
match_next34:
  %ld46 = load ptr, ptr %a3
  %call47 = call i64 @axm_tuple_get(ptr %ld46, i64 0)
  %cmp48 = icmp eq i64 %call47, 2
  store i1 false, ptr %a49
  br i1 %cmp48, label %pcond_match50, label %pcond_end51
pcond_match50:
  %call52 = call i64 @axm_tuple_get(ptr %ld46, i64 1)
  %cast53 = inttoptr i64 %call52 to ptr
  %bin54 = and i1 true, true
  store i1 %bin54, ptr %a49
  br label %pcond_end51
pcond_end51:
  %ld55 = load i1, ptr %a49
  br i1 %ld55, label %match_case56, label %match_next57
match_case56:
  %call58 = call i64 @axm_tuple_get(ptr %ld46, i64 1)
  %cast59 = inttoptr i64 %call58 to ptr
  store ptr %cast59, ptr %a60
  %ld61 = load ptr, ptr %a60
  %call62 = call i64 @axm_fn_ev(ptr %ld61)
  %call63 = call i64 @axm_int_neg(i64 %call62)
  store i64 %call63, ptr %a4
  br label %match_end5
match_next57:
  call void @axm_trap_code(ptr @axm_str_4, ptr @axm_str_3)
  unreachable
}


declare i64 @axm_tuple_get(ptr, i64)

declare i64 @axm_int_add(i64, i64)

declare i64 @axm_int_neg(i64)

declare void @axm_trap_code(ptr, ptr)

define dso_local i32 @main() {
entry:
  %a62 = alloca i1
  %a52 = alloca i1
  %a42 = alloca i1
  %a37 = alloca i64
  %a36 = alloca ptr
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_5)
  %call2 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call2, i64 0, i64 0)
  call void @axm_tuple_set(ptr %call2, i64 1, i64 %call1)
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_6)
  %call4 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call4, i64 0, i64 0)
  call void @axm_tuple_set(ptr %call4, i64 1, i64 %call3)
  %call5 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call5, i64 0, i64 2)
  %cast6 = ptrtoint ptr %call4 to i64
  call void @axm_tuple_set(ptr %call5, i64 1, i64 %cast6)
  %call7 = call ptr @axm_tuple_new(i64 3)
  call void @axm_tuple_set(ptr %call7, i64 0, i64 1)
  %cast8 = ptrtoint ptr %call2 to i64
  call void @axm_tuple_set(ptr %call7, i64 1, i64 %cast8)
  %cast9 = ptrtoint ptr %call5 to i64
  call void @axm_tuple_set(ptr %call7, i64 2, i64 %cast9)
  %call10 = call i64 @axm_fn_ev(ptr %call7)
  %call11 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call11, i64 %call10)
  %call12 = call ptr @axm_sb_finish(ptr %call11)
  call void @axm_print_str(ptr %call12)
  call void @axm_print_str(ptr @axm_str_7)
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_5)
  %call14 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call14, i64 0, i64 0)
  call void @axm_tuple_set(ptr %call14, i64 1, i64 %call13)
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_5)
  %call16 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call16, i64 0, i64 0)
  call void @axm_tuple_set(ptr %call16, i64 1, i64 %call15)
  %cast17 = ptrtoint ptr %call14 to i64
  %cast18 = ptrtoint ptr %call16 to i64
  %call19 = call i64 @axm_te_2(ptr null, i64 %cast17, i64 %cast18)
  %cmp20 = icmp ne i64 %call19, 0
  %call21 = call ptr @axm_sb_new()
  %cast22 = zext i1 %cmp20 to i64
  call void @axm_tf_3(ptr %call21, i64 %cast22)
  %call23 = call ptr @axm_sb_finish(ptr %call21)
  call void @axm_print_str(ptr %call23)
  call void @axm_print_str(ptr @axm_str_7)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call25 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call25, i64 0, i64 0)
  call void @axm_tuple_set(ptr %call25, i64 1, i64 %call24)
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_5)
  %call27 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call27, i64 0, i64 0)
  call void @axm_tuple_set(ptr %call27, i64 1, i64 %call26)
  %cast28 = ptrtoint ptr %call25 to i64
  %cast29 = ptrtoint ptr %call27 to i64
  %call30 = call i64 @axm_tc_4(ptr null, i64 %cast28, i64 %cast29)
  %cast31 = trunc i64 %call30 to i32
  %call32 = call ptr @axm_sb_new()
  %cast33 = zext i32 %cast31 to i64
  call void @axm_tf_5(ptr %call32, i64 %cast33)
  %call34 = call ptr @axm_sb_finish(ptr %call32)
  call void @axm_print_str(ptr %call34)
  call void @axm_print_str(ptr @axm_str_7)
  %call35 = call ptr @axm_tuple_new(i64 1)
  call void @axm_tuple_set(ptr %call35, i64 0, i64 1)
  store ptr %call35, ptr %a36
  %ld39 = load ptr, ptr %a36
  %call40 = call i64 @axm_tuple_get(ptr %ld39, i64 0)
  %cmp41 = icmp eq i64 %call40, 0
  store i1 false, ptr %a42
  br i1 %cmp41, label %pcond_match43, label %pcond_end44
match_end38:
  %ld69 = load i64, ptr %a37
  %call70 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call70, i64 %ld69)
  %call71 = call ptr @axm_sb_finish(ptr %call70)
  call void @axm_print_str(ptr %call71)
  call void @axm_print_str(ptr @axm_str_7)
  ret i32 0
pcond_match43:
  store i1 true, ptr %a42
  br label %pcond_end44
pcond_end44:
  %ld45 = load i1, ptr %a42
  br i1 %ld45, label %match_case46, label %match_next47
match_case46:
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call48, ptr %a37
  br label %match_end38
match_next47:
  %ld49 = load ptr, ptr %a36
  %call50 = call i64 @axm_tuple_get(ptr %ld49, i64 0)
  %cmp51 = icmp eq i64 %call50, 1
  store i1 false, ptr %a52
  br i1 %cmp51, label %pcond_match53, label %pcond_end54
pcond_match53:
  store i1 true, ptr %a52
  br label %pcond_end54
pcond_end54:
  %ld55 = load i1, ptr %a52
  br i1 %ld55, label %match_case56, label %match_next57
match_case56:
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_5)
  store i64 %call58, ptr %a37
  br label %match_end38
match_next57:
  %ld59 = load ptr, ptr %a36
  %call60 = call i64 @axm_tuple_get(ptr %ld59, i64 0)
  %cmp61 = icmp eq i64 %call60, 2
  store i1 false, ptr %a62
  br i1 %cmp61, label %pcond_match63, label %pcond_end64
pcond_match63:
  store i1 true, ptr %a62
  br label %pcond_end64
pcond_end64:
  %ld65 = load i1, ptr %a62
  br i1 %ld65, label %match_case66, label %match_next67
match_case66:
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_6)
  store i64 %call68, ptr %a37
  br label %match_end38
match_next67:
  call void @axm_trap_code(ptr @axm_str_4, ptr @axm_str_3)
  unreachable
}


declare i64 @axm_int_from_str(ptr)

declare ptr @axm_tuple_new(i64)

declare void @axm_tuple_set(ptr, i64, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare void @axm_print_str(ptr)

define internal i64 @axm_te_2(ptr %clos, i64 %a, i64 %b) {
entry:
  %a5 = alloca i1
  %cast1 = inttoptr i64 %a to ptr
  %cast2 = inttoptr i64 %b to ptr
  %call3 = call i64 @axm_tuple_get(ptr %cast1, i64 0)
  %call4 = call i64 @axm_tuple_get(ptr %cast2, i64 0)
  store i1 false, ptr %a5
  %cmp7 = icmp eq i64 %call3, 0
  %cmp8 = icmp eq i64 %call4, 0
  %bin9 = and i1 %cmp7, %cmp8
  br i1 %bin9, label %deq_case10, label %deq_next11
deq_end6:
  %ld42 = load i1, ptr %a5
  %cast43 = zext i1 %ld42 to i64
  ret i64 %cast43
deq_case10:
  %call12 = call i64 @axm_tuple_get(ptr %cast1, i64 1)
  %call13 = call i64 @axm_tuple_get(ptr %cast2, i64 1)
  %call14 = call i64 @axm_int_eq(i64 %call12, i64 %call13)
  %cmp15 = icmp ne i64 %call14, 0
  %bin16 = and i1 true, %cmp15
  store i1 %bin16, ptr %a5
  br label %deq_end6
deq_next11:
  %cmp17 = icmp eq i64 %call3, 1
  %cmp18 = icmp eq i64 %call4, 1
  %bin19 = and i1 %cmp17, %cmp18
  br i1 %bin19, label %deq_case20, label %deq_next21
deq_case20:
  %call22 = call i64 @axm_tuple_get(ptr %cast1, i64 1)
  %call23 = call i64 @axm_tuple_get(ptr %cast2, i64 1)
  %call24 = call i64 @axm_te_2(ptr null, i64 %call22, i64 %call23)
  %cmp25 = icmp ne i64 %call24, 0
  %bin26 = and i1 true, %cmp25
  %call27 = call i64 @axm_tuple_get(ptr %cast1, i64 2)
  %call28 = call i64 @axm_tuple_get(ptr %cast2, i64 2)
  %call29 = call i64 @axm_te_2(ptr null, i64 %call27, i64 %call28)
  %cmp30 = icmp ne i64 %call29, 0
  %bin31 = and i1 %bin26, %cmp30
  store i1 %bin31, ptr %a5
  br label %deq_end6
deq_next21:
  %cmp32 = icmp eq i64 %call3, 2
  %cmp33 = icmp eq i64 %call4, 2
  %bin34 = and i1 %cmp32, %cmp33
  br i1 %bin34, label %deq_case35, label %deq_next36
deq_case35:
  %call37 = call i64 @axm_tuple_get(ptr %cast1, i64 1)
  %call38 = call i64 @axm_tuple_get(ptr %cast2, i64 1)
  %call39 = call i64 @axm_te_2(ptr null, i64 %call37, i64 %call38)
  %cmp40 = icmp ne i64 %call39, 0
  %bin41 = and i1 true, %cmp40
  store i1 %bin41, ptr %a5
  br label %deq_end6
deq_next36:
  br label %deq_end6
}


declare i64 @axm_int_eq(i64, i64)

define internal void @axm_tf_3(ptr %sb, i64 %w) {
entry:
  %cmp1 = icmp ne i64 %w, 0
  %sel2 = select i1 %cmp1, ptr @axm_str_1, ptr @axm_str_2
  call void @axm_sb_add_str(ptr %sb, ptr %sel2)
  ret void
}


declare void @axm_sb_add_str(ptr, ptr)

define internal i64 @axm_tc_4(ptr %clos, i64 %a, i64 %b) {
entry:
  %a5 = alloca i32
  %cast1 = inttoptr i64 %a to ptr
  %cast2 = inttoptr i64 %b to ptr
  %call3 = call i64 @axm_tuple_get(ptr %cast1, i64 0)
  %call4 = call i64 @axm_tuple_get(ptr %cast2, i64 0)
  %call6 = call i32 @axm_cmp_i64(i64 %call3, i64 %call4)
  store i32 %call6, ptr %a5
  %cmp8 = icmp eq i64 %call3, 0
  %cmp9 = icmp eq i64 %call4, 0
  %bin10 = and i1 %cmp8, %cmp9
  br i1 %bin10, label %dcmp_case11, label %dcmp_next12
dcmp_end7:
  %ld46 = load i32, ptr %a5
  %cast47 = zext i32 %ld46 to i64
  ret i64 %cast47
dcmp_case11:
  %call13 = call i64 @axm_tuple_get(ptr %cast1, i64 1)
  %call14 = call i64 @axm_tuple_get(ptr %cast2, i64 1)
  %call15 = call i32 @axm_int_cmp(i64 %call13, i64 %call14)
  %cmp16 = icmp eq i32 %call15, 1
  %sel17 = select i1 %cmp16, i32 1, i32 %call15
  store i32 %sel17, ptr %a5
  br label %dcmp_end7
dcmp_next12:
  %cmp18 = icmp eq i64 %call3, 1
  %cmp19 = icmp eq i64 %call4, 1
  %bin20 = and i1 %cmp18, %cmp19
  br i1 %bin20, label %dcmp_case21, label %dcmp_next22
dcmp_case21:
  %call23 = call i64 @axm_tuple_get(ptr %cast1, i64 2)
  %call24 = call i64 @axm_tuple_get(ptr %cast2, i64 2)
  %call25 = call i64 @axm_tc_4(ptr null, i64 %call23, i64 %call24)
  %cast26 = trunc i64 %call25 to i32
  %cmp27 = icmp eq i32 %cast26, 1
  %sel28 = select i1 %cmp27, i32 1, i32 %cast26
  %call29 = call i64 @axm_tuple_get(ptr %cast1, i64 1)
  %call30 = call i64 @axm_tuple_get(ptr %cast2, i64 1)
  %call31 = call i64 @axm_tc_4(ptr null, i64 %call29, i64 %call30)
  %cast32 = trunc i64 %call31 to i32
  %cmp33 = icmp eq i32 %cast32, 1
  %sel34 = select i1 %cmp33, i32 %sel28, i32 %cast32
  store i32 %sel34, ptr %a5
  br label %dcmp_end7
dcmp_next22:
  %cmp35 = icmp eq i64 %call3, 2
  %cmp36 = icmp eq i64 %call4, 2
  %bin37 = and i1 %cmp35, %cmp36
  br i1 %bin37, label %dcmp_case38, label %dcmp_next39
dcmp_case38:
  %call40 = call i64 @axm_tuple_get(ptr %cast1, i64 1)
  %call41 = call i64 @axm_tuple_get(ptr %cast2, i64 1)
  %call42 = call i64 @axm_tc_4(ptr null, i64 %call40, i64 %call41)
  %cast43 = trunc i64 %call42 to i32
  %cmp44 = icmp eq i32 %cast43, 1
  %sel45 = select i1 %cmp44, i32 1, i32 %cast43
  store i32 %sel45, ptr %a5
  br label %dcmp_end7
dcmp_next39:
  br label %dcmp_end7
}


declare i32 @axm_cmp_i64(i64, i64)

declare i32 @axm_int_cmp(i64, i64)

define internal void @axm_tf_5(ptr %sb, i64 %w) {
entry:
  %cast1 = trunc i64 %w to i32
  %call2 = call ptr @axm_str_ordering(i32 %cast1)
  call void @axm_sb_add_str(ptr %sb, ptr %call2)
  ret void
}


declare ptr @axm_str_ordering(i32)
