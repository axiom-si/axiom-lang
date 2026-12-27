; AXIOM annotations: {"ok":true,"count":37,"annotations":[{"name":"test","targetKind":"function","targetName":"test_cuda_runtime_and_kernel","parentName":"","arguments":["cuda: embedded resource compiles and executes; bad source reports an error"],"sourceFile":"cuda_gpu_audit.axm","line":15,"column":1,"expression":"[@test \"cuda: embedded resource compiles and executes; bad source reports an error\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"test_tensor_f64_backend","parentName":"","arguments":["tensor: CUDA F64 elementwise, matmul, reductions and softmax match CPU"],"sourceFile":"cuda_gpu_audit.axm","line":44,"column":1,"expression":"[@test \"tensor: CUDA F64 elementwise, matmul, reductions and softmax match CPU\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"test_tensor_f32_backend","parentName":"","arguments":["tensor: CUDA F32 operations match CPU and auto mode falls back safely"],"sourceFile":"cuda_gpu_audit.axm","line":96,"column":1,"expression":"[@test \"tensor: CUDA F32 operations match CPU and auto mode falls back safely\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"test_tensor_auto_mode","parentName":"","arguments":["tensor: auto mode produces CPU results when CUDA is unavailable or unselected"],"sourceFile":"cuda_gpu_audit.axm","line":122,"column":1,"expression":"[@test \"tensor: auto mode produces CPU results when CUDA is unavailable or unselected\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"test_tensor_f16_cpu","parentName":"","arguments":["tensor: FP16 IEEE encoding, rounding, creations and CPU operators"],"sourceFile":"cuda_gpu_audit.axm","line":145,"column":1,"expression":"[@test \"tensor: FP16 IEEE encoding, rounding, creations and CPU operators\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"test_tensor_f16_cuda","parentName":"","arguments":["tensor: FP16 CUDA kernels match CPU FP16 operators"],"sourceFile":"cuda_gpu_audit.axm","line":196,"column":1,"expression":"[@test \"tensor: FP16 CUDA kernels match CPU FP16 operators\"]","paramCount":0,"returnType":"Bool"},{"name":"caller_arg","targetKind":"parameter","targetName":"name","parentName":"debug_audit_capture","arguments":["value"],"sourceFile":"debug_audit.axm","line":111,"column":40,"expression":"[@caller_arg \"value\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_capture","arguments":[],"sourceFile":"debug_audit.axm","line":111,"column":73,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_capture","arguments":[],"sourceFile":"debug_audit.axm","line":112,"column":29,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_capture","arguments":[],"sourceFile":"debug_audit.axm","line":112,"column":55,"expression":"[@caller_member]"},{"name":"conditional","targetKind":"function","targetName":"debug_audit_check","parentName":"","arguments":["DEBUG"],"sourceFile":"debug_audit.axm","line":138,"column":1,"expression":"[@conditional \"DEBUG\"]","paramCount":5,"returnType":"Unit"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_check","arguments":["flag"],"sourceFile":"debug_audit.axm","line":139,"column":38,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_check","arguments":[],"sourceFile":"debug_audit.axm","line":139,"column":70,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_check","arguments":[],"sourceFile":"debug_audit.axm","line":140,"column":27,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_check","arguments":[],"sourceFile":"debug_audit.axm","line":140,"column":53,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_check_always","arguments":["flag"],"sourceFile":"debug_audit.axm","line":146,"column":55,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"debug_audit.axm","line":147,"column":34,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"debug_audit.axm","line":147,"column":66,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"debug_audit.axm","line":148,"column":34,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_test","arguments":["flag"],"sourceFile":"debug_audit.axm","line":154,"column":37,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_test","arguments":[],"sourceFile":"debug_audit.axm","line":154,"column":69,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_test","arguments":[],"sourceFile":"debug_audit.axm","line":155,"column":26,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_test","arguments":[],"sourceFile":"debug_audit.axm","line":155,"column":52,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_require","arguments":["flag"],"sourceFile":"debug_audit.axm","line":160,"column":40,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_require","arguments":[],"sourceFile":"debug_audit.axm","line":160,"column":72,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_require","arguments":[],"sourceFile":"debug_audit.axm","line":161,"column":29,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_require","arguments":[],"sourceFile":"debug_audit.axm","line":161,"column":55,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_are_equal","arguments":["actual"],"sourceFile":"debug_audit.axm","line":166,"column":58,"expression":"[@caller_arg \"actual\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"debug_audit.axm","line":167,"column":31,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"debug_audit.axm","line":167,"column":63,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"debug_audit.axm","line":168,"column":31,"expression":"[@caller_member]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"debug_audit.axm","line":177,"column":43,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"debug_audit.axm","line":178,"column":33,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"debug_audit.axm","line":178,"column":59,"expression":"[@caller_member]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_mark","arguments":[],"sourceFile":"debug_audit.axm","line":204,"column":48,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_mark","arguments":[],"sourceFile":"debug_audit.axm","line":205,"column":26,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_mark","arguments":[],"sourceFile":"debug_audit.axm","line":205,"column":52,"expression":"[@caller_member]"}]}
; ModuleID = 'CudaGpuAudit'
source_filename = "cuda_gpu_audit.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_g_tensor_backend_mode = internal global ptr null
@axm_g_cuda_module_handle = internal global ptr null
@axm_g_audit_max_value_len = internal global i64 zeroinitializer
@axm_g_audit_captures = internal global ptr null
@axm_g_audit_records = internal global ptr null
@axm_g_audit_failure_count = internal global ptr null
@axm_g_audit_last_failure = internal global ptr null
@axm_g_audit_max_events = internal global ptr null
@axm_g_audit_throw_on_failure = internal global ptr null
@axm_g_audit_watch_stack = internal global ptr null
@axm_g_audit_scope_captures = internal global ptr null
@axm_g_json_hex_digits = internal global ptr null
@axm_g_json_none_int = internal global ptr null
@axm_g_json_none_str = internal global ptr null
@axm_g_json_none_f64 = internal global ptr null
@axm_g_json_none_bool = internal global ptr null
@axm_str_3 = internal unnamed_addr constant [4 x i8] c"ok:\00"
@axm_str_4 = internal unnamed_addr constant [13 x i8] c"cuda.skipped\00"
@axm_str_5 = internal unnamed_addr constant [10 x i8] c"broken.cu\00"
@axm_str_6 = internal unnamed_addr constant [26 x i8] c"__global__ void broken( {\00"
@axm_str_7 = internal unnamed_addr constant [12 x i8] c"cuda.status\00"
@axm_str_8 = internal unnamed_addr constant [10 x i8] c"(= bad 0)\00"
@axm_str_9 = internal unnamed_addr constant [19 x i8] c"cuda_gpu_audit.axm\00"
@axm_str_10 = internal unnamed_addr constant [29 x i8] c"test_cuda_runtime_and_kernel\00"
@axm_str_11 = internal unnamed_addr constant [20 x i8] c"(> bad_error_len 0)\00"
@axm_str_12 = internal unnamed_addr constant [67 x i8] c"(audit_all_close first (audit_vec3 -1.0 -2.0 3.0) 1.0e-12 1.0e-12)\00"
@axm_str_13 = internal unnamed_addr constant [68 x i8] c"(audit_all_close second (audit_vec3 -1.0 -2.0 3.0) 1.0e-12 1.0e-12)\00"
@axm_str_14 = internal unnamed_addr constant [30 x i8] c"(= (len (cuda_last_error)) 0)\00"
@axm_str_15 = internal unnamed_addr constant [20 x i8] c"tensor.cuda.skipped\00"
@axm_str_16 = internal unnamed_addr constant [4 x i8] c"cpu\00"
@axm_str_17 = internal unnamed_addr constant [6 x i8] c"\22cpu\22\00"
@axm_str_18 = internal unnamed_addr constant [24 x i8] c"test_tensor_f64_backend\00"
@axm_str_19 = internal unnamed_addr constant [5 x i8] c"cuda\00"
@axm_str_20 = internal unnamed_addr constant [7 x i8] c"\22cuda\22\00"
@axm_str_21 = internal unnamed_addr constant [66 x i8] c"(tensor_f64_all_close c_add (tensor_f64_add x y) 1.0e-12 1.0e-12)\00"
@axm_str_22 = internal unnamed_addr constant [66 x i8] c"(tensor_f64_all_close c_mul (tensor_f64_mul x y) 1.0e-12 1.0e-12)\00"
@axm_str_23 = internal unnamed_addr constant [64 x i8] c"(tensor_f64_all_close c_pow (tensor_f64_pow x y) 1.0e-9 1.0e-9)\00"
@axm_str_24 = internal unnamed_addr constant [65 x i8] c"(tensor_f64_all_close c_exp (tensor_f64_exp m1) 1.0e-11 1.0e-11)\00"
@axm_str_25 = internal unnamed_addr constant [67 x i8] c"(tensor_f64_all_close c_tanh (tensor_f64_tanh m1) 1.0e-11 1.0e-11)\00"
@axm_str_26 = internal unnamed_addr constant [70 x i8] c"(tensor_f64_all_close c_mm (tensor_f64_matmul m1 m2) 1.0e-11 1.0e-11)\00"
@axm_str_27 = internal unnamed_addr constant [68 x i8] c"(tensor_f64_all_close c_dot (tensor_f64_dot v1 v2) 1.0e-11 1.0e-11)\00"
@axm_str_28 = internal unnamed_addr constant [72 x i8] c"(tensor_f64_all_close c_sum (tensor_f64_reduce_sum m1) 1.0e-11 1.0e-11)\00"
@axm_str_29 = internal unnamed_addr constant [72 x i8] c"(tensor_f64_all_close c_prod (tensor_f64_reduce_prod m1) 1.0e-9 1.0e-9)\00"
@axm_str_30 = internal unnamed_addr constant [74 x i8] c"(tensor_f64_all_close c_mean (tensor_f64_reduce_mean m1) 1.0e-11 1.0e-11)\00"
@axm_str_31 = internal unnamed_addr constant [64 x i8] c"(tensor_f64_all_close c_max (tensor_f64_reduce_max m1) 0.0 0.0)\00"
@axm_str_32 = internal unnamed_addr constant [64 x i8] c"(tensor_f64_all_close c_min (tensor_f64_reduce_min m1) 0.0 0.0)\00"
@axm_str_33 = internal unnamed_addr constant [72 x i8] c"(tensor_f64_all_close c_axs (tensor_f64_sum_axis m1 1) 1.0e-11 1.0e-11)\00"
@axm_str_34 = internal unnamed_addr constant [73 x i8] c"(tensor_f64_all_close c_axm (tensor_f64_mean_axis m1 0) 1.0e-11 1.0e-11)\00"
@axm_str_35 = internal unnamed_addr constant [64 x i8] c"(tensor_f64_all_close c_axx (tensor_f64_max_axis m1 0) 0.0 0.0)\00"
@axm_str_36 = internal unnamed_addr constant [64 x i8] c"(tensor_f64_all_close c_axn (tensor_f64_min_axis m1 1) 0.0 0.0)\00"
@axm_str_37 = internal unnamed_addr constant [68 x i8] c"(tensor_f64_all_close c_sm (tensor_f64_softmax m1) 1.0e-12 1.0e-12)\00"
@axm_str_38 = internal unnamed_addr constant [62 x i8] c"(tensor_f64_all_close c_mm (tensor_f64_matmul m1 m2) 0.0 0.0)\00"
@axm_str_39 = internal unnamed_addr constant [24 x i8] c"tensor.cuda.f32.skipped\00"
@axm_str_40 = internal unnamed_addr constant [5 x i8] c"auto\00"
@axm_str_41 = internal unnamed_addr constant [70 x i8] c"(tensor_f32_all_close c_mul (tensor_f32_mul a b) 1.0e-6f32 1.0e-6f32)\00"
@axm_str_42 = internal unnamed_addr constant [24 x i8] c"test_tensor_f32_backend\00"
@axm_str_43 = internal unnamed_addr constant [71 x i8] c"(tensor_f32_all_close c_sm (tensor_f32_softmax a) 1.0e-6f32 1.0e-6f32)\00"
@axm_str_44 = internal unnamed_addr constant [75 x i8] c"(tensor_f32_all_close c_sum (tensor_f32_reduce_sum a) 1.0e-6f32 1.0e-6f32)\00"
@axm_str_45 = internal unnamed_addr constant [74 x i8] c"(tensor_f32_all_close c_ax (tensor_f32_sum_axis a 0) 1.0e-6f32 1.0e-6f32)\00"
@axm_str_46 = internal unnamed_addr constant [76 x i8] c"(tensor_f32_all_close c_mm (tensor_f32_matmul fm1 fm2) 1.0e-5f32 1.0e-5f32)\00"
@axm_str_47 = internal unnamed_addr constant [70 x i8] c"(tensor_f32_all_close c_dot (tensor_f32_dot a b) 1.0e-6f32 1.0e-6f32)\00"
@axm_str_48 = internal unnamed_addr constant [52 x i8] c"(tensor_f32_all_close auto_mul c_mul 0.0f32 0.0f32)\00"
@axm_str_49 = internal unnamed_addr constant [56 x i8] c"(tensor_f64_all_close auto_sum cpu_sum 1.0e-12 1.0e-12)\00"
@axm_str_50 = internal unnamed_addr constant [22 x i8] c"test_tensor_auto_mode\00"
@axm_str_51 = internal unnamed_addr constant [60 x i8] c"(tensor_f64_all_close cpu_sum (tensor_f64_add a b) 0.0 0.0)\00"
@axm_str_52 = internal unnamed_addr constant [33 x i8] c"(= (tensor_f64_ndim auto_sum) 1)\00"
@axm_str_53 = internal unnamed_addr constant [38 x i8] c"(= (f16_decode (f16_encode 1.0)) 1.0)\00"
@axm_str_54 = internal unnamed_addr constant [20 x i8] c"test_tensor_f16_cpu\00"
@axm_str_55 = internal unnamed_addr constant [40 x i8] c"(= (f16_decode (f16_encode -2.0)) -2.0)\00"
@axm_str_56 = internal unnamed_addr constant [36 x i8] c"(= (f16_decode (toU16 49152)) -2.0)\00"
@axm_str_57 = internal unnamed_addr constant [47 x i8] c"(< (/ 1.0 (f16_decode (f16_encode -0.0))) 0.0)\00"
@axm_str_58 = internal unnamed_addr constant [72 x i8] c"(= (f16_decode (f16_encode 5.960464477539063e-8)) 5.960464477539063e-8)\00"
@axm_str_59 = internal unnamed_addr constant [43 x i8] c"(= (f16_decode 1u16) 5.960464477539063e-8)\00"
@axm_str_60 = internal unnamed_addr constant [48 x i8] c"(= (f16_decode (f16_encode 1.00048828125)) 1.0)\00"
@axm_str_61 = internal unnamed_addr constant [56 x i8] c"(= (f16_decode (f16_encode 1.00146484375)) 1.001953125)\00"
@axm_str_62 = internal unnamed_addr constant [50 x i8] c"(= (f16_encode 65520.0) (f16_encode (/ 1.0 0.0)))\00"
@axm_str_63 = internal unnamed_addr constant [86 x i8] c"(not (= (f16_decode (f16_encode (/ 0.0 0.0))) (f16_decode (f16_encode (/ 0.0 0.0)))))\00"
@axm_str_64 = internal unnamed_addr constant [4 x i8] c"F16\00"
@axm_str_65 = internal unnamed_addr constant [92 x i8] c"(and (= (tensor_f16_dtype m1) \22F16\22) (= (tensor_f16_ndim m1) 2) (= (tensor_f16_size m1) 4))\00"
@axm_str_66 = internal unnamed_addr constant [77 x i8] c"(tensor_f16_all_equal (tensor_f16_zeros [2 2]) (tensor_f16_full [2 2] 0u16))\00"
@axm_str_67 = internal unnamed_addr constant [88 x i8] c"(tensor_f16_all_equal (tensor_f16_ones [2 2]) (tensor_f16_full [2 2] (f16_encode 1.0)))\00"
@axm_str_68 = internal unnamed_addr constant [110 x i8] c"(and (= (at (at eye 1) 0) 1.0) (= (at (at eye 1) 1) 0.0) (= (at (at eye 1) 2) 0.0) (= (at (at eye 1) 3) 1.0))\00"
@axm_str_69 = internal unnamed_addr constant [79 x i8] c"(and (= (at (at ar 0) 0) 2) (= (at (at ar 1) 0) 0.0) (= (at (at ar 1) 1) 0.5))\00"
@axm_str_70 = internal unnamed_addr constant [112 x i8] c"(and (= (at (at sum 1) 0) 1.5) (= (at (at sum 1) 1) 6.0) (= (at (at sum 1) 2) -1.5) (= (at (at sum 1) 3) 0.75))\00"
@axm_str_71 = internal unnamed_addr constant [110 x i8] c"(and (= (at (at mm 1) 0) 19.0) (= (at (at mm 1) 1) 22.0) (= (at (at mm 1) 2) 43.0) (= (at (at mm 1) 3) 50.0))\00"
@axm_str_72 = internal unnamed_addr constant [27 x i8] c"(= (at (at rs 1) 0) -0.25)\00"
@axm_str_73 = internal unnamed_addr constant [26 x i8] c"(= (at (at rp 1) 0) 24.0)\00"
@axm_str_74 = internal unnamed_addr constant [25 x i8] c"(= (at (at rm 1) 0) 2.5)\00"
@axm_str_75 = internal unnamed_addr constant [56 x i8] c"(and (= (at (at rx 1) 0) 4.0) (= (at (at rn 1) 0) 1.0))\00"
@axm_str_76 = internal unnamed_addr constant [56 x i8] c"(and (= (at (at ax 1) 0) 3.0) (= (at (at ax 1) 1) 7.0))\00"
@axm_str_77 = internal unnamed_addr constant [56 x i8] c"(and (= (at (at am 1) 0) 2.0) (= (at (at am 1) 1) 3.0))\00"
@axm_str_78 = internal unnamed_addr constant [56 x i8] c"(and (= (at (at tr 1) 1) 3.0) (= (at (at tr 1) 2) 2.0))\00"
@axm_str_79 = internal unnamed_addr constant [61 x i8] c"(< (abs (- (+ (at (at sm 1) 0) (at (at sm 1) 1)) 1.0)) 0.01)\00"
@axm_str_80 = internal unnamed_addr constant [61 x i8] c"(< (abs (- (+ (at (at sm 1) 2) (at (at sm 1) 3)) 1.0)) 0.01)\00"
@axm_str_81 = internal unnamed_addr constant [68 x i8] c"(and (= (at (at back 1) 0) -1.5f32) (= (at (at back 1) 1) 0.25f32))\00"
@axm_str_82 = internal unnamed_addr constant [89 x i8] c"(and (= (f16_decode (at (at round 1) 0)) 0.5) (= (f16_decode (at (at round 1) 2)) -2.0))\00"
@axm_str_83 = internal unnamed_addr constant [24 x i8] c"tensor.cuda.f16.skipped\00"
@axm_str_84 = internal unnamed_addr constant [60 x i8] c"(tensor_f16_all_close c_exp (tensor_f16_exp a) 0.002 0.002)\00"
@axm_str_85 = internal unnamed_addr constant [21 x i8] c"test_tensor_f16_cuda\00"
@axm_str_86 = internal unnamed_addr constant [56 x i8] c"(tensor_f16_all_close c_neg (tensor_f16_neg a) 0.0 0.0)\00"
@axm_str_87 = internal unnamed_addr constant [58 x i8] c"(tensor_f16_all_close c_add (tensor_f16_add a b) 0.0 0.0)\00"
@axm_str_88 = internal unnamed_addr constant [58 x i8] c"(tensor_f16_all_close c_mul (tensor_f16_mul a b) 0.0 0.0)\00"
@axm_str_89 = internal unnamed_addr constant [62 x i8] c"(tensor_f16_all_close c_pow (tensor_f16_pow p p) 0.004 0.004)\00"
@axm_str_90 = internal unnamed_addr constant [62 x i8] c"(tensor_f16_all_close c_mm (tensor_f16_matmul m1 m2) 0.0 0.0)\00"
@axm_str_91 = internal unnamed_addr constant [58 x i8] c"(tensor_f16_all_close c_dot (tensor_f16_dot a b) 0.0 0.0)\00"
@axm_str_92 = internal unnamed_addr constant [63 x i8] c"(tensor_f16_all_close c_sum (tensor_f16_reduce_sum a) 0.0 0.0)\00"
@axm_str_93 = internal unnamed_addr constant [66 x i8] c"(tensor_f16_all_close c_prod (tensor_f16_reduce_prod m1) 0.0 0.0)\00"
@axm_str_94 = internal unnamed_addr constant [66 x i8] c"(tensor_f16_all_close c_mean (tensor_f16_reduce_mean m1) 0.0 0.0)\00"
@axm_str_95 = internal unnamed_addr constant [64 x i8] c"(tensor_f16_all_close c_max (tensor_f16_reduce_max m1) 0.0 0.0)\00"
@axm_str_96 = internal unnamed_addr constant [64 x i8] c"(tensor_f16_all_close c_min (tensor_f16_reduce_min m1) 0.0 0.0)\00"
@axm_str_97 = internal unnamed_addr constant [64 x i8] c"(tensor_f16_all_close c_axs (tensor_f16_sum_axis m1 1) 0.0 0.0)\00"
@axm_str_98 = internal unnamed_addr constant [65 x i8] c"(tensor_f16_all_close c_axm (tensor_f16_mean_axis m1 0) 0.0 0.0)\00"
@axm_str_99 = internal unnamed_addr constant [64 x i8] c"(tensor_f16_all_close c_axx (tensor_f16_max_axis m1 1) 0.0 0.0)\00"
@axm_str_100 = internal unnamed_addr constant [64 x i8] c"(tensor_f16_all_close c_axn (tensor_f16_min_axis m1 0) 0.0 0.0)\00"
@axm_str_101 = internal unnamed_addr constant [66 x i8] c"(tensor_f16_all_close c_soft (tensor_f16_softmax m1) 0.002 0.002)\00"
@axm_str_102 = internal unnamed_addr constant [44 x i8] c"tensor_set_backend: CUDA is unavailable: {}\00"
@axm_str_103 = internal unnamed_addr constant [64 x i8] c"tensor_set_backend: unknown backend '{}'; use cpu, cuda or auto\00"
@axm_str_104 = internal unnamed_addr constant [46 x i8] c"tensor: shape dimensions must be non-negative\00"
@axm_str_105 = internal unnamed_addr constant [44 x i8] c"tensor: shapes are not broadcast-compatible\00"
@axm_str_106 = internal unnamed_addr constant [60 x i8] c"tensor_f64_new: data length {} does not match shape size {}\00"
@axm_str_107 = internal unnamed_addr constant [39 x i8] c"tensor_f64_eye: n must be non-negative\00"
@axm_str_108 = internal unnamed_addr constant [41 x i8] c"tensor_f64_arange: step must be non-zero\00"
@axm_str_109 = internal unnamed_addr constant [51 x i8] c"tensor_f64_from_rows: at least one row is required\00"
@axm_str_110 = internal unnamed_addr constant [50 x i8] c"tensor_f64_from_rows: ragged rows are not allowed\00"
@axm_str_111 = internal unnamed_addr constant [4 x i8] c"F64\00"
@axm_str_112 = internal unnamed_addr constant [57 x i8] c"tensor_f64_item: tensor must contain exactly one element\00"
@axm_str_113 = internal unnamed_addr constant [49 x i8] c"tensor_f64_matmul: left operand must have rank 2\00"
@axm_str_114 = internal unnamed_addr constant [50 x i8] c"tensor_f64_matmul: right operand must have rank 2\00"
@axm_str_115 = internal unnamed_addr constant [56 x i8] c"tensor_f64_matmul: inner dimensions mismatch ({} vs {})\00"
@axm_str_116 = internal unnamed_addr constant [47 x i8] c"tensor_f64_dot: both operands must have rank 1\00"
@axm_str_117 = internal unnamed_addr constant [43 x i8] c"tensor_f64_dot: length mismatch ({} vs {})\00"
@axm_str_118 = internal unnamed_addr constant [38 x i8] c"tensor_f64_reshape: invalid dimension\00"
@axm_str_119 = internal unnamed_addr constant [56 x i8] c"tensor_f64_reshape: at most one -1 dimension is allowed\00"
@axm_str_120 = internal unnamed_addr constant [46 x i8] c"tensor_f64_reshape: cannot infer -1 dimension\00"
@axm_str_121 = internal unnamed_addr constant [69 x i8] c"tensor_f64_reshape: cannot reshape {} elements into shape of size {}\00"
@axm_str_122 = internal unnamed_addr constant [37 x i8] c"tensor_f64_reduce_mean: empty tensor\00"
@axm_str_123 = internal unnamed_addr constant [36 x i8] c"tensor_f64_reduce_max: empty tensor\00"
@axm_str_124 = internal unnamed_addr constant [36 x i8] c"tensor_f64_reduce_min: empty tensor\00"
@axm_str_125 = internal unnamed_addr constant [46 x i8] c"tensor_f64: axis reduction requires rank >= 1\00"
@axm_str_126 = internal unnamed_addr constant [45 x i8] c"tensor_f64: axis {} out of range for rank {}\00"
@axm_str_127 = internal unnamed_addr constant [50 x i8] c"tensor_f64_mean_axis: cannot reduce an empty axis\00"
@axm_str_128 = internal unnamed_addr constant [54 x i8] c"tensor_f64: cannot reduce axis of size 0 with max/min\00"
@axm_str_129 = internal unnamed_addr constant [48 x i8] c"tensor_f64_slice: starts length must equal rank\00"
@axm_str_130 = internal unnamed_addr constant [47 x i8] c"tensor_f64_slice: sizes length must equal rank\00"
@axm_str_131 = internal unnamed_addr constant [44 x i8] c"tensor_f64_slice: slice bounds out of range\00"
@axm_str_132 = internal unnamed_addr constant [43 x i8] c"tensor_f64_row: tensor must have rank >= 1\00"
@axm_str_133 = internal unnamed_addr constant [39 x i8] c"tensor_f64_row: row index out of range\00"
@axm_str_134 = internal unnamed_addr constant [35 x i8] c"tensor_f64_at: index rank mismatch\00"
@axm_str_135 = internal unnamed_addr constant [35 x i8] c"tensor_f64_at: index out of bounds\00"
@axm_str_136 = internal unnamed_addr constant [52 x i8] c"tensor_f64_concat: operands must have the same rank\00"
@axm_str_137 = internal unnamed_addr constant [48 x i8] c"tensor_f64_concat: operands must have rank >= 1\00"
@axm_str_138 = internal unnamed_addr constant [52 x i8] c"tensor_f64_concat: axis {} out of range for rank {}\00"
@axm_str_139 = internal unnamed_addr constant [58 x i8] c"tensor_f64_concat: non-concatenated dimensions must match\00"
@axm_str_140 = internal unnamed_addr constant [47 x i8] c"tensor_f64_softmax: tensor must have rank >= 1\00"
@axm_str_141 = internal unnamed_addr constant [33 x i8] c"tensor_f64_softmax: empty tensor\00"
@axm_str_142 = internal unnamed_addr constant [52 x i8] c"tensor_f64_softmax: last dimension must be non-zero\00"
@axm_str_143 = internal unnamed_addr constant [60 x i8] c"tensor_f32_new: data length {} does not match shape size {}\00"
@axm_str_144 = internal unnamed_addr constant [39 x i8] c"tensor_f32_eye: n must be non-negative\00"
@axm_str_145 = internal unnamed_addr constant [41 x i8] c"tensor_f32_arange: step must be non-zero\00"
@axm_str_146 = internal unnamed_addr constant [51 x i8] c"tensor_f32_from_rows: at least one row is required\00"
@axm_str_147 = internal unnamed_addr constant [50 x i8] c"tensor_f32_from_rows: ragged rows are not allowed\00"
@axm_str_148 = internal unnamed_addr constant [4 x i8] c"F32\00"
@axm_str_149 = internal unnamed_addr constant [57 x i8] c"tensor_f32_item: tensor must contain exactly one element\00"
@axm_str_150 = internal unnamed_addr constant [49 x i8] c"tensor_f32_matmul: left operand must have rank 2\00"
@axm_str_151 = internal unnamed_addr constant [50 x i8] c"tensor_f32_matmul: right operand must have rank 2\00"
@axm_str_152 = internal unnamed_addr constant [56 x i8] c"tensor_f32_matmul: inner dimensions mismatch ({} vs {})\00"
@axm_str_153 = internal unnamed_addr constant [47 x i8] c"tensor_f32_dot: both operands must have rank 1\00"
@axm_str_154 = internal unnamed_addr constant [43 x i8] c"tensor_f32_dot: length mismatch ({} vs {})\00"
@axm_str_155 = internal unnamed_addr constant [38 x i8] c"tensor_f32_reshape: invalid dimension\00"
@axm_str_156 = internal unnamed_addr constant [56 x i8] c"tensor_f32_reshape: at most one -1 dimension is allowed\00"
@axm_str_157 = internal unnamed_addr constant [46 x i8] c"tensor_f32_reshape: cannot infer -1 dimension\00"
@axm_str_158 = internal unnamed_addr constant [69 x i8] c"tensor_f32_reshape: cannot reshape {} elements into shape of size {}\00"
@axm_str_159 = internal unnamed_addr constant [37 x i8] c"tensor_f32_reduce_mean: empty tensor\00"
@axm_str_160 = internal unnamed_addr constant [36 x i8] c"tensor_f32_reduce_max: empty tensor\00"
@axm_str_161 = internal unnamed_addr constant [36 x i8] c"tensor_f32_reduce_min: empty tensor\00"
@axm_str_162 = internal unnamed_addr constant [46 x i8] c"tensor_f32: axis reduction requires rank >= 1\00"
@axm_str_163 = internal unnamed_addr constant [45 x i8] c"tensor_f32: axis {} out of range for rank {}\00"
@axm_str_164 = internal unnamed_addr constant [50 x i8] c"tensor_f32_mean_axis: cannot reduce an empty axis\00"
@axm_str_165 = internal unnamed_addr constant [54 x i8] c"tensor_f32: cannot reduce axis of size 0 with max/min\00"
@axm_str_166 = internal unnamed_addr constant [48 x i8] c"tensor_f32_slice: starts length must equal rank\00"
@axm_str_167 = internal unnamed_addr constant [47 x i8] c"tensor_f32_slice: sizes length must equal rank\00"
@axm_str_168 = internal unnamed_addr constant [44 x i8] c"tensor_f32_slice: slice bounds out of range\00"
@axm_str_169 = internal unnamed_addr constant [43 x i8] c"tensor_f32_row: tensor must have rank >= 1\00"
@axm_str_170 = internal unnamed_addr constant [39 x i8] c"tensor_f32_row: row index out of range\00"
@axm_str_171 = internal unnamed_addr constant [35 x i8] c"tensor_f32_at: index rank mismatch\00"
@axm_str_172 = internal unnamed_addr constant [35 x i8] c"tensor_f32_at: index out of bounds\00"
@axm_str_173 = internal unnamed_addr constant [52 x i8] c"tensor_f32_concat: operands must have the same rank\00"
@axm_str_174 = internal unnamed_addr constant [48 x i8] c"tensor_f32_concat: operands must have rank >= 1\00"
@axm_str_175 = internal unnamed_addr constant [52 x i8] c"tensor_f32_concat: axis {} out of range for rank {}\00"
@axm_str_176 = internal unnamed_addr constant [58 x i8] c"tensor_f32_concat: non-concatenated dimensions must match\00"
@axm_str_177 = internal unnamed_addr constant [47 x i8] c"tensor_f32_softmax: tensor must have rank >= 1\00"
@axm_str_178 = internal unnamed_addr constant [33 x i8] c"tensor_f32_softmax: empty tensor\00"
@axm_str_179 = internal unnamed_addr constant [52 x i8] c"tensor_f32_softmax: last dimension must be non-zero\00"
@axm_str_180 = internal unnamed_addr constant [60 x i8] c"tensor_f16_new: data length {} does not match shape size {}\00"
@axm_str_181 = internal unnamed_addr constant [39 x i8] c"tensor_f16_eye: n must be non-negative\00"
@axm_str_182 = internal unnamed_addr constant [40 x i8] c"tensor_f16_arange: step is zero in FP16\00"
@axm_str_183 = internal unnamed_addr constant [51 x i8] c"tensor_f16_from_rows: at least one row is required\00"
@axm_str_184 = internal unnamed_addr constant [50 x i8] c"tensor_f16_from_rows: ragged rows are not allowed\00"
@axm_str_185 = internal unnamed_addr constant [57 x i8] c"tensor_f16_item: tensor must contain exactly one element\00"
@axm_str_186 = internal unnamed_addr constant [49 x i8] c"tensor_f16_matmul: left operand must have rank 2\00"
@axm_str_187 = internal unnamed_addr constant [50 x i8] c"tensor_f16_matmul: right operand must have rank 2\00"
@axm_str_188 = internal unnamed_addr constant [56 x i8] c"tensor_f16_matmul: inner dimensions mismatch ({} vs {})\00"
@axm_str_189 = internal unnamed_addr constant [45 x i8] c"tensor_f16_dot: both operands must be rank 1\00"
@axm_str_190 = internal unnamed_addr constant [43 x i8] c"tensor_f16_dot: length mismatch ({} vs {})\00"
@axm_str_191 = internal unnamed_addr constant [38 x i8] c"tensor_f16_reshape: invalid dimension\00"
@axm_str_192 = internal unnamed_addr constant [56 x i8] c"tensor_f16_reshape: at most one -1 dimension is allowed\00"
@axm_str_193 = internal unnamed_addr constant [46 x i8] c"tensor_f16_reshape: cannot infer -1 dimension\00"
@axm_str_194 = internal unnamed_addr constant [69 x i8] c"tensor_f16_reshape: cannot reshape {} elements into shape of size {}\00"
@axm_str_195 = internal unnamed_addr constant [37 x i8] c"tensor_f16_reduce_mean: empty tensor\00"
@axm_str_196 = internal unnamed_addr constant [36 x i8] c"tensor_f16_reduce_max: empty tensor\00"
@axm_str_197 = internal unnamed_addr constant [36 x i8] c"tensor_f16_reduce_min: empty tensor\00"
@axm_str_198 = internal unnamed_addr constant [46 x i8] c"tensor_f16: axis reduction requires rank >= 1\00"
@axm_str_199 = internal unnamed_addr constant [45 x i8] c"tensor_f16: axis {} out of range for rank {}\00"
@axm_str_200 = internal unnamed_addr constant [50 x i8] c"tensor_f16_mean_axis: cannot reduce an empty axis\00"
@axm_str_201 = internal unnamed_addr constant [54 x i8] c"tensor_f16: cannot reduce axis of size 0 with max/min\00"
@axm_str_202 = internal unnamed_addr constant [47 x i8] c"tensor_f16_softmax: tensor must have rank >= 1\00"
@axm_str_203 = internal unnamed_addr constant [33 x i8] c"tensor_f16_softmax: empty tensor\00"
@axm_str_204 = internal unnamed_addr constant [52 x i8] c"tensor_f16_softmax: last dimension must be non-zero\00"
@axm_str_205 = internal unnamed_addr constant [48 x i8] c"tensor_f16_slice: starts length must equal rank\00"
@axm_str_206 = internal unnamed_addr constant [47 x i8] c"tensor_f16_slice: sizes length must equal rank\00"
@axm_str_207 = internal unnamed_addr constant [44 x i8] c"tensor_f16_slice: slice bounds out of range\00"
@axm_str_208 = internal unnamed_addr constant [43 x i8] c"tensor_f16_row: tensor must have rank >= 1\00"
@axm_str_209 = internal unnamed_addr constant [39 x i8] c"tensor_f16_row: row index out of range\00"
@axm_str_210 = internal unnamed_addr constant [35 x i8] c"tensor_f16_at: index rank mismatch\00"
@axm_str_211 = internal unnamed_addr constant [35 x i8] c"tensor_f16_at: index out of bounds\00"
@axm_str_212 = internal unnamed_addr constant [52 x i8] c"tensor_f16_concat: operands must have the same rank\00"
@axm_str_213 = internal unnamed_addr constant [48 x i8] c"tensor_f16_concat: operands must have rank >= 1\00"
@axm_str_214 = internal unnamed_addr constant [52 x i8] c"tensor_f16_concat: axis {} out of range for rank {}\00"
@axm_str_215 = internal unnamed_addr constant [58 x i8] c"tensor_f16_concat: non-concatenated dimensions must match\00"
@axm_str_216 = internal unnamed_addr constant [9 x i8] c"cuda: {}\00"
@axm_str_217 = internal unnamed_addr constant [20 x i8] c"axiom_tensor_ops.cu\00"
@axm_res_1 = internal unnamed_addr constant [20334 x i8] c"/* AXIOM Tensor CUDA kernels. Self-contained NVRTC source: no host headers.\0A   Kernel argument order follows the CUDA bridge: input pointers, output\0A   pointers, int64 scalars, then double scalars. */\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_exp(T x);\0Atemplate <> __device__ __forceinline__ double ax_exp<double>(double x) { return exp(x); }\0Atemplate <> __device__ __forceinline__ float ax_exp<float>(float x) { return expf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_log(T x);\0Atemplate <> __device__ __forceinline__ double ax_log<double>(double x) { return log(x); }\0Atemplate <> __device__ __forceinline__ float ax_log<float>(float x) { return logf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_sqrt(T x);\0Atemplate <> __device__ __forceinline__ double ax_sqrt<double>(double x) { return sqrt(x); }\0Atemplate <> __device__ __forceinline__ float ax_sqrt<float>(float x) { return sqrtf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_sin(T x);\0Atemplate <> __device__ __forceinline__ double ax_sin<double>(double x) { return sin(x); }\0Atemplate <> __device__ __forceinline__ float ax_sin<float>(float x) { return sinf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_cos(T x);\0Atemplate <> __device__ __forceinline__ double ax_cos<double>(double x) { return cos(x); }\0Atemplate <> __device__ __forceinline__ float ax_cos<float>(float x) { return cosf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_abs(T x);\0Atemplate <> __device__ __forceinline__ double ax_abs<double>(double x) { return fabs(x); }\0Atemplate <> __device__ __forceinline__ float ax_abs<float>(float x) { return fabsf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_floor(T x);\0Atemplate <> __device__ __forceinline__ double ax_floor<double>(double x) { return floor(x); }\0Atemplate <> __device__ __forceinline__ float ax_floor<float>(float x) { return floorf(x); }\0Atemplate <typename T> __device__ __forceinline__ bool ax_isnan(T x) { return x != x; }\0Atemplate <typename T> __device__ __forceinline__ bool ax_isinf(T x) { return !ax_isnan(x) && (x > 0 ? x - x != 0 : x - x != 0); }\0Atemplate <typename T> __device__ __forceinline__ T ax_nan();\0Atemplate <> __device__ __forceinline__ double ax_nan<double>() { return __longlong_as_double(0x7ff8000000000000ULL); }\0Atemplate <> __device__ __forceinline__ float ax_nan<float>() { return __int_as_float(0x7fc00000); }\0Atemplate <typename T> __device__ __forceinline__ T ax_inf();\0Atemplate <> __device__ __forceinline__ double ax_inf<double>() { return __longlong_as_double(0x7ff0000000000000ULL); }\0Atemplate <> __device__ __forceinline__ float ax_inf<float>() { return __int_as_float(0x7f800000); }\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_pow_real(T x, T y) {\0A    /* Same branch structure as tensor_pow_real in the AXIOM CPU implementation. */\0A    if (x > (T)0) return ax_exp(y * ax_log(x));\0A    if (x == (T)0) {\0A        if (y > (T)0) return (T)0;\0A        if (y == (T)0) return (T)1;\0A        return ax_inf<T>();\0A    }\0A    if (y == ax_floor(y) && ax_abs(y) < (T)1.0e9) {\0A        T magnitude = ax_exp(y * ax_log(-x));\0A        long long n = (long long)y;\0A        return (n % 2 == 0) ? magnitude : -magnitude;\0A    }\0A    return ax_nan<T>();\0A}\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_binary(T x, T y, long long op) {\0A    if (op == 0) return x + y;\0A    if (op == 1) return x - y;\0A    if (op == 2) return x * y;\0A    if (op == 3) return x / y;\0A    if (op == 4) return x > y ? x : y;\0A    if (op == 5) return x < y ? x : y;\0A    if (op == 6) return ax_pow_real(x, y);\0A    return x + y;\0A}\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_unary(T x, long long op) {\0A    if (op == 0) return -x;\0A    if (op == 1) return ax_abs(x);\0A    if (op == 2) return ax_sqrt(x);\0A    if (op == 3) return ax_exp(x);\0A    if (op == 4) return ax_log(x);\0A    if (op == 5) return ax_sin(x);\0A    if (op == 6) return ax_cos(x);\0A    if (op == 7) return x * x;\0A    if (op == 8) return (T)1 / x;\0A    if (op == 9) return x > (T)0 ? x : (T)0;\0A    if (op == 10) return (T)1 / ((T)1 + ax_exp(-x));\0A    if (op == 11) {\0A        T t = ax_exp((T)-2 * ax_abs(x));\0A        T r = ((T)1 - t) / ((T)1 + t);\0A        return x < (T)0 ? -r : r;\0A    }\0A    return x;\0A}\0A\0Atemplate <typename T>\0A__device__ void ax_unary_body(const T* a, T* out, long long n, long long op) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i < n) out[i] = ax_unary(a[i], op);\0A}\0A\0Aextern \22C\22 __global__ void axm_unary_f64(const double* a, double* out, long long n, long long op) { ax_unary_body<double>(a, out, n, op); }\0Aextern \22C\22 __global__ void axm_unary_f32(const float* a, float* out, long long n, long long op) { ax_unary_body<float>(a, out, n, op); }\0A\0Atemplate <typename T>\0A__device__ void ax_binary_body(const T* a, const T* b, T* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i >= n) return;\0A    long long shape[8] = {sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7};\0A    long long ast[8] = {as0, as1, as2, as3, as4, as5, as6, as7};\0A    long long bst[8] = {bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7};\0A    long long rem = i, ao = 0, bo = 0;\0A    for (long long d = rank - 1; d >= 0; --d) {\0A        long long coord = rem % shape[d];\0A        rem /= shape[d];\0A        ao += coord * ast[d];\0A        bo += coord * bst[d];\0A    }\0A    out[i] = ax_binary(a[ao], b[bo], op);\0A}\0A\0Aextern \22C\22 __global__ void axm_binary_f64(const double* a, const double* b, double* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    ax_binary_body<double>(a, b, out, n, rank, op, sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7,\0A        as0, as1, as2, as3, as4, as5, as6, as7, bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7);\0A}\0A\0Aextern \22C\22 __global__ void axm_binary_f32(const float* a, const float* b, float* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    ax_binary_body<float>(a, b, out, n, rank, op, sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7,\0A        as0, as1, as2, as3, as4, as5, as6, as7, bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7);\0A}\0A\0Atemplate <typename T>\0A__device__ void ax_matmul_body(const T* a, const T* b, T* out, long long m, long long n, long long k) {\0A    long long idx = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (idx >= m * n) return;\0A    long long row = idx / n, col = idx % n;\0A    T acc = (T)0;\0A    for (long long p = 0; p < k; ++p) acc += a[row * k + p] * b[p * n + col];\0A    out[idx] = acc;\0A}\0Aextern \22C\22 __global__ void axm_matmul_f64(const double* a, const double* b, double* out, long long m, long long n, long long k) { ax_matmul_body<double>(a, b, out, m, n, k); }\0Aextern \22C\22 __global__ void axm_matmul_f32(const float* a, const float* b, float* out, long long m, long long n, long long k) { ax_matmul_body<float>(a, b, out, m, n, k); }\0A\0Atemplate <typename T>\0A__device__ void ax_dot_body(const T* a, const T* b, T* out, long long n) {\0A    if (threadIdx.x != 0 || blockIdx.x != 0) return;\0A    T acc = (T)0;\0A    for (long long i = 0; i < n; ++i) acc += a[i] * b[i];\0A    out[0] = acc;\0A}\0Aextern \22C\22 __global__ void axm_dot_f64(const double* a, const double* b, double* out, long long n) { ax_dot_body<double>(a, b, out, n); }\0Aextern \22C\22 __global__ void axm_dot_f32(const float* a, const float* b, float* out, long long n) { ax_dot_body<float>(a, b, out, n); }\0A\0Atemplate <typename T>\0A__device__ void ax_reduce_body(const T* a, T* out, long long n, long long op) {\0A    /* One deterministic accumulation order per process/device. */\0A    if (blockIdx.x != 0 || threadIdx.x != 0) return;\0A    if (op == 0 || op == 2) {\0A        T acc = (T)0;\0A        for (long long i = 0; i < n; ++i) acc += a[i];\0A        out[0] = op == 2 ? acc / (T)n : acc;\0A    } else if (op == 1) {\0A        T acc = (T)1;\0A        for (long long i = 0; i < n; ++i) acc *= a[i];\0A        out[0] = acc;\0A    } else if (op == 3) {\0A        T best = a[0];\0A        for (long long i = 1; i < n; ++i) { T v = a[i]; if (v > best) best = v; }\0A        out[0] = best;\0A    } else {\0A        T best = a[0];\0A        for (long long i = 1; i < n; ++i) { T v = a[i]; if (v < best) best = v; }\0A        out[0] = best;\0A    }\0A}\0Aextern \22C\22 __global__ void axm_reduce_f64(const double* a, double* out, long long n, long long op) { ax_reduce_body<double>(a, out, n, op); }\0Aextern \22C\22 __global__ void axm_reduce_f32(const float* a, float* out, long long n, long long op) { ax_reduce_body<float>(a, out, n, op); }\0A\0Atemplate <typename T>\0A__device__ void ax_axis_body(const T* a, T* out, long long nout, long long outer, long long inner, long long ksize, long long op) {\0A    long long o = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (o >= nout) return;\0A    long long oi = o / inner, ii = o % inner;\0A    long long base = (oi * ksize) * inner + ii;\0A    if (op == 0 || op == 1) {\0A        T acc = (T)0;\0A        for (long long k = 0; k < ksize; ++k) acc += a[base + k * inner];\0A        out[o] = op == 1 ? acc / (T)ksize : acc;\0A    } else if (op == 2) {\0A        T best = a[base];\0A        for (long long k = 1; k < ksize; ++k) { T v = a[base + k * inner]; if (v > best) best = v; }\0A        out[o] = best;\0A    } else {\0A        T best = a[base];\0A        for (long long k = 1; k < ksize; ++k) { T v = a[base + k * inner]; if (v < best) best = v; }\0A        out[o] = best;\0A    }\0A}\0Aextern \22C\22 __global__ void axm_axis_f64(const double* a, double* out, long long nout, long long outer, long long inner, long long ksize, long long op) { ax_axis_body<double>(a, out, nout, outer, inner, ksize, op); }\0Aextern \22C\22 __global__ void axm_axis_f32(const float* a, float* out, long long nout, long long outer, long long inner, long long ksize, long long op) { ax_axis_body<float>(a, out, nout, outer, inner, ksize, op); }\0A\0Atemplate <typename T>\0A__device__ void ax_softmax_body(const T* a, T* out, long long rows, long long dim) {\0A    long long r = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (r >= rows) return;\0A    long long base = r * dim;\0A    T best = a[base];\0A    for (long long k = 1; k < dim; ++k) { T v = a[base + k]; if (v > best) best = v; }\0A    T sum = (T)0;\0A    for (long long k = 0; k < dim; ++k) {\0A        T e = ax_exp(a[base + k] - best);\0A        out[base + k] = e;\0A        sum += e;\0A    }\0A    for (long long k = 0; k < dim; ++k) out[base + k] = out[base + k] / sum;\0A}\0Aextern \22C\22 __global__ void axm_softmax_f64(const double* a, double* out, long long rows, long long dim) { ax_softmax_body<double>(a, out, rows, dim); }\0Aextern \22C\22 __global__ void axm_softmax_f32(const float* a, float* out, long long rows, long long dim) { ax_softmax_body<float>(a, out, rows, dim); }\0A\0A/* ------------------------------------------------------------------ */\0A/* IEEE binary16 stored as unsigned short; arithmetic uses float and   */\0A/* rounds each external result to nearest-even.                        */\0A/* ------------------------------------------------------------------ */\0A\0A__device__ __forceinline__ float ax_h2f(unsigned short h) {\0A    unsigned u = (unsigned)h;\0A    unsigned sign = (u & 0x8000u) << 16;\0A    unsigned exp = (u >> 10) & 0x1fu;\0A    unsigned frac = u & 0x3ffu;\0A    if (exp == 0u) {\0A        if (frac == 0u) return __uint_as_float(sign);\0A        float v = ldexpf((float)frac, -24);\0A        return sign ? -v : v;\0A    }\0A    if (exp == 31u) return __uint_as_float(sign | 0x7f800000u | (frac << 13));\0A    return __uint_as_float(sign | ((exp + 112u) << 23) | (frac << 13));\0A}\0A\0A__device__ __forceinline__ unsigned short ax_f2h(float f) {\0A    unsigned x = __float_as_uint(f);\0A    unsigned sign = (x >> 16) & 0x8000u;\0A    unsigned exp = (x >> 23) & 0xffu;\0A    unsigned frac = x & 0x7fffffu;\0A    if (exp == 0xffu) return (unsigned short)(sign | (frac ? 0x7e00u : 0x7c00u));\0A    int e = (int)exp - 127;\0A    if (e > 15) return (unsigned short)(sign | 0x7c00u);\0A    if (e >= -14) {\0A        unsigned mant = frac >> 13;\0A        unsigned rem = frac & 0x1fffu;\0A        unsigned h = sign | ((unsigned)(e + 15) << 10) | mant;\0A        if (rem > 0x1000u || (rem == 0x1000u && (mant & 1u))) h++;\0A        return (unsigned short)h;\0A    }\0A    if (e < -25) return (unsigned short)sign;\0A    unsigned sig = frac | 0x800000u;\0A    unsigned shift = (unsigned)(-e - 1);\0A    if (shift >= 32u) return (unsigned short)sign;\0A    unsigned mant = sig >> shift;\0A    unsigned rem = sig & ((1u << shift) - 1u);\0A    unsigned half = 1u << (shift - 1);\0A    if (rem > half || (rem == half && (mant & 1u))) mant++;\0A    return (unsigned short)(sign | mant);\0A}\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_from_h(unsigned short h);\0Atemplate <> __device__ __forceinline__ float ax_from_h<float>(unsigned short h) { return ax_h2f(h); }\0Atemplate <> __device__ __forceinline__ double ax_from_h<double>(unsigned short h) { return (double)ax_h2f(h); }\0Atemplate <typename T> __device__ __forceinline__ unsigned short ax_to_h(T x);\0Atemplate <> __device__ __forceinline__ unsigned short ax_to_h<float>(float x) { return ax_f2h(x); }\0Atemplate <> __device__ __forceinline__ unsigned short ax_to_h<double>(double x) { return ax_f2h((float)x); }\0A\0A__device__ void ax_unary_f16_body(const unsigned short* a, unsigned short* out, long long n, long long op) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i < n) out[i] = ax_f2h(ax_unary(ax_h2f(a[i]), op));\0A}\0Aextern \22C\22 __global__ void axm_unary_f16(const unsigned short* a, unsigned short* out, long long n, long long op) { ax_unary_f16_body(a, out, n, op); }\0A\0A__device__ void ax_binary_f16_body(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i >= n) return;\0A    long long shape[8] = {sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7};\0A    long long ast[8] = {as0, as1, as2, as3, as4, as5, as6, as7};\0A    long long bst[8] = {bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7};\0A    long long rem = i, ao = 0, bo = 0;\0A    for (long long d = rank - 1; d >= 0; --d) {\0A        long long coord = rem % shape[d];\0A        rem /= shape[d];\0A        ao += coord * ast[d];\0A        bo += coord * bst[d];\0A    }\0A    out[i] = ax_f2h(ax_binary(ax_h2f(a[ao]), ax_h2f(b[bo]), op));\0A}\0Aextern \22C\22 __global__ void axm_binary_f16(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    ax_binary_f16_body(a, b, out, n, rank, op, sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7,\0A        as0, as1, as2, as3, as4, as5, as6, as7, bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7);\0A}\0A\0A__device__ void ax_matmul_f16_body(const unsigned short* a, const unsigned short* b, unsigned short* out, long long m, long long n, long long k) {\0A    long long idx = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (idx >= m * n) return;\0A    long long row = idx / n, col = idx % n;\0A    float acc = 0.0f;\0A    for (long long p = 0; p < k; ++p) acc += ax_h2f(a[row * k + p]) * ax_h2f(b[p * n + col]);\0A    out[idx] = ax_f2h(acc);\0A}\0Aextern \22C\22 __global__ void axm_matmul_f16(const unsigned short* a, const unsigned short* b, unsigned short* out, long long m, long long n, long long k) { ax_matmul_f16_body(a, b, out, m, n, k); }\0A\0A__device__ void ax_dot_f16_body(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n) {\0A    if (threadIdx.x != 0 || blockIdx.x != 0) return;\0A    float acc = 0.0f;\0A    for (long long i = 0; i < n; ++i) acc += ax_h2f(a[i]) * ax_h2f(b[i]);\0A    out[0] = ax_f2h(acc);\0A}\0Aextern \22C\22 __global__ void axm_dot_f16(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n) { ax_dot_f16_body(a, b, out, n); }\0A\0A__device__ void ax_reduce_f16_body(const unsigned short* a, unsigned short* out, long long n, long long op) {\0A    if (blockIdx.x != 0 || threadIdx.x != 0) return;\0A    if (op == 0 || op == 2) {\0A        float acc = 0.0f;\0A        for (long long i = 0; i < n; ++i) acc += ax_h2f(a[i]);\0A        out[0] = ax_f2h(op == 2 ? acc / (float)n : acc);\0A    } else if (op == 1) {\0A        float acc = 1.0f;\0A        for (long long i = 0; i < n; ++i) acc *= ax_h2f(a[i]);\0A        out[0] = ax_f2h(acc);\0A    } else if (op == 3) {\0A        float best = ax_h2f(a[0]);\0A        for (long long i = 1; i < n; ++i) { float v = ax_h2f(a[i]); if (v > best) best = v; }\0A        out[0] = ax_f2h(best);\0A    } else {\0A        float best = ax_h2f(a[0]);\0A        for (long long i = 1; i < n; ++i) { float v = ax_h2f(a[i]); if (v < best) best = v; }\0A        out[0] = ax_f2h(best);\0A    }\0A}\0Aextern \22C\22 __global__ void axm_reduce_f16(const unsigned short* a, unsigned short* out, long long n, long long op) { ax_reduce_f16_body(a, out, n, op); }\0A\0A__device__ void ax_axis_f16_body(const unsigned short* a, unsigned short* out, long long nout, long long outer, long long inner, long long ksize, long long op) {\0A    long long o = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (o >= nout) return;\0A    long long oi = o / inner, ii = o % inner;\0A    long long base = (oi * ksize) * inner + ii;\0A    if (op == 0 || op == 1) {\0A        float acc = 0.0f;\0A        for (long long k = 0; k < ksize; ++k) acc += ax_h2f(a[base + k * inner]);\0A        out[o] = ax_f2h(op == 1 ? acc / (float)ksize : acc);\0A    } else if (op == 2) {\0A        float best = ax_h2f(a[base]);\0A        for (long long k = 1; k < ksize; ++k) { float v = ax_h2f(a[base + k * inner]); if (v > best) best = v; }\0A        out[o] = ax_f2h(best);\0A    } else {\0A        float best = ax_h2f(a[base]);\0A        for (long long k = 1; k < ksize; ++k) { float v = ax_h2f(a[base + k * inner]); if (v < best) best = v; }\0A        out[o] = ax_f2h(best);\0A    }\0A}\0Aextern \22C\22 __global__ void axm_axis_f16(const unsigned short* a, unsigned short* out, long long nout, long long outer, long long inner, long long ksize, long long op) { ax_axis_f16_body(a, out, nout, outer, inner, ksize, op); }\0A\0A__device__ void ax_softmax_f16_body(const unsigned short* a, unsigned short* out, long long rows, long long dim) {\0A    long long r = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (r >= rows) return;\0A    long long base = r * dim;\0A    float best = ax_h2f(a[base]);\0A    for (long long k = 1; k < dim; ++k) { float v = ax_h2f(a[base + k]); if (v > best) best = v; }\0A    float sum = 0.0f;\0A    for (long long k = 0; k < dim; ++k) sum += expf(ax_h2f(a[base + k]) - best);\0A    for (long long k = 0; k < dim; ++k) out[base + k] = ax_f2h(expf(ax_h2f(a[base + k]) - best) / sum);\0A}\0Aextern \22C\22 __global__ void axm_softmax_f16(const unsigned short* a, unsigned short* out, long long rows, long long dim) { ax_softmax_f16_body(a, out, rows, dim); }\0A\00"
@axm_str_218 = internal unnamed_addr constant [49 x i8] c"cuda: invalid shape or negative broadcast stride\00"
@axm_str_219 = internal unnamed_addr constant [56 x i8] c"cuda: broadcast strides address outside an input vector\00"
@axm_str_220 = internal unnamed_addr constant [14 x i8] c"axm_unary_f64\00"
@axm_str_221 = internal unnamed_addr constant [57 x i8] c"cuda: binary kernels support at most 8 tensor dimensions\00"
@axm_str_222 = internal unnamed_addr constant [56 x i8] c"cuda: broadcast stride count does not match output rank\00"
@axm_str_223 = internal unnamed_addr constant [15 x i8] c"axm_binary_f64\00"
@axm_str_224 = internal unnamed_addr constant [41 x i8] c"cuda: matmul dimensions must be positive\00"
@axm_str_225 = internal unnamed_addr constant [50 x i8] c"cuda: matmul buffer sizes do not match dimensions\00"
@axm_str_226 = internal unnamed_addr constant [15 x i8] c"axm_matmul_f64\00"
@axm_str_227 = internal unnamed_addr constant [54 x i8] c"cuda: dot operands must have the same non-zero length\00"
@axm_str_228 = internal unnamed_addr constant [12 x i8] c"axm_dot_f64\00"
@axm_str_229 = internal unnamed_addr constant [49 x i8] c"cuda: full reduction requires a non-empty tensor\00"
@axm_str_230 = internal unnamed_addr constant [15 x i8] c"axm_reduce_f64\00"
@axm_str_231 = internal unnamed_addr constant [39 x i8] c"cuda: axis dimensions must be positive\00"
@axm_str_232 = internal unnamed_addr constant [59 x i8] c"cuda: axis reduction buffer size does not match dimensions\00"
@axm_str_233 = internal unnamed_addr constant [13 x i8] c"axm_axis_f64\00"
@axm_str_234 = internal unnamed_addr constant [42 x i8] c"cuda: softmax dimensions must be positive\00"
@axm_str_235 = internal unnamed_addr constant [52 x i8] c"cuda: softmax buffer size does not match dimensions\00"
@axm_str_236 = internal unnamed_addr constant [16 x i8] c"axm_softmax_f64\00"
@axm_str_237 = internal unnamed_addr constant [14 x i8] c"axm_unary_f32\00"
@axm_str_238 = internal unnamed_addr constant [15 x i8] c"axm_binary_f32\00"
@axm_str_239 = internal unnamed_addr constant [15 x i8] c"axm_matmul_f32\00"
@axm_str_240 = internal unnamed_addr constant [12 x i8] c"axm_dot_f32\00"
@axm_str_241 = internal unnamed_addr constant [15 x i8] c"axm_reduce_f32\00"
@axm_str_242 = internal unnamed_addr constant [13 x i8] c"axm_axis_f32\00"
@axm_str_243 = internal unnamed_addr constant [16 x i8] c"axm_softmax_f32\00"
@axm_str_244 = internal unnamed_addr constant [14 x i8] c"axm_unary_f16\00"
@axm_str_245 = internal unnamed_addr constant [15 x i8] c"axm_binary_f16\00"
@axm_str_246 = internal unnamed_addr constant [15 x i8] c"axm_matmul_f16\00"
@axm_str_247 = internal unnamed_addr constant [12 x i8] c"axm_dot_f16\00"
@axm_str_248 = internal unnamed_addr constant [15 x i8] c"axm_reduce_f16\00"
@axm_str_249 = internal unnamed_addr constant [13 x i8] c"axm_axis_f16\00"
@axm_str_250 = internal unnamed_addr constant [16 x i8] c"axm_softmax_f16\00"
@axm_str_251 = internal unnamed_addr constant [4 x i8] c"...\00"
@axm_str_252 = internal unnamed_addr constant [1 x i8] c"\00"
@axm_str_253 = internal unnamed_addr constant [10 x i8] c"<unknown>\00"
@axm_str_254 = internal unnamed_addr constant [5 x i8] c"time\00"
@axm_str_255 = internal unnamed_addr constant [5 x i8] c"kind\00"
@axm_str_256 = internal unnamed_addr constant [6 x i8] c"level\00"
@axm_str_257 = internal unnamed_addr constant [11 x i8] c"expression\00"
@axm_str_258 = internal unnamed_addr constant [8 x i8] c"message\00"
@axm_str_259 = internal unnamed_addr constant [11 x i8] c"sourceFile\00"
@axm_str_260 = internal unnamed_addr constant [5 x i8] c"line\00"
@axm_str_261 = internal unnamed_addr constant [7 x i8] c"member\00"
@axm_str_262 = internal unnamed_addr constant [9 x i8] c"threadId\00"
@axm_str_263 = internal unnamed_addr constant [10 x i8] c"elapsedMs\00"
@axm_str_264 = internal unnamed_addr constant [10 x i8] c"succeeded\00"
@axm_str_265 = internal unnamed_addr constant [10 x i8] c"Assertion\00"
@axm_str_266 = internal unnamed_addr constant [11 x i8] c"[audit] {}\00"
@axm_str_267 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_268 = internal unnamed_addr constant [21 x i8] c"Assertion failed: {}\00"
@axm_str_269 = internal unnamed_addr constant [8 x i8] c"{} ({})\00"
@axm_str_270 = internal unnamed_addr constant [4 x i8] c"wrn\00"
@axm_str_271 = internal unnamed_addr constant [8 x i8] c"Capture\00"
@axm_str_272 = internal unnamed_addr constant [6 x i8] c"debug\00"
@axm_str_273 = internal unnamed_addr constant [24 x i8] c"captured {} variable(s)\00"
@axm_str_274 = internal unnamed_addr constant [44 x i8] c"audit_snapshot: keys/values length mismatch\00"
@axm_str_275 = internal unnamed_addr constant [35 x i8] c"expected '{}' but actually is '{}'\00"
@axm_str_276 = internal unnamed_addr constant [6 x i8] c"Scope\00"
@axm_str_277 = internal unnamed_addr constant [18 x i8] c"scope {} finished\00"
@axm_str_278 = internal unnamed_addr constant [8 x i8] c"{} = {}\00"
@axm_str_279 = internal unnamed_addr constant [5 x i8] c"Mark\00"
@axm_str_280 = internal unnamed_addr constant [4 x i8] c"inf\00"
@axm_str_281 = internal unnamed_addr constant [25 x i8] c"match: no clause matched\00"
@axm_str_282 = internal unnamed_addr constant [41 x i8] c"[{}] [{}] {} ({}) @ {}:{} {}ms status={}\00"
@axm_str_283 = internal unnamed_addr constant [55 x i8] c"DebugAudit: {} capture(s), {} failure(s), {} record(s)\00"
@axm_str_284 = internal unnamed_addr constant [32 x i8] c"--- Captures (Name | Value) ---\00"
@axm_str_285 = internal unnamed_addr constant [10 x i8] c"  {} | {}\00"
@axm_str_286 = internal unnamed_addr constant [16 x i8] c"  <no captures>\00"
@axm_str_287 = internal unnamed_addr constant [82 x i8] c"--- Records (Time | Kind | Level | Message | Location | Elapsed(ms) | Status) ---\00"
@axm_str_288 = internal unnamed_addr constant [5 x i8] c"  {}\00"
@axm_str_289 = internal unnamed_addr constant [15 x i8] c"  <no records>\00"
@axm_str_290 = internal unnamed_addr constant [9 x i8] c"captures\00"
@axm_str_291 = internal unnamed_addr constant [13 x i8] c"failureCount\00"
@axm_str_292 = internal unnamed_addr constant [8 x i8] c"records\00"
@axm_str_293 = internal unnamed_addr constant [30 x i8] c"json: unexpected end of input\00"
@axm_str_294 = internal unnamed_addr constant [20 x i8] c"json: expected '{}'\00"
@axm_str_295 = internal unnamed_addr constant [37 x i8] c"json: invalid hex digit in \5Cu escape\00"
@axm_str_296 = internal unnamed_addr constant [26 x i8] c"json: truncated \5Cu escape\00"
@axm_str_297 = internal unnamed_addr constant [2 x i8] c"\22\00"
@axm_str_298 = internal unnamed_addr constant [2 x i8] c"\5C\00"
@axm_str_299 = internal unnamed_addr constant [2 x i8] c"/\00"
@axm_str_300 = internal unnamed_addr constant [26 x i8] c"json: unterminated escape\00"
@axm_str_301 = internal unnamed_addr constant [28 x i8] c"json: invalid low surrogate\00"
@axm_str_302 = internal unnamed_addr constant [31 x i8] c"json: unexpected low surrogate\00"
@axm_str_303 = internal unnamed_addr constant [31 x i8] c"json: invalid escape character\00"
@axm_str_304 = internal unnamed_addr constant [26 x i8] c"json: unterminated string\00"
@axm_str_305 = internal unnamed_addr constant [44 x i8] c"json: unescaped control character in string\00"
@axm_str_306 = internal unnamed_addr constant [3 x i8] c"\5C\22\00"
@axm_str_307 = internal unnamed_addr constant [3 x i8] c"\5C\5C\00"
@axm_str_308 = internal unnamed_addr constant [3 x i8] c"\5Cb\00"
@axm_str_309 = internal unnamed_addr constant [3 x i8] c"\5Cf\00"
@axm_str_310 = internal unnamed_addr constant [3 x i8] c"\5Cn\00"
@axm_str_311 = internal unnamed_addr constant [3 x i8] c"\5Cr\00"
@axm_str_312 = internal unnamed_addr constant [3 x i8] c"\5Ct\00"
@axm_str_313 = internal unnamed_addr constant [3 x i8] c"\5Cu\00"
@axm_str_314 = internal unnamed_addr constant [7 x i8] c"number\00"
@axm_str_315 = internal unnamed_addr constant [29 x i8] c"json: invalid number literal\00"
@axm_str_316 = internal unnamed_addr constant [6 x i8] c"array\00"
@axm_str_317 = internal unnamed_addr constant [25 x i8] c"json: unterminated array\00"
@axm_str_318 = internal unnamed_addr constant [35 x i8] c"json: expected ',' or ']' in array\00"
@axm_str_319 = internal unnamed_addr constant [7 x i8] c"object\00"
@axm_str_320 = internal unnamed_addr constant [26 x i8] c"json: unterminated object\00"
@axm_str_321 = internal unnamed_addr constant [36 x i8] c"json: expected ',' or '}' in object\00"
@axm_str_322 = internal unnamed_addr constant [37 x i8] c"json: invalid literal, expected '{}'\00"
@axm_str_323 = internal unnamed_addr constant [7 x i8] c"string\00"
@axm_str_324 = internal unnamed_addr constant [5 x i8] c"bool\00"
@axm_str_325 = internal unnamed_addr constant [5 x i8] c"null\00"
@axm_str_326 = internal unnamed_addr constant [27 x i8] c"json: unexpected character\00"
@axm_str_327 = internal unnamed_addr constant [43 x i8] c"json: trailing characters after root value\00"
@axm_str_328 = internal unnamed_addr constant [3 x i8] c"  \00"
@axm_str_329 = internal unnamed_addr constant [3 x i8] c"{}\00"
@axm_str_330 = internal unnamed_addr constant [3 x i8] c"[]\00"
@axm_str_331 = internal unnamed_addr constant [3 x i8] c"{\0A\00"
@axm_str_332 = internal unnamed_addr constant [3 x i8] c"[\0A\00"
@axm_str_333 = internal unnamed_addr constant [3 x i8] c",\0A\00"
@axm_str_334 = internal unnamed_addr constant [2 x i8] c"}\00"
@axm_str_335 = internal unnamed_addr constant [2 x i8] c"]\00"
@axm_str_336 = internal unnamed_addr constant [2 x i8] c"{\00"
@axm_str_337 = internal unnamed_addr constant [2 x i8] c"[\00"
@axm_str_338 = internal unnamed_addr constant [2 x i8] c",\00"
@axm_str_339 = internal unnamed_addr constant [3 x i8] c": \00"
@axm_str_340 = internal unnamed_addr constant [2 x i8] c":\00"
@axm_str_341 = internal unnamed_addr constant [39 x i8] c"json_object: key/value length mismatch\00"
@axm_str_342 = internal unnamed_addr constant [75 x i8] c"cuda: embedded resource compiles and executes; bad source reports an error\00"
@axm_str_343 = internal unnamed_addr constant [23 x i8] c"__axc_audit_runner.axm\00"
@axm_str_344 = internal unnamed_addr constant [5 x i8] c"main\00"
@axm_str_345 = internal unnamed_addr constant [5 x i8] c"test\00"
@axm_str_346 = internal unnamed_addr constant [31 x i8] c"(test_cuda_runtime_and_kernel)\00"
@axm_str_347 = internal unnamed_addr constant [71 x i8] c"tensor: CUDA F64 elementwise, matmul, reductions and softmax match CPU\00"
@axm_str_348 = internal unnamed_addr constant [26 x i8] c"(test_tensor_f64_backend)\00"
@axm_str_349 = internal unnamed_addr constant [70 x i8] c"tensor: CUDA F32 operations match CPU and auto mode falls back safely\00"
@axm_str_350 = internal unnamed_addr constant [26 x i8] c"(test_tensor_f32_backend)\00"
@axm_str_351 = internal unnamed_addr constant [78 x i8] c"tensor: auto mode produces CPU results when CUDA is unavailable or unselected\00"
@axm_str_352 = internal unnamed_addr constant [24 x i8] c"(test_tensor_auto_mode)\00"
@axm_str_353 = internal unnamed_addr constant [66 x i8] c"tensor: FP16 IEEE encoding, rounding, creations and CPU operators\00"
@axm_str_354 = internal unnamed_addr constant [22 x i8] c"(test_tensor_f16_cpu)\00"
@axm_str_355 = internal unnamed_addr constant [51 x i8] c"tensor: FP16 CUDA kernels match CPU FP16 operators\00"
@axm_str_356 = internal unnamed_addr constant [23 x i8] c"(test_tensor_f16_cuda)\00"
@axm_str_357 = internal unnamed_addr constant [17 x i8] c"0123456789abcdef\00"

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
  ret i64 %sel32
}


define internal ptr @axm_fn_audit_vec6(double %p0, double %p1, double %p2, double %p3, double %p4, double %p5) {
entry:
  %a9 = alloca ptr
  %a6 = alloca double
  %a5 = alloca double
  %a4 = alloca double
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  store double %p1, ptr %a2
  store double %p2, ptr %a3
  store double %p3, ptr %a4
  store double %p4, ptr %a5
  store double %p5, ptr %a6
  %cast7 = bitcast double 0.0 to i64
  %call8 = call ptr @axm_vec_fill(i64 6, i64 %cast7)
  store ptr %call8, ptr %a9
  %ld10 = load ptr, ptr %a9
  %ld11 = load double, ptr %a1
  %cast12 = bitcast double %ld11 to i64
  call void @axm_vec_set(ptr %ld10, i64 0, i64 %cast12)
  %ld13 = load ptr, ptr %a9
  %ld14 = load double, ptr %a2
  %cast15 = bitcast double %ld14 to i64
  call void @axm_vec_set(ptr %ld13, i64 1, i64 %cast15)
  %ld16 = load ptr, ptr %a9
  %ld17 = load double, ptr %a3
  %cast18 = bitcast double %ld17 to i64
  call void @axm_vec_set(ptr %ld16, i64 2, i64 %cast18)
  %ld19 = load ptr, ptr %a9
  %ld20 = load double, ptr %a4
  %cast21 = bitcast double %ld20 to i64
  call void @axm_vec_set(ptr %ld19, i64 3, i64 %cast21)
  %ld22 = load ptr, ptr %a9
  %ld23 = load double, ptr %a5
  %cast24 = bitcast double %ld23 to i64
  call void @axm_vec_set(ptr %ld22, i64 4, i64 %cast24)
  %ld25 = load ptr, ptr %a9
  %ld26 = load double, ptr %a6
  %cast27 = bitcast double %ld26 to i64
  call void @axm_vec_set(ptr %ld25, i64 5, i64 %cast27)
  %ld28 = load ptr, ptr %a9
  ret ptr %ld28
}


define internal ptr @axm_fn_audit_vec3(double %p0, double %p1, double %p2) {
entry:
  %a6 = alloca ptr
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  store double %p1, ptr %a2
  store double %p2, ptr %a3
  %cast4 = bitcast double 0.0 to i64
  %call5 = call ptr @axm_vec_fill(i64 3, i64 %cast4)
  store ptr %call5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %ld8 = load double, ptr %a1
  %cast9 = bitcast double %ld8 to i64
  call void @axm_vec_set(ptr %ld7, i64 0, i64 %cast9)
  %ld10 = load ptr, ptr %a6
  %ld11 = load double, ptr %a2
  %cast12 = bitcast double %ld11 to i64
  call void @axm_vec_set(ptr %ld10, i64 1, i64 %cast12)
  %ld13 = load ptr, ptr %a6
  %ld14 = load double, ptr %a3
  %cast15 = bitcast double %ld14 to i64
  call void @axm_vec_set(ptr %ld13, i64 2, i64 %cast15)
  %ld16 = load ptr, ptr %a6
  ret ptr %ld16
}


define internal i1 @axm_fn_test_cuda_runtime_and_kernel() {
entry:
  %a36 = alloca ptr
  %a21 = alloca i64
  %a18 = alloca i64
  %a16 = alloca ptr
  %a13 = alloca ptr
  %a7 = alloca i1
  %a2 = alloca ptr
  %call1 = call ptr @axm_fn_cuda_status()
  store ptr %call1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_str_starts_with(ptr %ld3, ptr @axm_str_3)
  %cmp5 = icmp ne i64 %call4, 0
  %bin6 = xor i1 %cmp5, true
  br i1 %bin6, label %then8, label %else9
then8:
  %ld11 = load ptr, ptr %a2
  call void @axm_fn_debug_audit_capture_as(ptr @axm_str_4, ptr %ld11)
  store i1 true, ptr %a7
  br label %ifend10
else9:
  %call12 = call ptr @axm_fn_audit_vec3(double 1.0, double 2.0, double -3.0)
  store ptr %call12, ptr %a13
  %ld14 = load ptr, ptr %a13
  %call15 = call ptr @axm_fn_cuda_f64_unary(i64 0, ptr %ld14)
  store ptr %call15, ptr %a16
  %call17 = call i64 @axm_cuda_compile(ptr @axm_str_5, ptr @axm_str_6)
  store i64 %call17, ptr %a18
  %call19 = call ptr @axm_fn_cuda_last_error()
  %call20 = call i64 @axm_str_len(ptr %call19)
  store i64 %call20, ptr %a21
  %ld22 = load ptr, ptr %a2
  call void @axm_fn_debug_audit_capture_as(ptr @axm_str_7, ptr %ld22)
  %ld23 = load i64, ptr %a18
  %cmp24 = icmp eq i64 %ld23, 0
  %call25 = call i1 @axm_fn_debug_audit_test(i1 %cmp24, ptr @axm_str_8, ptr @axm_str_9, i64 25, ptr @axm_str_10)
  %ld26 = load i64, ptr %a21
  %call27 = call i32 @axm_cmp_i64(i64 %ld26, i64 0)
  %cmp28 = icmp eq i32 %call27, 2
  %call29 = call i1 @axm_fn_debug_audit_test(i1 %cmp28, ptr @axm_str_11, ptr @axm_str_9, i64 26, ptr @axm_str_10)
  %ld30 = load ptr, ptr %a16
  %call31 = call ptr @axm_fn_audit_vec3(double -1.0, double -2.0, double 3.0)
  %call32 = call i1 @axm_fn_audit_all_close(ptr %ld30, ptr %call31, double 1.0E-12, double 1.0E-12)
  %call33 = call i1 @axm_fn_debug_audit_test(i1 %call32, ptr @axm_str_12, ptr @axm_str_9, i64 27, ptr @axm_str_10)
  %ld34 = load ptr, ptr %a13
  %call35 = call ptr @axm_fn_cuda_f64_unary(i64 0, ptr %ld34)
  store ptr %call35, ptr %a36
  %ld37 = load ptr, ptr %a36
  %call38 = call ptr @axm_fn_audit_vec3(double -1.0, double -2.0, double 3.0)
  %call39 = call i1 @axm_fn_audit_all_close(ptr %ld37, ptr %call38, double 1.0E-12, double 1.0E-12)
  %call40 = call i1 @axm_fn_debug_audit_test(i1 %call39, ptr @axm_str_13, ptr @axm_str_9, i64 29, ptr @axm_str_10)
  %call41 = call ptr @axm_fn_cuda_last_error()
  %call42 = call i64 @axm_str_len(ptr %call41)
  %cmp43 = icmp eq i64 %call42, 0
  %call44 = call i1 @axm_fn_debug_audit_test(i1 %cmp43, ptr @axm_str_14, ptr @axm_str_9, i64 30, ptr @axm_str_10)
  store i1 true, ptr %a7
  br label %ifend10
ifend10:
  %ld45 = load i1, ptr %a7
  ret i1 %ld45
}


define internal i1 @axm_fn_audit_all_close(ptr %p0, ptr %p1, double %p2, double %p3) {
entry:
  %a57 = alloca i1
  %a49 = alloca i1
  %a21 = alloca i1
  %a15 = alloca i64
  %a11 = alloca i1
  %a4 = alloca double
  %a3 = alloca double
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store double %p2, ptr %a3
  store double %p3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %cmp9 = icmp eq i64 %call6, %call8
  %bin10 = xor i1 %cmp9, true
  br i1 %bin10, label %then12, label %else13
then12:
  store i1 false, ptr %a11
  br label %ifend14
else13:
  store i64 0, ptr %a15
  br label %loop_header16
ifend14:
  %ld60 = load i1, ptr %a11
  ret i1 %ld60
loop_header16:
  %ld17 = load i64, ptr %a15
  %ld18 = load ptr, ptr %a1
  %call19 = call i64 @axm_vec_len(ptr %ld18)
  %cmp20 = icmp eq i64 %ld17, %call19
  br i1 %cmp20, label %then22, label %else23
then22:
  store i1 true, ptr %a21
  br label %ifend24
else23:
  %ld25 = load ptr, ptr %a1
  %ld26 = load i64, ptr %a15
  %call27 = call i64 @axm_vec_at(ptr %ld25, i64 %ld26)
  %cast28 = bitcast i64 %call27 to double
  %ld29 = load ptr, ptr %a2
  %ld30 = load i64, ptr %a15
  %call31 = call i64 @axm_vec_at(ptr %ld29, i64 %ld30)
  %cast32 = bitcast i64 %call31 to double
  %bin33 = fsub double %cast28, %cast32
  %cmp34 = fcmp olt double %bin33, 0.0
  %bin35 = fsub double 0.0, %bin33
  %sel36 = select i1 %cmp34, double %bin35, double %bin33
  %ld37 = load double, ptr %a4
  %ld38 = load double, ptr %a3
  %ld39 = load ptr, ptr %a2
  %ld40 = load i64, ptr %a15
  %call41 = call i64 @axm_vec_at(ptr %ld39, i64 %ld40)
  %cast42 = bitcast i64 %call41 to double
  %cmp43 = fcmp olt double %cast42, 0.0
  %bin44 = fsub double 0.0, %cast42
  %sel45 = select i1 %cmp43, double %bin44, double %cast42
  %bin46 = fmul double %ld38, %sel45
  %bin47 = fadd double %ld37, %bin46
  %cmp48 = fcmp ole double %sel36, %bin47
  br i1 %cmp48, label %then50, label %else51
ifend24:
  %ld56 = load i1, ptr %a21
  store i1 %ld56, ptr %a57
  br label %loop_exit58
then50:
  %ld53 = load i64, ptr %a15
  %bin54 = add i64 %ld53, 1
  store i64 %bin54, ptr %a15
  br label %loop_header16
else51:
  store i1 false, ptr %a49
  br label %ifend52
ifend52:
  %ld55 = load i1, ptr %a49
  store i1 %ld55, ptr %a21
  br label %ifend24
loop_exit58:
  %ld59 = load i1, ptr %a57
  store i1 %ld59, ptr %a11
  br label %ifend14
}


define internal i1 @axm_fn_test_tensor_f64_backend() {
entry:
  %a103 = alloca ptr
  %a100 = alloca ptr
  %a97 = alloca ptr
  %a94 = alloca ptr
  %a91 = alloca ptr
  %a88 = alloca ptr
  %a85 = alloca ptr
  %a82 = alloca ptr
  %a79 = alloca ptr
  %a76 = alloca ptr
  %a73 = alloca ptr
  %a69 = alloca ptr
  %a65 = alloca ptr
  %a62 = alloca ptr
  %a59 = alloca ptr
  %a55 = alloca ptr
  %a51 = alloca ptr
  %a45 = alloca ptr
  %a42 = alloca ptr
  %a39 = alloca ptr
  %a35 = alloca ptr
  %a31 = alloca ptr
  %a22 = alloca ptr
  %a18 = alloca ptr
  %a11 = alloca ptr
  %a3 = alloca i1
  %call1 = call i1 @axm_fn_cuda_available_x003F()
  %bin2 = xor i1 %call1, true
  br i1 %bin2, label %then4, label %else5
then4:
  %call7 = call ptr @axm_fn_cuda_status()
  call void @axm_fn_debug_audit_capture_as(ptr @axm_str_15, ptr %call7)
  store i1 true, ptr %a3
  br label %ifend6
else5:
  %call8 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call8, i64 2)
  call void @axm_vec_push(ptr %call8, i64 1)
  %cast9 = bitcast double 0.0 to i64
  %call10 = call ptr @axm_vec_fill(i64 2, i64 %cast9)
  store ptr %call10, ptr %a11
  %ld12 = load ptr, ptr %a11
  %cast13 = bitcast double 1.5 to i64
  call void @axm_vec_set(ptr %ld12, i64 0, i64 %cast13)
  %ld14 = load ptr, ptr %a11
  %cast15 = bitcast double 2.0 to i64
  call void @axm_vec_set(ptr %ld14, i64 1, i64 %cast15)
  %ld16 = load ptr, ptr %a11
  %call17 = call ptr @axm_fn_tensor_f64_new(ptr %call8, ptr %ld16)
  store ptr %call17, ptr %a18
  %call19 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call19, i64 1)
  call void @axm_vec_push(ptr %call19, i64 3)
  %cast20 = bitcast double 0.0 to i64
  %call21 = call ptr @axm_vec_fill(i64 3, i64 %cast20)
  store ptr %call21, ptr %a22
  %ld23 = load ptr, ptr %a22
  %cast24 = bitcast double 3.0 to i64
  call void @axm_vec_set(ptr %ld23, i64 0, i64 %cast24)
  %ld25 = load ptr, ptr %a22
  %cast26 = bitcast double 4.0 to i64
  call void @axm_vec_set(ptr %ld25, i64 1, i64 %cast26)
  %ld27 = load ptr, ptr %a22
  %cast28 = bitcast double 2.0 to i64
  call void @axm_vec_set(ptr %ld27, i64 2, i64 %cast28)
  %ld29 = load ptr, ptr %a22
  %call30 = call ptr @axm_fn_tensor_f64_new(ptr %call19, ptr %ld29)
  store ptr %call30, ptr %a31
  %call32 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call32, i64 2)
  call void @axm_vec_push(ptr %call32, i64 3)
  %call33 = call ptr @axm_fn_audit_vec6(double 1.0, double 2.0, double 3.0, double 4.0, double 5.0, double 6.0)
  %call34 = call ptr @axm_fn_tensor_f64_new(ptr %call32, ptr %call33)
  store ptr %call34, ptr %a35
  %call36 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call36, i64 3)
  call void @axm_vec_push(ptr %call36, i64 2)
  %call37 = call ptr @axm_fn_audit_vec6(double 7.0, double 8.0, double 9.0, double 10.0, double 11.0, double 12.0)
  %call38 = call ptr @axm_fn_tensor_f64_new(ptr %call36, ptr %call37)
  store ptr %call38, ptr %a39
  %call40 = call ptr @axm_fn_audit_vec3(double 1.0, double 2.0, double 3.0)
  %call41 = call ptr @axm_fn_tensor_f64_vector(ptr %call40)
  store ptr %call41, ptr %a42
  %call43 = call ptr @axm_fn_audit_vec3(double 4.0, double 0.5, double -1.0)
  %call44 = call ptr @axm_fn_tensor_f64_vector(ptr %call43)
  store ptr %call44, ptr %a45
  call void @axm_fn_tensor_set_backend(ptr @axm_str_16)
  %call46 = call ptr @axm_fn_tensor_backend()
  %call47 = call i1 @axm_fn_debug_audit_are_equal(ptr %call46, ptr @axm_str_16, ptr @axm_str_17, ptr @axm_str_9, i64 55, ptr @axm_str_18)
  %ld48 = load ptr, ptr %a18
  %ld49 = load ptr, ptr %a31
  %call50 = call ptr @axm_fn_tensor_f64_add(ptr %ld48, ptr %ld49)
  store ptr %call50, ptr %a51
  %ld52 = load ptr, ptr %a18
  %ld53 = load ptr, ptr %a31
  %call54 = call ptr @axm_fn_tensor_f64_mul(ptr %ld52, ptr %ld53)
  store ptr %call54, ptr %a55
  %ld56 = load ptr, ptr %a18
  %ld57 = load ptr, ptr %a31
  %call58 = call ptr @axm_fn_tensor_f64_pow(ptr %ld56, ptr %ld57)
  store ptr %call58, ptr %a59
  %ld60 = load ptr, ptr %a35
  %call61 = call ptr @axm_fn_tensor_f64_exp(ptr %ld60)
  store ptr %call61, ptr %a62
  %ld63 = load ptr, ptr %a35
  %call64 = call ptr @axm_fn_tensor_f64_tanh(ptr %ld63)
  store ptr %call64, ptr %a65
  %ld66 = load ptr, ptr %a35
  %ld67 = load ptr, ptr %a39
  %call68 = call ptr @axm_fn_tensor_f64_matmul(ptr %ld66, ptr %ld67)
  store ptr %call68, ptr %a69
  %ld70 = load ptr, ptr %a42
  %ld71 = load ptr, ptr %a45
  %call72 = call ptr @axm_fn_tensor_f64_dot(ptr %ld70, ptr %ld71)
  store ptr %call72, ptr %a73
  %ld74 = load ptr, ptr %a35
  %call75 = call ptr @axm_fn_tensor_f64_reduce_sum(ptr %ld74)
  store ptr %call75, ptr %a76
  %ld77 = load ptr, ptr %a35
  %call78 = call ptr @axm_fn_tensor_f64_reduce_prod(ptr %ld77)
  store ptr %call78, ptr %a79
  %ld80 = load ptr, ptr %a35
  %call81 = call ptr @axm_fn_tensor_f64_reduce_mean(ptr %ld80)
  store ptr %call81, ptr %a82
  %ld83 = load ptr, ptr %a35
  %call84 = call ptr @axm_fn_tensor_f64_reduce_max(ptr %ld83)
  store ptr %call84, ptr %a85
  %ld86 = load ptr, ptr %a35
  %call87 = call ptr @axm_fn_tensor_f64_reduce_min(ptr %ld86)
  store ptr %call87, ptr %a88
  %ld89 = load ptr, ptr %a35
  %call90 = call ptr @axm_fn_tensor_f64_sum_axis(ptr %ld89, i64 1)
  store ptr %call90, ptr %a91
  %ld92 = load ptr, ptr %a35
  %call93 = call ptr @axm_fn_tensor_f64_mean_axis(ptr %ld92, i64 0)
  store ptr %call93, ptr %a94
  %ld95 = load ptr, ptr %a35
  %call96 = call ptr @axm_fn_tensor_f64_max_axis(ptr %ld95, i64 0)
  store ptr %call96, ptr %a97
  %ld98 = load ptr, ptr %a35
  %call99 = call ptr @axm_fn_tensor_f64_min_axis(ptr %ld98, i64 1)
  store ptr %call99, ptr %a100
  %ld101 = load ptr, ptr %a35
  %call102 = call ptr @axm_fn_tensor_f64_softmax(ptr %ld101)
  store ptr %call102, ptr %a103
  call void @axm_fn_tensor_set_backend(ptr @axm_str_19)
  %call104 = call ptr @axm_fn_tensor_backend()
  %call105 = call i1 @axm_fn_debug_audit_are_equal(ptr %call104, ptr @axm_str_19, ptr @axm_str_20, ptr @axm_str_9, i64 74, ptr @axm_str_18)
  %ld106 = load ptr, ptr %a51
  %ld107 = load ptr, ptr %a18
  %ld108 = load ptr, ptr %a31
  %call109 = call ptr @axm_fn_tensor_f64_add(ptr %ld107, ptr %ld108)
  %call110 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld106, ptr %call109, double 1.0E-12, double 1.0E-12)
  %call111 = call i1 @axm_fn_debug_audit_test(i1 %call110, ptr @axm_str_21, ptr @axm_str_9, i64 75, ptr @axm_str_18)
  %ld112 = load ptr, ptr %a55
  %ld113 = load ptr, ptr %a18
  %ld114 = load ptr, ptr %a31
  %call115 = call ptr @axm_fn_tensor_f64_mul(ptr %ld113, ptr %ld114)
  %call116 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld112, ptr %call115, double 1.0E-12, double 1.0E-12)
  %call117 = call i1 @axm_fn_debug_audit_test(i1 %call116, ptr @axm_str_22, ptr @axm_str_9, i64 76, ptr @axm_str_18)
  %ld118 = load ptr, ptr %a59
  %ld119 = load ptr, ptr %a18
  %ld120 = load ptr, ptr %a31
  %call121 = call ptr @axm_fn_tensor_f64_pow(ptr %ld119, ptr %ld120)
  %call122 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld118, ptr %call121, double 1.0E-09, double 1.0E-09)
  %call123 = call i1 @axm_fn_debug_audit_test(i1 %call122, ptr @axm_str_23, ptr @axm_str_9, i64 77, ptr @axm_str_18)
  %ld124 = load ptr, ptr %a62
  %ld125 = load ptr, ptr %a35
  %call126 = call ptr @axm_fn_tensor_f64_exp(ptr %ld125)
  %call127 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld124, ptr %call126, double 1.0E-11, double 1.0E-11)
  %call128 = call i1 @axm_fn_debug_audit_test(i1 %call127, ptr @axm_str_24, ptr @axm_str_9, i64 78, ptr @axm_str_18)
  %ld129 = load ptr, ptr %a65
  %ld130 = load ptr, ptr %a35
  %call131 = call ptr @axm_fn_tensor_f64_tanh(ptr %ld130)
  %call132 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld129, ptr %call131, double 1.0E-11, double 1.0E-11)
  %call133 = call i1 @axm_fn_debug_audit_test(i1 %call132, ptr @axm_str_25, ptr @axm_str_9, i64 79, ptr @axm_str_18)
  %ld134 = load ptr, ptr %a69
  %ld135 = load ptr, ptr %a35
  %ld136 = load ptr, ptr %a39
  %call137 = call ptr @axm_fn_tensor_f64_matmul(ptr %ld135, ptr %ld136)
  %call138 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld134, ptr %call137, double 1.0E-11, double 1.0E-11)
  %call139 = call i1 @axm_fn_debug_audit_test(i1 %call138, ptr @axm_str_26, ptr @axm_str_9, i64 80, ptr @axm_str_18)
  %ld140 = load ptr, ptr %a73
  %ld141 = load ptr, ptr %a42
  %ld142 = load ptr, ptr %a45
  %call143 = call ptr @axm_fn_tensor_f64_dot(ptr %ld141, ptr %ld142)
  %call144 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld140, ptr %call143, double 1.0E-11, double 1.0E-11)
  %call145 = call i1 @axm_fn_debug_audit_test(i1 %call144, ptr @axm_str_27, ptr @axm_str_9, i64 81, ptr @axm_str_18)
  %ld146 = load ptr, ptr %a76
  %ld147 = load ptr, ptr %a35
  %call148 = call ptr @axm_fn_tensor_f64_reduce_sum(ptr %ld147)
  %call149 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld146, ptr %call148, double 1.0E-11, double 1.0E-11)
  %call150 = call i1 @axm_fn_debug_audit_test(i1 %call149, ptr @axm_str_28, ptr @axm_str_9, i64 82, ptr @axm_str_18)
  %ld151 = load ptr, ptr %a79
  %ld152 = load ptr, ptr %a35
  %call153 = call ptr @axm_fn_tensor_f64_reduce_prod(ptr %ld152)
  %call154 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld151, ptr %call153, double 1.0E-09, double 1.0E-09)
  %call155 = call i1 @axm_fn_debug_audit_test(i1 %call154, ptr @axm_str_29, ptr @axm_str_9, i64 83, ptr @axm_str_18)
  %ld156 = load ptr, ptr %a82
  %ld157 = load ptr, ptr %a35
  %call158 = call ptr @axm_fn_tensor_f64_reduce_mean(ptr %ld157)
  %call159 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld156, ptr %call158, double 1.0E-11, double 1.0E-11)
  %call160 = call i1 @axm_fn_debug_audit_test(i1 %call159, ptr @axm_str_30, ptr @axm_str_9, i64 84, ptr @axm_str_18)
  %ld161 = load ptr, ptr %a85
  %ld162 = load ptr, ptr %a35
  %call163 = call ptr @axm_fn_tensor_f64_reduce_max(ptr %ld162)
  %call164 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld161, ptr %call163, double 0.0, double 0.0)
  %call165 = call i1 @axm_fn_debug_audit_test(i1 %call164, ptr @axm_str_31, ptr @axm_str_9, i64 85, ptr @axm_str_18)
  %ld166 = load ptr, ptr %a88
  %ld167 = load ptr, ptr %a35
  %call168 = call ptr @axm_fn_tensor_f64_reduce_min(ptr %ld167)
  %call169 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld166, ptr %call168, double 0.0, double 0.0)
  %call170 = call i1 @axm_fn_debug_audit_test(i1 %call169, ptr @axm_str_32, ptr @axm_str_9, i64 86, ptr @axm_str_18)
  %ld171 = load ptr, ptr %a91
  %ld172 = load ptr, ptr %a35
  %call173 = call ptr @axm_fn_tensor_f64_sum_axis(ptr %ld172, i64 1)
  %call174 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld171, ptr %call173, double 1.0E-11, double 1.0E-11)
  %call175 = call i1 @axm_fn_debug_audit_test(i1 %call174, ptr @axm_str_33, ptr @axm_str_9, i64 87, ptr @axm_str_18)
  %ld176 = load ptr, ptr %a94
  %ld177 = load ptr, ptr %a35
  %call178 = call ptr @axm_fn_tensor_f64_mean_axis(ptr %ld177, i64 0)
  %call179 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld176, ptr %call178, double 1.0E-11, double 1.0E-11)
  %call180 = call i1 @axm_fn_debug_audit_test(i1 %call179, ptr @axm_str_34, ptr @axm_str_9, i64 88, ptr @axm_str_18)
  %ld181 = load ptr, ptr %a97
  %ld182 = load ptr, ptr %a35
  %call183 = call ptr @axm_fn_tensor_f64_max_axis(ptr %ld182, i64 0)
  %call184 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld181, ptr %call183, double 0.0, double 0.0)
  %call185 = call i1 @axm_fn_debug_audit_test(i1 %call184, ptr @axm_str_35, ptr @axm_str_9, i64 89, ptr @axm_str_18)
  %ld186 = load ptr, ptr %a100
  %ld187 = load ptr, ptr %a35
  %call188 = call ptr @axm_fn_tensor_f64_min_axis(ptr %ld187, i64 1)
  %call189 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld186, ptr %call188, double 0.0, double 0.0)
  %call190 = call i1 @axm_fn_debug_audit_test(i1 %call189, ptr @axm_str_36, ptr @axm_str_9, i64 90, ptr @axm_str_18)
  %ld191 = load ptr, ptr %a103
  %ld192 = load ptr, ptr %a35
  %call193 = call ptr @axm_fn_tensor_f64_softmax(ptr %ld192)
  %call194 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld191, ptr %call193, double 1.0E-12, double 1.0E-12)
  %call195 = call i1 @axm_fn_debug_audit_test(i1 %call194, ptr @axm_str_37, ptr @axm_str_9, i64 91, ptr @axm_str_18)
  call void @axm_fn_tensor_set_backend(ptr @axm_str_16)
  %ld196 = load ptr, ptr %a69
  %ld197 = load ptr, ptr %a35
  %ld198 = load ptr, ptr %a39
  %call199 = call ptr @axm_fn_tensor_f64_matmul(ptr %ld197, ptr %ld198)
  %call200 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld196, ptr %call199, double 0.0, double 0.0)
  %call201 = call i1 @axm_fn_debug_audit_test(i1 %call200, ptr @axm_str_38, ptr @axm_str_9, i64 93, ptr @axm_str_18)
  store i1 true, ptr %a3
  br label %ifend6
ifend6:
  %ld202 = load i1, ptr %a3
  ret i1 %ld202
}


define internal i1 @axm_fn_test_tensor_f32_backend() {
entry:
  %a68 = alloca ptr
  %a64 = alloca ptr
  %a60 = alloca ptr
  %a56 = alloca ptr
  %a53 = alloca ptr
  %a50 = alloca ptr
  %a47 = alloca ptr
  %a43 = alloca ptr
  %a38 = alloca ptr
  %a33 = alloca ptr
  %a30 = alloca ptr
  %a15 = alloca ptr
  %a11 = alloca ptr
  %a3 = alloca i1
  %call1 = call i1 @axm_fn_cuda_available_x003F()
  %bin2 = xor i1 %call1, true
  br i1 %bin2, label %then4, label %else5
then4:
  %call7 = call ptr @axm_fn_cuda_status()
  call void @axm_fn_debug_audit_capture_as(ptr @axm_str_39, ptr %call7)
  store i1 true, ptr %a3
  br label %ifend6
else5:
  %cast8 = bitcast float 0.0 to i32
  %cast9 = zext i32 %cast8 to i64
  %call10 = call ptr @axm_vec_fill(i64 2, i64 %cast9)
  store ptr %call10, ptr %a11
  %cast12 = bitcast float 0.0 to i32
  %cast13 = zext i32 %cast12 to i64
  %call14 = call ptr @axm_vec_fill(i64 2, i64 %cast13)
  store ptr %call14, ptr %a15
  %ld16 = load ptr, ptr %a11
  %cast17 = bitcast float 1.5 to i32
  %cast18 = zext i32 %cast17 to i64
  call void @axm_vec_set(ptr %ld16, i64 0, i64 %cast18)
  %ld19 = load ptr, ptr %a11
  %cast20 = bitcast float 2.0 to i32
  %cast21 = zext i32 %cast20 to i64
  call void @axm_vec_set(ptr %ld19, i64 1, i64 %cast21)
  %ld22 = load ptr, ptr %a15
  %cast23 = bitcast float 3.0 to i32
  %cast24 = zext i32 %cast23 to i64
  call void @axm_vec_set(ptr %ld22, i64 0, i64 %cast24)
  %ld25 = load ptr, ptr %a15
  %cast26 = bitcast float 0.5 to i32
  %cast27 = zext i32 %cast26 to i64
  call void @axm_vec_set(ptr %ld25, i64 1, i64 %cast27)
  %ld28 = load ptr, ptr %a11
  %call29 = call ptr @axm_fn_tensor_f32_vector(ptr %ld28)
  store ptr %call29, ptr %a30
  %ld31 = load ptr, ptr %a15
  %call32 = call ptr @axm_fn_tensor_f32_vector(ptr %ld31)
  store ptr %call32, ptr %a33
  %call34 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call34, i64 2)
  call void @axm_vec_push(ptr %call34, i64 3)
  %call35 = call ptr @axm_fn_audit_vec6(double 1.0, double 2.0, double 3.0, double 4.0, double 5.0, double 6.0)
  %call36 = call ptr @axm_fn_tensor_f64_new(ptr %call34, ptr %call35)
  %call37 = call ptr @axm_fn_tensor_f64_to_f32(ptr %call36)
  store ptr %call37, ptr %a38
  %call39 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call39, i64 3)
  call void @axm_vec_push(ptr %call39, i64 2)
  %call40 = call ptr @axm_fn_audit_vec6(double 7.0, double 8.0, double 9.0, double 10.0, double 11.0, double 12.0)
  %call41 = call ptr @axm_fn_tensor_f64_new(ptr %call39, ptr %call40)
  %call42 = call ptr @axm_fn_tensor_f64_to_f32(ptr %call41)
  store ptr %call42, ptr %a43
  call void @axm_fn_tensor_set_backend(ptr @axm_str_16)
  %ld44 = load ptr, ptr %a30
  %ld45 = load ptr, ptr %a33
  %call46 = call ptr @axm_fn_tensor_f32_mul(ptr %ld44, ptr %ld45)
  store ptr %call46, ptr %a47
  %ld48 = load ptr, ptr %a30
  %call49 = call ptr @axm_fn_tensor_f32_softmax(ptr %ld48)
  store ptr %call49, ptr %a50
  %ld51 = load ptr, ptr %a30
  %call52 = call ptr @axm_fn_tensor_f32_reduce_sum(ptr %ld51)
  store ptr %call52, ptr %a53
  %ld54 = load ptr, ptr %a30
  %call55 = call ptr @axm_fn_tensor_f32_sum_axis(ptr %ld54, i64 0)
  store ptr %call55, ptr %a56
  %ld57 = load ptr, ptr %a38
  %ld58 = load ptr, ptr %a43
  %call59 = call ptr @axm_fn_tensor_f32_matmul(ptr %ld57, ptr %ld58)
  store ptr %call59, ptr %a60
  %ld61 = load ptr, ptr %a30
  %ld62 = load ptr, ptr %a33
  %call63 = call ptr @axm_fn_tensor_f32_dot(ptr %ld61, ptr %ld62)
  store ptr %call63, ptr %a64
  call void @axm_fn_tensor_set_backend(ptr @axm_str_40)
  %ld65 = load ptr, ptr %a30
  %ld66 = load ptr, ptr %a33
  %call67 = call ptr @axm_fn_tensor_f32_mul(ptr %ld65, ptr %ld66)
  store ptr %call67, ptr %a68
  call void @axm_fn_tensor_set_backend(ptr @axm_str_19)
  %ld69 = load ptr, ptr %a47
  %ld70 = load ptr, ptr %a30
  %ld71 = load ptr, ptr %a33
  %call72 = call ptr @axm_fn_tensor_f32_mul(ptr %ld70, ptr %ld71)
  %call73 = call i1 @axm_fn_tensor_f32_all_close(ptr %ld69, ptr %call72, float 1.0E-06, float 1.0E-06)
  %call74 = call i1 @axm_fn_debug_audit_test(i1 %call73, ptr @axm_str_41, ptr @axm_str_9, i64 112, ptr @axm_str_42)
  %ld75 = load ptr, ptr %a50
  %ld76 = load ptr, ptr %a30
  %call77 = call ptr @axm_fn_tensor_f32_softmax(ptr %ld76)
  %call78 = call i1 @axm_fn_tensor_f32_all_close(ptr %ld75, ptr %call77, float 1.0E-06, float 1.0E-06)
  %call79 = call i1 @axm_fn_debug_audit_test(i1 %call78, ptr @axm_str_43, ptr @axm_str_9, i64 113, ptr @axm_str_42)
  %ld80 = load ptr, ptr %a53
  %ld81 = load ptr, ptr %a30
  %call82 = call ptr @axm_fn_tensor_f32_reduce_sum(ptr %ld81)
  %call83 = call i1 @axm_fn_tensor_f32_all_close(ptr %ld80, ptr %call82, float 1.0E-06, float 1.0E-06)
  %call84 = call i1 @axm_fn_debug_audit_test(i1 %call83, ptr @axm_str_44, ptr @axm_str_9, i64 114, ptr @axm_str_42)
  %ld85 = load ptr, ptr %a56
  %ld86 = load ptr, ptr %a30
  %call87 = call ptr @axm_fn_tensor_f32_sum_axis(ptr %ld86, i64 0)
  %call88 = call i1 @axm_fn_tensor_f32_all_close(ptr %ld85, ptr %call87, float 1.0E-06, float 1.0E-06)
  %call89 = call i1 @axm_fn_debug_audit_test(i1 %call88, ptr @axm_str_45, ptr @axm_str_9, i64 115, ptr @axm_str_42)
  %ld90 = load ptr, ptr %a60
  %ld91 = load ptr, ptr %a38
  %ld92 = load ptr, ptr %a43
  %call93 = call ptr @axm_fn_tensor_f32_matmul(ptr %ld91, ptr %ld92)
  %call94 = call i1 @axm_fn_tensor_f32_all_close(ptr %ld90, ptr %call93, float 1.0E-05, float 1.0E-05)
  %call95 = call i1 @axm_fn_debug_audit_test(i1 %call94, ptr @axm_str_46, ptr @axm_str_9, i64 116, ptr @axm_str_42)
  %ld96 = load ptr, ptr %a64
  %ld97 = load ptr, ptr %a30
  %ld98 = load ptr, ptr %a33
  %call99 = call ptr @axm_fn_tensor_f32_dot(ptr %ld97, ptr %ld98)
  %call100 = call i1 @axm_fn_tensor_f32_all_close(ptr %ld96, ptr %call99, float 1.0E-06, float 1.0E-06)
  %call101 = call i1 @axm_fn_debug_audit_test(i1 %call100, ptr @axm_str_47, ptr @axm_str_9, i64 117, ptr @axm_str_42)
  %ld102 = load ptr, ptr %a68
  %ld103 = load ptr, ptr %a47
  %call104 = call i1 @axm_fn_tensor_f32_all_close(ptr %ld102, ptr %ld103, float 0.0, float 0.0)
  %call105 = call i1 @axm_fn_debug_audit_test(i1 %call104, ptr @axm_str_48, ptr @axm_str_9, i64 118, ptr @axm_str_42)
  call void @axm_fn_tensor_set_backend(ptr @axm_str_16)
  store i1 true, ptr %a3
  br label %ifend6
ifend6:
  %ld106 = load i1, ptr %a3
  ret i1 %ld106
}


define internal i1 @axm_fn_test_tensor_auto_mode() {
entry:
  %a14 = alloca ptr
  %a10 = alloca ptr
  %a6 = alloca ptr
  %a3 = alloca ptr
  call void @axm_fn_tensor_set_backend(ptr @axm_str_40)
  %call1 = call ptr @axm_fn_audit_vec3(double 1.0, double 2.0, double 3.0)
  %call2 = call ptr @axm_fn_tensor_f64_vector(ptr %call1)
  store ptr %call2, ptr %a3
  %call4 = call ptr @axm_fn_audit_vec3(double 4.0, double 5.0, double 6.0)
  %call5 = call ptr @axm_fn_tensor_f64_vector(ptr %call4)
  store ptr %call5, ptr %a6
  %ld7 = load ptr, ptr %a3
  %ld8 = load ptr, ptr %a6
  %call9 = call ptr @axm_fn_tensor_f64_add(ptr %ld7, ptr %ld8)
  store ptr %call9, ptr %a10
  call void @axm_fn_tensor_set_backend(ptr @axm_str_16)
  %ld11 = load ptr, ptr %a3
  %ld12 = load ptr, ptr %a6
  %call13 = call ptr @axm_fn_tensor_f64_add(ptr %ld11, ptr %ld12)
  store ptr %call13, ptr %a14
  %ld15 = load ptr, ptr %a10
  %ld16 = load ptr, ptr %a14
  %call17 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld15, ptr %ld16, double 1.0E-12, double 1.0E-12)
  %call18 = call i1 @axm_fn_debug_audit_test(i1 %call17, ptr @axm_str_49, ptr @axm_str_9, i64 130, ptr @axm_str_50)
  %ld19 = load ptr, ptr %a14
  %ld20 = load ptr, ptr %a3
  %ld21 = load ptr, ptr %a6
  %call22 = call ptr @axm_fn_tensor_f64_add(ptr %ld20, ptr %ld21)
  %call23 = call i1 @axm_fn_tensor_f64_all_close(ptr %ld19, ptr %call22, double 0.0, double 0.0)
  %call24 = call i1 @axm_fn_debug_audit_test(i1 %call23, ptr @axm_str_51, ptr @axm_str_9, i64 131, ptr @axm_str_50)
  %ld25 = load ptr, ptr %a10
  %call26 = call i64 @axm_fn_tensor_f64_ndim(ptr %ld25)
  %cmp27 = icmp eq i64 %call26, 1
  %call28 = call i1 @axm_fn_debug_audit_test(i1 %cmp27, ptr @axm_str_52, ptr @axm_str_9, i64 132, ptr @axm_str_50)
  ret i1 true
}


define internal ptr @axm_fn_audit_f16_mat(double %p0, double %p1, double %p2, double %p3) {
entry:
  %a7 = alloca ptr
  %a4 = alloca double
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  store double %p1, ptr %a2
  store double %p2, ptr %a3
  store double %p3, ptr %a4
  %cast5 = bitcast double 0.0 to i64
  %call6 = call ptr @axm_vec_fill(i64 4, i64 %cast5)
  store ptr %call6, ptr %a7
  %ld8 = load ptr, ptr %a7
  %ld9 = load double, ptr %a1
  %cast10 = bitcast double %ld9 to i64
  call void @axm_vec_set(ptr %ld8, i64 0, i64 %cast10)
  %ld11 = load ptr, ptr %a7
  %ld12 = load double, ptr %a2
  %cast13 = bitcast double %ld12 to i64
  call void @axm_vec_set(ptr %ld11, i64 1, i64 %cast13)
  %ld14 = load ptr, ptr %a7
  %ld15 = load double, ptr %a3
  %cast16 = bitcast double %ld15 to i64
  call void @axm_vec_set(ptr %ld14, i64 2, i64 %cast16)
  %ld17 = load ptr, ptr %a7
  %ld18 = load double, ptr %a4
  %cast19 = bitcast double %ld18 to i64
  call void @axm_vec_set(ptr %ld17, i64 3, i64 %cast19)
  %call20 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call20, i64 2)
  call void @axm_vec_push(ptr %call20, i64 2)
  %ld21 = load ptr, ptr %a7
  %call22 = call ptr @axm_fn_tensor_f64_new(ptr %call20, ptr %ld21)
  %call23 = call ptr @axm_fn_tensor_f64_to_f16(ptr %call22)
  ret ptr %call23
}


define internal ptr @axm_fn_audit_f16_vec(double %p0, double %p1, double %p2, double %p3) {
entry:
  %a7 = alloca ptr
  %a4 = alloca double
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  store double %p1, ptr %a2
  store double %p2, ptr %a3
  store double %p3, ptr %a4
  %cast5 = bitcast double 0.0 to i64
  %call6 = call ptr @axm_vec_fill(i64 4, i64 %cast5)
  store ptr %call6, ptr %a7
  %ld8 = load ptr, ptr %a7
  %ld9 = load double, ptr %a1
  %cast10 = bitcast double %ld9 to i64
  call void @axm_vec_set(ptr %ld8, i64 0, i64 %cast10)
  %ld11 = load ptr, ptr %a7
  %ld12 = load double, ptr %a2
  %cast13 = bitcast double %ld12 to i64
  call void @axm_vec_set(ptr %ld11, i64 1, i64 %cast13)
  %ld14 = load ptr, ptr %a7
  %ld15 = load double, ptr %a3
  %cast16 = bitcast double %ld15 to i64
  call void @axm_vec_set(ptr %ld14, i64 2, i64 %cast16)
  %ld17 = load ptr, ptr %a7
  %ld18 = load double, ptr %a4
  %cast19 = bitcast double %ld18 to i64
  call void @axm_vec_set(ptr %ld17, i64 3, i64 %cast19)
  %ld20 = load ptr, ptr %a7
  %call21 = call ptr @axm_fn_tensor_f64_vector(ptr %ld20)
  %call22 = call ptr @axm_fn_tensor_f64_to_f16(ptr %call21)
  ret ptr %call22
}


define internal i1 @axm_fn_test_tensor_f16_cpu() {
entry:
  %a576 = alloca i1
  %a540 = alloca i1
  %a539 = alloca ptr
  %a534 = alloca ptr
  %a470 = alloca i1
  %a444 = alloca i1
  %a418 = alloca i1
  %a392 = alloca i1
  %a309 = alloca i1
  %a259 = alloca i1
  %a258 = alloca ptr
  %a254 = alloca ptr
  %a250 = alloca ptr
  %a246 = alloca ptr
  %a242 = alloca ptr
  %a238 = alloca ptr
  %a234 = alloca ptr
  %a230 = alloca ptr
  %a226 = alloca ptr
  %a222 = alloca ptr
  %a217 = alloca ptr
  %a180 = alloca i1
  %a130 = alloca i1
  %a129 = alloca ptr
  %a126 = alloca ptr
  %a89 = alloca i1
  %a8 = alloca ptr
  %a6 = alloca ptr
  %a4 = alloca ptr
  %a2 = alloca ptr
  %call1 = call ptr @axm_fn_audit_f16_mat(double 1.0, double 2.0, double 3.0, double 4.0)
  store ptr %call1, ptr %a2
  %call3 = call ptr @axm_fn_audit_f16_mat(double 5.0, double 6.0, double 7.0, double 8.0)
  store ptr %call3, ptr %a4
  %call5 = call ptr @axm_fn_audit_f16_vec(double 1.0, double 2.0, double -3.5, double 0.25)
  store ptr %call5, ptr %a6
  %call7 = call ptr @axm_fn_audit_f16_vec(double 0.5, double 4.0, double 2.0, double 0.5)
  store ptr %call7, ptr %a8
  %call9 = call i16 @axm_fn_f16_encode(double 1.0)
  %call10 = call double @axm_fn_f16_decode(i16 %call9)
  %cast11 = bitcast double %call10 to i64
  %cast12 = bitcast double 1.0 to i64
  %cast13 = bitcast i64 %cast11 to double
  %cast14 = bitcast i64 %cast12 to double
  %cmp15 = fcmp oeq double %cast13, %cast14
  %call16 = call i1 @axm_fn_debug_audit_test(i1 %cmp15, ptr @axm_str_53, ptr @axm_str_9, i64 151, ptr @axm_str_54)
  %call17 = call i16 @axm_fn_f16_encode(double -2.0)
  %call18 = call double @axm_fn_f16_decode(i16 %call17)
  %cast19 = bitcast double %call18 to i64
  %cast20 = bitcast double -2.0 to i64
  %cast21 = bitcast i64 %cast19 to double
  %cast22 = bitcast i64 %cast20 to double
  %cmp23 = fcmp oeq double %cast21, %cast22
  %call24 = call i1 @axm_fn_debug_audit_test(i1 %cmp23, ptr @axm_str_55, ptr @axm_str_9, i64 152, ptr @axm_str_54)
  %cast25 = trunc i64 49152 to i16
  %call26 = call double @axm_fn_f16_decode(i16 %cast25)
  %cast27 = bitcast double %call26 to i64
  %cast28 = bitcast double -2.0 to i64
  %cast29 = bitcast i64 %cast27 to double
  %cast30 = bitcast i64 %cast28 to double
  %cmp31 = fcmp oeq double %cast29, %cast30
  %call32 = call i1 @axm_fn_debug_audit_test(i1 %cmp31, ptr @axm_str_56, ptr @axm_str_9, i64 153, ptr @axm_str_54)
  %call33 = call i16 @axm_fn_f16_encode(double -0.0)
  %call34 = call double @axm_fn_f16_decode(i16 %call33)
  %bin35 = fdiv double 1.0, %call34
  %cmp36 = fcmp olt double %bin35, 0.0
  %call37 = call i1 @axm_fn_debug_audit_test(i1 %cmp36, ptr @axm_str_57, ptr @axm_str_9, i64 154, ptr @axm_str_54)
  %call38 = call i16 @axm_fn_f16_encode(double 5.960464477539063E-08)
  %call39 = call double @axm_fn_f16_decode(i16 %call38)
  %cast40 = bitcast double %call39 to i64
  %cast41 = bitcast double 5.960464477539063E-08 to i64
  %cast42 = bitcast i64 %cast40 to double
  %cast43 = bitcast i64 %cast41 to double
  %cmp44 = fcmp oeq double %cast42, %cast43
  %call45 = call i1 @axm_fn_debug_audit_test(i1 %cmp44, ptr @axm_str_58, ptr @axm_str_9, i64 155, ptr @axm_str_54)
  %call46 = call double @axm_fn_f16_decode(i16 1)
  %cast47 = bitcast double %call46 to i64
  %cast48 = bitcast double 5.960464477539063E-08 to i64
  %cast49 = bitcast i64 %cast47 to double
  %cast50 = bitcast i64 %cast48 to double
  %cmp51 = fcmp oeq double %cast49, %cast50
  %call52 = call i1 @axm_fn_debug_audit_test(i1 %cmp51, ptr @axm_str_59, ptr @axm_str_9, i64 156, ptr @axm_str_54)
  %call53 = call i16 @axm_fn_f16_encode(double 1.00048828125)
  %call54 = call double @axm_fn_f16_decode(i16 %call53)
  %cast55 = bitcast double %call54 to i64
  %cast56 = bitcast double 1.0 to i64
  %cast57 = bitcast i64 %cast55 to double
  %cast58 = bitcast i64 %cast56 to double
  %cmp59 = fcmp oeq double %cast57, %cast58
  %call60 = call i1 @axm_fn_debug_audit_test(i1 %cmp59, ptr @axm_str_60, ptr @axm_str_9, i64 157, ptr @axm_str_54)
  %call61 = call i16 @axm_fn_f16_encode(double 1.00146484375)
  %call62 = call double @axm_fn_f16_decode(i16 %call61)
  %cast63 = bitcast double %call62 to i64
  %cast64 = bitcast double 1.001953125 to i64
  %cast65 = bitcast i64 %cast63 to double
  %cast66 = bitcast i64 %cast64 to double
  %cmp67 = fcmp oeq double %cast65, %cast66
  %call68 = call i1 @axm_fn_debug_audit_test(i1 %cmp67, ptr @axm_str_61, ptr @axm_str_9, i64 158, ptr @axm_str_54)
  %call69 = call i16 @axm_fn_f16_encode(double 65520.0)
  %bin70 = fdiv double 1.0, 0.0
  %call71 = call i16 @axm_fn_f16_encode(double %bin70)
  %cast72 = sext i16 %call69 to i64
  %cast73 = sext i16 %call71 to i64
  %cmp74 = icmp eq i64 %cast72, %cast73
  %call75 = call i1 @axm_fn_debug_audit_test(i1 %cmp74, ptr @axm_str_62, ptr @axm_str_9, i64 159, ptr @axm_str_54)
  %bin76 = fdiv double 0.0, 0.0
  %call77 = call i16 @axm_fn_f16_encode(double %bin76)
  %call78 = call double @axm_fn_f16_decode(i16 %call77)
  %bin79 = fdiv double 0.0, 0.0
  %call80 = call i16 @axm_fn_f16_encode(double %bin79)
  %call81 = call double @axm_fn_f16_decode(i16 %call80)
  %cast82 = bitcast double %call78 to i64
  %cast83 = bitcast double %call81 to i64
  %cast84 = bitcast i64 %cast82 to double
  %cast85 = bitcast i64 %cast83 to double
  %cmp86 = fcmp oeq double %cast84, %cast85
  %bin87 = xor i1 %cmp86, true
  %call88 = call i1 @axm_fn_debug_audit_test(i1 %bin87, ptr @axm_str_63, ptr @axm_str_9, i64 160, ptr @axm_str_54)
  %ld91 = load ptr, ptr %a2
  %call92 = call ptr @axm_fn_tensor_f16_dtype(ptr %ld91)
  %cast93 = ptrtoint ptr %call92 to i64
  %cast94 = ptrtoint ptr @axm_str_64 to i64
  %cast95 = inttoptr i64 %cast93 to ptr
  %cast96 = inttoptr i64 %cast94 to ptr
  %call97 = call i64 @axm_str_eq(ptr %cast95, ptr %cast96)
  %cmp98 = icmp ne i64 %call97, 0
  br i1 %cmp98, label %logic_next99, label %logic_short100
logic_end90:
  %ld109 = load i1, ptr %a89
  %call110 = call i1 @axm_fn_debug_audit_test(i1 %ld109, ptr @axm_str_65, ptr @axm_str_9, i64 161, ptr @axm_str_54)
  %call111 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call111, i64 2)
  call void @axm_vec_push(ptr %call111, i64 2)
  %call112 = call ptr @axm_fn_tensor_f16_zeros(ptr %call111)
  %call113 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call113, i64 2)
  call void @axm_vec_push(ptr %call113, i64 2)
  %call114 = call ptr @axm_fn_tensor_f16_full(ptr %call113, i16 0)
  %call115 = call i1 @axm_fn_tensor_f16_all_equal(ptr %call112, ptr %call114)
  %call116 = call i1 @axm_fn_debug_audit_test(i1 %call115, ptr @axm_str_66, ptr @axm_str_9, i64 162, ptr @axm_str_54)
  %call117 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call117, i64 2)
  call void @axm_vec_push(ptr %call117, i64 2)
  %call118 = call ptr @axm_fn_tensor_f16_ones(ptr %call117)
  %call119 = call ptr @axm_vec_new(i64 0)
  call void @axm_vec_push(ptr %call119, i64 2)
  call void @axm_vec_push(ptr %call119, i64 2)
  %call120 = call i16 @axm_fn_f16_encode(double 1.0)
  %call121 = call ptr @axm_fn_tensor_f16_full(ptr %call119, i16 %call120)
  %call122 = call i1 @axm_fn_tensor_f16_all_equal(ptr %call118, ptr %call121)
  %call123 = call i1 @axm_fn_debug_audit_test(i1 %call122, ptr @axm_str_67, ptr @axm_str_9, i64 163, ptr @axm_str_54)
  %call124 = call ptr @axm_fn_tensor_f16_eye(i64 2)
  %call125 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call124)
  store ptr %call125, ptr %a126
  %call127 = call ptr @axm_fn_tensor_f16_arange(double 0.0, double 1.0, double 0.5)
  %call128 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call127)
  store ptr %call128, ptr %a129
  %ld132 = load ptr, ptr %a126
  %call133 = call i64 @axm_tuple_get(ptr %ld132, i64 1)
  %cast134 = inttoptr i64 %call133 to ptr
  %call135 = call i64 @axm_vec_at(ptr %cast134, i64 0)
  %cast136 = bitcast i64 %call135 to double
  %cast137 = bitcast double %cast136 to i64
  %cast138 = bitcast double 1.0 to i64
  %cast139 = bitcast i64 %cast137 to double
  %cast140 = bitcast i64 %cast138 to double
  %cmp141 = fcmp oeq double %cast139, %cast140
  br i1 %cmp141, label %logic_next142, label %logic_short143
logic_next99:
  %ld101 = load ptr, ptr %a2
  %call102 = call i64 @axm_fn_tensor_f16_ndim(ptr %ld101)
  %cmp103 = icmp eq i64 %call102, 2
  br i1 %cmp103, label %logic_next104, label %logic_short105
logic_short100:
  store i1 false, ptr %a89
  br label %logic_end90
logic_next104:
  %ld106 = load ptr, ptr %a2
  %call107 = call i64 @axm_fn_tensor_f16_size(ptr %ld106)
  %cmp108 = icmp eq i64 %call107, 4
  store i1 %cmp108, ptr %a89
  br label %logic_end90
logic_short105:
  store i1 false, ptr %a89
  br label %logic_end90
logic_end131:
  %ld178 = load i1, ptr %a130
  %call179 = call i1 @axm_fn_debug_audit_test(i1 %ld178, ptr @axm_str_68, ptr @axm_str_9, i64 166, ptr @axm_str_54)
  %ld182 = load ptr, ptr %a129
  %call183 = call i64 @axm_tuple_get(ptr %ld182, i64 0)
  %cast184 = inttoptr i64 %call183 to ptr
  %call185 = call i64 @axm_vec_at(ptr %cast184, i64 0)
  %cmp186 = icmp eq i64 %call185, 2
  br i1 %cmp186, label %logic_next187, label %logic_short188
logic_next142:
  %ld144 = load ptr, ptr %a126
  %call145 = call i64 @axm_tuple_get(ptr %ld144, i64 1)
  %cast146 = inttoptr i64 %call145 to ptr
  %call147 = call i64 @axm_vec_at(ptr %cast146, i64 1)
  %cast148 = bitcast i64 %call147 to double
  %cast149 = bitcast double %cast148 to i64
  %cast150 = bitcast double 0.0 to i64
  %cast151 = bitcast i64 %cast149 to double
  %cast152 = bitcast i64 %cast150 to double
  %cmp153 = fcmp oeq double %cast151, %cast152
  br i1 %cmp153, label %logic_next154, label %logic_short155
logic_short143:
  store i1 false, ptr %a130
  br label %logic_end131
logic_next154:
  %ld156 = load ptr, ptr %a126
  %call157 = call i64 @axm_tuple_get(ptr %ld156, i64 1)
  %cast158 = inttoptr i64 %call157 to ptr
  %call159 = call i64 @axm_vec_at(ptr %cast158, i64 2)
  %cast160 = bitcast i64 %call159 to double
  %cast161 = bitcast double %cast160 to i64
  %cast162 = bitcast double 0.0 to i64
  %cast163 = bitcast i64 %cast161 to double
  %cast164 = bitcast i64 %cast162 to double
  %cmp165 = fcmp oeq double %cast163, %cast164
  br i1 %cmp165, label %logic_next166, label %logic_short167
logic_short155:
  store i1 false, ptr %a130
  br label %logic_end131
logic_next166:
  %ld168 = load ptr, ptr %a126
  %call169 = call i64 @axm_tuple_get(ptr %ld168, i64 1)
  %cast170 = inttoptr i64 %call169 to ptr
  %call171 = call i64 @axm_vec_at(ptr %cast170, i64 3)
  %cast172 = bitcast i64 %call171 to double
  %cast173 = bitcast double %cast172 to i64
  %cast174 = bitcast double 1.0 to i64
  %cast175 = bitcast i64 %cast173 to double
  %cast176 = bitcast i64 %cast174 to double
  %cmp177 = fcmp oeq double %cast175, %cast176
  store i1 %cmp177, ptr %a130
  br label %logic_end131
logic_short167:
  store i1 false, ptr %a130
  br label %logic_end131
logic_end181:
  %ld211 = load i1, ptr %a180
  %call212 = call i1 @axm_fn_debug_audit_test(i1 %ld211, ptr @axm_str_69, ptr @axm_str_9, i64 167, ptr @axm_str_54)
  %ld213 = load ptr, ptr %a6
  %ld214 = load ptr, ptr %a8
  %call215 = call ptr @axm_fn_tensor_f16_add(ptr %ld213, ptr %ld214)
  %call216 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call215)
  store ptr %call216, ptr %a217
  %ld218 = load ptr, ptr %a2
  %ld219 = load ptr, ptr %a4
  %call220 = call ptr @axm_fn_tensor_f16_matmul(ptr %ld218, ptr %ld219)
  %call221 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call220)
  store ptr %call221, ptr %a222
  %ld223 = load ptr, ptr %a6
  %call224 = call ptr @axm_fn_tensor_f16_reduce_sum(ptr %ld223)
  %call225 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call224)
  store ptr %call225, ptr %a226
  %ld227 = load ptr, ptr %a2
  %call228 = call ptr @axm_fn_tensor_f16_reduce_prod(ptr %ld227)
  %call229 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call228)
  store ptr %call229, ptr %a230
  %ld231 = load ptr, ptr %a2
  %call232 = call ptr @axm_fn_tensor_f16_reduce_mean(ptr %ld231)
  %call233 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call232)
  store ptr %call233, ptr %a234
  %ld235 = load ptr, ptr %a2
  %call236 = call ptr @axm_fn_tensor_f16_reduce_max(ptr %ld235)
  %call237 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call236)
  store ptr %call237, ptr %a238
  %ld239 = load ptr, ptr %a2
  %call240 = call ptr @axm_fn_tensor_f16_reduce_min(ptr %ld239)
  %call241 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call240)
  store ptr %call241, ptr %a242
  %ld243 = load ptr, ptr %a2
  %call244 = call ptr @axm_fn_tensor_f16_sum_axis(ptr %ld243, i64 1)
  %call245 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call244)
  store ptr %call245, ptr %a246
  %ld247 = load ptr, ptr %a2
  %call248 = call ptr @axm_fn_tensor_f16_mean_axis(ptr %ld247, i64 0)
  %call249 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call248)
  store ptr %call249, ptr %a250
  %ld251 = load ptr, ptr %a2
  %call252 = call ptr @axm_fn_tensor_f16_softmax(ptr %ld251)
  %call253 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call252)
  store ptr %call253, ptr %a254
  %ld255 = load ptr, ptr %a2
  %call256 = call ptr @axm_fn_tensor_f16_transpose(ptr %ld255)
  %call257 = call ptr @axm_fn_tensor_f16_to_f64(ptr %call256)
  store ptr %call257, ptr %a258
  %ld261 = load ptr, ptr %a217
  %call262 = call i64 @axm_tuple_get(ptr %ld261, i64 1)
  %cast263 = inttoptr i64 %call262 to ptr
  %call264 = call i64 @axm_vec_at(ptr %cast263, i64 0)
  %cast265 = bitcast i64 %call264 to double
  %cast266 = bitcast double %cast265 to i64
  %cast267 = bitcast double 1.5 to i64
  %cast268 = bitcast i64 %cast266 to double
  %cast269 = bitcast i64 %cast267 to double
  %cmp270 = fcmp oeq double %cast268, %cast269
  br i1 %cmp270, label %logic_next271, label %logic_short272
logic_next187:
  %ld189 = load ptr, ptr %a129
  %call190 = call i64 @axm_tuple_get(ptr %ld189, i64 1)
  %cast191 = inttoptr i64 %call190 to ptr
  %call192 = call i64 @axm_vec_at(ptr %cast191, i64 0)
  %cast193 = bitcast i64 %call192 to double
  %cast194 = bitcast double %cast193 to i64
  %cast195 = bitcast double 0.0 to i64
  %cast196 = bitcast i64 %cast194 to double
  %cast197 = bitcast i64 %cast195 to double
  %cmp198 = fcmp oeq double %cast196, %cast197
  br i1 %cmp198, label %logic_next199, label %logic_short200
logic_short188:
  store i1 false, ptr %a180
  br label %logic_end181
logic_next199:
  %ld201 = load ptr, ptr %a129
  %call202 = call i64 @axm_tuple_get(ptr %ld201, i64 1)
  %cast203 = inttoptr i64 %call202 to ptr
  %call204 = call i64 @axm_vec_at(ptr %cast203, i64 1)
  %cast205 = bitcast i64 %call204 to double
  %cast206 = bitcast double %cast205 to i64
  %cast207 = bitcast double 0.5 to i64
  %cast208 = bitcast i64 %cast206 to double
  %cast209 = bitcast i64 %cast207 to double
  %cmp210 = fcmp oeq double %cast208, %cast209
  store i1 %cmp210, ptr %a180
  br label %logic_end181
logic_short200:
  store i1 false, ptr %a180
  br label %logic_end181
logic_end260:
  %ld307 = load i1, ptr %a259
  %call308 = call i1 @axm_fn_debug_audit_test(i1 %ld307, ptr @axm_str_70, ptr @axm_str_9, i64 179, ptr @axm_str_54)
  %ld311 = load ptr, ptr %a222
  %call312 = call i64 @axm_tuple_get(ptr %ld311, i64 1)
  %cast313 = inttoptr i64 %call312 to ptr
  %call314 = call i64 @axm_vec_at(ptr %cast313, i64 0)
  %cast315 = bitcast i64 %call314 to double
  %cast316 = bitcast double %cast315 to i64
  %cast317 = bitcast double 19.0 to i64
  %cast318 = bitcast i64 %cast316 to double
  %cast319 = bitcast i64 %cast317 to double
  %cmp320 = fcmp oeq double %cast318, %cast319
  br i1 %cmp320, label %logic_next321, label %logic_short322
logic_next271:
  %ld273 = load ptr, ptr %a217
  %call274 = call i64 @axm_tuple_get(ptr %ld273, i64 1)
  %cast275 = inttoptr i64 %call274 to ptr
  %call276 = call i64 @axm_vec_at(ptr %cast275, i64 1)
  %cast277 = bitcast i64 %call276 to double
  %cast278 = bitcast double %cast277 to i64
  %cast279 = bitcast double 6.0 to i64
  %cast280 = bitcast i64 %cast278 to double
  %cast281 = bitcast i64 %cast279 to double
  %cmp282 = fcmp oeq double %cast280, %cast281
  br i1 %cmp282, label %logic_next283, label %logic_short284
logic_short272:
  store i1 false, ptr %a259
  br label %logic_end260
logic_next283:
  %ld285 = load ptr, ptr %a217
  %call286 = call i64 @axm_tuple_get(ptr %ld285, i64 1)
  %cast287 = inttoptr i64 %call286 to ptr
  %call288 = call i64 @axm_vec_at(ptr %cast287, i64 2)
  %cast289 = bitcast i64 %call288 to double
  %cast290 = bitcast double %cast289 to i64
  %cast291 = bitcast double -1.5 to i64
  %cast292 = bitcast i64 %cast290 to double
  %cast293 = bitcast i64 %cast291 to double
  %cmp294 = fcmp oeq double %cast292, %cast293
  br i1 %cmp294, label %logic_next295, label %logic_short296
logic_short284:
  store i1 false, ptr %a259
  br label %logic_end260
logic_next295:
  %ld297 = load ptr, ptr %a217
  %call298 = call i64 @axm_tuple_get(ptr %ld297, i64 1)
  %cast299 = inttoptr i64 %call298 to ptr
  %call300 = call i64 @axm_vec_at(ptr %cast299, i64 3)
  %cast301 = bitcast i64 %call300 to double
  %cast302 = bitcast double %cast301 to i64
  %cast303 = bitcast double 0.75 to i64
  %cast304 = bitcast i64 %cast302 to double
  %cast305 = bitcast i64 %cast303 to double
  %cmp306 = fcmp oeq double %cast304, %cast305
  store i1 %cmp306, ptr %a259
  br label %logic_end260
logic_short296:
  store i1 false, ptr %a259
  br label %logic_end260
logic_end310:
  %ld357 = load i1, ptr %a309
  %call358 = call i1 @axm_fn_debug_audit_test(i1 %ld357, ptr @axm_str_71, ptr @axm_str_9, i64 180, ptr @axm_str_54)
  %ld359 = load ptr, ptr %a226
  %call360 = call i64 @axm_tuple_get(ptr %ld359, i64 1)
  %cast361 = inttoptr i64 %call360 to ptr
  %call362 = call i64 @axm_vec_at(ptr %cast361, i64 0)
  %cast363 = bitcast i64 %call362 to double
  %cast364 = bitcast double %cast363 to i64
  %cast365 = bitcast double -0.25 to i64
  %cast366 = bitcast i64 %cast364 to double
  %cast367 = bitcast i64 %cast365 to double
  %cmp368 = fcmp oeq double %cast366, %cast367
  %call369 = call i1 @axm_fn_debug_audit_test(i1 %cmp368, ptr @axm_str_72, ptr @axm_str_9, i64 181, ptr @axm_str_54)
  %ld370 = load ptr, ptr %a230
  %call371 = call i64 @axm_tuple_get(ptr %ld370, i64 1)
  %cast372 = inttoptr i64 %call371 to ptr
  %call373 = call i64 @axm_vec_at(ptr %cast372, i64 0)
  %cast374 = bitcast i64 %call373 to double
  %cast375 = bitcast double %cast374 to i64
  %cast376 = bitcast double 24.0 to i64
  %cast377 = bitcast i64 %cast375 to double
  %cast378 = bitcast i64 %cast376 to double
  %cmp379 = fcmp oeq double %cast377, %cast378
  %call380 = call i1 @axm_fn_debug_audit_test(i1 %cmp379, ptr @axm_str_73, ptr @axm_str_9, i64 182, ptr @axm_str_54)
  %ld381 = load ptr, ptr %a234
  %call382 = call i64 @axm_tuple_get(ptr %ld381, i64 1)
  %cast383 = inttoptr i64 %call382 to ptr
  %call384 = call i64 @axm_vec_at(ptr %cast383, i64 0)
  %cast385 = bitcast i64 %call384 to double
  %cast386 = bitcast double %cast385 to i64
  %cast387 = bitcast double 2.5 to i64
  %cast388 = bitcast i64 %cast386 to double
  %cast389 = bitcast i64 %cast387 to double
  %cmp390 = fcmp oeq double %cast388, %cast389
  %call391 = call i1 @axm_fn_debug_audit_test(i1 %cmp390, ptr @axm_str_74, ptr @axm_str_9, i64 183, ptr @axm_str_54)
  %ld394 = load ptr, ptr %a238
  %call395 = call i64 @axm_tuple_get(ptr %ld394, i64 1)
  %cast396 = inttoptr i64 %call395 to ptr
  %call397 = call i64 @axm_vec_at(ptr %cast396, i64 0)
  %cast398 = bitcast i64 %call397 to double
  %cast399 = bitcast double %cast398 to i64
  %cast400 = bitcast double 4.0 to i64
  %cast401 = bitcast i64 %cast399 to double
  %cast402 = bitcast i64 %cast400 to double
  %cmp403 = fcmp oeq double %cast401, %cast402
  br i1 %cmp403, label %logic_next404, label %logic_short405
logic_next321:
  %ld323 = load ptr, ptr %a222
  %call324 = call i64 @axm_tuple_get(ptr %ld323, i64 1)
  %cast325 = inttoptr i64 %call324 to ptr
  %call326 = call i64 @axm_vec_at(ptr %cast325, i64 1)
  %cast327 = bitcast i64 %call326 to double
  %cast328 = bitcast double %cast327 to i64
  %cast329 = bitcast double 22.0 to i64
  %cast330 = bitcast i64 %cast328 to double
  %cast331 = bitcast i64 %cast329 to double
  %cmp332 = fcmp oeq double %cast330, %cast331
  br i1 %cmp332, label %logic_next333, label %logic_short334
logic_short322:
  store i1 false, ptr %a309
  br label %logic_end310
logic_next333:
  %ld335 = load ptr, ptr %a222
  %call336 = call i64 @axm_tuple_get(ptr %ld335, i64 1)
  %cast337 = inttoptr i64 %call336 to ptr
  %call338 = call i64 @axm_vec_at(ptr %cast337, i64 2)
  %cast339 = bitcast i64 %call338 to double
  %cast340 = bitcast double %cast339 to i64
  %cast341 = bitcast double 43.0 to i64
  %cast342 = bitcast i64 %cast340 to double
  %cast343 = bitcast i64 %cast341 to double
  %cmp344 = fcmp oeq double %cast342, %cast343
  br i1 %cmp344, label %logic_next345, label %logic_short346
logic_short334:
  store i1 false, ptr %a309
  br label %logic_end310
logic_next345:
  %ld347 = load ptr, ptr %a222
  %call348 = call i64 @axm_tuple_get(ptr %ld347, i64 1)
  %cast349 = inttoptr i64 %call348 to ptr
  %call350 = call i64 @axm_vec_at(ptr %cast349, i64 3)
  %cast351 = bitcast i64 %call350 to double
  %cast352 = bitcast double %cast351 to i64
  %cast353 = bitcast double 50.0 to i64
  %cast354 = bitcast i64 %cast352 to double
  %cast355 = bitcast i64 %cast353 to double
  %cmp356 = fcmp oeq double %cast354, %cast355
  store i1 %cmp356, ptr %a309
  br label %logic_end310
logic_short346:
  store i1 false, ptr %a309
  br label %logic_end310
logic_end393:
  %ld416 = load i1, ptr %a392
  %call417 = call i1 @axm_fn_debug_audit_test(i1 %ld416, ptr @axm_str_75, ptr @axm_str_9, i64 184, ptr @axm_str_54)
  %ld420 = load ptr, ptr %a246
  %call421 = call i64 @axm_tuple_get(ptr %ld420, i64 1)
  %cast422 = inttoptr i64 %call421 to ptr
  %call423 = call i64 @axm_vec_at(ptr %cast422, i64 0)
  %cast424 = bitcast i64 %call423 to double
  %cast425 = bitcast double %cast424 to i64
  %cast426 = bitcast double 3.0 to i64
  %cast427 = bitcast i64 %cast425 to double
  %cast428 = bitcast i64 %cast426 to double
  %cmp429 = fcmp oeq double %cast427, %cast428
  br i1 %cmp429, label %logic_next430, label %logic_short431
logic_next404:
  %ld406 = load ptr, ptr %a242
  %call407 = call i64 @axm_tuple_get(ptr %ld406, i64 1)
  %cast408 = inttoptr i64 %call407 to ptr
  %call409 = call i64 @axm_vec_at(ptr %cast408, i64 0)
  %cast410 = bitcast i64 %call409 to double
  %cast411 = bitcast double %cast410 to i64
  %cast412 = bitcast double 1.0 to i64
  %cast413 = bitcast i64 %cast411 to double
  %cast414 = bitcast i64 %cast412 to double
  %cmp415 = fcmp oeq double %cast413, %cast414
  store i1 %cmp415, ptr %a392
  br label %logic_end393
logic_short405:
  store i1 false, ptr %a392
  br label %logic_end393
logic_end419:
  %ld442 = load i1, ptr %a418
  %call443 = call i1 @axm_fn_debug_audit_test(i1 %ld442, ptr @axm_str_76, ptr @axm_str_9, i64 185, ptr @axm_str_54)
  %ld446 = load ptr, ptr %a250
  %call447 = call i64 @axm_tuple_get(ptr %ld446, i64 1)
  %cast448 = inttoptr i64 %call447 to ptr
  %call449 = call i64 @axm_vec_at(ptr %cast448, i64 0)
  %cast450 = bitcast i64 %call449 to double
  %cast451 = bitcast double %cast450 to i64
  %cast452 = bitcast double 2.0 to i64
  %cast453 = bitcast i64 %cast451 to double
  %cast454 = bitcast i64 %cast452 to double
  %cmp455 = fcmp oeq double %cast453, %cast454
  br i1 %cmp455, label %logic_next456, label %logic_short457
logic_next430:
  %ld432 = load ptr, ptr %a246
  %call433 = call i64 @axm_tuple_get(ptr %ld432, i64 1)
  %cast434 = inttoptr i64 %call433 to ptr
  %call435 = call i64 @axm_vec_at(ptr %cast434, i64 1)
  %cast436 = bitcast i64 %call435 to double
  %cast437 = bitcast double %cast436 to i64
  %cast438 = bitcast double 7.0 to i64
  %cast439 = bitcast i64 %cast437 to double
  %cast440 = bitcast i64 %cast438 to double
  %cmp441 = fcmp oeq double %cast439, %cast440
  store i1 %cmp441, ptr %a418
  br label %logic_end419
logic_short431:
  store i1 false, ptr %a418
  br label %logic_end419
logic_end445:
  %ld468 = load i1, ptr %a444
  %call469 = call i1 @axm_fn_debug_audit_test(i1 %ld468, ptr @axm_str_77, ptr @axm_str_9, i64 186, ptr @axm_str_54)
  %ld472 = load ptr, ptr %a258
  %call473 = call i64 @axm_tuple_get(ptr %ld472, i64 1)
  %cast474 = inttoptr i64 %call473 to ptr
  %call475 = call i64 @axm_vec_at(ptr %cast474, i64 1)
  %cast476 = bitcast i64 %call475 to double
  %cast477 = bitcast double %cast476 to i64
  %cast478 = bitcast double 3.0 to i64
  %cast479 = bitcast i64 %cast477 to double
  %cast480 = bitcast i64 %cast478 to double
  %cmp481 = fcmp oeq double %cast479, %cast480
  br i1 %cmp481, label %logic_next482, label %logic_short483
logic_next456:
  %ld458 = load ptr, ptr %a250
  %call459 = call i64 @axm_tuple_get(ptr %ld458, i64 1)
  %cast460 = inttoptr i64 %call459 to ptr
  %call461 = call i64 @axm_vec_at(ptr %cast460, i64 1)
  %cast462 = bitcast i64 %call461 to double
  %cast463 = bitcast double %cast462 to i64
  %cast464 = bitcast double 3.0 to i64
  %cast465 = bitcast i64 %cast463 to double
  %cast466 = bitcast i64 %cast464 to double
  %cmp467 = fcmp oeq double %cast465, %cast466
  store i1 %cmp467, ptr %a444
  br label %logic_end445
logic_short457:
  store i1 false, ptr %a444
  br label %logic_end445
logic_end471:
  %ld494 = load i1, ptr %a470
  %call495 = call i1 @axm_fn_debug_audit_test(i1 %ld494, ptr @axm_str_78, ptr @axm_str_9, i64 187, ptr @axm_str_54)
  %ld496 = load ptr, ptr %a254
  %call497 = call i64 @axm_tuple_get(ptr %ld496, i64 1)
  %cast498 = inttoptr i64 %call497 to ptr
  %call499 = call i64 @axm_vec_at(ptr %cast498, i64 0)
  %cast500 = bitcast i64 %call499 to double
  %ld501 = load ptr, ptr %a254
  %call502 = call i64 @axm_tuple_get(ptr %ld501, i64 1)
  %cast503 = inttoptr i64 %call502 to ptr
  %call504 = call i64 @axm_vec_at(ptr %cast503, i64 1)
  %cast505 = bitcast i64 %call504 to double
  %bin506 = fadd double %cast500, %cast505
  %bin507 = fsub double %bin506, 1.0
  %cmp508 = fcmp olt double %bin507, 0.0
  %bin509 = fsub double 0.0, %bin507
  %sel510 = select i1 %cmp508, double %bin509, double %bin507
  %cmp511 = fcmp olt double %sel510, 0.01
  %call512 = call i1 @axm_fn_debug_audit_test(i1 %cmp511, ptr @axm_str_79, ptr @axm_str_9, i64 188, ptr @axm_str_54)
  %ld513 = load ptr, ptr %a254
  %call514 = call i64 @axm_tuple_get(ptr %ld513, i64 1)
  %cast515 = inttoptr i64 %call514 to ptr
  %call516 = call i64 @axm_vec_at(ptr %cast515, i64 2)
  %cast517 = bitcast i64 %call516 to double
  %ld518 = load ptr, ptr %a254
  %call519 = call i64 @axm_tuple_get(ptr %ld518, i64 1)
  %cast520 = inttoptr i64 %call519 to ptr
  %call521 = call i64 @axm_vec_at(ptr %cast520, i64 3)
  %cast522 = bitcast i64 %call521 to double
  %bin523 = fadd double %cast517, %cast522
  %bin524 = fsub double %bin523, 1.0
  %cmp525 = fcmp olt double %bin524, 0.0
  %bin526 = fsub double 0.0, %bin524
  %sel527 = select i1 %cmp525, double %bin526, double %bin524
  %cmp528 = fcmp olt double %sel527, 0.01
  %call529 = call i1 @axm_fn_debug_audit_test(i1 %cmp528, ptr @axm_str_80, ptr @axm_str_9, i64 189, ptr @axm_str_54)
  %call530 = call ptr @axm_fn_audit_vec3(double -1.5, double 0.25, double 4.0)
  %call531 = call ptr @axm_fn_tensor_f64_vector(ptr %call530)
  %call532 = call ptr @axm_fn_tensor_f64_to_f16(ptr %call531)
  %call533 = call ptr @axm_fn_tensor_f16_to_f32(ptr %call532)
  store ptr %call533, ptr %a534
  %call535 = call ptr @axm_fn_audit_vec3(double 0.5, double 1.5, double -2.0)
  %call536 = call ptr @axm_fn_tensor_f64_vector(ptr %call535)
  %call537 = call ptr @axm_fn_tensor_f64_to_f32(ptr %call536)
  %call538 = call ptr @axm_fn_tensor_f32_to_f16(ptr %call537)
  store ptr %call538, ptr %a539
  %ld542 = load ptr, ptr %a534
  %call543 = call i64 @axm_tuple_get(ptr %ld542, i64 1)
  %cast544 = inttoptr i64 %call543 to ptr
  %call545 = call i64 @axm_vec_at(ptr %cast544, i64 0)
  %cast546 = trunc i64 %call545 to i32
  %cast547 = bitcast i32 %cast546 to float
  %cast548 = bitcast float %cast547 to i32
  %cast549 = zext i32 %cast548 to i64
  %cast550 = bitcast float -1.5 to i32
  %cast551 = zext i32 %cast550 to i64
  %cast552 = trunc i64 %cast549 to i32
  %cast553 = bitcast i32 %cast552 to float
  %cast554 = trunc i64 %cast551 to i32
  %cast555 = bitcast i32 %cast554 to float
  %cmp556 = fcmp oeq float %cast553, %cast555
  br i1 %cmp556, label %logic_next557, label %logic_short558
logic_next482:
  %ld484 = load ptr, ptr %a258
  %call485 = call i64 @axm_tuple_get(ptr %ld484, i64 1)
  %cast486 = inttoptr i64 %call485 to ptr
  %call487 = call i64 @axm_vec_at(ptr %cast486, i64 2)
  %cast488 = bitcast i64 %call487 to double
  %cast489 = bitcast double %cast488 to i64
  %cast490 = bitcast double 2.0 to i64
  %cast491 = bitcast i64 %cast489 to double
  %cast492 = bitcast i64 %cast490 to double
  %cmp493 = fcmp oeq double %cast491, %cast492
  store i1 %cmp493, ptr %a470
  br label %logic_end471
logic_short483:
  store i1 false, ptr %a470
  br label %logic_end471
logic_end541:
  %ld574 = load i1, ptr %a540
  %call575 = call i1 @axm_fn_debug_audit_test(i1 %ld574, ptr @axm_str_81, ptr @axm_str_9, i64 192, ptr @axm_str_54)
  %ld578 = load ptr, ptr %a539
  %call579 = call i64 @axm_tuple_get(ptr %ld578, i64 1)
  %cast580 = inttoptr i64 %call579 to ptr
  %call581 = call i64 @axm_vec_at(ptr %cast580, i64 0)
  %cast582 = trunc i64 %call581 to i16
  %call583 = call double @axm_fn_f16_decode(i16 %cast582)
  %cast584 = bitcast double %call583 to i64
  %cast585 = bitcast double 0.5 to i64
  %cast586 = bitcast i64 %cast584 to double
  %cast587 = bitcast i64 %cast585 to double
  %cmp588 = fcmp oeq double %cast586, %cast587
  br i1 %cmp588, label %logic_next589, label %logic_short590
logic_next557:
  %ld559 = load ptr, ptr %a534
  %call560 = call i64 @axm_tuple_get(ptr %ld559, i64 1)
  %cast561 = inttoptr i64 %call560 to ptr
  %call562 = call i64 @axm_vec_at(ptr %cast561, i64 1)
  %cast563 = trunc i64 %call562 to i32
  %cast564 = bitcast i32 %cast563 to float
  %cast565 = bitcast float %cast564 to i32
  %cast566 = zext i32 %cast565 to i64
  %cast567 = bitcast float 0.25 to i32
  %cast568 = zext i32 %cast567 to i64
  %cast569 = trunc i64 %cast566 to i32
  %cast570 = bitcast i32 %cast569 to float
  %cast571 = trunc i64 %cast568 to i32
  %cast572 = bitcast i32 %cast571 to float
  %cmp573 = fcmp oeq float %cast570, %cast572
  store i1 %cmp573, ptr %a540
  br label %logic_end541
logic_short558:
  store i1 false, ptr %a540
  br label %logic_end541
logic_end577:
  %ld602 = load i1, ptr %a576
  %call603 = call i1 @axm_fn_debug_audit_test(i1 %ld602, ptr @axm_str_82, ptr @axm_str_9, i64 193, ptr @axm_str_54)
  ret i1 true
logic_next589:
  %ld591 = load ptr, ptr %a539
  %call592 = call i64 @axm_tuple_get(ptr %ld591, i64 1)
  %cast593 = inttoptr i64 %call592 to ptr
  %call594 = call i64 @axm_vec_at(ptr %cast593, i64 2)
  %cast595 = trunc i64 %call594 to i16
  %call596 = call double @axm_fn_f16_decode(i16 %cast595)
  %cast597 = bitcast double %call596 to i64
  %cast598 = bitcast double -2.0 to i64
  %cast599 = bitcast i64 %cast597 to double
  %cast600 = bitcast i64 %cast598 to double
  %cmp601 = fcmp oeq double %cast599, %cast600
  store i1 %cmp601, ptr %a576
  br label %logic_end577
logic_short590:
  store i1 false, ptr %a576
  br label %logic_end577
}


define internal i1 @axm_fn_test_tensor_f16_cuda() {
entry:
  %a73 = alloca ptr
  %a70 = alloca ptr
  %a67 = alloca ptr
  %a64 = alloca ptr
  %a61 = alloca ptr
  %a58 = alloca ptr
  %a55 = alloca ptr
  %a52 = alloca ptr
  %a49 = alloca ptr
  %a46 = alloca ptr
  %a43 = alloca ptr
  %a39 = alloca ptr
  %a35 = alloca ptr
  %a31 = alloca ptr
  %a27 = alloca ptr
  %a23 = alloca ptr
  %a20 = alloca ptr
  %a17 = alloca ptr
  %a15 = alloca ptr
  %a13 = alloca ptr
  %a11 = alloca ptr
  %a9 = alloca ptr
  %a3 = alloca i1
  %call1 = call i1 @axm_fn_cuda_available_x003F()
  %bin2 = xor i1 %call1, true
  br i1 %bin2, label %then4, label %else5
then4:
  %call7 = call ptr @axm_fn_cuda_status()
  call void @axm_fn_debug_audit_capture_as(ptr @axm_str_83, ptr %call7)
  store i1 true, ptr %a3
  br label %ifend6
else5:
  %call8 = call ptr @axm_fn_audit_f16_mat(double 1.5, double 2.0, double 3.0, double 4.5)
  store ptr %call8, ptr %a9
  %call10 = call ptr @axm_fn_audit_f16_mat(double 5.0, double 6.0, double 7.0, double 8.0)
  store ptr %call10, ptr %a11
  %call12 = call ptr @axm_fn_audit_f16_vec(double 1.0, double 2.0, double -3.5, double 0.25)
  store ptr %call12, ptr %a13
  %call14 = call ptr @axm_fn_audit_f16_vec(double 0.5, double 4.0, double 2.0, double 0.5)
  store ptr %call14, ptr %a15
  %call16 = call ptr @axm_fn_audit_f16_mat(double 1.25, double 2.0, double -3.0, double 4.0)
  store ptr %call16, ptr %a17
  call void @axm_fn_tensor_set_backend(ptr @axm_str_16)
  %ld18 = load ptr, ptr %a13
  %call19 = call ptr @axm_fn_tensor_f16_exp(ptr %ld18)
  store ptr %call19, ptr %a20
  %ld21 = load ptr, ptr %a13
  %call22 = call ptr @axm_fn_tensor_f16_neg(ptr %ld21)
  store ptr %call22, ptr %a23
  %ld24 = load ptr, ptr %a13
  %ld25 = load ptr, ptr %a15
  %call26 = call ptr @axm_fn_tensor_f16_add(ptr %ld24, ptr %ld25)
  store ptr %call26, ptr %a27
  %ld28 = load ptr, ptr %a13
  %ld29 = load ptr, ptr %a15
  %call30 = call ptr @axm_fn_tensor_f16_mul(ptr %ld28, ptr %ld29)
  store ptr %call30, ptr %a31
  %ld32 = load ptr, ptr %a17
  %ld33 = load ptr, ptr %a17
  %call34 = call ptr @axm_fn_tensor_f16_pow(ptr %ld32, ptr %ld33)
  store ptr %call34, ptr %a35
  %ld36 = load ptr, ptr %a9
  %ld37 = load ptr, ptr %a11
  %call38 = call ptr @axm_fn_tensor_f16_matmul(ptr %ld36, ptr %ld37)
  store ptr %call38, ptr %a39
  %ld40 = load ptr, ptr %a13
  %ld41 = load ptr, ptr %a15
  %call42 = call ptr @axm_fn_tensor_f16_dot(ptr %ld40, ptr %ld41)
  store ptr %call42, ptr %a43
  %ld44 = load ptr, ptr %a13
  %call45 = call ptr @axm_fn_tensor_f16_reduce_sum(ptr %ld44)
  store ptr %call45, ptr %a46
  %ld47 = load ptr, ptr %a9
  %call48 = call ptr @axm_fn_tensor_f16_reduce_prod(ptr %ld47)
  store ptr %call48, ptr %a49
  %ld50 = load ptr, ptr %a9
  %call51 = call ptr @axm_fn_tensor_f16_reduce_mean(ptr %ld50)
  store ptr %call51, ptr %a52
  %ld53 = load ptr, ptr %a9
  %call54 = call ptr @axm_fn_tensor_f16_reduce_max(ptr %ld53)
  store ptr %call54, ptr %a55
  %ld56 = load ptr, ptr %a9
  %call57 = call ptr @axm_fn_tensor_f16_reduce_min(ptr %ld56)
  store ptr %call57, ptr %a58
  %ld59 = load ptr, ptr %a9
  %call60 = call ptr @axm_fn_tensor_f16_sum_axis(ptr %ld59, i64 1)
  store ptr %call60, ptr %a61
  %ld62 = load ptr, ptr %a9
  %call63 = call ptr @axm_fn_tensor_f16_mean_axis(ptr %ld62, i64 0)
  store ptr %call63, ptr %a64
  %ld65 = load ptr, ptr %a9
  %call66 = call ptr @axm_fn_tensor_f16_max_axis(ptr %ld65, i64 1)
  store ptr %call66, ptr %a67
  %ld68 = load ptr, ptr %a9
  %call69 = call ptr @axm_fn_tensor_f16_min_axis(ptr %ld68, i64 0)
  store ptr %call69, ptr %a70
  %ld71 = load ptr, ptr %a9
  %call72 = call ptr @axm_fn_tensor_f16_softmax(ptr %ld71)
  store ptr %call72, ptr %a73
  call void @axm_fn_tensor_set_backend(ptr @axm_str_19)
  %ld74 = load ptr, ptr %a20
  %ld75 = load ptr, ptr %a13
  %call76 = call ptr @axm_fn_tensor_f16_exp(ptr %ld75)
  %call77 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld74, ptr %call76, double 0.002, double 0.002)
  %call78 = call i1 @axm_fn_debug_audit_test(i1 %call77, ptr @axm_str_84, ptr @axm_str_9, i64 224, ptr @axm_str_85)
  %ld79 = load ptr, ptr %a23
  %ld80 = load ptr, ptr %a13
  %call81 = call ptr @axm_fn_tensor_f16_neg(ptr %ld80)
  %call82 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld79, ptr %call81, double 0.0, double 0.0)
  %call83 = call i1 @axm_fn_debug_audit_test(i1 %call82, ptr @axm_str_86, ptr @axm_str_9, i64 225, ptr @axm_str_85)
  %ld84 = load ptr, ptr %a27
  %ld85 = load ptr, ptr %a13
  %ld86 = load ptr, ptr %a15
  %call87 = call ptr @axm_fn_tensor_f16_add(ptr %ld85, ptr %ld86)
  %call88 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld84, ptr %call87, double 0.0, double 0.0)
  %call89 = call i1 @axm_fn_debug_audit_test(i1 %call88, ptr @axm_str_87, ptr @axm_str_9, i64 226, ptr @axm_str_85)
  %ld90 = load ptr, ptr %a31
  %ld91 = load ptr, ptr %a13
  %ld92 = load ptr, ptr %a15
  %call93 = call ptr @axm_fn_tensor_f16_mul(ptr %ld91, ptr %ld92)
  %call94 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld90, ptr %call93, double 0.0, double 0.0)
  %call95 = call i1 @axm_fn_debug_audit_test(i1 %call94, ptr @axm_str_88, ptr @axm_str_9, i64 227, ptr @axm_str_85)
  %ld96 = load ptr, ptr %a35
  %ld97 = load ptr, ptr %a17
  %ld98 = load ptr, ptr %a17
  %call99 = call ptr @axm_fn_tensor_f16_pow(ptr %ld97, ptr %ld98)
  %call100 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld96, ptr %call99, double 0.004, double 0.004)
  %call101 = call i1 @axm_fn_debug_audit_test(i1 %call100, ptr @axm_str_89, ptr @axm_str_9, i64 228, ptr @axm_str_85)
  %ld102 = load ptr, ptr %a39
  %ld103 = load ptr, ptr %a9
  %ld104 = load ptr, ptr %a11
  %call105 = call ptr @axm_fn_tensor_f16_matmul(ptr %ld103, ptr %ld104)
  %call106 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld102, ptr %call105, double 0.0, double 0.0)
  %call107 = call i1 @axm_fn_debug_audit_test(i1 %call106, ptr @axm_str_90, ptr @axm_str_9, i64 229, ptr @axm_str_85)
  %ld108 = load ptr, ptr %a43
  %ld109 = load ptr, ptr %a13
  %ld110 = load ptr, ptr %a15
  %call111 = call ptr @axm_fn_tensor_f16_dot(ptr %ld109, ptr %ld110)
  %call112 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld108, ptr %call111, double 0.0, double 0.0)
  %call113 = call i1 @axm_fn_debug_audit_test(i1 %call112, ptr @axm_str_91, ptr @axm_str_9, i64 230, ptr @axm_str_85)
  %ld114 = load ptr, ptr %a46
  %ld115 = load ptr, ptr %a13
  %call116 = call ptr @axm_fn_tensor_f16_reduce_sum(ptr %ld115)
  %call117 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld114, ptr %call116, double 0.0, double 0.0)
  %call118 = call i1 @axm_fn_debug_audit_test(i1 %call117, ptr @axm_str_92, ptr @axm_str_9, i64 231, ptr @axm_str_85)
  %ld119 = load ptr, ptr %a49
  %ld120 = load ptr, ptr %a9
  %call121 = call ptr @axm_fn_tensor_f16_reduce_prod(ptr %ld120)
  %call122 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld119, ptr %call121, double 0.0, double 0.0)
  %call123 = call i1 @axm_fn_debug_audit_test(i1 %call122, ptr @axm_str_93, ptr @axm_str_9, i64 232, ptr @axm_str_85)
  %ld124 = load ptr, ptr %a52
  %ld125 = load ptr, ptr %a9
  %call126 = call ptr @axm_fn_tensor_f16_reduce_mean(ptr %ld125)
  %call127 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld124, ptr %call126, double 0.0, double 0.0)
  %call128 = call i1 @axm_fn_debug_audit_test(i1 %call127, ptr @axm_str_94, ptr @axm_str_9, i64 233, ptr @axm_str_85)
  %ld129 = load ptr, ptr %a55
  %ld130 = load ptr, ptr %a9
  %call131 = call ptr @axm_fn_tensor_f16_reduce_max(ptr %ld130)
  %call132 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld129, ptr %call131, double 0.0, double 0.0)
  %call133 = call i1 @axm_fn_debug_audit_test(i1 %call132, ptr @axm_str_95, ptr @axm_str_9, i64 234, ptr @axm_str_85)
  %ld134 = load ptr, ptr %a58
  %ld135 = load ptr, ptr %a9
  %call136 = call ptr @axm_fn_tensor_f16_reduce_min(ptr %ld135)
  %call137 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld134, ptr %call136, double 0.0, double 0.0)
  %call138 = call i1 @axm_fn_debug_audit_test(i1 %call137, ptr @axm_str_96, ptr @axm_str_9, i64 235, ptr @axm_str_85)
  %ld139 = load ptr, ptr %a61
  %ld140 = load ptr, ptr %a9
  %call141 = call ptr @axm_fn_tensor_f16_sum_axis(ptr %ld140, i64 1)
  %call142 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld139, ptr %call141, double 0.0, double 0.0)
  %call143 = call i1 @axm_fn_debug_audit_test(i1 %call142, ptr @axm_str_97, ptr @axm_str_9, i64 236, ptr @axm_str_85)
  %ld144 = load ptr, ptr %a64
  %ld145 = load ptr, ptr %a9
  %call146 = call ptr @axm_fn_tensor_f16_mean_axis(ptr %ld145, i64 0)
  %call147 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld144, ptr %call146, double 0.0, double 0.0)
  %call148 = call i1 @axm_fn_debug_audit_test(i1 %call147, ptr @axm_str_98, ptr @axm_str_9, i64 237, ptr @axm_str_85)
  %ld149 = load ptr, ptr %a67
  %ld150 = load ptr, ptr %a9
  %call151 = call ptr @axm_fn_tensor_f16_max_axis(ptr %ld150, i64 1)
  %call152 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld149, ptr %call151, double 0.0, double 0.0)
  %call153 = call i1 @axm_fn_debug_audit_test(i1 %call152, ptr @axm_str_99, ptr @axm_str_9, i64 238, ptr @axm_str_85)
  %ld154 = load ptr, ptr %a70
  %ld155 = load ptr, ptr %a9
  %call156 = call ptr @axm_fn_tensor_f16_min_axis(ptr %ld155, i64 0)
  %call157 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld154, ptr %call156, double 0.0, double 0.0)
  %call158 = call i1 @axm_fn_debug_audit_test(i1 %call157, ptr @axm_str_100, ptr @axm_str_9, i64 239, ptr @axm_str_85)
  %ld159 = load ptr, ptr %a73
  %ld160 = load ptr, ptr %a9
  %call161 = call ptr @axm_fn_tensor_f16_softmax(ptr %ld160)
  %call162 = call i1 @axm_fn_tensor_f16_all_close(ptr %ld159, ptr %call161, double 0.002, double 0.002)
  %call163 = call i1 @axm_fn_debug_audit_test(i1 %call162, ptr @axm_str_101, ptr @axm_str_9, i64 240, ptr @axm_str_85)
  call void @axm_fn_tensor_set_backend(ptr @axm_str_16)
  store i1 true, ptr %a3
  br label %ifend6
ifend6:
  %ld164 = load i1, ptr %a3
  ret i1 %ld164
}


define internal ptr @axm_fn_tensor_backend() {
entry:
  %ld1 = load ptr, ptr @axm_g_tensor_backend_mode
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  ret ptr %cast3
}


define internal void @axm_fn_tensor_select_cuda() {
entry:
  %call1 = call i1 @axm_fn_cuda_available_x003F()
  %bin2 = xor i1 %call1, true
  br i1 %bin2, label %when_then3, label %when_end4
when_then3:
  %call5 = call ptr @axm_fn_cuda_status()
  %call6 = call ptr @axm_vec_new(i64 0)
  %cast7 = ptrtoint ptr %call5 to i64
  call void @axm_vec_push(ptr %call6, i64 %cast7)
  %call8 = call ptr @axm_fmt(ptr @axm_str_102, ptr %call6)
  call void @axm_trap(ptr %call8)
  unreachable
when_end4:
  %ld9 = load ptr, ptr @axm_g_tensor_backend_mode
  %cast10 = ptrtoint ptr @axm_str_19 to i64
  call void @axm_ref_set(ptr %ld9, i64 %cast10)
  ret void
}


define internal void @axm_fn_tensor_set_backend(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld3 = load ptr, ptr %a1
  %cast4 = ptrtoint ptr %ld3 to i64
  %cast5 = ptrtoint ptr @axm_str_16 to i64
  %cast6 = inttoptr i64 %cast4 to ptr
  %cast7 = inttoptr i64 %cast5 to ptr
  %call8 = call i64 @axm_str_eq(ptr %cast6, ptr %cast7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %cond_then10, label %cond_next11
cond_end2:
  ret void
cond_then10:
  %ld12 = load ptr, ptr @axm_g_tensor_backend_mode
  %cast13 = ptrtoint ptr @axm_str_16 to i64
  call void @axm_ref_set(ptr %ld12, i64 %cast13)
  br label %cond_end2
cond_next11:
  %ld14 = load ptr, ptr %a1
  %cast15 = ptrtoint ptr %ld14 to i64
  %cast16 = ptrtoint ptr @axm_str_40 to i64
  %cast17 = inttoptr i64 %cast15 to ptr
  %cast18 = inttoptr i64 %cast16 to ptr
  %call19 = call i64 @axm_str_eq(ptr %cast17, ptr %cast18)
  %cmp20 = icmp ne i64 %call19, 0
  br i1 %cmp20, label %cond_then21, label %cond_next22
cond_then21:
  %ld23 = load ptr, ptr @axm_g_tensor_backend_mode
  %cast24 = ptrtoint ptr @axm_str_40 to i64
  call void @axm_ref_set(ptr %ld23, i64 %cast24)
  br label %cond_end2
cond_next22:
  %ld25 = load ptr, ptr %a1
  %cast26 = ptrtoint ptr %ld25 to i64
  %cast27 = ptrtoint ptr @axm_str_19 to i64
  %cast28 = inttoptr i64 %cast26 to ptr
  %cast29 = inttoptr i64 %cast27 to ptr
  %call30 = call i64 @axm_str_eq(ptr %cast28, ptr %cast29)
  %cmp31 = icmp ne i64 %call30, 0
  br i1 %cmp31, label %cond_then32, label %cond_next33
cond_then32:
  call void @axm_fn_tensor_select_cuda()
  br label %cond_end2
cond_next33:
  %ld34 = load ptr, ptr %a1
  %call35 = call ptr @axm_vec_new(i64 0)
  %cast36 = ptrtoint ptr %ld34 to i64
  call void @axm_vec_push(ptr %call35, i64 %cast36)
  %call37 = call ptr @axm_fmt(ptr @axm_str_103, ptr %call35)
  call void @axm_trap(ptr %call37)
  unreachable
}


define internal i1 @axm_fn_tensor_cuda_selected() {
entry:
  %a5 = alloca i1
  %a4 = alloca ptr
  %ld1 = load ptr, ptr @axm_g_tensor_backend_mode
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  store ptr %cast3, ptr %a4
  %ld7 = load ptr, ptr %a4
  %cast8 = ptrtoint ptr %ld7 to i64
  %cast9 = ptrtoint ptr @axm_str_19 to i64
  %cast10 = inttoptr i64 %cast8 to ptr
  %cast11 = inttoptr i64 %cast9 to ptr
  %call12 = call i64 @axm_str_eq(ptr %cast10, ptr %cast11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %cond_then14, label %cond_next15
cond_end6:
  %ld26 = load i1, ptr %a5
  ret i1 %ld26
cond_then14:
  store i1 true, ptr %a5
  br label %cond_end6
cond_next15:
  %ld16 = load ptr, ptr %a4
  %cast17 = ptrtoint ptr %ld16 to i64
  %cast18 = ptrtoint ptr @axm_str_40 to i64
  %cast19 = inttoptr i64 %cast17 to ptr
  %cast20 = inttoptr i64 %cast18 to ptr
  %call21 = call i64 @axm_str_eq(ptr %cast19, ptr %cast20)
  %cmp22 = icmp ne i64 %call21, 0
  br i1 %cmp22, label %cond_then23, label %cond_next24
cond_then23:
  %call25 = call i1 @axm_fn_cuda_available_x003F()
  store i1 %call25, ptr %a5
  br label %cond_end6
cond_next24:
  store i1 false, ptr %a5
  br label %cond_end6
}


define internal i1 @axm_fn_tensor_cuda_binary_selected(i64 %p0) {
entry:
  %a26 = alloca i1
  %a6 = alloca i1
  %a5 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load ptr, ptr @axm_g_tensor_backend_mode
  %call3 = call i64 @axm_ref_get(ptr %ld2)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld8 = load ptr, ptr %a5
  %cast9 = ptrtoint ptr %ld8 to i64
  %cast10 = ptrtoint ptr @axm_str_19 to i64
  %cast11 = inttoptr i64 %cast9 to ptr
  %cast12 = inttoptr i64 %cast10 to ptr
  %call13 = call i64 @axm_str_eq(ptr %cast11, ptr %cast12)
  %cmp14 = icmp ne i64 %call13, 0
  br i1 %cmp14, label %cond_then15, label %cond_next16
cond_end7:
  %ld35 = load i1, ptr %a6
  ret i1 %ld35
cond_then15:
  store i1 true, ptr %a6
  br label %cond_end7
cond_next16:
  %ld17 = load ptr, ptr %a5
  %cast18 = ptrtoint ptr %ld17 to i64
  %cast19 = ptrtoint ptr @axm_str_40 to i64
  %cast20 = inttoptr i64 %cast18 to ptr
  %cast21 = inttoptr i64 %cast19 to ptr
  %call22 = call i64 @axm_str_eq(ptr %cast20, ptr %cast21)
  %cmp23 = icmp ne i64 %call22, 0
  br i1 %cmp23, label %cond_then24, label %cond_next25
cond_then24:
  %ld28 = load i64, ptr %a1
  %call29 = call i32 @axm_cmp_i64(i64 %ld28, i64 8)
  %cmp30 = icmp ne i32 %call29, 2
  br i1 %cmp30, label %logic_next31, label %logic_short32
cond_next25:
  store i1 false, ptr %a6
  br label %cond_end7
logic_end27:
  %ld34 = load i1, ptr %a26
  store i1 %ld34, ptr %a6
  br label %cond_end7
logic_next31:
  %call33 = call i1 @axm_fn_cuda_available_x003F()
  store i1 %call33, ptr %a26
  br label %logic_end27
logic_short32:
  store i1 false, ptr %a26
  br label %logic_end27
}


define internal i64 @axm_fn_tensor_shape_size(ptr %p0) {
entry:
  %a29 = alloca i64
  %a17 = alloca i64
  %a9 = alloca i64
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 0, ptr %a2
  store i64 1, ptr %a3
  br label %loop_header4
loop_header4:
  %ld5 = load i64, ptr %a2
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %cmp8 = icmp eq i64 %ld5, %call7
  br i1 %cmp8, label %then10, label %else11
then10:
  %ld13 = load i64, ptr %a3
  store i64 %ld13, ptr %a9
  br label %ifend12
else11:
  %ld14 = load ptr, ptr %a1
  %ld15 = load i64, ptr %a2
  %call16 = call i64 @axm_vec_at(ptr %ld14, i64 %ld15)
  store i64 %call16, ptr %a17
  %ld18 = load i64, ptr %a17
  %call19 = call i32 @axm_cmp_i64(i64 %ld18, i64 0)
  %cmp20 = icmp eq i32 %call19, 0
  br i1 %cmp20, label %when_then21, label %when_end22
ifend12:
  %ld28 = load i64, ptr %a9
  store i64 %ld28, ptr %a29
  br label %loop_exit30
when_then21:
  call void @axm_trap(ptr @axm_str_104)
  unreachable
when_end22:
  %ld23 = load i64, ptr %a2
  %bin24 = add i64 %ld23, 1
  %ld25 = load i64, ptr %a3
  %ld26 = load i64, ptr %a17
  %bin27 = mul i64 %ld25, %ld26
  store i64 %bin24, ptr %a2
  store i64 %bin27, ptr %a3
  br label %loop_header4
loop_exit30:
  %ld31 = load i64, ptr %a29
  ret i64 %ld31
}


define internal ptr @axm_fn_tensor_shape_copy(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call ptr @axm_vec_slice(ptr %ld2, i64 0, i64 %call4)
  ret ptr %call5
}


define internal i1 @axm_fn_tensor_shape_equal(ptr %p0, ptr %p1) {
entry:
  %a38 = alloca i1
  %a30 = alloca i1
  %a19 = alloca i1
  %a13 = alloca i64
  %a9 = alloca i1
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %ld5 = load ptr, ptr %a2
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %cmp7 = icmp eq i64 %call4, %call6
  %bin8 = xor i1 %cmp7, true
  br i1 %bin8, label %then10, label %else11
then10:
  store i1 false, ptr %a9
  br label %ifend12
else11:
  store i64 0, ptr %a13
  br label %loop_header14
ifend12:
  %ld41 = load i1, ptr %a9
  ret i1 %ld41
loop_header14:
  %ld15 = load i64, ptr %a13
  %ld16 = load ptr, ptr %a1
  %call17 = call i64 @axm_vec_len(ptr %ld16)
  %cmp18 = icmp eq i64 %ld15, %call17
  br i1 %cmp18, label %then20, label %else21
then20:
  store i1 true, ptr %a19
  br label %ifend22
else21:
  %ld23 = load ptr, ptr %a1
  %ld24 = load i64, ptr %a13
  %call25 = call i64 @axm_vec_at(ptr %ld23, i64 %ld24)
  %ld26 = load ptr, ptr %a2
  %ld27 = load i64, ptr %a13
  %call28 = call i64 @axm_vec_at(ptr %ld26, i64 %ld27)
  %cmp29 = icmp eq i64 %call25, %call28
  br i1 %cmp29, label %then31, label %else32
ifend22:
  %ld37 = load i1, ptr %a19
  store i1 %ld37, ptr %a38
  br label %loop_exit39
then31:
  %ld34 = load i64, ptr %a13
  %bin35 = add i64 %ld34, 1
  store i64 %bin35, ptr %a13
  br label %loop_header14
else32:
  store i1 false, ptr %a30
  br label %ifend33
ifend33:
  %ld36 = load i1, ptr %a30
  store i1 %ld36, ptr %a19
  br label %ifend22
loop_exit39:
  %ld40 = load i1, ptr %a38
  store i1 %ld40, ptr %a9
  br label %ifend12
}


define internal ptr @axm_fn_tensor_shape_strides(ptr %p0) {
entry:
  %a35 = alloca ptr
  %a23 = alloca i64
  %a14 = alloca ptr
  %a9 = alloca i64
  %a8 = alloca i64
  %a7 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %call6 = call ptr @axm_vec_fill(i64 %ld5, i64 0)
  store ptr %call6, ptr %a7
  store i64 0, ptr %a8
  store i64 1, ptr %a9
  br label %loop_header10
loop_header10:
  %ld11 = load i64, ptr %a8
  %ld12 = load i64, ptr %a4
  %cmp13 = icmp eq i64 %ld11, %ld12
  br i1 %cmp13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a7
  store ptr %ld18, ptr %a14
  br label %ifend17
else16:
  %ld19 = load i64, ptr %a4
  %bin20 = sub i64 %ld19, 1
  %ld21 = load i64, ptr %a8
  %bin22 = sub i64 %bin20, %ld21
  store i64 %bin22, ptr %a23
  %ld24 = load ptr, ptr %a7
  %ld25 = load i64, ptr %a23
  %ld26 = load i64, ptr %a9
  call void @axm_vec_set(ptr %ld24, i64 %ld25, i64 %ld26)
  %ld27 = load i64, ptr %a8
  %bin28 = add i64 %ld27, 1
  %ld29 = load i64, ptr %a9
  %ld30 = load ptr, ptr %a1
  %ld31 = load i64, ptr %a23
  %call32 = call i64 @axm_vec_at(ptr %ld30, i64 %ld31)
  %bin33 = mul i64 %ld29, %call32
  store i64 %bin28, ptr %a8
  store i64 %bin33, ptr %a9
  br label %loop_header10
ifend17:
  %ld34 = load ptr, ptr %a14
  store ptr %ld34, ptr %a35
  br label %loop_exit36
loop_exit36:
  %ld37 = load ptr, ptr %a35
  ret ptr %ld37
}


define internal ptr @axm_fn_tensor_broadcast_shape(ptr %p0, ptr %p1) {
entry:
  %a75 = alloca i64
  %a67 = alloca i64
  %a63 = alloca i64
  %a55 = alloca i64
  %a51 = alloca i64
  %a47 = alloca i64
  %a43 = alloca i64
  %a35 = alloca i64
  %a33 = alloca ptr
  %a30 = alloca ptr
  %a28 = alloca i64
  %a24 = alloca i64
  %a20 = alloca i64
  %a13 = alloca i64
  %a8 = alloca i64
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a5
  %ld10 = load i64, ptr %a8
  %call11 = call i32 @axm_cmp_i64(i64 %ld9, i64 %ld10)
  %cmp12 = icmp eq i32 %call11, 2
  br i1 %cmp12, label %then14, label %else15
then14:
  %ld17 = load i64, ptr %a5
  store i64 %ld17, ptr %a13
  br label %ifend16
else15:
  %ld18 = load i64, ptr %a8
  store i64 %ld18, ptr %a13
  br label %ifend16
ifend16:
  %ld19 = load i64, ptr %a13
  store i64 %ld19, ptr %a20
  %ld21 = load i64, ptr %a20
  %ld22 = load i64, ptr %a5
  %bin23 = sub i64 %ld21, %ld22
  store i64 %bin23, ptr %a24
  %ld25 = load i64, ptr %a20
  %ld26 = load i64, ptr %a8
  %bin27 = sub i64 %ld25, %ld26
  store i64 %bin27, ptr %a28
  %call29 = call ptr @axm_vec_new(i64 0)
  store ptr %call29, ptr %a30
  %ld31 = load i64, ptr %a20
  %call32 = call ptr @axm_range(i64 0, i64 %ld31, i64 1)
  store ptr %call32, ptr %a33
  %call34 = call i64 @axm_vec_len(ptr %call32)
  store i64 0, ptr %a35
  br label %iter_hdr36
iter_hdr36:
  %ld39 = load i64, ptr %a35
  %cmp40 = icmp slt i64 %ld39, %call34
  br i1 %cmp40, label %iter_body37, label %iter_exit38
iter_body37:
  %ld41 = load ptr, ptr %a33
  %call42 = call i64 @axm_vec_at(ptr %ld41, i64 %ld39)
  store i64 %call42, ptr %a43
  %ld44 = load i64, ptr %a43
  %ld45 = load i64, ptr %a24
  %bin46 = sub i64 %ld44, %ld45
  store i64 %bin46, ptr %a47
  %ld48 = load i64, ptr %a43
  %ld49 = load i64, ptr %a28
  %bin50 = sub i64 %ld48, %ld49
  store i64 %bin50, ptr %a51
  %ld52 = load i64, ptr %a47
  %call53 = call i32 @axm_cmp_i64(i64 %ld52, i64 0)
  %cmp54 = icmp eq i32 %call53, 0
  br i1 %cmp54, label %then56, label %else57
iter_exit38:
  %ld100 = load ptr, ptr %a30
  ret ptr %ld100
then56:
  store i64 1, ptr %a55
  br label %ifend58
else57:
  %ld59 = load ptr, ptr %a1
  %ld60 = load i64, ptr %a47
  %call61 = call i64 @axm_vec_at(ptr %ld59, i64 %ld60)
  store i64 %call61, ptr %a55
  br label %ifend58
ifend58:
  %ld62 = load i64, ptr %a55
  store i64 %ld62, ptr %a63
  %ld64 = load i64, ptr %a51
  %call65 = call i32 @axm_cmp_i64(i64 %ld64, i64 0)
  %cmp66 = icmp eq i32 %call65, 0
  br i1 %cmp66, label %then68, label %else69
then68:
  store i64 1, ptr %a67
  br label %ifend70
else69:
  %ld71 = load ptr, ptr %a2
  %ld72 = load i64, ptr %a51
  %call73 = call i64 @axm_vec_at(ptr %ld71, i64 %ld72)
  store i64 %call73, ptr %a67
  br label %ifend70
ifend70:
  %ld74 = load i64, ptr %a67
  store i64 %ld74, ptr %a75
  %ld76 = load i64, ptr %a63
  %ld77 = load i64, ptr %a75
  %cmp78 = icmp eq i64 %ld76, %ld77
  br i1 %cmp78, label %then79, label %else80
then79:
  %ld82 = load ptr, ptr %a30
  %ld83 = load i64, ptr %a63
  call void @axm_vec_push(ptr %ld82, i64 %ld83)
  br label %ifend81
else80:
  %ld84 = load i64, ptr %a63
  %cmp85 = icmp eq i64 %ld84, 1
  br i1 %cmp85, label %then86, label %else87
ifend81:
  %ld98 = load i64, ptr %a35
  %bin99 = add i64 %ld98, 1
  store i64 %bin99, ptr %a35
  br label %iter_hdr36
then86:
  %ld89 = load ptr, ptr %a30
  %ld90 = load i64, ptr %a75
  call void @axm_vec_push(ptr %ld89, i64 %ld90)
  br label %ifend88
else87:
  %ld91 = load i64, ptr %a75
  %cmp92 = icmp eq i64 %ld91, 1
  br i1 %cmp92, label %then93, label %else94
ifend88:
  br label %ifend81
then93:
  %ld96 = load ptr, ptr %a30
  %ld97 = load i64, ptr %a63
  call void @axm_vec_push(ptr %ld96, i64 %ld97)
  br label %ifend95
else94:
  call void @axm_trap(ptr @axm_str_105)
  unreachable
ifend95:
  br label %ifend88
}


define internal ptr @axm_fn_tensor_bcast_strides(ptr %p0, ptr %p1) {
entry:
  %a50 = alloca i64
  %a46 = alloca i64
  %a42 = alloca i64
  %a30 = alloca i64
  %a22 = alloca i64
  %a20 = alloca ptr
  %a17 = alloca ptr
  %a15 = alloca ptr
  %a12 = alloca i64
  %a8 = alloca i64
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %ld10 = load i64, ptr %a5
  %bin11 = sub i64 %ld9, %ld10
  store i64 %bin11, ptr %a12
  %ld13 = load ptr, ptr %a1
  %call14 = call ptr @axm_fn_tensor_shape_strides(ptr %ld13)
  store ptr %call14, ptr %a15
  %call16 = call ptr @axm_vec_new(i64 0)
  store ptr %call16, ptr %a17
  %ld18 = load i64, ptr %a8
  %call19 = call ptr @axm_range(i64 0, i64 %ld18, i64 1)
  store ptr %call19, ptr %a20
  %call21 = call i64 @axm_vec_len(ptr %call19)
  store i64 0, ptr %a22
  br label %iter_hdr23
iter_hdr23:
  %ld26 = load i64, ptr %a22
  %cmp27 = icmp slt i64 %ld26, %call21
  br i1 %cmp27, label %iter_body24, label %iter_exit25
iter_body24:
  %ld28 = load ptr, ptr %a20
  %call29 = call i64 @axm_vec_at(ptr %ld28, i64 %ld26)
  store i64 %call29, ptr %a30
  %ld31 = load i64, ptr %a30
  %ld32 = load i64, ptr %a12
  %call33 = call i32 @axm_cmp_i64(i64 %ld31, i64 %ld32)
  %cmp34 = icmp eq i32 %call33, 0
  br i1 %cmp34, label %then35, label %else36
iter_exit25:
  %ld69 = load ptr, ptr %a17
  ret ptr %ld69
then35:
  %ld38 = load ptr, ptr %a17
  call void @axm_vec_push(ptr %ld38, i64 0)
  br label %ifend37
else36:
  %ld39 = load i64, ptr %a30
  %ld40 = load i64, ptr %a12
  %bin41 = sub i64 %ld39, %ld40
  store i64 %bin41, ptr %a42
  %ld43 = load ptr, ptr %a1
  %ld44 = load i64, ptr %a42
  %call45 = call i64 @axm_vec_at(ptr %ld43, i64 %ld44)
  store i64 %call45, ptr %a46
  %ld47 = load ptr, ptr %a2
  %ld48 = load i64, ptr %a30
  %call49 = call i64 @axm_vec_at(ptr %ld47, i64 %ld48)
  store i64 %call49, ptr %a50
  %ld51 = load i64, ptr %a46
  %cmp52 = icmp eq i64 %ld51, 1
  br i1 %cmp52, label %then53, label %else54
ifend37:
  %ld67 = load i64, ptr %a22
  %bin68 = add i64 %ld67, 1
  store i64 %bin68, ptr %a22
  br label %iter_hdr23
then53:
  %ld56 = load ptr, ptr %a17
  call void @axm_vec_push(ptr %ld56, i64 0)
  br label %ifend55
else54:
  %ld57 = load i64, ptr %a46
  %ld58 = load i64, ptr %a50
  %cmp59 = icmp eq i64 %ld57, %ld58
  br i1 %cmp59, label %then60, label %else61
ifend55:
  br label %ifend37
then60:
  %ld63 = load ptr, ptr %a17
  %ld64 = load ptr, ptr %a15
  %ld65 = load i64, ptr %a42
  %call66 = call i64 @axm_vec_at(ptr %ld64, i64 %ld65)
  call void @axm_vec_push(ptr %ld63, i64 %call66)
  br label %ifend62
else61:
  call void @axm_trap(ptr @axm_str_105)
  unreachable
ifend62:
  br label %ifend55
}


define internal i64 @axm_fn_tensor_flat_offset(ptr %p0, ptr %p1, ptr %p2, i64 %p3) {
entry:
  %a63 = alloca i64
  %a54 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a9 = alloca i64
  %a8 = alloca i64
  %a7 = alloca i64
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  %ld5 = load ptr, ptr %a2
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  store i64 %call6, ptr %a7
  store i64 0, ptr %a8
  store i64 0, ptr %a9
  br label %loop_header10
loop_header10:
  %ld11 = load i64, ptr %a8
  %ld12 = load i64, ptr %a7
  %cmp13 = icmp eq i64 %ld11, %ld12
  br i1 %cmp13, label %then15, label %else16
then15:
  %ld18 = load i64, ptr %a9
  store i64 %ld18, ptr %a14
  br label %ifend17
else16:
  %ld19 = load ptr, ptr %a1
  %ld20 = load i64, ptr %a8
  %call21 = call i64 @axm_vec_at(ptr %ld19, i64 %ld20)
  store i64 %call21, ptr %a22
  %ld23 = load i64, ptr %a22
  %cmp24 = icmp eq i64 %ld23, 0
  br i1 %cmp24, label %then25, label %else26
ifend17:
  %ld62 = load i64, ptr %a14
  store i64 %ld62, ptr %a63
  br label %loop_exit64
then25:
  %ld28 = load i64, ptr %a8
  %bin29 = add i64 %ld28, 1
  %ld30 = load i64, ptr %a9
  store i64 %bin29, ptr %a8
  store i64 %ld30, ptr %a9
  br label %loop_header10
else26:
  %ld31 = load i64, ptr %a4
  %ld32 = load ptr, ptr %a3
  %ld33 = load i64, ptr %a8
  %call34 = call i64 @axm_vec_at(ptr %ld32, i64 %ld33)
  %bin35 = srem i64 %ld31, %call34
  %cmp36 = icmp slt i64 %call34, 0
  %bin37 = sub i64 0, %call34
  %sel38 = select i1 %cmp36, i64 %bin37, i64 %call34
  %cmp39 = icmp slt i64 %bin35, 0
  %bin40 = add i64 %bin35, %sel38
  %sel41 = select i1 %cmp39, i64 %bin40, i64 %bin35
  %bin42 = sub i64 %ld31, %sel41
  %bin43 = sdiv i64 %bin42, %call34
  %ld44 = load ptr, ptr %a2
  %ld45 = load i64, ptr %a8
  %call46 = call i64 @axm_vec_at(ptr %ld44, i64 %ld45)
  %bin47 = srem i64 %bin43, %call46
  %cmp48 = icmp slt i64 %call46, 0
  %bin49 = sub i64 0, %call46
  %sel50 = select i1 %cmp48, i64 %bin49, i64 %call46
  %cmp51 = icmp slt i64 %bin47, 0
  %bin52 = add i64 %bin47, %sel50
  %sel53 = select i1 %cmp51, i64 %bin52, i64 %bin47
  store i64 %sel53, ptr %a54
  %ld55 = load i64, ptr %a8
  %bin56 = add i64 %ld55, 1
  %ld57 = load i64, ptr %a9
  %ld58 = load i64, ptr %a54
  %ld59 = load i64, ptr %a22
  %bin60 = mul i64 %ld58, %ld59
  %bin61 = add i64 %ld57, %bin60
  store i64 %bin56, ptr %a8
  store i64 %bin61, ptr %a9
  br label %loop_header10
ifend27:
  unreachable
loop_exit64:
  %ld65 = load i64, ptr %a63
  ret i64 %ld65
}


define internal i64 @axm_fn_tensor_concat_base(ptr %p0, ptr %p1, ptr %p2, i64 %p3, i64 %p4) {
entry:
  %a63 = alloca i64
  %a52 = alloca i64
  %a15 = alloca i64
  %a10 = alloca i64
  %a9 = alloca i64
  %a8 = alloca i64
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  store i64 0, ptr %a9
  store i64 0, ptr %a10
  br label %loop_header11
loop_header11:
  %ld12 = load i64, ptr %a9
  %ld13 = load i64, ptr %a8
  %cmp14 = icmp eq i64 %ld12, %ld13
  br i1 %cmp14, label %then16, label %else17
then16:
  %ld19 = load i64, ptr %a10
  store i64 %ld19, ptr %a15
  br label %ifend18
else17:
  %ld20 = load i64, ptr %a9
  %ld21 = load i64, ptr %a5
  %cmp22 = icmp eq i64 %ld20, %ld21
  br i1 %cmp22, label %then23, label %else24
ifend18:
  %ld62 = load i64, ptr %a15
  store i64 %ld62, ptr %a63
  br label %loop_exit64
then23:
  %ld26 = load i64, ptr %a9
  %bin27 = add i64 %ld26, 1
  %ld28 = load i64, ptr %a10
  store i64 %bin27, ptr %a9
  store i64 %ld28, ptr %a10
  br label %loop_header11
else24:
  %ld29 = load i64, ptr %a4
  %ld30 = load ptr, ptr %a3
  %ld31 = load i64, ptr %a9
  %call32 = call i64 @axm_vec_at(ptr %ld30, i64 %ld31)
  %bin33 = srem i64 %ld29, %call32
  %cmp34 = icmp slt i64 %call32, 0
  %bin35 = sub i64 0, %call32
  %sel36 = select i1 %cmp34, i64 %bin35, i64 %call32
  %cmp37 = icmp slt i64 %bin33, 0
  %bin38 = add i64 %bin33, %sel36
  %sel39 = select i1 %cmp37, i64 %bin38, i64 %bin33
  %bin40 = sub i64 %ld29, %sel39
  %bin41 = sdiv i64 %bin40, %call32
  %ld42 = load ptr, ptr %a2
  %ld43 = load i64, ptr %a9
  %call44 = call i64 @axm_vec_at(ptr %ld42, i64 %ld43)
  %bin45 = srem i64 %bin41, %call44
  %cmp46 = icmp slt i64 %call44, 0
  %bin47 = sub i64 0, %call44
  %sel48 = select i1 %cmp46, i64 %bin47, i64 %call44
  %cmp49 = icmp slt i64 %bin45, 0
  %bin50 = add i64 %bin45, %sel48
  %sel51 = select i1 %cmp49, i64 %bin50, i64 %bin45
  store i64 %sel51, ptr %a52
  %ld53 = load i64, ptr %a9
  %bin54 = add i64 %ld53, 1
  %ld55 = load i64, ptr %a10
  %ld56 = load i64, ptr %a52
  %ld57 = load ptr, ptr %a1
  %ld58 = load i64, ptr %a9
  %call59 = call i64 @axm_vec_at(ptr %ld57, i64 %ld58)
  %bin60 = mul i64 %ld56, %call59
  %bin61 = add i64 %ld55, %bin60
  store i64 %bin54, ptr %a9
  store i64 %bin61, ptr %a10
  br label %loop_header11
ifend25:
  unreachable
loop_exit64:
  %ld65 = load i64, ptr %a63
  ret i64 %ld65
}


define internal double @axm_fn_tensor_pow_real(double %p0, double %p1) {
entry:
  %a83 = alloca double
  %a73 = alloca i64
  %a70 = alloca double
  %a60 = alloca double
  %a42 = alloca i1
  %a36 = alloca double
  %a26 = alloca double
  %a20 = alloca double
  %a5 = alloca double
  %a2 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  store double %p1, ptr %a2
  %ld3 = load double, ptr %a1
  %cmp4 = fcmp ogt double %ld3, 0.0
  br i1 %cmp4, label %then6, label %else7
then6:
  %ld9 = load double, ptr %a2
  %ld10 = load double, ptr %a1
  %call11 = call double @axm_log_f64(double %ld10)
  %bin12 = fmul double %ld9, %call11
  %call13 = call double @axm_exp_f64(double %bin12)
  store double %call13, ptr %a5
  br label %ifend8
else7:
  %ld14 = load double, ptr %a1
  %cast15 = bitcast double %ld14 to i64
  %cast16 = bitcast double 0.0 to i64
  %cast17 = bitcast i64 %cast15 to double
  %cast18 = bitcast i64 %cast16 to double
  %cmp19 = fcmp oeq double %cast17, %cast18
  br i1 %cmp19, label %then21, label %else22
ifend8:
  %ld93 = load double, ptr %a5
  ret double %ld93
then21:
  %ld24 = load double, ptr %a2
  %cmp25 = fcmp ogt double %ld24, 0.0
  br i1 %cmp25, label %then27, label %else28
else22:
  %ld44 = load double, ptr %a2
  %ld45 = load double, ptr %a2
  %call46 = call double @axm_floor_f64(double %ld45)
  %cast47 = bitcast double %ld44 to i64
  %cast48 = bitcast double %call46 to i64
  %cast49 = bitcast i64 %cast47 to double
  %cast50 = bitcast i64 %cast48 to double
  %cmp51 = fcmp oeq double %cast49, %cast50
  br i1 %cmp51, label %logic_next52, label %logic_short53
ifend23:
  %ld92 = load double, ptr %a20
  store double %ld92, ptr %a5
  br label %ifend8
then27:
  store double 0.0, ptr %a26
  br label %ifend29
else28:
  %ld30 = load double, ptr %a2
  %cast31 = bitcast double %ld30 to i64
  %cast32 = bitcast double 0.0 to i64
  %cast33 = bitcast i64 %cast31 to double
  %cast34 = bitcast i64 %cast32 to double
  %cmp35 = fcmp oeq double %cast33, %cast34
  br i1 %cmp35, label %then37, label %else38
ifend29:
  %ld41 = load double, ptr %a26
  store double %ld41, ptr %a20
  br label %ifend23
then37:
  store double 1.0, ptr %a36
  br label %ifend39
else38:
  store double 0x7FF0000000000000, ptr %a36
  br label %ifend39
ifend39:
  %ld40 = load double, ptr %a36
  store double %ld40, ptr %a26
  br label %ifend29
logic_end43:
  %ld59 = load i1, ptr %a42
  br i1 %ld59, label %then61, label %else62
logic_next52:
  %ld54 = load double, ptr %a2
  %cmp55 = fcmp olt double %ld54, 0.0
  %bin56 = fsub double 0.0, %ld54
  %sel57 = select i1 %cmp55, double %bin56, double %ld54
  %cmp58 = fcmp olt double %sel57, 1000000000.0
  store i1 %cmp58, ptr %a42
  br label %logic_end43
logic_short53:
  store i1 false, ptr %a42
  br label %logic_end43
then61:
  %ld64 = load double, ptr %a2
  %ld65 = load double, ptr %a1
  %bin66 = fsub double 0.0, %ld65
  %call67 = call double @axm_log_f64(double %bin66)
  %bin68 = fmul double %ld64, %call67
  %call69 = call double @axm_exp_f64(double %bin68)
  store double %call69, ptr %a70
  %ld71 = load double, ptr %a2
  %call72 = call i64 @axm_f64_to_i64(double %ld71)
  store i64 %call72, ptr %a73
  %ld74 = load i64, ptr %a73
  %bin75 = srem i64 %ld74, 2
  %cmp76 = icmp slt i64 2, 0
  %bin77 = sub i64 0, 2
  %sel78 = select i1 %cmp76, i64 %bin77, i64 2
  %cmp79 = icmp slt i64 %bin75, 0
  %bin80 = add i64 %bin75, %sel78
  %sel81 = select i1 %cmp79, i64 %bin80, i64 %bin75
  %cmp82 = icmp eq i64 %sel81, 0
  br i1 %cmp82, label %then84, label %else85
else62:
  store double 0x7FF8000000000000, ptr %a60
  br label %ifend63
ifend63:
  %ld91 = load double, ptr %a60
  store double %ld91, ptr %a20
  br label %ifend23
then84:
  %ld87 = load double, ptr %a70
  store double %ld87, ptr %a83
  br label %ifend86
else85:
  %ld88 = load double, ptr %a70
  %bin89 = fsub double 0.0, %ld88
  store double %bin89, ptr %a83
  br label %ifend86
ifend86:
  %ld90 = load double, ptr %a83
  store double %ld90, ptr %a60
  br label %ifend63
}


define internal double @axm_fn_tensor_f64_bin_apply(i64 %p0, double %p1, double %p2) {
entry:
  %a4 = alloca double
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store double %p1, ptr %a2
  store double %p2, ptr %a3
  %ld6 = load i64, ptr %a1
  %cmp7 = icmp eq i64 %ld6, 0
  br i1 %cmp7, label %cond_then8, label %cond_next9
cond_end5:
  %ld66 = load double, ptr %a4
  ret double %ld66
cond_then8:
  %ld10 = load double, ptr %a2
  %ld11 = load double, ptr %a3
  %bin12 = fadd double %ld10, %ld11
  store double %bin12, ptr %a4
  br label %cond_end5
cond_next9:
  %ld13 = load i64, ptr %a1
  %cmp14 = icmp eq i64 %ld13, 1
  br i1 %cmp14, label %cond_then15, label %cond_next16
cond_then15:
  %ld17 = load double, ptr %a2
  %ld18 = load double, ptr %a3
  %bin19 = fsub double %ld17, %ld18
  store double %bin19, ptr %a4
  br label %cond_end5
cond_next16:
  %ld20 = load i64, ptr %a1
  %cmp21 = icmp eq i64 %ld20, 2
  br i1 %cmp21, label %cond_then22, label %cond_next23
cond_then22:
  %ld24 = load double, ptr %a2
  %ld25 = load double, ptr %a3
  %bin26 = fmul double %ld24, %ld25
  store double %bin26, ptr %a4
  br label %cond_end5
cond_next23:
  %ld27 = load i64, ptr %a1
  %cmp28 = icmp eq i64 %ld27, 3
  br i1 %cmp28, label %cond_then29, label %cond_next30
cond_then29:
  %ld31 = load double, ptr %a2
  %ld32 = load double, ptr %a3
  %bin33 = fdiv double %ld31, %ld32
  store double %bin33, ptr %a4
  br label %cond_end5
cond_next30:
  %ld34 = load i64, ptr %a1
  %cmp35 = icmp eq i64 %ld34, 4
  br i1 %cmp35, label %cond_then36, label %cond_next37
cond_then36:
  %ld38 = load double, ptr %a2
  %ld39 = load double, ptr %a3
  %cast40 = bitcast double %ld38 to i64
  %cast41 = bitcast double %ld39 to i64
  %call42 = call i32 @axm_cmp_f64_bits(i64 %cast40, i64 %cast41)
  %cmp43 = icmp eq i32 %call42, 2
  %sel44 = select i1 %cmp43, double %ld38, double %ld39
  store double %sel44, ptr %a4
  br label %cond_end5
cond_next37:
  %ld45 = load i64, ptr %a1
  %cmp46 = icmp eq i64 %ld45, 5
  br i1 %cmp46, label %cond_then47, label %cond_next48
cond_then47:
  %ld49 = load double, ptr %a2
  %ld50 = load double, ptr %a3
  %cast51 = bitcast double %ld49 to i64
  %cast52 = bitcast double %ld50 to i64
  %call53 = call i32 @axm_cmp_f64_bits(i64 %cast51, i64 %cast52)
  %cmp54 = icmp eq i32 %call53, 0
  %sel55 = select i1 %cmp54, double %ld49, double %ld50
  store double %sel55, ptr %a4
  br label %cond_end5
cond_next48:
  %ld56 = load i64, ptr %a1
  %cmp57 = icmp eq i64 %ld56, 6
  br i1 %cmp57, label %cond_then58, label %cond_next59
cond_then58:
  %ld60 = load double, ptr %a2
  %ld61 = load double, ptr %a3
  %call62 = call double @axm_fn_tensor_pow_real(double %ld60, double %ld61)
  store double %call62, ptr %a4
  br label %cond_end5
cond_next59:
  %ld63 = load double, ptr %a2
  %ld64 = load double, ptr %a3
  %bin65 = fadd double %ld63, %ld64
  store double %bin65, ptr %a4
  br label %cond_end5
}


define internal double @axm_fn_tensor_f64_un_apply(i64 %p0, double %p1) {
entry:
  %a102 = alloca double
  %a99 = alloca double
  %a93 = alloca double
  %a68 = alloca double
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store double %p1, ptr %a2
  %ld5 = load i64, ptr %a1
  %cmp6 = icmp eq i64 %ld5, 0
  br i1 %cmp6, label %cond_then7, label %cond_next8
cond_end4:
  %ld111 = load double, ptr %a3
  ret double %ld111
cond_then7:
  %ld9 = load double, ptr %a2
  %bin10 = fsub double 0.0, %ld9
  store double %bin10, ptr %a3
  br label %cond_end4
cond_next8:
  %ld11 = load i64, ptr %a1
  %cmp12 = icmp eq i64 %ld11, 1
  br i1 %cmp12, label %cond_then13, label %cond_next14
cond_then13:
  %ld15 = load double, ptr %a2
  %cmp16 = fcmp olt double %ld15, 0.0
  %bin17 = fsub double 0.0, %ld15
  %sel18 = select i1 %cmp16, double %bin17, double %ld15
  store double %sel18, ptr %a3
  br label %cond_end4
cond_next14:
  %ld19 = load i64, ptr %a1
  %cmp20 = icmp eq i64 %ld19, 2
  br i1 %cmp20, label %cond_then21, label %cond_next22
cond_then21:
  %ld23 = load double, ptr %a2
  %call24 = call double @llvm.sqrt.f64(double %ld23)
  store double %call24, ptr %a3
  br label %cond_end4
cond_next22:
  %ld25 = load i64, ptr %a1
  %cmp26 = icmp eq i64 %ld25, 3
  br i1 %cmp26, label %cond_then27, label %cond_next28
cond_then27:
  %ld29 = load double, ptr %a2
  %call30 = call double @axm_exp_f64(double %ld29)
  store double %call30, ptr %a3
  br label %cond_end4
cond_next28:
  %ld31 = load i64, ptr %a1
  %cmp32 = icmp eq i64 %ld31, 4
  br i1 %cmp32, label %cond_then33, label %cond_next34
cond_then33:
  %ld35 = load double, ptr %a2
  %call36 = call double @axm_log_f64(double %ld35)
  store double %call36, ptr %a3
  br label %cond_end4
cond_next34:
  %ld37 = load i64, ptr %a1
  %cmp38 = icmp eq i64 %ld37, 5
  br i1 %cmp38, label %cond_then39, label %cond_next40
cond_then39:
  %ld41 = load double, ptr %a2
  %call42 = call double @axm_sin_f64(double %ld41)
  store double %call42, ptr %a3
  br label %cond_end4
cond_next40:
  %ld43 = load i64, ptr %a1
  %cmp44 = icmp eq i64 %ld43, 6
  br i1 %cmp44, label %cond_then45, label %cond_next46
cond_then45:
  %ld47 = load double, ptr %a2
  %call48 = call double @axm_cos_f64(double %ld47)
  store double %call48, ptr %a3
  br label %cond_end4
cond_next46:
  %ld49 = load i64, ptr %a1
  %cmp50 = icmp eq i64 %ld49, 7
  br i1 %cmp50, label %cond_then51, label %cond_next52
cond_then51:
  %ld53 = load double, ptr %a2
  %ld54 = load double, ptr %a2
  %bin55 = fmul double %ld53, %ld54
  store double %bin55, ptr %a3
  br label %cond_end4
cond_next52:
  %ld56 = load i64, ptr %a1
  %cmp57 = icmp eq i64 %ld56, 8
  br i1 %cmp57, label %cond_then58, label %cond_next59
cond_then58:
  %ld60 = load double, ptr %a2
  %bin61 = fdiv double 1.0, %ld60
  store double %bin61, ptr %a3
  br label %cond_end4
cond_next59:
  %ld62 = load i64, ptr %a1
  %cmp63 = icmp eq i64 %ld62, 9
  br i1 %cmp63, label %cond_then64, label %cond_next65
cond_then64:
  %ld66 = load double, ptr %a2
  %cmp67 = fcmp ogt double %ld66, 0.0
  br i1 %cmp67, label %then69, label %else70
cond_next65:
  %ld74 = load i64, ptr %a1
  %cmp75 = icmp eq i64 %ld74, 10
  br i1 %cmp75, label %cond_then76, label %cond_next77
then69:
  %ld72 = load double, ptr %a2
  store double %ld72, ptr %a68
  br label %ifend71
else70:
  store double 0.0, ptr %a68
  br label %ifend71
ifend71:
  %ld73 = load double, ptr %a68
  store double %ld73, ptr %a3
  br label %cond_end4
cond_then76:
  %ld78 = load double, ptr %a2
  %bin79 = fsub double 0.0, %ld78
  %call80 = call double @axm_exp_f64(double %bin79)
  %bin81 = fadd double 1.0, %call80
  %bin82 = fdiv double 1.0, %bin81
  store double %bin82, ptr %a3
  br label %cond_end4
cond_next77:
  %ld83 = load i64, ptr %a1
  %cmp84 = icmp eq i64 %ld83, 11
  br i1 %cmp84, label %cond_then85, label %cond_next86
cond_then85:
  %ld87 = load double, ptr %a2
  %cmp88 = fcmp olt double %ld87, 0.0
  %bin89 = fsub double 0.0, %ld87
  %sel90 = select i1 %cmp88, double %bin89, double %ld87
  %bin91 = fmul double -2.0, %sel90
  %call92 = call double @axm_exp_f64(double %bin91)
  store double %call92, ptr %a93
  %ld94 = load double, ptr %a93
  %bin95 = fsub double 1.0, %ld94
  %ld96 = load double, ptr %a93
  %bin97 = fadd double 1.0, %ld96
  %bin98 = fdiv double %bin95, %bin97
  store double %bin98, ptr %a99
  %ld100 = load double, ptr %a2
  %cmp101 = fcmp olt double %ld100, 0.0
  br i1 %cmp101, label %then103, label %else104
cond_next86:
  %ld110 = load double, ptr %a2
  store double %ld110, ptr %a3
  br label %cond_end4
then103:
  %ld106 = load double, ptr %a99
  %bin107 = fsub double 0.0, %ld106
  store double %bin107, ptr %a102
  br label %ifend105
else104:
  %ld108 = load double, ptr %a99
  store double %ld108, ptr %a102
  br label %ifend105
ifend105:
  %ld109 = load double, ptr %a102
  store double %ld109, ptr %a3
  br label %cond_end4
}


define internal ptr @axm_fn_tensor_f64_binary(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a107 = alloca ptr
  %a91 = alloca i64
  %a85 = alloca i64
  %a71 = alloca ptr
  %a66 = alloca i64
  %a65 = alloca ptr
  %a49 = alloca ptr
  %a38 = alloca i1
  %a37 = alloca i64
  %a34 = alloca ptr
  %a31 = alloca ptr
  %a27 = alloca ptr
  %a23 = alloca ptr
  %a19 = alloca ptr
  %a15 = alloca ptr
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a1
  %call13 = call i64 @axm_tuple_get(ptr %ld12, i64 1)
  %cast14 = inttoptr i64 %call13 to ptr
  store ptr %cast14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_tuple_get(ptr %ld16, i64 1)
  %cast18 = inttoptr i64 %call17 to ptr
  store ptr %cast18, ptr %a19
  %ld20 = load ptr, ptr %a7
  %ld21 = load ptr, ptr %a11
  %call22 = call ptr @axm_fn_tensor_broadcast_shape(ptr %ld20, ptr %ld21)
  store ptr %call22, ptr %a23
  %ld24 = load ptr, ptr %a7
  %ld25 = load ptr, ptr %a23
  %call26 = call ptr @axm_fn_tensor_bcast_strides(ptr %ld24, ptr %ld25)
  store ptr %call26, ptr %a27
  %ld28 = load ptr, ptr %a11
  %ld29 = load ptr, ptr %a23
  %call30 = call ptr @axm_fn_tensor_bcast_strides(ptr %ld28, ptr %ld29)
  store ptr %call30, ptr %a31
  %ld32 = load ptr, ptr %a23
  %call33 = call ptr @axm_fn_tensor_shape_strides(ptr %ld32)
  store ptr %call33, ptr %a34
  %ld35 = load ptr, ptr %a23
  %call36 = call i64 @axm_fn_tensor_shape_size(ptr %ld35)
  store i64 %call36, ptr %a37
  %ld40 = load i64, ptr %a37
  %call41 = call i32 @axm_cmp_i64(i64 %ld40, i64 0)
  %cmp42 = icmp eq i32 %call41, 2
  br i1 %cmp42, label %logic_next43, label %logic_short44
logic_end39:
  %ld48 = load i1, ptr %a38
  br i1 %ld48, label %then50, label %else51
logic_next43:
  %ld45 = load ptr, ptr %a23
  %call46 = call i64 @axm_vec_len(ptr %ld45)
  %call47 = call i1 @axm_fn_tensor_cuda_binary_selected(i64 %call46)
  store i1 %call47, ptr %a38
  br label %logic_end39
logic_short44:
  store i1 false, ptr %a38
  br label %logic_end39
then50:
  %ld53 = load ptr, ptr %a23
  %ld54 = load i64, ptr %a3
  %ld55 = load ptr, ptr %a15
  %ld56 = load ptr, ptr %a19
  %ld57 = load ptr, ptr %a23
  %ld58 = load ptr, ptr %a27
  %ld59 = load ptr, ptr %a31
  %call60 = call ptr @axm_fn_cuda_f64_binary(i64 %ld54, ptr %ld55, ptr %ld56, ptr %ld57, ptr %ld58, ptr %ld59)
  %call61 = call ptr @axm_tuple_new(i64 2)
  %cast62 = ptrtoint ptr %ld53 to i64
  call void @axm_tuple_set(ptr %call61, i64 0, i64 %cast62)
  %cast63 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call61, i64 1, i64 %cast63)
  store ptr %call61, ptr %a49
  br label %ifend52
else51:
  %call64 = call ptr @axm_vec_new(i64 0)
  store ptr %call64, ptr %a65
  store i64 0, ptr %a66
  br label %loop_header67
ifend52:
  %ld110 = load ptr, ptr %a49
  ret ptr %ld110
loop_header67:
  %ld68 = load i64, ptr %a66
  %ld69 = load i64, ptr %a37
  %cmp70 = icmp eq i64 %ld68, %ld69
  br i1 %cmp70, label %then72, label %else73
then72:
  %ld75 = load ptr, ptr %a23
  %ld76 = load ptr, ptr %a65
  %call77 = call ptr @axm_tuple_new(i64 2)
  %cast78 = ptrtoint ptr %ld75 to i64
  call void @axm_tuple_set(ptr %call77, i64 0, i64 %cast78)
  %cast79 = ptrtoint ptr %ld76 to i64
  call void @axm_tuple_set(ptr %call77, i64 1, i64 %cast79)
  store ptr %call77, ptr %a71
  br label %ifend74
else73:
  %ld80 = load ptr, ptr %a27
  %ld81 = load ptr, ptr %a23
  %ld82 = load ptr, ptr %a34
  %ld83 = load i64, ptr %a66
  %call84 = call i64 @axm_fn_tensor_flat_offset(ptr %ld80, ptr %ld81, ptr %ld82, i64 %ld83)
  store i64 %call84, ptr %a85
  %ld86 = load ptr, ptr %a31
  %ld87 = load ptr, ptr %a23
  %ld88 = load ptr, ptr %a34
  %ld89 = load i64, ptr %a66
  %call90 = call i64 @axm_fn_tensor_flat_offset(ptr %ld86, ptr %ld87, ptr %ld88, i64 %ld89)
  store i64 %call90, ptr %a91
  %ld92 = load ptr, ptr %a65
  %ld93 = load i64, ptr %a3
  %ld94 = load ptr, ptr %a15
  %ld95 = load i64, ptr %a85
  %call96 = call i64 @axm_vec_at(ptr %ld94, i64 %ld95)
  %cast97 = bitcast i64 %call96 to double
  %ld98 = load ptr, ptr %a19
  %ld99 = load i64, ptr %a91
  %call100 = call i64 @axm_vec_at(ptr %ld98, i64 %ld99)
  %cast101 = bitcast i64 %call100 to double
  %call102 = call double @axm_fn_tensor_f64_bin_apply(i64 %ld93, double %cast97, double %cast101)
  %cast103 = bitcast double %call102 to i64
  call void @axm_vec_push(ptr %ld92, i64 %cast103)
  %ld104 = load i64, ptr %a66
  %bin105 = add i64 %ld104, 1
  store i64 %bin105, ptr %a66
  br label %loop_header67
ifend74:
  %ld106 = load ptr, ptr %a71
  store ptr %ld106, ptr %a107
  br label %loop_exit108
loop_exit108:
  %ld109 = load ptr, ptr %a107
  store ptr %ld109, ptr %a49
  br label %ifend52
}


define internal ptr @axm_fn_tensor_f64_unary(ptr %p0, i64 %p1) {
entry:
  %a65 = alloca ptr
  %a56 = alloca double
  %a40 = alloca ptr
  %a35 = alloca i64
  %a34 = alloca ptr
  %a19 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 1)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i32 @axm_cmp_i64(i64 %ld12, i64 0)
  %cmp14 = icmp eq i32 %call13, 2
  br i1 %cmp14, label %logic_next15, label %logic_short16
logic_end11:
  %ld18 = load i1, ptr %a10
  br i1 %ld18, label %then20, label %else21
logic_next15:
  %call17 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call17, ptr %a10
  br label %logic_end11
logic_short16:
  store i1 false, ptr %a10
  br label %logic_end11
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load i64, ptr %a2
  %ld28 = load ptr, ptr %a6
  %call29 = call ptr @axm_fn_cuda_f64_unary(i64 %ld27, ptr %ld28)
  %call30 = call ptr @axm_tuple_new(i64 2)
  %cast31 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call30, i64 0, i64 %cast31)
  %cast32 = ptrtoint ptr %call29 to i64
  call void @axm_tuple_set(ptr %call30, i64 1, i64 %cast32)
  store ptr %call30, ptr %a19
  br label %ifend22
else21:
  %call33 = call ptr @axm_vec_new(i64 0)
  store ptr %call33, ptr %a34
  store i64 0, ptr %a35
  br label %loop_header36
ifend22:
  %ld68 = load ptr, ptr %a19
  ret ptr %ld68
loop_header36:
  %ld37 = load i64, ptr %a35
  %ld38 = load i64, ptr %a9
  %cmp39 = icmp eq i64 %ld37, %ld38
  br i1 %cmp39, label %then41, label %else42
then41:
  %ld44 = load ptr, ptr %a1
  %call45 = call i64 @axm_tuple_get(ptr %ld44, i64 0)
  %cast46 = inttoptr i64 %call45 to ptr
  %call47 = call ptr @axm_fn_tensor_shape_copy(ptr %cast46)
  %ld48 = load ptr, ptr %a34
  %call49 = call ptr @axm_tuple_new(i64 2)
  %cast50 = ptrtoint ptr %call47 to i64
  call void @axm_tuple_set(ptr %call49, i64 0, i64 %cast50)
  %cast51 = ptrtoint ptr %ld48 to i64
  call void @axm_tuple_set(ptr %call49, i64 1, i64 %cast51)
  store ptr %call49, ptr %a40
  br label %ifend43
else42:
  %ld52 = load ptr, ptr %a6
  %ld53 = load i64, ptr %a35
  %call54 = call i64 @axm_vec_at(ptr %ld52, i64 %ld53)
  %cast55 = bitcast i64 %call54 to double
  store double %cast55, ptr %a56
  %ld57 = load ptr, ptr %a34
  %ld58 = load i64, ptr %a2
  %ld59 = load double, ptr %a56
  %call60 = call double @axm_fn_tensor_f64_un_apply(i64 %ld58, double %ld59)
  %cast61 = bitcast double %call60 to i64
  call void @axm_vec_push(ptr %ld57, i64 %cast61)
  %ld62 = load i64, ptr %a35
  %bin63 = add i64 %ld62, 1
  store i64 %bin63, ptr %a35
  br label %loop_header36
ifend43:
  %ld64 = load ptr, ptr %a40
  store ptr %ld64, ptr %a65
  br label %loop_exit66
loop_exit66:
  %ld67 = load ptr, ptr %a65
  store ptr %ld67, ptr %a19
  br label %ifend22
}


define internal ptr @axm_fn_tensor_f64_new(ptr %p0, ptr %p1) {
entry:
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_fn_tensor_shape_size(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %cmp9 = icmp eq i64 %ld6, %call8
  %bin10 = xor i1 %cmp9, true
  br i1 %bin10, label %when_then11, label %when_end12
when_then11:
  %ld13 = load ptr, ptr %a2
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %ld15 = load i64, ptr %a5
  %call16 = call ptr @axm_vec_new(i64 0)
  %call17 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call17, i64 %call14)
  %call18 = call ptr @axm_sb_finish(ptr %call17)
  %cast19 = ptrtoint ptr %call18 to i64
  call void @axm_vec_push(ptr %call16, i64 %cast19)
  %call20 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call20, i64 %ld15)
  %call21 = call ptr @axm_sb_finish(ptr %call20)
  %cast22 = ptrtoint ptr %call21 to i64
  call void @axm_vec_push(ptr %call16, i64 %cast22)
  %call23 = call ptr @axm_fmt(ptr @axm_str_106, ptr %call16)
  call void @axm_trap(ptr %call23)
  unreachable
when_end12:
  %ld24 = load ptr, ptr %a1
  %call25 = call ptr @axm_fn_tensor_shape_copy(ptr %ld24)
  %ld26 = load ptr, ptr %a2
  %ld27 = load ptr, ptr %a2
  %call28 = call i64 @axm_vec_len(ptr %ld27)
  %call29 = call ptr @axm_vec_slice(ptr %ld26, i64 0, i64 %call28)
  %call30 = call ptr @axm_tuple_new(i64 2)
  %cast31 = ptrtoint ptr %call25 to i64
  call void @axm_tuple_set(ptr %call30, i64 0, i64 %cast31)
  %cast32 = ptrtoint ptr %call29 to i64
  call void @axm_tuple_set(ptr %call30, i64 1, i64 %cast32)
  ret ptr %call30
}


define internal ptr @axm_fn_tensor_f64_zeros(ptr %p0) {
entry:
  %a8 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast double 0.0 to i64
  %call7 = call ptr @axm_vec_fill(i64 %ld5, i64 %cast6)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a1
  %call10 = call ptr @axm_fn_tensor_shape_copy(ptr %ld9)
  %ld11 = load ptr, ptr %a8
  %call12 = call ptr @axm_tuple_new(i64 2)
  %cast13 = ptrtoint ptr %call10 to i64
  call void @axm_tuple_set(ptr %call12, i64 0, i64 %cast13)
  %cast14 = ptrtoint ptr %ld11 to i64
  call void @axm_tuple_set(ptr %call12, i64 1, i64 %cast14)
  ret ptr %call12
}


define internal ptr @axm_fn_tensor_f64_ones(ptr %p0) {
entry:
  %a8 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast double 1.0 to i64
  %call7 = call ptr @axm_vec_fill(i64 %ld5, i64 %cast6)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a1
  %call10 = call ptr @axm_fn_tensor_shape_copy(ptr %ld9)
  %ld11 = load ptr, ptr %a8
  %call12 = call ptr @axm_tuple_new(i64 2)
  %cast13 = ptrtoint ptr %call10 to i64
  call void @axm_tuple_set(ptr %call12, i64 0, i64 %cast13)
  %cast14 = ptrtoint ptr %ld11 to i64
  call void @axm_tuple_set(ptr %call12, i64 1, i64 %cast14)
  ret ptr %call12
}


define internal ptr @axm_fn_tensor_f64_full(ptr %p0, double %p1) {
entry:
  %a10 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca double
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store double %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_fn_tensor_shape_size(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %ld7 = load double, ptr %a2
  %cast8 = bitcast double %ld7 to i64
  %call9 = call ptr @axm_vec_fill(i64 %ld6, i64 %cast8)
  store ptr %call9, ptr %a10
  %ld11 = load ptr, ptr %a1
  %call12 = call ptr @axm_fn_tensor_shape_copy(ptr %ld11)
  %ld13 = load ptr, ptr %a10
  %call14 = call ptr @axm_tuple_new(i64 2)
  %cast15 = ptrtoint ptr %call12 to i64
  call void @axm_tuple_set(ptr %call14, i64 0, i64 %cast15)
  %cast16 = ptrtoint ptr %ld13 to i64
  call void @axm_tuple_set(ptr %call14, i64 1, i64 %cast16)
  ret ptr %call14
}


define internal ptr @axm_fn_tensor_f64_scalar(double %p0) {
entry:
  %a5 = alloca ptr
  %a3 = alloca ptr
  %a1 = alloca double
  store double %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  store ptr %call2, ptr %a3
  %call4 = call ptr @axm_vec_new(i64 0)
  store ptr %call4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %ld7 = load double, ptr %a1
  %cast8 = bitcast double %ld7 to i64
  call void @axm_vec_push(ptr %ld6, i64 %cast8)
  %ld9 = load ptr, ptr %a3
  %ld10 = load ptr, ptr %a5
  %call11 = call ptr @axm_tuple_new(i64 2)
  %cast12 = ptrtoint ptr %ld9 to i64
  call void @axm_tuple_set(ptr %call11, i64 0, i64 %cast12)
  %cast13 = ptrtoint ptr %ld10 to i64
  call void @axm_tuple_set(ptr %call11, i64 1, i64 %cast13)
  ret ptr %call11
}


define internal ptr @axm_fn_tensor_f64_vector(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  call void @axm_vec_push(ptr %call2, i64 %call4)
  %ld5 = load ptr, ptr %a1
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call ptr @axm_vec_slice(ptr %ld5, i64 0, i64 %call7)
  %call9 = call ptr @axm_tuple_new(i64 2)
  %cast10 = ptrtoint ptr %call2 to i64
  call void @axm_tuple_set(ptr %call9, i64 0, i64 %cast10)
  %cast11 = ptrtoint ptr %call8 to i64
  call void @axm_tuple_set(ptr %call9, i64 1, i64 %cast11)
  ret ptr %call9
}


define internal ptr @axm_fn_tensor_f64_eye(i64 %p0) {
entry:
  %a25 = alloca i64
  %a17 = alloca i64
  %a15 = alloca ptr
  %a12 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i32 @axm_cmp_i64(i64 %ld2, i64 0)
  %cmp4 = icmp eq i32 %call3, 0
  br i1 %cmp4, label %when_then5, label %when_end6
when_then5:
  call void @axm_trap(ptr @axm_str_107)
  unreachable
when_end6:
  %ld7 = load i64, ptr %a1
  %ld8 = load i64, ptr %a1
  %bin9 = mul i64 %ld7, %ld8
  %cast10 = bitcast double 0.0 to i64
  %call11 = call ptr @axm_vec_fill(i64 %bin9, i64 %cast10)
  store ptr %call11, ptr %a12
  %ld13 = load i64, ptr %a1
  %call14 = call ptr @axm_range(i64 0, i64 %ld13, i64 1)
  store ptr %call14, ptr %a15
  %call16 = call i64 @axm_vec_len(ptr %call14)
  store i64 0, ptr %a17
  br label %iter_hdr18
iter_hdr18:
  %ld21 = load i64, ptr %a17
  %cmp22 = icmp slt i64 %ld21, %call16
  br i1 %cmp22, label %iter_body19, label %iter_exit20
iter_body19:
  %ld23 = load ptr, ptr %a15
  %call24 = call i64 @axm_vec_at(ptr %ld23, i64 %ld21)
  store i64 %call24, ptr %a25
  %ld26 = load ptr, ptr %a12
  %ld27 = load i64, ptr %a25
  %ld28 = load i64, ptr %a1
  %bin29 = mul i64 %ld27, %ld28
  %ld30 = load i64, ptr %a25
  %bin31 = add i64 %bin29, %ld30
  %cast32 = bitcast double 1.0 to i64
  call void @axm_vec_set(ptr %ld26, i64 %bin31, i64 %cast32)
  %ld33 = load i64, ptr %a17
  %bin34 = add i64 %ld33, 1
  store i64 %bin34, ptr %a17
  br label %iter_hdr18
iter_exit20:
  %call35 = call ptr @axm_vec_new(i64 0)
  %ld36 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call35, i64 %ld36)
  %ld37 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call35, i64 %ld37)
  %ld38 = load ptr, ptr %a12
  %call39 = call ptr @axm_tuple_new(i64 2)
  %cast40 = ptrtoint ptr %call35 to i64
  call void @axm_tuple_set(ptr %call39, i64 0, i64 %cast40)
  %cast41 = ptrtoint ptr %ld38 to i64
  call void @axm_tuple_set(ptr %call39, i64 1, i64 %cast41)
  ret ptr %call39
}


define internal ptr @axm_fn_tensor_f64_arange(double %p0, double %p1, double %p2) {
entry:
  %a66 = alloca ptr
  %a52 = alloca double
  %a45 = alloca ptr
  %a43 = alloca i1
  %a32 = alloca i1
  %a20 = alloca i1
  %a18 = alloca i1
  %a16 = alloca i64
  %a15 = alloca double
  %a13 = alloca ptr
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  store double %p1, ptr %a2
  store double %p2, ptr %a3
  %ld4 = load double, ptr %a3
  %cast5 = bitcast double %ld4 to i64
  %cast6 = bitcast double 0.0 to i64
  %cast7 = bitcast i64 %cast5 to double
  %cast8 = bitcast i64 %cast6 to double
  %cmp9 = fcmp oeq double %cast7, %cast8
  br i1 %cmp9, label %when_then10, label %when_end11
when_then10:
  call void @axm_trap(ptr @axm_str_108)
  unreachable
when_end11:
  %call12 = call ptr @axm_vec_new(i64 0)
  store ptr %call12, ptr %a13
  %ld14 = load double, ptr %a1
  store double %ld14, ptr %a15
  store i64 0, ptr %a16
  br label %loop_header17
loop_header17:
  %ld22 = load double, ptr %a3
  %cmp23 = fcmp ogt double %ld22, 0.0
  br i1 %cmp23, label %logic_next24, label %logic_short25
logic_end19:
  %ld42 = load i1, ptr %a18
  store i1 %ld42, ptr %a43
  %ld44 = load i1, ptr %a43
  br i1 %ld44, label %then46, label %else47
logic_end21:
  %ld29 = load i1, ptr %a20
  br i1 %ld29, label %logic_short31, label %logic_next30
logic_next24:
  %ld26 = load double, ptr %a15
  %ld27 = load double, ptr %a2
  %cmp28 = fcmp olt double %ld26, %ld27
  store i1 %cmp28, ptr %a20
  br label %logic_end21
logic_short25:
  store i1 false, ptr %a20
  br label %logic_end21
logic_next30:
  %ld34 = load double, ptr %a3
  %cmp35 = fcmp olt double %ld34, 0.0
  br i1 %cmp35, label %logic_next36, label %logic_short37
logic_short31:
  store i1 true, ptr %a18
  br label %logic_end19
logic_end33:
  %ld41 = load i1, ptr %a32
  store i1 %ld41, ptr %a18
  br label %logic_end19
logic_next36:
  %ld38 = load double, ptr %a15
  %ld39 = load double, ptr %a2
  %cmp40 = fcmp ogt double %ld38, %ld39
  store i1 %cmp40, ptr %a32
  br label %logic_end33
logic_short37:
  store i1 false, ptr %a32
  br label %logic_end33
then46:
  %ld49 = load double, ptr %a15
  %ld50 = load double, ptr %a3
  %bin51 = fadd double %ld49, %ld50
  store double %bin51, ptr %a52
  %ld53 = load ptr, ptr %a13
  %ld54 = load double, ptr %a15
  %cast55 = bitcast double %ld54 to i64
  call void @axm_vec_push(ptr %ld53, i64 %cast55)
  %ld56 = load double, ptr %a52
  %ld57 = load i64, ptr %a16
  %bin58 = add i64 %ld57, 1
  store double %ld56, ptr %a15
  store i64 %bin58, ptr %a16
  br label %loop_header17
else47:
  %call59 = call ptr @axm_vec_new(i64 0)
  %ld60 = load i64, ptr %a16
  call void @axm_vec_push(ptr %call59, i64 %ld60)
  %ld61 = load ptr, ptr %a13
  %call62 = call ptr @axm_tuple_new(i64 2)
  %cast63 = ptrtoint ptr %call59 to i64
  call void @axm_tuple_set(ptr %call62, i64 0, i64 %cast63)
  %cast64 = ptrtoint ptr %ld61 to i64
  call void @axm_tuple_set(ptr %call62, i64 1, i64 %cast64)
  store ptr %call62, ptr %a45
  br label %ifend48
ifend48:
  %ld65 = load ptr, ptr %a45
  store ptr %ld65, ptr %a66
  br label %loop_exit67
loop_exit67:
  %ld68 = load ptr, ptr %a66
  ret ptr %ld68
}


define internal ptr @axm_fn_tensor_f64_from_rows(ptr %p0) {
entry:
  %a54 = alloca i64
  %a46 = alloca i64
  %a44 = alloca ptr
  %a34 = alloca ptr
  %a29 = alloca i64
  %a21 = alloca i64
  %a19 = alloca ptr
  %a16 = alloca ptr
  %a14 = alloca i64
  %a9 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %cmp4 = icmp eq i64 %call3, 0
  br i1 %cmp4, label %when_then5, label %when_end6
when_then5:
  call void @axm_trap(ptr @axm_str_109)
  unreachable
when_end6:
  %ld7 = load ptr, ptr %a1
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a1
  %call11 = call i64 @axm_vec_at(ptr %ld10, i64 0)
  %cast12 = inttoptr i64 %call11 to ptr
  %call13 = call i64 @axm_vec_len(ptr %cast12)
  store i64 %call13, ptr %a14
  %call15 = call ptr @axm_vec_new(i64 0)
  store ptr %call15, ptr %a16
  %ld17 = load i64, ptr %a9
  %call18 = call ptr @axm_range(i64 0, i64 %ld17, i64 1)
  store ptr %call18, ptr %a19
  %call20 = call i64 @axm_vec_len(ptr %call18)
  store i64 0, ptr %a21
  br label %iter_hdr22
iter_hdr22:
  %ld25 = load i64, ptr %a21
  %cmp26 = icmp slt i64 %ld25, %call20
  br i1 %cmp26, label %iter_body23, label %iter_exit24
iter_body23:
  %ld27 = load ptr, ptr %a19
  %call28 = call i64 @axm_vec_at(ptr %ld27, i64 %ld25)
  store i64 %call28, ptr %a29
  %ld30 = load ptr, ptr %a1
  %ld31 = load i64, ptr %a29
  %call32 = call i64 @axm_vec_at(ptr %ld30, i64 %ld31)
  %cast33 = inttoptr i64 %call32 to ptr
  store ptr %cast33, ptr %a34
  %ld35 = load ptr, ptr %a34
  %call36 = call i64 @axm_vec_len(ptr %ld35)
  %ld37 = load i64, ptr %a14
  %cmp38 = icmp eq i64 %call36, %ld37
  %bin39 = xor i1 %cmp38, true
  br i1 %bin39, label %when_then40, label %when_end41
iter_exit24:
  %call65 = call ptr @axm_vec_new(i64 0)
  %ld66 = load i64, ptr %a9
  call void @axm_vec_push(ptr %call65, i64 %ld66)
  %ld67 = load i64, ptr %a14
  call void @axm_vec_push(ptr %call65, i64 %ld67)
  %ld68 = load ptr, ptr %a16
  %call69 = call ptr @axm_tuple_new(i64 2)
  %cast70 = ptrtoint ptr %call65 to i64
  call void @axm_tuple_set(ptr %call69, i64 0, i64 %cast70)
  %cast71 = ptrtoint ptr %ld68 to i64
  call void @axm_tuple_set(ptr %call69, i64 1, i64 %cast71)
  ret ptr %call69
when_then40:
  call void @axm_trap(ptr @axm_str_110)
  unreachable
when_end41:
  %ld42 = load i64, ptr %a14
  %call43 = call ptr @axm_range(i64 0, i64 %ld42, i64 1)
  store ptr %call43, ptr %a44
  %call45 = call i64 @axm_vec_len(ptr %call43)
  store i64 0, ptr %a46
  br label %iter_hdr47
iter_hdr47:
  %ld50 = load i64, ptr %a46
  %cmp51 = icmp slt i64 %ld50, %call45
  br i1 %cmp51, label %iter_body48, label %iter_exit49
iter_body48:
  %ld52 = load ptr, ptr %a44
  %call53 = call i64 @axm_vec_at(ptr %ld52, i64 %ld50)
  store i64 %call53, ptr %a54
  %ld55 = load ptr, ptr %a16
  %ld56 = load ptr, ptr %a34
  %ld57 = load i64, ptr %a54
  %call58 = call i64 @axm_vec_at(ptr %ld56, i64 %ld57)
  %cast59 = bitcast i64 %call58 to double
  %cast60 = bitcast double %cast59 to i64
  call void @axm_vec_push(ptr %ld55, i64 %cast60)
  %ld61 = load i64, ptr %a46
  %bin62 = add i64 %ld61, 1
  store i64 %bin62, ptr %a46
  br label %iter_hdr47
iter_exit49:
  %ld63 = load i64, ptr %a21
  %bin64 = add i64 %ld63, 1
  store i64 %bin64, ptr %a21
  br label %iter_hdr22
}


define internal ptr @axm_fn_tensor_f64_shape(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call ptr @axm_fn_tensor_shape_copy(ptr %cast4)
  ret ptr %call5
}


define internal i64 @axm_fn_tensor_f64_ndim(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  ret i64 %call5
}


define internal i64 @axm_fn_tensor_f64_size(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  ret i64 %call5
}


define internal ptr @axm_fn_tensor_f64_dtype(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  ret ptr @axm_str_111
}


define internal ptr @axm_fn_tensor_f64_to_vec(ptr %p0) {
entry:
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %ld7 = load ptr, ptr %a5
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %call9 = call ptr @axm_vec_slice(ptr %ld6, i64 0, i64 %call8)
  ret ptr %call9
}


define internal double @axm_fn_tensor_f64_item(ptr %p0) {
entry:
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %cmp8 = icmp eq i64 %call7, 1
  %bin9 = xor i1 %cmp8, true
  br i1 %bin9, label %when_then10, label %when_end11
when_then10:
  call void @axm_trap(ptr @axm_str_112)
  unreachable
when_end11:
  %ld12 = load ptr, ptr %a5
  %call13 = call i64 @axm_vec_at(ptr %ld12, i64 0)
  %cast14 = bitcast i64 %call13 to double
  ret double %cast14
}


define internal ptr @axm_fn_tensor_f64_matmul(ptr %p0, ptr %p1) {
entry:
  %a140 = alloca double
  %a137 = alloca double
  %a110 = alloca double
  %a105 = alloca double
  %a104 = alloca i64
  %a103 = alloca i64
  %a95 = alloca i64
  %a93 = alloca ptr
  %a90 = alloca i64
  %a82 = alloca i64
  %a80 = alloca ptr
  %a77 = alloca ptr
  %a60 = alloca ptr
  %a58 = alloca ptr
  %a54 = alloca ptr
  %a34 = alloca i64
  %a31 = alloca i64
  %a28 = alloca i64
  %a25 = alloca i64
  %a10 = alloca ptr
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_tuple_get(ptr %ld7, i64 0)
  %cast9 = inttoptr i64 %call8 to ptr
  store ptr %cast9, ptr %a10
  %ld11 = load ptr, ptr %a6
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %cmp13 = icmp eq i64 %call12, 2
  %bin14 = xor i1 %cmp13, true
  br i1 %bin14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap(ptr @axm_str_113)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a10
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %cmp19 = icmp eq i64 %call18, 2
  %bin20 = xor i1 %cmp19, true
  br i1 %bin20, label %when_then21, label %when_end22
when_then21:
  call void @axm_trap(ptr @axm_str_114)
  unreachable
when_end22:
  %ld23 = load ptr, ptr %a6
  %call24 = call i64 @axm_vec_at(ptr %ld23, i64 0)
  store i64 %call24, ptr %a25
  %ld26 = load ptr, ptr %a6
  %call27 = call i64 @axm_vec_at(ptr %ld26, i64 1)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a10
  %call30 = call i64 @axm_vec_at(ptr %ld29, i64 0)
  store i64 %call30, ptr %a31
  %ld32 = load ptr, ptr %a10
  %call33 = call i64 @axm_vec_at(ptr %ld32, i64 1)
  store i64 %call33, ptr %a34
  %ld35 = load i64, ptr %a28
  %ld36 = load i64, ptr %a31
  %cmp37 = icmp eq i64 %ld35, %ld36
  %bin38 = xor i1 %cmp37, true
  br i1 %bin38, label %when_then39, label %when_end40
when_then39:
  %ld41 = load i64, ptr %a28
  %ld42 = load i64, ptr %a31
  %call43 = call ptr @axm_vec_new(i64 0)
  %call44 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call44, i64 %ld41)
  %call45 = call ptr @axm_sb_finish(ptr %call44)
  %cast46 = ptrtoint ptr %call45 to i64
  call void @axm_vec_push(ptr %call43, i64 %cast46)
  %call47 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call47, i64 %ld42)
  %call48 = call ptr @axm_sb_finish(ptr %call47)
  %cast49 = ptrtoint ptr %call48 to i64
  call void @axm_vec_push(ptr %call43, i64 %cast49)
  %call50 = call ptr @axm_fmt(ptr @axm_str_115, ptr %call43)
  call void @axm_trap(ptr %call50)
  unreachable
when_end40:
  %ld51 = load ptr, ptr %a1
  %call52 = call i64 @axm_tuple_get(ptr %ld51, i64 1)
  %cast53 = inttoptr i64 %call52 to ptr
  store ptr %cast53, ptr %a54
  %ld55 = load ptr, ptr %a2
  %call56 = call i64 @axm_tuple_get(ptr %ld55, i64 1)
  %cast57 = inttoptr i64 %call56 to ptr
  store ptr %cast57, ptr %a58
  %call59 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call59, label %then61, label %else62
then61:
  %call64 = call ptr @axm_vec_new(i64 0)
  %ld65 = load i64, ptr %a25
  call void @axm_vec_push(ptr %call64, i64 %ld65)
  %ld66 = load i64, ptr %a34
  call void @axm_vec_push(ptr %call64, i64 %ld66)
  %ld67 = load ptr, ptr %a54
  %ld68 = load ptr, ptr %a58
  %ld69 = load i64, ptr %a25
  %ld70 = load i64, ptr %a34
  %ld71 = load i64, ptr %a28
  %call72 = call ptr @axm_fn_cuda_f64_matmul(ptr %ld67, ptr %ld68, i64 %ld69, i64 %ld70, i64 %ld71)
  %call73 = call ptr @axm_tuple_new(i64 2)
  %cast74 = ptrtoint ptr %call64 to i64
  call void @axm_tuple_set(ptr %call73, i64 0, i64 %cast74)
  %cast75 = ptrtoint ptr %call72 to i64
  call void @axm_tuple_set(ptr %call73, i64 1, i64 %cast75)
  store ptr %call73, ptr %a60
  br label %ifend63
else62:
  %call76 = call ptr @axm_vec_new(i64 0)
  store ptr %call76, ptr %a77
  %ld78 = load i64, ptr %a25
  %call79 = call ptr @axm_range(i64 0, i64 %ld78, i64 1)
  store ptr %call79, ptr %a80
  %call81 = call i64 @axm_vec_len(ptr %call79)
  store i64 0, ptr %a82
  br label %iter_hdr83
ifend63:
  %ld155 = load ptr, ptr %a60
  ret ptr %ld155
iter_hdr83:
  %ld86 = load i64, ptr %a82
  %cmp87 = icmp slt i64 %ld86, %call81
  br i1 %cmp87, label %iter_body84, label %iter_exit85
iter_body84:
  %ld88 = load ptr, ptr %a80
  %call89 = call i64 @axm_vec_at(ptr %ld88, i64 %ld86)
  store i64 %call89, ptr %a90
  %ld91 = load i64, ptr %a34
  %call92 = call ptr @axm_range(i64 0, i64 %ld91, i64 1)
  store ptr %call92, ptr %a93
  %call94 = call i64 @axm_vec_len(ptr %call92)
  store i64 0, ptr %a95
  br label %iter_hdr96
iter_exit85:
  %call148 = call ptr @axm_vec_new(i64 0)
  %ld149 = load i64, ptr %a25
  call void @axm_vec_push(ptr %call148, i64 %ld149)
  %ld150 = load i64, ptr %a34
  call void @axm_vec_push(ptr %call148, i64 %ld150)
  %ld151 = load ptr, ptr %a77
  %call152 = call ptr @axm_tuple_new(i64 2)
  %cast153 = ptrtoint ptr %call148 to i64
  call void @axm_tuple_set(ptr %call152, i64 0, i64 %cast153)
  %cast154 = ptrtoint ptr %ld151 to i64
  call void @axm_tuple_set(ptr %call152, i64 1, i64 %cast154)
  store ptr %call152, ptr %a60
  br label %ifend63
iter_hdr96:
  %ld99 = load i64, ptr %a95
  %cmp100 = icmp slt i64 %ld99, %call94
  br i1 %cmp100, label %iter_body97, label %iter_exit98
iter_body97:
  %ld101 = load ptr, ptr %a93
  %call102 = call i64 @axm_vec_at(ptr %ld101, i64 %ld99)
  store i64 %call102, ptr %a103
  store i64 0, ptr %a104
  store double 0.0, ptr %a105
  br label %loop_header106
iter_exit98:
  %ld146 = load i64, ptr %a82
  %bin147 = add i64 %ld146, 1
  store i64 %bin147, ptr %a82
  br label %iter_hdr83
loop_header106:
  %ld107 = load i64, ptr %a104
  %ld108 = load i64, ptr %a28
  %cmp109 = icmp eq i64 %ld107, %ld108
  br i1 %cmp109, label %then111, label %else112
then111:
  %ld114 = load double, ptr %a105
  store double %ld114, ptr %a110
  br label %ifend113
else112:
  %ld115 = load i64, ptr %a104
  %bin116 = add i64 %ld115, 1
  %ld117 = load double, ptr %a105
  %ld118 = load ptr, ptr %a54
  %ld119 = load i64, ptr %a90
  %ld120 = load i64, ptr %a28
  %bin121 = mul i64 %ld119, %ld120
  %ld122 = load i64, ptr %a104
  %bin123 = add i64 %bin121, %ld122
  %call124 = call i64 @axm_vec_at(ptr %ld118, i64 %bin123)
  %cast125 = bitcast i64 %call124 to double
  %ld126 = load ptr, ptr %a58
  %ld127 = load i64, ptr %a104
  %ld128 = load i64, ptr %a34
  %bin129 = mul i64 %ld127, %ld128
  %ld130 = load i64, ptr %a103
  %bin131 = add i64 %bin129, %ld130
  %call132 = call i64 @axm_vec_at(ptr %ld126, i64 %bin131)
  %cast133 = bitcast i64 %call132 to double
  %bin134 = fmul double %cast125, %cast133
  %bin135 = fadd double %ld117, %bin134
  store i64 %bin116, ptr %a104
  store double %bin135, ptr %a105
  br label %loop_header106
ifend113:
  %ld136 = load double, ptr %a110
  store double %ld136, ptr %a137
  br label %loop_exit138
loop_exit138:
  %ld139 = load double, ptr %a137
  store double %ld139, ptr %a140
  %ld141 = load ptr, ptr %a77
  %ld142 = load double, ptr %a140
  %cast143 = bitcast double %ld142 to i64
  call void @axm_vec_push(ptr %ld141, i64 %cast143)
  %ld144 = load i64, ptr %a95
  %bin145 = add i64 %ld144, 1
  store i64 %bin145, ptr %a95
  br label %iter_hdr96
}


define internal ptr @axm_fn_tensor_f64_dot(ptr %p0, ptr %p1) {
entry:
  %a103 = alloca double
  %a100 = alloca double
  %a81 = alloca double
  %a76 = alloca double
  %a75 = alloca i64
  %a65 = alloca ptr
  %a56 = alloca i1
  %a55 = alloca ptr
  %a51 = alloca ptr
  %a31 = alloca i64
  %a28 = alloca i64
  %a11 = alloca i1
  %a10 = alloca ptr
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_tuple_get(ptr %ld7, i64 0)
  %cast9 = inttoptr i64 %call8 to ptr
  store ptr %cast9, ptr %a10
  %ld13 = load ptr, ptr %a6
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %cmp15 = icmp eq i64 %call14, 1
  %bin16 = xor i1 %cmp15, true
  br i1 %bin16, label %logic_short18, label %logic_next17
logic_end12:
  %ld23 = load i1, ptr %a11
  br i1 %ld23, label %when_then24, label %when_end25
logic_next17:
  %ld19 = load ptr, ptr %a10
  %call20 = call i64 @axm_vec_len(ptr %ld19)
  %cmp21 = icmp eq i64 %call20, 1
  %bin22 = xor i1 %cmp21, true
  store i1 %bin22, ptr %a11
  br label %logic_end12
logic_short18:
  store i1 true, ptr %a11
  br label %logic_end12
when_then24:
  call void @axm_trap(ptr @axm_str_116)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a6
  %call27 = call i64 @axm_vec_at(ptr %ld26, i64 0)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a10
  %call30 = call i64 @axm_vec_at(ptr %ld29, i64 0)
  store i64 %call30, ptr %a31
  %ld32 = load i64, ptr %a28
  %ld33 = load i64, ptr %a31
  %cmp34 = icmp eq i64 %ld32, %ld33
  %bin35 = xor i1 %cmp34, true
  br i1 %bin35, label %when_then36, label %when_end37
when_then36:
  %ld38 = load i64, ptr %a28
  %ld39 = load i64, ptr %a31
  %call40 = call ptr @axm_vec_new(i64 0)
  %call41 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call41, i64 %ld38)
  %call42 = call ptr @axm_sb_finish(ptr %call41)
  %cast43 = ptrtoint ptr %call42 to i64
  call void @axm_vec_push(ptr %call40, i64 %cast43)
  %call44 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call44, i64 %ld39)
  %call45 = call ptr @axm_sb_finish(ptr %call44)
  %cast46 = ptrtoint ptr %call45 to i64
  call void @axm_vec_push(ptr %call40, i64 %cast46)
  %call47 = call ptr @axm_fmt(ptr @axm_str_117, ptr %call40)
  call void @axm_trap(ptr %call47)
  unreachable
when_end37:
  %ld48 = load ptr, ptr %a1
  %call49 = call i64 @axm_tuple_get(ptr %ld48, i64 1)
  %cast50 = inttoptr i64 %call49 to ptr
  store ptr %cast50, ptr %a51
  %ld52 = load ptr, ptr %a2
  %call53 = call i64 @axm_tuple_get(ptr %ld52, i64 1)
  %cast54 = inttoptr i64 %call53 to ptr
  store ptr %cast54, ptr %a55
  %ld58 = load i64, ptr %a28
  %call59 = call i32 @axm_cmp_i64(i64 %ld58, i64 0)
  %cmp60 = icmp eq i32 %call59, 2
  br i1 %cmp60, label %logic_next61, label %logic_short62
logic_end57:
  %ld64 = load i1, ptr %a56
  br i1 %ld64, label %then66, label %else67
logic_next61:
  %call63 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call63, ptr %a56
  br label %logic_end57
logic_short62:
  store i1 false, ptr %a56
  br label %logic_end57
then66:
  %ld69 = load ptr, ptr %a51
  %ld70 = load ptr, ptr %a55
  %call71 = call ptr @axm_fn_cuda_f64_dot(ptr %ld69, ptr %ld70)
  %call72 = call i64 @axm_vec_at(ptr %call71, i64 0)
  %cast73 = bitcast i64 %call72 to double
  %call74 = call ptr @axm_fn_tensor_f64_scalar(double %cast73)
  store ptr %call74, ptr %a65
  br label %ifend68
else67:
  store i64 0, ptr %a75
  store double 0.0, ptr %a76
  br label %loop_header77
ifend68:
  %ld106 = load ptr, ptr %a65
  ret ptr %ld106
loop_header77:
  %ld78 = load i64, ptr %a75
  %ld79 = load i64, ptr %a28
  %cmp80 = icmp eq i64 %ld78, %ld79
  br i1 %cmp80, label %then82, label %else83
then82:
  %ld85 = load double, ptr %a76
  store double %ld85, ptr %a81
  br label %ifend84
else83:
  %ld86 = load i64, ptr %a75
  %bin87 = add i64 %ld86, 1
  %ld88 = load double, ptr %a76
  %ld89 = load ptr, ptr %a51
  %ld90 = load i64, ptr %a75
  %call91 = call i64 @axm_vec_at(ptr %ld89, i64 %ld90)
  %cast92 = bitcast i64 %call91 to double
  %ld93 = load ptr, ptr %a55
  %ld94 = load i64, ptr %a75
  %call95 = call i64 @axm_vec_at(ptr %ld93, i64 %ld94)
  %cast96 = bitcast i64 %call95 to double
  %bin97 = fmul double %cast92, %cast96
  %bin98 = fadd double %ld88, %bin97
  store i64 %bin87, ptr %a75
  store double %bin98, ptr %a76
  br label %loop_header77
ifend84:
  %ld99 = load double, ptr %a81
  store double %ld99, ptr %a100
  br label %loop_exit101
loop_exit101:
  %ld102 = load double, ptr %a100
  store double %ld102, ptr %a103
  %ld104 = load double, ptr %a103
  %call105 = call ptr @axm_fn_tensor_f64_scalar(double %ld104)
  store ptr %call105, ptr %a65
  br label %ifend68
}


define internal ptr @axm_fn_tensor_f64_transpose(ptr %p0) {
entry:
  %a117 = alloca ptr
  %a107 = alloca i64
  %a93 = alloca ptr
  %a88 = alloca i64
  %a87 = alloca ptr
  %a85 = alloca i64
  %a82 = alloca ptr
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a55 = alloca ptr
  %a43 = alloca i64
  %a35 = alloca i64
  %a33 = alloca ptr
  %a30 = alloca ptr
  %a16 = alloca ptr
  %a12 = alloca i64
  %a9 = alloca ptr
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  %cast8 = inttoptr i64 %call7 to ptr
  store ptr %cast8, ptr %a9
  %ld10 = load ptr, ptr %a5
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load i64, ptr %a12
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 1)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a5
  %call21 = call ptr @axm_fn_tensor_shape_copy(ptr %ld20)
  %ld22 = load ptr, ptr %a9
  %ld23 = load ptr, ptr %a9
  %call24 = call i64 @axm_vec_len(ptr %ld23)
  %call25 = call ptr @axm_vec_slice(ptr %ld22, i64 0, i64 %call24)
  %call26 = call ptr @axm_tuple_new(i64 2)
  %cast27 = ptrtoint ptr %call21 to i64
  call void @axm_tuple_set(ptr %call26, i64 0, i64 %cast27)
  %cast28 = ptrtoint ptr %call25 to i64
  call void @axm_tuple_set(ptr %call26, i64 1, i64 %cast28)
  store ptr %call26, ptr %a16
  br label %ifend19
else18:
  %call29 = call ptr @axm_vec_new(i64 0)
  store ptr %call29, ptr %a30
  %ld31 = load i64, ptr %a12
  %call32 = call ptr @axm_range(i64 0, i64 %ld31, i64 1)
  store ptr %call32, ptr %a33
  %call34 = call i64 @axm_vec_len(ptr %call32)
  store i64 0, ptr %a35
  br label %iter_hdr36
ifend19:
  %ld120 = load ptr, ptr %a16
  ret ptr %ld120
iter_hdr36:
  %ld39 = load i64, ptr %a35
  %cmp40 = icmp slt i64 %ld39, %call34
  br i1 %cmp40, label %iter_body37, label %iter_exit38
iter_body37:
  %ld41 = load ptr, ptr %a33
  %call42 = call i64 @axm_vec_at(ptr %ld41, i64 %ld39)
  store i64 %call42, ptr %a43
  %ld44 = load ptr, ptr %a30
  %ld45 = load ptr, ptr %a5
  %ld46 = load i64, ptr %a12
  %bin47 = sub i64 %ld46, 1
  %ld48 = load i64, ptr %a43
  %bin49 = sub i64 %bin47, %ld48
  %call50 = call i64 @axm_vec_at(ptr %ld45, i64 %bin49)
  call void @axm_vec_push(ptr %ld44, i64 %call50)
  %ld51 = load i64, ptr %a35
  %bin52 = add i64 %ld51, 1
  store i64 %bin52, ptr %a35
  br label %iter_hdr36
iter_exit38:
  %ld53 = load ptr, ptr %a5
  %call54 = call ptr @axm_fn_tensor_shape_strides(ptr %ld53)
  store ptr %call54, ptr %a55
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a12
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load ptr, ptr %a57
  %ld72 = load ptr, ptr %a55
  %ld73 = load i64, ptr %a12
  %bin74 = sub i64 %ld73, 1
  %ld75 = load i64, ptr %a70
  %bin76 = sub i64 %bin74, %ld75
  %call77 = call i64 @axm_vec_at(ptr %ld72, i64 %bin76)
  call void @axm_vec_push(ptr %ld71, i64 %call77)
  %ld78 = load i64, ptr %a62
  %bin79 = add i64 %ld78, 1
  store i64 %bin79, ptr %a62
  br label %iter_hdr63
iter_exit65:
  %ld80 = load ptr, ptr %a30
  %call81 = call ptr @axm_fn_tensor_shape_strides(ptr %ld80)
  store ptr %call81, ptr %a82
  %ld83 = load ptr, ptr %a30
  %call84 = call i64 @axm_fn_tensor_shape_size(ptr %ld83)
  store i64 %call84, ptr %a85
  %call86 = call ptr @axm_vec_new(i64 0)
  store ptr %call86, ptr %a87
  store i64 0, ptr %a88
  br label %loop_header89
loop_header89:
  %ld90 = load i64, ptr %a88
  %ld91 = load i64, ptr %a85
  %cmp92 = icmp eq i64 %ld90, %ld91
  br i1 %cmp92, label %then94, label %else95
then94:
  %ld97 = load ptr, ptr %a30
  %ld98 = load ptr, ptr %a87
  %call99 = call ptr @axm_tuple_new(i64 2)
  %cast100 = ptrtoint ptr %ld97 to i64
  call void @axm_tuple_set(ptr %call99, i64 0, i64 %cast100)
  %cast101 = ptrtoint ptr %ld98 to i64
  call void @axm_tuple_set(ptr %call99, i64 1, i64 %cast101)
  store ptr %call99, ptr %a93
  br label %ifend96
else95:
  %ld102 = load ptr, ptr %a57
  %ld103 = load ptr, ptr %a30
  %ld104 = load ptr, ptr %a82
  %ld105 = load i64, ptr %a88
  %call106 = call i64 @axm_fn_tensor_flat_offset(ptr %ld102, ptr %ld103, ptr %ld104, i64 %ld105)
  store i64 %call106, ptr %a107
  %ld108 = load ptr, ptr %a87
  %ld109 = load ptr, ptr %a9
  %ld110 = load i64, ptr %a107
  %call111 = call i64 @axm_vec_at(ptr %ld109, i64 %ld110)
  %cast112 = bitcast i64 %call111 to double
  %cast113 = bitcast double %cast112 to i64
  call void @axm_vec_push(ptr %ld108, i64 %cast113)
  %ld114 = load i64, ptr %a88
  %bin115 = add i64 %ld114, 1
  store i64 %bin115, ptr %a88
  br label %loop_header89
ifend96:
  %ld116 = load ptr, ptr %a93
  store ptr %ld116, ptr %a117
  br label %loop_exit118
loop_exit118:
  %ld119 = load ptr, ptr %a117
  store ptr %ld119, ptr %a16
  br label %ifend19
}


define internal ptr @axm_fn_tensor_f64_reshape(ptr %p0, ptr %p1) {
entry:
  %a172 = alloca ptr
  %a152 = alloca i64
  %a138 = alloca i64
  %a134 = alloca i64
  %a126 = alloca i64
  %a124 = alloca ptr
  %a120 = alloca ptr
  %a107 = alloca i1
  %a106 = alloca i64
  %a88 = alloca i64
  %a74 = alloca i64
  %a68 = alloca i64
  %a60 = alloca i64
  %a57 = alloca i64
  %a54 = alloca ptr
  %a51 = alloca ptr
  %a28 = alloca i64
  %a18 = alloca ptr
  %a12 = alloca i64
  %a11 = alloca i64
  %a10 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_fn_tensor_shape_size(ptr %ld7)
  store i64 %call8, ptr %a9
  store i64 0, ptr %a10
  store i64 0, ptr %a11
  store i64 1, ptr %a12
  br label %loop_header13
loop_header13:
  %ld14 = load i64, ptr %a10
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %cmp17 = icmp eq i64 %ld14, %call16
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load i64, ptr %a11
  %ld23 = load i64, ptr %a12
  %call24 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call24, i64 0, i64 %ld22)
  call void @axm_tuple_set(ptr %call24, i64 1, i64 %ld23)
  store ptr %call24, ptr %a18
  br label %ifend21
else20:
  %ld25 = load ptr, ptr %a2
  %ld26 = load i64, ptr %a10
  %call27 = call i64 @axm_vec_at(ptr %ld25, i64 %ld26)
  store i64 %call27, ptr %a28
  %ld29 = load i64, ptr %a28
  %call30 = call i32 @axm_cmp_i64(i64 %ld29, i64 -1)
  %cmp31 = icmp eq i32 %call30, 0
  br i1 %cmp31, label %when_then32, label %when_end33
ifend21:
  %ld50 = load ptr, ptr %a18
  store ptr %ld50, ptr %a51
  br label %loop_exit52
when_then32:
  call void @axm_trap(ptr @axm_str_118)
  unreachable
when_end33:
  %ld34 = load i64, ptr %a28
  %cmp35 = icmp eq i64 %ld34, -1
  br i1 %cmp35, label %then36, label %else37
then36:
  %ld39 = load i64, ptr %a10
  %bin40 = add i64 %ld39, 1
  %ld41 = load i64, ptr %a11
  %bin42 = add i64 %ld41, 1
  %ld43 = load i64, ptr %a12
  store i64 %bin40, ptr %a10
  store i64 %bin42, ptr %a11
  store i64 %ld43, ptr %a12
  br label %loop_header13
else37:
  %ld44 = load i64, ptr %a10
  %bin45 = add i64 %ld44, 1
  %ld46 = load i64, ptr %a11
  %ld47 = load i64, ptr %a12
  %ld48 = load i64, ptr %a28
  %bin49 = mul i64 %ld47, %ld48
  store i64 %bin45, ptr %a10
  store i64 %ld46, ptr %a11
  store i64 %bin49, ptr %a12
  br label %loop_header13
ifend38:
  unreachable
loop_exit52:
  %ld53 = load ptr, ptr %a51
  store ptr %ld53, ptr %a54
  %ld55 = load ptr, ptr %a54
  %call56 = call i64 @axm_tuple_get(ptr %ld55, i64 0)
  store i64 %call56, ptr %a57
  %ld58 = load ptr, ptr %a54
  %call59 = call i64 @axm_tuple_get(ptr %ld58, i64 1)
  store i64 %call59, ptr %a60
  %ld61 = load i64, ptr %a57
  %call62 = call i32 @axm_cmp_i64(i64 %ld61, i64 1)
  %cmp63 = icmp eq i32 %call62, 2
  br i1 %cmp63, label %when_then64, label %when_end65
when_then64:
  call void @axm_trap(ptr @axm_str_119)
  unreachable
when_end65:
  %ld66 = load i64, ptr %a57
  %cmp67 = icmp eq i64 %ld66, 1
  br i1 %cmp67, label %then69, label %else70
then69:
  %ld72 = load i64, ptr %a60
  %cmp73 = icmp eq i64 %ld72, 0
  br i1 %cmp73, label %then75, label %else76
else70:
  store i64 0, ptr %a68
  br label %ifend71
ifend71:
  %ld105 = load i64, ptr %a68
  store i64 %ld105, ptr %a106
  %ld109 = load i64, ptr %a57
  %cmp110 = icmp eq i64 %ld109, 1
  br i1 %cmp110, label %logic_next111, label %logic_short112
then75:
  store i64 -1, ptr %a74
  br label %ifend77
else76:
  %ld78 = load i64, ptr %a9
  %ld79 = load i64, ptr %a60
  %bin80 = srem i64 %ld78, %ld79
  %cmp81 = icmp slt i64 %ld79, 0
  %bin82 = sub i64 0, %ld79
  %sel83 = select i1 %cmp81, i64 %bin82, i64 %ld79
  %cmp84 = icmp slt i64 %bin80, 0
  %bin85 = add i64 %bin80, %sel83
  %sel86 = select i1 %cmp84, i64 %bin85, i64 %bin80
  %cmp87 = icmp eq i64 %sel86, 0
  br i1 %cmp87, label %then89, label %else90
ifend77:
  %ld104 = load i64, ptr %a74
  store i64 %ld104, ptr %a68
  br label %ifend71
then89:
  %ld92 = load i64, ptr %a9
  %ld93 = load i64, ptr %a60
  %bin94 = srem i64 %ld92, %ld93
  %cmp95 = icmp slt i64 %ld93, 0
  %bin96 = sub i64 0, %ld93
  %sel97 = select i1 %cmp95, i64 %bin96, i64 %ld93
  %cmp98 = icmp slt i64 %bin94, 0
  %bin99 = add i64 %bin94, %sel97
  %sel100 = select i1 %cmp98, i64 %bin99, i64 %bin94
  %bin101 = sub i64 %ld92, %sel100
  %bin102 = sdiv i64 %bin101, %ld93
  store i64 %bin102, ptr %a88
  br label %ifend91
else90:
  store i64 -1, ptr %a88
  br label %ifend91
ifend91:
  %ld103 = load i64, ptr %a88
  store i64 %ld103, ptr %a74
  br label %ifend77
logic_end108:
  %ld116 = load i1, ptr %a107
  br i1 %ld116, label %when_then117, label %when_end118
logic_next111:
  %ld113 = load i64, ptr %a106
  %call114 = call i32 @axm_cmp_i64(i64 %ld113, i64 0)
  %cmp115 = icmp eq i32 %call114, 0
  store i1 %cmp115, ptr %a107
  br label %logic_end108
logic_short112:
  store i1 false, ptr %a107
  br label %logic_end108
when_then117:
  call void @axm_trap(ptr @axm_str_120)
  unreachable
when_end118:
  %call119 = call ptr @axm_vec_new(i64 0)
  store ptr %call119, ptr %a120
  %ld121 = load ptr, ptr %a2
  %call122 = call i64 @axm_vec_len(ptr %ld121)
  %call123 = call ptr @axm_range(i64 0, i64 %call122, i64 1)
  store ptr %call123, ptr %a124
  %call125 = call i64 @axm_vec_len(ptr %call123)
  store i64 0, ptr %a126
  br label %iter_hdr127
iter_hdr127:
  %ld130 = load i64, ptr %a126
  %cmp131 = icmp slt i64 %ld130, %call125
  br i1 %cmp131, label %iter_body128, label %iter_exit129
iter_body128:
  %ld132 = load ptr, ptr %a124
  %call133 = call i64 @axm_vec_at(ptr %ld132, i64 %ld130)
  store i64 %call133, ptr %a134
  %ld135 = load ptr, ptr %a2
  %ld136 = load i64, ptr %a134
  %call137 = call i64 @axm_vec_at(ptr %ld135, i64 %ld136)
  store i64 %call137, ptr %a138
  %ld139 = load i64, ptr %a138
  %cmp140 = icmp eq i64 %ld139, -1
  br i1 %cmp140, label %then141, label %else142
iter_exit129:
  %ld150 = load ptr, ptr %a120
  %call151 = call i64 @axm_fn_tensor_shape_size(ptr %ld150)
  store i64 %call151, ptr %a152
  %ld153 = load i64, ptr %a152
  %ld154 = load i64, ptr %a9
  %cmp155 = icmp eq i64 %ld153, %ld154
  %bin156 = xor i1 %cmp155, true
  br i1 %bin156, label %when_then157, label %when_end158
then141:
  %ld144 = load ptr, ptr %a120
  %ld145 = load i64, ptr %a106
  call void @axm_vec_push(ptr %ld144, i64 %ld145)
  br label %ifend143
else142:
  %ld146 = load ptr, ptr %a120
  %ld147 = load i64, ptr %a138
  call void @axm_vec_push(ptr %ld146, i64 %ld147)
  br label %ifend143
ifend143:
  %ld148 = load i64, ptr %a126
  %bin149 = add i64 %ld148, 1
  store i64 %bin149, ptr %a126
  br label %iter_hdr127
when_then157:
  %ld159 = load i64, ptr %a9
  %ld160 = load i64, ptr %a152
  %call161 = call ptr @axm_vec_new(i64 0)
  %call162 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call162, i64 %ld159)
  %call163 = call ptr @axm_sb_finish(ptr %call162)
  %cast164 = ptrtoint ptr %call163 to i64
  call void @axm_vec_push(ptr %call161, i64 %cast164)
  %call165 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call165, i64 %ld160)
  %call166 = call ptr @axm_sb_finish(ptr %call165)
  %cast167 = ptrtoint ptr %call166 to i64
  call void @axm_vec_push(ptr %call161, i64 %cast167)
  %call168 = call ptr @axm_fmt(ptr @axm_str_121, ptr %call161)
  call void @axm_trap(ptr %call168)
  unreachable
when_end158:
  %ld169 = load ptr, ptr %a1
  %call170 = call i64 @axm_tuple_get(ptr %ld169, i64 1)
  %cast171 = inttoptr i64 %call170 to ptr
  store ptr %cast171, ptr %a172
  %ld173 = load ptr, ptr %a120
  %ld174 = load ptr, ptr %a172
  %ld175 = load ptr, ptr %a172
  %call176 = call i64 @axm_vec_len(ptr %ld175)
  %call177 = call ptr @axm_vec_slice(ptr %ld174, i64 0, i64 %call176)
  %call178 = call ptr @axm_tuple_new(i64 2)
  %cast179 = ptrtoint ptr %ld173 to i64
  call void @axm_tuple_set(ptr %call178, i64 0, i64 %cast179)
  %cast180 = ptrtoint ptr %call177 to i64
  call void @axm_tuple_set(ptr %call178, i64 1, i64 %cast180)
  ret ptr %call178
}


define internal ptr @axm_fn_tensor_f64_reduce_sum(ptr %p0) {
entry:
  %a47 = alloca double
  %a33 = alloca double
  %a28 = alloca double
  %a27 = alloca i64
  %a18 = alloca ptr
  %a9 = alloca i1
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld11 = load i64, ptr %a8
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp eq i32 %call12, 2
  br i1 %cmp13, label %logic_next14, label %logic_short15
logic_end10:
  %ld17 = load i1, ptr %a9
  br i1 %ld17, label %then19, label %else20
logic_next14:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call16, ptr %a9
  br label %logic_end10
logic_short15:
  store i1 false, ptr %a9
  br label %logic_end10
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f64_reduce(i64 0, ptr %ld22)
  %call24 = call i64 @axm_vec_at(ptr %call23, i64 0)
  %cast25 = bitcast i64 %call24 to double
  %call26 = call ptr @axm_fn_tensor_f64_scalar(double %cast25)
  store ptr %call26, ptr %a18
  br label %ifend21
else20:
  store i64 0, ptr %a27
  store double 0.0, ptr %a28
  br label %loop_header29
ifend21:
  %ld51 = load ptr, ptr %a18
  ret ptr %ld51
loop_header29:
  %ld30 = load i64, ptr %a27
  %ld31 = load i64, ptr %a8
  %cmp32 = icmp eq i64 %ld30, %ld31
  br i1 %cmp32, label %then34, label %else35
then34:
  %ld37 = load double, ptr %a28
  store double %ld37, ptr %a33
  br label %ifend36
else35:
  %ld38 = load i64, ptr %a27
  %bin39 = add i64 %ld38, 1
  %ld40 = load double, ptr %a28
  %ld41 = load ptr, ptr %a5
  %ld42 = load i64, ptr %a27
  %call43 = call i64 @axm_vec_at(ptr %ld41, i64 %ld42)
  %cast44 = bitcast i64 %call43 to double
  %bin45 = fadd double %ld40, %cast44
  store i64 %bin39, ptr %a27
  store double %bin45, ptr %a28
  br label %loop_header29
ifend36:
  %ld46 = load double, ptr %a33
  store double %ld46, ptr %a47
  br label %loop_exit48
loop_exit48:
  %ld49 = load double, ptr %a47
  %call50 = call ptr @axm_fn_tensor_f64_scalar(double %ld49)
  store ptr %call50, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f64_reduce_prod(ptr %p0) {
entry:
  %a47 = alloca double
  %a33 = alloca double
  %a28 = alloca double
  %a27 = alloca i64
  %a18 = alloca ptr
  %a9 = alloca i1
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld11 = load i64, ptr %a8
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp eq i32 %call12, 2
  br i1 %cmp13, label %logic_next14, label %logic_short15
logic_end10:
  %ld17 = load i1, ptr %a9
  br i1 %ld17, label %then19, label %else20
logic_next14:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call16, ptr %a9
  br label %logic_end10
logic_short15:
  store i1 false, ptr %a9
  br label %logic_end10
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f64_reduce(i64 1, ptr %ld22)
  %call24 = call i64 @axm_vec_at(ptr %call23, i64 0)
  %cast25 = bitcast i64 %call24 to double
  %call26 = call ptr @axm_fn_tensor_f64_scalar(double %cast25)
  store ptr %call26, ptr %a18
  br label %ifend21
else20:
  store i64 0, ptr %a27
  store double 1.0, ptr %a28
  br label %loop_header29
ifend21:
  %ld51 = load ptr, ptr %a18
  ret ptr %ld51
loop_header29:
  %ld30 = load i64, ptr %a27
  %ld31 = load i64, ptr %a8
  %cmp32 = icmp eq i64 %ld30, %ld31
  br i1 %cmp32, label %then34, label %else35
then34:
  %ld37 = load double, ptr %a28
  store double %ld37, ptr %a33
  br label %ifend36
else35:
  %ld38 = load i64, ptr %a27
  %bin39 = add i64 %ld38, 1
  %ld40 = load double, ptr %a28
  %ld41 = load ptr, ptr %a5
  %ld42 = load i64, ptr %a27
  %call43 = call i64 @axm_vec_at(ptr %ld41, i64 %ld42)
  %cast44 = bitcast i64 %call43 to double
  %bin45 = fmul double %ld40, %cast44
  store i64 %bin39, ptr %a27
  store double %bin45, ptr %a28
  br label %loop_header29
ifend36:
  %ld46 = load double, ptr %a33
  store double %ld46, ptr %a47
  br label %loop_exit48
loop_exit48:
  %ld49 = load double, ptr %a47
  %call50 = call ptr @axm_fn_tensor_f64_scalar(double %ld49)
  store ptr %call50, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f64_reduce_mean(ptr %p0) {
entry:
  %a46 = alloca double
  %a43 = alloca double
  %a29 = alloca double
  %a24 = alloca double
  %a23 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_122)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f64_reduce(i64 2, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = bitcast i64 %call20 to double
  %call22 = call ptr @axm_fn_tensor_f64_scalar(double %cast21)
  store ptr %call22, ptr %a14
  br label %ifend17
else16:
  store i64 0, ptr %a23
  store double 0.0, ptr %a24
  br label %loop_header25
ifend17:
  %ld52 = load ptr, ptr %a14
  ret ptr %ld52
loop_header25:
  %ld26 = load i64, ptr %a23
  %ld27 = load i64, ptr %a8
  %cmp28 = icmp eq i64 %ld26, %ld27
  br i1 %cmp28, label %then30, label %else31
then30:
  %ld33 = load double, ptr %a24
  store double %ld33, ptr %a29
  br label %ifend32
else31:
  %ld34 = load i64, ptr %a23
  %bin35 = add i64 %ld34, 1
  %ld36 = load double, ptr %a24
  %ld37 = load ptr, ptr %a5
  %ld38 = load i64, ptr %a23
  %call39 = call i64 @axm_vec_at(ptr %ld37, i64 %ld38)
  %cast40 = bitcast i64 %call39 to double
  %bin41 = fadd double %ld36, %cast40
  store i64 %bin35, ptr %a23
  store double %bin41, ptr %a24
  br label %loop_header25
ifend32:
  %ld42 = load double, ptr %a29
  store double %ld42, ptr %a43
  br label %loop_exit44
loop_exit44:
  %ld45 = load double, ptr %a43
  store double %ld45, ptr %a46
  %ld47 = load double, ptr %a46
  %ld48 = load i64, ptr %a8
  %cast49 = sitofp i64 %ld48 to double
  %bin50 = fdiv double %ld47, %cast49
  %call51 = call ptr @axm_fn_tensor_f64_scalar(double %bin50)
  store ptr %call51, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f64_reduce_max(ptr %p0) {
entry:
  %a55 = alloca double
  %a47 = alloca double
  %a41 = alloca double
  %a32 = alloca double
  %a27 = alloca double
  %a23 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_123)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f64_reduce(i64 3, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = bitcast i64 %call20 to double
  %call22 = call ptr @axm_fn_tensor_f64_scalar(double %cast21)
  store ptr %call22, ptr %a14
  br label %ifend17
else16:
  store i64 1, ptr %a23
  %ld24 = load ptr, ptr %a5
  %call25 = call i64 @axm_vec_at(ptr %ld24, i64 0)
  %cast26 = bitcast i64 %call25 to double
  store double %cast26, ptr %a27
  br label %loop_header28
ifend17:
  %ld59 = load ptr, ptr %a14
  ret ptr %ld59
loop_header28:
  %ld29 = load i64, ptr %a23
  %ld30 = load i64, ptr %a8
  %cmp31 = icmp eq i64 %ld29, %ld30
  br i1 %cmp31, label %then33, label %else34
then33:
  %ld36 = load double, ptr %a27
  store double %ld36, ptr %a32
  br label %ifend35
else34:
  %ld37 = load ptr, ptr %a5
  %ld38 = load i64, ptr %a23
  %call39 = call i64 @axm_vec_at(ptr %ld37, i64 %ld38)
  %cast40 = bitcast i64 %call39 to double
  store double %cast40, ptr %a41
  %ld42 = load i64, ptr %a23
  %bin43 = add i64 %ld42, 1
  %ld44 = load double, ptr %a41
  %ld45 = load double, ptr %a27
  %cmp46 = fcmp ogt double %ld44, %ld45
  br i1 %cmp46, label %then48, label %else49
ifend35:
  %ld54 = load double, ptr %a32
  store double %ld54, ptr %a55
  br label %loop_exit56
then48:
  %ld51 = load double, ptr %a41
  store double %ld51, ptr %a47
  br label %ifend50
else49:
  %ld52 = load double, ptr %a27
  store double %ld52, ptr %a47
  br label %ifend50
ifend50:
  %ld53 = load double, ptr %a47
  store i64 %bin43, ptr %a23
  store double %ld53, ptr %a27
  br label %loop_header28
loop_exit56:
  %ld57 = load double, ptr %a55
  %call58 = call ptr @axm_fn_tensor_f64_scalar(double %ld57)
  store ptr %call58, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f64_reduce_min(ptr %p0) {
entry:
  %a55 = alloca double
  %a47 = alloca double
  %a41 = alloca double
  %a32 = alloca double
  %a27 = alloca double
  %a23 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_124)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f64_reduce(i64 4, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = bitcast i64 %call20 to double
  %call22 = call ptr @axm_fn_tensor_f64_scalar(double %cast21)
  store ptr %call22, ptr %a14
  br label %ifend17
else16:
  store i64 1, ptr %a23
  %ld24 = load ptr, ptr %a5
  %call25 = call i64 @axm_vec_at(ptr %ld24, i64 0)
  %cast26 = bitcast i64 %call25 to double
  store double %cast26, ptr %a27
  br label %loop_header28
ifend17:
  %ld59 = load ptr, ptr %a14
  ret ptr %ld59
loop_header28:
  %ld29 = load i64, ptr %a23
  %ld30 = load i64, ptr %a8
  %cmp31 = icmp eq i64 %ld29, %ld30
  br i1 %cmp31, label %then33, label %else34
then33:
  %ld36 = load double, ptr %a27
  store double %ld36, ptr %a32
  br label %ifend35
else34:
  %ld37 = load ptr, ptr %a5
  %ld38 = load i64, ptr %a23
  %call39 = call i64 @axm_vec_at(ptr %ld37, i64 %ld38)
  %cast40 = bitcast i64 %call39 to double
  store double %cast40, ptr %a41
  %ld42 = load i64, ptr %a23
  %bin43 = add i64 %ld42, 1
  %ld44 = load double, ptr %a41
  %ld45 = load double, ptr %a27
  %cmp46 = fcmp olt double %ld44, %ld45
  br i1 %cmp46, label %then48, label %else49
ifend35:
  %ld54 = load double, ptr %a32
  store double %ld54, ptr %a55
  br label %loop_exit56
then48:
  %ld51 = load double, ptr %a41
  store double %ld51, ptr %a47
  br label %ifend50
else49:
  %ld52 = load double, ptr %a27
  store double %ld52, ptr %a47
  br label %ifend50
ifend50:
  %ld53 = load double, ptr %a47
  store i64 %bin43, ptr %a23
  store double %ld53, ptr %a27
  br label %loop_header28
loop_exit56:
  %ld57 = load double, ptr %a55
  %call58 = call ptr @axm_fn_tensor_f64_scalar(double %ld57)
  store ptr %call58, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f64_axis_sum(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a250 = alloca double
  %a247 = alloca double
  %a244 = alloca double
  %a224 = alloca double
  %a219 = alloca double
  %a218 = alloca i64
  %a217 = alloca i64
  %a211 = alloca i64
  %a201 = alloca i64
  %a189 = alloca i64
  %a181 = alloca i64
  %a179 = alloca ptr
  %a174 = alloca ptr
  %a160 = alloca i64
  %a154 = alloca ptr
  %a145 = alloca i1
  %a135 = alloca i1
  %a134 = alloca i64
  %a130 = alloca i64
  %a127 = alloca i64
  %a114 = alloca i64
  %a109 = alloca i64
  %a108 = alloca i64
  %a107 = alloca i64
  %a104 = alloca i64
  %a91 = alloca i64
  %a86 = alloca i64
  %a85 = alloca i64
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a32 = alloca i1
  %a31 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i1
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i1 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load i64, ptr %a14
  %cmp16 = icmp eq i64 %ld15, 0
  br i1 %cmp16, label %when_then17, label %when_end18
when_then17:
  call void @axm_trap(ptr @axm_str_125)
  unreachable
when_end18:
  %ld19 = load i64, ptr %a2
  %call20 = call i32 @axm_cmp_i64(i64 %ld19, i64 0)
  %cmp21 = icmp eq i32 %call20, 0
  br i1 %cmp21, label %then23, label %else24
then23:
  %ld26 = load i64, ptr %a2
  %ld27 = load i64, ptr %a14
  %bin28 = add i64 %ld26, %ld27
  store i64 %bin28, ptr %a22
  br label %ifend25
else24:
  %ld29 = load i64, ptr %a2
  store i64 %ld29, ptr %a22
  br label %ifend25
ifend25:
  %ld30 = load i64, ptr %a22
  store i64 %ld30, ptr %a31
  %ld34 = load i64, ptr %a31
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %logic_short38, label %logic_next37
logic_end33:
  %ld43 = load i1, ptr %a32
  br i1 %ld43, label %when_then44, label %when_end45
logic_next37:
  %ld39 = load i64, ptr %a31
  %ld40 = load i64, ptr %a14
  %call41 = call i32 @axm_cmp_i64(i64 %ld39, i64 %ld40)
  %cmp42 = icmp ne i32 %call41, 0
  store i1 %cmp42, ptr %a32
  br label %logic_end33
logic_short38:
  store i1 true, ptr %a32
  br label %logic_end33
when_then44:
  %ld46 = load i64, ptr %a2
  %ld47 = load i64, ptr %a14
  %call48 = call ptr @axm_vec_new(i64 0)
  %call49 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call49, i64 %ld46)
  %call50 = call ptr @axm_sb_finish(ptr %call49)
  %cast51 = ptrtoint ptr %call50 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast51)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld47)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast54)
  %call55 = call ptr @axm_fmt(ptr @axm_str_126, ptr %call48)
  call void @axm_trap(ptr %call55)
  unreachable
when_end45:
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a14
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load i64, ptr %a70
  %ld72 = load i64, ptr %a31
  %cmp73 = icmp eq i64 %ld71, %ld72
  %bin74 = xor i1 %cmp73, true
  br i1 %bin74, label %when_then75, label %when_end76
iter_exit65:
  %ld83 = load i64, ptr %a31
  %bin84 = add i64 %ld83, 1
  store i64 %bin84, ptr %a85
  store i64 1, ptr %a86
  br label %loop_header87
when_then75:
  %ld77 = load ptr, ptr %a57
  %ld78 = load ptr, ptr %a7
  %ld79 = load i64, ptr %a70
  %call80 = call i64 @axm_vec_at(ptr %ld78, i64 %ld79)
  call void @axm_vec_push(ptr %ld77, i64 %call80)
  br label %when_end76
when_end76:
  %ld81 = load i64, ptr %a62
  %bin82 = add i64 %ld81, 1
  store i64 %bin82, ptr %a62
  br label %iter_hdr63
loop_header87:
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a14
  %cmp90 = icmp eq i64 %ld88, %ld89
  br i1 %cmp90, label %then92, label %else93
then92:
  %ld95 = load i64, ptr %a86
  store i64 %ld95, ptr %a91
  br label %ifend94
else93:
  %ld96 = load i64, ptr %a85
  %bin97 = add i64 %ld96, 1
  %ld98 = load i64, ptr %a86
  %ld99 = load ptr, ptr %a7
  %ld100 = load i64, ptr %a85
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  %bin102 = mul i64 %ld98, %call101
  store i64 %bin97, ptr %a85
  store i64 %bin102, ptr %a86
  br label %loop_header87
ifend94:
  %ld103 = load i64, ptr %a91
  store i64 %ld103, ptr %a104
  br label %loop_exit105
loop_exit105:
  %ld106 = load i64, ptr %a104
  store i64 %ld106, ptr %a107
  store i64 0, ptr %a108
  store i64 1, ptr %a109
  br label %loop_header110
loop_header110:
  %ld111 = load i64, ptr %a108
  %ld112 = load i64, ptr %a31
  %cmp113 = icmp eq i64 %ld111, %ld112
  br i1 %cmp113, label %then115, label %else116
then115:
  %ld118 = load i64, ptr %a109
  store i64 %ld118, ptr %a114
  br label %ifend117
else116:
  %ld119 = load i64, ptr %a108
  %bin120 = add i64 %ld119, 1
  %ld121 = load i64, ptr %a109
  %ld122 = load ptr, ptr %a7
  %ld123 = load i64, ptr %a108
  %call124 = call i64 @axm_vec_at(ptr %ld122, i64 %ld123)
  %bin125 = mul i64 %ld121, %call124
  store i64 %bin120, ptr %a108
  store i64 %bin125, ptr %a109
  br label %loop_header110
ifend117:
  %ld126 = load i64, ptr %a114
  store i64 %ld126, ptr %a127
  br label %loop_exit128
loop_exit128:
  %ld129 = load i64, ptr %a127
  store i64 %ld129, ptr %a130
  %ld131 = load ptr, ptr %a7
  %ld132 = load i64, ptr %a31
  %call133 = call i64 @axm_vec_at(ptr %ld131, i64 %ld132)
  store i64 %call133, ptr %a134
  %ld137 = load i1, ptr %a3
  br i1 %ld137, label %logic_next138, label %logic_short139
logic_end136:
  %ld142 = load i1, ptr %a135
  br i1 %ld142, label %when_then143, label %when_end144
logic_next138:
  %ld140 = load i64, ptr %a134
  %cmp141 = icmp eq i64 %ld140, 0
  store i1 %cmp141, ptr %a135
  br label %logic_end136
logic_short139:
  store i1 false, ptr %a135
  br label %logic_end136
when_then143:
  call void @axm_trap(ptr @axm_str_127)
  unreachable
when_end144:
  %ld147 = load i64, ptr %a134
  %call148 = call i32 @axm_cmp_i64(i64 %ld147, i64 0)
  %cmp149 = icmp eq i32 %call148, 2
  br i1 %cmp149, label %logic_next150, label %logic_short151
logic_end146:
  %ld153 = load i1, ptr %a145
  br i1 %ld153, label %then155, label %else156
logic_next150:
  %call152 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call152, ptr %a145
  br label %logic_end146
logic_short151:
  store i1 false, ptr %a145
  br label %logic_end146
then155:
  %ld158 = load ptr, ptr %a57
  %ld159 = load i1, ptr %a3
  br i1 %ld159, label %then161, label %else162
else156:
  %call173 = call ptr @axm_vec_new(i64 0)
  store ptr %call173, ptr %a174
  %ld175 = load i64, ptr %a130
  %ld176 = load i64, ptr %a107
  %bin177 = mul i64 %ld175, %ld176
  %call178 = call ptr @axm_range(i64 0, i64 %bin177, i64 1)
  store ptr %call178, ptr %a179
  %call180 = call i64 @axm_vec_len(ptr %call178)
  store i64 0, ptr %a181
  br label %iter_hdr182
ifend157:
  %ld268 = load ptr, ptr %a154
  ret ptr %ld268
then161:
  store i64 1, ptr %a160
  br label %ifend163
else162:
  store i64 0, ptr %a160
  br label %ifend163
ifend163:
  %ld164 = load i64, ptr %a160
  %ld165 = load ptr, ptr %a11
  %ld166 = load i64, ptr %a130
  %ld167 = load i64, ptr %a107
  %ld168 = load i64, ptr %a134
  %call169 = call ptr @axm_fn_cuda_f64_axis(i64 %ld164, ptr %ld165, i64 %ld166, i64 %ld167, i64 %ld168)
  %call170 = call ptr @axm_tuple_new(i64 2)
  %cast171 = ptrtoint ptr %ld158 to i64
  call void @axm_tuple_set(ptr %call170, i64 0, i64 %cast171)
  %cast172 = ptrtoint ptr %call169 to i64
  call void @axm_tuple_set(ptr %call170, i64 1, i64 %cast172)
  store ptr %call170, ptr %a154
  br label %ifend157
iter_hdr182:
  %ld185 = load i64, ptr %a181
  %cmp186 = icmp slt i64 %ld185, %call180
  br i1 %cmp186, label %iter_body183, label %iter_exit184
iter_body183:
  %ld187 = load ptr, ptr %a179
  %call188 = call i64 @axm_vec_at(ptr %ld187, i64 %ld185)
  store i64 %call188, ptr %a189
  %ld190 = load i64, ptr %a189
  %ld191 = load i64, ptr %a107
  %bin192 = srem i64 %ld190, %ld191
  %cmp193 = icmp slt i64 %ld191, 0
  %bin194 = sub i64 0, %ld191
  %sel195 = select i1 %cmp193, i64 %bin194, i64 %ld191
  %cmp196 = icmp slt i64 %bin192, 0
  %bin197 = add i64 %bin192, %sel195
  %sel198 = select i1 %cmp196, i64 %bin197, i64 %bin192
  %bin199 = sub i64 %ld190, %sel198
  %bin200 = sdiv i64 %bin199, %ld191
  store i64 %bin200, ptr %a201
  %ld202 = load i64, ptr %a189
  %ld203 = load i64, ptr %a107
  %bin204 = srem i64 %ld202, %ld203
  %cmp205 = icmp slt i64 %ld203, 0
  %bin206 = sub i64 0, %ld203
  %sel207 = select i1 %cmp205, i64 %bin206, i64 %ld203
  %cmp208 = icmp slt i64 %bin204, 0
  %bin209 = add i64 %bin204, %sel207
  %sel210 = select i1 %cmp208, i64 %bin209, i64 %bin204
  store i64 %sel210, ptr %a211
  %ld212 = load i64, ptr %a201
  %ld213 = load i64, ptr %a134
  %bin214 = mul i64 %ld212, %ld213
  %ld215 = load i64, ptr %a107
  %bin216 = mul i64 %bin214, %ld215
  store i64 %bin216, ptr %a217
  store i64 0, ptr %a218
  store double 0.0, ptr %a219
  br label %loop_header220
iter_exit184:
  %ld263 = load ptr, ptr %a57
  %ld264 = load ptr, ptr %a174
  %call265 = call ptr @axm_tuple_new(i64 2)
  %cast266 = ptrtoint ptr %ld263 to i64
  call void @axm_tuple_set(ptr %call265, i64 0, i64 %cast266)
  %cast267 = ptrtoint ptr %ld264 to i64
  call void @axm_tuple_set(ptr %call265, i64 1, i64 %cast267)
  store ptr %call265, ptr %a154
  br label %ifend157
loop_header220:
  %ld221 = load i64, ptr %a218
  %ld222 = load i64, ptr %a134
  %cmp223 = icmp eq i64 %ld221, %ld222
  br i1 %cmp223, label %then225, label %else226
then225:
  %ld228 = load double, ptr %a219
  store double %ld228, ptr %a224
  br label %ifend227
else226:
  %ld229 = load i64, ptr %a218
  %bin230 = add i64 %ld229, 1
  %ld231 = load double, ptr %a219
  %ld232 = load ptr, ptr %a11
  %ld233 = load i64, ptr %a217
  %ld234 = load i64, ptr %a211
  %bin235 = add i64 %ld233, %ld234
  %ld236 = load i64, ptr %a218
  %ld237 = load i64, ptr %a107
  %bin238 = mul i64 %ld236, %ld237
  %bin239 = add i64 %bin235, %bin238
  %call240 = call i64 @axm_vec_at(ptr %ld232, i64 %bin239)
  %cast241 = bitcast i64 %call240 to double
  %bin242 = fadd double %ld231, %cast241
  store i64 %bin230, ptr %a218
  store double %bin242, ptr %a219
  br label %loop_header220
ifend227:
  %ld243 = load double, ptr %a224
  store double %ld243, ptr %a244
  br label %loop_exit245
loop_exit245:
  %ld246 = load double, ptr %a244
  store double %ld246, ptr %a247
  %ld248 = load ptr, ptr %a174
  %ld249 = load i1, ptr %a3
  br i1 %ld249, label %then251, label %else252
then251:
  %ld254 = load double, ptr %a247
  %ld255 = load i64, ptr %a134
  %cast256 = sitofp i64 %ld255 to double
  %bin257 = fdiv double %ld254, %cast256
  store double %bin257, ptr %a250
  br label %ifend253
else252:
  %ld258 = load double, ptr %a247
  store double %ld258, ptr %a250
  br label %ifend253
ifend253:
  %ld259 = load double, ptr %a250
  %cast260 = bitcast double %ld259 to i64
  call void @axm_vec_push(ptr %ld248, i64 %cast260)
  %ld261 = load i64, ptr %a181
  %bin262 = add i64 %ld261, 1
  store i64 %bin262, ptr %a181
  br label %iter_hdr182
}


define internal ptr @axm_fn_tensor_f64_axis_extreme(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a264 = alloca double
  %a261 = alloca double
  %a252 = alloca double
  %a242 = alloca double
  %a235 = alloca double
  %a231 = alloca double
  %a216 = alloca double
  %a211 = alloca double
  %a204 = alloca i64
  %a203 = alloca i64
  %a197 = alloca i64
  %a187 = alloca i64
  %a175 = alloca i64
  %a167 = alloca i64
  %a165 = alloca ptr
  %a160 = alloca ptr
  %a146 = alloca i64
  %a140 = alloca ptr
  %a134 = alloca i64
  %a130 = alloca i64
  %a127 = alloca i64
  %a114 = alloca i64
  %a109 = alloca i64
  %a108 = alloca i64
  %a107 = alloca i64
  %a104 = alloca i64
  %a91 = alloca i64
  %a86 = alloca i64
  %a85 = alloca i64
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a32 = alloca i1
  %a31 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i1
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i1 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load i64, ptr %a14
  %cmp16 = icmp eq i64 %ld15, 0
  br i1 %cmp16, label %when_then17, label %when_end18
when_then17:
  call void @axm_trap(ptr @axm_str_125)
  unreachable
when_end18:
  %ld19 = load i64, ptr %a2
  %call20 = call i32 @axm_cmp_i64(i64 %ld19, i64 0)
  %cmp21 = icmp eq i32 %call20, 0
  br i1 %cmp21, label %then23, label %else24
then23:
  %ld26 = load i64, ptr %a2
  %ld27 = load i64, ptr %a14
  %bin28 = add i64 %ld26, %ld27
  store i64 %bin28, ptr %a22
  br label %ifend25
else24:
  %ld29 = load i64, ptr %a2
  store i64 %ld29, ptr %a22
  br label %ifend25
ifend25:
  %ld30 = load i64, ptr %a22
  store i64 %ld30, ptr %a31
  %ld34 = load i64, ptr %a31
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %logic_short38, label %logic_next37
logic_end33:
  %ld43 = load i1, ptr %a32
  br i1 %ld43, label %when_then44, label %when_end45
logic_next37:
  %ld39 = load i64, ptr %a31
  %ld40 = load i64, ptr %a14
  %call41 = call i32 @axm_cmp_i64(i64 %ld39, i64 %ld40)
  %cmp42 = icmp ne i32 %call41, 0
  store i1 %cmp42, ptr %a32
  br label %logic_end33
logic_short38:
  store i1 true, ptr %a32
  br label %logic_end33
when_then44:
  %ld46 = load i64, ptr %a2
  %ld47 = load i64, ptr %a14
  %call48 = call ptr @axm_vec_new(i64 0)
  %call49 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call49, i64 %ld46)
  %call50 = call ptr @axm_sb_finish(ptr %call49)
  %cast51 = ptrtoint ptr %call50 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast51)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld47)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast54)
  %call55 = call ptr @axm_fmt(ptr @axm_str_126, ptr %call48)
  call void @axm_trap(ptr %call55)
  unreachable
when_end45:
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a14
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load i64, ptr %a70
  %ld72 = load i64, ptr %a31
  %cmp73 = icmp eq i64 %ld71, %ld72
  %bin74 = xor i1 %cmp73, true
  br i1 %bin74, label %when_then75, label %when_end76
iter_exit65:
  %ld83 = load i64, ptr %a31
  %bin84 = add i64 %ld83, 1
  store i64 %bin84, ptr %a85
  store i64 1, ptr %a86
  br label %loop_header87
when_then75:
  %ld77 = load ptr, ptr %a57
  %ld78 = load ptr, ptr %a7
  %ld79 = load i64, ptr %a70
  %call80 = call i64 @axm_vec_at(ptr %ld78, i64 %ld79)
  call void @axm_vec_push(ptr %ld77, i64 %call80)
  br label %when_end76
when_end76:
  %ld81 = load i64, ptr %a62
  %bin82 = add i64 %ld81, 1
  store i64 %bin82, ptr %a62
  br label %iter_hdr63
loop_header87:
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a14
  %cmp90 = icmp eq i64 %ld88, %ld89
  br i1 %cmp90, label %then92, label %else93
then92:
  %ld95 = load i64, ptr %a86
  store i64 %ld95, ptr %a91
  br label %ifend94
else93:
  %ld96 = load i64, ptr %a85
  %bin97 = add i64 %ld96, 1
  %ld98 = load i64, ptr %a86
  %ld99 = load ptr, ptr %a7
  %ld100 = load i64, ptr %a85
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  %bin102 = mul i64 %ld98, %call101
  store i64 %bin97, ptr %a85
  store i64 %bin102, ptr %a86
  br label %loop_header87
ifend94:
  %ld103 = load i64, ptr %a91
  store i64 %ld103, ptr %a104
  br label %loop_exit105
loop_exit105:
  %ld106 = load i64, ptr %a104
  store i64 %ld106, ptr %a107
  store i64 0, ptr %a108
  store i64 1, ptr %a109
  br label %loop_header110
loop_header110:
  %ld111 = load i64, ptr %a108
  %ld112 = load i64, ptr %a31
  %cmp113 = icmp eq i64 %ld111, %ld112
  br i1 %cmp113, label %then115, label %else116
then115:
  %ld118 = load i64, ptr %a109
  store i64 %ld118, ptr %a114
  br label %ifend117
else116:
  %ld119 = load i64, ptr %a108
  %bin120 = add i64 %ld119, 1
  %ld121 = load i64, ptr %a109
  %ld122 = load ptr, ptr %a7
  %ld123 = load i64, ptr %a108
  %call124 = call i64 @axm_vec_at(ptr %ld122, i64 %ld123)
  %bin125 = mul i64 %ld121, %call124
  store i64 %bin120, ptr %a108
  store i64 %bin125, ptr %a109
  br label %loop_header110
ifend117:
  %ld126 = load i64, ptr %a114
  store i64 %ld126, ptr %a127
  br label %loop_exit128
loop_exit128:
  %ld129 = load i64, ptr %a127
  store i64 %ld129, ptr %a130
  %ld131 = load ptr, ptr %a7
  %ld132 = load i64, ptr %a31
  %call133 = call i64 @axm_vec_at(ptr %ld131, i64 %ld132)
  store i64 %call133, ptr %a134
  %ld135 = load i64, ptr %a134
  %cmp136 = icmp eq i64 %ld135, 0
  br i1 %cmp136, label %when_then137, label %when_end138
when_then137:
  call void @axm_trap(ptr @axm_str_128)
  unreachable
when_end138:
  %call139 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call139, label %then141, label %else142
then141:
  %ld144 = load ptr, ptr %a57
  %ld145 = load i1, ptr %a3
  br i1 %ld145, label %then147, label %else148
else142:
  %call159 = call ptr @axm_vec_new(i64 0)
  store ptr %call159, ptr %a160
  %ld161 = load i64, ptr %a130
  %ld162 = load i64, ptr %a107
  %bin163 = mul i64 %ld161, %ld162
  %call164 = call ptr @axm_range(i64 0, i64 %bin163, i64 1)
  store ptr %call164, ptr %a165
  %call166 = call i64 @axm_vec_len(ptr %call164)
  store i64 0, ptr %a167
  br label %iter_hdr168
ifend143:
  %ld275 = load ptr, ptr %a140
  ret ptr %ld275
then147:
  store i64 2, ptr %a146
  br label %ifend149
else148:
  store i64 3, ptr %a146
  br label %ifend149
ifend149:
  %ld150 = load i64, ptr %a146
  %ld151 = load ptr, ptr %a11
  %ld152 = load i64, ptr %a130
  %ld153 = load i64, ptr %a107
  %ld154 = load i64, ptr %a134
  %call155 = call ptr @axm_fn_cuda_f64_axis(i64 %ld150, ptr %ld151, i64 %ld152, i64 %ld153, i64 %ld154)
  %call156 = call ptr @axm_tuple_new(i64 2)
  %cast157 = ptrtoint ptr %ld144 to i64
  call void @axm_tuple_set(ptr %call156, i64 0, i64 %cast157)
  %cast158 = ptrtoint ptr %call155 to i64
  call void @axm_tuple_set(ptr %call156, i64 1, i64 %cast158)
  store ptr %call156, ptr %a140
  br label %ifend143
iter_hdr168:
  %ld171 = load i64, ptr %a167
  %cmp172 = icmp slt i64 %ld171, %call166
  br i1 %cmp172, label %iter_body169, label %iter_exit170
iter_body169:
  %ld173 = load ptr, ptr %a165
  %call174 = call i64 @axm_vec_at(ptr %ld173, i64 %ld171)
  store i64 %call174, ptr %a175
  %ld176 = load i64, ptr %a175
  %ld177 = load i64, ptr %a107
  %bin178 = srem i64 %ld176, %ld177
  %cmp179 = icmp slt i64 %ld177, 0
  %bin180 = sub i64 0, %ld177
  %sel181 = select i1 %cmp179, i64 %bin180, i64 %ld177
  %cmp182 = icmp slt i64 %bin178, 0
  %bin183 = add i64 %bin178, %sel181
  %sel184 = select i1 %cmp182, i64 %bin183, i64 %bin178
  %bin185 = sub i64 %ld176, %sel184
  %bin186 = sdiv i64 %bin185, %ld177
  store i64 %bin186, ptr %a187
  %ld188 = load i64, ptr %a175
  %ld189 = load i64, ptr %a107
  %bin190 = srem i64 %ld188, %ld189
  %cmp191 = icmp slt i64 %ld189, 0
  %bin192 = sub i64 0, %ld189
  %sel193 = select i1 %cmp191, i64 %bin192, i64 %ld189
  %cmp194 = icmp slt i64 %bin190, 0
  %bin195 = add i64 %bin190, %sel193
  %sel196 = select i1 %cmp194, i64 %bin195, i64 %bin190
  store i64 %sel196, ptr %a197
  %ld198 = load i64, ptr %a187
  %ld199 = load i64, ptr %a134
  %bin200 = mul i64 %ld198, %ld199
  %ld201 = load i64, ptr %a107
  %bin202 = mul i64 %bin200, %ld201
  store i64 %bin202, ptr %a203
  store i64 1, ptr %a204
  %ld205 = load ptr, ptr %a11
  %ld206 = load i64, ptr %a203
  %ld207 = load i64, ptr %a197
  %bin208 = add i64 %ld206, %ld207
  %call209 = call i64 @axm_vec_at(ptr %ld205, i64 %bin208)
  %cast210 = bitcast i64 %call209 to double
  store double %cast210, ptr %a211
  br label %loop_header212
iter_exit170:
  %ld270 = load ptr, ptr %a57
  %ld271 = load ptr, ptr %a160
  %call272 = call ptr @axm_tuple_new(i64 2)
  %cast273 = ptrtoint ptr %ld270 to i64
  call void @axm_tuple_set(ptr %call272, i64 0, i64 %cast273)
  %cast274 = ptrtoint ptr %ld271 to i64
  call void @axm_tuple_set(ptr %call272, i64 1, i64 %cast274)
  store ptr %call272, ptr %a140
  br label %ifend143
loop_header212:
  %ld213 = load i64, ptr %a204
  %ld214 = load i64, ptr %a134
  %cmp215 = icmp eq i64 %ld213, %ld214
  br i1 %cmp215, label %then217, label %else218
then217:
  %ld220 = load double, ptr %a211
  store double %ld220, ptr %a216
  br label %ifend219
else218:
  %ld221 = load ptr, ptr %a11
  %ld222 = load i64, ptr %a203
  %ld223 = load i64, ptr %a197
  %bin224 = add i64 %ld222, %ld223
  %ld225 = load i64, ptr %a204
  %ld226 = load i64, ptr %a107
  %bin227 = mul i64 %ld225, %ld226
  %bin228 = add i64 %bin224, %bin227
  %call229 = call i64 @axm_vec_at(ptr %ld221, i64 %bin228)
  %cast230 = bitcast i64 %call229 to double
  store double %cast230, ptr %a231
  %ld232 = load i64, ptr %a204
  %bin233 = add i64 %ld232, 1
  %ld234 = load i1, ptr %a3
  br i1 %ld234, label %then236, label %else237
ifend219:
  %ld260 = load double, ptr %a216
  store double %ld260, ptr %a261
  br label %loop_exit262
then236:
  %ld239 = load double, ptr %a231
  %ld240 = load double, ptr %a211
  %cmp241 = fcmp ogt double %ld239, %ld240
  br i1 %cmp241, label %then243, label %else244
else237:
  %ld249 = load double, ptr %a231
  %ld250 = load double, ptr %a211
  %cmp251 = fcmp olt double %ld249, %ld250
  br i1 %cmp251, label %then253, label %else254
ifend238:
  %ld259 = load double, ptr %a235
  store i64 %bin233, ptr %a204
  store double %ld259, ptr %a211
  br label %loop_header212
then243:
  %ld246 = load double, ptr %a231
  store double %ld246, ptr %a242
  br label %ifend245
else244:
  %ld247 = load double, ptr %a211
  store double %ld247, ptr %a242
  br label %ifend245
ifend245:
  %ld248 = load double, ptr %a242
  store double %ld248, ptr %a235
  br label %ifend238
then253:
  %ld256 = load double, ptr %a231
  store double %ld256, ptr %a252
  br label %ifend255
else254:
  %ld257 = load double, ptr %a211
  store double %ld257, ptr %a252
  br label %ifend255
ifend255:
  %ld258 = load double, ptr %a252
  store double %ld258, ptr %a235
  br label %ifend238
loop_exit262:
  %ld263 = load double, ptr %a261
  store double %ld263, ptr %a264
  %ld265 = load ptr, ptr %a160
  %ld266 = load double, ptr %a264
  %cast267 = bitcast double %ld266 to i64
  call void @axm_vec_push(ptr %ld265, i64 %cast267)
  %ld268 = load i64, ptr %a167
  %bin269 = add i64 %ld268, 1
  store i64 %bin269, ptr %a167
  br label %iter_hdr168
}


define internal ptr @axm_fn_tensor_f64_slice(ptr %p0, ptr %p1, ptr %p2) {
entry:
  %a156 = alloca ptr
  %a146 = alloca i64
  %a130 = alloca ptr
  %a125 = alloca i64
  %a124 = alloca ptr
  %a122 = alloca i64
  %a119 = alloca ptr
  %a116 = alloca i64
  %a113 = alloca i64
  %a96 = alloca i64
  %a91 = alloca i64
  %a90 = alloca i64
  %a61 = alloca i1
  %a60 = alloca i64
  %a56 = alloca i64
  %a52 = alloca i64
  %a48 = alloca i64
  %a40 = alloca i64
  %a38 = alloca ptr
  %a35 = alloca ptr
  %a33 = alloca ptr
  %a31 = alloca ptr
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %ld17 = load i64, ptr %a14
  %cmp18 = icmp eq i64 %call16, %ld17
  %bin19 = xor i1 %cmp18, true
  br i1 %bin19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap(ptr @axm_str_129)
  unreachable
when_end21:
  %ld22 = load ptr, ptr %a3
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %ld24 = load i64, ptr %a14
  %cmp25 = icmp eq i64 %call23, %ld24
  %bin26 = xor i1 %cmp25, true
  br i1 %bin26, label %when_then27, label %when_end28
when_then27:
  call void @axm_trap(ptr @axm_str_130)
  unreachable
when_end28:
  %ld29 = load ptr, ptr %a7
  %call30 = call ptr @axm_fn_tensor_shape_strides(ptr %ld29)
  store ptr %call30, ptr %a31
  %call32 = call ptr @axm_vec_new(i64 0)
  store ptr %call32, ptr %a33
  %call34 = call ptr @axm_vec_new(i64 0)
  store ptr %call34, ptr %a35
  %ld36 = load i64, ptr %a14
  %call37 = call ptr @axm_range(i64 0, i64 %ld36, i64 1)
  store ptr %call37, ptr %a38
  %call39 = call i64 @axm_vec_len(ptr %call37)
  store i64 0, ptr %a40
  br label %iter_hdr41
iter_hdr41:
  %ld44 = load i64, ptr %a40
  %cmp45 = icmp slt i64 %ld44, %call39
  br i1 %cmp45, label %iter_body42, label %iter_exit43
iter_body42:
  %ld46 = load ptr, ptr %a38
  %call47 = call i64 @axm_vec_at(ptr %ld46, i64 %ld44)
  store i64 %call47, ptr %a48
  %ld49 = load ptr, ptr %a2
  %ld50 = load i64, ptr %a48
  %call51 = call i64 @axm_vec_at(ptr %ld49, i64 %ld50)
  store i64 %call51, ptr %a52
  %ld53 = load ptr, ptr %a3
  %ld54 = load i64, ptr %a48
  %call55 = call i64 @axm_vec_at(ptr %ld53, i64 %ld54)
  store i64 %call55, ptr %a56
  %ld57 = load ptr, ptr %a7
  %ld58 = load i64, ptr %a48
  %call59 = call i64 @axm_vec_at(ptr %ld57, i64 %ld58)
  store i64 %call59, ptr %a60
  %ld63 = load i64, ptr %a52
  %call64 = call i32 @axm_cmp_i64(i64 %ld63, i64 0)
  %cmp65 = icmp eq i32 %call64, 0
  br i1 %cmp65, label %logic_short67, label %logic_next66
iter_exit43:
  store i64 0, ptr %a90
  store i64 0, ptr %a91
  br label %loop_header92
logic_end62:
  %ld79 = load i1, ptr %a61
  br i1 %ld79, label %when_then80, label %when_end81
logic_next66:
  %ld68 = load i64, ptr %a56
  %call69 = call i32 @axm_cmp_i64(i64 %ld68, i64 0)
  %cmp70 = icmp eq i32 %call69, 0
  br i1 %cmp70, label %logic_short72, label %logic_next71
logic_short67:
  store i1 true, ptr %a61
  br label %logic_end62
logic_next71:
  %ld73 = load i64, ptr %a52
  %ld74 = load i64, ptr %a56
  %bin75 = add i64 %ld73, %ld74
  %ld76 = load i64, ptr %a60
  %call77 = call i32 @axm_cmp_i64(i64 %bin75, i64 %ld76)
  %cmp78 = icmp eq i32 %call77, 2
  store i1 %cmp78, ptr %a61
  br label %logic_end62
logic_short72:
  store i1 true, ptr %a61
  br label %logic_end62
when_then80:
  call void @axm_trap(ptr @axm_str_131)
  unreachable
when_end81:
  %ld82 = load ptr, ptr %a33
  %ld83 = load i64, ptr %a56
  call void @axm_vec_push(ptr %ld82, i64 %ld83)
  %ld84 = load ptr, ptr %a35
  %ld85 = load ptr, ptr %a31
  %ld86 = load i64, ptr %a48
  %call87 = call i64 @axm_vec_at(ptr %ld85, i64 %ld86)
  call void @axm_vec_push(ptr %ld84, i64 %call87)
  %ld88 = load i64, ptr %a40
  %bin89 = add i64 %ld88, 1
  store i64 %bin89, ptr %a40
  br label %iter_hdr41
loop_header92:
  %ld93 = load i64, ptr %a90
  %ld94 = load i64, ptr %a14
  %cmp95 = icmp eq i64 %ld93, %ld94
  br i1 %cmp95, label %then97, label %else98
then97:
  %ld100 = load i64, ptr %a91
  store i64 %ld100, ptr %a96
  br label %ifend99
else98:
  %ld101 = load i64, ptr %a90
  %bin102 = add i64 %ld101, 1
  %ld103 = load i64, ptr %a91
  %ld104 = load ptr, ptr %a2
  %ld105 = load i64, ptr %a90
  %call106 = call i64 @axm_vec_at(ptr %ld104, i64 %ld105)
  %ld107 = load ptr, ptr %a31
  %ld108 = load i64, ptr %a90
  %call109 = call i64 @axm_vec_at(ptr %ld107, i64 %ld108)
  %bin110 = mul i64 %call106, %call109
  %bin111 = add i64 %ld103, %bin110
  store i64 %bin102, ptr %a90
  store i64 %bin111, ptr %a91
  br label %loop_header92
ifend99:
  %ld112 = load i64, ptr %a96
  store i64 %ld112, ptr %a113
  br label %loop_exit114
loop_exit114:
  %ld115 = load i64, ptr %a113
  store i64 %ld115, ptr %a116
  %ld117 = load ptr, ptr %a33
  %call118 = call ptr @axm_fn_tensor_shape_strides(ptr %ld117)
  store ptr %call118, ptr %a119
  %ld120 = load ptr, ptr %a33
  %call121 = call i64 @axm_fn_tensor_shape_size(ptr %ld120)
  store i64 %call121, ptr %a122
  %call123 = call ptr @axm_vec_new(i64 0)
  store ptr %call123, ptr %a124
  store i64 0, ptr %a125
  br label %loop_header126
loop_header126:
  %ld127 = load i64, ptr %a125
  %ld128 = load i64, ptr %a122
  %cmp129 = icmp eq i64 %ld127, %ld128
  br i1 %cmp129, label %then131, label %else132
then131:
  %ld134 = load ptr, ptr %a33
  %ld135 = load ptr, ptr %a124
  %call136 = call ptr @axm_tuple_new(i64 2)
  %cast137 = ptrtoint ptr %ld134 to i64
  call void @axm_tuple_set(ptr %call136, i64 0, i64 %cast137)
  %cast138 = ptrtoint ptr %ld135 to i64
  call void @axm_tuple_set(ptr %call136, i64 1, i64 %cast138)
  store ptr %call136, ptr %a130
  br label %ifend133
else132:
  %ld139 = load i64, ptr %a116
  %ld140 = load ptr, ptr %a35
  %ld141 = load ptr, ptr %a33
  %ld142 = load ptr, ptr %a119
  %ld143 = load i64, ptr %a125
  %call144 = call i64 @axm_fn_tensor_flat_offset(ptr %ld140, ptr %ld141, ptr %ld142, i64 %ld143)
  %bin145 = add i64 %ld139, %call144
  store i64 %bin145, ptr %a146
  %ld147 = load ptr, ptr %a124
  %ld148 = load ptr, ptr %a11
  %ld149 = load i64, ptr %a146
  %call150 = call i64 @axm_vec_at(ptr %ld148, i64 %ld149)
  %cast151 = bitcast i64 %call150 to double
  %cast152 = bitcast double %cast151 to i64
  call void @axm_vec_push(ptr %ld147, i64 %cast152)
  %ld153 = load i64, ptr %a125
  %bin154 = add i64 %ld153, 1
  store i64 %bin154, ptr %a125
  br label %loop_header126
ifend133:
  %ld155 = load ptr, ptr %a130
  store ptr %ld155, ptr %a156
  br label %loop_exit157
loop_exit157:
  %ld158 = load ptr, ptr %a156
  ret ptr %ld158
}


define internal ptr @axm_fn_tensor_f64_row(ptr %p0, i64 %p1) {
entry:
  %a65 = alloca i64
  %a57 = alloca i64
  %a55 = alloca ptr
  %a49 = alloca ptr
  %a47 = alloca ptr
  %a45 = alloca ptr
  %a30 = alloca i1
  %a29 = alloca i64
  %a20 = alloca i64
  %a16 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %cmp11 = icmp eq i64 %ld10, 0
  br i1 %cmp11, label %when_then12, label %when_end13
when_then12:
  call void @axm_trap(ptr @axm_str_132)
  unreachable
when_end13:
  %ld14 = load ptr, ptr %a6
  %call15 = call i64 @axm_vec_at(ptr %ld14, i64 0)
  store i64 %call15, ptr %a16
  %ld17 = load i64, ptr %a2
  %call18 = call i32 @axm_cmp_i64(i64 %ld17, i64 0)
  %cmp19 = icmp eq i32 %call18, 0
  br i1 %cmp19, label %then21, label %else22
then21:
  %ld24 = load i64, ptr %a2
  %ld25 = load i64, ptr %a16
  %bin26 = add i64 %ld24, %ld25
  store i64 %bin26, ptr %a20
  br label %ifend23
else22:
  %ld27 = load i64, ptr %a2
  store i64 %ld27, ptr %a20
  br label %ifend23
ifend23:
  %ld28 = load i64, ptr %a20
  store i64 %ld28, ptr %a29
  %ld32 = load i64, ptr %a29
  %call33 = call i32 @axm_cmp_i64(i64 %ld32, i64 0)
  %cmp34 = icmp eq i32 %call33, 0
  br i1 %cmp34, label %logic_short36, label %logic_next35
logic_end31:
  %ld41 = load i1, ptr %a30
  br i1 %ld41, label %when_then42, label %when_end43
logic_next35:
  %ld37 = load i64, ptr %a29
  %ld38 = load i64, ptr %a16
  %call39 = call i32 @axm_cmp_i64(i64 %ld37, i64 %ld38)
  %cmp40 = icmp ne i32 %call39, 0
  store i1 %cmp40, ptr %a30
  br label %logic_end31
logic_short36:
  store i1 true, ptr %a30
  br label %logic_end31
when_then42:
  call void @axm_trap(ptr @axm_str_133)
  unreachable
when_end43:
  %call44 = call ptr @axm_vec_new(i64 0)
  store ptr %call44, ptr %a45
  %call46 = call ptr @axm_vec_new(i64 0)
  store ptr %call46, ptr %a47
  %call48 = call ptr @axm_vec_new(i64 0)
  store ptr %call48, ptr %a49
  %ld50 = load ptr, ptr %a45
  %ld51 = load i64, ptr %a29
  call void @axm_vec_push(ptr %ld50, i64 %ld51)
  %ld52 = load ptr, ptr %a47
  call void @axm_vec_push(ptr %ld52, i64 1)
  %ld53 = load i64, ptr %a9
  %call54 = call ptr @axm_range(i64 1, i64 %ld53, i64 1)
  store ptr %call54, ptr %a55
  %call56 = call i64 @axm_vec_len(ptr %call54)
  store i64 0, ptr %a57
  br label %iter_hdr58
iter_hdr58:
  %ld61 = load i64, ptr %a57
  %cmp62 = icmp slt i64 %ld61, %call56
  br i1 %cmp62, label %iter_body59, label %iter_exit60
iter_body59:
  %ld63 = load ptr, ptr %a55
  %call64 = call i64 @axm_vec_at(ptr %ld63, i64 %ld61)
  store i64 %call64, ptr %a65
  %ld66 = load ptr, ptr %a45
  call void @axm_vec_push(ptr %ld66, i64 0)
  %ld67 = load ptr, ptr %a47
  %ld68 = load ptr, ptr %a6
  %ld69 = load i64, ptr %a65
  %call70 = call i64 @axm_vec_at(ptr %ld68, i64 %ld69)
  call void @axm_vec_push(ptr %ld67, i64 %call70)
  %ld71 = load ptr, ptr %a49
  %ld72 = load ptr, ptr %a6
  %ld73 = load i64, ptr %a65
  %call74 = call i64 @axm_vec_at(ptr %ld72, i64 %ld73)
  call void @axm_vec_push(ptr %ld71, i64 %call74)
  %ld75 = load i64, ptr %a57
  %bin76 = add i64 %ld75, 1
  store i64 %bin76, ptr %a57
  br label %iter_hdr58
iter_exit60:
  %ld77 = load ptr, ptr %a1
  %ld78 = load ptr, ptr %a45
  %ld79 = load ptr, ptr %a47
  %call80 = call ptr @axm_fn_tensor_f64_slice(ptr %ld77, ptr %ld78, ptr %ld79)
  %ld81 = load ptr, ptr %a49
  %call82 = call ptr @axm_fn_tensor_f64_reshape(ptr %call80, ptr %ld81)
  ret ptr %call82
}


define internal double @axm_fn_tensor_f64_at(ptr %p0, ptr %p1) {
entry:
  %a79 = alloca i64
  %a76 = alloca i64
  %a52 = alloca i1
  %a51 = alloca i64
  %a42 = alloca i64
  %a38 = alloca i64
  %a34 = alloca i64
  %a26 = alloca i64
  %a21 = alloca i64
  %a20 = alloca i64
  %a19 = alloca ptr
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a2
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  %ld12 = load i64, ptr %a9
  %cmp13 = icmp eq i64 %call11, %ld12
  %bin14 = xor i1 %cmp13, true
  br i1 %bin14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap(ptr @axm_str_134)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a6
  %call18 = call ptr @axm_fn_tensor_shape_strides(ptr %ld17)
  store ptr %call18, ptr %a19
  store i64 0, ptr %a20
  store i64 0, ptr %a21
  br label %loop_header22
loop_header22:
  %ld23 = load i64, ptr %a20
  %ld24 = load i64, ptr %a9
  %cmp25 = icmp eq i64 %ld23, %ld24
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a21
  store i64 %ld30, ptr %a26
  br label %ifend29
else28:
  %ld31 = load ptr, ptr %a6
  %ld32 = load i64, ptr %a20
  %call33 = call i64 @axm_vec_at(ptr %ld31, i64 %ld32)
  store i64 %call33, ptr %a34
  %ld35 = load ptr, ptr %a2
  %ld36 = load i64, ptr %a20
  %call37 = call i64 @axm_vec_at(ptr %ld35, i64 %ld36)
  store i64 %call37, ptr %a38
  %ld39 = load i64, ptr %a38
  %call40 = call i32 @axm_cmp_i64(i64 %ld39, i64 0)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %then43, label %else44
ifend29:
  %ld75 = load i64, ptr %a26
  store i64 %ld75, ptr %a76
  br label %loop_exit77
then43:
  %ld46 = load i64, ptr %a38
  %ld47 = load i64, ptr %a34
  %bin48 = add i64 %ld46, %ld47
  store i64 %bin48, ptr %a42
  br label %ifend45
else44:
  %ld49 = load i64, ptr %a38
  store i64 %ld49, ptr %a42
  br label %ifend45
ifend45:
  %ld50 = load i64, ptr %a42
  store i64 %ld50, ptr %a51
  %ld54 = load i64, ptr %a51
  %call55 = call i32 @axm_cmp_i64(i64 %ld54, i64 0)
  %cmp56 = icmp eq i32 %call55, 0
  br i1 %cmp56, label %logic_short58, label %logic_next57
logic_end53:
  %ld63 = load i1, ptr %a52
  br i1 %ld63, label %when_then64, label %when_end65
logic_next57:
  %ld59 = load i64, ptr %a51
  %ld60 = load i64, ptr %a34
  %call61 = call i32 @axm_cmp_i64(i64 %ld59, i64 %ld60)
  %cmp62 = icmp ne i32 %call61, 0
  store i1 %cmp62, ptr %a52
  br label %logic_end53
logic_short58:
  store i1 true, ptr %a52
  br label %logic_end53
when_then64:
  call void @axm_trap(ptr @axm_str_135)
  unreachable
when_end65:
  %ld66 = load i64, ptr %a20
  %bin67 = add i64 %ld66, 1
  %ld68 = load i64, ptr %a21
  %ld69 = load i64, ptr %a51
  %ld70 = load ptr, ptr %a19
  %ld71 = load i64, ptr %a20
  %call72 = call i64 @axm_vec_at(ptr %ld70, i64 %ld71)
  %bin73 = mul i64 %ld69, %call72
  %bin74 = add i64 %ld68, %bin73
  store i64 %bin67, ptr %a20
  store i64 %bin74, ptr %a21
  br label %loop_header22
loop_exit77:
  %ld78 = load i64, ptr %a76
  store i64 %ld78, ptr %a79
  %ld80 = load ptr, ptr %a1
  %call81 = call i64 @axm_tuple_get(ptr %ld80, i64 1)
  %cast82 = inttoptr i64 %call81 to ptr
  %ld83 = load i64, ptr %a79
  %call84 = call i64 @axm_vec_at(ptr %cast82, i64 %ld83)
  %cast85 = bitcast i64 %call84 to double
  ret double %cast85
}


define internal ptr @axm_fn_tensor_f64_concat(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a232 = alloca ptr
  %a201 = alloca double
  %a195 = alloca i64
  %a188 = alloca i64
  %a181 = alloca i64
  %a149 = alloca ptr
  %a144 = alloca i64
  %a143 = alloca ptr
  %a141 = alloca i64
  %a137 = alloca i64
  %a134 = alloca ptr
  %a131 = alloca ptr
  %a128 = alloca ptr
  %a109 = alloca i64
  %a86 = alloca i1
  %a85 = alloca i64
  %a77 = alloca i64
  %a75 = alloca ptr
  %a72 = alloca ptr
  %a47 = alloca i1
  %a46 = alloca i64
  %a37 = alloca i64
  %a22 = alloca i64
  %a19 = alloca ptr
  %a15 = alloca ptr
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a1
  %call13 = call i64 @axm_tuple_get(ptr %ld12, i64 1)
  %cast14 = inttoptr i64 %call13 to ptr
  store ptr %cast14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_tuple_get(ptr %ld16, i64 1)
  %cast18 = inttoptr i64 %call17 to ptr
  store ptr %cast18, ptr %a19
  %ld20 = load ptr, ptr %a7
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  store i64 %call21, ptr %a22
  %ld23 = load i64, ptr %a22
  %ld24 = load ptr, ptr %a11
  %call25 = call i64 @axm_vec_len(ptr %ld24)
  %cmp26 = icmp eq i64 %ld23, %call25
  %bin27 = xor i1 %cmp26, true
  br i1 %bin27, label %when_then28, label %when_end29
when_then28:
  call void @axm_trap(ptr @axm_str_136)
  unreachable
when_end29:
  %ld30 = load i64, ptr %a22
  %cmp31 = icmp eq i64 %ld30, 0
  br i1 %cmp31, label %when_then32, label %when_end33
when_then32:
  call void @axm_trap(ptr @axm_str_137)
  unreachable
when_end33:
  %ld34 = load i64, ptr %a3
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %then38, label %else39
then38:
  %ld41 = load i64, ptr %a3
  %ld42 = load i64, ptr %a22
  %bin43 = add i64 %ld41, %ld42
  store i64 %bin43, ptr %a37
  br label %ifend40
else39:
  %ld44 = load i64, ptr %a3
  store i64 %ld44, ptr %a37
  br label %ifend40
ifend40:
  %ld45 = load i64, ptr %a37
  store i64 %ld45, ptr %a46
  %ld49 = load i64, ptr %a46
  %call50 = call i32 @axm_cmp_i64(i64 %ld49, i64 0)
  %cmp51 = icmp eq i32 %call50, 0
  br i1 %cmp51, label %logic_short53, label %logic_next52
logic_end48:
  %ld58 = load i1, ptr %a47
  br i1 %ld58, label %when_then59, label %when_end60
logic_next52:
  %ld54 = load i64, ptr %a46
  %ld55 = load i64, ptr %a22
  %call56 = call i32 @axm_cmp_i64(i64 %ld54, i64 %ld55)
  %cmp57 = icmp ne i32 %call56, 0
  store i1 %cmp57, ptr %a47
  br label %logic_end48
logic_short53:
  store i1 true, ptr %a47
  br label %logic_end48
when_then59:
  %ld61 = load i64, ptr %a3
  %ld62 = load i64, ptr %a22
  %call63 = call ptr @axm_vec_new(i64 0)
  %call64 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call64, i64 %ld61)
  %call65 = call ptr @axm_sb_finish(ptr %call64)
  %cast66 = ptrtoint ptr %call65 to i64
  call void @axm_vec_push(ptr %call63, i64 %cast66)
  %call67 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call67, i64 %ld62)
  %call68 = call ptr @axm_sb_finish(ptr %call67)
  %cast69 = ptrtoint ptr %call68 to i64
  call void @axm_vec_push(ptr %call63, i64 %cast69)
  %call70 = call ptr @axm_fmt(ptr @axm_str_138, ptr %call63)
  call void @axm_trap(ptr %call70)
  unreachable
when_end60:
  %call71 = call ptr @axm_vec_new(i64 0)
  store ptr %call71, ptr %a72
  %ld73 = load i64, ptr %a22
  %call74 = call ptr @axm_range(i64 0, i64 %ld73, i64 1)
  store ptr %call74, ptr %a75
  %call76 = call i64 @axm_vec_len(ptr %call74)
  store i64 0, ptr %a77
  br label %iter_hdr78
iter_hdr78:
  %ld81 = load i64, ptr %a77
  %cmp82 = icmp slt i64 %ld81, %call76
  br i1 %cmp82, label %iter_body79, label %iter_exit80
iter_body79:
  %ld83 = load ptr, ptr %a75
  %call84 = call i64 @axm_vec_at(ptr %ld83, i64 %ld81)
  store i64 %call84, ptr %a85
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a46
  %cmp90 = icmp eq i64 %ld88, %ld89
  %bin91 = xor i1 %cmp90, true
  br i1 %bin91, label %logic_next92, label %logic_short93
iter_exit80:
  %ld126 = load ptr, ptr %a7
  %call127 = call ptr @axm_fn_tensor_shape_strides(ptr %ld126)
  store ptr %call127, ptr %a128
  %ld129 = load ptr, ptr %a11
  %call130 = call ptr @axm_fn_tensor_shape_strides(ptr %ld129)
  store ptr %call130, ptr %a131
  %ld132 = load ptr, ptr %a72
  %call133 = call ptr @axm_fn_tensor_shape_strides(ptr %ld132)
  store ptr %call133, ptr %a134
  %ld135 = load ptr, ptr %a72
  %call136 = call i64 @axm_fn_tensor_shape_size(ptr %ld135)
  store i64 %call136, ptr %a137
  %ld138 = load ptr, ptr %a7
  %ld139 = load i64, ptr %a46
  %call140 = call i64 @axm_vec_at(ptr %ld138, i64 %ld139)
  store i64 %call140, ptr %a141
  %call142 = call ptr @axm_vec_new(i64 0)
  store ptr %call142, ptr %a143
  store i64 0, ptr %a144
  br label %loop_header145
logic_end87:
  %ld102 = load i1, ptr %a86
  br i1 %ld102, label %when_then103, label %when_end104
logic_next92:
  %ld94 = load ptr, ptr %a7
  %ld95 = load i64, ptr %a85
  %call96 = call i64 @axm_vec_at(ptr %ld94, i64 %ld95)
  %ld97 = load ptr, ptr %a11
  %ld98 = load i64, ptr %a85
  %call99 = call i64 @axm_vec_at(ptr %ld97, i64 %ld98)
  %cmp100 = icmp eq i64 %call96, %call99
  %bin101 = xor i1 %cmp100, true
  store i1 %bin101, ptr %a86
  br label %logic_end87
logic_short93:
  store i1 false, ptr %a86
  br label %logic_end87
when_then103:
  call void @axm_trap(ptr @axm_str_139)
  unreachable
when_end104:
  %ld105 = load ptr, ptr %a72
  %ld106 = load i64, ptr %a85
  %ld107 = load i64, ptr %a46
  %cmp108 = icmp eq i64 %ld106, %ld107
  br i1 %cmp108, label %then110, label %else111
then110:
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a85
  %call115 = call i64 @axm_vec_at(ptr %ld113, i64 %ld114)
  %ld116 = load ptr, ptr %a11
  %ld117 = load i64, ptr %a85
  %call118 = call i64 @axm_vec_at(ptr %ld116, i64 %ld117)
  %bin119 = add i64 %call115, %call118
  store i64 %bin119, ptr %a109
  br label %ifend112
else111:
  %ld120 = load ptr, ptr %a7
  %ld121 = load i64, ptr %a85
  %call122 = call i64 @axm_vec_at(ptr %ld120, i64 %ld121)
  store i64 %call122, ptr %a109
  br label %ifend112
ifend112:
  %ld123 = load i64, ptr %a109
  call void @axm_vec_push(ptr %ld105, i64 %ld123)
  %ld124 = load i64, ptr %a77
  %bin125 = add i64 %ld124, 1
  store i64 %bin125, ptr %a77
  br label %iter_hdr78
loop_header145:
  %ld146 = load i64, ptr %a144
  %ld147 = load i64, ptr %a137
  %cmp148 = icmp eq i64 %ld146, %ld147
  br i1 %cmp148, label %then150, label %else151
then150:
  %ld153 = load ptr, ptr %a72
  %ld154 = load ptr, ptr %a143
  %call155 = call ptr @axm_tuple_new(i64 2)
  %cast156 = ptrtoint ptr %ld153 to i64
  call void @axm_tuple_set(ptr %call155, i64 0, i64 %cast156)
  %cast157 = ptrtoint ptr %ld154 to i64
  call void @axm_tuple_set(ptr %call155, i64 1, i64 %cast157)
  store ptr %call155, ptr %a149
  br label %ifend152
else151:
  %ld158 = load i64, ptr %a144
  %ld159 = load ptr, ptr %a134
  %ld160 = load i64, ptr %a46
  %call161 = call i64 @axm_vec_at(ptr %ld159, i64 %ld160)
  %bin162 = srem i64 %ld158, %call161
  %cmp163 = icmp slt i64 %call161, 0
  %bin164 = sub i64 0, %call161
  %sel165 = select i1 %cmp163, i64 %bin164, i64 %call161
  %cmp166 = icmp slt i64 %bin162, 0
  %bin167 = add i64 %bin162, %sel165
  %sel168 = select i1 %cmp166, i64 %bin167, i64 %bin162
  %bin169 = sub i64 %ld158, %sel168
  %bin170 = sdiv i64 %bin169, %call161
  %ld171 = load ptr, ptr %a72
  %ld172 = load i64, ptr %a46
  %call173 = call i64 @axm_vec_at(ptr %ld171, i64 %ld172)
  %bin174 = srem i64 %bin170, %call173
  %cmp175 = icmp slt i64 %call173, 0
  %bin176 = sub i64 0, %call173
  %sel177 = select i1 %cmp175, i64 %bin176, i64 %call173
  %cmp178 = icmp slt i64 %bin174, 0
  %bin179 = add i64 %bin174, %sel177
  %sel180 = select i1 %cmp178, i64 %bin179, i64 %bin174
  store i64 %sel180, ptr %a181
  %ld182 = load ptr, ptr %a128
  %ld183 = load ptr, ptr %a72
  %ld184 = load ptr, ptr %a134
  %ld185 = load i64, ptr %a144
  %ld186 = load i64, ptr %a46
  %call187 = call i64 @axm_fn_tensor_concat_base(ptr %ld182, ptr %ld183, ptr %ld184, i64 %ld185, i64 %ld186)
  store i64 %call187, ptr %a188
  %ld189 = load ptr, ptr %a131
  %ld190 = load ptr, ptr %a72
  %ld191 = load ptr, ptr %a134
  %ld192 = load i64, ptr %a144
  %ld193 = load i64, ptr %a46
  %call194 = call i64 @axm_fn_tensor_concat_base(ptr %ld189, ptr %ld190, ptr %ld191, i64 %ld192, i64 %ld193)
  store i64 %call194, ptr %a195
  %ld196 = load ptr, ptr %a143
  %ld197 = load i64, ptr %a181
  %ld198 = load i64, ptr %a141
  %call199 = call i32 @axm_cmp_i64(i64 %ld197, i64 %ld198)
  %cmp200 = icmp eq i32 %call199, 0
  br i1 %cmp200, label %then202, label %else203
ifend152:
  %ld231 = load ptr, ptr %a149
  store ptr %ld231, ptr %a232
  br label %loop_exit233
then202:
  %ld205 = load ptr, ptr %a15
  %ld206 = load i64, ptr %a188
  %ld207 = load i64, ptr %a181
  %ld208 = load ptr, ptr %a128
  %ld209 = load i64, ptr %a46
  %call210 = call i64 @axm_vec_at(ptr %ld208, i64 %ld209)
  %bin211 = mul i64 %ld207, %call210
  %bin212 = add i64 %ld206, %bin211
  %call213 = call i64 @axm_vec_at(ptr %ld205, i64 %bin212)
  %cast214 = bitcast i64 %call213 to double
  store double %cast214, ptr %a201
  br label %ifend204
else203:
  %ld215 = load ptr, ptr %a19
  %ld216 = load i64, ptr %a195
  %ld217 = load i64, ptr %a181
  %ld218 = load i64, ptr %a141
  %bin219 = sub i64 %ld217, %ld218
  %ld220 = load ptr, ptr %a131
  %ld221 = load i64, ptr %a46
  %call222 = call i64 @axm_vec_at(ptr %ld220, i64 %ld221)
  %bin223 = mul i64 %bin219, %call222
  %bin224 = add i64 %ld216, %bin223
  %call225 = call i64 @axm_vec_at(ptr %ld215, i64 %bin224)
  %cast226 = bitcast i64 %call225 to double
  store double %cast226, ptr %a201
  br label %ifend204
ifend204:
  %ld227 = load double, ptr %a201
  %cast228 = bitcast double %ld227 to i64
  call void @axm_vec_push(ptr %ld196, i64 %cast228)
  %ld229 = load i64, ptr %a144
  %bin230 = add i64 %ld229, 1
  store i64 %bin230, ptr %a144
  br label %loop_header145
loop_exit233:
  %ld234 = load ptr, ptr %a232
  ret ptr %ld234
}


define internal ptr @axm_fn_tensor_f64_softmax(ptr %p0) {
entry:
  %a173 = alloca i64
  %a165 = alloca i64
  %a163 = alloca ptr
  %a160 = alloca double
  %a157 = alloca double
  %a144 = alloca double
  %a130 = alloca double
  %a125 = alloca double
  %a124 = alloca i64
  %a123 = alloca double
  %a120 = alloca double
  %a112 = alloca double
  %a106 = alloca double
  %a95 = alloca double
  %a90 = alloca double
  %a85 = alloca i64
  %a84 = alloca i64
  %a80 = alloca i64
  %a72 = alloca i64
  %a70 = alloca ptr
  %a67 = alloca ptr
  %a51 = alloca ptr
  %a45 = alloca i64
  %a30 = alloca i64
  %a17 = alloca i64
  %a12 = alloca i64
  %a9 = alloca ptr
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  %cast8 = inttoptr i64 %call7 to ptr
  store ptr %cast8, ptr %a9
  %ld10 = load ptr, ptr %a5
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load ptr, ptr %a1
  %call14 = call i64 @axm_tuple_get(ptr %ld13, i64 1)
  %cast15 = inttoptr i64 %call14 to ptr
  %call16 = call i64 @axm_vec_len(ptr %cast15)
  store i64 %call16, ptr %a17
  %ld18 = load i64, ptr %a12
  %cmp19 = icmp eq i64 %ld18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap(ptr @axm_str_140)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a17
  %cmp23 = icmp eq i64 %ld22, 0
  br i1 %cmp23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap(ptr @axm_str_141)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a5
  %ld27 = load i64, ptr %a12
  %bin28 = sub i64 %ld27, 1
  %call29 = call i64 @axm_vec_at(ptr %ld26, i64 %bin28)
  store i64 %call29, ptr %a30
  %ld31 = load i64, ptr %a17
  %ld32 = load ptr, ptr %a5
  %ld33 = load i64, ptr %a12
  %bin34 = sub i64 %ld33, 1
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %bin34)
  %bin36 = srem i64 %ld31, %call35
  %cmp37 = icmp slt i64 %call35, 0
  %bin38 = sub i64 0, %call35
  %sel39 = select i1 %cmp37, i64 %bin38, i64 %call35
  %cmp40 = icmp slt i64 %bin36, 0
  %bin41 = add i64 %bin36, %sel39
  %sel42 = select i1 %cmp40, i64 %bin41, i64 %bin36
  %bin43 = sub i64 %ld31, %sel42
  %bin44 = sdiv i64 %bin43, %call35
  store i64 %bin44, ptr %a45
  %ld46 = load i64, ptr %a30
  %cmp47 = icmp eq i64 %ld46, 0
  br i1 %cmp47, label %when_then48, label %when_end49
when_then48:
  call void @axm_trap(ptr @axm_str_142)
  unreachable
when_end49:
  %call50 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call50, label %then52, label %else53
then52:
  %ld55 = load ptr, ptr %a5
  %call56 = call ptr @axm_fn_tensor_shape_copy(ptr %ld55)
  %ld57 = load ptr, ptr %a9
  %ld58 = load i64, ptr %a45
  %ld59 = load i64, ptr %a30
  %call60 = call ptr @axm_fn_cuda_f64_softmax(ptr %ld57, i64 %ld58, i64 %ld59)
  %call61 = call ptr @axm_tuple_new(i64 2)
  %cast62 = ptrtoint ptr %call56 to i64
  call void @axm_tuple_set(ptr %call61, i64 0, i64 %cast62)
  %cast63 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call61, i64 1, i64 %cast63)
  store ptr %call61, ptr %a51
  br label %ifend54
else53:
  %ld64 = load i64, ptr %a17
  %cast65 = bitcast double 0.0 to i64
  %call66 = call ptr @axm_vec_fill(i64 %ld64, i64 %cast65)
  store ptr %call66, ptr %a67
  %ld68 = load i64, ptr %a45
  %call69 = call ptr @axm_range(i64 0, i64 %ld68, i64 1)
  store ptr %call69, ptr %a70
  %call71 = call i64 @axm_vec_len(ptr %call69)
  store i64 0, ptr %a72
  br label %iter_hdr73
ifend54:
  %ld197 = load ptr, ptr %a51
  ret ptr %ld197
iter_hdr73:
  %ld76 = load i64, ptr %a72
  %cmp77 = icmp slt i64 %ld76, %call71
  br i1 %cmp77, label %iter_body74, label %iter_exit75
iter_body74:
  %ld78 = load ptr, ptr %a70
  %call79 = call i64 @axm_vec_at(ptr %ld78, i64 %ld76)
  store i64 %call79, ptr %a80
  %ld81 = load i64, ptr %a80
  %ld82 = load i64, ptr %a30
  %bin83 = mul i64 %ld81, %ld82
  store i64 %bin83, ptr %a84
  store i64 1, ptr %a85
  %ld86 = load ptr, ptr %a9
  %ld87 = load i64, ptr %a84
  %call88 = call i64 @axm_vec_at(ptr %ld86, i64 %ld87)
  %cast89 = bitcast i64 %call88 to double
  store double %cast89, ptr %a90
  br label %loop_header91
iter_exit75:
  %ld191 = load ptr, ptr %a5
  %call192 = call ptr @axm_fn_tensor_shape_copy(ptr %ld191)
  %ld193 = load ptr, ptr %a67
  %call194 = call ptr @axm_tuple_new(i64 2)
  %cast195 = ptrtoint ptr %call192 to i64
  call void @axm_tuple_set(ptr %call194, i64 0, i64 %cast195)
  %cast196 = ptrtoint ptr %ld193 to i64
  call void @axm_tuple_set(ptr %call194, i64 1, i64 %cast196)
  store ptr %call194, ptr %a51
  br label %ifend54
loop_header91:
  %ld92 = load i64, ptr %a85
  %ld93 = load i64, ptr %a30
  %cmp94 = icmp eq i64 %ld92, %ld93
  br i1 %cmp94, label %then96, label %else97
then96:
  %ld99 = load double, ptr %a90
  store double %ld99, ptr %a95
  br label %ifend98
else97:
  %ld100 = load ptr, ptr %a9
  %ld101 = load i64, ptr %a84
  %ld102 = load i64, ptr %a85
  %bin103 = add i64 %ld101, %ld102
  %call104 = call i64 @axm_vec_at(ptr %ld100, i64 %bin103)
  %cast105 = bitcast i64 %call104 to double
  store double %cast105, ptr %a106
  %ld107 = load i64, ptr %a85
  %bin108 = add i64 %ld107, 1
  %ld109 = load double, ptr %a106
  %ld110 = load double, ptr %a90
  %cmp111 = fcmp ogt double %ld109, %ld110
  br i1 %cmp111, label %then113, label %else114
ifend98:
  %ld119 = load double, ptr %a95
  store double %ld119, ptr %a120
  br label %loop_exit121
then113:
  %ld116 = load double, ptr %a106
  store double %ld116, ptr %a112
  br label %ifend115
else114:
  %ld117 = load double, ptr %a90
  store double %ld117, ptr %a112
  br label %ifend115
ifend115:
  %ld118 = load double, ptr %a112
  store i64 %bin108, ptr %a85
  store double %ld118, ptr %a90
  br label %loop_header91
loop_exit121:
  %ld122 = load double, ptr %a120
  store double %ld122, ptr %a123
  store i64 0, ptr %a124
  store double 0.0, ptr %a125
  br label %loop_header126
loop_header126:
  %ld127 = load i64, ptr %a124
  %ld128 = load i64, ptr %a30
  %cmp129 = icmp eq i64 %ld127, %ld128
  br i1 %cmp129, label %then131, label %else132
then131:
  %ld134 = load double, ptr %a125
  store double %ld134, ptr %a130
  br label %ifend133
else132:
  %ld135 = load ptr, ptr %a9
  %ld136 = load i64, ptr %a84
  %ld137 = load i64, ptr %a124
  %bin138 = add i64 %ld136, %ld137
  %call139 = call i64 @axm_vec_at(ptr %ld135, i64 %bin138)
  %cast140 = bitcast i64 %call139 to double
  %ld141 = load double, ptr %a123
  %bin142 = fsub double %cast140, %ld141
  %call143 = call double @axm_exp_f64(double %bin142)
  store double %call143, ptr %a144
  %ld145 = load ptr, ptr %a67
  %ld146 = load i64, ptr %a84
  %ld147 = load i64, ptr %a124
  %bin148 = add i64 %ld146, %ld147
  %ld149 = load double, ptr %a144
  %cast150 = bitcast double %ld149 to i64
  call void @axm_vec_set(ptr %ld145, i64 %bin148, i64 %cast150)
  %ld151 = load i64, ptr %a124
  %bin152 = add i64 %ld151, 1
  %ld153 = load double, ptr %a125
  %ld154 = load double, ptr %a144
  %bin155 = fadd double %ld153, %ld154
  store i64 %bin152, ptr %a124
  store double %bin155, ptr %a125
  br label %loop_header126
ifend133:
  %ld156 = load double, ptr %a130
  store double %ld156, ptr %a157
  br label %loop_exit158
loop_exit158:
  %ld159 = load double, ptr %a157
  store double %ld159, ptr %a160
  %ld161 = load i64, ptr %a30
  %call162 = call ptr @axm_range(i64 0, i64 %ld161, i64 1)
  store ptr %call162, ptr %a163
  %call164 = call i64 @axm_vec_len(ptr %call162)
  store i64 0, ptr %a165
  br label %iter_hdr166
iter_hdr166:
  %ld169 = load i64, ptr %a165
  %cmp170 = icmp slt i64 %ld169, %call164
  br i1 %cmp170, label %iter_body167, label %iter_exit168
iter_body167:
  %ld171 = load ptr, ptr %a163
  %call172 = call i64 @axm_vec_at(ptr %ld171, i64 %ld169)
  store i64 %call172, ptr %a173
  %ld174 = load ptr, ptr %a67
  %ld175 = load i64, ptr %a84
  %ld176 = load i64, ptr %a173
  %bin177 = add i64 %ld175, %ld176
  %ld178 = load ptr, ptr %a67
  %ld179 = load i64, ptr %a84
  %ld180 = load i64, ptr %a173
  %bin181 = add i64 %ld179, %ld180
  %call182 = call i64 @axm_vec_at(ptr %ld178, i64 %bin181)
  %cast183 = bitcast i64 %call182 to double
  %ld184 = load double, ptr %a160
  %bin185 = fdiv double %cast183, %ld184
  %cast186 = bitcast double %bin185 to i64
  call void @axm_vec_set(ptr %ld174, i64 %bin177, i64 %cast186)
  %ld187 = load i64, ptr %a165
  %bin188 = add i64 %ld187, 1
  store i64 %bin188, ptr %a165
  br label %iter_hdr166
iter_exit168:
  %ld189 = load i64, ptr %a72
  %bin190 = add i64 %ld189, 1
  store i64 %bin190, ptr %a72
  br label %iter_hdr73
}


define internal ptr @axm_fn_tensor_f64_add(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 0)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_sub(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 1)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_mul(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 2)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_div(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 3)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_maximum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 4)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_minimum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 5)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_pow(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 6)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_neg(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 0)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_abs(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 1)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_sqrt(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 2)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_exp(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 3)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_log(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 4)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_sin(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 5)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_cos(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 6)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_square(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 7)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_reciprocal(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 8)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_relu(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 9)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_sigmoid(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 10)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_tanh(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 11)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f64_sum_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_axis_sum(ptr %ld3, i64 %ld4, i1 false)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_mean_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_axis_sum(ptr %ld3, i64 %ld4, i1 true)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_max_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_axis_extreme(ptr %ld3, i64 %ld4, i1 true)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f64_min_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f64_axis_extreme(ptr %ld3, i64 %ld4, i1 false)
  ret ptr %call5
}


define internal i1 @axm_fn_tensor_f64_all_equal(ptr %p0, ptr %p1) {
entry:
  %a67 = alloca i1
  %a59 = alloca i1
  %a42 = alloca i1
  %a37 = alloca i64
  %a33 = alloca i1
  %a27 = alloca i64
  %a22 = alloca ptr
  %a18 = alloca ptr
  %a11 = alloca i1
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 0)
  %cast8 = inttoptr i64 %call7 to ptr
  %call9 = call i1 @axm_fn_tensor_shape_equal(ptr %cast5, ptr %cast8)
  %bin10 = xor i1 %call9, true
  br i1 %bin10, label %then12, label %else13
then12:
  store i1 false, ptr %a11
  br label %ifend14
else13:
  %ld15 = load ptr, ptr %a1
  %call16 = call i64 @axm_tuple_get(ptr %ld15, i64 1)
  %cast17 = inttoptr i64 %call16 to ptr
  store ptr %cast17, ptr %a18
  %ld19 = load ptr, ptr %a2
  %call20 = call i64 @axm_tuple_get(ptr %ld19, i64 1)
  %cast21 = inttoptr i64 %call20 to ptr
  store ptr %cast21, ptr %a22
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 1)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call i64 @axm_vec_len(ptr %cast25)
  store i64 %call26, ptr %a27
  %ld28 = load i64, ptr %a27
  %ld29 = load ptr, ptr %a22
  %call30 = call i64 @axm_vec_len(ptr %ld29)
  %cmp31 = icmp eq i64 %ld28, %call30
  %bin32 = xor i1 %cmp31, true
  br i1 %bin32, label %then34, label %else35
ifend14:
  %ld71 = load i1, ptr %a11
  ret i1 %ld71
then34:
  store i1 false, ptr %a33
  br label %ifend36
else35:
  store i64 0, ptr %a37
  br label %loop_header38
ifend36:
  %ld70 = load i1, ptr %a33
  store i1 %ld70, ptr %a11
  br label %ifend14
loop_header38:
  %ld39 = load i64, ptr %a37
  %ld40 = load i64, ptr %a27
  %cmp41 = icmp eq i64 %ld39, %ld40
  br i1 %cmp41, label %then43, label %else44
then43:
  store i1 true, ptr %a42
  br label %ifend45
else44:
  %ld46 = load ptr, ptr %a18
  %ld47 = load i64, ptr %a37
  %call48 = call i64 @axm_vec_at(ptr %ld46, i64 %ld47)
  %cast49 = bitcast i64 %call48 to double
  %ld50 = load ptr, ptr %a22
  %ld51 = load i64, ptr %a37
  %call52 = call i64 @axm_vec_at(ptr %ld50, i64 %ld51)
  %cast53 = bitcast i64 %call52 to double
  %cast54 = bitcast double %cast49 to i64
  %cast55 = bitcast double %cast53 to i64
  %cast56 = bitcast i64 %cast54 to double
  %cast57 = bitcast i64 %cast55 to double
  %cmp58 = fcmp oeq double %cast56, %cast57
  br i1 %cmp58, label %then60, label %else61
ifend45:
  %ld66 = load i1, ptr %a42
  store i1 %ld66, ptr %a67
  br label %loop_exit68
then60:
  %ld63 = load i64, ptr %a37
  %bin64 = add i64 %ld63, 1
  store i64 %bin64, ptr %a37
  br label %loop_header38
else61:
  store i1 false, ptr %a59
  br label %ifend62
ifend62:
  %ld65 = load i1, ptr %a59
  store i1 %ld65, ptr %a42
  br label %ifend45
loop_exit68:
  %ld69 = load i1, ptr %a67
  store i1 %ld69, ptr %a33
  br label %ifend36
}


define internal i1 @axm_fn_tensor_f64_all_close(ptr %p0, ptr %p1, double %p2, double %p3) {
entry:
  %a81 = alloca i1
  %a73 = alloca i1
  %a57 = alloca double
  %a52 = alloca double
  %a44 = alloca i1
  %a39 = alloca i64
  %a35 = alloca i1
  %a29 = alloca i64
  %a24 = alloca ptr
  %a20 = alloca ptr
  %a13 = alloca i1
  %a4 = alloca double
  %a3 = alloca double
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store double %p2, ptr %a3
  store double %p3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %call6 = call i64 @axm_tuple_get(ptr %ld5, i64 0)
  %cast7 = inttoptr i64 %call6 to ptr
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  %call11 = call i1 @axm_fn_tensor_shape_equal(ptr %cast7, ptr %cast10)
  %bin12 = xor i1 %call11, true
  br i1 %bin12, label %then14, label %else15
then14:
  store i1 false, ptr %a13
  br label %ifend16
else15:
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_tuple_get(ptr %ld17, i64 1)
  %cast19 = inttoptr i64 %call18 to ptr
  store ptr %cast19, ptr %a20
  %ld21 = load ptr, ptr %a2
  %call22 = call i64 @axm_tuple_get(ptr %ld21, i64 1)
  %cast23 = inttoptr i64 %call22 to ptr
  store ptr %cast23, ptr %a24
  %ld25 = load ptr, ptr %a1
  %call26 = call i64 @axm_tuple_get(ptr %ld25, i64 1)
  %cast27 = inttoptr i64 %call26 to ptr
  %call28 = call i64 @axm_vec_len(ptr %cast27)
  store i64 %call28, ptr %a29
  %ld30 = load i64, ptr %a29
  %ld31 = load ptr, ptr %a24
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %cmp33 = icmp eq i64 %ld30, %call32
  %bin34 = xor i1 %cmp33, true
  br i1 %bin34, label %then36, label %else37
ifend16:
  %ld85 = load i1, ptr %a13
  ret i1 %ld85
then36:
  store i1 false, ptr %a35
  br label %ifend38
else37:
  store i64 0, ptr %a39
  br label %loop_header40
ifend38:
  %ld84 = load i1, ptr %a35
  store i1 %ld84, ptr %a13
  br label %ifend16
loop_header40:
  %ld41 = load i64, ptr %a39
  %ld42 = load i64, ptr %a29
  %cmp43 = icmp eq i64 %ld41, %ld42
  br i1 %cmp43, label %then45, label %else46
then45:
  store i1 true, ptr %a44
  br label %ifend47
else46:
  %ld48 = load ptr, ptr %a20
  %ld49 = load i64, ptr %a39
  %call50 = call i64 @axm_vec_at(ptr %ld48, i64 %ld49)
  %cast51 = bitcast i64 %call50 to double
  store double %cast51, ptr %a52
  %ld53 = load ptr, ptr %a24
  %ld54 = load i64, ptr %a39
  %call55 = call i64 @axm_vec_at(ptr %ld53, i64 %ld54)
  %cast56 = bitcast i64 %call55 to double
  store double %cast56, ptr %a57
  %ld58 = load double, ptr %a52
  %ld59 = load double, ptr %a57
  %bin60 = fsub double %ld58, %ld59
  %cmp61 = fcmp olt double %bin60, 0.0
  %bin62 = fsub double 0.0, %bin60
  %sel63 = select i1 %cmp61, double %bin62, double %bin60
  %ld64 = load double, ptr %a4
  %ld65 = load double, ptr %a3
  %ld66 = load double, ptr %a57
  %cmp67 = fcmp olt double %ld66, 0.0
  %bin68 = fsub double 0.0, %ld66
  %sel69 = select i1 %cmp67, double %bin68, double %ld66
  %bin70 = fmul double %ld65, %sel69
  %bin71 = fadd double %ld64, %bin70
  %cmp72 = fcmp ole double %sel63, %bin71
  br i1 %cmp72, label %then74, label %else75
ifend47:
  %ld80 = load i1, ptr %a44
  store i1 %ld80, ptr %a81
  br label %loop_exit82
then74:
  %ld77 = load i64, ptr %a39
  %bin78 = add i64 %ld77, 1
  store i64 %bin78, ptr %a39
  br label %loop_header40
else75:
  store i1 false, ptr %a73
  br label %ifend76
ifend76:
  %ld79 = load i1, ptr %a73
  store i1 %ld79, ptr %a44
  br label %ifend47
loop_exit82:
  %ld83 = load i1, ptr %a81
  store i1 %ld83, ptr %a35
  br label %ifend38
}


define internal ptr @axm_fn_tensor_f64_to_f32(ptr %p0) {
entry:
  %a41 = alloca ptr
  %a32 = alloca double
  %a16 = alloca ptr
  %a11 = alloca i64
  %a10 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %call9 = call ptr @axm_vec_new(i64 0)
  store ptr %call9, ptr %a10
  store i64 0, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a11
  %ld14 = load i64, ptr %a8
  %cmp15 = icmp eq i64 %ld13, %ld14
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a1
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast22 = inttoptr i64 %call21 to ptr
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %cast22)
  %ld24 = load ptr, ptr %a10
  %call25 = call ptr @axm_tuple_new(i64 2)
  %cast26 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call25, i64 0, i64 %cast26)
  %cast27 = ptrtoint ptr %ld24 to i64
  call void @axm_tuple_set(ptr %call25, i64 1, i64 %cast27)
  store ptr %call25, ptr %a16
  br label %ifend19
else18:
  %ld28 = load ptr, ptr %a5
  %ld29 = load i64, ptr %a11
  %call30 = call i64 @axm_vec_at(ptr %ld28, i64 %ld29)
  %cast31 = bitcast i64 %call30 to double
  store double %cast31, ptr %a32
  %ld33 = load ptr, ptr %a10
  %ld34 = load double, ptr %a32
  %cast35 = fptrunc double %ld34 to float
  %cast36 = bitcast float %cast35 to i32
  %cast37 = zext i32 %cast36 to i64
  call void @axm_vec_push(ptr %ld33, i64 %cast37)
  %ld38 = load i64, ptr %a11
  %bin39 = add i64 %ld38, 1
  store i64 %bin39, ptr %a11
  br label %loop_header12
ifend19:
  %ld40 = load ptr, ptr %a16
  store ptr %ld40, ptr %a41
  br label %loop_exit42
loop_exit42:
  %ld43 = load ptr, ptr %a41
  ret ptr %ld43
}


define internal float @axm_fn_tensor_f32_bin_apply(i64 %p0, float %p1, float %p2) {
entry:
  %a4 = alloca float
  %a3 = alloca float
  %a2 = alloca float
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store float %p1, ptr %a2
  store float %p2, ptr %a3
  %ld6 = load i64, ptr %a1
  %cmp7 = icmp eq i64 %ld6, 0
  br i1 %cmp7, label %cond_then8, label %cond_next9
cond_end5:
  %ld73 = load float, ptr %a4
  ret float %ld73
cond_then8:
  %ld10 = load float, ptr %a2
  %ld11 = load float, ptr %a3
  %bin12 = fadd float %ld10, %ld11
  store float %bin12, ptr %a4
  br label %cond_end5
cond_next9:
  %ld13 = load i64, ptr %a1
  %cmp14 = icmp eq i64 %ld13, 1
  br i1 %cmp14, label %cond_then15, label %cond_next16
cond_then15:
  %ld17 = load float, ptr %a2
  %ld18 = load float, ptr %a3
  %bin19 = fsub float %ld17, %ld18
  store float %bin19, ptr %a4
  br label %cond_end5
cond_next16:
  %ld20 = load i64, ptr %a1
  %cmp21 = icmp eq i64 %ld20, 2
  br i1 %cmp21, label %cond_then22, label %cond_next23
cond_then22:
  %ld24 = load float, ptr %a2
  %ld25 = load float, ptr %a3
  %bin26 = fmul float %ld24, %ld25
  store float %bin26, ptr %a4
  br label %cond_end5
cond_next23:
  %ld27 = load i64, ptr %a1
  %cmp28 = icmp eq i64 %ld27, 3
  br i1 %cmp28, label %cond_then29, label %cond_next30
cond_then29:
  %ld31 = load float, ptr %a2
  %ld32 = load float, ptr %a3
  %bin33 = fdiv float %ld31, %ld32
  store float %bin33, ptr %a4
  br label %cond_end5
cond_next30:
  %ld34 = load i64, ptr %a1
  %cmp35 = icmp eq i64 %ld34, 4
  br i1 %cmp35, label %cond_then36, label %cond_next37
cond_then36:
  %ld38 = load float, ptr %a2
  %ld39 = load float, ptr %a3
  %cast40 = bitcast float %ld38 to i32
  %cast41 = zext i32 %cast40 to i64
  %cast42 = bitcast float %ld39 to i32
  %cast43 = zext i32 %cast42 to i64
  %call44 = call i32 @axm_cmp_f32_bits(i64 %cast41, i64 %cast43)
  %cmp45 = icmp eq i32 %call44, 2
  %sel46 = select i1 %cmp45, float %ld38, float %ld39
  store float %sel46, ptr %a4
  br label %cond_end5
cond_next37:
  %ld47 = load i64, ptr %a1
  %cmp48 = icmp eq i64 %ld47, 5
  br i1 %cmp48, label %cond_then49, label %cond_next50
cond_then49:
  %ld51 = load float, ptr %a2
  %ld52 = load float, ptr %a3
  %cast53 = bitcast float %ld51 to i32
  %cast54 = zext i32 %cast53 to i64
  %cast55 = bitcast float %ld52 to i32
  %cast56 = zext i32 %cast55 to i64
  %call57 = call i32 @axm_cmp_f32_bits(i64 %cast54, i64 %cast56)
  %cmp58 = icmp eq i32 %call57, 0
  %sel59 = select i1 %cmp58, float %ld51, float %ld52
  store float %sel59, ptr %a4
  br label %cond_end5
cond_next50:
  %ld60 = load i64, ptr %a1
  %cmp61 = icmp eq i64 %ld60, 6
  br i1 %cmp61, label %cond_then62, label %cond_next63
cond_then62:
  %ld64 = load float, ptr %a2
  %cast65 = fpext float %ld64 to double
  %ld66 = load float, ptr %a3
  %cast67 = fpext float %ld66 to double
  %call68 = call double @axm_fn_tensor_pow_real(double %cast65, double %cast67)
  %cast69 = fptrunc double %call68 to float
  store float %cast69, ptr %a4
  br label %cond_end5
cond_next63:
  %ld70 = load float, ptr %a2
  %ld71 = load float, ptr %a3
  %bin72 = fadd float %ld70, %ld71
  store float %bin72, ptr %a4
  br label %cond_end5
}


define internal float @axm_fn_tensor_f32_un_apply(i64 %p0, float %p1) {
entry:
  %a114 = alloca float
  %a111 = alloca float
  %a105 = alloca float
  %a76 = alloca float
  %a3 = alloca float
  %a2 = alloca float
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store float %p1, ptr %a2
  %ld5 = load i64, ptr %a1
  %cmp6 = icmp eq i64 %ld5, 0
  br i1 %cmp6, label %cond_then7, label %cond_next8
cond_end4:
  %ld123 = load float, ptr %a3
  ret float %ld123
cond_then7:
  %ld9 = load float, ptr %a2
  %bin10 = fsub float 0.0, %ld9
  store float %bin10, ptr %a3
  br label %cond_end4
cond_next8:
  %ld11 = load i64, ptr %a1
  %cmp12 = icmp eq i64 %ld11, 1
  br i1 %cmp12, label %cond_then13, label %cond_next14
cond_then13:
  %ld15 = load float, ptr %a2
  %cmp16 = fcmp olt float %ld15, 0.0
  %bin17 = fsub float 0.0, %ld15
  %sel18 = select i1 %cmp16, float %bin17, float %ld15
  store float %sel18, ptr %a3
  br label %cond_end4
cond_next14:
  %ld19 = load i64, ptr %a1
  %cmp20 = icmp eq i64 %ld19, 2
  br i1 %cmp20, label %cond_then21, label %cond_next22
cond_then21:
  %ld23 = load float, ptr %a2
  %call24 = call float @llvm.sqrt.f32(float %ld23)
  store float %call24, ptr %a3
  br label %cond_end4
cond_next22:
  %ld25 = load i64, ptr %a1
  %cmp26 = icmp eq i64 %ld25, 3
  br i1 %cmp26, label %cond_then27, label %cond_next28
cond_then27:
  %ld29 = load float, ptr %a2
  %cast30 = fpext float %ld29 to double
  %call31 = call double @axm_exp_f64(double %cast30)
  %cast32 = fptrunc double %call31 to float
  store float %cast32, ptr %a3
  br label %cond_end4
cond_next28:
  %ld33 = load i64, ptr %a1
  %cmp34 = icmp eq i64 %ld33, 4
  br i1 %cmp34, label %cond_then35, label %cond_next36
cond_then35:
  %ld37 = load float, ptr %a2
  %cast38 = fpext float %ld37 to double
  %call39 = call double @axm_log_f64(double %cast38)
  %cast40 = fptrunc double %call39 to float
  store float %cast40, ptr %a3
  br label %cond_end4
cond_next36:
  %ld41 = load i64, ptr %a1
  %cmp42 = icmp eq i64 %ld41, 5
  br i1 %cmp42, label %cond_then43, label %cond_next44
cond_then43:
  %ld45 = load float, ptr %a2
  %cast46 = fpext float %ld45 to double
  %call47 = call double @axm_sin_f64(double %cast46)
  %cast48 = fptrunc double %call47 to float
  store float %cast48, ptr %a3
  br label %cond_end4
cond_next44:
  %ld49 = load i64, ptr %a1
  %cmp50 = icmp eq i64 %ld49, 6
  br i1 %cmp50, label %cond_then51, label %cond_next52
cond_then51:
  %ld53 = load float, ptr %a2
  %cast54 = fpext float %ld53 to double
  %call55 = call double @axm_cos_f64(double %cast54)
  %cast56 = fptrunc double %call55 to float
  store float %cast56, ptr %a3
  br label %cond_end4
cond_next52:
  %ld57 = load i64, ptr %a1
  %cmp58 = icmp eq i64 %ld57, 7
  br i1 %cmp58, label %cond_then59, label %cond_next60
cond_then59:
  %ld61 = load float, ptr %a2
  %ld62 = load float, ptr %a2
  %bin63 = fmul float %ld61, %ld62
  store float %bin63, ptr %a3
  br label %cond_end4
cond_next60:
  %ld64 = load i64, ptr %a1
  %cmp65 = icmp eq i64 %ld64, 8
  br i1 %cmp65, label %cond_then66, label %cond_next67
cond_then66:
  %ld68 = load float, ptr %a2
  %bin69 = fdiv float 1.0, %ld68
  store float %bin69, ptr %a3
  br label %cond_end4
cond_next67:
  %ld70 = load i64, ptr %a1
  %cmp71 = icmp eq i64 %ld70, 9
  br i1 %cmp71, label %cond_then72, label %cond_next73
cond_then72:
  %ld74 = load float, ptr %a2
  %cmp75 = fcmp ogt float %ld74, 0.0
  br i1 %cmp75, label %then77, label %else78
cond_next73:
  %ld82 = load i64, ptr %a1
  %cmp83 = icmp eq i64 %ld82, 10
  br i1 %cmp83, label %cond_then84, label %cond_next85
then77:
  %ld80 = load float, ptr %a2
  store float %ld80, ptr %a76
  br label %ifend79
else78:
  store float 0.0, ptr %a76
  br label %ifend79
ifend79:
  %ld81 = load float, ptr %a76
  store float %ld81, ptr %a3
  br label %cond_end4
cond_then84:
  %ld86 = load float, ptr %a2
  %bin87 = fsub float 0.0, %ld86
  %cast88 = fpext float %bin87 to double
  %call89 = call double @axm_exp_f64(double %cast88)
  %cast90 = fptrunc double %call89 to float
  %bin91 = fadd float 1.0, %cast90
  %bin92 = fdiv float 1.0, %bin91
  store float %bin92, ptr %a3
  br label %cond_end4
cond_next85:
  %ld93 = load i64, ptr %a1
  %cmp94 = icmp eq i64 %ld93, 11
  br i1 %cmp94, label %cond_then95, label %cond_next96
cond_then95:
  %ld97 = load float, ptr %a2
  %cmp98 = fcmp olt float %ld97, 0.0
  %bin99 = fsub float 0.0, %ld97
  %sel100 = select i1 %cmp98, float %bin99, float %ld97
  %bin101 = fmul float -2.0, %sel100
  %cast102 = fpext float %bin101 to double
  %call103 = call double @axm_exp_f64(double %cast102)
  %cast104 = fptrunc double %call103 to float
  store float %cast104, ptr %a105
  %ld106 = load float, ptr %a105
  %bin107 = fsub float 1.0, %ld106
  %ld108 = load float, ptr %a105
  %bin109 = fadd float 1.0, %ld108
  %bin110 = fdiv float %bin107, %bin109
  store float %bin110, ptr %a111
  %ld112 = load float, ptr %a2
  %cmp113 = fcmp olt float %ld112, 0.0
  br i1 %cmp113, label %then115, label %else116
cond_next96:
  %ld122 = load float, ptr %a2
  store float %ld122, ptr %a3
  br label %cond_end4
then115:
  %ld118 = load float, ptr %a111
  %bin119 = fsub float 0.0, %ld118
  store float %bin119, ptr %a114
  br label %ifend117
else116:
  %ld120 = load float, ptr %a111
  store float %ld120, ptr %a114
  br label %ifend117
ifend117:
  %ld121 = load float, ptr %a114
  store float %ld121, ptr %a3
  br label %cond_end4
}


define internal ptr @axm_fn_tensor_f32_binary(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a110 = alloca ptr
  %a91 = alloca i64
  %a85 = alloca i64
  %a71 = alloca ptr
  %a66 = alloca i64
  %a65 = alloca ptr
  %a49 = alloca ptr
  %a38 = alloca i1
  %a37 = alloca i64
  %a34 = alloca ptr
  %a31 = alloca ptr
  %a27 = alloca ptr
  %a23 = alloca ptr
  %a19 = alloca ptr
  %a15 = alloca ptr
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a1
  %call13 = call i64 @axm_tuple_get(ptr %ld12, i64 1)
  %cast14 = inttoptr i64 %call13 to ptr
  store ptr %cast14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_tuple_get(ptr %ld16, i64 1)
  %cast18 = inttoptr i64 %call17 to ptr
  store ptr %cast18, ptr %a19
  %ld20 = load ptr, ptr %a7
  %ld21 = load ptr, ptr %a11
  %call22 = call ptr @axm_fn_tensor_broadcast_shape(ptr %ld20, ptr %ld21)
  store ptr %call22, ptr %a23
  %ld24 = load ptr, ptr %a7
  %ld25 = load ptr, ptr %a23
  %call26 = call ptr @axm_fn_tensor_bcast_strides(ptr %ld24, ptr %ld25)
  store ptr %call26, ptr %a27
  %ld28 = load ptr, ptr %a11
  %ld29 = load ptr, ptr %a23
  %call30 = call ptr @axm_fn_tensor_bcast_strides(ptr %ld28, ptr %ld29)
  store ptr %call30, ptr %a31
  %ld32 = load ptr, ptr %a23
  %call33 = call ptr @axm_fn_tensor_shape_strides(ptr %ld32)
  store ptr %call33, ptr %a34
  %ld35 = load ptr, ptr %a23
  %call36 = call i64 @axm_fn_tensor_shape_size(ptr %ld35)
  store i64 %call36, ptr %a37
  %ld40 = load i64, ptr %a37
  %call41 = call i32 @axm_cmp_i64(i64 %ld40, i64 0)
  %cmp42 = icmp eq i32 %call41, 2
  br i1 %cmp42, label %logic_next43, label %logic_short44
logic_end39:
  %ld48 = load i1, ptr %a38
  br i1 %ld48, label %then50, label %else51
logic_next43:
  %ld45 = load ptr, ptr %a23
  %call46 = call i64 @axm_vec_len(ptr %ld45)
  %call47 = call i1 @axm_fn_tensor_cuda_binary_selected(i64 %call46)
  store i1 %call47, ptr %a38
  br label %logic_end39
logic_short44:
  store i1 false, ptr %a38
  br label %logic_end39
then50:
  %ld53 = load ptr, ptr %a23
  %ld54 = load i64, ptr %a3
  %ld55 = load ptr, ptr %a15
  %ld56 = load ptr, ptr %a19
  %ld57 = load ptr, ptr %a23
  %ld58 = load ptr, ptr %a27
  %ld59 = load ptr, ptr %a31
  %call60 = call ptr @axm_fn_cuda_f32_binary(i64 %ld54, ptr %ld55, ptr %ld56, ptr %ld57, ptr %ld58, ptr %ld59)
  %call61 = call ptr @axm_tuple_new(i64 2)
  %cast62 = ptrtoint ptr %ld53 to i64
  call void @axm_tuple_set(ptr %call61, i64 0, i64 %cast62)
  %cast63 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call61, i64 1, i64 %cast63)
  store ptr %call61, ptr %a49
  br label %ifend52
else51:
  %call64 = call ptr @axm_vec_new(i64 0)
  store ptr %call64, ptr %a65
  store i64 0, ptr %a66
  br label %loop_header67
ifend52:
  %ld113 = load ptr, ptr %a49
  ret ptr %ld113
loop_header67:
  %ld68 = load i64, ptr %a66
  %ld69 = load i64, ptr %a37
  %cmp70 = icmp eq i64 %ld68, %ld69
  br i1 %cmp70, label %then72, label %else73
then72:
  %ld75 = load ptr, ptr %a23
  %ld76 = load ptr, ptr %a65
  %call77 = call ptr @axm_tuple_new(i64 2)
  %cast78 = ptrtoint ptr %ld75 to i64
  call void @axm_tuple_set(ptr %call77, i64 0, i64 %cast78)
  %cast79 = ptrtoint ptr %ld76 to i64
  call void @axm_tuple_set(ptr %call77, i64 1, i64 %cast79)
  store ptr %call77, ptr %a71
  br label %ifend74
else73:
  %ld80 = load ptr, ptr %a27
  %ld81 = load ptr, ptr %a23
  %ld82 = load ptr, ptr %a34
  %ld83 = load i64, ptr %a66
  %call84 = call i64 @axm_fn_tensor_flat_offset(ptr %ld80, ptr %ld81, ptr %ld82, i64 %ld83)
  store i64 %call84, ptr %a85
  %ld86 = load ptr, ptr %a31
  %ld87 = load ptr, ptr %a23
  %ld88 = load ptr, ptr %a34
  %ld89 = load i64, ptr %a66
  %call90 = call i64 @axm_fn_tensor_flat_offset(ptr %ld86, ptr %ld87, ptr %ld88, i64 %ld89)
  store i64 %call90, ptr %a91
  %ld92 = load ptr, ptr %a65
  %ld93 = load i64, ptr %a3
  %ld94 = load ptr, ptr %a15
  %ld95 = load i64, ptr %a85
  %call96 = call i64 @axm_vec_at(ptr %ld94, i64 %ld95)
  %cast97 = trunc i64 %call96 to i32
  %cast98 = bitcast i32 %cast97 to float
  %ld99 = load ptr, ptr %a19
  %ld100 = load i64, ptr %a91
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  %cast102 = trunc i64 %call101 to i32
  %cast103 = bitcast i32 %cast102 to float
  %call104 = call float @axm_fn_tensor_f32_bin_apply(i64 %ld93, float %cast98, float %cast103)
  %cast105 = bitcast float %call104 to i32
  %cast106 = zext i32 %cast105 to i64
  call void @axm_vec_push(ptr %ld92, i64 %cast106)
  %ld107 = load i64, ptr %a66
  %bin108 = add i64 %ld107, 1
  store i64 %bin108, ptr %a66
  br label %loop_header67
ifend74:
  %ld109 = load ptr, ptr %a71
  store ptr %ld109, ptr %a110
  br label %loop_exit111
loop_exit111:
  %ld112 = load ptr, ptr %a110
  store ptr %ld112, ptr %a49
  br label %ifend52
}


define internal ptr @axm_fn_tensor_f32_unary(ptr %p0, i64 %p1) {
entry:
  %a67 = alloca ptr
  %a57 = alloca float
  %a40 = alloca ptr
  %a35 = alloca i64
  %a34 = alloca ptr
  %a19 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 1)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i32 @axm_cmp_i64(i64 %ld12, i64 0)
  %cmp14 = icmp eq i32 %call13, 2
  br i1 %cmp14, label %logic_next15, label %logic_short16
logic_end11:
  %ld18 = load i1, ptr %a10
  br i1 %ld18, label %then20, label %else21
logic_next15:
  %call17 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call17, ptr %a10
  br label %logic_end11
logic_short16:
  store i1 false, ptr %a10
  br label %logic_end11
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load i64, ptr %a2
  %ld28 = load ptr, ptr %a6
  %call29 = call ptr @axm_fn_cuda_f32_unary(i64 %ld27, ptr %ld28)
  %call30 = call ptr @axm_tuple_new(i64 2)
  %cast31 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call30, i64 0, i64 %cast31)
  %cast32 = ptrtoint ptr %call29 to i64
  call void @axm_tuple_set(ptr %call30, i64 1, i64 %cast32)
  store ptr %call30, ptr %a19
  br label %ifend22
else21:
  %call33 = call ptr @axm_vec_new(i64 0)
  store ptr %call33, ptr %a34
  store i64 0, ptr %a35
  br label %loop_header36
ifend22:
  %ld70 = load ptr, ptr %a19
  ret ptr %ld70
loop_header36:
  %ld37 = load i64, ptr %a35
  %ld38 = load i64, ptr %a9
  %cmp39 = icmp eq i64 %ld37, %ld38
  br i1 %cmp39, label %then41, label %else42
then41:
  %ld44 = load ptr, ptr %a1
  %call45 = call i64 @axm_tuple_get(ptr %ld44, i64 0)
  %cast46 = inttoptr i64 %call45 to ptr
  %call47 = call ptr @axm_fn_tensor_shape_copy(ptr %cast46)
  %ld48 = load ptr, ptr %a34
  %call49 = call ptr @axm_tuple_new(i64 2)
  %cast50 = ptrtoint ptr %call47 to i64
  call void @axm_tuple_set(ptr %call49, i64 0, i64 %cast50)
  %cast51 = ptrtoint ptr %ld48 to i64
  call void @axm_tuple_set(ptr %call49, i64 1, i64 %cast51)
  store ptr %call49, ptr %a40
  br label %ifend43
else42:
  %ld52 = load ptr, ptr %a6
  %ld53 = load i64, ptr %a35
  %call54 = call i64 @axm_vec_at(ptr %ld52, i64 %ld53)
  %cast55 = trunc i64 %call54 to i32
  %cast56 = bitcast i32 %cast55 to float
  store float %cast56, ptr %a57
  %ld58 = load ptr, ptr %a34
  %ld59 = load i64, ptr %a2
  %ld60 = load float, ptr %a57
  %call61 = call float @axm_fn_tensor_f32_un_apply(i64 %ld59, float %ld60)
  %cast62 = bitcast float %call61 to i32
  %cast63 = zext i32 %cast62 to i64
  call void @axm_vec_push(ptr %ld58, i64 %cast63)
  %ld64 = load i64, ptr %a35
  %bin65 = add i64 %ld64, 1
  store i64 %bin65, ptr %a35
  br label %loop_header36
ifend43:
  %ld66 = load ptr, ptr %a40
  store ptr %ld66, ptr %a67
  br label %loop_exit68
loop_exit68:
  %ld69 = load ptr, ptr %a67
  store ptr %ld69, ptr %a19
  br label %ifend22
}


define internal ptr @axm_fn_tensor_f32_new(ptr %p0, ptr %p1) {
entry:
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_fn_tensor_shape_size(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %cmp9 = icmp eq i64 %ld6, %call8
  %bin10 = xor i1 %cmp9, true
  br i1 %bin10, label %when_then11, label %when_end12
when_then11:
  %ld13 = load ptr, ptr %a2
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %ld15 = load i64, ptr %a5
  %call16 = call ptr @axm_vec_new(i64 0)
  %call17 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call17, i64 %call14)
  %call18 = call ptr @axm_sb_finish(ptr %call17)
  %cast19 = ptrtoint ptr %call18 to i64
  call void @axm_vec_push(ptr %call16, i64 %cast19)
  %call20 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call20, i64 %ld15)
  %call21 = call ptr @axm_sb_finish(ptr %call20)
  %cast22 = ptrtoint ptr %call21 to i64
  call void @axm_vec_push(ptr %call16, i64 %cast22)
  %call23 = call ptr @axm_fmt(ptr @axm_str_143, ptr %call16)
  call void @axm_trap(ptr %call23)
  unreachable
when_end12:
  %ld24 = load ptr, ptr %a1
  %call25 = call ptr @axm_fn_tensor_shape_copy(ptr %ld24)
  %ld26 = load ptr, ptr %a2
  %ld27 = load ptr, ptr %a2
  %call28 = call i64 @axm_vec_len(ptr %ld27)
  %call29 = call ptr @axm_vec_slice(ptr %ld26, i64 0, i64 %call28)
  %call30 = call ptr @axm_tuple_new(i64 2)
  %cast31 = ptrtoint ptr %call25 to i64
  call void @axm_tuple_set(ptr %call30, i64 0, i64 %cast31)
  %cast32 = ptrtoint ptr %call29 to i64
  call void @axm_tuple_set(ptr %call30, i64 1, i64 %cast32)
  ret ptr %call30
}


define internal ptr @axm_fn_tensor_f32_zeros(ptr %p0) {
entry:
  %a9 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast float 0.0 to i32
  %cast7 = zext i32 %cast6 to i64
  %call8 = call ptr @axm_vec_fill(i64 %ld5, i64 %cast7)
  store ptr %call8, ptr %a9
  %ld10 = load ptr, ptr %a1
  %call11 = call ptr @axm_fn_tensor_shape_copy(ptr %ld10)
  %ld12 = load ptr, ptr %a9
  %call13 = call ptr @axm_tuple_new(i64 2)
  %cast14 = ptrtoint ptr %call11 to i64
  call void @axm_tuple_set(ptr %call13, i64 0, i64 %cast14)
  %cast15 = ptrtoint ptr %ld12 to i64
  call void @axm_tuple_set(ptr %call13, i64 1, i64 %cast15)
  ret ptr %call13
}


define internal ptr @axm_fn_tensor_f32_ones(ptr %p0) {
entry:
  %a9 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast float 1.0 to i32
  %cast7 = zext i32 %cast6 to i64
  %call8 = call ptr @axm_vec_fill(i64 %ld5, i64 %cast7)
  store ptr %call8, ptr %a9
  %ld10 = load ptr, ptr %a1
  %call11 = call ptr @axm_fn_tensor_shape_copy(ptr %ld10)
  %ld12 = load ptr, ptr %a9
  %call13 = call ptr @axm_tuple_new(i64 2)
  %cast14 = ptrtoint ptr %call11 to i64
  call void @axm_tuple_set(ptr %call13, i64 0, i64 %cast14)
  %cast15 = ptrtoint ptr %ld12 to i64
  call void @axm_tuple_set(ptr %call13, i64 1, i64 %cast15)
  ret ptr %call13
}


define internal ptr @axm_fn_tensor_f32_full(ptr %p0, float %p1) {
entry:
  %a11 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca float
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store float %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_fn_tensor_shape_size(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %ld7 = load float, ptr %a2
  %cast8 = bitcast float %ld7 to i32
  %cast9 = zext i32 %cast8 to i64
  %call10 = call ptr @axm_vec_fill(i64 %ld6, i64 %cast9)
  store ptr %call10, ptr %a11
  %ld12 = load ptr, ptr %a1
  %call13 = call ptr @axm_fn_tensor_shape_copy(ptr %ld12)
  %ld14 = load ptr, ptr %a11
  %call15 = call ptr @axm_tuple_new(i64 2)
  %cast16 = ptrtoint ptr %call13 to i64
  call void @axm_tuple_set(ptr %call15, i64 0, i64 %cast16)
  %cast17 = ptrtoint ptr %ld14 to i64
  call void @axm_tuple_set(ptr %call15, i64 1, i64 %cast17)
  ret ptr %call15
}


define internal ptr @axm_fn_tensor_f32_scalar(float %p0) {
entry:
  %a5 = alloca ptr
  %a3 = alloca ptr
  %a1 = alloca float
  store float %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  store ptr %call2, ptr %a3
  %call4 = call ptr @axm_vec_new(i64 0)
  store ptr %call4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %ld7 = load float, ptr %a1
  %cast8 = bitcast float %ld7 to i32
  %cast9 = zext i32 %cast8 to i64
  call void @axm_vec_push(ptr %ld6, i64 %cast9)
  %ld10 = load ptr, ptr %a3
  %ld11 = load ptr, ptr %a5
  %call12 = call ptr @axm_tuple_new(i64 2)
  %cast13 = ptrtoint ptr %ld10 to i64
  call void @axm_tuple_set(ptr %call12, i64 0, i64 %cast13)
  %cast14 = ptrtoint ptr %ld11 to i64
  call void @axm_tuple_set(ptr %call12, i64 1, i64 %cast14)
  ret ptr %call12
}


define internal ptr @axm_fn_tensor_f32_vector(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  call void @axm_vec_push(ptr %call2, i64 %call4)
  %ld5 = load ptr, ptr %a1
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call ptr @axm_vec_slice(ptr %ld5, i64 0, i64 %call7)
  %call9 = call ptr @axm_tuple_new(i64 2)
  %cast10 = ptrtoint ptr %call2 to i64
  call void @axm_tuple_set(ptr %call9, i64 0, i64 %cast10)
  %cast11 = ptrtoint ptr %call8 to i64
  call void @axm_tuple_set(ptr %call9, i64 1, i64 %cast11)
  ret ptr %call9
}


define internal ptr @axm_fn_tensor_f32_eye(i64 %p0) {
entry:
  %a26 = alloca i64
  %a18 = alloca i64
  %a16 = alloca ptr
  %a13 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i32 @axm_cmp_i64(i64 %ld2, i64 0)
  %cmp4 = icmp eq i32 %call3, 0
  br i1 %cmp4, label %when_then5, label %when_end6
when_then5:
  call void @axm_trap(ptr @axm_str_144)
  unreachable
when_end6:
  %ld7 = load i64, ptr %a1
  %ld8 = load i64, ptr %a1
  %bin9 = mul i64 %ld7, %ld8
  %cast10 = bitcast float 0.0 to i32
  %cast11 = zext i32 %cast10 to i64
  %call12 = call ptr @axm_vec_fill(i64 %bin9, i64 %cast11)
  store ptr %call12, ptr %a13
  %ld14 = load i64, ptr %a1
  %call15 = call ptr @axm_range(i64 0, i64 %ld14, i64 1)
  store ptr %call15, ptr %a16
  %call17 = call i64 @axm_vec_len(ptr %call15)
  store i64 0, ptr %a18
  br label %iter_hdr19
iter_hdr19:
  %ld22 = load i64, ptr %a18
  %cmp23 = icmp slt i64 %ld22, %call17
  br i1 %cmp23, label %iter_body20, label %iter_exit21
iter_body20:
  %ld24 = load ptr, ptr %a16
  %call25 = call i64 @axm_vec_at(ptr %ld24, i64 %ld22)
  store i64 %call25, ptr %a26
  %ld27 = load ptr, ptr %a13
  %ld28 = load i64, ptr %a26
  %ld29 = load i64, ptr %a1
  %bin30 = mul i64 %ld28, %ld29
  %ld31 = load i64, ptr %a26
  %bin32 = add i64 %bin30, %ld31
  %cast33 = bitcast float 1.0 to i32
  %cast34 = zext i32 %cast33 to i64
  call void @axm_vec_set(ptr %ld27, i64 %bin32, i64 %cast34)
  %ld35 = load i64, ptr %a18
  %bin36 = add i64 %ld35, 1
  store i64 %bin36, ptr %a18
  br label %iter_hdr19
iter_exit21:
  %call37 = call ptr @axm_vec_new(i64 0)
  %ld38 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call37, i64 %ld38)
  %ld39 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call37, i64 %ld39)
  %ld40 = load ptr, ptr %a13
  %call41 = call ptr @axm_tuple_new(i64 2)
  %cast42 = ptrtoint ptr %call37 to i64
  call void @axm_tuple_set(ptr %call41, i64 0, i64 %cast42)
  %cast43 = ptrtoint ptr %ld40 to i64
  call void @axm_tuple_set(ptr %call41, i64 1, i64 %cast43)
  ret ptr %call41
}


define internal ptr @axm_fn_tensor_f32_arange(float %p0, float %p1, float %p2) {
entry:
  %a71 = alloca ptr
  %a56 = alloca float
  %a49 = alloca ptr
  %a47 = alloca i1
  %a36 = alloca i1
  %a24 = alloca i1
  %a22 = alloca i1
  %a20 = alloca i64
  %a19 = alloca float
  %a17 = alloca ptr
  %a3 = alloca float
  %a2 = alloca float
  %a1 = alloca float
  store float %p0, ptr %a1
  store float %p1, ptr %a2
  store float %p2, ptr %a3
  %ld4 = load float, ptr %a3
  %cast5 = bitcast float %ld4 to i32
  %cast6 = zext i32 %cast5 to i64
  %cast7 = bitcast float 0.0 to i32
  %cast8 = zext i32 %cast7 to i64
  %cast9 = trunc i64 %cast6 to i32
  %cast10 = bitcast i32 %cast9 to float
  %cast11 = trunc i64 %cast8 to i32
  %cast12 = bitcast i32 %cast11 to float
  %cmp13 = fcmp oeq float %cast10, %cast12
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap(ptr @axm_str_145)
  unreachable
when_end15:
  %call16 = call ptr @axm_vec_new(i64 0)
  store ptr %call16, ptr %a17
  %ld18 = load float, ptr %a1
  store float %ld18, ptr %a19
  store i64 0, ptr %a20
  br label %loop_header21
loop_header21:
  %ld26 = load float, ptr %a3
  %cmp27 = fcmp ogt float %ld26, 0.0
  br i1 %cmp27, label %logic_next28, label %logic_short29
logic_end23:
  %ld46 = load i1, ptr %a22
  store i1 %ld46, ptr %a47
  %ld48 = load i1, ptr %a47
  br i1 %ld48, label %then50, label %else51
logic_end25:
  %ld33 = load i1, ptr %a24
  br i1 %ld33, label %logic_short35, label %logic_next34
logic_next28:
  %ld30 = load float, ptr %a19
  %ld31 = load float, ptr %a2
  %cmp32 = fcmp olt float %ld30, %ld31
  store i1 %cmp32, ptr %a24
  br label %logic_end25
logic_short29:
  store i1 false, ptr %a24
  br label %logic_end25
logic_next34:
  %ld38 = load float, ptr %a3
  %cmp39 = fcmp olt float %ld38, 0.0
  br i1 %cmp39, label %logic_next40, label %logic_short41
logic_short35:
  store i1 true, ptr %a22
  br label %logic_end23
logic_end37:
  %ld45 = load i1, ptr %a36
  store i1 %ld45, ptr %a22
  br label %logic_end23
logic_next40:
  %ld42 = load float, ptr %a19
  %ld43 = load float, ptr %a2
  %cmp44 = fcmp ogt float %ld42, %ld43
  store i1 %cmp44, ptr %a36
  br label %logic_end37
logic_short41:
  store i1 false, ptr %a36
  br label %logic_end37
then50:
  %ld53 = load float, ptr %a19
  %ld54 = load float, ptr %a3
  %bin55 = fadd float %ld53, %ld54
  store float %bin55, ptr %a56
  %ld57 = load ptr, ptr %a17
  %ld58 = load float, ptr %a19
  %cast59 = bitcast float %ld58 to i32
  %cast60 = zext i32 %cast59 to i64
  call void @axm_vec_push(ptr %ld57, i64 %cast60)
  %ld61 = load float, ptr %a56
  %ld62 = load i64, ptr %a20
  %bin63 = add i64 %ld62, 1
  store float %ld61, ptr %a19
  store i64 %bin63, ptr %a20
  br label %loop_header21
else51:
  %call64 = call ptr @axm_vec_new(i64 0)
  %ld65 = load i64, ptr %a20
  call void @axm_vec_push(ptr %call64, i64 %ld65)
  %ld66 = load ptr, ptr %a17
  %call67 = call ptr @axm_tuple_new(i64 2)
  %cast68 = ptrtoint ptr %call64 to i64
  call void @axm_tuple_set(ptr %call67, i64 0, i64 %cast68)
  %cast69 = ptrtoint ptr %ld66 to i64
  call void @axm_tuple_set(ptr %call67, i64 1, i64 %cast69)
  store ptr %call67, ptr %a49
  br label %ifend52
ifend52:
  %ld70 = load ptr, ptr %a49
  store ptr %ld70, ptr %a71
  br label %loop_exit72
loop_exit72:
  %ld73 = load ptr, ptr %a71
  ret ptr %ld73
}


define internal ptr @axm_fn_tensor_f32_from_rows(ptr %p0) {
entry:
  %a54 = alloca i64
  %a46 = alloca i64
  %a44 = alloca ptr
  %a34 = alloca ptr
  %a29 = alloca i64
  %a21 = alloca i64
  %a19 = alloca ptr
  %a16 = alloca ptr
  %a14 = alloca i64
  %a9 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %cmp4 = icmp eq i64 %call3, 0
  br i1 %cmp4, label %when_then5, label %when_end6
when_then5:
  call void @axm_trap(ptr @axm_str_146)
  unreachable
when_end6:
  %ld7 = load ptr, ptr %a1
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a1
  %call11 = call i64 @axm_vec_at(ptr %ld10, i64 0)
  %cast12 = inttoptr i64 %call11 to ptr
  %call13 = call i64 @axm_vec_len(ptr %cast12)
  store i64 %call13, ptr %a14
  %call15 = call ptr @axm_vec_new(i64 0)
  store ptr %call15, ptr %a16
  %ld17 = load i64, ptr %a9
  %call18 = call ptr @axm_range(i64 0, i64 %ld17, i64 1)
  store ptr %call18, ptr %a19
  %call20 = call i64 @axm_vec_len(ptr %call18)
  store i64 0, ptr %a21
  br label %iter_hdr22
iter_hdr22:
  %ld25 = load i64, ptr %a21
  %cmp26 = icmp slt i64 %ld25, %call20
  br i1 %cmp26, label %iter_body23, label %iter_exit24
iter_body23:
  %ld27 = load ptr, ptr %a19
  %call28 = call i64 @axm_vec_at(ptr %ld27, i64 %ld25)
  store i64 %call28, ptr %a29
  %ld30 = load ptr, ptr %a1
  %ld31 = load i64, ptr %a29
  %call32 = call i64 @axm_vec_at(ptr %ld30, i64 %ld31)
  %cast33 = inttoptr i64 %call32 to ptr
  store ptr %cast33, ptr %a34
  %ld35 = load ptr, ptr %a34
  %call36 = call i64 @axm_vec_len(ptr %ld35)
  %ld37 = load i64, ptr %a14
  %cmp38 = icmp eq i64 %call36, %ld37
  %bin39 = xor i1 %cmp38, true
  br i1 %bin39, label %when_then40, label %when_end41
iter_exit24:
  %call67 = call ptr @axm_vec_new(i64 0)
  %ld68 = load i64, ptr %a9
  call void @axm_vec_push(ptr %call67, i64 %ld68)
  %ld69 = load i64, ptr %a14
  call void @axm_vec_push(ptr %call67, i64 %ld69)
  %ld70 = load ptr, ptr %a16
  %call71 = call ptr @axm_tuple_new(i64 2)
  %cast72 = ptrtoint ptr %call67 to i64
  call void @axm_tuple_set(ptr %call71, i64 0, i64 %cast72)
  %cast73 = ptrtoint ptr %ld70 to i64
  call void @axm_tuple_set(ptr %call71, i64 1, i64 %cast73)
  ret ptr %call71
when_then40:
  call void @axm_trap(ptr @axm_str_147)
  unreachable
when_end41:
  %ld42 = load i64, ptr %a14
  %call43 = call ptr @axm_range(i64 0, i64 %ld42, i64 1)
  store ptr %call43, ptr %a44
  %call45 = call i64 @axm_vec_len(ptr %call43)
  store i64 0, ptr %a46
  br label %iter_hdr47
iter_hdr47:
  %ld50 = load i64, ptr %a46
  %cmp51 = icmp slt i64 %ld50, %call45
  br i1 %cmp51, label %iter_body48, label %iter_exit49
iter_body48:
  %ld52 = load ptr, ptr %a44
  %call53 = call i64 @axm_vec_at(ptr %ld52, i64 %ld50)
  store i64 %call53, ptr %a54
  %ld55 = load ptr, ptr %a16
  %ld56 = load ptr, ptr %a34
  %ld57 = load i64, ptr %a54
  %call58 = call i64 @axm_vec_at(ptr %ld56, i64 %ld57)
  %cast59 = trunc i64 %call58 to i32
  %cast60 = bitcast i32 %cast59 to float
  %cast61 = bitcast float %cast60 to i32
  %cast62 = zext i32 %cast61 to i64
  call void @axm_vec_push(ptr %ld55, i64 %cast62)
  %ld63 = load i64, ptr %a46
  %bin64 = add i64 %ld63, 1
  store i64 %bin64, ptr %a46
  br label %iter_hdr47
iter_exit49:
  %ld65 = load i64, ptr %a21
  %bin66 = add i64 %ld65, 1
  store i64 %bin66, ptr %a21
  br label %iter_hdr22
}


define internal ptr @axm_fn_tensor_f32_shape(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call ptr @axm_fn_tensor_shape_copy(ptr %cast4)
  ret ptr %call5
}


define internal i64 @axm_fn_tensor_f32_ndim(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  ret i64 %call5
}


define internal i64 @axm_fn_tensor_f32_size(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  ret i64 %call5
}


define internal ptr @axm_fn_tensor_f32_dtype(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  ret ptr @axm_str_148
}


define internal ptr @axm_fn_tensor_f32_to_vec(ptr %p0) {
entry:
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %ld7 = load ptr, ptr %a5
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %call9 = call ptr @axm_vec_slice(ptr %ld6, i64 0, i64 %call8)
  ret ptr %call9
}


define internal float @axm_fn_tensor_f32_item(ptr %p0) {
entry:
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %cmp8 = icmp eq i64 %call7, 1
  %bin9 = xor i1 %cmp8, true
  br i1 %bin9, label %when_then10, label %when_end11
when_then10:
  call void @axm_trap(ptr @axm_str_149)
  unreachable
when_end11:
  %ld12 = load ptr, ptr %a5
  %call13 = call i64 @axm_vec_at(ptr %ld12, i64 0)
  %cast14 = trunc i64 %call13 to i32
  %cast15 = bitcast i32 %cast14 to float
  ret float %cast15
}


define internal ptr @axm_fn_tensor_f32_matmul(ptr %p0, ptr %p1) {
entry:
  %a142 = alloca float
  %a139 = alloca float
  %a110 = alloca float
  %a105 = alloca float
  %a104 = alloca i64
  %a103 = alloca i64
  %a95 = alloca i64
  %a93 = alloca ptr
  %a90 = alloca i64
  %a82 = alloca i64
  %a80 = alloca ptr
  %a77 = alloca ptr
  %a60 = alloca ptr
  %a58 = alloca ptr
  %a54 = alloca ptr
  %a34 = alloca i64
  %a31 = alloca i64
  %a28 = alloca i64
  %a25 = alloca i64
  %a10 = alloca ptr
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_tuple_get(ptr %ld7, i64 0)
  %cast9 = inttoptr i64 %call8 to ptr
  store ptr %cast9, ptr %a10
  %ld11 = load ptr, ptr %a6
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %cmp13 = icmp eq i64 %call12, 2
  %bin14 = xor i1 %cmp13, true
  br i1 %bin14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap(ptr @axm_str_150)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a10
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %cmp19 = icmp eq i64 %call18, 2
  %bin20 = xor i1 %cmp19, true
  br i1 %bin20, label %when_then21, label %when_end22
when_then21:
  call void @axm_trap(ptr @axm_str_151)
  unreachable
when_end22:
  %ld23 = load ptr, ptr %a6
  %call24 = call i64 @axm_vec_at(ptr %ld23, i64 0)
  store i64 %call24, ptr %a25
  %ld26 = load ptr, ptr %a6
  %call27 = call i64 @axm_vec_at(ptr %ld26, i64 1)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a10
  %call30 = call i64 @axm_vec_at(ptr %ld29, i64 0)
  store i64 %call30, ptr %a31
  %ld32 = load ptr, ptr %a10
  %call33 = call i64 @axm_vec_at(ptr %ld32, i64 1)
  store i64 %call33, ptr %a34
  %ld35 = load i64, ptr %a28
  %ld36 = load i64, ptr %a31
  %cmp37 = icmp eq i64 %ld35, %ld36
  %bin38 = xor i1 %cmp37, true
  br i1 %bin38, label %when_then39, label %when_end40
when_then39:
  %ld41 = load i64, ptr %a28
  %ld42 = load i64, ptr %a31
  %call43 = call ptr @axm_vec_new(i64 0)
  %call44 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call44, i64 %ld41)
  %call45 = call ptr @axm_sb_finish(ptr %call44)
  %cast46 = ptrtoint ptr %call45 to i64
  call void @axm_vec_push(ptr %call43, i64 %cast46)
  %call47 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call47, i64 %ld42)
  %call48 = call ptr @axm_sb_finish(ptr %call47)
  %cast49 = ptrtoint ptr %call48 to i64
  call void @axm_vec_push(ptr %call43, i64 %cast49)
  %call50 = call ptr @axm_fmt(ptr @axm_str_152, ptr %call43)
  call void @axm_trap(ptr %call50)
  unreachable
when_end40:
  %ld51 = load ptr, ptr %a1
  %call52 = call i64 @axm_tuple_get(ptr %ld51, i64 1)
  %cast53 = inttoptr i64 %call52 to ptr
  store ptr %cast53, ptr %a54
  %ld55 = load ptr, ptr %a2
  %call56 = call i64 @axm_tuple_get(ptr %ld55, i64 1)
  %cast57 = inttoptr i64 %call56 to ptr
  store ptr %cast57, ptr %a58
  %call59 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call59, label %then61, label %else62
then61:
  %call64 = call ptr @axm_vec_new(i64 0)
  %ld65 = load i64, ptr %a25
  call void @axm_vec_push(ptr %call64, i64 %ld65)
  %ld66 = load i64, ptr %a34
  call void @axm_vec_push(ptr %call64, i64 %ld66)
  %ld67 = load ptr, ptr %a54
  %ld68 = load ptr, ptr %a58
  %ld69 = load i64, ptr %a25
  %ld70 = load i64, ptr %a34
  %ld71 = load i64, ptr %a28
  %call72 = call ptr @axm_fn_cuda_f32_matmul(ptr %ld67, ptr %ld68, i64 %ld69, i64 %ld70, i64 %ld71)
  %call73 = call ptr @axm_tuple_new(i64 2)
  %cast74 = ptrtoint ptr %call64 to i64
  call void @axm_tuple_set(ptr %call73, i64 0, i64 %cast74)
  %cast75 = ptrtoint ptr %call72 to i64
  call void @axm_tuple_set(ptr %call73, i64 1, i64 %cast75)
  store ptr %call73, ptr %a60
  br label %ifend63
else62:
  %call76 = call ptr @axm_vec_new(i64 0)
  store ptr %call76, ptr %a77
  %ld78 = load i64, ptr %a25
  %call79 = call ptr @axm_range(i64 0, i64 %ld78, i64 1)
  store ptr %call79, ptr %a80
  %call81 = call i64 @axm_vec_len(ptr %call79)
  store i64 0, ptr %a82
  br label %iter_hdr83
ifend63:
  %ld158 = load ptr, ptr %a60
  ret ptr %ld158
iter_hdr83:
  %ld86 = load i64, ptr %a82
  %cmp87 = icmp slt i64 %ld86, %call81
  br i1 %cmp87, label %iter_body84, label %iter_exit85
iter_body84:
  %ld88 = load ptr, ptr %a80
  %call89 = call i64 @axm_vec_at(ptr %ld88, i64 %ld86)
  store i64 %call89, ptr %a90
  %ld91 = load i64, ptr %a34
  %call92 = call ptr @axm_range(i64 0, i64 %ld91, i64 1)
  store ptr %call92, ptr %a93
  %call94 = call i64 @axm_vec_len(ptr %call92)
  store i64 0, ptr %a95
  br label %iter_hdr96
iter_exit85:
  %call151 = call ptr @axm_vec_new(i64 0)
  %ld152 = load i64, ptr %a25
  call void @axm_vec_push(ptr %call151, i64 %ld152)
  %ld153 = load i64, ptr %a34
  call void @axm_vec_push(ptr %call151, i64 %ld153)
  %ld154 = load ptr, ptr %a77
  %call155 = call ptr @axm_tuple_new(i64 2)
  %cast156 = ptrtoint ptr %call151 to i64
  call void @axm_tuple_set(ptr %call155, i64 0, i64 %cast156)
  %cast157 = ptrtoint ptr %ld154 to i64
  call void @axm_tuple_set(ptr %call155, i64 1, i64 %cast157)
  store ptr %call155, ptr %a60
  br label %ifend63
iter_hdr96:
  %ld99 = load i64, ptr %a95
  %cmp100 = icmp slt i64 %ld99, %call94
  br i1 %cmp100, label %iter_body97, label %iter_exit98
iter_body97:
  %ld101 = load ptr, ptr %a93
  %call102 = call i64 @axm_vec_at(ptr %ld101, i64 %ld99)
  store i64 %call102, ptr %a103
  store i64 0, ptr %a104
  store float 0.0, ptr %a105
  br label %loop_header106
iter_exit98:
  %ld149 = load i64, ptr %a82
  %bin150 = add i64 %ld149, 1
  store i64 %bin150, ptr %a82
  br label %iter_hdr83
loop_header106:
  %ld107 = load i64, ptr %a104
  %ld108 = load i64, ptr %a28
  %cmp109 = icmp eq i64 %ld107, %ld108
  br i1 %cmp109, label %then111, label %else112
then111:
  %ld114 = load float, ptr %a105
  store float %ld114, ptr %a110
  br label %ifend113
else112:
  %ld115 = load i64, ptr %a104
  %bin116 = add i64 %ld115, 1
  %ld117 = load float, ptr %a105
  %ld118 = load ptr, ptr %a54
  %ld119 = load i64, ptr %a90
  %ld120 = load i64, ptr %a28
  %bin121 = mul i64 %ld119, %ld120
  %ld122 = load i64, ptr %a104
  %bin123 = add i64 %bin121, %ld122
  %call124 = call i64 @axm_vec_at(ptr %ld118, i64 %bin123)
  %cast125 = trunc i64 %call124 to i32
  %cast126 = bitcast i32 %cast125 to float
  %ld127 = load ptr, ptr %a58
  %ld128 = load i64, ptr %a104
  %ld129 = load i64, ptr %a34
  %bin130 = mul i64 %ld128, %ld129
  %ld131 = load i64, ptr %a103
  %bin132 = add i64 %bin130, %ld131
  %call133 = call i64 @axm_vec_at(ptr %ld127, i64 %bin132)
  %cast134 = trunc i64 %call133 to i32
  %cast135 = bitcast i32 %cast134 to float
  %bin136 = fmul float %cast126, %cast135
  %bin137 = fadd float %ld117, %bin136
  store i64 %bin116, ptr %a104
  store float %bin137, ptr %a105
  br label %loop_header106
ifend113:
  %ld138 = load float, ptr %a110
  store float %ld138, ptr %a139
  br label %loop_exit140
loop_exit140:
  %ld141 = load float, ptr %a139
  store float %ld141, ptr %a142
  %ld143 = load ptr, ptr %a77
  %ld144 = load float, ptr %a142
  %cast145 = bitcast float %ld144 to i32
  %cast146 = zext i32 %cast145 to i64
  call void @axm_vec_push(ptr %ld143, i64 %cast146)
  %ld147 = load i64, ptr %a95
  %bin148 = add i64 %ld147, 1
  store i64 %bin148, ptr %a95
  br label %iter_hdr96
}


define internal ptr @axm_fn_tensor_f32_dot(ptr %p0, ptr %p1) {
entry:
  %a106 = alloca float
  %a103 = alloca float
  %a82 = alloca float
  %a77 = alloca float
  %a76 = alloca i64
  %a65 = alloca ptr
  %a56 = alloca i1
  %a55 = alloca ptr
  %a51 = alloca ptr
  %a31 = alloca i64
  %a28 = alloca i64
  %a11 = alloca i1
  %a10 = alloca ptr
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_tuple_get(ptr %ld7, i64 0)
  %cast9 = inttoptr i64 %call8 to ptr
  store ptr %cast9, ptr %a10
  %ld13 = load ptr, ptr %a6
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %cmp15 = icmp eq i64 %call14, 1
  %bin16 = xor i1 %cmp15, true
  br i1 %bin16, label %logic_short18, label %logic_next17
logic_end12:
  %ld23 = load i1, ptr %a11
  br i1 %ld23, label %when_then24, label %when_end25
logic_next17:
  %ld19 = load ptr, ptr %a10
  %call20 = call i64 @axm_vec_len(ptr %ld19)
  %cmp21 = icmp eq i64 %call20, 1
  %bin22 = xor i1 %cmp21, true
  store i1 %bin22, ptr %a11
  br label %logic_end12
logic_short18:
  store i1 true, ptr %a11
  br label %logic_end12
when_then24:
  call void @axm_trap(ptr @axm_str_153)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a6
  %call27 = call i64 @axm_vec_at(ptr %ld26, i64 0)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a10
  %call30 = call i64 @axm_vec_at(ptr %ld29, i64 0)
  store i64 %call30, ptr %a31
  %ld32 = load i64, ptr %a28
  %ld33 = load i64, ptr %a31
  %cmp34 = icmp eq i64 %ld32, %ld33
  %bin35 = xor i1 %cmp34, true
  br i1 %bin35, label %when_then36, label %when_end37
when_then36:
  %ld38 = load i64, ptr %a28
  %ld39 = load i64, ptr %a31
  %call40 = call ptr @axm_vec_new(i64 0)
  %call41 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call41, i64 %ld38)
  %call42 = call ptr @axm_sb_finish(ptr %call41)
  %cast43 = ptrtoint ptr %call42 to i64
  call void @axm_vec_push(ptr %call40, i64 %cast43)
  %call44 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call44, i64 %ld39)
  %call45 = call ptr @axm_sb_finish(ptr %call44)
  %cast46 = ptrtoint ptr %call45 to i64
  call void @axm_vec_push(ptr %call40, i64 %cast46)
  %call47 = call ptr @axm_fmt(ptr @axm_str_154, ptr %call40)
  call void @axm_trap(ptr %call47)
  unreachable
when_end37:
  %ld48 = load ptr, ptr %a1
  %call49 = call i64 @axm_tuple_get(ptr %ld48, i64 1)
  %cast50 = inttoptr i64 %call49 to ptr
  store ptr %cast50, ptr %a51
  %ld52 = load ptr, ptr %a2
  %call53 = call i64 @axm_tuple_get(ptr %ld52, i64 1)
  %cast54 = inttoptr i64 %call53 to ptr
  store ptr %cast54, ptr %a55
  %ld58 = load i64, ptr %a28
  %call59 = call i32 @axm_cmp_i64(i64 %ld58, i64 0)
  %cmp60 = icmp eq i32 %call59, 2
  br i1 %cmp60, label %logic_next61, label %logic_short62
logic_end57:
  %ld64 = load i1, ptr %a56
  br i1 %ld64, label %then66, label %else67
logic_next61:
  %call63 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call63, ptr %a56
  br label %logic_end57
logic_short62:
  store i1 false, ptr %a56
  br label %logic_end57
then66:
  %ld69 = load ptr, ptr %a51
  %ld70 = load ptr, ptr %a55
  %call71 = call ptr @axm_fn_cuda_f32_dot(ptr %ld69, ptr %ld70)
  %call72 = call i64 @axm_vec_at(ptr %call71, i64 0)
  %cast73 = trunc i64 %call72 to i32
  %cast74 = bitcast i32 %cast73 to float
  %call75 = call ptr @axm_fn_tensor_f32_scalar(float %cast74)
  store ptr %call75, ptr %a65
  br label %ifend68
else67:
  store i64 0, ptr %a76
  store float 0.0, ptr %a77
  br label %loop_header78
ifend68:
  %ld109 = load ptr, ptr %a65
  ret ptr %ld109
loop_header78:
  %ld79 = load i64, ptr %a76
  %ld80 = load i64, ptr %a28
  %cmp81 = icmp eq i64 %ld79, %ld80
  br i1 %cmp81, label %then83, label %else84
then83:
  %ld86 = load float, ptr %a77
  store float %ld86, ptr %a82
  br label %ifend85
else84:
  %ld87 = load i64, ptr %a76
  %bin88 = add i64 %ld87, 1
  %ld89 = load float, ptr %a77
  %ld90 = load ptr, ptr %a51
  %ld91 = load i64, ptr %a76
  %call92 = call i64 @axm_vec_at(ptr %ld90, i64 %ld91)
  %cast93 = trunc i64 %call92 to i32
  %cast94 = bitcast i32 %cast93 to float
  %ld95 = load ptr, ptr %a55
  %ld96 = load i64, ptr %a76
  %call97 = call i64 @axm_vec_at(ptr %ld95, i64 %ld96)
  %cast98 = trunc i64 %call97 to i32
  %cast99 = bitcast i32 %cast98 to float
  %bin100 = fmul float %cast94, %cast99
  %bin101 = fadd float %ld89, %bin100
  store i64 %bin88, ptr %a76
  store float %bin101, ptr %a77
  br label %loop_header78
ifend85:
  %ld102 = load float, ptr %a82
  store float %ld102, ptr %a103
  br label %loop_exit104
loop_exit104:
  %ld105 = load float, ptr %a103
  store float %ld105, ptr %a106
  %ld107 = load float, ptr %a106
  %call108 = call ptr @axm_fn_tensor_f32_scalar(float %ld107)
  store ptr %call108, ptr %a65
  br label %ifend68
}


define internal ptr @axm_fn_tensor_f32_transpose(ptr %p0) {
entry:
  %a119 = alloca ptr
  %a107 = alloca i64
  %a93 = alloca ptr
  %a88 = alloca i64
  %a87 = alloca ptr
  %a85 = alloca i64
  %a82 = alloca ptr
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a55 = alloca ptr
  %a43 = alloca i64
  %a35 = alloca i64
  %a33 = alloca ptr
  %a30 = alloca ptr
  %a16 = alloca ptr
  %a12 = alloca i64
  %a9 = alloca ptr
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  %cast8 = inttoptr i64 %call7 to ptr
  store ptr %cast8, ptr %a9
  %ld10 = load ptr, ptr %a5
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load i64, ptr %a12
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 1)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a5
  %call21 = call ptr @axm_fn_tensor_shape_copy(ptr %ld20)
  %ld22 = load ptr, ptr %a9
  %ld23 = load ptr, ptr %a9
  %call24 = call i64 @axm_vec_len(ptr %ld23)
  %call25 = call ptr @axm_vec_slice(ptr %ld22, i64 0, i64 %call24)
  %call26 = call ptr @axm_tuple_new(i64 2)
  %cast27 = ptrtoint ptr %call21 to i64
  call void @axm_tuple_set(ptr %call26, i64 0, i64 %cast27)
  %cast28 = ptrtoint ptr %call25 to i64
  call void @axm_tuple_set(ptr %call26, i64 1, i64 %cast28)
  store ptr %call26, ptr %a16
  br label %ifend19
else18:
  %call29 = call ptr @axm_vec_new(i64 0)
  store ptr %call29, ptr %a30
  %ld31 = load i64, ptr %a12
  %call32 = call ptr @axm_range(i64 0, i64 %ld31, i64 1)
  store ptr %call32, ptr %a33
  %call34 = call i64 @axm_vec_len(ptr %call32)
  store i64 0, ptr %a35
  br label %iter_hdr36
ifend19:
  %ld122 = load ptr, ptr %a16
  ret ptr %ld122
iter_hdr36:
  %ld39 = load i64, ptr %a35
  %cmp40 = icmp slt i64 %ld39, %call34
  br i1 %cmp40, label %iter_body37, label %iter_exit38
iter_body37:
  %ld41 = load ptr, ptr %a33
  %call42 = call i64 @axm_vec_at(ptr %ld41, i64 %ld39)
  store i64 %call42, ptr %a43
  %ld44 = load ptr, ptr %a30
  %ld45 = load ptr, ptr %a5
  %ld46 = load i64, ptr %a12
  %bin47 = sub i64 %ld46, 1
  %ld48 = load i64, ptr %a43
  %bin49 = sub i64 %bin47, %ld48
  %call50 = call i64 @axm_vec_at(ptr %ld45, i64 %bin49)
  call void @axm_vec_push(ptr %ld44, i64 %call50)
  %ld51 = load i64, ptr %a35
  %bin52 = add i64 %ld51, 1
  store i64 %bin52, ptr %a35
  br label %iter_hdr36
iter_exit38:
  %ld53 = load ptr, ptr %a5
  %call54 = call ptr @axm_fn_tensor_shape_strides(ptr %ld53)
  store ptr %call54, ptr %a55
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a12
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load ptr, ptr %a57
  %ld72 = load ptr, ptr %a55
  %ld73 = load i64, ptr %a12
  %bin74 = sub i64 %ld73, 1
  %ld75 = load i64, ptr %a70
  %bin76 = sub i64 %bin74, %ld75
  %call77 = call i64 @axm_vec_at(ptr %ld72, i64 %bin76)
  call void @axm_vec_push(ptr %ld71, i64 %call77)
  %ld78 = load i64, ptr %a62
  %bin79 = add i64 %ld78, 1
  store i64 %bin79, ptr %a62
  br label %iter_hdr63
iter_exit65:
  %ld80 = load ptr, ptr %a30
  %call81 = call ptr @axm_fn_tensor_shape_strides(ptr %ld80)
  store ptr %call81, ptr %a82
  %ld83 = load ptr, ptr %a30
  %call84 = call i64 @axm_fn_tensor_shape_size(ptr %ld83)
  store i64 %call84, ptr %a85
  %call86 = call ptr @axm_vec_new(i64 0)
  store ptr %call86, ptr %a87
  store i64 0, ptr %a88
  br label %loop_header89
loop_header89:
  %ld90 = load i64, ptr %a88
  %ld91 = load i64, ptr %a85
  %cmp92 = icmp eq i64 %ld90, %ld91
  br i1 %cmp92, label %then94, label %else95
then94:
  %ld97 = load ptr, ptr %a30
  %ld98 = load ptr, ptr %a87
  %call99 = call ptr @axm_tuple_new(i64 2)
  %cast100 = ptrtoint ptr %ld97 to i64
  call void @axm_tuple_set(ptr %call99, i64 0, i64 %cast100)
  %cast101 = ptrtoint ptr %ld98 to i64
  call void @axm_tuple_set(ptr %call99, i64 1, i64 %cast101)
  store ptr %call99, ptr %a93
  br label %ifend96
else95:
  %ld102 = load ptr, ptr %a57
  %ld103 = load ptr, ptr %a30
  %ld104 = load ptr, ptr %a82
  %ld105 = load i64, ptr %a88
  %call106 = call i64 @axm_fn_tensor_flat_offset(ptr %ld102, ptr %ld103, ptr %ld104, i64 %ld105)
  store i64 %call106, ptr %a107
  %ld108 = load ptr, ptr %a87
  %ld109 = load ptr, ptr %a9
  %ld110 = load i64, ptr %a107
  %call111 = call i64 @axm_vec_at(ptr %ld109, i64 %ld110)
  %cast112 = trunc i64 %call111 to i32
  %cast113 = bitcast i32 %cast112 to float
  %cast114 = bitcast float %cast113 to i32
  %cast115 = zext i32 %cast114 to i64
  call void @axm_vec_push(ptr %ld108, i64 %cast115)
  %ld116 = load i64, ptr %a88
  %bin117 = add i64 %ld116, 1
  store i64 %bin117, ptr %a88
  br label %loop_header89
ifend96:
  %ld118 = load ptr, ptr %a93
  store ptr %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load ptr, ptr %a119
  store ptr %ld121, ptr %a16
  br label %ifend19
}


define internal ptr @axm_fn_tensor_f32_reshape(ptr %p0, ptr %p1) {
entry:
  %a172 = alloca ptr
  %a152 = alloca i64
  %a138 = alloca i64
  %a134 = alloca i64
  %a126 = alloca i64
  %a124 = alloca ptr
  %a120 = alloca ptr
  %a107 = alloca i1
  %a106 = alloca i64
  %a88 = alloca i64
  %a74 = alloca i64
  %a68 = alloca i64
  %a60 = alloca i64
  %a57 = alloca i64
  %a54 = alloca ptr
  %a51 = alloca ptr
  %a28 = alloca i64
  %a18 = alloca ptr
  %a12 = alloca i64
  %a11 = alloca i64
  %a10 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_fn_tensor_shape_size(ptr %ld7)
  store i64 %call8, ptr %a9
  store i64 0, ptr %a10
  store i64 0, ptr %a11
  store i64 1, ptr %a12
  br label %loop_header13
loop_header13:
  %ld14 = load i64, ptr %a10
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %cmp17 = icmp eq i64 %ld14, %call16
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load i64, ptr %a11
  %ld23 = load i64, ptr %a12
  %call24 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call24, i64 0, i64 %ld22)
  call void @axm_tuple_set(ptr %call24, i64 1, i64 %ld23)
  store ptr %call24, ptr %a18
  br label %ifend21
else20:
  %ld25 = load ptr, ptr %a2
  %ld26 = load i64, ptr %a10
  %call27 = call i64 @axm_vec_at(ptr %ld25, i64 %ld26)
  store i64 %call27, ptr %a28
  %ld29 = load i64, ptr %a28
  %call30 = call i32 @axm_cmp_i64(i64 %ld29, i64 -1)
  %cmp31 = icmp eq i32 %call30, 0
  br i1 %cmp31, label %when_then32, label %when_end33
ifend21:
  %ld50 = load ptr, ptr %a18
  store ptr %ld50, ptr %a51
  br label %loop_exit52
when_then32:
  call void @axm_trap(ptr @axm_str_155)
  unreachable
when_end33:
  %ld34 = load i64, ptr %a28
  %cmp35 = icmp eq i64 %ld34, -1
  br i1 %cmp35, label %then36, label %else37
then36:
  %ld39 = load i64, ptr %a10
  %bin40 = add i64 %ld39, 1
  %ld41 = load i64, ptr %a11
  %bin42 = add i64 %ld41, 1
  %ld43 = load i64, ptr %a12
  store i64 %bin40, ptr %a10
  store i64 %bin42, ptr %a11
  store i64 %ld43, ptr %a12
  br label %loop_header13
else37:
  %ld44 = load i64, ptr %a10
  %bin45 = add i64 %ld44, 1
  %ld46 = load i64, ptr %a11
  %ld47 = load i64, ptr %a12
  %ld48 = load i64, ptr %a28
  %bin49 = mul i64 %ld47, %ld48
  store i64 %bin45, ptr %a10
  store i64 %ld46, ptr %a11
  store i64 %bin49, ptr %a12
  br label %loop_header13
ifend38:
  unreachable
loop_exit52:
  %ld53 = load ptr, ptr %a51
  store ptr %ld53, ptr %a54
  %ld55 = load ptr, ptr %a54
  %call56 = call i64 @axm_tuple_get(ptr %ld55, i64 0)
  store i64 %call56, ptr %a57
  %ld58 = load ptr, ptr %a54
  %call59 = call i64 @axm_tuple_get(ptr %ld58, i64 1)
  store i64 %call59, ptr %a60
  %ld61 = load i64, ptr %a57
  %call62 = call i32 @axm_cmp_i64(i64 %ld61, i64 1)
  %cmp63 = icmp eq i32 %call62, 2
  br i1 %cmp63, label %when_then64, label %when_end65
when_then64:
  call void @axm_trap(ptr @axm_str_156)
  unreachable
when_end65:
  %ld66 = load i64, ptr %a57
  %cmp67 = icmp eq i64 %ld66, 1
  br i1 %cmp67, label %then69, label %else70
then69:
  %ld72 = load i64, ptr %a60
  %cmp73 = icmp eq i64 %ld72, 0
  br i1 %cmp73, label %then75, label %else76
else70:
  store i64 0, ptr %a68
  br label %ifend71
ifend71:
  %ld105 = load i64, ptr %a68
  store i64 %ld105, ptr %a106
  %ld109 = load i64, ptr %a57
  %cmp110 = icmp eq i64 %ld109, 1
  br i1 %cmp110, label %logic_next111, label %logic_short112
then75:
  store i64 -1, ptr %a74
  br label %ifend77
else76:
  %ld78 = load i64, ptr %a9
  %ld79 = load i64, ptr %a60
  %bin80 = srem i64 %ld78, %ld79
  %cmp81 = icmp slt i64 %ld79, 0
  %bin82 = sub i64 0, %ld79
  %sel83 = select i1 %cmp81, i64 %bin82, i64 %ld79
  %cmp84 = icmp slt i64 %bin80, 0
  %bin85 = add i64 %bin80, %sel83
  %sel86 = select i1 %cmp84, i64 %bin85, i64 %bin80
  %cmp87 = icmp eq i64 %sel86, 0
  br i1 %cmp87, label %then89, label %else90
ifend77:
  %ld104 = load i64, ptr %a74
  store i64 %ld104, ptr %a68
  br label %ifend71
then89:
  %ld92 = load i64, ptr %a9
  %ld93 = load i64, ptr %a60
  %bin94 = srem i64 %ld92, %ld93
  %cmp95 = icmp slt i64 %ld93, 0
  %bin96 = sub i64 0, %ld93
  %sel97 = select i1 %cmp95, i64 %bin96, i64 %ld93
  %cmp98 = icmp slt i64 %bin94, 0
  %bin99 = add i64 %bin94, %sel97
  %sel100 = select i1 %cmp98, i64 %bin99, i64 %bin94
  %bin101 = sub i64 %ld92, %sel100
  %bin102 = sdiv i64 %bin101, %ld93
  store i64 %bin102, ptr %a88
  br label %ifend91
else90:
  store i64 -1, ptr %a88
  br label %ifend91
ifend91:
  %ld103 = load i64, ptr %a88
  store i64 %ld103, ptr %a74
  br label %ifend77
logic_end108:
  %ld116 = load i1, ptr %a107
  br i1 %ld116, label %when_then117, label %when_end118
logic_next111:
  %ld113 = load i64, ptr %a106
  %call114 = call i32 @axm_cmp_i64(i64 %ld113, i64 0)
  %cmp115 = icmp eq i32 %call114, 0
  store i1 %cmp115, ptr %a107
  br label %logic_end108
logic_short112:
  store i1 false, ptr %a107
  br label %logic_end108
when_then117:
  call void @axm_trap(ptr @axm_str_157)
  unreachable
when_end118:
  %call119 = call ptr @axm_vec_new(i64 0)
  store ptr %call119, ptr %a120
  %ld121 = load ptr, ptr %a2
  %call122 = call i64 @axm_vec_len(ptr %ld121)
  %call123 = call ptr @axm_range(i64 0, i64 %call122, i64 1)
  store ptr %call123, ptr %a124
  %call125 = call i64 @axm_vec_len(ptr %call123)
  store i64 0, ptr %a126
  br label %iter_hdr127
iter_hdr127:
  %ld130 = load i64, ptr %a126
  %cmp131 = icmp slt i64 %ld130, %call125
  br i1 %cmp131, label %iter_body128, label %iter_exit129
iter_body128:
  %ld132 = load ptr, ptr %a124
  %call133 = call i64 @axm_vec_at(ptr %ld132, i64 %ld130)
  store i64 %call133, ptr %a134
  %ld135 = load ptr, ptr %a2
  %ld136 = load i64, ptr %a134
  %call137 = call i64 @axm_vec_at(ptr %ld135, i64 %ld136)
  store i64 %call137, ptr %a138
  %ld139 = load i64, ptr %a138
  %cmp140 = icmp eq i64 %ld139, -1
  br i1 %cmp140, label %then141, label %else142
iter_exit129:
  %ld150 = load ptr, ptr %a120
  %call151 = call i64 @axm_fn_tensor_shape_size(ptr %ld150)
  store i64 %call151, ptr %a152
  %ld153 = load i64, ptr %a152
  %ld154 = load i64, ptr %a9
  %cmp155 = icmp eq i64 %ld153, %ld154
  %bin156 = xor i1 %cmp155, true
  br i1 %bin156, label %when_then157, label %when_end158
then141:
  %ld144 = load ptr, ptr %a120
  %ld145 = load i64, ptr %a106
  call void @axm_vec_push(ptr %ld144, i64 %ld145)
  br label %ifend143
else142:
  %ld146 = load ptr, ptr %a120
  %ld147 = load i64, ptr %a138
  call void @axm_vec_push(ptr %ld146, i64 %ld147)
  br label %ifend143
ifend143:
  %ld148 = load i64, ptr %a126
  %bin149 = add i64 %ld148, 1
  store i64 %bin149, ptr %a126
  br label %iter_hdr127
when_then157:
  %ld159 = load i64, ptr %a9
  %ld160 = load i64, ptr %a152
  %call161 = call ptr @axm_vec_new(i64 0)
  %call162 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call162, i64 %ld159)
  %call163 = call ptr @axm_sb_finish(ptr %call162)
  %cast164 = ptrtoint ptr %call163 to i64
  call void @axm_vec_push(ptr %call161, i64 %cast164)
  %call165 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call165, i64 %ld160)
  %call166 = call ptr @axm_sb_finish(ptr %call165)
  %cast167 = ptrtoint ptr %call166 to i64
  call void @axm_vec_push(ptr %call161, i64 %cast167)
  %call168 = call ptr @axm_fmt(ptr @axm_str_158, ptr %call161)
  call void @axm_trap(ptr %call168)
  unreachable
when_end158:
  %ld169 = load ptr, ptr %a1
  %call170 = call i64 @axm_tuple_get(ptr %ld169, i64 1)
  %cast171 = inttoptr i64 %call170 to ptr
  store ptr %cast171, ptr %a172
  %ld173 = load ptr, ptr %a120
  %ld174 = load ptr, ptr %a172
  %ld175 = load ptr, ptr %a172
  %call176 = call i64 @axm_vec_len(ptr %ld175)
  %call177 = call ptr @axm_vec_slice(ptr %ld174, i64 0, i64 %call176)
  %call178 = call ptr @axm_tuple_new(i64 2)
  %cast179 = ptrtoint ptr %ld173 to i64
  call void @axm_tuple_set(ptr %call178, i64 0, i64 %cast179)
  %cast180 = ptrtoint ptr %call177 to i64
  call void @axm_tuple_set(ptr %call178, i64 1, i64 %cast180)
  ret ptr %call178
}


define internal ptr @axm_fn_tensor_f32_reduce_sum(ptr %p0) {
entry:
  %a49 = alloca float
  %a34 = alloca float
  %a29 = alloca float
  %a28 = alloca i64
  %a18 = alloca ptr
  %a9 = alloca i1
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld11 = load i64, ptr %a8
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp eq i32 %call12, 2
  br i1 %cmp13, label %logic_next14, label %logic_short15
logic_end10:
  %ld17 = load i1, ptr %a9
  br i1 %ld17, label %then19, label %else20
logic_next14:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call16, ptr %a9
  br label %logic_end10
logic_short15:
  store i1 false, ptr %a9
  br label %logic_end10
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f32_reduce(i64 0, ptr %ld22)
  %call24 = call i64 @axm_vec_at(ptr %call23, i64 0)
  %cast25 = trunc i64 %call24 to i32
  %cast26 = bitcast i32 %cast25 to float
  %call27 = call ptr @axm_fn_tensor_f32_scalar(float %cast26)
  store ptr %call27, ptr %a18
  br label %ifend21
else20:
  store i64 0, ptr %a28
  store float 0.0, ptr %a29
  br label %loop_header30
ifend21:
  %ld53 = load ptr, ptr %a18
  ret ptr %ld53
loop_header30:
  %ld31 = load i64, ptr %a28
  %ld32 = load i64, ptr %a8
  %cmp33 = icmp eq i64 %ld31, %ld32
  br i1 %cmp33, label %then35, label %else36
then35:
  %ld38 = load float, ptr %a29
  store float %ld38, ptr %a34
  br label %ifend37
else36:
  %ld39 = load i64, ptr %a28
  %bin40 = add i64 %ld39, 1
  %ld41 = load float, ptr %a29
  %ld42 = load ptr, ptr %a5
  %ld43 = load i64, ptr %a28
  %call44 = call i64 @axm_vec_at(ptr %ld42, i64 %ld43)
  %cast45 = trunc i64 %call44 to i32
  %cast46 = bitcast i32 %cast45 to float
  %bin47 = fadd float %ld41, %cast46
  store i64 %bin40, ptr %a28
  store float %bin47, ptr %a29
  br label %loop_header30
ifend37:
  %ld48 = load float, ptr %a34
  store float %ld48, ptr %a49
  br label %loop_exit50
loop_exit50:
  %ld51 = load float, ptr %a49
  %call52 = call ptr @axm_fn_tensor_f32_scalar(float %ld51)
  store ptr %call52, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f32_reduce_prod(ptr %p0) {
entry:
  %a49 = alloca float
  %a34 = alloca float
  %a29 = alloca float
  %a28 = alloca i64
  %a18 = alloca ptr
  %a9 = alloca i1
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld11 = load i64, ptr %a8
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp eq i32 %call12, 2
  br i1 %cmp13, label %logic_next14, label %logic_short15
logic_end10:
  %ld17 = load i1, ptr %a9
  br i1 %ld17, label %then19, label %else20
logic_next14:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call16, ptr %a9
  br label %logic_end10
logic_short15:
  store i1 false, ptr %a9
  br label %logic_end10
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f32_reduce(i64 1, ptr %ld22)
  %call24 = call i64 @axm_vec_at(ptr %call23, i64 0)
  %cast25 = trunc i64 %call24 to i32
  %cast26 = bitcast i32 %cast25 to float
  %call27 = call ptr @axm_fn_tensor_f32_scalar(float %cast26)
  store ptr %call27, ptr %a18
  br label %ifend21
else20:
  store i64 0, ptr %a28
  store float 1.0, ptr %a29
  br label %loop_header30
ifend21:
  %ld53 = load ptr, ptr %a18
  ret ptr %ld53
loop_header30:
  %ld31 = load i64, ptr %a28
  %ld32 = load i64, ptr %a8
  %cmp33 = icmp eq i64 %ld31, %ld32
  br i1 %cmp33, label %then35, label %else36
then35:
  %ld38 = load float, ptr %a29
  store float %ld38, ptr %a34
  br label %ifend37
else36:
  %ld39 = load i64, ptr %a28
  %bin40 = add i64 %ld39, 1
  %ld41 = load float, ptr %a29
  %ld42 = load ptr, ptr %a5
  %ld43 = load i64, ptr %a28
  %call44 = call i64 @axm_vec_at(ptr %ld42, i64 %ld43)
  %cast45 = trunc i64 %call44 to i32
  %cast46 = bitcast i32 %cast45 to float
  %bin47 = fmul float %ld41, %cast46
  store i64 %bin40, ptr %a28
  store float %bin47, ptr %a29
  br label %loop_header30
ifend37:
  %ld48 = load float, ptr %a34
  store float %ld48, ptr %a49
  br label %loop_exit50
loop_exit50:
  %ld51 = load float, ptr %a49
  %call52 = call ptr @axm_fn_tensor_f32_scalar(float %ld51)
  store ptr %call52, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f32_reduce_mean(ptr %p0) {
entry:
  %a48 = alloca float
  %a45 = alloca float
  %a30 = alloca float
  %a25 = alloca float
  %a24 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_159)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f32_reduce(i64 2, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = trunc i64 %call20 to i32
  %cast22 = bitcast i32 %cast21 to float
  %call23 = call ptr @axm_fn_tensor_f32_scalar(float %cast22)
  store ptr %call23, ptr %a14
  br label %ifend17
else16:
  store i64 0, ptr %a24
  store float 0.0, ptr %a25
  br label %loop_header26
ifend17:
  %ld54 = load ptr, ptr %a14
  ret ptr %ld54
loop_header26:
  %ld27 = load i64, ptr %a24
  %ld28 = load i64, ptr %a8
  %cmp29 = icmp eq i64 %ld27, %ld28
  br i1 %cmp29, label %then31, label %else32
then31:
  %ld34 = load float, ptr %a25
  store float %ld34, ptr %a30
  br label %ifend33
else32:
  %ld35 = load i64, ptr %a24
  %bin36 = add i64 %ld35, 1
  %ld37 = load float, ptr %a25
  %ld38 = load ptr, ptr %a5
  %ld39 = load i64, ptr %a24
  %call40 = call i64 @axm_vec_at(ptr %ld38, i64 %ld39)
  %cast41 = trunc i64 %call40 to i32
  %cast42 = bitcast i32 %cast41 to float
  %bin43 = fadd float %ld37, %cast42
  store i64 %bin36, ptr %a24
  store float %bin43, ptr %a25
  br label %loop_header26
ifend33:
  %ld44 = load float, ptr %a30
  store float %ld44, ptr %a45
  br label %loop_exit46
loop_exit46:
  %ld47 = load float, ptr %a45
  store float %ld47, ptr %a48
  %ld49 = load float, ptr %a48
  %ld50 = load i64, ptr %a8
  %cast51 = sitofp i64 %ld50 to float
  %bin52 = fdiv float %ld49, %cast51
  %call53 = call ptr @axm_fn_tensor_f32_scalar(float %bin52)
  store ptr %call53, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f32_reduce_max(ptr %p0) {
entry:
  %a58 = alloca float
  %a50 = alloca float
  %a44 = alloca float
  %a34 = alloca float
  %a29 = alloca float
  %a24 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_160)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f32_reduce(i64 3, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = trunc i64 %call20 to i32
  %cast22 = bitcast i32 %cast21 to float
  %call23 = call ptr @axm_fn_tensor_f32_scalar(float %cast22)
  store ptr %call23, ptr %a14
  br label %ifend17
else16:
  store i64 1, ptr %a24
  %ld25 = load ptr, ptr %a5
  %call26 = call i64 @axm_vec_at(ptr %ld25, i64 0)
  %cast27 = trunc i64 %call26 to i32
  %cast28 = bitcast i32 %cast27 to float
  store float %cast28, ptr %a29
  br label %loop_header30
ifend17:
  %ld62 = load ptr, ptr %a14
  ret ptr %ld62
loop_header30:
  %ld31 = load i64, ptr %a24
  %ld32 = load i64, ptr %a8
  %cmp33 = icmp eq i64 %ld31, %ld32
  br i1 %cmp33, label %then35, label %else36
then35:
  %ld38 = load float, ptr %a29
  store float %ld38, ptr %a34
  br label %ifend37
else36:
  %ld39 = load ptr, ptr %a5
  %ld40 = load i64, ptr %a24
  %call41 = call i64 @axm_vec_at(ptr %ld39, i64 %ld40)
  %cast42 = trunc i64 %call41 to i32
  %cast43 = bitcast i32 %cast42 to float
  store float %cast43, ptr %a44
  %ld45 = load i64, ptr %a24
  %bin46 = add i64 %ld45, 1
  %ld47 = load float, ptr %a44
  %ld48 = load float, ptr %a29
  %cmp49 = fcmp ogt float %ld47, %ld48
  br i1 %cmp49, label %then51, label %else52
ifend37:
  %ld57 = load float, ptr %a34
  store float %ld57, ptr %a58
  br label %loop_exit59
then51:
  %ld54 = load float, ptr %a44
  store float %ld54, ptr %a50
  br label %ifend53
else52:
  %ld55 = load float, ptr %a29
  store float %ld55, ptr %a50
  br label %ifend53
ifend53:
  %ld56 = load float, ptr %a50
  store i64 %bin46, ptr %a24
  store float %ld56, ptr %a29
  br label %loop_header30
loop_exit59:
  %ld60 = load float, ptr %a58
  %call61 = call ptr @axm_fn_tensor_f32_scalar(float %ld60)
  store ptr %call61, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f32_reduce_min(ptr %p0) {
entry:
  %a58 = alloca float
  %a50 = alloca float
  %a44 = alloca float
  %a34 = alloca float
  %a29 = alloca float
  %a24 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_161)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f32_reduce(i64 4, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = trunc i64 %call20 to i32
  %cast22 = bitcast i32 %cast21 to float
  %call23 = call ptr @axm_fn_tensor_f32_scalar(float %cast22)
  store ptr %call23, ptr %a14
  br label %ifend17
else16:
  store i64 1, ptr %a24
  %ld25 = load ptr, ptr %a5
  %call26 = call i64 @axm_vec_at(ptr %ld25, i64 0)
  %cast27 = trunc i64 %call26 to i32
  %cast28 = bitcast i32 %cast27 to float
  store float %cast28, ptr %a29
  br label %loop_header30
ifend17:
  %ld62 = load ptr, ptr %a14
  ret ptr %ld62
loop_header30:
  %ld31 = load i64, ptr %a24
  %ld32 = load i64, ptr %a8
  %cmp33 = icmp eq i64 %ld31, %ld32
  br i1 %cmp33, label %then35, label %else36
then35:
  %ld38 = load float, ptr %a29
  store float %ld38, ptr %a34
  br label %ifend37
else36:
  %ld39 = load ptr, ptr %a5
  %ld40 = load i64, ptr %a24
  %call41 = call i64 @axm_vec_at(ptr %ld39, i64 %ld40)
  %cast42 = trunc i64 %call41 to i32
  %cast43 = bitcast i32 %cast42 to float
  store float %cast43, ptr %a44
  %ld45 = load i64, ptr %a24
  %bin46 = add i64 %ld45, 1
  %ld47 = load float, ptr %a44
  %ld48 = load float, ptr %a29
  %cmp49 = fcmp olt float %ld47, %ld48
  br i1 %cmp49, label %then51, label %else52
ifend37:
  %ld57 = load float, ptr %a34
  store float %ld57, ptr %a58
  br label %loop_exit59
then51:
  %ld54 = load float, ptr %a44
  store float %ld54, ptr %a50
  br label %ifend53
else52:
  %ld55 = load float, ptr %a29
  store float %ld55, ptr %a50
  br label %ifend53
ifend53:
  %ld56 = load float, ptr %a50
  store i64 %bin46, ptr %a24
  store float %ld56, ptr %a29
  br label %loop_header30
loop_exit59:
  %ld60 = load float, ptr %a58
  %call61 = call ptr @axm_fn_tensor_f32_scalar(float %ld60)
  store ptr %call61, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f32_axis_sum(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a251 = alloca float
  %a248 = alloca float
  %a245 = alloca float
  %a224 = alloca float
  %a219 = alloca float
  %a218 = alloca i64
  %a217 = alloca i64
  %a211 = alloca i64
  %a201 = alloca i64
  %a189 = alloca i64
  %a181 = alloca i64
  %a179 = alloca ptr
  %a174 = alloca ptr
  %a160 = alloca i64
  %a154 = alloca ptr
  %a145 = alloca i1
  %a135 = alloca i1
  %a134 = alloca i64
  %a130 = alloca i64
  %a127 = alloca i64
  %a114 = alloca i64
  %a109 = alloca i64
  %a108 = alloca i64
  %a107 = alloca i64
  %a104 = alloca i64
  %a91 = alloca i64
  %a86 = alloca i64
  %a85 = alloca i64
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a32 = alloca i1
  %a31 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i1
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i1 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load i64, ptr %a14
  %cmp16 = icmp eq i64 %ld15, 0
  br i1 %cmp16, label %when_then17, label %when_end18
when_then17:
  call void @axm_trap(ptr @axm_str_162)
  unreachable
when_end18:
  %ld19 = load i64, ptr %a2
  %call20 = call i32 @axm_cmp_i64(i64 %ld19, i64 0)
  %cmp21 = icmp eq i32 %call20, 0
  br i1 %cmp21, label %then23, label %else24
then23:
  %ld26 = load i64, ptr %a2
  %ld27 = load i64, ptr %a14
  %bin28 = add i64 %ld26, %ld27
  store i64 %bin28, ptr %a22
  br label %ifend25
else24:
  %ld29 = load i64, ptr %a2
  store i64 %ld29, ptr %a22
  br label %ifend25
ifend25:
  %ld30 = load i64, ptr %a22
  store i64 %ld30, ptr %a31
  %ld34 = load i64, ptr %a31
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %logic_short38, label %logic_next37
logic_end33:
  %ld43 = load i1, ptr %a32
  br i1 %ld43, label %when_then44, label %when_end45
logic_next37:
  %ld39 = load i64, ptr %a31
  %ld40 = load i64, ptr %a14
  %call41 = call i32 @axm_cmp_i64(i64 %ld39, i64 %ld40)
  %cmp42 = icmp ne i32 %call41, 0
  store i1 %cmp42, ptr %a32
  br label %logic_end33
logic_short38:
  store i1 true, ptr %a32
  br label %logic_end33
when_then44:
  %ld46 = load i64, ptr %a2
  %ld47 = load i64, ptr %a14
  %call48 = call ptr @axm_vec_new(i64 0)
  %call49 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call49, i64 %ld46)
  %call50 = call ptr @axm_sb_finish(ptr %call49)
  %cast51 = ptrtoint ptr %call50 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast51)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld47)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast54)
  %call55 = call ptr @axm_fmt(ptr @axm_str_163, ptr %call48)
  call void @axm_trap(ptr %call55)
  unreachable
when_end45:
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a14
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load i64, ptr %a70
  %ld72 = load i64, ptr %a31
  %cmp73 = icmp eq i64 %ld71, %ld72
  %bin74 = xor i1 %cmp73, true
  br i1 %bin74, label %when_then75, label %when_end76
iter_exit65:
  %ld83 = load i64, ptr %a31
  %bin84 = add i64 %ld83, 1
  store i64 %bin84, ptr %a85
  store i64 1, ptr %a86
  br label %loop_header87
when_then75:
  %ld77 = load ptr, ptr %a57
  %ld78 = load ptr, ptr %a7
  %ld79 = load i64, ptr %a70
  %call80 = call i64 @axm_vec_at(ptr %ld78, i64 %ld79)
  call void @axm_vec_push(ptr %ld77, i64 %call80)
  br label %when_end76
when_end76:
  %ld81 = load i64, ptr %a62
  %bin82 = add i64 %ld81, 1
  store i64 %bin82, ptr %a62
  br label %iter_hdr63
loop_header87:
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a14
  %cmp90 = icmp eq i64 %ld88, %ld89
  br i1 %cmp90, label %then92, label %else93
then92:
  %ld95 = load i64, ptr %a86
  store i64 %ld95, ptr %a91
  br label %ifend94
else93:
  %ld96 = load i64, ptr %a85
  %bin97 = add i64 %ld96, 1
  %ld98 = load i64, ptr %a86
  %ld99 = load ptr, ptr %a7
  %ld100 = load i64, ptr %a85
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  %bin102 = mul i64 %ld98, %call101
  store i64 %bin97, ptr %a85
  store i64 %bin102, ptr %a86
  br label %loop_header87
ifend94:
  %ld103 = load i64, ptr %a91
  store i64 %ld103, ptr %a104
  br label %loop_exit105
loop_exit105:
  %ld106 = load i64, ptr %a104
  store i64 %ld106, ptr %a107
  store i64 0, ptr %a108
  store i64 1, ptr %a109
  br label %loop_header110
loop_header110:
  %ld111 = load i64, ptr %a108
  %ld112 = load i64, ptr %a31
  %cmp113 = icmp eq i64 %ld111, %ld112
  br i1 %cmp113, label %then115, label %else116
then115:
  %ld118 = load i64, ptr %a109
  store i64 %ld118, ptr %a114
  br label %ifend117
else116:
  %ld119 = load i64, ptr %a108
  %bin120 = add i64 %ld119, 1
  %ld121 = load i64, ptr %a109
  %ld122 = load ptr, ptr %a7
  %ld123 = load i64, ptr %a108
  %call124 = call i64 @axm_vec_at(ptr %ld122, i64 %ld123)
  %bin125 = mul i64 %ld121, %call124
  store i64 %bin120, ptr %a108
  store i64 %bin125, ptr %a109
  br label %loop_header110
ifend117:
  %ld126 = load i64, ptr %a114
  store i64 %ld126, ptr %a127
  br label %loop_exit128
loop_exit128:
  %ld129 = load i64, ptr %a127
  store i64 %ld129, ptr %a130
  %ld131 = load ptr, ptr %a7
  %ld132 = load i64, ptr %a31
  %call133 = call i64 @axm_vec_at(ptr %ld131, i64 %ld132)
  store i64 %call133, ptr %a134
  %ld137 = load i1, ptr %a3
  br i1 %ld137, label %logic_next138, label %logic_short139
logic_end136:
  %ld142 = load i1, ptr %a135
  br i1 %ld142, label %when_then143, label %when_end144
logic_next138:
  %ld140 = load i64, ptr %a134
  %cmp141 = icmp eq i64 %ld140, 0
  store i1 %cmp141, ptr %a135
  br label %logic_end136
logic_short139:
  store i1 false, ptr %a135
  br label %logic_end136
when_then143:
  call void @axm_trap(ptr @axm_str_164)
  unreachable
when_end144:
  %ld147 = load i64, ptr %a134
  %call148 = call i32 @axm_cmp_i64(i64 %ld147, i64 0)
  %cmp149 = icmp eq i32 %call148, 2
  br i1 %cmp149, label %logic_next150, label %logic_short151
logic_end146:
  %ld153 = load i1, ptr %a145
  br i1 %ld153, label %then155, label %else156
logic_next150:
  %call152 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call152, ptr %a145
  br label %logic_end146
logic_short151:
  store i1 false, ptr %a145
  br label %logic_end146
then155:
  %ld158 = load ptr, ptr %a57
  %ld159 = load i1, ptr %a3
  br i1 %ld159, label %then161, label %else162
else156:
  %call173 = call ptr @axm_vec_new(i64 0)
  store ptr %call173, ptr %a174
  %ld175 = load i64, ptr %a130
  %ld176 = load i64, ptr %a107
  %bin177 = mul i64 %ld175, %ld176
  %call178 = call ptr @axm_range(i64 0, i64 %bin177, i64 1)
  store ptr %call178, ptr %a179
  %call180 = call i64 @axm_vec_len(ptr %call178)
  store i64 0, ptr %a181
  br label %iter_hdr182
ifend157:
  %ld270 = load ptr, ptr %a154
  ret ptr %ld270
then161:
  store i64 1, ptr %a160
  br label %ifend163
else162:
  store i64 0, ptr %a160
  br label %ifend163
ifend163:
  %ld164 = load i64, ptr %a160
  %ld165 = load ptr, ptr %a11
  %ld166 = load i64, ptr %a130
  %ld167 = load i64, ptr %a107
  %ld168 = load i64, ptr %a134
  %call169 = call ptr @axm_fn_cuda_f32_axis(i64 %ld164, ptr %ld165, i64 %ld166, i64 %ld167, i64 %ld168)
  %call170 = call ptr @axm_tuple_new(i64 2)
  %cast171 = ptrtoint ptr %ld158 to i64
  call void @axm_tuple_set(ptr %call170, i64 0, i64 %cast171)
  %cast172 = ptrtoint ptr %call169 to i64
  call void @axm_tuple_set(ptr %call170, i64 1, i64 %cast172)
  store ptr %call170, ptr %a154
  br label %ifend157
iter_hdr182:
  %ld185 = load i64, ptr %a181
  %cmp186 = icmp slt i64 %ld185, %call180
  br i1 %cmp186, label %iter_body183, label %iter_exit184
iter_body183:
  %ld187 = load ptr, ptr %a179
  %call188 = call i64 @axm_vec_at(ptr %ld187, i64 %ld185)
  store i64 %call188, ptr %a189
  %ld190 = load i64, ptr %a189
  %ld191 = load i64, ptr %a107
  %bin192 = srem i64 %ld190, %ld191
  %cmp193 = icmp slt i64 %ld191, 0
  %bin194 = sub i64 0, %ld191
  %sel195 = select i1 %cmp193, i64 %bin194, i64 %ld191
  %cmp196 = icmp slt i64 %bin192, 0
  %bin197 = add i64 %bin192, %sel195
  %sel198 = select i1 %cmp196, i64 %bin197, i64 %bin192
  %bin199 = sub i64 %ld190, %sel198
  %bin200 = sdiv i64 %bin199, %ld191
  store i64 %bin200, ptr %a201
  %ld202 = load i64, ptr %a189
  %ld203 = load i64, ptr %a107
  %bin204 = srem i64 %ld202, %ld203
  %cmp205 = icmp slt i64 %ld203, 0
  %bin206 = sub i64 0, %ld203
  %sel207 = select i1 %cmp205, i64 %bin206, i64 %ld203
  %cmp208 = icmp slt i64 %bin204, 0
  %bin209 = add i64 %bin204, %sel207
  %sel210 = select i1 %cmp208, i64 %bin209, i64 %bin204
  store i64 %sel210, ptr %a211
  %ld212 = load i64, ptr %a201
  %ld213 = load i64, ptr %a134
  %bin214 = mul i64 %ld212, %ld213
  %ld215 = load i64, ptr %a107
  %bin216 = mul i64 %bin214, %ld215
  store i64 %bin216, ptr %a217
  store i64 0, ptr %a218
  store float 0.0, ptr %a219
  br label %loop_header220
iter_exit184:
  %ld265 = load ptr, ptr %a57
  %ld266 = load ptr, ptr %a174
  %call267 = call ptr @axm_tuple_new(i64 2)
  %cast268 = ptrtoint ptr %ld265 to i64
  call void @axm_tuple_set(ptr %call267, i64 0, i64 %cast268)
  %cast269 = ptrtoint ptr %ld266 to i64
  call void @axm_tuple_set(ptr %call267, i64 1, i64 %cast269)
  store ptr %call267, ptr %a154
  br label %ifend157
loop_header220:
  %ld221 = load i64, ptr %a218
  %ld222 = load i64, ptr %a134
  %cmp223 = icmp eq i64 %ld221, %ld222
  br i1 %cmp223, label %then225, label %else226
then225:
  %ld228 = load float, ptr %a219
  store float %ld228, ptr %a224
  br label %ifend227
else226:
  %ld229 = load i64, ptr %a218
  %bin230 = add i64 %ld229, 1
  %ld231 = load float, ptr %a219
  %ld232 = load ptr, ptr %a11
  %ld233 = load i64, ptr %a217
  %ld234 = load i64, ptr %a211
  %bin235 = add i64 %ld233, %ld234
  %ld236 = load i64, ptr %a218
  %ld237 = load i64, ptr %a107
  %bin238 = mul i64 %ld236, %ld237
  %bin239 = add i64 %bin235, %bin238
  %call240 = call i64 @axm_vec_at(ptr %ld232, i64 %bin239)
  %cast241 = trunc i64 %call240 to i32
  %cast242 = bitcast i32 %cast241 to float
  %bin243 = fadd float %ld231, %cast242
  store i64 %bin230, ptr %a218
  store float %bin243, ptr %a219
  br label %loop_header220
ifend227:
  %ld244 = load float, ptr %a224
  store float %ld244, ptr %a245
  br label %loop_exit246
loop_exit246:
  %ld247 = load float, ptr %a245
  store float %ld247, ptr %a248
  %ld249 = load ptr, ptr %a174
  %ld250 = load i1, ptr %a3
  br i1 %ld250, label %then252, label %else253
then252:
  %ld255 = load float, ptr %a248
  %ld256 = load i64, ptr %a134
  %cast257 = sitofp i64 %ld256 to float
  %bin258 = fdiv float %ld255, %cast257
  store float %bin258, ptr %a251
  br label %ifend254
else253:
  %ld259 = load float, ptr %a248
  store float %ld259, ptr %a251
  br label %ifend254
ifend254:
  %ld260 = load float, ptr %a251
  %cast261 = bitcast float %ld260 to i32
  %cast262 = zext i32 %cast261 to i64
  call void @axm_vec_push(ptr %ld249, i64 %cast262)
  %ld263 = load i64, ptr %a181
  %bin264 = add i64 %ld263, 1
  store i64 %bin264, ptr %a181
  br label %iter_hdr182
}


define internal ptr @axm_fn_tensor_f32_axis_extreme(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a266 = alloca float
  %a263 = alloca float
  %a254 = alloca float
  %a244 = alloca float
  %a237 = alloca float
  %a233 = alloca float
  %a217 = alloca float
  %a212 = alloca float
  %a204 = alloca i64
  %a203 = alloca i64
  %a197 = alloca i64
  %a187 = alloca i64
  %a175 = alloca i64
  %a167 = alloca i64
  %a165 = alloca ptr
  %a160 = alloca ptr
  %a146 = alloca i64
  %a140 = alloca ptr
  %a134 = alloca i64
  %a130 = alloca i64
  %a127 = alloca i64
  %a114 = alloca i64
  %a109 = alloca i64
  %a108 = alloca i64
  %a107 = alloca i64
  %a104 = alloca i64
  %a91 = alloca i64
  %a86 = alloca i64
  %a85 = alloca i64
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a32 = alloca i1
  %a31 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i1
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i1 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load i64, ptr %a14
  %cmp16 = icmp eq i64 %ld15, 0
  br i1 %cmp16, label %when_then17, label %when_end18
when_then17:
  call void @axm_trap(ptr @axm_str_162)
  unreachable
when_end18:
  %ld19 = load i64, ptr %a2
  %call20 = call i32 @axm_cmp_i64(i64 %ld19, i64 0)
  %cmp21 = icmp eq i32 %call20, 0
  br i1 %cmp21, label %then23, label %else24
then23:
  %ld26 = load i64, ptr %a2
  %ld27 = load i64, ptr %a14
  %bin28 = add i64 %ld26, %ld27
  store i64 %bin28, ptr %a22
  br label %ifend25
else24:
  %ld29 = load i64, ptr %a2
  store i64 %ld29, ptr %a22
  br label %ifend25
ifend25:
  %ld30 = load i64, ptr %a22
  store i64 %ld30, ptr %a31
  %ld34 = load i64, ptr %a31
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %logic_short38, label %logic_next37
logic_end33:
  %ld43 = load i1, ptr %a32
  br i1 %ld43, label %when_then44, label %when_end45
logic_next37:
  %ld39 = load i64, ptr %a31
  %ld40 = load i64, ptr %a14
  %call41 = call i32 @axm_cmp_i64(i64 %ld39, i64 %ld40)
  %cmp42 = icmp ne i32 %call41, 0
  store i1 %cmp42, ptr %a32
  br label %logic_end33
logic_short38:
  store i1 true, ptr %a32
  br label %logic_end33
when_then44:
  %ld46 = load i64, ptr %a2
  %ld47 = load i64, ptr %a14
  %call48 = call ptr @axm_vec_new(i64 0)
  %call49 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call49, i64 %ld46)
  %call50 = call ptr @axm_sb_finish(ptr %call49)
  %cast51 = ptrtoint ptr %call50 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast51)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld47)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast54)
  %call55 = call ptr @axm_fmt(ptr @axm_str_163, ptr %call48)
  call void @axm_trap(ptr %call55)
  unreachable
when_end45:
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a14
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load i64, ptr %a70
  %ld72 = load i64, ptr %a31
  %cmp73 = icmp eq i64 %ld71, %ld72
  %bin74 = xor i1 %cmp73, true
  br i1 %bin74, label %when_then75, label %when_end76
iter_exit65:
  %ld83 = load i64, ptr %a31
  %bin84 = add i64 %ld83, 1
  store i64 %bin84, ptr %a85
  store i64 1, ptr %a86
  br label %loop_header87
when_then75:
  %ld77 = load ptr, ptr %a57
  %ld78 = load ptr, ptr %a7
  %ld79 = load i64, ptr %a70
  %call80 = call i64 @axm_vec_at(ptr %ld78, i64 %ld79)
  call void @axm_vec_push(ptr %ld77, i64 %call80)
  br label %when_end76
when_end76:
  %ld81 = load i64, ptr %a62
  %bin82 = add i64 %ld81, 1
  store i64 %bin82, ptr %a62
  br label %iter_hdr63
loop_header87:
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a14
  %cmp90 = icmp eq i64 %ld88, %ld89
  br i1 %cmp90, label %then92, label %else93
then92:
  %ld95 = load i64, ptr %a86
  store i64 %ld95, ptr %a91
  br label %ifend94
else93:
  %ld96 = load i64, ptr %a85
  %bin97 = add i64 %ld96, 1
  %ld98 = load i64, ptr %a86
  %ld99 = load ptr, ptr %a7
  %ld100 = load i64, ptr %a85
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  %bin102 = mul i64 %ld98, %call101
  store i64 %bin97, ptr %a85
  store i64 %bin102, ptr %a86
  br label %loop_header87
ifend94:
  %ld103 = load i64, ptr %a91
  store i64 %ld103, ptr %a104
  br label %loop_exit105
loop_exit105:
  %ld106 = load i64, ptr %a104
  store i64 %ld106, ptr %a107
  store i64 0, ptr %a108
  store i64 1, ptr %a109
  br label %loop_header110
loop_header110:
  %ld111 = load i64, ptr %a108
  %ld112 = load i64, ptr %a31
  %cmp113 = icmp eq i64 %ld111, %ld112
  br i1 %cmp113, label %then115, label %else116
then115:
  %ld118 = load i64, ptr %a109
  store i64 %ld118, ptr %a114
  br label %ifend117
else116:
  %ld119 = load i64, ptr %a108
  %bin120 = add i64 %ld119, 1
  %ld121 = load i64, ptr %a109
  %ld122 = load ptr, ptr %a7
  %ld123 = load i64, ptr %a108
  %call124 = call i64 @axm_vec_at(ptr %ld122, i64 %ld123)
  %bin125 = mul i64 %ld121, %call124
  store i64 %bin120, ptr %a108
  store i64 %bin125, ptr %a109
  br label %loop_header110
ifend117:
  %ld126 = load i64, ptr %a114
  store i64 %ld126, ptr %a127
  br label %loop_exit128
loop_exit128:
  %ld129 = load i64, ptr %a127
  store i64 %ld129, ptr %a130
  %ld131 = load ptr, ptr %a7
  %ld132 = load i64, ptr %a31
  %call133 = call i64 @axm_vec_at(ptr %ld131, i64 %ld132)
  store i64 %call133, ptr %a134
  %ld135 = load i64, ptr %a134
  %cmp136 = icmp eq i64 %ld135, 0
  br i1 %cmp136, label %when_then137, label %when_end138
when_then137:
  call void @axm_trap(ptr @axm_str_165)
  unreachable
when_end138:
  %call139 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call139, label %then141, label %else142
then141:
  %ld144 = load ptr, ptr %a57
  %ld145 = load i1, ptr %a3
  br i1 %ld145, label %then147, label %else148
else142:
  %call159 = call ptr @axm_vec_new(i64 0)
  store ptr %call159, ptr %a160
  %ld161 = load i64, ptr %a130
  %ld162 = load i64, ptr %a107
  %bin163 = mul i64 %ld161, %ld162
  %call164 = call ptr @axm_range(i64 0, i64 %bin163, i64 1)
  store ptr %call164, ptr %a165
  %call166 = call i64 @axm_vec_len(ptr %call164)
  store i64 0, ptr %a167
  br label %iter_hdr168
ifend143:
  %ld278 = load ptr, ptr %a140
  ret ptr %ld278
then147:
  store i64 2, ptr %a146
  br label %ifend149
else148:
  store i64 3, ptr %a146
  br label %ifend149
ifend149:
  %ld150 = load i64, ptr %a146
  %ld151 = load ptr, ptr %a11
  %ld152 = load i64, ptr %a130
  %ld153 = load i64, ptr %a107
  %ld154 = load i64, ptr %a134
  %call155 = call ptr @axm_fn_cuda_f32_axis(i64 %ld150, ptr %ld151, i64 %ld152, i64 %ld153, i64 %ld154)
  %call156 = call ptr @axm_tuple_new(i64 2)
  %cast157 = ptrtoint ptr %ld144 to i64
  call void @axm_tuple_set(ptr %call156, i64 0, i64 %cast157)
  %cast158 = ptrtoint ptr %call155 to i64
  call void @axm_tuple_set(ptr %call156, i64 1, i64 %cast158)
  store ptr %call156, ptr %a140
  br label %ifend143
iter_hdr168:
  %ld171 = load i64, ptr %a167
  %cmp172 = icmp slt i64 %ld171, %call166
  br i1 %cmp172, label %iter_body169, label %iter_exit170
iter_body169:
  %ld173 = load ptr, ptr %a165
  %call174 = call i64 @axm_vec_at(ptr %ld173, i64 %ld171)
  store i64 %call174, ptr %a175
  %ld176 = load i64, ptr %a175
  %ld177 = load i64, ptr %a107
  %bin178 = srem i64 %ld176, %ld177
  %cmp179 = icmp slt i64 %ld177, 0
  %bin180 = sub i64 0, %ld177
  %sel181 = select i1 %cmp179, i64 %bin180, i64 %ld177
  %cmp182 = icmp slt i64 %bin178, 0
  %bin183 = add i64 %bin178, %sel181
  %sel184 = select i1 %cmp182, i64 %bin183, i64 %bin178
  %bin185 = sub i64 %ld176, %sel184
  %bin186 = sdiv i64 %bin185, %ld177
  store i64 %bin186, ptr %a187
  %ld188 = load i64, ptr %a175
  %ld189 = load i64, ptr %a107
  %bin190 = srem i64 %ld188, %ld189
  %cmp191 = icmp slt i64 %ld189, 0
  %bin192 = sub i64 0, %ld189
  %sel193 = select i1 %cmp191, i64 %bin192, i64 %ld189
  %cmp194 = icmp slt i64 %bin190, 0
  %bin195 = add i64 %bin190, %sel193
  %sel196 = select i1 %cmp194, i64 %bin195, i64 %bin190
  store i64 %sel196, ptr %a197
  %ld198 = load i64, ptr %a187
  %ld199 = load i64, ptr %a134
  %bin200 = mul i64 %ld198, %ld199
  %ld201 = load i64, ptr %a107
  %bin202 = mul i64 %bin200, %ld201
  store i64 %bin202, ptr %a203
  store i64 1, ptr %a204
  %ld205 = load ptr, ptr %a11
  %ld206 = load i64, ptr %a203
  %ld207 = load i64, ptr %a197
  %bin208 = add i64 %ld206, %ld207
  %call209 = call i64 @axm_vec_at(ptr %ld205, i64 %bin208)
  %cast210 = trunc i64 %call209 to i32
  %cast211 = bitcast i32 %cast210 to float
  store float %cast211, ptr %a212
  br label %loop_header213
iter_exit170:
  %ld273 = load ptr, ptr %a57
  %ld274 = load ptr, ptr %a160
  %call275 = call ptr @axm_tuple_new(i64 2)
  %cast276 = ptrtoint ptr %ld273 to i64
  call void @axm_tuple_set(ptr %call275, i64 0, i64 %cast276)
  %cast277 = ptrtoint ptr %ld274 to i64
  call void @axm_tuple_set(ptr %call275, i64 1, i64 %cast277)
  store ptr %call275, ptr %a140
  br label %ifend143
loop_header213:
  %ld214 = load i64, ptr %a204
  %ld215 = load i64, ptr %a134
  %cmp216 = icmp eq i64 %ld214, %ld215
  br i1 %cmp216, label %then218, label %else219
then218:
  %ld221 = load float, ptr %a212
  store float %ld221, ptr %a217
  br label %ifend220
else219:
  %ld222 = load ptr, ptr %a11
  %ld223 = load i64, ptr %a203
  %ld224 = load i64, ptr %a197
  %bin225 = add i64 %ld223, %ld224
  %ld226 = load i64, ptr %a204
  %ld227 = load i64, ptr %a107
  %bin228 = mul i64 %ld226, %ld227
  %bin229 = add i64 %bin225, %bin228
  %call230 = call i64 @axm_vec_at(ptr %ld222, i64 %bin229)
  %cast231 = trunc i64 %call230 to i32
  %cast232 = bitcast i32 %cast231 to float
  store float %cast232, ptr %a233
  %ld234 = load i64, ptr %a204
  %bin235 = add i64 %ld234, 1
  %ld236 = load i1, ptr %a3
  br i1 %ld236, label %then238, label %else239
ifend220:
  %ld262 = load float, ptr %a217
  store float %ld262, ptr %a263
  br label %loop_exit264
then238:
  %ld241 = load float, ptr %a233
  %ld242 = load float, ptr %a212
  %cmp243 = fcmp ogt float %ld241, %ld242
  br i1 %cmp243, label %then245, label %else246
else239:
  %ld251 = load float, ptr %a233
  %ld252 = load float, ptr %a212
  %cmp253 = fcmp olt float %ld251, %ld252
  br i1 %cmp253, label %then255, label %else256
ifend240:
  %ld261 = load float, ptr %a237
  store i64 %bin235, ptr %a204
  store float %ld261, ptr %a212
  br label %loop_header213
then245:
  %ld248 = load float, ptr %a233
  store float %ld248, ptr %a244
  br label %ifend247
else246:
  %ld249 = load float, ptr %a212
  store float %ld249, ptr %a244
  br label %ifend247
ifend247:
  %ld250 = load float, ptr %a244
  store float %ld250, ptr %a237
  br label %ifend240
then255:
  %ld258 = load float, ptr %a233
  store float %ld258, ptr %a254
  br label %ifend257
else256:
  %ld259 = load float, ptr %a212
  store float %ld259, ptr %a254
  br label %ifend257
ifend257:
  %ld260 = load float, ptr %a254
  store float %ld260, ptr %a237
  br label %ifend240
loop_exit264:
  %ld265 = load float, ptr %a263
  store float %ld265, ptr %a266
  %ld267 = load ptr, ptr %a160
  %ld268 = load float, ptr %a266
  %cast269 = bitcast float %ld268 to i32
  %cast270 = zext i32 %cast269 to i64
  call void @axm_vec_push(ptr %ld267, i64 %cast270)
  %ld271 = load i64, ptr %a167
  %bin272 = add i64 %ld271, 1
  store i64 %bin272, ptr %a167
  br label %iter_hdr168
}


define internal ptr @axm_fn_tensor_f32_slice(ptr %p0, ptr %p1, ptr %p2) {
entry:
  %a158 = alloca ptr
  %a146 = alloca i64
  %a130 = alloca ptr
  %a125 = alloca i64
  %a124 = alloca ptr
  %a122 = alloca i64
  %a119 = alloca ptr
  %a116 = alloca i64
  %a113 = alloca i64
  %a96 = alloca i64
  %a91 = alloca i64
  %a90 = alloca i64
  %a61 = alloca i1
  %a60 = alloca i64
  %a56 = alloca i64
  %a52 = alloca i64
  %a48 = alloca i64
  %a40 = alloca i64
  %a38 = alloca ptr
  %a35 = alloca ptr
  %a33 = alloca ptr
  %a31 = alloca ptr
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %ld17 = load i64, ptr %a14
  %cmp18 = icmp eq i64 %call16, %ld17
  %bin19 = xor i1 %cmp18, true
  br i1 %bin19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap(ptr @axm_str_166)
  unreachable
when_end21:
  %ld22 = load ptr, ptr %a3
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %ld24 = load i64, ptr %a14
  %cmp25 = icmp eq i64 %call23, %ld24
  %bin26 = xor i1 %cmp25, true
  br i1 %bin26, label %when_then27, label %when_end28
when_then27:
  call void @axm_trap(ptr @axm_str_167)
  unreachable
when_end28:
  %ld29 = load ptr, ptr %a7
  %call30 = call ptr @axm_fn_tensor_shape_strides(ptr %ld29)
  store ptr %call30, ptr %a31
  %call32 = call ptr @axm_vec_new(i64 0)
  store ptr %call32, ptr %a33
  %call34 = call ptr @axm_vec_new(i64 0)
  store ptr %call34, ptr %a35
  %ld36 = load i64, ptr %a14
  %call37 = call ptr @axm_range(i64 0, i64 %ld36, i64 1)
  store ptr %call37, ptr %a38
  %call39 = call i64 @axm_vec_len(ptr %call37)
  store i64 0, ptr %a40
  br label %iter_hdr41
iter_hdr41:
  %ld44 = load i64, ptr %a40
  %cmp45 = icmp slt i64 %ld44, %call39
  br i1 %cmp45, label %iter_body42, label %iter_exit43
iter_body42:
  %ld46 = load ptr, ptr %a38
  %call47 = call i64 @axm_vec_at(ptr %ld46, i64 %ld44)
  store i64 %call47, ptr %a48
  %ld49 = load ptr, ptr %a2
  %ld50 = load i64, ptr %a48
  %call51 = call i64 @axm_vec_at(ptr %ld49, i64 %ld50)
  store i64 %call51, ptr %a52
  %ld53 = load ptr, ptr %a3
  %ld54 = load i64, ptr %a48
  %call55 = call i64 @axm_vec_at(ptr %ld53, i64 %ld54)
  store i64 %call55, ptr %a56
  %ld57 = load ptr, ptr %a7
  %ld58 = load i64, ptr %a48
  %call59 = call i64 @axm_vec_at(ptr %ld57, i64 %ld58)
  store i64 %call59, ptr %a60
  %ld63 = load i64, ptr %a52
  %call64 = call i32 @axm_cmp_i64(i64 %ld63, i64 0)
  %cmp65 = icmp eq i32 %call64, 0
  br i1 %cmp65, label %logic_short67, label %logic_next66
iter_exit43:
  store i64 0, ptr %a90
  store i64 0, ptr %a91
  br label %loop_header92
logic_end62:
  %ld79 = load i1, ptr %a61
  br i1 %ld79, label %when_then80, label %when_end81
logic_next66:
  %ld68 = load i64, ptr %a56
  %call69 = call i32 @axm_cmp_i64(i64 %ld68, i64 0)
  %cmp70 = icmp eq i32 %call69, 0
  br i1 %cmp70, label %logic_short72, label %logic_next71
logic_short67:
  store i1 true, ptr %a61
  br label %logic_end62
logic_next71:
  %ld73 = load i64, ptr %a52
  %ld74 = load i64, ptr %a56
  %bin75 = add i64 %ld73, %ld74
  %ld76 = load i64, ptr %a60
  %call77 = call i32 @axm_cmp_i64(i64 %bin75, i64 %ld76)
  %cmp78 = icmp eq i32 %call77, 2
  store i1 %cmp78, ptr %a61
  br label %logic_end62
logic_short72:
  store i1 true, ptr %a61
  br label %logic_end62
when_then80:
  call void @axm_trap(ptr @axm_str_168)
  unreachable
when_end81:
  %ld82 = load ptr, ptr %a33
  %ld83 = load i64, ptr %a56
  call void @axm_vec_push(ptr %ld82, i64 %ld83)
  %ld84 = load ptr, ptr %a35
  %ld85 = load ptr, ptr %a31
  %ld86 = load i64, ptr %a48
  %call87 = call i64 @axm_vec_at(ptr %ld85, i64 %ld86)
  call void @axm_vec_push(ptr %ld84, i64 %call87)
  %ld88 = load i64, ptr %a40
  %bin89 = add i64 %ld88, 1
  store i64 %bin89, ptr %a40
  br label %iter_hdr41
loop_header92:
  %ld93 = load i64, ptr %a90
  %ld94 = load i64, ptr %a14
  %cmp95 = icmp eq i64 %ld93, %ld94
  br i1 %cmp95, label %then97, label %else98
then97:
  %ld100 = load i64, ptr %a91
  store i64 %ld100, ptr %a96
  br label %ifend99
else98:
  %ld101 = load i64, ptr %a90
  %bin102 = add i64 %ld101, 1
  %ld103 = load i64, ptr %a91
  %ld104 = load ptr, ptr %a2
  %ld105 = load i64, ptr %a90
  %call106 = call i64 @axm_vec_at(ptr %ld104, i64 %ld105)
  %ld107 = load ptr, ptr %a31
  %ld108 = load i64, ptr %a90
  %call109 = call i64 @axm_vec_at(ptr %ld107, i64 %ld108)
  %bin110 = mul i64 %call106, %call109
  %bin111 = add i64 %ld103, %bin110
  store i64 %bin102, ptr %a90
  store i64 %bin111, ptr %a91
  br label %loop_header92
ifend99:
  %ld112 = load i64, ptr %a96
  store i64 %ld112, ptr %a113
  br label %loop_exit114
loop_exit114:
  %ld115 = load i64, ptr %a113
  store i64 %ld115, ptr %a116
  %ld117 = load ptr, ptr %a33
  %call118 = call ptr @axm_fn_tensor_shape_strides(ptr %ld117)
  store ptr %call118, ptr %a119
  %ld120 = load ptr, ptr %a33
  %call121 = call i64 @axm_fn_tensor_shape_size(ptr %ld120)
  store i64 %call121, ptr %a122
  %call123 = call ptr @axm_vec_new(i64 0)
  store ptr %call123, ptr %a124
  store i64 0, ptr %a125
  br label %loop_header126
loop_header126:
  %ld127 = load i64, ptr %a125
  %ld128 = load i64, ptr %a122
  %cmp129 = icmp eq i64 %ld127, %ld128
  br i1 %cmp129, label %then131, label %else132
then131:
  %ld134 = load ptr, ptr %a33
  %ld135 = load ptr, ptr %a124
  %call136 = call ptr @axm_tuple_new(i64 2)
  %cast137 = ptrtoint ptr %ld134 to i64
  call void @axm_tuple_set(ptr %call136, i64 0, i64 %cast137)
  %cast138 = ptrtoint ptr %ld135 to i64
  call void @axm_tuple_set(ptr %call136, i64 1, i64 %cast138)
  store ptr %call136, ptr %a130
  br label %ifend133
else132:
  %ld139 = load i64, ptr %a116
  %ld140 = load ptr, ptr %a35
  %ld141 = load ptr, ptr %a33
  %ld142 = load ptr, ptr %a119
  %ld143 = load i64, ptr %a125
  %call144 = call i64 @axm_fn_tensor_flat_offset(ptr %ld140, ptr %ld141, ptr %ld142, i64 %ld143)
  %bin145 = add i64 %ld139, %call144
  store i64 %bin145, ptr %a146
  %ld147 = load ptr, ptr %a124
  %ld148 = load ptr, ptr %a11
  %ld149 = load i64, ptr %a146
  %call150 = call i64 @axm_vec_at(ptr %ld148, i64 %ld149)
  %cast151 = trunc i64 %call150 to i32
  %cast152 = bitcast i32 %cast151 to float
  %cast153 = bitcast float %cast152 to i32
  %cast154 = zext i32 %cast153 to i64
  call void @axm_vec_push(ptr %ld147, i64 %cast154)
  %ld155 = load i64, ptr %a125
  %bin156 = add i64 %ld155, 1
  store i64 %bin156, ptr %a125
  br label %loop_header126
ifend133:
  %ld157 = load ptr, ptr %a130
  store ptr %ld157, ptr %a158
  br label %loop_exit159
loop_exit159:
  %ld160 = load ptr, ptr %a158
  ret ptr %ld160
}


define internal ptr @axm_fn_tensor_f32_row(ptr %p0, i64 %p1) {
entry:
  %a65 = alloca i64
  %a57 = alloca i64
  %a55 = alloca ptr
  %a49 = alloca ptr
  %a47 = alloca ptr
  %a45 = alloca ptr
  %a30 = alloca i1
  %a29 = alloca i64
  %a20 = alloca i64
  %a16 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %cmp11 = icmp eq i64 %ld10, 0
  br i1 %cmp11, label %when_then12, label %when_end13
when_then12:
  call void @axm_trap(ptr @axm_str_169)
  unreachable
when_end13:
  %ld14 = load ptr, ptr %a6
  %call15 = call i64 @axm_vec_at(ptr %ld14, i64 0)
  store i64 %call15, ptr %a16
  %ld17 = load i64, ptr %a2
  %call18 = call i32 @axm_cmp_i64(i64 %ld17, i64 0)
  %cmp19 = icmp eq i32 %call18, 0
  br i1 %cmp19, label %then21, label %else22
then21:
  %ld24 = load i64, ptr %a2
  %ld25 = load i64, ptr %a16
  %bin26 = add i64 %ld24, %ld25
  store i64 %bin26, ptr %a20
  br label %ifend23
else22:
  %ld27 = load i64, ptr %a2
  store i64 %ld27, ptr %a20
  br label %ifend23
ifend23:
  %ld28 = load i64, ptr %a20
  store i64 %ld28, ptr %a29
  %ld32 = load i64, ptr %a29
  %call33 = call i32 @axm_cmp_i64(i64 %ld32, i64 0)
  %cmp34 = icmp eq i32 %call33, 0
  br i1 %cmp34, label %logic_short36, label %logic_next35
logic_end31:
  %ld41 = load i1, ptr %a30
  br i1 %ld41, label %when_then42, label %when_end43
logic_next35:
  %ld37 = load i64, ptr %a29
  %ld38 = load i64, ptr %a16
  %call39 = call i32 @axm_cmp_i64(i64 %ld37, i64 %ld38)
  %cmp40 = icmp ne i32 %call39, 0
  store i1 %cmp40, ptr %a30
  br label %logic_end31
logic_short36:
  store i1 true, ptr %a30
  br label %logic_end31
when_then42:
  call void @axm_trap(ptr @axm_str_170)
  unreachable
when_end43:
  %call44 = call ptr @axm_vec_new(i64 0)
  store ptr %call44, ptr %a45
  %call46 = call ptr @axm_vec_new(i64 0)
  store ptr %call46, ptr %a47
  %call48 = call ptr @axm_vec_new(i64 0)
  store ptr %call48, ptr %a49
  %ld50 = load ptr, ptr %a45
  %ld51 = load i64, ptr %a29
  call void @axm_vec_push(ptr %ld50, i64 %ld51)
  %ld52 = load ptr, ptr %a47
  call void @axm_vec_push(ptr %ld52, i64 1)
  %ld53 = load i64, ptr %a9
  %call54 = call ptr @axm_range(i64 1, i64 %ld53, i64 1)
  store ptr %call54, ptr %a55
  %call56 = call i64 @axm_vec_len(ptr %call54)
  store i64 0, ptr %a57
  br label %iter_hdr58
iter_hdr58:
  %ld61 = load i64, ptr %a57
  %cmp62 = icmp slt i64 %ld61, %call56
  br i1 %cmp62, label %iter_body59, label %iter_exit60
iter_body59:
  %ld63 = load ptr, ptr %a55
  %call64 = call i64 @axm_vec_at(ptr %ld63, i64 %ld61)
  store i64 %call64, ptr %a65
  %ld66 = load ptr, ptr %a45
  call void @axm_vec_push(ptr %ld66, i64 0)
  %ld67 = load ptr, ptr %a47
  %ld68 = load ptr, ptr %a6
  %ld69 = load i64, ptr %a65
  %call70 = call i64 @axm_vec_at(ptr %ld68, i64 %ld69)
  call void @axm_vec_push(ptr %ld67, i64 %call70)
  %ld71 = load ptr, ptr %a49
  %ld72 = load ptr, ptr %a6
  %ld73 = load i64, ptr %a65
  %call74 = call i64 @axm_vec_at(ptr %ld72, i64 %ld73)
  call void @axm_vec_push(ptr %ld71, i64 %call74)
  %ld75 = load i64, ptr %a57
  %bin76 = add i64 %ld75, 1
  store i64 %bin76, ptr %a57
  br label %iter_hdr58
iter_exit60:
  %ld77 = load ptr, ptr %a1
  %ld78 = load ptr, ptr %a45
  %ld79 = load ptr, ptr %a47
  %call80 = call ptr @axm_fn_tensor_f32_slice(ptr %ld77, ptr %ld78, ptr %ld79)
  %ld81 = load ptr, ptr %a49
  %call82 = call ptr @axm_fn_tensor_f32_reshape(ptr %call80, ptr %ld81)
  ret ptr %call82
}


define internal float @axm_fn_tensor_f32_at(ptr %p0, ptr %p1) {
entry:
  %a79 = alloca i64
  %a76 = alloca i64
  %a52 = alloca i1
  %a51 = alloca i64
  %a42 = alloca i64
  %a38 = alloca i64
  %a34 = alloca i64
  %a26 = alloca i64
  %a21 = alloca i64
  %a20 = alloca i64
  %a19 = alloca ptr
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a2
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  %ld12 = load i64, ptr %a9
  %cmp13 = icmp eq i64 %call11, %ld12
  %bin14 = xor i1 %cmp13, true
  br i1 %bin14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap(ptr @axm_str_171)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a6
  %call18 = call ptr @axm_fn_tensor_shape_strides(ptr %ld17)
  store ptr %call18, ptr %a19
  store i64 0, ptr %a20
  store i64 0, ptr %a21
  br label %loop_header22
loop_header22:
  %ld23 = load i64, ptr %a20
  %ld24 = load i64, ptr %a9
  %cmp25 = icmp eq i64 %ld23, %ld24
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a21
  store i64 %ld30, ptr %a26
  br label %ifend29
else28:
  %ld31 = load ptr, ptr %a6
  %ld32 = load i64, ptr %a20
  %call33 = call i64 @axm_vec_at(ptr %ld31, i64 %ld32)
  store i64 %call33, ptr %a34
  %ld35 = load ptr, ptr %a2
  %ld36 = load i64, ptr %a20
  %call37 = call i64 @axm_vec_at(ptr %ld35, i64 %ld36)
  store i64 %call37, ptr %a38
  %ld39 = load i64, ptr %a38
  %call40 = call i32 @axm_cmp_i64(i64 %ld39, i64 0)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %then43, label %else44
ifend29:
  %ld75 = load i64, ptr %a26
  store i64 %ld75, ptr %a76
  br label %loop_exit77
then43:
  %ld46 = load i64, ptr %a38
  %ld47 = load i64, ptr %a34
  %bin48 = add i64 %ld46, %ld47
  store i64 %bin48, ptr %a42
  br label %ifend45
else44:
  %ld49 = load i64, ptr %a38
  store i64 %ld49, ptr %a42
  br label %ifend45
ifend45:
  %ld50 = load i64, ptr %a42
  store i64 %ld50, ptr %a51
  %ld54 = load i64, ptr %a51
  %call55 = call i32 @axm_cmp_i64(i64 %ld54, i64 0)
  %cmp56 = icmp eq i32 %call55, 0
  br i1 %cmp56, label %logic_short58, label %logic_next57
logic_end53:
  %ld63 = load i1, ptr %a52
  br i1 %ld63, label %when_then64, label %when_end65
logic_next57:
  %ld59 = load i64, ptr %a51
  %ld60 = load i64, ptr %a34
  %call61 = call i32 @axm_cmp_i64(i64 %ld59, i64 %ld60)
  %cmp62 = icmp ne i32 %call61, 0
  store i1 %cmp62, ptr %a52
  br label %logic_end53
logic_short58:
  store i1 true, ptr %a52
  br label %logic_end53
when_then64:
  call void @axm_trap(ptr @axm_str_172)
  unreachable
when_end65:
  %ld66 = load i64, ptr %a20
  %bin67 = add i64 %ld66, 1
  %ld68 = load i64, ptr %a21
  %ld69 = load i64, ptr %a51
  %ld70 = load ptr, ptr %a19
  %ld71 = load i64, ptr %a20
  %call72 = call i64 @axm_vec_at(ptr %ld70, i64 %ld71)
  %bin73 = mul i64 %ld69, %call72
  %bin74 = add i64 %ld68, %bin73
  store i64 %bin67, ptr %a20
  store i64 %bin74, ptr %a21
  br label %loop_header22
loop_exit77:
  %ld78 = load i64, ptr %a76
  store i64 %ld78, ptr %a79
  %ld80 = load ptr, ptr %a1
  %call81 = call i64 @axm_tuple_get(ptr %ld80, i64 1)
  %cast82 = inttoptr i64 %call81 to ptr
  %ld83 = load i64, ptr %a79
  %call84 = call i64 @axm_vec_at(ptr %cast82, i64 %ld83)
  %cast85 = trunc i64 %call84 to i32
  %cast86 = bitcast i32 %cast85 to float
  ret float %cast86
}


define internal ptr @axm_fn_tensor_f32_concat(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a235 = alloca ptr
  %a201 = alloca float
  %a195 = alloca i64
  %a188 = alloca i64
  %a181 = alloca i64
  %a149 = alloca ptr
  %a144 = alloca i64
  %a143 = alloca ptr
  %a141 = alloca i64
  %a137 = alloca i64
  %a134 = alloca ptr
  %a131 = alloca ptr
  %a128 = alloca ptr
  %a109 = alloca i64
  %a86 = alloca i1
  %a85 = alloca i64
  %a77 = alloca i64
  %a75 = alloca ptr
  %a72 = alloca ptr
  %a47 = alloca i1
  %a46 = alloca i64
  %a37 = alloca i64
  %a22 = alloca i64
  %a19 = alloca ptr
  %a15 = alloca ptr
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a1
  %call13 = call i64 @axm_tuple_get(ptr %ld12, i64 1)
  %cast14 = inttoptr i64 %call13 to ptr
  store ptr %cast14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_tuple_get(ptr %ld16, i64 1)
  %cast18 = inttoptr i64 %call17 to ptr
  store ptr %cast18, ptr %a19
  %ld20 = load ptr, ptr %a7
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  store i64 %call21, ptr %a22
  %ld23 = load i64, ptr %a22
  %ld24 = load ptr, ptr %a11
  %call25 = call i64 @axm_vec_len(ptr %ld24)
  %cmp26 = icmp eq i64 %ld23, %call25
  %bin27 = xor i1 %cmp26, true
  br i1 %bin27, label %when_then28, label %when_end29
when_then28:
  call void @axm_trap(ptr @axm_str_173)
  unreachable
when_end29:
  %ld30 = load i64, ptr %a22
  %cmp31 = icmp eq i64 %ld30, 0
  br i1 %cmp31, label %when_then32, label %when_end33
when_then32:
  call void @axm_trap(ptr @axm_str_174)
  unreachable
when_end33:
  %ld34 = load i64, ptr %a3
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %then38, label %else39
then38:
  %ld41 = load i64, ptr %a3
  %ld42 = load i64, ptr %a22
  %bin43 = add i64 %ld41, %ld42
  store i64 %bin43, ptr %a37
  br label %ifend40
else39:
  %ld44 = load i64, ptr %a3
  store i64 %ld44, ptr %a37
  br label %ifend40
ifend40:
  %ld45 = load i64, ptr %a37
  store i64 %ld45, ptr %a46
  %ld49 = load i64, ptr %a46
  %call50 = call i32 @axm_cmp_i64(i64 %ld49, i64 0)
  %cmp51 = icmp eq i32 %call50, 0
  br i1 %cmp51, label %logic_short53, label %logic_next52
logic_end48:
  %ld58 = load i1, ptr %a47
  br i1 %ld58, label %when_then59, label %when_end60
logic_next52:
  %ld54 = load i64, ptr %a46
  %ld55 = load i64, ptr %a22
  %call56 = call i32 @axm_cmp_i64(i64 %ld54, i64 %ld55)
  %cmp57 = icmp ne i32 %call56, 0
  store i1 %cmp57, ptr %a47
  br label %logic_end48
logic_short53:
  store i1 true, ptr %a47
  br label %logic_end48
when_then59:
  %ld61 = load i64, ptr %a3
  %ld62 = load i64, ptr %a22
  %call63 = call ptr @axm_vec_new(i64 0)
  %call64 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call64, i64 %ld61)
  %call65 = call ptr @axm_sb_finish(ptr %call64)
  %cast66 = ptrtoint ptr %call65 to i64
  call void @axm_vec_push(ptr %call63, i64 %cast66)
  %call67 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call67, i64 %ld62)
  %call68 = call ptr @axm_sb_finish(ptr %call67)
  %cast69 = ptrtoint ptr %call68 to i64
  call void @axm_vec_push(ptr %call63, i64 %cast69)
  %call70 = call ptr @axm_fmt(ptr @axm_str_175, ptr %call63)
  call void @axm_trap(ptr %call70)
  unreachable
when_end60:
  %call71 = call ptr @axm_vec_new(i64 0)
  store ptr %call71, ptr %a72
  %ld73 = load i64, ptr %a22
  %call74 = call ptr @axm_range(i64 0, i64 %ld73, i64 1)
  store ptr %call74, ptr %a75
  %call76 = call i64 @axm_vec_len(ptr %call74)
  store i64 0, ptr %a77
  br label %iter_hdr78
iter_hdr78:
  %ld81 = load i64, ptr %a77
  %cmp82 = icmp slt i64 %ld81, %call76
  br i1 %cmp82, label %iter_body79, label %iter_exit80
iter_body79:
  %ld83 = load ptr, ptr %a75
  %call84 = call i64 @axm_vec_at(ptr %ld83, i64 %ld81)
  store i64 %call84, ptr %a85
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a46
  %cmp90 = icmp eq i64 %ld88, %ld89
  %bin91 = xor i1 %cmp90, true
  br i1 %bin91, label %logic_next92, label %logic_short93
iter_exit80:
  %ld126 = load ptr, ptr %a7
  %call127 = call ptr @axm_fn_tensor_shape_strides(ptr %ld126)
  store ptr %call127, ptr %a128
  %ld129 = load ptr, ptr %a11
  %call130 = call ptr @axm_fn_tensor_shape_strides(ptr %ld129)
  store ptr %call130, ptr %a131
  %ld132 = load ptr, ptr %a72
  %call133 = call ptr @axm_fn_tensor_shape_strides(ptr %ld132)
  store ptr %call133, ptr %a134
  %ld135 = load ptr, ptr %a72
  %call136 = call i64 @axm_fn_tensor_shape_size(ptr %ld135)
  store i64 %call136, ptr %a137
  %ld138 = load ptr, ptr %a7
  %ld139 = load i64, ptr %a46
  %call140 = call i64 @axm_vec_at(ptr %ld138, i64 %ld139)
  store i64 %call140, ptr %a141
  %call142 = call ptr @axm_vec_new(i64 0)
  store ptr %call142, ptr %a143
  store i64 0, ptr %a144
  br label %loop_header145
logic_end87:
  %ld102 = load i1, ptr %a86
  br i1 %ld102, label %when_then103, label %when_end104
logic_next92:
  %ld94 = load ptr, ptr %a7
  %ld95 = load i64, ptr %a85
  %call96 = call i64 @axm_vec_at(ptr %ld94, i64 %ld95)
  %ld97 = load ptr, ptr %a11
  %ld98 = load i64, ptr %a85
  %call99 = call i64 @axm_vec_at(ptr %ld97, i64 %ld98)
  %cmp100 = icmp eq i64 %call96, %call99
  %bin101 = xor i1 %cmp100, true
  store i1 %bin101, ptr %a86
  br label %logic_end87
logic_short93:
  store i1 false, ptr %a86
  br label %logic_end87
when_then103:
  call void @axm_trap(ptr @axm_str_176)
  unreachable
when_end104:
  %ld105 = load ptr, ptr %a72
  %ld106 = load i64, ptr %a85
  %ld107 = load i64, ptr %a46
  %cmp108 = icmp eq i64 %ld106, %ld107
  br i1 %cmp108, label %then110, label %else111
then110:
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a85
  %call115 = call i64 @axm_vec_at(ptr %ld113, i64 %ld114)
  %ld116 = load ptr, ptr %a11
  %ld117 = load i64, ptr %a85
  %call118 = call i64 @axm_vec_at(ptr %ld116, i64 %ld117)
  %bin119 = add i64 %call115, %call118
  store i64 %bin119, ptr %a109
  br label %ifend112
else111:
  %ld120 = load ptr, ptr %a7
  %ld121 = load i64, ptr %a85
  %call122 = call i64 @axm_vec_at(ptr %ld120, i64 %ld121)
  store i64 %call122, ptr %a109
  br label %ifend112
ifend112:
  %ld123 = load i64, ptr %a109
  call void @axm_vec_push(ptr %ld105, i64 %ld123)
  %ld124 = load i64, ptr %a77
  %bin125 = add i64 %ld124, 1
  store i64 %bin125, ptr %a77
  br label %iter_hdr78
loop_header145:
  %ld146 = load i64, ptr %a144
  %ld147 = load i64, ptr %a137
  %cmp148 = icmp eq i64 %ld146, %ld147
  br i1 %cmp148, label %then150, label %else151
then150:
  %ld153 = load ptr, ptr %a72
  %ld154 = load ptr, ptr %a143
  %call155 = call ptr @axm_tuple_new(i64 2)
  %cast156 = ptrtoint ptr %ld153 to i64
  call void @axm_tuple_set(ptr %call155, i64 0, i64 %cast156)
  %cast157 = ptrtoint ptr %ld154 to i64
  call void @axm_tuple_set(ptr %call155, i64 1, i64 %cast157)
  store ptr %call155, ptr %a149
  br label %ifend152
else151:
  %ld158 = load i64, ptr %a144
  %ld159 = load ptr, ptr %a134
  %ld160 = load i64, ptr %a46
  %call161 = call i64 @axm_vec_at(ptr %ld159, i64 %ld160)
  %bin162 = srem i64 %ld158, %call161
  %cmp163 = icmp slt i64 %call161, 0
  %bin164 = sub i64 0, %call161
  %sel165 = select i1 %cmp163, i64 %bin164, i64 %call161
  %cmp166 = icmp slt i64 %bin162, 0
  %bin167 = add i64 %bin162, %sel165
  %sel168 = select i1 %cmp166, i64 %bin167, i64 %bin162
  %bin169 = sub i64 %ld158, %sel168
  %bin170 = sdiv i64 %bin169, %call161
  %ld171 = load ptr, ptr %a72
  %ld172 = load i64, ptr %a46
  %call173 = call i64 @axm_vec_at(ptr %ld171, i64 %ld172)
  %bin174 = srem i64 %bin170, %call173
  %cmp175 = icmp slt i64 %call173, 0
  %bin176 = sub i64 0, %call173
  %sel177 = select i1 %cmp175, i64 %bin176, i64 %call173
  %cmp178 = icmp slt i64 %bin174, 0
  %bin179 = add i64 %bin174, %sel177
  %sel180 = select i1 %cmp178, i64 %bin179, i64 %bin174
  store i64 %sel180, ptr %a181
  %ld182 = load ptr, ptr %a128
  %ld183 = load ptr, ptr %a72
  %ld184 = load ptr, ptr %a134
  %ld185 = load i64, ptr %a144
  %ld186 = load i64, ptr %a46
  %call187 = call i64 @axm_fn_tensor_concat_base(ptr %ld182, ptr %ld183, ptr %ld184, i64 %ld185, i64 %ld186)
  store i64 %call187, ptr %a188
  %ld189 = load ptr, ptr %a131
  %ld190 = load ptr, ptr %a72
  %ld191 = load ptr, ptr %a134
  %ld192 = load i64, ptr %a144
  %ld193 = load i64, ptr %a46
  %call194 = call i64 @axm_fn_tensor_concat_base(ptr %ld189, ptr %ld190, ptr %ld191, i64 %ld192, i64 %ld193)
  store i64 %call194, ptr %a195
  %ld196 = load ptr, ptr %a143
  %ld197 = load i64, ptr %a181
  %ld198 = load i64, ptr %a141
  %call199 = call i32 @axm_cmp_i64(i64 %ld197, i64 %ld198)
  %cmp200 = icmp eq i32 %call199, 0
  br i1 %cmp200, label %then202, label %else203
ifend152:
  %ld234 = load ptr, ptr %a149
  store ptr %ld234, ptr %a235
  br label %loop_exit236
then202:
  %ld205 = load ptr, ptr %a15
  %ld206 = load i64, ptr %a188
  %ld207 = load i64, ptr %a181
  %ld208 = load ptr, ptr %a128
  %ld209 = load i64, ptr %a46
  %call210 = call i64 @axm_vec_at(ptr %ld208, i64 %ld209)
  %bin211 = mul i64 %ld207, %call210
  %bin212 = add i64 %ld206, %bin211
  %call213 = call i64 @axm_vec_at(ptr %ld205, i64 %bin212)
  %cast214 = trunc i64 %call213 to i32
  %cast215 = bitcast i32 %cast214 to float
  store float %cast215, ptr %a201
  br label %ifend204
else203:
  %ld216 = load ptr, ptr %a19
  %ld217 = load i64, ptr %a195
  %ld218 = load i64, ptr %a181
  %ld219 = load i64, ptr %a141
  %bin220 = sub i64 %ld218, %ld219
  %ld221 = load ptr, ptr %a131
  %ld222 = load i64, ptr %a46
  %call223 = call i64 @axm_vec_at(ptr %ld221, i64 %ld222)
  %bin224 = mul i64 %bin220, %call223
  %bin225 = add i64 %ld217, %bin224
  %call226 = call i64 @axm_vec_at(ptr %ld216, i64 %bin225)
  %cast227 = trunc i64 %call226 to i32
  %cast228 = bitcast i32 %cast227 to float
  store float %cast228, ptr %a201
  br label %ifend204
ifend204:
  %ld229 = load float, ptr %a201
  %cast230 = bitcast float %ld229 to i32
  %cast231 = zext i32 %cast230 to i64
  call void @axm_vec_push(ptr %ld196, i64 %cast231)
  %ld232 = load i64, ptr %a144
  %bin233 = add i64 %ld232, 1
  store i64 %bin233, ptr %a144
  br label %loop_header145
loop_exit236:
  %ld237 = load ptr, ptr %a235
  ret ptr %ld237
}


define internal ptr @axm_fn_tensor_f32_softmax(ptr %p0) {
entry:
  %a180 = alloca i64
  %a172 = alloca i64
  %a170 = alloca ptr
  %a167 = alloca float
  %a164 = alloca float
  %a150 = alloca float
  %a133 = alloca float
  %a128 = alloca float
  %a127 = alloca i64
  %a126 = alloca float
  %a123 = alloca float
  %a115 = alloca float
  %a109 = alloca float
  %a97 = alloca float
  %a92 = alloca float
  %a86 = alloca i64
  %a85 = alloca i64
  %a81 = alloca i64
  %a73 = alloca i64
  %a71 = alloca ptr
  %a68 = alloca ptr
  %a51 = alloca ptr
  %a45 = alloca i64
  %a30 = alloca i64
  %a17 = alloca i64
  %a12 = alloca i64
  %a9 = alloca ptr
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  %cast8 = inttoptr i64 %call7 to ptr
  store ptr %cast8, ptr %a9
  %ld10 = load ptr, ptr %a5
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load ptr, ptr %a1
  %call14 = call i64 @axm_tuple_get(ptr %ld13, i64 1)
  %cast15 = inttoptr i64 %call14 to ptr
  %call16 = call i64 @axm_vec_len(ptr %cast15)
  store i64 %call16, ptr %a17
  %ld18 = load i64, ptr %a12
  %cmp19 = icmp eq i64 %ld18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap(ptr @axm_str_177)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a17
  %cmp23 = icmp eq i64 %ld22, 0
  br i1 %cmp23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap(ptr @axm_str_178)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a5
  %ld27 = load i64, ptr %a12
  %bin28 = sub i64 %ld27, 1
  %call29 = call i64 @axm_vec_at(ptr %ld26, i64 %bin28)
  store i64 %call29, ptr %a30
  %ld31 = load i64, ptr %a17
  %ld32 = load ptr, ptr %a5
  %ld33 = load i64, ptr %a12
  %bin34 = sub i64 %ld33, 1
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %bin34)
  %bin36 = srem i64 %ld31, %call35
  %cmp37 = icmp slt i64 %call35, 0
  %bin38 = sub i64 0, %call35
  %sel39 = select i1 %cmp37, i64 %bin38, i64 %call35
  %cmp40 = icmp slt i64 %bin36, 0
  %bin41 = add i64 %bin36, %sel39
  %sel42 = select i1 %cmp40, i64 %bin41, i64 %bin36
  %bin43 = sub i64 %ld31, %sel42
  %bin44 = sdiv i64 %bin43, %call35
  store i64 %bin44, ptr %a45
  %ld46 = load i64, ptr %a30
  %cmp47 = icmp eq i64 %ld46, 0
  br i1 %cmp47, label %when_then48, label %when_end49
when_then48:
  call void @axm_trap(ptr @axm_str_179)
  unreachable
when_end49:
  %call50 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call50, label %then52, label %else53
then52:
  %ld55 = load ptr, ptr %a5
  %call56 = call ptr @axm_fn_tensor_shape_copy(ptr %ld55)
  %ld57 = load ptr, ptr %a9
  %ld58 = load i64, ptr %a45
  %ld59 = load i64, ptr %a30
  %call60 = call ptr @axm_fn_cuda_f32_softmax(ptr %ld57, i64 %ld58, i64 %ld59)
  %call61 = call ptr @axm_tuple_new(i64 2)
  %cast62 = ptrtoint ptr %call56 to i64
  call void @axm_tuple_set(ptr %call61, i64 0, i64 %cast62)
  %cast63 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call61, i64 1, i64 %cast63)
  store ptr %call61, ptr %a51
  br label %ifend54
else53:
  %ld64 = load i64, ptr %a17
  %cast65 = bitcast float 0.0 to i32
  %cast66 = zext i32 %cast65 to i64
  %call67 = call ptr @axm_vec_fill(i64 %ld64, i64 %cast66)
  store ptr %call67, ptr %a68
  %ld69 = load i64, ptr %a45
  %call70 = call ptr @axm_range(i64 0, i64 %ld69, i64 1)
  store ptr %call70, ptr %a71
  %call72 = call i64 @axm_vec_len(ptr %call70)
  store i64 0, ptr %a73
  br label %iter_hdr74
ifend54:
  %ld206 = load ptr, ptr %a51
  ret ptr %ld206
iter_hdr74:
  %ld77 = load i64, ptr %a73
  %cmp78 = icmp slt i64 %ld77, %call72
  br i1 %cmp78, label %iter_body75, label %iter_exit76
iter_body75:
  %ld79 = load ptr, ptr %a71
  %call80 = call i64 @axm_vec_at(ptr %ld79, i64 %ld77)
  store i64 %call80, ptr %a81
  %ld82 = load i64, ptr %a81
  %ld83 = load i64, ptr %a30
  %bin84 = mul i64 %ld82, %ld83
  store i64 %bin84, ptr %a85
  store i64 1, ptr %a86
  %ld87 = load ptr, ptr %a9
  %ld88 = load i64, ptr %a85
  %call89 = call i64 @axm_vec_at(ptr %ld87, i64 %ld88)
  %cast90 = trunc i64 %call89 to i32
  %cast91 = bitcast i32 %cast90 to float
  store float %cast91, ptr %a92
  br label %loop_header93
iter_exit76:
  %ld200 = load ptr, ptr %a5
  %call201 = call ptr @axm_fn_tensor_shape_copy(ptr %ld200)
  %ld202 = load ptr, ptr %a68
  %call203 = call ptr @axm_tuple_new(i64 2)
  %cast204 = ptrtoint ptr %call201 to i64
  call void @axm_tuple_set(ptr %call203, i64 0, i64 %cast204)
  %cast205 = ptrtoint ptr %ld202 to i64
  call void @axm_tuple_set(ptr %call203, i64 1, i64 %cast205)
  store ptr %call203, ptr %a51
  br label %ifend54
loop_header93:
  %ld94 = load i64, ptr %a86
  %ld95 = load i64, ptr %a30
  %cmp96 = icmp eq i64 %ld94, %ld95
  br i1 %cmp96, label %then98, label %else99
then98:
  %ld101 = load float, ptr %a92
  store float %ld101, ptr %a97
  br label %ifend100
else99:
  %ld102 = load ptr, ptr %a9
  %ld103 = load i64, ptr %a85
  %ld104 = load i64, ptr %a86
  %bin105 = add i64 %ld103, %ld104
  %call106 = call i64 @axm_vec_at(ptr %ld102, i64 %bin105)
  %cast107 = trunc i64 %call106 to i32
  %cast108 = bitcast i32 %cast107 to float
  store float %cast108, ptr %a109
  %ld110 = load i64, ptr %a86
  %bin111 = add i64 %ld110, 1
  %ld112 = load float, ptr %a109
  %ld113 = load float, ptr %a92
  %cmp114 = fcmp ogt float %ld112, %ld113
  br i1 %cmp114, label %then116, label %else117
ifend100:
  %ld122 = load float, ptr %a97
  store float %ld122, ptr %a123
  br label %loop_exit124
then116:
  %ld119 = load float, ptr %a109
  store float %ld119, ptr %a115
  br label %ifend118
else117:
  %ld120 = load float, ptr %a92
  store float %ld120, ptr %a115
  br label %ifend118
ifend118:
  %ld121 = load float, ptr %a115
  store i64 %bin111, ptr %a86
  store float %ld121, ptr %a92
  br label %loop_header93
loop_exit124:
  %ld125 = load float, ptr %a123
  store float %ld125, ptr %a126
  store i64 0, ptr %a127
  store float 0.0, ptr %a128
  br label %loop_header129
loop_header129:
  %ld130 = load i64, ptr %a127
  %ld131 = load i64, ptr %a30
  %cmp132 = icmp eq i64 %ld130, %ld131
  br i1 %cmp132, label %then134, label %else135
then134:
  %ld137 = load float, ptr %a128
  store float %ld137, ptr %a133
  br label %ifend136
else135:
  %ld138 = load ptr, ptr %a9
  %ld139 = load i64, ptr %a85
  %ld140 = load i64, ptr %a127
  %bin141 = add i64 %ld139, %ld140
  %call142 = call i64 @axm_vec_at(ptr %ld138, i64 %bin141)
  %cast143 = trunc i64 %call142 to i32
  %cast144 = bitcast i32 %cast143 to float
  %ld145 = load float, ptr %a126
  %bin146 = fsub float %cast144, %ld145
  %cast147 = fpext float %bin146 to double
  %call148 = call double @axm_exp_f64(double %cast147)
  %cast149 = fptrunc double %call148 to float
  store float %cast149, ptr %a150
  %ld151 = load ptr, ptr %a68
  %ld152 = load i64, ptr %a85
  %ld153 = load i64, ptr %a127
  %bin154 = add i64 %ld152, %ld153
  %ld155 = load float, ptr %a150
  %cast156 = bitcast float %ld155 to i32
  %cast157 = zext i32 %cast156 to i64
  call void @axm_vec_set(ptr %ld151, i64 %bin154, i64 %cast157)
  %ld158 = load i64, ptr %a127
  %bin159 = add i64 %ld158, 1
  %ld160 = load float, ptr %a128
  %ld161 = load float, ptr %a150
  %bin162 = fadd float %ld160, %ld161
  store i64 %bin159, ptr %a127
  store float %bin162, ptr %a128
  br label %loop_header129
ifend136:
  %ld163 = load float, ptr %a133
  store float %ld163, ptr %a164
  br label %loop_exit165
loop_exit165:
  %ld166 = load float, ptr %a164
  store float %ld166, ptr %a167
  %ld168 = load i64, ptr %a30
  %call169 = call ptr @axm_range(i64 0, i64 %ld168, i64 1)
  store ptr %call169, ptr %a170
  %call171 = call i64 @axm_vec_len(ptr %call169)
  store i64 0, ptr %a172
  br label %iter_hdr173
iter_hdr173:
  %ld176 = load i64, ptr %a172
  %cmp177 = icmp slt i64 %ld176, %call171
  br i1 %cmp177, label %iter_body174, label %iter_exit175
iter_body174:
  %ld178 = load ptr, ptr %a170
  %call179 = call i64 @axm_vec_at(ptr %ld178, i64 %ld176)
  store i64 %call179, ptr %a180
  %ld181 = load ptr, ptr %a68
  %ld182 = load i64, ptr %a85
  %ld183 = load i64, ptr %a180
  %bin184 = add i64 %ld182, %ld183
  %ld185 = load ptr, ptr %a68
  %ld186 = load i64, ptr %a85
  %ld187 = load i64, ptr %a180
  %bin188 = add i64 %ld186, %ld187
  %call189 = call i64 @axm_vec_at(ptr %ld185, i64 %bin188)
  %cast190 = trunc i64 %call189 to i32
  %cast191 = bitcast i32 %cast190 to float
  %ld192 = load float, ptr %a167
  %bin193 = fdiv float %cast191, %ld192
  %cast194 = bitcast float %bin193 to i32
  %cast195 = zext i32 %cast194 to i64
  call void @axm_vec_set(ptr %ld181, i64 %bin184, i64 %cast195)
  %ld196 = load i64, ptr %a172
  %bin197 = add i64 %ld196, 1
  store i64 %bin197, ptr %a172
  br label %iter_hdr173
iter_exit175:
  %ld198 = load i64, ptr %a73
  %bin199 = add i64 %ld198, 1
  store i64 %bin199, ptr %a73
  br label %iter_hdr74
}


define internal ptr @axm_fn_tensor_f32_add(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 0)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_sub(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 1)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_mul(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 2)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_div(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 3)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_maximum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 4)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_minimum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 5)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_pow(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 6)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_neg(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 0)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_abs(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 1)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_sqrt(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 2)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_exp(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 3)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_log(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 4)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_sin(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 5)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_cos(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 6)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_square(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 7)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_reciprocal(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 8)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_relu(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 9)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_sigmoid(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 10)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_tanh(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 11)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f32_sum_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_axis_sum(ptr %ld3, i64 %ld4, i1 false)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_mean_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_axis_sum(ptr %ld3, i64 %ld4, i1 true)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_max_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_axis_extreme(ptr %ld3, i64 %ld4, i1 true)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f32_min_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f32_axis_extreme(ptr %ld3, i64 %ld4, i1 false)
  ret ptr %call5
}


define internal i1 @axm_fn_tensor_f32_all_equal(ptr %p0, ptr %p1) {
entry:
  %a73 = alloca i1
  %a65 = alloca i1
  %a42 = alloca i1
  %a37 = alloca i64
  %a33 = alloca i1
  %a27 = alloca i64
  %a22 = alloca ptr
  %a18 = alloca ptr
  %a11 = alloca i1
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 0)
  %cast8 = inttoptr i64 %call7 to ptr
  %call9 = call i1 @axm_fn_tensor_shape_equal(ptr %cast5, ptr %cast8)
  %bin10 = xor i1 %call9, true
  br i1 %bin10, label %then12, label %else13
then12:
  store i1 false, ptr %a11
  br label %ifend14
else13:
  %ld15 = load ptr, ptr %a1
  %call16 = call i64 @axm_tuple_get(ptr %ld15, i64 1)
  %cast17 = inttoptr i64 %call16 to ptr
  store ptr %cast17, ptr %a18
  %ld19 = load ptr, ptr %a2
  %call20 = call i64 @axm_tuple_get(ptr %ld19, i64 1)
  %cast21 = inttoptr i64 %call20 to ptr
  store ptr %cast21, ptr %a22
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 1)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call i64 @axm_vec_len(ptr %cast25)
  store i64 %call26, ptr %a27
  %ld28 = load i64, ptr %a27
  %ld29 = load ptr, ptr %a22
  %call30 = call i64 @axm_vec_len(ptr %ld29)
  %cmp31 = icmp eq i64 %ld28, %call30
  %bin32 = xor i1 %cmp31, true
  br i1 %bin32, label %then34, label %else35
ifend14:
  %ld77 = load i1, ptr %a11
  ret i1 %ld77
then34:
  store i1 false, ptr %a33
  br label %ifend36
else35:
  store i64 0, ptr %a37
  br label %loop_header38
ifend36:
  %ld76 = load i1, ptr %a33
  store i1 %ld76, ptr %a11
  br label %ifend14
loop_header38:
  %ld39 = load i64, ptr %a37
  %ld40 = load i64, ptr %a27
  %cmp41 = icmp eq i64 %ld39, %ld40
  br i1 %cmp41, label %then43, label %else44
then43:
  store i1 true, ptr %a42
  br label %ifend45
else44:
  %ld46 = load ptr, ptr %a18
  %ld47 = load i64, ptr %a37
  %call48 = call i64 @axm_vec_at(ptr %ld46, i64 %ld47)
  %cast49 = trunc i64 %call48 to i32
  %cast50 = bitcast i32 %cast49 to float
  %ld51 = load ptr, ptr %a22
  %ld52 = load i64, ptr %a37
  %call53 = call i64 @axm_vec_at(ptr %ld51, i64 %ld52)
  %cast54 = trunc i64 %call53 to i32
  %cast55 = bitcast i32 %cast54 to float
  %cast56 = bitcast float %cast50 to i32
  %cast57 = zext i32 %cast56 to i64
  %cast58 = bitcast float %cast55 to i32
  %cast59 = zext i32 %cast58 to i64
  %cast60 = trunc i64 %cast57 to i32
  %cast61 = bitcast i32 %cast60 to float
  %cast62 = trunc i64 %cast59 to i32
  %cast63 = bitcast i32 %cast62 to float
  %cmp64 = fcmp oeq float %cast61, %cast63
  br i1 %cmp64, label %then66, label %else67
ifend45:
  %ld72 = load i1, ptr %a42
  store i1 %ld72, ptr %a73
  br label %loop_exit74
then66:
  %ld69 = load i64, ptr %a37
  %bin70 = add i64 %ld69, 1
  store i64 %bin70, ptr %a37
  br label %loop_header38
else67:
  store i1 false, ptr %a65
  br label %ifend68
ifend68:
  %ld71 = load i1, ptr %a65
  store i1 %ld71, ptr %a42
  br label %ifend45
loop_exit74:
  %ld75 = load i1, ptr %a73
  store i1 %ld75, ptr %a33
  br label %ifend36
}


define internal i1 @axm_fn_tensor_f32_all_close(ptr %p0, ptr %p1, float %p2, float %p3) {
entry:
  %a83 = alloca i1
  %a75 = alloca i1
  %a59 = alloca float
  %a53 = alloca float
  %a44 = alloca i1
  %a39 = alloca i64
  %a35 = alloca i1
  %a29 = alloca i64
  %a24 = alloca ptr
  %a20 = alloca ptr
  %a13 = alloca i1
  %a4 = alloca float
  %a3 = alloca float
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store float %p2, ptr %a3
  store float %p3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %call6 = call i64 @axm_tuple_get(ptr %ld5, i64 0)
  %cast7 = inttoptr i64 %call6 to ptr
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  %call11 = call i1 @axm_fn_tensor_shape_equal(ptr %cast7, ptr %cast10)
  %bin12 = xor i1 %call11, true
  br i1 %bin12, label %then14, label %else15
then14:
  store i1 false, ptr %a13
  br label %ifend16
else15:
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_tuple_get(ptr %ld17, i64 1)
  %cast19 = inttoptr i64 %call18 to ptr
  store ptr %cast19, ptr %a20
  %ld21 = load ptr, ptr %a2
  %call22 = call i64 @axm_tuple_get(ptr %ld21, i64 1)
  %cast23 = inttoptr i64 %call22 to ptr
  store ptr %cast23, ptr %a24
  %ld25 = load ptr, ptr %a1
  %call26 = call i64 @axm_tuple_get(ptr %ld25, i64 1)
  %cast27 = inttoptr i64 %call26 to ptr
  %call28 = call i64 @axm_vec_len(ptr %cast27)
  store i64 %call28, ptr %a29
  %ld30 = load i64, ptr %a29
  %ld31 = load ptr, ptr %a24
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %cmp33 = icmp eq i64 %ld30, %call32
  %bin34 = xor i1 %cmp33, true
  br i1 %bin34, label %then36, label %else37
ifend16:
  %ld87 = load i1, ptr %a13
  ret i1 %ld87
then36:
  store i1 false, ptr %a35
  br label %ifend38
else37:
  store i64 0, ptr %a39
  br label %loop_header40
ifend38:
  %ld86 = load i1, ptr %a35
  store i1 %ld86, ptr %a13
  br label %ifend16
loop_header40:
  %ld41 = load i64, ptr %a39
  %ld42 = load i64, ptr %a29
  %cmp43 = icmp eq i64 %ld41, %ld42
  br i1 %cmp43, label %then45, label %else46
then45:
  store i1 true, ptr %a44
  br label %ifend47
else46:
  %ld48 = load ptr, ptr %a20
  %ld49 = load i64, ptr %a39
  %call50 = call i64 @axm_vec_at(ptr %ld48, i64 %ld49)
  %cast51 = trunc i64 %call50 to i32
  %cast52 = bitcast i32 %cast51 to float
  store float %cast52, ptr %a53
  %ld54 = load ptr, ptr %a24
  %ld55 = load i64, ptr %a39
  %call56 = call i64 @axm_vec_at(ptr %ld54, i64 %ld55)
  %cast57 = trunc i64 %call56 to i32
  %cast58 = bitcast i32 %cast57 to float
  store float %cast58, ptr %a59
  %ld60 = load float, ptr %a53
  %ld61 = load float, ptr %a59
  %bin62 = fsub float %ld60, %ld61
  %cmp63 = fcmp olt float %bin62, 0.0
  %bin64 = fsub float 0.0, %bin62
  %sel65 = select i1 %cmp63, float %bin64, float %bin62
  %ld66 = load float, ptr %a4
  %ld67 = load float, ptr %a3
  %ld68 = load float, ptr %a59
  %cmp69 = fcmp olt float %ld68, 0.0
  %bin70 = fsub float 0.0, %ld68
  %sel71 = select i1 %cmp69, float %bin70, float %ld68
  %bin72 = fmul float %ld67, %sel71
  %bin73 = fadd float %ld66, %bin72
  %cmp74 = fcmp ole float %sel65, %bin73
  br i1 %cmp74, label %then76, label %else77
ifend47:
  %ld82 = load i1, ptr %a44
  store i1 %ld82, ptr %a83
  br label %loop_exit84
then76:
  %ld79 = load i64, ptr %a39
  %bin80 = add i64 %ld79, 1
  store i64 %bin80, ptr %a39
  br label %loop_header40
else77:
  store i1 false, ptr %a75
  br label %ifend78
ifend78:
  %ld81 = load i1, ptr %a75
  store i1 %ld81, ptr %a44
  br label %ifend47
loop_exit84:
  %ld85 = load i1, ptr %a83
  store i1 %ld85, ptr %a35
  br label %ifend38
}


define internal ptr @axm_fn_tensor_f32_to_f64(ptr %p0) {
entry:
  %a41 = alloca ptr
  %a33 = alloca float
  %a16 = alloca ptr
  %a11 = alloca i64
  %a10 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %call9 = call ptr @axm_vec_new(i64 0)
  store ptr %call9, ptr %a10
  store i64 0, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a11
  %ld14 = load i64, ptr %a8
  %cmp15 = icmp eq i64 %ld13, %ld14
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a1
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast22 = inttoptr i64 %call21 to ptr
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %cast22)
  %ld24 = load ptr, ptr %a10
  %call25 = call ptr @axm_tuple_new(i64 2)
  %cast26 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call25, i64 0, i64 %cast26)
  %cast27 = ptrtoint ptr %ld24 to i64
  call void @axm_tuple_set(ptr %call25, i64 1, i64 %cast27)
  store ptr %call25, ptr %a16
  br label %ifend19
else18:
  %ld28 = load ptr, ptr %a5
  %ld29 = load i64, ptr %a11
  %call30 = call i64 @axm_vec_at(ptr %ld28, i64 %ld29)
  %cast31 = trunc i64 %call30 to i32
  %cast32 = bitcast i32 %cast31 to float
  store float %cast32, ptr %a33
  %ld34 = load ptr, ptr %a10
  %ld35 = load float, ptr %a33
  %cast36 = fpext float %ld35 to double
  %cast37 = bitcast double %cast36 to i64
  call void @axm_vec_push(ptr %ld34, i64 %cast37)
  %ld38 = load i64, ptr %a11
  %bin39 = add i64 %ld38, 1
  store i64 %bin39, ptr %a11
  br label %loop_header12
ifend19:
  %ld40 = load ptr, ptr %a16
  store ptr %ld40, ptr %a41
  br label %loop_exit42
loop_exit42:
  %ld43 = load ptr, ptr %a41
  ret ptr %ld43
}


define internal i64 @axm_fn_tensor_f16_round_even(double %p0) {
entry:
  %a36 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a11 = alloca double
  %a7 = alloca i64
  %a4 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  %ld2 = load double, ptr %a1
  %call3 = call double @axm_floor_f64(double %ld2)
  store double %call3, ptr %a4
  %ld5 = load double, ptr %a4
  %call6 = call i64 @axm_f64_to_i64(double %ld5)
  store i64 %call6, ptr %a7
  %ld8 = load double, ptr %a1
  %ld9 = load double, ptr %a4
  %bin10 = fsub double %ld8, %ld9
  store double %bin10, ptr %a11
  %ld12 = load double, ptr %a11
  %cmp13 = fcmp ogt double %ld12, 0.5
  br i1 %cmp13, label %then15, label %else16
then15:
  %ld18 = load i64, ptr %a7
  %bin19 = add i64 %ld18, 1
  store i64 %bin19, ptr %a14
  br label %ifend17
else16:
  %ld20 = load double, ptr %a11
  %cmp21 = fcmp olt double %ld20, 0.5
  br i1 %cmp21, label %then23, label %else24
ifend17:
  %ld45 = load i64, ptr %a14
  ret i64 %ld45
then23:
  %ld26 = load i64, ptr %a7
  store i64 %ld26, ptr %a22
  br label %ifend25
else24:
  %ld27 = load i64, ptr %a7
  %bin28 = srem i64 %ld27, 2
  %cmp29 = icmp slt i64 2, 0
  %bin30 = sub i64 0, 2
  %sel31 = select i1 %cmp29, i64 %bin30, i64 2
  %cmp32 = icmp slt i64 %bin28, 0
  %bin33 = add i64 %bin28, %sel31
  %sel34 = select i1 %cmp32, i64 %bin33, i64 %bin28
  %cmp35 = icmp eq i64 %sel34, 0
  br i1 %cmp35, label %then37, label %else38
ifend25:
  %ld44 = load i64, ptr %a22
  store i64 %ld44, ptr %a14
  br label %ifend17
then37:
  %ld40 = load i64, ptr %a7
  store i64 %ld40, ptr %a36
  br label %ifend39
else38:
  %ld41 = load i64, ptr %a7
  %bin42 = add i64 %ld41, 1
  store i64 %bin42, ptr %a36
  br label %ifend39
ifend39:
  %ld43 = load i64, ptr %a36
  store i64 %ld43, ptr %a22
  br label %ifend25
}


define internal ptr @axm_fn_tensor_f16_normalize(double %p0) {
entry:
  %a32 = alloca ptr
  %a18 = alloca ptr
  %a8 = alloca ptr
  %a4 = alloca i64
  %a3 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  %ld2 = load double, ptr %a1
  store double %ld2, ptr %a3
  store i64 0, ptr %a4
  br label %loop_header5
loop_header5:
  %ld6 = load double, ptr %a3
  %cmp7 = fcmp oge double %ld6, 2.0
  br i1 %cmp7, label %then9, label %else10
then9:
  %ld12 = load double, ptr %a3
  %bin13 = fdiv double %ld12, 2.0
  %ld14 = load i64, ptr %a4
  %bin15 = add i64 %ld14, 1
  store double %bin13, ptr %a3
  store i64 %bin15, ptr %a4
  br label %loop_header5
else10:
  %ld16 = load double, ptr %a3
  %cmp17 = fcmp olt double %ld16, 1.0
  br i1 %cmp17, label %then19, label %else20
ifend11:
  %ld31 = load ptr, ptr %a8
  store ptr %ld31, ptr %a32
  br label %loop_exit33
then19:
  %ld22 = load double, ptr %a3
  %bin23 = fmul double %ld22, 2.0
  %ld24 = load i64, ptr %a4
  %bin25 = sub i64 %ld24, 1
  store double %bin23, ptr %a3
  store i64 %bin25, ptr %a4
  br label %loop_header5
else20:
  %ld26 = load double, ptr %a3
  %ld27 = load i64, ptr %a4
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = bitcast double %ld26 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %ld27)
  store ptr %call28, ptr %a18
  br label %ifend21
ifend21:
  %ld30 = load ptr, ptr %a18
  store ptr %ld30, ptr %a8
  br label %ifend11
loop_exit33:
  %ld34 = load ptr, ptr %a32
  ret ptr %ld34
}


define internal double @axm_fn_tensor_f16_pow2(i64 %p0) {
entry:
  %a45 = alloca double
  %a35 = alloca double
  %a29 = alloca double
  %a28 = alloca i64
  %a25 = alloca double
  %a15 = alloca double
  %a10 = alloca double
  %a9 = alloca i64
  %a5 = alloca double
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i32 @axm_cmp_i64(i64 %ld2, i64 0)
  %cmp4 = icmp ne i32 %call3, 0
  br i1 %cmp4, label %then6, label %else7
then6:
  store i64 0, ptr %a9
  store double 1.0, ptr %a10
  br label %loop_header11
else7:
  store i64 0, ptr %a28
  store double 1.0, ptr %a29
  br label %loop_header30
ifend8:
  %ld48 = load double, ptr %a5
  ret double %ld48
loop_header11:
  %ld12 = load i64, ptr %a9
  %ld13 = load i64, ptr %a1
  %cmp14 = icmp eq i64 %ld12, %ld13
  br i1 %cmp14, label %then16, label %else17
then16:
  %ld19 = load double, ptr %a10
  store double %ld19, ptr %a15
  br label %ifend18
else17:
  %ld20 = load i64, ptr %a9
  %bin21 = add i64 %ld20, 1
  %ld22 = load double, ptr %a10
  %bin23 = fmul double %ld22, 2.0
  store i64 %bin21, ptr %a9
  store double %bin23, ptr %a10
  br label %loop_header11
ifend18:
  %ld24 = load double, ptr %a15
  store double %ld24, ptr %a25
  br label %loop_exit26
loop_exit26:
  %ld27 = load double, ptr %a25
  store double %ld27, ptr %a5
  br label %ifend8
loop_header30:
  %ld31 = load i64, ptr %a28
  %ld32 = load i64, ptr %a1
  %bin33 = sub i64 0, %ld32
  %cmp34 = icmp eq i64 %ld31, %bin33
  br i1 %cmp34, label %then36, label %else37
then36:
  %ld39 = load double, ptr %a29
  store double %ld39, ptr %a35
  br label %ifend38
else37:
  %ld40 = load i64, ptr %a28
  %bin41 = add i64 %ld40, 1
  %ld42 = load double, ptr %a29
  %bin43 = fmul double %ld42, 0.5
  store i64 %bin41, ptr %a28
  store double %bin43, ptr %a29
  br label %loop_header30
ifend38:
  %ld44 = load double, ptr %a35
  store double %ld44, ptr %a45
  br label %loop_exit46
loop_exit46:
  %ld47 = load double, ptr %a45
  store double %ld47, ptr %a5
  br label %ifend8
}


define internal double @axm_fn_f16_decode(i16 %p0) {
entry:
  %a100 = alloca double
  %a98 = alloca double
  %a80 = alloca double
  %a67 = alloca double
  %a59 = alloca double
  %a58 = alloca i64
  %a44 = alloca i64
  %a33 = alloca double
  %a32 = alloca i64
  %a24 = alloca i64
  %a20 = alloca i1
  %a16 = alloca i64
  %a8 = alloca i64
  %a4 = alloca i64
  %a1 = alloca i16
  store i16 %p0, ptr %a1
  %ld2 = load i16, ptr %a1
  %cast3 = sext i16 %ld2 to i64
  store i64 %cast3, ptr %a4
  %ld5 = load i64, ptr %a4
  %call6 = call i32 @axm_cmp_i64(i64 %ld5, i64 0)
  %cmp7 = icmp eq i32 %call6, 0
  br i1 %cmp7, label %then9, label %else10
then9:
  %ld12 = load i64, ptr %a4
  %bin13 = add i64 %ld12, 65536
  store i64 %bin13, ptr %a8
  br label %ifend11
else10:
  %ld14 = load i64, ptr %a4
  store i64 %ld14, ptr %a8
  br label %ifend11
ifend11:
  %ld15 = load i64, ptr %a8
  store i64 %ld15, ptr %a16
  %ld17 = load i64, ptr %a16
  %call18 = call i32 @axm_cmp_i64(i64 %ld17, i64 32768)
  %cmp19 = icmp ne i32 %call18, 0
  store i1 %cmp19, ptr %a20
  %ld21 = load i64, ptr %a16
  %call22 = call i32 @axm_cmp_i64(i64 %ld21, i64 32768)
  %cmp23 = icmp ne i32 %call22, 0
  br i1 %cmp23, label %then25, label %else26
then25:
  %ld28 = load i64, ptr %a16
  %bin29 = sub i64 %ld28, 32768
  store i64 %bin29, ptr %a24
  br label %ifend27
else26:
  %ld30 = load i64, ptr %a16
  store i64 %ld30, ptr %a24
  br label %ifend27
ifend27:
  %ld31 = load i64, ptr %a24
  store i64 %ld31, ptr %a32
  store double 0.0, ptr %a33
  %ld34 = load i64, ptr %a32
  %bin35 = srem i64 %ld34, 1024
  %cmp36 = icmp slt i64 1024, 0
  %bin37 = sub i64 0, 1024
  %sel38 = select i1 %cmp36, i64 %bin37, i64 1024
  %cmp39 = icmp slt i64 %bin35, 0
  %bin40 = add i64 %bin35, %sel38
  %sel41 = select i1 %cmp39, i64 %bin40, i64 %bin35
  %bin42 = sub i64 %ld34, %sel41
  %bin43 = sdiv i64 %bin42, 1024
  store i64 %bin43, ptr %a44
  %ld45 = load i64, ptr %a32
  %ld46 = load i64, ptr %a32
  %bin47 = srem i64 %ld46, 1024
  %cmp48 = icmp slt i64 1024, 0
  %bin49 = sub i64 0, 1024
  %sel50 = select i1 %cmp48, i64 %bin49, i64 1024
  %cmp51 = icmp slt i64 %bin47, 0
  %bin52 = add i64 %bin47, %sel50
  %sel53 = select i1 %cmp51, i64 %bin52, i64 %bin47
  %bin54 = sub i64 %ld46, %sel53
  %bin55 = sdiv i64 %bin54, 1024
  %bin56 = mul i64 %bin55, 1024
  %bin57 = sub i64 %ld45, %bin56
  store i64 %bin57, ptr %a58
  %ld61 = load i64, ptr %a44
  %cmp62 = icmp eq i64 %ld61, 31
  br i1 %cmp62, label %cond_then63, label %cond_next64
cond_end60:
  %ld97 = load double, ptr %a59
  store double %ld97, ptr %a98
  %ld99 = load i1, ptr %a20
  br i1 %ld99, label %then101, label %else102
cond_then63:
  %ld65 = load i64, ptr %a58
  %cmp66 = icmp eq i64 %ld65, 0
  br i1 %cmp66, label %then68, label %else69
cond_next64:
  %ld74 = load i64, ptr %a44
  %cmp75 = icmp eq i64 %ld74, 0
  br i1 %cmp75, label %cond_then76, label %cond_next77
then68:
  %bin71 = fdiv double 1.0, 0.0
  store double %bin71, ptr %a67
  br label %ifend70
else69:
  %bin72 = fdiv double 0.0, 0.0
  store double %bin72, ptr %a67
  br label %ifend70
ifend70:
  %ld73 = load double, ptr %a67
  store double %ld73, ptr %a59
  br label %cond_end60
cond_then76:
  %ld78 = load i64, ptr %a58
  %cmp79 = icmp eq i64 %ld78, 0
  br i1 %cmp79, label %then81, label %else82
cond_next77:
  %ld89 = load i64, ptr %a58
  %cast90 = sitofp i64 %ld89 to double
  %bin91 = fdiv double %cast90, 1024.0
  %bin92 = fadd double 1.0, %bin91
  %ld93 = load i64, ptr %a44
  %bin94 = sub i64 %ld93, 15
  %call95 = call double @axm_fn_tensor_f16_pow2(i64 %bin94)
  %bin96 = fmul double %bin92, %call95
  store double %bin96, ptr %a59
  br label %cond_end60
then81:
  store double 0.0, ptr %a80
  br label %ifend83
else82:
  %ld84 = load i64, ptr %a58
  %cast85 = sitofp i64 %ld84 to double
  %call86 = call double @axm_fn_tensor_f16_pow2(i64 -24)
  %bin87 = fmul double %cast85, %call86
  store double %bin87, ptr %a80
  br label %ifend83
ifend83:
  %ld88 = load double, ptr %a80
  store double %ld88, ptr %a59
  br label %cond_end60
then101:
  %ld104 = load double, ptr %a98
  %bin105 = fmul double -1.0, %ld104
  store double %bin105, ptr %a100
  br label %ifend103
else102:
  %ld106 = load double, ptr %a98
  store double %ld106, ptr %a100
  br label %ifend103
ifend103:
  %ld107 = load double, ptr %a100
  ret double %ld107
}


define internal i16 @axm_fn_f16_encode(double %p0) {
entry:
  %a94 = alloca i64
  %a89 = alloca i64
  %a86 = alloca double
  %a82 = alloca ptr
  %a67 = alloca i16
  %a48 = alloca i16
  %a47 = alloca i64
  %a42 = alloca i64
  %a40 = alloca double
  %a35 = alloca i1
  %a20 = alloca i1
  %a14 = alloca i1
  %a10 = alloca i16
  %a1 = alloca double
  store double %p0, ptr %a1
  %ld2 = load double, ptr %a1
  %ld3 = load double, ptr %a1
  %cast4 = bitcast double %ld2 to i64
  %cast5 = bitcast double %ld3 to i64
  %cast6 = bitcast i64 %cast4 to double
  %cast7 = bitcast i64 %cast5 to double
  %cmp8 = fcmp oeq double %cast6, %cast7
  %bin9 = xor i1 %cmp8, true
  br i1 %bin9, label %then11, label %else12
then11:
  store i16 32256, ptr %a10
  br label %ifend13
else12:
  %ld16 = load double, ptr %a1
  %cmp17 = fcmp olt double %ld16, 0.0
  br i1 %cmp17, label %logic_short19, label %logic_next18
ifend13:
  %ld104 = load i16, ptr %a10
  ret i16 %ld104
logic_end15:
  %ld34 = load i1, ptr %a14
  store i1 %ld34, ptr %a35
  %ld36 = load double, ptr %a1
  %cmp37 = fcmp olt double %ld36, 0.0
  %bin38 = fsub double 0.0, %ld36
  %sel39 = select i1 %cmp37, double %bin38, double %ld36
  store double %sel39, ptr %a40
  %ld41 = load i1, ptr %a35
  br i1 %ld41, label %then43, label %else44
logic_next18:
  %ld22 = load double, ptr %a1
  %cast23 = bitcast double %ld22 to i64
  %cast24 = bitcast double 0.0 to i64
  %cast25 = bitcast i64 %cast23 to double
  %cast26 = bitcast i64 %cast24 to double
  %cmp27 = fcmp oeq double %cast25, %cast26
  br i1 %cmp27, label %logic_next28, label %logic_short29
logic_short19:
  store i1 true, ptr %a14
  br label %logic_end15
logic_end21:
  %ld33 = load i1, ptr %a20
  store i1 %ld33, ptr %a14
  br label %logic_end15
logic_next28:
  %ld30 = load double, ptr %a1
  %bin31 = fdiv double 1.0, %ld30
  %cmp32 = fcmp olt double %bin31, 0.0
  store i1 %cmp32, ptr %a20
  br label %logic_end21
logic_short29:
  store i1 false, ptr %a20
  br label %logic_end21
then43:
  store i64 32768, ptr %a42
  br label %ifend45
else44:
  store i64 0, ptr %a42
  br label %ifend45
ifend45:
  %ld46 = load i64, ptr %a42
  store i64 %ld46, ptr %a47
  %ld50 = load double, ptr %a40
  %cmp51 = fcmp oge double %ld50, 65520.0
  br i1 %cmp51, label %cond_then52, label %cond_next53
cond_end49:
  %ld103 = load i16, ptr %a48
  store i16 %ld103, ptr %a10
  br label %ifend13
cond_then52:
  %ld54 = load i64, ptr %a47
  %bin55 = add i64 %ld54, 31744
  %cast56 = trunc i64 %bin55 to i16
  store i16 %cast56, ptr %a48
  br label %cond_end49
cond_next53:
  %ld57 = load double, ptr %a40
  %cmp58 = fcmp olt double %ld57, 6.103515625E-05
  br i1 %cmp58, label %cond_then59, label %cond_next60
cond_then59:
  %ld61 = load double, ptr %a40
  %cast62 = bitcast double %ld61 to i64
  %cast63 = bitcast double 0.0 to i64
  %cast64 = bitcast i64 %cast62 to double
  %cast65 = bitcast i64 %cast63 to double
  %cmp66 = fcmp oeq double %cast64, %cast65
  br i1 %cmp66, label %then68, label %else69
cond_next60:
  %ld80 = load double, ptr %a40
  %call81 = call ptr @axm_fn_tensor_f16_normalize(double %ld80)
  store ptr %call81, ptr %a82
  %ld83 = load ptr, ptr %a82
  %call84 = call i64 @axm_tuple_get(ptr %ld83, i64 0)
  %cast85 = bitcast i64 %call84 to double
  store double %cast85, ptr %a86
  %ld87 = load ptr, ptr %a82
  %call88 = call i64 @axm_tuple_get(ptr %ld87, i64 1)
  store i64 %call88, ptr %a89
  %ld90 = load double, ptr %a86
  %bin91 = fsub double %ld90, 1.0
  %bin92 = fmul double %bin91, 1024.0
  %call93 = call i64 @axm_fn_tensor_f16_round_even(double %bin92)
  store i64 %call93, ptr %a94
  %ld95 = load i64, ptr %a47
  %ld96 = load i64, ptr %a89
  %bin97 = add i64 %ld96, 15
  %bin98 = mul i64 %bin97, 1024
  %ld99 = load i64, ptr %a94
  %bin100 = add i64 %ld95, %bin98
  %bin101 = add i64 %bin100, %ld99
  %cast102 = trunc i64 %bin101 to i16
  store i16 %cast102, ptr %a48
  br label %cond_end49
then68:
  %ld71 = load i64, ptr %a47
  %cast72 = trunc i64 %ld71 to i16
  store i16 %cast72, ptr %a67
  br label %ifend70
else69:
  %ld73 = load i64, ptr %a47
  %ld74 = load double, ptr %a40
  %bin75 = fmul double %ld74, 16777216.0
  %call76 = call i64 @axm_fn_tensor_f16_round_even(double %bin75)
  %bin77 = add i64 %ld73, %call76
  %cast78 = trunc i64 %bin77 to i16
  store i16 %cast78, ptr %a67
  br label %ifend70
ifend70:
  %ld79 = load i16, ptr %a67
  store i16 %ld79, ptr %a48
  br label %cond_end49
}


define internal i16 @axm_fn_tensor_f16_bin_apply(i64 %p0, i16 %p1, i16 %p2) {
entry:
  %a11 = alloca float
  %a7 = alloca float
  %a3 = alloca i16
  %a2 = alloca i16
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store i16 %p1, ptr %a2
  store i16 %p2, ptr %a3
  %ld4 = load i16, ptr %a2
  %call5 = call double @axm_fn_f16_decode(i16 %ld4)
  %cast6 = fptrunc double %call5 to float
  store float %cast6, ptr %a7
  %ld8 = load i16, ptr %a3
  %call9 = call double @axm_fn_f16_decode(i16 %ld8)
  %cast10 = fptrunc double %call9 to float
  store float %cast10, ptr %a11
  %ld12 = load i64, ptr %a1
  %ld13 = load float, ptr %a7
  %ld14 = load float, ptr %a11
  %call15 = call float @axm_fn_tensor_f32_bin_apply(i64 %ld12, float %ld13, float %ld14)
  %cast16 = fpext float %call15 to double
  %call17 = call i16 @axm_fn_f16_encode(double %cast16)
  ret i16 %call17
}


define internal i16 @axm_fn_tensor_f16_un_apply(i64 %p0, i16 %p1) {
entry:
  %a6 = alloca float
  %a2 = alloca i16
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store i16 %p1, ptr %a2
  %ld3 = load i16, ptr %a2
  %call4 = call double @axm_fn_f16_decode(i16 %ld3)
  %cast5 = fptrunc double %call4 to float
  store float %cast5, ptr %a6
  %ld7 = load i64, ptr %a1
  %ld8 = load float, ptr %a6
  %call9 = call float @axm_fn_tensor_f32_un_apply(i64 %ld7, float %ld8)
  %cast10 = fpext float %call9 to double
  %call11 = call i16 @axm_fn_f16_encode(double %cast10)
  ret i16 %call11
}


define internal ptr @axm_fn_tensor_f16_new(ptr %p0, ptr %p1) {
entry:
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_fn_tensor_shape_size(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %cmp9 = icmp eq i64 %ld6, %call8
  %bin10 = xor i1 %cmp9, true
  br i1 %bin10, label %when_then11, label %when_end12
when_then11:
  %ld13 = load ptr, ptr %a2
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %ld15 = load i64, ptr %a5
  %call16 = call ptr @axm_vec_new(i64 0)
  %call17 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call17, i64 %call14)
  %call18 = call ptr @axm_sb_finish(ptr %call17)
  %cast19 = ptrtoint ptr %call18 to i64
  call void @axm_vec_push(ptr %call16, i64 %cast19)
  %call20 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call20, i64 %ld15)
  %call21 = call ptr @axm_sb_finish(ptr %call20)
  %cast22 = ptrtoint ptr %call21 to i64
  call void @axm_vec_push(ptr %call16, i64 %cast22)
  %call23 = call ptr @axm_fmt(ptr @axm_str_180, ptr %call16)
  call void @axm_trap(ptr %call23)
  unreachable
when_end12:
  %ld24 = load ptr, ptr %a1
  %call25 = call ptr @axm_fn_tensor_shape_copy(ptr %ld24)
  %ld26 = load ptr, ptr %a2
  %ld27 = load ptr, ptr %a2
  %call28 = call i64 @axm_vec_len(ptr %ld27)
  %call29 = call ptr @axm_vec_slice(ptr %ld26, i64 0, i64 %call28)
  %call30 = call ptr @axm_tuple_new(i64 2)
  %cast31 = ptrtoint ptr %call25 to i64
  call void @axm_tuple_set(ptr %call30, i64 0, i64 %cast31)
  %cast32 = ptrtoint ptr %call29 to i64
  call void @axm_tuple_set(ptr %call30, i64 1, i64 %cast32)
  ret ptr %call30
}


define internal ptr @axm_fn_tensor_f16_zeros(ptr %p0) {
entry:
  %a8 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = sext i16 0 to i64
  %call7 = call ptr @axm_vec_fill(i64 %ld5, i64 %cast6)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a1
  %call10 = call ptr @axm_fn_tensor_shape_copy(ptr %ld9)
  %ld11 = load ptr, ptr %a8
  %call12 = call ptr @axm_tuple_new(i64 2)
  %cast13 = ptrtoint ptr %call10 to i64
  call void @axm_tuple_set(ptr %call12, i64 0, i64 %cast13)
  %cast14 = ptrtoint ptr %ld11 to i64
  call void @axm_tuple_set(ptr %call12, i64 1, i64 %cast14)
  ret ptr %call12
}


define internal ptr @axm_fn_tensor_f16_ones(ptr %p0) {
entry:
  %a8 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = sext i16 15360 to i64
  %call7 = call ptr @axm_vec_fill(i64 %ld5, i64 %cast6)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a1
  %call10 = call ptr @axm_fn_tensor_shape_copy(ptr %ld9)
  %ld11 = load ptr, ptr %a8
  %call12 = call ptr @axm_tuple_new(i64 2)
  %cast13 = ptrtoint ptr %call10 to i64
  call void @axm_tuple_set(ptr %call12, i64 0, i64 %cast13)
  %cast14 = ptrtoint ptr %ld11 to i64
  call void @axm_tuple_set(ptr %call12, i64 1, i64 %cast14)
  ret ptr %call12
}


define internal ptr @axm_fn_tensor_f16_full(ptr %p0, i16 %p1) {
entry:
  %a10 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca i16
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i16 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_fn_tensor_shape_size(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %ld7 = load i16, ptr %a2
  %cast8 = sext i16 %ld7 to i64
  %call9 = call ptr @axm_vec_fill(i64 %ld6, i64 %cast8)
  store ptr %call9, ptr %a10
  %ld11 = load ptr, ptr %a1
  %call12 = call ptr @axm_fn_tensor_shape_copy(ptr %ld11)
  %ld13 = load ptr, ptr %a10
  %call14 = call ptr @axm_tuple_new(i64 2)
  %cast15 = ptrtoint ptr %call12 to i64
  call void @axm_tuple_set(ptr %call14, i64 0, i64 %cast15)
  %cast16 = ptrtoint ptr %ld13 to i64
  call void @axm_tuple_set(ptr %call14, i64 1, i64 %cast16)
  ret ptr %call14
}


define internal ptr @axm_fn_tensor_f16_scalar(i16 %p0) {
entry:
  %a5 = alloca ptr
  %a3 = alloca ptr
  %a1 = alloca i16
  store i16 %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  store ptr %call2, ptr %a3
  %call4 = call ptr @axm_vec_new(i64 0)
  store ptr %call4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %ld7 = load i16, ptr %a1
  %cast8 = sext i16 %ld7 to i64
  call void @axm_vec_push(ptr %ld6, i64 %cast8)
  %ld9 = load ptr, ptr %a3
  %ld10 = load ptr, ptr %a5
  %call11 = call ptr @axm_tuple_new(i64 2)
  %cast12 = ptrtoint ptr %ld9 to i64
  call void @axm_tuple_set(ptr %call11, i64 0, i64 %cast12)
  %cast13 = ptrtoint ptr %ld10 to i64
  call void @axm_tuple_set(ptr %call11, i64 1, i64 %cast13)
  ret ptr %call11
}


define internal ptr @axm_fn_tensor_f16_vector(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  call void @axm_vec_push(ptr %call2, i64 %call4)
  %ld5 = load ptr, ptr %a1
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call ptr @axm_vec_slice(ptr %ld5, i64 0, i64 %call7)
  %call9 = call ptr @axm_tuple_new(i64 2)
  %cast10 = ptrtoint ptr %call2 to i64
  call void @axm_tuple_set(ptr %call9, i64 0, i64 %cast10)
  %cast11 = ptrtoint ptr %call8 to i64
  call void @axm_tuple_set(ptr %call9, i64 1, i64 %cast11)
  ret ptr %call9
}


define internal ptr @axm_fn_tensor_f16_eye(i64 %p0) {
entry:
  %a25 = alloca i64
  %a17 = alloca i64
  %a15 = alloca ptr
  %a12 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i32 @axm_cmp_i64(i64 %ld2, i64 0)
  %cmp4 = icmp eq i32 %call3, 0
  br i1 %cmp4, label %when_then5, label %when_end6
when_then5:
  call void @axm_trap(ptr @axm_str_181)
  unreachable
when_end6:
  %ld7 = load i64, ptr %a1
  %ld8 = load i64, ptr %a1
  %bin9 = mul i64 %ld7, %ld8
  %cast10 = sext i16 0 to i64
  %call11 = call ptr @axm_vec_fill(i64 %bin9, i64 %cast10)
  store ptr %call11, ptr %a12
  %ld13 = load i64, ptr %a1
  %call14 = call ptr @axm_range(i64 0, i64 %ld13, i64 1)
  store ptr %call14, ptr %a15
  %call16 = call i64 @axm_vec_len(ptr %call14)
  store i64 0, ptr %a17
  br label %iter_hdr18
iter_hdr18:
  %ld21 = load i64, ptr %a17
  %cmp22 = icmp slt i64 %ld21, %call16
  br i1 %cmp22, label %iter_body19, label %iter_exit20
iter_body19:
  %ld23 = load ptr, ptr %a15
  %call24 = call i64 @axm_vec_at(ptr %ld23, i64 %ld21)
  store i64 %call24, ptr %a25
  %ld26 = load ptr, ptr %a12
  %ld27 = load i64, ptr %a25
  %ld28 = load i64, ptr %a1
  %bin29 = mul i64 %ld27, %ld28
  %ld30 = load i64, ptr %a25
  %bin31 = add i64 %bin29, %ld30
  %cast32 = sext i16 15360 to i64
  call void @axm_vec_set(ptr %ld26, i64 %bin31, i64 %cast32)
  %ld33 = load i64, ptr %a17
  %bin34 = add i64 %ld33, 1
  store i64 %bin34, ptr %a17
  br label %iter_hdr18
iter_exit20:
  %call35 = call ptr @axm_vec_new(i64 0)
  %ld36 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call35, i64 %ld36)
  %ld37 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call35, i64 %ld37)
  %ld38 = load ptr, ptr %a12
  %call39 = call ptr @axm_tuple_new(i64 2)
  %cast40 = ptrtoint ptr %call35 to i64
  call void @axm_tuple_set(ptr %call39, i64 0, i64 %cast40)
  %cast41 = ptrtoint ptr %ld38 to i64
  call void @axm_tuple_set(ptr %call39, i64 1, i64 %cast41)
  ret ptr %call39
}


define internal ptr @axm_fn_tensor_f16_arange(double %p0, double %p1, double %p2) {
entry:
  %a81 = alloca ptr
  %a66 = alloca double
  %a57 = alloca ptr
  %a55 = alloca i1
  %a44 = alloca i1
  %a32 = alloca i1
  %a30 = alloca i1
  %a28 = alloca i64
  %a27 = alloca double
  %a17 = alloca ptr
  %a15 = alloca double
  %a11 = alloca double
  %a7 = alloca double
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  store double %p1, ptr %a2
  store double %p2, ptr %a3
  %ld4 = load double, ptr %a1
  %call5 = call i16 @axm_fn_f16_encode(double %ld4)
  %call6 = call double @axm_fn_f16_decode(i16 %call5)
  store double %call6, ptr %a7
  %ld8 = load double, ptr %a2
  %call9 = call i16 @axm_fn_f16_encode(double %ld8)
  %call10 = call double @axm_fn_f16_decode(i16 %call9)
  store double %call10, ptr %a11
  %ld12 = load double, ptr %a3
  %call13 = call i16 @axm_fn_f16_encode(double %ld12)
  %call14 = call double @axm_fn_f16_decode(i16 %call13)
  store double %call14, ptr %a15
  %call16 = call ptr @axm_vec_new(i64 0)
  store ptr %call16, ptr %a17
  %ld18 = load double, ptr %a15
  %cast19 = bitcast double %ld18 to i64
  %cast20 = bitcast double 0.0 to i64
  %cast21 = bitcast i64 %cast19 to double
  %cast22 = bitcast i64 %cast20 to double
  %cmp23 = fcmp oeq double %cast21, %cast22
  br i1 %cmp23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap(ptr @axm_str_182)
  unreachable
when_end25:
  %ld26 = load double, ptr %a7
  store double %ld26, ptr %a27
  store i64 0, ptr %a28
  br label %loop_header29
loop_header29:
  %ld34 = load double, ptr %a15
  %cmp35 = fcmp ogt double %ld34, 0.0
  br i1 %cmp35, label %logic_next36, label %logic_short37
logic_end31:
  %ld54 = load i1, ptr %a30
  store i1 %ld54, ptr %a55
  %ld56 = load i1, ptr %a55
  br i1 %ld56, label %then58, label %else59
logic_end33:
  %ld41 = load i1, ptr %a32
  br i1 %ld41, label %logic_short43, label %logic_next42
logic_next36:
  %ld38 = load double, ptr %a27
  %ld39 = load double, ptr %a11
  %cmp40 = fcmp olt double %ld38, %ld39
  store i1 %cmp40, ptr %a32
  br label %logic_end33
logic_short37:
  store i1 false, ptr %a32
  br label %logic_end33
logic_next42:
  %ld46 = load double, ptr %a15
  %cmp47 = fcmp olt double %ld46, 0.0
  br i1 %cmp47, label %logic_next48, label %logic_short49
logic_short43:
  store i1 true, ptr %a30
  br label %logic_end31
logic_end45:
  %ld53 = load i1, ptr %a44
  store i1 %ld53, ptr %a30
  br label %logic_end31
logic_next48:
  %ld50 = load double, ptr %a27
  %ld51 = load double, ptr %a11
  %cmp52 = fcmp ogt double %ld50, %ld51
  store i1 %cmp52, ptr %a44
  br label %logic_end45
logic_short49:
  store i1 false, ptr %a44
  br label %logic_end45
then58:
  %ld61 = load double, ptr %a27
  %ld62 = load double, ptr %a15
  %bin63 = fadd double %ld61, %ld62
  %call64 = call i16 @axm_fn_f16_encode(double %bin63)
  %call65 = call double @axm_fn_f16_decode(i16 %call64)
  store double %call65, ptr %a66
  %ld67 = load ptr, ptr %a17
  %ld68 = load double, ptr %a27
  %call69 = call i16 @axm_fn_f16_encode(double %ld68)
  %cast70 = sext i16 %call69 to i64
  call void @axm_vec_push(ptr %ld67, i64 %cast70)
  %ld71 = load double, ptr %a66
  %ld72 = load i64, ptr %a28
  %bin73 = add i64 %ld72, 1
  store double %ld71, ptr %a27
  store i64 %bin73, ptr %a28
  br label %loop_header29
else59:
  %call74 = call ptr @axm_vec_new(i64 0)
  %ld75 = load i64, ptr %a28
  call void @axm_vec_push(ptr %call74, i64 %ld75)
  %ld76 = load ptr, ptr %a17
  %call77 = call ptr @axm_tuple_new(i64 2)
  %cast78 = ptrtoint ptr %call74 to i64
  call void @axm_tuple_set(ptr %call77, i64 0, i64 %cast78)
  %cast79 = ptrtoint ptr %ld76 to i64
  call void @axm_tuple_set(ptr %call77, i64 1, i64 %cast79)
  store ptr %call77, ptr %a57
  br label %ifend60
ifend60:
  %ld80 = load ptr, ptr %a57
  store ptr %ld80, ptr %a81
  br label %loop_exit82
loop_exit82:
  %ld83 = load ptr, ptr %a81
  ret ptr %ld83
}


define internal ptr @axm_fn_tensor_f16_from_rows(ptr %p0) {
entry:
  %a54 = alloca i64
  %a46 = alloca i64
  %a44 = alloca ptr
  %a34 = alloca ptr
  %a29 = alloca i64
  %a21 = alloca i64
  %a19 = alloca ptr
  %a16 = alloca ptr
  %a14 = alloca i64
  %a9 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %cmp4 = icmp eq i64 %call3, 0
  br i1 %cmp4, label %when_then5, label %when_end6
when_then5:
  call void @axm_trap(ptr @axm_str_183)
  unreachable
when_end6:
  %ld7 = load ptr, ptr %a1
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a1
  %call11 = call i64 @axm_vec_at(ptr %ld10, i64 0)
  %cast12 = inttoptr i64 %call11 to ptr
  %call13 = call i64 @axm_vec_len(ptr %cast12)
  store i64 %call13, ptr %a14
  %call15 = call ptr @axm_vec_new(i64 0)
  store ptr %call15, ptr %a16
  %ld17 = load i64, ptr %a9
  %call18 = call ptr @axm_range(i64 0, i64 %ld17, i64 1)
  store ptr %call18, ptr %a19
  %call20 = call i64 @axm_vec_len(ptr %call18)
  store i64 0, ptr %a21
  br label %iter_hdr22
iter_hdr22:
  %ld25 = load i64, ptr %a21
  %cmp26 = icmp slt i64 %ld25, %call20
  br i1 %cmp26, label %iter_body23, label %iter_exit24
iter_body23:
  %ld27 = load ptr, ptr %a19
  %call28 = call i64 @axm_vec_at(ptr %ld27, i64 %ld25)
  store i64 %call28, ptr %a29
  %ld30 = load ptr, ptr %a1
  %ld31 = load i64, ptr %a29
  %call32 = call i64 @axm_vec_at(ptr %ld30, i64 %ld31)
  %cast33 = inttoptr i64 %call32 to ptr
  store ptr %cast33, ptr %a34
  %ld35 = load ptr, ptr %a34
  %call36 = call i64 @axm_vec_len(ptr %ld35)
  %ld37 = load i64, ptr %a14
  %cmp38 = icmp eq i64 %call36, %ld37
  %bin39 = xor i1 %cmp38, true
  br i1 %bin39, label %when_then40, label %when_end41
iter_exit24:
  %call65 = call ptr @axm_vec_new(i64 0)
  %ld66 = load i64, ptr %a9
  call void @axm_vec_push(ptr %call65, i64 %ld66)
  %ld67 = load i64, ptr %a14
  call void @axm_vec_push(ptr %call65, i64 %ld67)
  %ld68 = load ptr, ptr %a16
  %call69 = call ptr @axm_tuple_new(i64 2)
  %cast70 = ptrtoint ptr %call65 to i64
  call void @axm_tuple_set(ptr %call69, i64 0, i64 %cast70)
  %cast71 = ptrtoint ptr %ld68 to i64
  call void @axm_tuple_set(ptr %call69, i64 1, i64 %cast71)
  ret ptr %call69
when_then40:
  call void @axm_trap(ptr @axm_str_184)
  unreachable
when_end41:
  %ld42 = load i64, ptr %a14
  %call43 = call ptr @axm_range(i64 0, i64 %ld42, i64 1)
  store ptr %call43, ptr %a44
  %call45 = call i64 @axm_vec_len(ptr %call43)
  store i64 0, ptr %a46
  br label %iter_hdr47
iter_hdr47:
  %ld50 = load i64, ptr %a46
  %cmp51 = icmp slt i64 %ld50, %call45
  br i1 %cmp51, label %iter_body48, label %iter_exit49
iter_body48:
  %ld52 = load ptr, ptr %a44
  %call53 = call i64 @axm_vec_at(ptr %ld52, i64 %ld50)
  store i64 %call53, ptr %a54
  %ld55 = load ptr, ptr %a16
  %ld56 = load ptr, ptr %a34
  %ld57 = load i64, ptr %a54
  %call58 = call i64 @axm_vec_at(ptr %ld56, i64 %ld57)
  %cast59 = trunc i64 %call58 to i16
  %cast60 = sext i16 %cast59 to i64
  call void @axm_vec_push(ptr %ld55, i64 %cast60)
  %ld61 = load i64, ptr %a46
  %bin62 = add i64 %ld61, 1
  store i64 %bin62, ptr %a46
  br label %iter_hdr47
iter_exit49:
  %ld63 = load i64, ptr %a21
  %bin64 = add i64 %ld63, 1
  store i64 %bin64, ptr %a21
  br label %iter_hdr22
}


define internal ptr @axm_fn_tensor_f16_shape(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call ptr @axm_fn_tensor_shape_copy(ptr %cast4)
  ret ptr %call5
}


define internal i64 @axm_fn_tensor_f16_ndim(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  ret i64 %call5
}


define internal i64 @axm_fn_tensor_f16_size(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  ret i64 %call5
}


define internal ptr @axm_fn_tensor_f16_dtype(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  ret ptr @axm_str_64
}


define internal ptr @axm_fn_tensor_f16_to_vec(ptr %p0) {
entry:
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %ld7 = load ptr, ptr %a5
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %call9 = call ptr @axm_vec_slice(ptr %ld6, i64 0, i64 %call8)
  ret ptr %call9
}


define internal i16 @axm_fn_tensor_f16_item(ptr %p0) {
entry:
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %cmp8 = icmp eq i64 %call7, 1
  %bin9 = xor i1 %cmp8, true
  br i1 %bin9, label %when_then10, label %when_end11
when_then10:
  call void @axm_trap(ptr @axm_str_185)
  unreachable
when_end11:
  %ld12 = load ptr, ptr %a5
  %call13 = call i64 @axm_vec_at(ptr %ld12, i64 0)
  %cast14 = trunc i64 %call13 to i16
  ret i16 %cast14
}


define internal ptr @axm_fn_tensor_f16_to_f64(ptr %p0) {
entry:
  %a40 = alloca ptr
  %a32 = alloca i16
  %a16 = alloca ptr
  %a11 = alloca i64
  %a10 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %call9 = call ptr @axm_vec_new(i64 0)
  store ptr %call9, ptr %a10
  store i64 0, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a11
  %ld14 = load i64, ptr %a8
  %cmp15 = icmp eq i64 %ld13, %ld14
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a1
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast22 = inttoptr i64 %call21 to ptr
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %cast22)
  %ld24 = load ptr, ptr %a10
  %call25 = call ptr @axm_tuple_new(i64 2)
  %cast26 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call25, i64 0, i64 %cast26)
  %cast27 = ptrtoint ptr %ld24 to i64
  call void @axm_tuple_set(ptr %call25, i64 1, i64 %cast27)
  store ptr %call25, ptr %a16
  br label %ifend19
else18:
  %ld28 = load ptr, ptr %a5
  %ld29 = load i64, ptr %a11
  %call30 = call i64 @axm_vec_at(ptr %ld28, i64 %ld29)
  %cast31 = trunc i64 %call30 to i16
  store i16 %cast31, ptr %a32
  %ld33 = load ptr, ptr %a10
  %ld34 = load i16, ptr %a32
  %call35 = call double @axm_fn_f16_decode(i16 %ld34)
  %cast36 = bitcast double %call35 to i64
  call void @axm_vec_push(ptr %ld33, i64 %cast36)
  %ld37 = load i64, ptr %a11
  %bin38 = add i64 %ld37, 1
  store i64 %bin38, ptr %a11
  br label %loop_header12
ifend19:
  %ld39 = load ptr, ptr %a16
  store ptr %ld39, ptr %a40
  br label %loop_exit41
loop_exit41:
  %ld42 = load ptr, ptr %a40
  ret ptr %ld42
}


define internal ptr @axm_fn_tensor_f64_to_f16(ptr %p0) {
entry:
  %a40 = alloca ptr
  %a32 = alloca double
  %a16 = alloca ptr
  %a11 = alloca i64
  %a10 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %call9 = call ptr @axm_vec_new(i64 0)
  store ptr %call9, ptr %a10
  store i64 0, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a11
  %ld14 = load i64, ptr %a8
  %cmp15 = icmp eq i64 %ld13, %ld14
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a1
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast22 = inttoptr i64 %call21 to ptr
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %cast22)
  %ld24 = load ptr, ptr %a10
  %call25 = call ptr @axm_tuple_new(i64 2)
  %cast26 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call25, i64 0, i64 %cast26)
  %cast27 = ptrtoint ptr %ld24 to i64
  call void @axm_tuple_set(ptr %call25, i64 1, i64 %cast27)
  store ptr %call25, ptr %a16
  br label %ifend19
else18:
  %ld28 = load ptr, ptr %a5
  %ld29 = load i64, ptr %a11
  %call30 = call i64 @axm_vec_at(ptr %ld28, i64 %ld29)
  %cast31 = bitcast i64 %call30 to double
  store double %cast31, ptr %a32
  %ld33 = load ptr, ptr %a10
  %ld34 = load double, ptr %a32
  %call35 = call i16 @axm_fn_f16_encode(double %ld34)
  %cast36 = sext i16 %call35 to i64
  call void @axm_vec_push(ptr %ld33, i64 %cast36)
  %ld37 = load i64, ptr %a11
  %bin38 = add i64 %ld37, 1
  store i64 %bin38, ptr %a11
  br label %loop_header12
ifend19:
  %ld39 = load ptr, ptr %a16
  store ptr %ld39, ptr %a40
  br label %loop_exit41
loop_exit41:
  %ld42 = load ptr, ptr %a40
  ret ptr %ld42
}


define internal ptr @axm_fn_tensor_f16_to_f32(ptr %p0) {
entry:
  %a42 = alloca ptr
  %a32 = alloca i16
  %a16 = alloca ptr
  %a11 = alloca i64
  %a10 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %call9 = call ptr @axm_vec_new(i64 0)
  store ptr %call9, ptr %a10
  store i64 0, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a11
  %ld14 = load i64, ptr %a8
  %cmp15 = icmp eq i64 %ld13, %ld14
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a1
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast22 = inttoptr i64 %call21 to ptr
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %cast22)
  %ld24 = load ptr, ptr %a10
  %call25 = call ptr @axm_tuple_new(i64 2)
  %cast26 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call25, i64 0, i64 %cast26)
  %cast27 = ptrtoint ptr %ld24 to i64
  call void @axm_tuple_set(ptr %call25, i64 1, i64 %cast27)
  store ptr %call25, ptr %a16
  br label %ifend19
else18:
  %ld28 = load ptr, ptr %a5
  %ld29 = load i64, ptr %a11
  %call30 = call i64 @axm_vec_at(ptr %ld28, i64 %ld29)
  %cast31 = trunc i64 %call30 to i16
  store i16 %cast31, ptr %a32
  %ld33 = load ptr, ptr %a10
  %ld34 = load i16, ptr %a32
  %call35 = call double @axm_fn_f16_decode(i16 %ld34)
  %cast36 = fptrunc double %call35 to float
  %cast37 = bitcast float %cast36 to i32
  %cast38 = zext i32 %cast37 to i64
  call void @axm_vec_push(ptr %ld33, i64 %cast38)
  %ld39 = load i64, ptr %a11
  %bin40 = add i64 %ld39, 1
  store i64 %bin40, ptr %a11
  br label %loop_header12
ifend19:
  %ld41 = load ptr, ptr %a16
  store ptr %ld41, ptr %a42
  br label %loop_exit43
loop_exit43:
  %ld44 = load ptr, ptr %a42
  ret ptr %ld44
}


define internal ptr @axm_fn_tensor_f32_to_f16(ptr %p0) {
entry:
  %a42 = alloca ptr
  %a33 = alloca float
  %a16 = alloca ptr
  %a11 = alloca i64
  %a10 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %call9 = call ptr @axm_vec_new(i64 0)
  store ptr %call9, ptr %a10
  store i64 0, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a11
  %ld14 = load i64, ptr %a8
  %cmp15 = icmp eq i64 %ld13, %ld14
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a1
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast22 = inttoptr i64 %call21 to ptr
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %cast22)
  %ld24 = load ptr, ptr %a10
  %call25 = call ptr @axm_tuple_new(i64 2)
  %cast26 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call25, i64 0, i64 %cast26)
  %cast27 = ptrtoint ptr %ld24 to i64
  call void @axm_tuple_set(ptr %call25, i64 1, i64 %cast27)
  store ptr %call25, ptr %a16
  br label %ifend19
else18:
  %ld28 = load ptr, ptr %a5
  %ld29 = load i64, ptr %a11
  %call30 = call i64 @axm_vec_at(ptr %ld28, i64 %ld29)
  %cast31 = trunc i64 %call30 to i32
  %cast32 = bitcast i32 %cast31 to float
  store float %cast32, ptr %a33
  %ld34 = load ptr, ptr %a10
  %ld35 = load float, ptr %a33
  %cast36 = fpext float %ld35 to double
  %call37 = call i16 @axm_fn_f16_encode(double %cast36)
  %cast38 = sext i16 %call37 to i64
  call void @axm_vec_push(ptr %ld34, i64 %cast38)
  %ld39 = load i64, ptr %a11
  %bin40 = add i64 %ld39, 1
  store i64 %bin40, ptr %a11
  br label %loop_header12
ifend19:
  %ld41 = load ptr, ptr %a16
  store ptr %ld41, ptr %a42
  br label %loop_exit43
loop_exit43:
  %ld44 = load ptr, ptr %a42
  ret ptr %ld44
}


define internal ptr @axm_fn_tensor_f16_binary(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a107 = alloca ptr
  %a91 = alloca i64
  %a85 = alloca i64
  %a71 = alloca ptr
  %a66 = alloca i64
  %a65 = alloca ptr
  %a49 = alloca ptr
  %a38 = alloca i1
  %a37 = alloca i64
  %a34 = alloca ptr
  %a31 = alloca ptr
  %a27 = alloca ptr
  %a23 = alloca ptr
  %a19 = alloca ptr
  %a15 = alloca ptr
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a1
  %call13 = call i64 @axm_tuple_get(ptr %ld12, i64 1)
  %cast14 = inttoptr i64 %call13 to ptr
  store ptr %cast14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_tuple_get(ptr %ld16, i64 1)
  %cast18 = inttoptr i64 %call17 to ptr
  store ptr %cast18, ptr %a19
  %ld20 = load ptr, ptr %a7
  %ld21 = load ptr, ptr %a11
  %call22 = call ptr @axm_fn_tensor_broadcast_shape(ptr %ld20, ptr %ld21)
  store ptr %call22, ptr %a23
  %ld24 = load ptr, ptr %a7
  %ld25 = load ptr, ptr %a23
  %call26 = call ptr @axm_fn_tensor_bcast_strides(ptr %ld24, ptr %ld25)
  store ptr %call26, ptr %a27
  %ld28 = load ptr, ptr %a11
  %ld29 = load ptr, ptr %a23
  %call30 = call ptr @axm_fn_tensor_bcast_strides(ptr %ld28, ptr %ld29)
  store ptr %call30, ptr %a31
  %ld32 = load ptr, ptr %a23
  %call33 = call ptr @axm_fn_tensor_shape_strides(ptr %ld32)
  store ptr %call33, ptr %a34
  %ld35 = load ptr, ptr %a23
  %call36 = call i64 @axm_fn_tensor_shape_size(ptr %ld35)
  store i64 %call36, ptr %a37
  %ld40 = load i64, ptr %a37
  %call41 = call i32 @axm_cmp_i64(i64 %ld40, i64 0)
  %cmp42 = icmp eq i32 %call41, 2
  br i1 %cmp42, label %logic_next43, label %logic_short44
logic_end39:
  %ld48 = load i1, ptr %a38
  br i1 %ld48, label %then50, label %else51
logic_next43:
  %ld45 = load ptr, ptr %a23
  %call46 = call i64 @axm_vec_len(ptr %ld45)
  %call47 = call i1 @axm_fn_tensor_cuda_binary_selected(i64 %call46)
  store i1 %call47, ptr %a38
  br label %logic_end39
logic_short44:
  store i1 false, ptr %a38
  br label %logic_end39
then50:
  %ld53 = load ptr, ptr %a23
  %ld54 = load i64, ptr %a3
  %ld55 = load ptr, ptr %a15
  %ld56 = load ptr, ptr %a19
  %ld57 = load ptr, ptr %a23
  %ld58 = load ptr, ptr %a27
  %ld59 = load ptr, ptr %a31
  %call60 = call ptr @axm_fn_cuda_f16_binary(i64 %ld54, ptr %ld55, ptr %ld56, ptr %ld57, ptr %ld58, ptr %ld59)
  %call61 = call ptr @axm_tuple_new(i64 2)
  %cast62 = ptrtoint ptr %ld53 to i64
  call void @axm_tuple_set(ptr %call61, i64 0, i64 %cast62)
  %cast63 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call61, i64 1, i64 %cast63)
  store ptr %call61, ptr %a49
  br label %ifend52
else51:
  %call64 = call ptr @axm_vec_new(i64 0)
  store ptr %call64, ptr %a65
  store i64 0, ptr %a66
  br label %loop_header67
ifend52:
  %ld110 = load ptr, ptr %a49
  ret ptr %ld110
loop_header67:
  %ld68 = load i64, ptr %a66
  %ld69 = load i64, ptr %a37
  %cmp70 = icmp eq i64 %ld68, %ld69
  br i1 %cmp70, label %then72, label %else73
then72:
  %ld75 = load ptr, ptr %a23
  %ld76 = load ptr, ptr %a65
  %call77 = call ptr @axm_tuple_new(i64 2)
  %cast78 = ptrtoint ptr %ld75 to i64
  call void @axm_tuple_set(ptr %call77, i64 0, i64 %cast78)
  %cast79 = ptrtoint ptr %ld76 to i64
  call void @axm_tuple_set(ptr %call77, i64 1, i64 %cast79)
  store ptr %call77, ptr %a71
  br label %ifend74
else73:
  %ld80 = load ptr, ptr %a27
  %ld81 = load ptr, ptr %a23
  %ld82 = load ptr, ptr %a34
  %ld83 = load i64, ptr %a66
  %call84 = call i64 @axm_fn_tensor_flat_offset(ptr %ld80, ptr %ld81, ptr %ld82, i64 %ld83)
  store i64 %call84, ptr %a85
  %ld86 = load ptr, ptr %a31
  %ld87 = load ptr, ptr %a23
  %ld88 = load ptr, ptr %a34
  %ld89 = load i64, ptr %a66
  %call90 = call i64 @axm_fn_tensor_flat_offset(ptr %ld86, ptr %ld87, ptr %ld88, i64 %ld89)
  store i64 %call90, ptr %a91
  %ld92 = load ptr, ptr %a65
  %ld93 = load i64, ptr %a3
  %ld94 = load ptr, ptr %a15
  %ld95 = load i64, ptr %a85
  %call96 = call i64 @axm_vec_at(ptr %ld94, i64 %ld95)
  %cast97 = trunc i64 %call96 to i16
  %ld98 = load ptr, ptr %a19
  %ld99 = load i64, ptr %a91
  %call100 = call i64 @axm_vec_at(ptr %ld98, i64 %ld99)
  %cast101 = trunc i64 %call100 to i16
  %call102 = call i16 @axm_fn_tensor_f16_bin_apply(i64 %ld93, i16 %cast97, i16 %cast101)
  %cast103 = sext i16 %call102 to i64
  call void @axm_vec_push(ptr %ld92, i64 %cast103)
  %ld104 = load i64, ptr %a66
  %bin105 = add i64 %ld104, 1
  store i64 %bin105, ptr %a66
  br label %loop_header67
ifend74:
  %ld106 = load ptr, ptr %a71
  store ptr %ld106, ptr %a107
  br label %loop_exit108
loop_exit108:
  %ld109 = load ptr, ptr %a107
  store ptr %ld109, ptr %a49
  br label %ifend52
}


define internal ptr @axm_fn_tensor_f16_unary(ptr %p0, i64 %p1) {
entry:
  %a65 = alloca ptr
  %a56 = alloca i16
  %a40 = alloca ptr
  %a35 = alloca i64
  %a34 = alloca ptr
  %a19 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 1)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i32 @axm_cmp_i64(i64 %ld12, i64 0)
  %cmp14 = icmp eq i32 %call13, 2
  br i1 %cmp14, label %logic_next15, label %logic_short16
logic_end11:
  %ld18 = load i1, ptr %a10
  br i1 %ld18, label %then20, label %else21
logic_next15:
  %call17 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call17, ptr %a10
  br label %logic_end11
logic_short16:
  store i1 false, ptr %a10
  br label %logic_end11
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load i64, ptr %a2
  %ld28 = load ptr, ptr %a6
  %call29 = call ptr @axm_fn_cuda_f16_unary(i64 %ld27, ptr %ld28)
  %call30 = call ptr @axm_tuple_new(i64 2)
  %cast31 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call30, i64 0, i64 %cast31)
  %cast32 = ptrtoint ptr %call29 to i64
  call void @axm_tuple_set(ptr %call30, i64 1, i64 %cast32)
  store ptr %call30, ptr %a19
  br label %ifend22
else21:
  %call33 = call ptr @axm_vec_new(i64 0)
  store ptr %call33, ptr %a34
  store i64 0, ptr %a35
  br label %loop_header36
ifend22:
  %ld68 = load ptr, ptr %a19
  ret ptr %ld68
loop_header36:
  %ld37 = load i64, ptr %a35
  %ld38 = load i64, ptr %a9
  %cmp39 = icmp eq i64 %ld37, %ld38
  br i1 %cmp39, label %then41, label %else42
then41:
  %ld44 = load ptr, ptr %a1
  %call45 = call i64 @axm_tuple_get(ptr %ld44, i64 0)
  %cast46 = inttoptr i64 %call45 to ptr
  %call47 = call ptr @axm_fn_tensor_shape_copy(ptr %cast46)
  %ld48 = load ptr, ptr %a34
  %call49 = call ptr @axm_tuple_new(i64 2)
  %cast50 = ptrtoint ptr %call47 to i64
  call void @axm_tuple_set(ptr %call49, i64 0, i64 %cast50)
  %cast51 = ptrtoint ptr %ld48 to i64
  call void @axm_tuple_set(ptr %call49, i64 1, i64 %cast51)
  store ptr %call49, ptr %a40
  br label %ifend43
else42:
  %ld52 = load ptr, ptr %a6
  %ld53 = load i64, ptr %a35
  %call54 = call i64 @axm_vec_at(ptr %ld52, i64 %ld53)
  %cast55 = trunc i64 %call54 to i16
  store i16 %cast55, ptr %a56
  %ld57 = load ptr, ptr %a34
  %ld58 = load i64, ptr %a2
  %ld59 = load i16, ptr %a56
  %call60 = call i16 @axm_fn_tensor_f16_un_apply(i64 %ld58, i16 %ld59)
  %cast61 = sext i16 %call60 to i64
  call void @axm_vec_push(ptr %ld57, i64 %cast61)
  %ld62 = load i64, ptr %a35
  %bin63 = add i64 %ld62, 1
  store i64 %bin63, ptr %a35
  br label %loop_header36
ifend43:
  %ld64 = load ptr, ptr %a40
  store ptr %ld64, ptr %a65
  br label %loop_exit66
loop_exit66:
  %ld67 = load ptr, ptr %a65
  store ptr %ld67, ptr %a19
  br label %ifend22
}


define internal ptr @axm_fn_tensor_f16_matmul(ptr %p0, ptr %p1) {
entry:
  %a144 = alloca float
  %a141 = alloca float
  %a110 = alloca float
  %a105 = alloca float
  %a104 = alloca i64
  %a103 = alloca i64
  %a95 = alloca i64
  %a93 = alloca ptr
  %a90 = alloca i64
  %a82 = alloca i64
  %a80 = alloca ptr
  %a77 = alloca ptr
  %a60 = alloca ptr
  %a58 = alloca ptr
  %a54 = alloca ptr
  %a34 = alloca i64
  %a31 = alloca i64
  %a28 = alloca i64
  %a25 = alloca i64
  %a10 = alloca ptr
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_tuple_get(ptr %ld7, i64 0)
  %cast9 = inttoptr i64 %call8 to ptr
  store ptr %cast9, ptr %a10
  %ld11 = load ptr, ptr %a6
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %cmp13 = icmp eq i64 %call12, 2
  %bin14 = xor i1 %cmp13, true
  br i1 %bin14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap(ptr @axm_str_186)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a10
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %cmp19 = icmp eq i64 %call18, 2
  %bin20 = xor i1 %cmp19, true
  br i1 %bin20, label %when_then21, label %when_end22
when_then21:
  call void @axm_trap(ptr @axm_str_187)
  unreachable
when_end22:
  %ld23 = load ptr, ptr %a6
  %call24 = call i64 @axm_vec_at(ptr %ld23, i64 0)
  store i64 %call24, ptr %a25
  %ld26 = load ptr, ptr %a6
  %call27 = call i64 @axm_vec_at(ptr %ld26, i64 1)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a10
  %call30 = call i64 @axm_vec_at(ptr %ld29, i64 0)
  store i64 %call30, ptr %a31
  %ld32 = load ptr, ptr %a10
  %call33 = call i64 @axm_vec_at(ptr %ld32, i64 1)
  store i64 %call33, ptr %a34
  %ld35 = load i64, ptr %a28
  %ld36 = load i64, ptr %a31
  %cmp37 = icmp eq i64 %ld35, %ld36
  %bin38 = xor i1 %cmp37, true
  br i1 %bin38, label %when_then39, label %when_end40
when_then39:
  %ld41 = load i64, ptr %a28
  %ld42 = load i64, ptr %a31
  %call43 = call ptr @axm_vec_new(i64 0)
  %call44 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call44, i64 %ld41)
  %call45 = call ptr @axm_sb_finish(ptr %call44)
  %cast46 = ptrtoint ptr %call45 to i64
  call void @axm_vec_push(ptr %call43, i64 %cast46)
  %call47 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call47, i64 %ld42)
  %call48 = call ptr @axm_sb_finish(ptr %call47)
  %cast49 = ptrtoint ptr %call48 to i64
  call void @axm_vec_push(ptr %call43, i64 %cast49)
  %call50 = call ptr @axm_fmt(ptr @axm_str_188, ptr %call43)
  call void @axm_trap(ptr %call50)
  unreachable
when_end40:
  %ld51 = load ptr, ptr %a1
  %call52 = call i64 @axm_tuple_get(ptr %ld51, i64 1)
  %cast53 = inttoptr i64 %call52 to ptr
  store ptr %cast53, ptr %a54
  %ld55 = load ptr, ptr %a2
  %call56 = call i64 @axm_tuple_get(ptr %ld55, i64 1)
  %cast57 = inttoptr i64 %call56 to ptr
  store ptr %cast57, ptr %a58
  %call59 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call59, label %then61, label %else62
then61:
  %call64 = call ptr @axm_vec_new(i64 0)
  %ld65 = load i64, ptr %a25
  call void @axm_vec_push(ptr %call64, i64 %ld65)
  %ld66 = load i64, ptr %a34
  call void @axm_vec_push(ptr %call64, i64 %ld66)
  %ld67 = load ptr, ptr %a54
  %ld68 = load ptr, ptr %a58
  %ld69 = load i64, ptr %a25
  %ld70 = load i64, ptr %a34
  %ld71 = load i64, ptr %a28
  %call72 = call ptr @axm_fn_cuda_f16_matmul(ptr %ld67, ptr %ld68, i64 %ld69, i64 %ld70, i64 %ld71)
  %call73 = call ptr @axm_tuple_new(i64 2)
  %cast74 = ptrtoint ptr %call64 to i64
  call void @axm_tuple_set(ptr %call73, i64 0, i64 %cast74)
  %cast75 = ptrtoint ptr %call72 to i64
  call void @axm_tuple_set(ptr %call73, i64 1, i64 %cast75)
  store ptr %call73, ptr %a60
  br label %ifend63
else62:
  %call76 = call ptr @axm_vec_new(i64 0)
  store ptr %call76, ptr %a77
  %ld78 = load i64, ptr %a25
  %call79 = call ptr @axm_range(i64 0, i64 %ld78, i64 1)
  store ptr %call79, ptr %a80
  %call81 = call i64 @axm_vec_len(ptr %call79)
  store i64 0, ptr %a82
  br label %iter_hdr83
ifend63:
  %ld161 = load ptr, ptr %a60
  ret ptr %ld161
iter_hdr83:
  %ld86 = load i64, ptr %a82
  %cmp87 = icmp slt i64 %ld86, %call81
  br i1 %cmp87, label %iter_body84, label %iter_exit85
iter_body84:
  %ld88 = load ptr, ptr %a80
  %call89 = call i64 @axm_vec_at(ptr %ld88, i64 %ld86)
  store i64 %call89, ptr %a90
  %ld91 = load i64, ptr %a34
  %call92 = call ptr @axm_range(i64 0, i64 %ld91, i64 1)
  store ptr %call92, ptr %a93
  %call94 = call i64 @axm_vec_len(ptr %call92)
  store i64 0, ptr %a95
  br label %iter_hdr96
iter_exit85:
  %call154 = call ptr @axm_vec_new(i64 0)
  %ld155 = load i64, ptr %a25
  call void @axm_vec_push(ptr %call154, i64 %ld155)
  %ld156 = load i64, ptr %a34
  call void @axm_vec_push(ptr %call154, i64 %ld156)
  %ld157 = load ptr, ptr %a77
  %call158 = call ptr @axm_tuple_new(i64 2)
  %cast159 = ptrtoint ptr %call154 to i64
  call void @axm_tuple_set(ptr %call158, i64 0, i64 %cast159)
  %cast160 = ptrtoint ptr %ld157 to i64
  call void @axm_tuple_set(ptr %call158, i64 1, i64 %cast160)
  store ptr %call158, ptr %a60
  br label %ifend63
iter_hdr96:
  %ld99 = load i64, ptr %a95
  %cmp100 = icmp slt i64 %ld99, %call94
  br i1 %cmp100, label %iter_body97, label %iter_exit98
iter_body97:
  %ld101 = load ptr, ptr %a93
  %call102 = call i64 @axm_vec_at(ptr %ld101, i64 %ld99)
  store i64 %call102, ptr %a103
  store i64 0, ptr %a104
  store float 0.0, ptr %a105
  br label %loop_header106
iter_exit98:
  %ld152 = load i64, ptr %a82
  %bin153 = add i64 %ld152, 1
  store i64 %bin153, ptr %a82
  br label %iter_hdr83
loop_header106:
  %ld107 = load i64, ptr %a104
  %ld108 = load i64, ptr %a28
  %cmp109 = icmp eq i64 %ld107, %ld108
  br i1 %cmp109, label %then111, label %else112
then111:
  %ld114 = load float, ptr %a105
  store float %ld114, ptr %a110
  br label %ifend113
else112:
  %ld115 = load i64, ptr %a104
  %bin116 = add i64 %ld115, 1
  %ld117 = load float, ptr %a105
  %ld118 = load ptr, ptr %a54
  %ld119 = load i64, ptr %a90
  %ld120 = load i64, ptr %a28
  %bin121 = mul i64 %ld119, %ld120
  %ld122 = load i64, ptr %a104
  %bin123 = add i64 %bin121, %ld122
  %call124 = call i64 @axm_vec_at(ptr %ld118, i64 %bin123)
  %cast125 = trunc i64 %call124 to i16
  %call126 = call double @axm_fn_f16_decode(i16 %cast125)
  %cast127 = fptrunc double %call126 to float
  %ld128 = load ptr, ptr %a58
  %ld129 = load i64, ptr %a104
  %ld130 = load i64, ptr %a34
  %bin131 = mul i64 %ld129, %ld130
  %ld132 = load i64, ptr %a103
  %bin133 = add i64 %bin131, %ld132
  %call134 = call i64 @axm_vec_at(ptr %ld128, i64 %bin133)
  %cast135 = trunc i64 %call134 to i16
  %call136 = call double @axm_fn_f16_decode(i16 %cast135)
  %cast137 = fptrunc double %call136 to float
  %bin138 = fmul float %cast127, %cast137
  %bin139 = fadd float %ld117, %bin138
  store i64 %bin116, ptr %a104
  store float %bin139, ptr %a105
  br label %loop_header106
ifend113:
  %ld140 = load float, ptr %a110
  store float %ld140, ptr %a141
  br label %loop_exit142
loop_exit142:
  %ld143 = load float, ptr %a141
  store float %ld143, ptr %a144
  %ld145 = load ptr, ptr %a77
  %ld146 = load float, ptr %a144
  %cast147 = fpext float %ld146 to double
  %call148 = call i16 @axm_fn_f16_encode(double %cast147)
  %cast149 = sext i16 %call148 to i64
  call void @axm_vec_push(ptr %ld145, i64 %cast149)
  %ld150 = load i64, ptr %a95
  %bin151 = add i64 %ld150, 1
  store i64 %bin151, ptr %a95
  br label %iter_hdr96
}


define internal ptr @axm_fn_tensor_f16_dot(ptr %p0, ptr %p1) {
entry:
  %a107 = alloca float
  %a104 = alloca float
  %a81 = alloca float
  %a76 = alloca float
  %a75 = alloca i64
  %a65 = alloca ptr
  %a56 = alloca i1
  %a55 = alloca ptr
  %a51 = alloca ptr
  %a31 = alloca i64
  %a28 = alloca i64
  %a11 = alloca i1
  %a10 = alloca ptr
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_tuple_get(ptr %ld7, i64 0)
  %cast9 = inttoptr i64 %call8 to ptr
  store ptr %cast9, ptr %a10
  %ld13 = load ptr, ptr %a6
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %cmp15 = icmp eq i64 %call14, 1
  %bin16 = xor i1 %cmp15, true
  br i1 %bin16, label %logic_short18, label %logic_next17
logic_end12:
  %ld23 = load i1, ptr %a11
  br i1 %ld23, label %when_then24, label %when_end25
logic_next17:
  %ld19 = load ptr, ptr %a10
  %call20 = call i64 @axm_vec_len(ptr %ld19)
  %cmp21 = icmp eq i64 %call20, 1
  %bin22 = xor i1 %cmp21, true
  store i1 %bin22, ptr %a11
  br label %logic_end12
logic_short18:
  store i1 true, ptr %a11
  br label %logic_end12
when_then24:
  call void @axm_trap(ptr @axm_str_189)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a6
  %call27 = call i64 @axm_vec_at(ptr %ld26, i64 0)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a10
  %call30 = call i64 @axm_vec_at(ptr %ld29, i64 0)
  store i64 %call30, ptr %a31
  %ld32 = load i64, ptr %a28
  %ld33 = load i64, ptr %a31
  %cmp34 = icmp eq i64 %ld32, %ld33
  %bin35 = xor i1 %cmp34, true
  br i1 %bin35, label %when_then36, label %when_end37
when_then36:
  %ld38 = load i64, ptr %a28
  %ld39 = load i64, ptr %a31
  %call40 = call ptr @axm_vec_new(i64 0)
  %call41 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call41, i64 %ld38)
  %call42 = call ptr @axm_sb_finish(ptr %call41)
  %cast43 = ptrtoint ptr %call42 to i64
  call void @axm_vec_push(ptr %call40, i64 %cast43)
  %call44 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call44, i64 %ld39)
  %call45 = call ptr @axm_sb_finish(ptr %call44)
  %cast46 = ptrtoint ptr %call45 to i64
  call void @axm_vec_push(ptr %call40, i64 %cast46)
  %call47 = call ptr @axm_fmt(ptr @axm_str_190, ptr %call40)
  call void @axm_trap(ptr %call47)
  unreachable
when_end37:
  %ld48 = load ptr, ptr %a1
  %call49 = call i64 @axm_tuple_get(ptr %ld48, i64 1)
  %cast50 = inttoptr i64 %call49 to ptr
  store ptr %cast50, ptr %a51
  %ld52 = load ptr, ptr %a2
  %call53 = call i64 @axm_tuple_get(ptr %ld52, i64 1)
  %cast54 = inttoptr i64 %call53 to ptr
  store ptr %cast54, ptr %a55
  %ld58 = load i64, ptr %a28
  %call59 = call i32 @axm_cmp_i64(i64 %ld58, i64 0)
  %cmp60 = icmp eq i32 %call59, 2
  br i1 %cmp60, label %logic_next61, label %logic_short62
logic_end57:
  %ld64 = load i1, ptr %a56
  br i1 %ld64, label %then66, label %else67
logic_next61:
  %call63 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call63, ptr %a56
  br label %logic_end57
logic_short62:
  store i1 false, ptr %a56
  br label %logic_end57
then66:
  %ld69 = load ptr, ptr %a51
  %ld70 = load ptr, ptr %a55
  %call71 = call ptr @axm_fn_cuda_f16_dot(ptr %ld69, ptr %ld70)
  %call72 = call i64 @axm_vec_at(ptr %call71, i64 0)
  %cast73 = trunc i64 %call72 to i16
  %call74 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast73)
  store ptr %call74, ptr %a65
  br label %ifend68
else67:
  store i64 0, ptr %a75
  store float 0.0, ptr %a76
  br label %loop_header77
ifend68:
  %ld112 = load ptr, ptr %a65
  ret ptr %ld112
loop_header77:
  %ld78 = load i64, ptr %a75
  %ld79 = load i64, ptr %a28
  %cmp80 = icmp eq i64 %ld78, %ld79
  br i1 %cmp80, label %then82, label %else83
then82:
  %ld85 = load float, ptr %a76
  store float %ld85, ptr %a81
  br label %ifend84
else83:
  %ld86 = load i64, ptr %a75
  %bin87 = add i64 %ld86, 1
  %ld88 = load float, ptr %a76
  %ld89 = load ptr, ptr %a51
  %ld90 = load i64, ptr %a75
  %call91 = call i64 @axm_vec_at(ptr %ld89, i64 %ld90)
  %cast92 = trunc i64 %call91 to i16
  %call93 = call double @axm_fn_f16_decode(i16 %cast92)
  %cast94 = fptrunc double %call93 to float
  %ld95 = load ptr, ptr %a55
  %ld96 = load i64, ptr %a75
  %call97 = call i64 @axm_vec_at(ptr %ld95, i64 %ld96)
  %cast98 = trunc i64 %call97 to i16
  %call99 = call double @axm_fn_f16_decode(i16 %cast98)
  %cast100 = fptrunc double %call99 to float
  %bin101 = fmul float %cast94, %cast100
  %bin102 = fadd float %ld88, %bin101
  store i64 %bin87, ptr %a75
  store float %bin102, ptr %a76
  br label %loop_header77
ifend84:
  %ld103 = load float, ptr %a81
  store float %ld103, ptr %a104
  br label %loop_exit105
loop_exit105:
  %ld106 = load float, ptr %a104
  store float %ld106, ptr %a107
  %ld108 = load float, ptr %a107
  %cast109 = fpext float %ld108 to double
  %call110 = call i16 @axm_fn_f16_encode(double %cast109)
  %call111 = call ptr @axm_fn_tensor_f16_scalar(i16 %call110)
  store ptr %call111, ptr %a65
  br label %ifend68
}


define internal ptr @axm_fn_tensor_f16_transpose(ptr %p0) {
entry:
  %a117 = alloca ptr
  %a107 = alloca i64
  %a93 = alloca ptr
  %a88 = alloca i64
  %a87 = alloca ptr
  %a85 = alloca i64
  %a82 = alloca ptr
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a55 = alloca ptr
  %a43 = alloca i64
  %a35 = alloca i64
  %a33 = alloca ptr
  %a30 = alloca ptr
  %a16 = alloca ptr
  %a12 = alloca i64
  %a9 = alloca ptr
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  %cast8 = inttoptr i64 %call7 to ptr
  store ptr %cast8, ptr %a9
  %ld10 = load ptr, ptr %a5
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load i64, ptr %a12
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 1)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a5
  %call21 = call ptr @axm_fn_tensor_shape_copy(ptr %ld20)
  %ld22 = load ptr, ptr %a9
  %ld23 = load ptr, ptr %a9
  %call24 = call i64 @axm_vec_len(ptr %ld23)
  %call25 = call ptr @axm_vec_slice(ptr %ld22, i64 0, i64 %call24)
  %call26 = call ptr @axm_tuple_new(i64 2)
  %cast27 = ptrtoint ptr %call21 to i64
  call void @axm_tuple_set(ptr %call26, i64 0, i64 %cast27)
  %cast28 = ptrtoint ptr %call25 to i64
  call void @axm_tuple_set(ptr %call26, i64 1, i64 %cast28)
  store ptr %call26, ptr %a16
  br label %ifend19
else18:
  %call29 = call ptr @axm_vec_new(i64 0)
  store ptr %call29, ptr %a30
  %ld31 = load i64, ptr %a12
  %call32 = call ptr @axm_range(i64 0, i64 %ld31, i64 1)
  store ptr %call32, ptr %a33
  %call34 = call i64 @axm_vec_len(ptr %call32)
  store i64 0, ptr %a35
  br label %iter_hdr36
ifend19:
  %ld120 = load ptr, ptr %a16
  ret ptr %ld120
iter_hdr36:
  %ld39 = load i64, ptr %a35
  %cmp40 = icmp slt i64 %ld39, %call34
  br i1 %cmp40, label %iter_body37, label %iter_exit38
iter_body37:
  %ld41 = load ptr, ptr %a33
  %call42 = call i64 @axm_vec_at(ptr %ld41, i64 %ld39)
  store i64 %call42, ptr %a43
  %ld44 = load ptr, ptr %a30
  %ld45 = load ptr, ptr %a5
  %ld46 = load i64, ptr %a12
  %bin47 = sub i64 %ld46, 1
  %ld48 = load i64, ptr %a43
  %bin49 = sub i64 %bin47, %ld48
  %call50 = call i64 @axm_vec_at(ptr %ld45, i64 %bin49)
  call void @axm_vec_push(ptr %ld44, i64 %call50)
  %ld51 = load i64, ptr %a35
  %bin52 = add i64 %ld51, 1
  store i64 %bin52, ptr %a35
  br label %iter_hdr36
iter_exit38:
  %ld53 = load ptr, ptr %a5
  %call54 = call ptr @axm_fn_tensor_shape_strides(ptr %ld53)
  store ptr %call54, ptr %a55
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a12
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load ptr, ptr %a57
  %ld72 = load ptr, ptr %a55
  %ld73 = load i64, ptr %a12
  %bin74 = sub i64 %ld73, 1
  %ld75 = load i64, ptr %a70
  %bin76 = sub i64 %bin74, %ld75
  %call77 = call i64 @axm_vec_at(ptr %ld72, i64 %bin76)
  call void @axm_vec_push(ptr %ld71, i64 %call77)
  %ld78 = load i64, ptr %a62
  %bin79 = add i64 %ld78, 1
  store i64 %bin79, ptr %a62
  br label %iter_hdr63
iter_exit65:
  %ld80 = load ptr, ptr %a30
  %call81 = call ptr @axm_fn_tensor_shape_strides(ptr %ld80)
  store ptr %call81, ptr %a82
  %ld83 = load ptr, ptr %a30
  %call84 = call i64 @axm_fn_tensor_shape_size(ptr %ld83)
  store i64 %call84, ptr %a85
  %call86 = call ptr @axm_vec_new(i64 0)
  store ptr %call86, ptr %a87
  store i64 0, ptr %a88
  br label %loop_header89
loop_header89:
  %ld90 = load i64, ptr %a88
  %ld91 = load i64, ptr %a85
  %cmp92 = icmp eq i64 %ld90, %ld91
  br i1 %cmp92, label %then94, label %else95
then94:
  %ld97 = load ptr, ptr %a30
  %ld98 = load ptr, ptr %a87
  %call99 = call ptr @axm_tuple_new(i64 2)
  %cast100 = ptrtoint ptr %ld97 to i64
  call void @axm_tuple_set(ptr %call99, i64 0, i64 %cast100)
  %cast101 = ptrtoint ptr %ld98 to i64
  call void @axm_tuple_set(ptr %call99, i64 1, i64 %cast101)
  store ptr %call99, ptr %a93
  br label %ifend96
else95:
  %ld102 = load ptr, ptr %a57
  %ld103 = load ptr, ptr %a30
  %ld104 = load ptr, ptr %a82
  %ld105 = load i64, ptr %a88
  %call106 = call i64 @axm_fn_tensor_flat_offset(ptr %ld102, ptr %ld103, ptr %ld104, i64 %ld105)
  store i64 %call106, ptr %a107
  %ld108 = load ptr, ptr %a87
  %ld109 = load ptr, ptr %a9
  %ld110 = load i64, ptr %a107
  %call111 = call i64 @axm_vec_at(ptr %ld109, i64 %ld110)
  %cast112 = trunc i64 %call111 to i16
  %cast113 = sext i16 %cast112 to i64
  call void @axm_vec_push(ptr %ld108, i64 %cast113)
  %ld114 = load i64, ptr %a88
  %bin115 = add i64 %ld114, 1
  store i64 %bin115, ptr %a88
  br label %loop_header89
ifend96:
  %ld116 = load ptr, ptr %a93
  store ptr %ld116, ptr %a117
  br label %loop_exit118
loop_exit118:
  %ld119 = load ptr, ptr %a117
  store ptr %ld119, ptr %a16
  br label %ifend19
}


define internal ptr @axm_fn_tensor_f16_reshape(ptr %p0, ptr %p1) {
entry:
  %a172 = alloca ptr
  %a152 = alloca i64
  %a138 = alloca i64
  %a134 = alloca i64
  %a126 = alloca i64
  %a124 = alloca ptr
  %a120 = alloca ptr
  %a107 = alloca i1
  %a106 = alloca i64
  %a88 = alloca i64
  %a74 = alloca i64
  %a68 = alloca i64
  %a60 = alloca i64
  %a57 = alloca i64
  %a54 = alloca ptr
  %a51 = alloca ptr
  %a28 = alloca i64
  %a18 = alloca ptr
  %a12 = alloca i64
  %a11 = alloca i64
  %a10 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_fn_tensor_shape_size(ptr %ld7)
  store i64 %call8, ptr %a9
  store i64 0, ptr %a10
  store i64 0, ptr %a11
  store i64 1, ptr %a12
  br label %loop_header13
loop_header13:
  %ld14 = load i64, ptr %a10
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %cmp17 = icmp eq i64 %ld14, %call16
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load i64, ptr %a11
  %ld23 = load i64, ptr %a12
  %call24 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call24, i64 0, i64 %ld22)
  call void @axm_tuple_set(ptr %call24, i64 1, i64 %ld23)
  store ptr %call24, ptr %a18
  br label %ifend21
else20:
  %ld25 = load ptr, ptr %a2
  %ld26 = load i64, ptr %a10
  %call27 = call i64 @axm_vec_at(ptr %ld25, i64 %ld26)
  store i64 %call27, ptr %a28
  %ld29 = load i64, ptr %a28
  %call30 = call i32 @axm_cmp_i64(i64 %ld29, i64 -1)
  %cmp31 = icmp eq i32 %call30, 0
  br i1 %cmp31, label %when_then32, label %when_end33
ifend21:
  %ld50 = load ptr, ptr %a18
  store ptr %ld50, ptr %a51
  br label %loop_exit52
when_then32:
  call void @axm_trap(ptr @axm_str_191)
  unreachable
when_end33:
  %ld34 = load i64, ptr %a28
  %cmp35 = icmp eq i64 %ld34, -1
  br i1 %cmp35, label %then36, label %else37
then36:
  %ld39 = load i64, ptr %a10
  %bin40 = add i64 %ld39, 1
  %ld41 = load i64, ptr %a11
  %bin42 = add i64 %ld41, 1
  %ld43 = load i64, ptr %a12
  store i64 %bin40, ptr %a10
  store i64 %bin42, ptr %a11
  store i64 %ld43, ptr %a12
  br label %loop_header13
else37:
  %ld44 = load i64, ptr %a10
  %bin45 = add i64 %ld44, 1
  %ld46 = load i64, ptr %a11
  %ld47 = load i64, ptr %a12
  %ld48 = load i64, ptr %a28
  %bin49 = mul i64 %ld47, %ld48
  store i64 %bin45, ptr %a10
  store i64 %ld46, ptr %a11
  store i64 %bin49, ptr %a12
  br label %loop_header13
ifend38:
  unreachable
loop_exit52:
  %ld53 = load ptr, ptr %a51
  store ptr %ld53, ptr %a54
  %ld55 = load ptr, ptr %a54
  %call56 = call i64 @axm_tuple_get(ptr %ld55, i64 0)
  store i64 %call56, ptr %a57
  %ld58 = load ptr, ptr %a54
  %call59 = call i64 @axm_tuple_get(ptr %ld58, i64 1)
  store i64 %call59, ptr %a60
  %ld61 = load i64, ptr %a57
  %call62 = call i32 @axm_cmp_i64(i64 %ld61, i64 1)
  %cmp63 = icmp eq i32 %call62, 2
  br i1 %cmp63, label %when_then64, label %when_end65
when_then64:
  call void @axm_trap(ptr @axm_str_192)
  unreachable
when_end65:
  %ld66 = load i64, ptr %a57
  %cmp67 = icmp eq i64 %ld66, 1
  br i1 %cmp67, label %then69, label %else70
then69:
  %ld72 = load i64, ptr %a60
  %cmp73 = icmp eq i64 %ld72, 0
  br i1 %cmp73, label %then75, label %else76
else70:
  store i64 0, ptr %a68
  br label %ifend71
ifend71:
  %ld105 = load i64, ptr %a68
  store i64 %ld105, ptr %a106
  %ld109 = load i64, ptr %a57
  %cmp110 = icmp eq i64 %ld109, 1
  br i1 %cmp110, label %logic_next111, label %logic_short112
then75:
  store i64 -1, ptr %a74
  br label %ifend77
else76:
  %ld78 = load i64, ptr %a9
  %ld79 = load i64, ptr %a60
  %bin80 = srem i64 %ld78, %ld79
  %cmp81 = icmp slt i64 %ld79, 0
  %bin82 = sub i64 0, %ld79
  %sel83 = select i1 %cmp81, i64 %bin82, i64 %ld79
  %cmp84 = icmp slt i64 %bin80, 0
  %bin85 = add i64 %bin80, %sel83
  %sel86 = select i1 %cmp84, i64 %bin85, i64 %bin80
  %cmp87 = icmp eq i64 %sel86, 0
  br i1 %cmp87, label %then89, label %else90
ifend77:
  %ld104 = load i64, ptr %a74
  store i64 %ld104, ptr %a68
  br label %ifend71
then89:
  %ld92 = load i64, ptr %a9
  %ld93 = load i64, ptr %a60
  %bin94 = srem i64 %ld92, %ld93
  %cmp95 = icmp slt i64 %ld93, 0
  %bin96 = sub i64 0, %ld93
  %sel97 = select i1 %cmp95, i64 %bin96, i64 %ld93
  %cmp98 = icmp slt i64 %bin94, 0
  %bin99 = add i64 %bin94, %sel97
  %sel100 = select i1 %cmp98, i64 %bin99, i64 %bin94
  %bin101 = sub i64 %ld92, %sel100
  %bin102 = sdiv i64 %bin101, %ld93
  store i64 %bin102, ptr %a88
  br label %ifend91
else90:
  store i64 -1, ptr %a88
  br label %ifend91
ifend91:
  %ld103 = load i64, ptr %a88
  store i64 %ld103, ptr %a74
  br label %ifend77
logic_end108:
  %ld116 = load i1, ptr %a107
  br i1 %ld116, label %when_then117, label %when_end118
logic_next111:
  %ld113 = load i64, ptr %a106
  %call114 = call i32 @axm_cmp_i64(i64 %ld113, i64 0)
  %cmp115 = icmp eq i32 %call114, 0
  store i1 %cmp115, ptr %a107
  br label %logic_end108
logic_short112:
  store i1 false, ptr %a107
  br label %logic_end108
when_then117:
  call void @axm_trap(ptr @axm_str_193)
  unreachable
when_end118:
  %call119 = call ptr @axm_vec_new(i64 0)
  store ptr %call119, ptr %a120
  %ld121 = load ptr, ptr %a2
  %call122 = call i64 @axm_vec_len(ptr %ld121)
  %call123 = call ptr @axm_range(i64 0, i64 %call122, i64 1)
  store ptr %call123, ptr %a124
  %call125 = call i64 @axm_vec_len(ptr %call123)
  store i64 0, ptr %a126
  br label %iter_hdr127
iter_hdr127:
  %ld130 = load i64, ptr %a126
  %cmp131 = icmp slt i64 %ld130, %call125
  br i1 %cmp131, label %iter_body128, label %iter_exit129
iter_body128:
  %ld132 = load ptr, ptr %a124
  %call133 = call i64 @axm_vec_at(ptr %ld132, i64 %ld130)
  store i64 %call133, ptr %a134
  %ld135 = load ptr, ptr %a2
  %ld136 = load i64, ptr %a134
  %call137 = call i64 @axm_vec_at(ptr %ld135, i64 %ld136)
  store i64 %call137, ptr %a138
  %ld139 = load i64, ptr %a138
  %cmp140 = icmp eq i64 %ld139, -1
  br i1 %cmp140, label %then141, label %else142
iter_exit129:
  %ld150 = load ptr, ptr %a120
  %call151 = call i64 @axm_fn_tensor_shape_size(ptr %ld150)
  store i64 %call151, ptr %a152
  %ld153 = load i64, ptr %a152
  %ld154 = load i64, ptr %a9
  %cmp155 = icmp eq i64 %ld153, %ld154
  %bin156 = xor i1 %cmp155, true
  br i1 %bin156, label %when_then157, label %when_end158
then141:
  %ld144 = load ptr, ptr %a120
  %ld145 = load i64, ptr %a106
  call void @axm_vec_push(ptr %ld144, i64 %ld145)
  br label %ifend143
else142:
  %ld146 = load ptr, ptr %a120
  %ld147 = load i64, ptr %a138
  call void @axm_vec_push(ptr %ld146, i64 %ld147)
  br label %ifend143
ifend143:
  %ld148 = load i64, ptr %a126
  %bin149 = add i64 %ld148, 1
  store i64 %bin149, ptr %a126
  br label %iter_hdr127
when_then157:
  %ld159 = load i64, ptr %a9
  %ld160 = load i64, ptr %a152
  %call161 = call ptr @axm_vec_new(i64 0)
  %call162 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call162, i64 %ld159)
  %call163 = call ptr @axm_sb_finish(ptr %call162)
  %cast164 = ptrtoint ptr %call163 to i64
  call void @axm_vec_push(ptr %call161, i64 %cast164)
  %call165 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call165, i64 %ld160)
  %call166 = call ptr @axm_sb_finish(ptr %call165)
  %cast167 = ptrtoint ptr %call166 to i64
  call void @axm_vec_push(ptr %call161, i64 %cast167)
  %call168 = call ptr @axm_fmt(ptr @axm_str_194, ptr %call161)
  call void @axm_trap(ptr %call168)
  unreachable
when_end158:
  %ld169 = load ptr, ptr %a1
  %call170 = call i64 @axm_tuple_get(ptr %ld169, i64 1)
  %cast171 = inttoptr i64 %call170 to ptr
  store ptr %cast171, ptr %a172
  %ld173 = load ptr, ptr %a120
  %ld174 = load ptr, ptr %a172
  %ld175 = load ptr, ptr %a172
  %call176 = call i64 @axm_vec_len(ptr %ld175)
  %call177 = call ptr @axm_vec_slice(ptr %ld174, i64 0, i64 %call176)
  %call178 = call ptr @axm_tuple_new(i64 2)
  %cast179 = ptrtoint ptr %ld173 to i64
  call void @axm_tuple_set(ptr %call178, i64 0, i64 %cast179)
  %cast180 = ptrtoint ptr %call177 to i64
  call void @axm_tuple_set(ptr %call178, i64 1, i64 %cast180)
  ret ptr %call178
}


define internal ptr @axm_fn_tensor_f16_reduce_sum(ptr %p0) {
entry:
  %a52 = alloca float
  %a49 = alloca float
  %a33 = alloca float
  %a28 = alloca float
  %a27 = alloca i64
  %a18 = alloca ptr
  %a9 = alloca i1
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld11 = load i64, ptr %a8
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp eq i32 %call12, 2
  br i1 %cmp13, label %logic_next14, label %logic_short15
logic_end10:
  %ld17 = load i1, ptr %a9
  br i1 %ld17, label %then19, label %else20
logic_next14:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call16, ptr %a9
  br label %logic_end10
logic_short15:
  store i1 false, ptr %a9
  br label %logic_end10
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f16_reduce(i64 0, ptr %ld22)
  %call24 = call i64 @axm_vec_at(ptr %call23, i64 0)
  %cast25 = trunc i64 %call24 to i16
  %call26 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast25)
  store ptr %call26, ptr %a18
  br label %ifend21
else20:
  store i64 0, ptr %a27
  store float 0.0, ptr %a28
  br label %loop_header29
ifend21:
  %ld57 = load ptr, ptr %a18
  ret ptr %ld57
loop_header29:
  %ld30 = load i64, ptr %a27
  %ld31 = load i64, ptr %a8
  %cmp32 = icmp eq i64 %ld30, %ld31
  br i1 %cmp32, label %then34, label %else35
then34:
  %ld37 = load float, ptr %a28
  store float %ld37, ptr %a33
  br label %ifend36
else35:
  %ld38 = load i64, ptr %a27
  %bin39 = add i64 %ld38, 1
  %ld40 = load float, ptr %a28
  %ld41 = load ptr, ptr %a5
  %ld42 = load i64, ptr %a27
  %call43 = call i64 @axm_vec_at(ptr %ld41, i64 %ld42)
  %cast44 = trunc i64 %call43 to i16
  %call45 = call double @axm_fn_f16_decode(i16 %cast44)
  %cast46 = fptrunc double %call45 to float
  %bin47 = fadd float %ld40, %cast46
  store i64 %bin39, ptr %a27
  store float %bin47, ptr %a28
  br label %loop_header29
ifend36:
  %ld48 = load float, ptr %a33
  store float %ld48, ptr %a49
  br label %loop_exit50
loop_exit50:
  %ld51 = load float, ptr %a49
  store float %ld51, ptr %a52
  %ld53 = load float, ptr %a52
  %cast54 = fpext float %ld53 to double
  %call55 = call i16 @axm_fn_f16_encode(double %cast54)
  %call56 = call ptr @axm_fn_tensor_f16_scalar(i16 %call55)
  store ptr %call56, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f16_reduce_prod(ptr %p0) {
entry:
  %a52 = alloca float
  %a49 = alloca float
  %a33 = alloca float
  %a28 = alloca float
  %a27 = alloca i64
  %a18 = alloca ptr
  %a9 = alloca i1
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld11 = load i64, ptr %a8
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp eq i32 %call12, 2
  br i1 %cmp13, label %logic_next14, label %logic_short15
logic_end10:
  %ld17 = load i1, ptr %a9
  br i1 %ld17, label %then19, label %else20
logic_next14:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call16, ptr %a9
  br label %logic_end10
logic_short15:
  store i1 false, ptr %a9
  br label %logic_end10
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f16_reduce(i64 1, ptr %ld22)
  %call24 = call i64 @axm_vec_at(ptr %call23, i64 0)
  %cast25 = trunc i64 %call24 to i16
  %call26 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast25)
  store ptr %call26, ptr %a18
  br label %ifend21
else20:
  store i64 0, ptr %a27
  store float 1.0, ptr %a28
  br label %loop_header29
ifend21:
  %ld57 = load ptr, ptr %a18
  ret ptr %ld57
loop_header29:
  %ld30 = load i64, ptr %a27
  %ld31 = load i64, ptr %a8
  %cmp32 = icmp eq i64 %ld30, %ld31
  br i1 %cmp32, label %then34, label %else35
then34:
  %ld37 = load float, ptr %a28
  store float %ld37, ptr %a33
  br label %ifend36
else35:
  %ld38 = load i64, ptr %a27
  %bin39 = add i64 %ld38, 1
  %ld40 = load float, ptr %a28
  %ld41 = load ptr, ptr %a5
  %ld42 = load i64, ptr %a27
  %call43 = call i64 @axm_vec_at(ptr %ld41, i64 %ld42)
  %cast44 = trunc i64 %call43 to i16
  %call45 = call double @axm_fn_f16_decode(i16 %cast44)
  %cast46 = fptrunc double %call45 to float
  %bin47 = fmul float %ld40, %cast46
  store i64 %bin39, ptr %a27
  store float %bin47, ptr %a28
  br label %loop_header29
ifend36:
  %ld48 = load float, ptr %a33
  store float %ld48, ptr %a49
  br label %loop_exit50
loop_exit50:
  %ld51 = load float, ptr %a49
  store float %ld51, ptr %a52
  %ld53 = load float, ptr %a52
  %cast54 = fpext float %ld53 to double
  %call55 = call i16 @axm_fn_f16_encode(double %cast54)
  %call56 = call ptr @axm_fn_tensor_f16_scalar(i16 %call55)
  store ptr %call56, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f16_reduce_mean(ptr %p0) {
entry:
  %a48 = alloca float
  %a45 = alloca float
  %a29 = alloca float
  %a24 = alloca float
  %a23 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_195)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f16_reduce(i64 2, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = trunc i64 %call20 to i16
  %call22 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast21)
  store ptr %call22, ptr %a14
  br label %ifend17
else16:
  store i64 0, ptr %a23
  store float 0.0, ptr %a24
  br label %loop_header25
ifend17:
  %ld56 = load ptr, ptr %a14
  ret ptr %ld56
loop_header25:
  %ld26 = load i64, ptr %a23
  %ld27 = load i64, ptr %a8
  %cmp28 = icmp eq i64 %ld26, %ld27
  br i1 %cmp28, label %then30, label %else31
then30:
  %ld33 = load float, ptr %a24
  store float %ld33, ptr %a29
  br label %ifend32
else31:
  %ld34 = load i64, ptr %a23
  %bin35 = add i64 %ld34, 1
  %ld36 = load float, ptr %a24
  %ld37 = load ptr, ptr %a5
  %ld38 = load i64, ptr %a23
  %call39 = call i64 @axm_vec_at(ptr %ld37, i64 %ld38)
  %cast40 = trunc i64 %call39 to i16
  %call41 = call double @axm_fn_f16_decode(i16 %cast40)
  %cast42 = fptrunc double %call41 to float
  %bin43 = fadd float %ld36, %cast42
  store i64 %bin35, ptr %a23
  store float %bin43, ptr %a24
  br label %loop_header25
ifend32:
  %ld44 = load float, ptr %a29
  store float %ld44, ptr %a45
  br label %loop_exit46
loop_exit46:
  %ld47 = load float, ptr %a45
  store float %ld47, ptr %a48
  %ld49 = load float, ptr %a48
  %ld50 = load i64, ptr %a8
  %cast51 = sitofp i64 %ld50 to float
  %bin52 = fdiv float %ld49, %cast51
  %cast53 = fpext float %bin52 to double
  %call54 = call i16 @axm_fn_f16_encode(double %cast53)
  %call55 = call ptr @axm_fn_tensor_f16_scalar(i16 %call54)
  store ptr %call55, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f16_reduce_max(ptr %p0) {
entry:
  %a62 = alloca float
  %a59 = alloca float
  %a51 = alloca float
  %a45 = alloca float
  %a34 = alloca float
  %a29 = alloca float
  %a23 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_196)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f16_reduce(i64 3, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = trunc i64 %call20 to i16
  %call22 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast21)
  store ptr %call22, ptr %a14
  br label %ifend17
else16:
  store i64 1, ptr %a23
  %ld24 = load ptr, ptr %a5
  %call25 = call i64 @axm_vec_at(ptr %ld24, i64 0)
  %cast26 = trunc i64 %call25 to i16
  %call27 = call double @axm_fn_f16_decode(i16 %cast26)
  %cast28 = fptrunc double %call27 to float
  store float %cast28, ptr %a29
  br label %loop_header30
ifend17:
  %ld67 = load ptr, ptr %a14
  ret ptr %ld67
loop_header30:
  %ld31 = load i64, ptr %a23
  %ld32 = load i64, ptr %a8
  %cmp33 = icmp eq i64 %ld31, %ld32
  br i1 %cmp33, label %then35, label %else36
then35:
  %ld38 = load float, ptr %a29
  store float %ld38, ptr %a34
  br label %ifend37
else36:
  %ld39 = load ptr, ptr %a5
  %ld40 = load i64, ptr %a23
  %call41 = call i64 @axm_vec_at(ptr %ld39, i64 %ld40)
  %cast42 = trunc i64 %call41 to i16
  %call43 = call double @axm_fn_f16_decode(i16 %cast42)
  %cast44 = fptrunc double %call43 to float
  store float %cast44, ptr %a45
  %ld46 = load i64, ptr %a23
  %bin47 = add i64 %ld46, 1
  %ld48 = load float, ptr %a45
  %ld49 = load float, ptr %a29
  %cmp50 = fcmp ogt float %ld48, %ld49
  br i1 %cmp50, label %then52, label %else53
ifend37:
  %ld58 = load float, ptr %a34
  store float %ld58, ptr %a59
  br label %loop_exit60
then52:
  %ld55 = load float, ptr %a45
  store float %ld55, ptr %a51
  br label %ifend54
else53:
  %ld56 = load float, ptr %a29
  store float %ld56, ptr %a51
  br label %ifend54
ifend54:
  %ld57 = load float, ptr %a51
  store i64 %bin47, ptr %a23
  store float %ld57, ptr %a29
  br label %loop_header30
loop_exit60:
  %ld61 = load float, ptr %a59
  store float %ld61, ptr %a62
  %ld63 = load float, ptr %a62
  %cast64 = fpext float %ld63 to double
  %call65 = call i16 @axm_fn_f16_encode(double %cast64)
  %call66 = call ptr @axm_fn_tensor_f16_scalar(i16 %call65)
  store ptr %call66, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f16_reduce_min(ptr %p0) {
entry:
  %a62 = alloca float
  %a59 = alloca float
  %a51 = alloca float
  %a45 = alloca float
  %a34 = alloca float
  %a29 = alloca float
  %a23 = alloca i64
  %a14 = alloca ptr
  %a8 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  %ld9 = load i64, ptr %a8
  %cmp10 = icmp eq i64 %ld9, 0
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap(ptr @axm_str_197)
  unreachable
when_end12:
  %call13 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a5
  %call19 = call ptr @axm_fn_cuda_f16_reduce(i64 4, ptr %ld18)
  %call20 = call i64 @axm_vec_at(ptr %call19, i64 0)
  %cast21 = trunc i64 %call20 to i16
  %call22 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast21)
  store ptr %call22, ptr %a14
  br label %ifend17
else16:
  store i64 1, ptr %a23
  %ld24 = load ptr, ptr %a5
  %call25 = call i64 @axm_vec_at(ptr %ld24, i64 0)
  %cast26 = trunc i64 %call25 to i16
  %call27 = call double @axm_fn_f16_decode(i16 %cast26)
  %cast28 = fptrunc double %call27 to float
  store float %cast28, ptr %a29
  br label %loop_header30
ifend17:
  %ld67 = load ptr, ptr %a14
  ret ptr %ld67
loop_header30:
  %ld31 = load i64, ptr %a23
  %ld32 = load i64, ptr %a8
  %cmp33 = icmp eq i64 %ld31, %ld32
  br i1 %cmp33, label %then35, label %else36
then35:
  %ld38 = load float, ptr %a29
  store float %ld38, ptr %a34
  br label %ifend37
else36:
  %ld39 = load ptr, ptr %a5
  %ld40 = load i64, ptr %a23
  %call41 = call i64 @axm_vec_at(ptr %ld39, i64 %ld40)
  %cast42 = trunc i64 %call41 to i16
  %call43 = call double @axm_fn_f16_decode(i16 %cast42)
  %cast44 = fptrunc double %call43 to float
  store float %cast44, ptr %a45
  %ld46 = load i64, ptr %a23
  %bin47 = add i64 %ld46, 1
  %ld48 = load float, ptr %a45
  %ld49 = load float, ptr %a29
  %cmp50 = fcmp olt float %ld48, %ld49
  br i1 %cmp50, label %then52, label %else53
ifend37:
  %ld58 = load float, ptr %a34
  store float %ld58, ptr %a59
  br label %loop_exit60
then52:
  %ld55 = load float, ptr %a45
  store float %ld55, ptr %a51
  br label %ifend54
else53:
  %ld56 = load float, ptr %a29
  store float %ld56, ptr %a51
  br label %ifend54
ifend54:
  %ld57 = load float, ptr %a51
  store i64 %bin47, ptr %a23
  store float %ld57, ptr %a29
  br label %loop_header30
loop_exit60:
  %ld61 = load float, ptr %a59
  store float %ld61, ptr %a62
  %ld63 = load float, ptr %a62
  %cast64 = fpext float %ld63 to double
  %call65 = call i16 @axm_fn_f16_encode(double %cast64)
  %call66 = call ptr @axm_fn_tensor_f16_scalar(i16 %call65)
  store ptr %call66, ptr %a14
  br label %ifend17
}


define internal ptr @axm_fn_tensor_f16_axis_sum(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a252 = alloca float
  %a249 = alloca float
  %a246 = alloca float
  %a224 = alloca float
  %a219 = alloca float
  %a218 = alloca i64
  %a217 = alloca i64
  %a211 = alloca i64
  %a201 = alloca i64
  %a189 = alloca i64
  %a181 = alloca i64
  %a179 = alloca ptr
  %a174 = alloca ptr
  %a160 = alloca i64
  %a154 = alloca ptr
  %a145 = alloca i1
  %a135 = alloca i1
  %a134 = alloca i64
  %a130 = alloca i64
  %a127 = alloca i64
  %a114 = alloca i64
  %a109 = alloca i64
  %a108 = alloca i64
  %a107 = alloca i64
  %a104 = alloca i64
  %a91 = alloca i64
  %a86 = alloca i64
  %a85 = alloca i64
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a32 = alloca i1
  %a31 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i1
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i1 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load i64, ptr %a14
  %cmp16 = icmp eq i64 %ld15, 0
  br i1 %cmp16, label %when_then17, label %when_end18
when_then17:
  call void @axm_trap(ptr @axm_str_198)
  unreachable
when_end18:
  %ld19 = load i64, ptr %a2
  %call20 = call i32 @axm_cmp_i64(i64 %ld19, i64 0)
  %cmp21 = icmp eq i32 %call20, 0
  br i1 %cmp21, label %then23, label %else24
then23:
  %ld26 = load i64, ptr %a2
  %ld27 = load i64, ptr %a14
  %bin28 = add i64 %ld26, %ld27
  store i64 %bin28, ptr %a22
  br label %ifend25
else24:
  %ld29 = load i64, ptr %a2
  store i64 %ld29, ptr %a22
  br label %ifend25
ifend25:
  %ld30 = load i64, ptr %a22
  store i64 %ld30, ptr %a31
  %ld34 = load i64, ptr %a31
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %logic_short38, label %logic_next37
logic_end33:
  %ld43 = load i1, ptr %a32
  br i1 %ld43, label %when_then44, label %when_end45
logic_next37:
  %ld39 = load i64, ptr %a31
  %ld40 = load i64, ptr %a14
  %call41 = call i32 @axm_cmp_i64(i64 %ld39, i64 %ld40)
  %cmp42 = icmp ne i32 %call41, 0
  store i1 %cmp42, ptr %a32
  br label %logic_end33
logic_short38:
  store i1 true, ptr %a32
  br label %logic_end33
when_then44:
  %ld46 = load i64, ptr %a2
  %ld47 = load i64, ptr %a14
  %call48 = call ptr @axm_vec_new(i64 0)
  %call49 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call49, i64 %ld46)
  %call50 = call ptr @axm_sb_finish(ptr %call49)
  %cast51 = ptrtoint ptr %call50 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast51)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld47)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast54)
  %call55 = call ptr @axm_fmt(ptr @axm_str_199, ptr %call48)
  call void @axm_trap(ptr %call55)
  unreachable
when_end45:
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a14
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load i64, ptr %a70
  %ld72 = load i64, ptr %a31
  %cmp73 = icmp eq i64 %ld71, %ld72
  %bin74 = xor i1 %cmp73, true
  br i1 %bin74, label %when_then75, label %when_end76
iter_exit65:
  %ld83 = load i64, ptr %a31
  %bin84 = add i64 %ld83, 1
  store i64 %bin84, ptr %a85
  store i64 1, ptr %a86
  br label %loop_header87
when_then75:
  %ld77 = load ptr, ptr %a57
  %ld78 = load ptr, ptr %a7
  %ld79 = load i64, ptr %a70
  %call80 = call i64 @axm_vec_at(ptr %ld78, i64 %ld79)
  call void @axm_vec_push(ptr %ld77, i64 %call80)
  br label %when_end76
when_end76:
  %ld81 = load i64, ptr %a62
  %bin82 = add i64 %ld81, 1
  store i64 %bin82, ptr %a62
  br label %iter_hdr63
loop_header87:
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a14
  %cmp90 = icmp eq i64 %ld88, %ld89
  br i1 %cmp90, label %then92, label %else93
then92:
  %ld95 = load i64, ptr %a86
  store i64 %ld95, ptr %a91
  br label %ifend94
else93:
  %ld96 = load i64, ptr %a85
  %bin97 = add i64 %ld96, 1
  %ld98 = load i64, ptr %a86
  %ld99 = load ptr, ptr %a7
  %ld100 = load i64, ptr %a85
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  %bin102 = mul i64 %ld98, %call101
  store i64 %bin97, ptr %a85
  store i64 %bin102, ptr %a86
  br label %loop_header87
ifend94:
  %ld103 = load i64, ptr %a91
  store i64 %ld103, ptr %a104
  br label %loop_exit105
loop_exit105:
  %ld106 = load i64, ptr %a104
  store i64 %ld106, ptr %a107
  store i64 0, ptr %a108
  store i64 1, ptr %a109
  br label %loop_header110
loop_header110:
  %ld111 = load i64, ptr %a108
  %ld112 = load i64, ptr %a31
  %cmp113 = icmp eq i64 %ld111, %ld112
  br i1 %cmp113, label %then115, label %else116
then115:
  %ld118 = load i64, ptr %a109
  store i64 %ld118, ptr %a114
  br label %ifend117
else116:
  %ld119 = load i64, ptr %a108
  %bin120 = add i64 %ld119, 1
  %ld121 = load i64, ptr %a109
  %ld122 = load ptr, ptr %a7
  %ld123 = load i64, ptr %a108
  %call124 = call i64 @axm_vec_at(ptr %ld122, i64 %ld123)
  %bin125 = mul i64 %ld121, %call124
  store i64 %bin120, ptr %a108
  store i64 %bin125, ptr %a109
  br label %loop_header110
ifend117:
  %ld126 = load i64, ptr %a114
  store i64 %ld126, ptr %a127
  br label %loop_exit128
loop_exit128:
  %ld129 = load i64, ptr %a127
  store i64 %ld129, ptr %a130
  %ld131 = load ptr, ptr %a7
  %ld132 = load i64, ptr %a31
  %call133 = call i64 @axm_vec_at(ptr %ld131, i64 %ld132)
  store i64 %call133, ptr %a134
  %ld137 = load i1, ptr %a3
  br i1 %ld137, label %logic_next138, label %logic_short139
logic_end136:
  %ld142 = load i1, ptr %a135
  br i1 %ld142, label %when_then143, label %when_end144
logic_next138:
  %ld140 = load i64, ptr %a134
  %cmp141 = icmp eq i64 %ld140, 0
  store i1 %cmp141, ptr %a135
  br label %logic_end136
logic_short139:
  store i1 false, ptr %a135
  br label %logic_end136
when_then143:
  call void @axm_trap(ptr @axm_str_200)
  unreachable
when_end144:
  %ld147 = load i64, ptr %a134
  %call148 = call i32 @axm_cmp_i64(i64 %ld147, i64 0)
  %cmp149 = icmp eq i32 %call148, 2
  br i1 %cmp149, label %logic_next150, label %logic_short151
logic_end146:
  %ld153 = load i1, ptr %a145
  br i1 %ld153, label %then155, label %else156
logic_next150:
  %call152 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call152, ptr %a145
  br label %logic_end146
logic_short151:
  store i1 false, ptr %a145
  br label %logic_end146
then155:
  %ld158 = load ptr, ptr %a57
  %ld159 = load i1, ptr %a3
  br i1 %ld159, label %then161, label %else162
else156:
  %call173 = call ptr @axm_vec_new(i64 0)
  store ptr %call173, ptr %a174
  %ld175 = load i64, ptr %a130
  %ld176 = load i64, ptr %a107
  %bin177 = mul i64 %ld175, %ld176
  %call178 = call ptr @axm_range(i64 0, i64 %bin177, i64 1)
  store ptr %call178, ptr %a179
  %call180 = call i64 @axm_vec_len(ptr %call178)
  store i64 0, ptr %a181
  br label %iter_hdr182
ifend157:
  %ld272 = load ptr, ptr %a154
  ret ptr %ld272
then161:
  store i64 1, ptr %a160
  br label %ifend163
else162:
  store i64 0, ptr %a160
  br label %ifend163
ifend163:
  %ld164 = load i64, ptr %a160
  %ld165 = load ptr, ptr %a11
  %ld166 = load i64, ptr %a130
  %ld167 = load i64, ptr %a107
  %ld168 = load i64, ptr %a134
  %call169 = call ptr @axm_fn_cuda_f16_axis(i64 %ld164, ptr %ld165, i64 %ld166, i64 %ld167, i64 %ld168)
  %call170 = call ptr @axm_tuple_new(i64 2)
  %cast171 = ptrtoint ptr %ld158 to i64
  call void @axm_tuple_set(ptr %call170, i64 0, i64 %cast171)
  %cast172 = ptrtoint ptr %call169 to i64
  call void @axm_tuple_set(ptr %call170, i64 1, i64 %cast172)
  store ptr %call170, ptr %a154
  br label %ifend157
iter_hdr182:
  %ld185 = load i64, ptr %a181
  %cmp186 = icmp slt i64 %ld185, %call180
  br i1 %cmp186, label %iter_body183, label %iter_exit184
iter_body183:
  %ld187 = load ptr, ptr %a179
  %call188 = call i64 @axm_vec_at(ptr %ld187, i64 %ld185)
  store i64 %call188, ptr %a189
  %ld190 = load i64, ptr %a189
  %ld191 = load i64, ptr %a107
  %bin192 = srem i64 %ld190, %ld191
  %cmp193 = icmp slt i64 %ld191, 0
  %bin194 = sub i64 0, %ld191
  %sel195 = select i1 %cmp193, i64 %bin194, i64 %ld191
  %cmp196 = icmp slt i64 %bin192, 0
  %bin197 = add i64 %bin192, %sel195
  %sel198 = select i1 %cmp196, i64 %bin197, i64 %bin192
  %bin199 = sub i64 %ld190, %sel198
  %bin200 = sdiv i64 %bin199, %ld191
  store i64 %bin200, ptr %a201
  %ld202 = load i64, ptr %a189
  %ld203 = load i64, ptr %a107
  %bin204 = srem i64 %ld202, %ld203
  %cmp205 = icmp slt i64 %ld203, 0
  %bin206 = sub i64 0, %ld203
  %sel207 = select i1 %cmp205, i64 %bin206, i64 %ld203
  %cmp208 = icmp slt i64 %bin204, 0
  %bin209 = add i64 %bin204, %sel207
  %sel210 = select i1 %cmp208, i64 %bin209, i64 %bin204
  store i64 %sel210, ptr %a211
  %ld212 = load i64, ptr %a201
  %ld213 = load i64, ptr %a134
  %bin214 = mul i64 %ld212, %ld213
  %ld215 = load i64, ptr %a107
  %bin216 = mul i64 %bin214, %ld215
  store i64 %bin216, ptr %a217
  store i64 0, ptr %a218
  store float 0.0, ptr %a219
  br label %loop_header220
iter_exit184:
  %ld267 = load ptr, ptr %a57
  %ld268 = load ptr, ptr %a174
  %call269 = call ptr @axm_tuple_new(i64 2)
  %cast270 = ptrtoint ptr %ld267 to i64
  call void @axm_tuple_set(ptr %call269, i64 0, i64 %cast270)
  %cast271 = ptrtoint ptr %ld268 to i64
  call void @axm_tuple_set(ptr %call269, i64 1, i64 %cast271)
  store ptr %call269, ptr %a154
  br label %ifend157
loop_header220:
  %ld221 = load i64, ptr %a218
  %ld222 = load i64, ptr %a134
  %cmp223 = icmp eq i64 %ld221, %ld222
  br i1 %cmp223, label %then225, label %else226
then225:
  %ld228 = load float, ptr %a219
  store float %ld228, ptr %a224
  br label %ifend227
else226:
  %ld229 = load i64, ptr %a218
  %bin230 = add i64 %ld229, 1
  %ld231 = load float, ptr %a219
  %ld232 = load ptr, ptr %a11
  %ld233 = load i64, ptr %a217
  %ld234 = load i64, ptr %a211
  %bin235 = add i64 %ld233, %ld234
  %ld236 = load i64, ptr %a218
  %ld237 = load i64, ptr %a107
  %bin238 = mul i64 %ld236, %ld237
  %bin239 = add i64 %bin235, %bin238
  %call240 = call i64 @axm_vec_at(ptr %ld232, i64 %bin239)
  %cast241 = trunc i64 %call240 to i16
  %call242 = call double @axm_fn_f16_decode(i16 %cast241)
  %cast243 = fptrunc double %call242 to float
  %bin244 = fadd float %ld231, %cast243
  store i64 %bin230, ptr %a218
  store float %bin244, ptr %a219
  br label %loop_header220
ifend227:
  %ld245 = load float, ptr %a224
  store float %ld245, ptr %a246
  br label %loop_exit247
loop_exit247:
  %ld248 = load float, ptr %a246
  store float %ld248, ptr %a249
  %ld250 = load ptr, ptr %a174
  %ld251 = load i1, ptr %a3
  br i1 %ld251, label %then253, label %else254
then253:
  %ld256 = load float, ptr %a249
  %ld257 = load i64, ptr %a134
  %cast258 = sitofp i64 %ld257 to float
  %bin259 = fdiv float %ld256, %cast258
  store float %bin259, ptr %a252
  br label %ifend255
else254:
  %ld260 = load float, ptr %a249
  store float %ld260, ptr %a252
  br label %ifend255
ifend255:
  %ld261 = load float, ptr %a252
  %cast262 = fpext float %ld261 to double
  %call263 = call i16 @axm_fn_f16_encode(double %cast262)
  %cast264 = sext i16 %call263 to i64
  call void @axm_vec_push(ptr %ld250, i64 %cast264)
  %ld265 = load i64, ptr %a181
  %bin266 = add i64 %ld265, 1
  store i64 %bin266, ptr %a181
  br label %iter_hdr182
}


define internal ptr @axm_fn_tensor_f16_axis_extreme(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a268 = alloca float
  %a265 = alloca float
  %a256 = alloca float
  %a246 = alloca float
  %a239 = alloca float
  %a235 = alloca float
  %a218 = alloca float
  %a213 = alloca float
  %a204 = alloca i64
  %a203 = alloca i64
  %a197 = alloca i64
  %a187 = alloca i64
  %a175 = alloca i64
  %a167 = alloca i64
  %a165 = alloca ptr
  %a160 = alloca ptr
  %a146 = alloca i64
  %a140 = alloca ptr
  %a134 = alloca i64
  %a130 = alloca i64
  %a127 = alloca i64
  %a114 = alloca i64
  %a109 = alloca i64
  %a108 = alloca i64
  %a107 = alloca i64
  %a104 = alloca i64
  %a91 = alloca i64
  %a86 = alloca i64
  %a85 = alloca i64
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a57 = alloca ptr
  %a32 = alloca i1
  %a31 = alloca i64
  %a22 = alloca i64
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i1
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i1 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load i64, ptr %a14
  %cmp16 = icmp eq i64 %ld15, 0
  br i1 %cmp16, label %when_then17, label %when_end18
when_then17:
  call void @axm_trap(ptr @axm_str_198)
  unreachable
when_end18:
  %ld19 = load i64, ptr %a2
  %call20 = call i32 @axm_cmp_i64(i64 %ld19, i64 0)
  %cmp21 = icmp eq i32 %call20, 0
  br i1 %cmp21, label %then23, label %else24
then23:
  %ld26 = load i64, ptr %a2
  %ld27 = load i64, ptr %a14
  %bin28 = add i64 %ld26, %ld27
  store i64 %bin28, ptr %a22
  br label %ifend25
else24:
  %ld29 = load i64, ptr %a2
  store i64 %ld29, ptr %a22
  br label %ifend25
ifend25:
  %ld30 = load i64, ptr %a22
  store i64 %ld30, ptr %a31
  %ld34 = load i64, ptr %a31
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %logic_short38, label %logic_next37
logic_end33:
  %ld43 = load i1, ptr %a32
  br i1 %ld43, label %when_then44, label %when_end45
logic_next37:
  %ld39 = load i64, ptr %a31
  %ld40 = load i64, ptr %a14
  %call41 = call i32 @axm_cmp_i64(i64 %ld39, i64 %ld40)
  %cmp42 = icmp ne i32 %call41, 0
  store i1 %cmp42, ptr %a32
  br label %logic_end33
logic_short38:
  store i1 true, ptr %a32
  br label %logic_end33
when_then44:
  %ld46 = load i64, ptr %a2
  %ld47 = load i64, ptr %a14
  %call48 = call ptr @axm_vec_new(i64 0)
  %call49 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call49, i64 %ld46)
  %call50 = call ptr @axm_sb_finish(ptr %call49)
  %cast51 = ptrtoint ptr %call50 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast51)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld47)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call48, i64 %cast54)
  %call55 = call ptr @axm_fmt(ptr @axm_str_199, ptr %call48)
  call void @axm_trap(ptr %call55)
  unreachable
when_end45:
  %call56 = call ptr @axm_vec_new(i64 0)
  store ptr %call56, ptr %a57
  %ld58 = load i64, ptr %a14
  %call59 = call ptr @axm_range(i64 0, i64 %ld58, i64 1)
  store ptr %call59, ptr %a60
  %call61 = call i64 @axm_vec_len(ptr %call59)
  store i64 0, ptr %a62
  br label %iter_hdr63
iter_hdr63:
  %ld66 = load i64, ptr %a62
  %cmp67 = icmp slt i64 %ld66, %call61
  br i1 %cmp67, label %iter_body64, label %iter_exit65
iter_body64:
  %ld68 = load ptr, ptr %a60
  %call69 = call i64 @axm_vec_at(ptr %ld68, i64 %ld66)
  store i64 %call69, ptr %a70
  %ld71 = load i64, ptr %a70
  %ld72 = load i64, ptr %a31
  %cmp73 = icmp eq i64 %ld71, %ld72
  %bin74 = xor i1 %cmp73, true
  br i1 %bin74, label %when_then75, label %when_end76
iter_exit65:
  %ld83 = load i64, ptr %a31
  %bin84 = add i64 %ld83, 1
  store i64 %bin84, ptr %a85
  store i64 1, ptr %a86
  br label %loop_header87
when_then75:
  %ld77 = load ptr, ptr %a57
  %ld78 = load ptr, ptr %a7
  %ld79 = load i64, ptr %a70
  %call80 = call i64 @axm_vec_at(ptr %ld78, i64 %ld79)
  call void @axm_vec_push(ptr %ld77, i64 %call80)
  br label %when_end76
when_end76:
  %ld81 = load i64, ptr %a62
  %bin82 = add i64 %ld81, 1
  store i64 %bin82, ptr %a62
  br label %iter_hdr63
loop_header87:
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a14
  %cmp90 = icmp eq i64 %ld88, %ld89
  br i1 %cmp90, label %then92, label %else93
then92:
  %ld95 = load i64, ptr %a86
  store i64 %ld95, ptr %a91
  br label %ifend94
else93:
  %ld96 = load i64, ptr %a85
  %bin97 = add i64 %ld96, 1
  %ld98 = load i64, ptr %a86
  %ld99 = load ptr, ptr %a7
  %ld100 = load i64, ptr %a85
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  %bin102 = mul i64 %ld98, %call101
  store i64 %bin97, ptr %a85
  store i64 %bin102, ptr %a86
  br label %loop_header87
ifend94:
  %ld103 = load i64, ptr %a91
  store i64 %ld103, ptr %a104
  br label %loop_exit105
loop_exit105:
  %ld106 = load i64, ptr %a104
  store i64 %ld106, ptr %a107
  store i64 0, ptr %a108
  store i64 1, ptr %a109
  br label %loop_header110
loop_header110:
  %ld111 = load i64, ptr %a108
  %ld112 = load i64, ptr %a31
  %cmp113 = icmp eq i64 %ld111, %ld112
  br i1 %cmp113, label %then115, label %else116
then115:
  %ld118 = load i64, ptr %a109
  store i64 %ld118, ptr %a114
  br label %ifend117
else116:
  %ld119 = load i64, ptr %a108
  %bin120 = add i64 %ld119, 1
  %ld121 = load i64, ptr %a109
  %ld122 = load ptr, ptr %a7
  %ld123 = load i64, ptr %a108
  %call124 = call i64 @axm_vec_at(ptr %ld122, i64 %ld123)
  %bin125 = mul i64 %ld121, %call124
  store i64 %bin120, ptr %a108
  store i64 %bin125, ptr %a109
  br label %loop_header110
ifend117:
  %ld126 = load i64, ptr %a114
  store i64 %ld126, ptr %a127
  br label %loop_exit128
loop_exit128:
  %ld129 = load i64, ptr %a127
  store i64 %ld129, ptr %a130
  %ld131 = load ptr, ptr %a7
  %ld132 = load i64, ptr %a31
  %call133 = call i64 @axm_vec_at(ptr %ld131, i64 %ld132)
  store i64 %call133, ptr %a134
  %ld135 = load i64, ptr %a134
  %cmp136 = icmp eq i64 %ld135, 0
  br i1 %cmp136, label %when_then137, label %when_end138
when_then137:
  call void @axm_trap(ptr @axm_str_201)
  unreachable
when_end138:
  %call139 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call139, label %then141, label %else142
then141:
  %ld144 = load ptr, ptr %a57
  %ld145 = load i1, ptr %a3
  br i1 %ld145, label %then147, label %else148
else142:
  %call159 = call ptr @axm_vec_new(i64 0)
  store ptr %call159, ptr %a160
  %ld161 = load i64, ptr %a130
  %ld162 = load i64, ptr %a107
  %bin163 = mul i64 %ld161, %ld162
  %call164 = call ptr @axm_range(i64 0, i64 %bin163, i64 1)
  store ptr %call164, ptr %a165
  %call166 = call i64 @axm_vec_len(ptr %call164)
  store i64 0, ptr %a167
  br label %iter_hdr168
ifend143:
  %ld281 = load ptr, ptr %a140
  ret ptr %ld281
then147:
  store i64 2, ptr %a146
  br label %ifend149
else148:
  store i64 3, ptr %a146
  br label %ifend149
ifend149:
  %ld150 = load i64, ptr %a146
  %ld151 = load ptr, ptr %a11
  %ld152 = load i64, ptr %a130
  %ld153 = load i64, ptr %a107
  %ld154 = load i64, ptr %a134
  %call155 = call ptr @axm_fn_cuda_f16_axis(i64 %ld150, ptr %ld151, i64 %ld152, i64 %ld153, i64 %ld154)
  %call156 = call ptr @axm_tuple_new(i64 2)
  %cast157 = ptrtoint ptr %ld144 to i64
  call void @axm_tuple_set(ptr %call156, i64 0, i64 %cast157)
  %cast158 = ptrtoint ptr %call155 to i64
  call void @axm_tuple_set(ptr %call156, i64 1, i64 %cast158)
  store ptr %call156, ptr %a140
  br label %ifend143
iter_hdr168:
  %ld171 = load i64, ptr %a167
  %cmp172 = icmp slt i64 %ld171, %call166
  br i1 %cmp172, label %iter_body169, label %iter_exit170
iter_body169:
  %ld173 = load ptr, ptr %a165
  %call174 = call i64 @axm_vec_at(ptr %ld173, i64 %ld171)
  store i64 %call174, ptr %a175
  %ld176 = load i64, ptr %a175
  %ld177 = load i64, ptr %a107
  %bin178 = srem i64 %ld176, %ld177
  %cmp179 = icmp slt i64 %ld177, 0
  %bin180 = sub i64 0, %ld177
  %sel181 = select i1 %cmp179, i64 %bin180, i64 %ld177
  %cmp182 = icmp slt i64 %bin178, 0
  %bin183 = add i64 %bin178, %sel181
  %sel184 = select i1 %cmp182, i64 %bin183, i64 %bin178
  %bin185 = sub i64 %ld176, %sel184
  %bin186 = sdiv i64 %bin185, %ld177
  store i64 %bin186, ptr %a187
  %ld188 = load i64, ptr %a175
  %ld189 = load i64, ptr %a107
  %bin190 = srem i64 %ld188, %ld189
  %cmp191 = icmp slt i64 %ld189, 0
  %bin192 = sub i64 0, %ld189
  %sel193 = select i1 %cmp191, i64 %bin192, i64 %ld189
  %cmp194 = icmp slt i64 %bin190, 0
  %bin195 = add i64 %bin190, %sel193
  %sel196 = select i1 %cmp194, i64 %bin195, i64 %bin190
  store i64 %sel196, ptr %a197
  %ld198 = load i64, ptr %a187
  %ld199 = load i64, ptr %a134
  %bin200 = mul i64 %ld198, %ld199
  %ld201 = load i64, ptr %a107
  %bin202 = mul i64 %bin200, %ld201
  store i64 %bin202, ptr %a203
  store i64 1, ptr %a204
  %ld205 = load ptr, ptr %a11
  %ld206 = load i64, ptr %a203
  %ld207 = load i64, ptr %a197
  %bin208 = add i64 %ld206, %ld207
  %call209 = call i64 @axm_vec_at(ptr %ld205, i64 %bin208)
  %cast210 = trunc i64 %call209 to i16
  %call211 = call double @axm_fn_f16_decode(i16 %cast210)
  %cast212 = fptrunc double %call211 to float
  store float %cast212, ptr %a213
  br label %loop_header214
iter_exit170:
  %ld276 = load ptr, ptr %a57
  %ld277 = load ptr, ptr %a160
  %call278 = call ptr @axm_tuple_new(i64 2)
  %cast279 = ptrtoint ptr %ld276 to i64
  call void @axm_tuple_set(ptr %call278, i64 0, i64 %cast279)
  %cast280 = ptrtoint ptr %ld277 to i64
  call void @axm_tuple_set(ptr %call278, i64 1, i64 %cast280)
  store ptr %call278, ptr %a140
  br label %ifend143
loop_header214:
  %ld215 = load i64, ptr %a204
  %ld216 = load i64, ptr %a134
  %cmp217 = icmp eq i64 %ld215, %ld216
  br i1 %cmp217, label %then219, label %else220
then219:
  %ld222 = load float, ptr %a213
  store float %ld222, ptr %a218
  br label %ifend221
else220:
  %ld223 = load ptr, ptr %a11
  %ld224 = load i64, ptr %a203
  %ld225 = load i64, ptr %a197
  %bin226 = add i64 %ld224, %ld225
  %ld227 = load i64, ptr %a204
  %ld228 = load i64, ptr %a107
  %bin229 = mul i64 %ld227, %ld228
  %bin230 = add i64 %bin226, %bin229
  %call231 = call i64 @axm_vec_at(ptr %ld223, i64 %bin230)
  %cast232 = trunc i64 %call231 to i16
  %call233 = call double @axm_fn_f16_decode(i16 %cast232)
  %cast234 = fptrunc double %call233 to float
  store float %cast234, ptr %a235
  %ld236 = load i64, ptr %a204
  %bin237 = add i64 %ld236, 1
  %ld238 = load i1, ptr %a3
  br i1 %ld238, label %then240, label %else241
ifend221:
  %ld264 = load float, ptr %a218
  store float %ld264, ptr %a265
  br label %loop_exit266
then240:
  %ld243 = load float, ptr %a235
  %ld244 = load float, ptr %a213
  %cmp245 = fcmp ogt float %ld243, %ld244
  br i1 %cmp245, label %then247, label %else248
else241:
  %ld253 = load float, ptr %a235
  %ld254 = load float, ptr %a213
  %cmp255 = fcmp olt float %ld253, %ld254
  br i1 %cmp255, label %then257, label %else258
ifend242:
  %ld263 = load float, ptr %a239
  store i64 %bin237, ptr %a204
  store float %ld263, ptr %a213
  br label %loop_header214
then247:
  %ld250 = load float, ptr %a235
  store float %ld250, ptr %a246
  br label %ifend249
else248:
  %ld251 = load float, ptr %a213
  store float %ld251, ptr %a246
  br label %ifend249
ifend249:
  %ld252 = load float, ptr %a246
  store float %ld252, ptr %a239
  br label %ifend242
then257:
  %ld260 = load float, ptr %a235
  store float %ld260, ptr %a256
  br label %ifend259
else258:
  %ld261 = load float, ptr %a213
  store float %ld261, ptr %a256
  br label %ifend259
ifend259:
  %ld262 = load float, ptr %a256
  store float %ld262, ptr %a239
  br label %ifend242
loop_exit266:
  %ld267 = load float, ptr %a265
  store float %ld267, ptr %a268
  %ld269 = load ptr, ptr %a160
  %ld270 = load float, ptr %a268
  %cast271 = fpext float %ld270 to double
  %call272 = call i16 @axm_fn_f16_encode(double %cast271)
  %cast273 = sext i16 %call272 to i64
  call void @axm_vec_push(ptr %ld269, i64 %cast273)
  %ld274 = load i64, ptr %a167
  %bin275 = add i64 %ld274, 1
  store i64 %bin275, ptr %a167
  br label %iter_hdr168
}


define internal ptr @axm_fn_tensor_f16_softmax(ptr %p0) {
entry:
  %a185 = alloca float
  %a171 = alloca i64
  %a163 = alloca i64
  %a161 = alloca ptr
  %a158 = alloca float
  %a155 = alloca float
  %a132 = alloca float
  %a127 = alloca float
  %a126 = alloca i64
  %a125 = alloca float
  %a122 = alloca float
  %a114 = alloca float
  %a108 = alloca float
  %a95 = alloca float
  %a90 = alloca float
  %a83 = alloca i64
  %a82 = alloca i64
  %a78 = alloca i64
  %a70 = alloca i64
  %a68 = alloca ptr
  %a65 = alloca ptr
  %a51 = alloca ptr
  %a45 = alloca i64
  %a30 = alloca i64
  %a17 = alloca i64
  %a12 = alloca i64
  %a9 = alloca ptr
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 0)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 1)
  %cast8 = inttoptr i64 %call7 to ptr
  store ptr %cast8, ptr %a9
  %ld10 = load ptr, ptr %a5
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load ptr, ptr %a1
  %call14 = call i64 @axm_tuple_get(ptr %ld13, i64 1)
  %cast15 = inttoptr i64 %call14 to ptr
  %call16 = call i64 @axm_vec_len(ptr %cast15)
  store i64 %call16, ptr %a17
  %ld18 = load i64, ptr %a12
  %cmp19 = icmp eq i64 %ld18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap(ptr @axm_str_202)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a17
  %cmp23 = icmp eq i64 %ld22, 0
  br i1 %cmp23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap(ptr @axm_str_203)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a5
  %ld27 = load i64, ptr %a12
  %bin28 = sub i64 %ld27, 1
  %call29 = call i64 @axm_vec_at(ptr %ld26, i64 %bin28)
  store i64 %call29, ptr %a30
  %ld31 = load i64, ptr %a17
  %ld32 = load ptr, ptr %a5
  %ld33 = load i64, ptr %a12
  %bin34 = sub i64 %ld33, 1
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %bin34)
  %bin36 = srem i64 %ld31, %call35
  %cmp37 = icmp slt i64 %call35, 0
  %bin38 = sub i64 0, %call35
  %sel39 = select i1 %cmp37, i64 %bin38, i64 %call35
  %cmp40 = icmp slt i64 %bin36, 0
  %bin41 = add i64 %bin36, %sel39
  %sel42 = select i1 %cmp40, i64 %bin41, i64 %bin36
  %bin43 = sub i64 %ld31, %sel42
  %bin44 = sdiv i64 %bin43, %call35
  store i64 %bin44, ptr %a45
  %ld46 = load i64, ptr %a30
  %cmp47 = icmp eq i64 %ld46, 0
  br i1 %cmp47, label %when_then48, label %when_end49
when_then48:
  call void @axm_trap(ptr @axm_str_204)
  unreachable
when_end49:
  %call50 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call50, label %then52, label %else53
then52:
  %ld55 = load ptr, ptr %a5
  %call56 = call ptr @axm_fn_tensor_shape_copy(ptr %ld55)
  %ld57 = load ptr, ptr %a9
  %ld58 = load i64, ptr %a45
  %ld59 = load i64, ptr %a30
  %call60 = call ptr @axm_fn_cuda_f16_softmax(ptr %ld57, i64 %ld58, i64 %ld59)
  %call61 = call ptr @axm_tuple_new(i64 2)
  %cast62 = ptrtoint ptr %call56 to i64
  call void @axm_tuple_set(ptr %call61, i64 0, i64 %cast62)
  %cast63 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call61, i64 1, i64 %cast63)
  store ptr %call61, ptr %a51
  br label %ifend54
else53:
  %call64 = call ptr @axm_vec_new(i64 0)
  store ptr %call64, ptr %a65
  %ld66 = load i64, ptr %a45
  %call67 = call ptr @axm_range(i64 0, i64 %ld66, i64 1)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_vec_len(ptr %call67)
  store i64 0, ptr %a70
  br label %iter_hdr71
ifend54:
  %ld203 = load ptr, ptr %a51
  ret ptr %ld203
iter_hdr71:
  %ld74 = load i64, ptr %a70
  %cmp75 = icmp slt i64 %ld74, %call69
  br i1 %cmp75, label %iter_body72, label %iter_exit73
iter_body72:
  %ld76 = load ptr, ptr %a68
  %call77 = call i64 @axm_vec_at(ptr %ld76, i64 %ld74)
  store i64 %call77, ptr %a78
  %ld79 = load i64, ptr %a78
  %ld80 = load i64, ptr %a30
  %bin81 = mul i64 %ld79, %ld80
  store i64 %bin81, ptr %a82
  store i64 1, ptr %a83
  %ld84 = load ptr, ptr %a9
  %ld85 = load i64, ptr %a82
  %call86 = call i64 @axm_vec_at(ptr %ld84, i64 %ld85)
  %cast87 = trunc i64 %call86 to i16
  %call88 = call double @axm_fn_f16_decode(i16 %cast87)
  %cast89 = fptrunc double %call88 to float
  store float %cast89, ptr %a90
  br label %loop_header91
iter_exit73:
  %ld197 = load ptr, ptr %a5
  %call198 = call ptr @axm_fn_tensor_shape_copy(ptr %ld197)
  %ld199 = load ptr, ptr %a65
  %call200 = call ptr @axm_tuple_new(i64 2)
  %cast201 = ptrtoint ptr %call198 to i64
  call void @axm_tuple_set(ptr %call200, i64 0, i64 %cast201)
  %cast202 = ptrtoint ptr %ld199 to i64
  call void @axm_tuple_set(ptr %call200, i64 1, i64 %cast202)
  store ptr %call200, ptr %a51
  br label %ifend54
loop_header91:
  %ld92 = load i64, ptr %a83
  %ld93 = load i64, ptr %a30
  %cmp94 = icmp eq i64 %ld92, %ld93
  br i1 %cmp94, label %then96, label %else97
then96:
  %ld99 = load float, ptr %a90
  store float %ld99, ptr %a95
  br label %ifend98
else97:
  %ld100 = load ptr, ptr %a9
  %ld101 = load i64, ptr %a82
  %ld102 = load i64, ptr %a83
  %bin103 = add i64 %ld101, %ld102
  %call104 = call i64 @axm_vec_at(ptr %ld100, i64 %bin103)
  %cast105 = trunc i64 %call104 to i16
  %call106 = call double @axm_fn_f16_decode(i16 %cast105)
  %cast107 = fptrunc double %call106 to float
  store float %cast107, ptr %a108
  %ld109 = load i64, ptr %a83
  %bin110 = add i64 %ld109, 1
  %ld111 = load float, ptr %a108
  %ld112 = load float, ptr %a90
  %cmp113 = fcmp ogt float %ld111, %ld112
  br i1 %cmp113, label %then115, label %else116
ifend98:
  %ld121 = load float, ptr %a95
  store float %ld121, ptr %a122
  br label %loop_exit123
then115:
  %ld118 = load float, ptr %a108
  store float %ld118, ptr %a114
  br label %ifend117
else116:
  %ld119 = load float, ptr %a90
  store float %ld119, ptr %a114
  br label %ifend117
ifend117:
  %ld120 = load float, ptr %a114
  store i64 %bin110, ptr %a83
  store float %ld120, ptr %a90
  br label %loop_header91
loop_exit123:
  %ld124 = load float, ptr %a122
  store float %ld124, ptr %a125
  store i64 0, ptr %a126
  store float 0.0, ptr %a127
  br label %loop_header128
loop_header128:
  %ld129 = load i64, ptr %a126
  %ld130 = load i64, ptr %a30
  %cmp131 = icmp eq i64 %ld129, %ld130
  br i1 %cmp131, label %then133, label %else134
then133:
  %ld136 = load float, ptr %a127
  store float %ld136, ptr %a132
  br label %ifend135
else134:
  %ld137 = load i64, ptr %a126
  %bin138 = add i64 %ld137, 1
  %ld139 = load float, ptr %a127
  %ld140 = load ptr, ptr %a9
  %ld141 = load i64, ptr %a82
  %ld142 = load i64, ptr %a126
  %bin143 = add i64 %ld141, %ld142
  %call144 = call i64 @axm_vec_at(ptr %ld140, i64 %bin143)
  %cast145 = trunc i64 %call144 to i16
  %call146 = call double @axm_fn_f16_decode(i16 %cast145)
  %cast147 = fptrunc double %call146 to float
  %ld148 = load float, ptr %a125
  %bin149 = fsub float %cast147, %ld148
  %cast150 = fpext float %bin149 to double
  %call151 = call double @axm_exp_f64(double %cast150)
  %cast152 = fptrunc double %call151 to float
  %bin153 = fadd float %ld139, %cast152
  store i64 %bin138, ptr %a126
  store float %bin153, ptr %a127
  br label %loop_header128
ifend135:
  %ld154 = load float, ptr %a132
  store float %ld154, ptr %a155
  br label %loop_exit156
loop_exit156:
  %ld157 = load float, ptr %a155
  store float %ld157, ptr %a158
  %ld159 = load i64, ptr %a30
  %call160 = call ptr @axm_range(i64 0, i64 %ld159, i64 1)
  store ptr %call160, ptr %a161
  %call162 = call i64 @axm_vec_len(ptr %call160)
  store i64 0, ptr %a163
  br label %iter_hdr164
iter_hdr164:
  %ld167 = load i64, ptr %a163
  %cmp168 = icmp slt i64 %ld167, %call162
  br i1 %cmp168, label %iter_body165, label %iter_exit166
iter_body165:
  %ld169 = load ptr, ptr %a161
  %call170 = call i64 @axm_vec_at(ptr %ld169, i64 %ld167)
  store i64 %call170, ptr %a171
  %ld172 = load ptr, ptr %a9
  %ld173 = load i64, ptr %a82
  %ld174 = load i64, ptr %a171
  %bin175 = add i64 %ld173, %ld174
  %call176 = call i64 @axm_vec_at(ptr %ld172, i64 %bin175)
  %cast177 = trunc i64 %call176 to i16
  %call178 = call double @axm_fn_f16_decode(i16 %cast177)
  %cast179 = fptrunc double %call178 to float
  %ld180 = load float, ptr %a125
  %bin181 = fsub float %cast179, %ld180
  %cast182 = fpext float %bin181 to double
  %call183 = call double @axm_exp_f64(double %cast182)
  %cast184 = fptrunc double %call183 to float
  store float %cast184, ptr %a185
  %ld186 = load ptr, ptr %a65
  %ld187 = load float, ptr %a185
  %ld188 = load float, ptr %a158
  %bin189 = fdiv float %ld187, %ld188
  %cast190 = fpext float %bin189 to double
  %call191 = call i16 @axm_fn_f16_encode(double %cast190)
  %cast192 = sext i16 %call191 to i64
  call void @axm_vec_push(ptr %ld186, i64 %cast192)
  %ld193 = load i64, ptr %a163
  %bin194 = add i64 %ld193, 1
  store i64 %bin194, ptr %a163
  br label %iter_hdr164
iter_exit166:
  %ld195 = load i64, ptr %a70
  %bin196 = add i64 %ld195, 1
  store i64 %bin196, ptr %a70
  br label %iter_hdr71
}


define internal ptr @axm_fn_tensor_f16_slice(ptr %p0, ptr %p1, ptr %p2) {
entry:
  %a156 = alloca ptr
  %a146 = alloca i64
  %a130 = alloca ptr
  %a125 = alloca i64
  %a124 = alloca ptr
  %a122 = alloca i64
  %a119 = alloca ptr
  %a116 = alloca i64
  %a113 = alloca i64
  %a96 = alloca i64
  %a91 = alloca i64
  %a90 = alloca i64
  %a61 = alloca i1
  %a60 = alloca i64
  %a56 = alloca i64
  %a52 = alloca i64
  %a48 = alloca i64
  %a40 = alloca i64
  %a38 = alloca ptr
  %a35 = alloca ptr
  %a33 = alloca ptr
  %a31 = alloca ptr
  %a14 = alloca i64
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %ld17 = load i64, ptr %a14
  %cmp18 = icmp eq i64 %call16, %ld17
  %bin19 = xor i1 %cmp18, true
  br i1 %bin19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap(ptr @axm_str_205)
  unreachable
when_end21:
  %ld22 = load ptr, ptr %a3
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %ld24 = load i64, ptr %a14
  %cmp25 = icmp eq i64 %call23, %ld24
  %bin26 = xor i1 %cmp25, true
  br i1 %bin26, label %when_then27, label %when_end28
when_then27:
  call void @axm_trap(ptr @axm_str_206)
  unreachable
when_end28:
  %ld29 = load ptr, ptr %a7
  %call30 = call ptr @axm_fn_tensor_shape_strides(ptr %ld29)
  store ptr %call30, ptr %a31
  %call32 = call ptr @axm_vec_new(i64 0)
  store ptr %call32, ptr %a33
  %call34 = call ptr @axm_vec_new(i64 0)
  store ptr %call34, ptr %a35
  %ld36 = load i64, ptr %a14
  %call37 = call ptr @axm_range(i64 0, i64 %ld36, i64 1)
  store ptr %call37, ptr %a38
  %call39 = call i64 @axm_vec_len(ptr %call37)
  store i64 0, ptr %a40
  br label %iter_hdr41
iter_hdr41:
  %ld44 = load i64, ptr %a40
  %cmp45 = icmp slt i64 %ld44, %call39
  br i1 %cmp45, label %iter_body42, label %iter_exit43
iter_body42:
  %ld46 = load ptr, ptr %a38
  %call47 = call i64 @axm_vec_at(ptr %ld46, i64 %ld44)
  store i64 %call47, ptr %a48
  %ld49 = load ptr, ptr %a2
  %ld50 = load i64, ptr %a48
  %call51 = call i64 @axm_vec_at(ptr %ld49, i64 %ld50)
  store i64 %call51, ptr %a52
  %ld53 = load ptr, ptr %a3
  %ld54 = load i64, ptr %a48
  %call55 = call i64 @axm_vec_at(ptr %ld53, i64 %ld54)
  store i64 %call55, ptr %a56
  %ld57 = load ptr, ptr %a7
  %ld58 = load i64, ptr %a48
  %call59 = call i64 @axm_vec_at(ptr %ld57, i64 %ld58)
  store i64 %call59, ptr %a60
  %ld63 = load i64, ptr %a52
  %call64 = call i32 @axm_cmp_i64(i64 %ld63, i64 0)
  %cmp65 = icmp eq i32 %call64, 0
  br i1 %cmp65, label %logic_short67, label %logic_next66
iter_exit43:
  store i64 0, ptr %a90
  store i64 0, ptr %a91
  br label %loop_header92
logic_end62:
  %ld79 = load i1, ptr %a61
  br i1 %ld79, label %when_then80, label %when_end81
logic_next66:
  %ld68 = load i64, ptr %a56
  %call69 = call i32 @axm_cmp_i64(i64 %ld68, i64 0)
  %cmp70 = icmp eq i32 %call69, 0
  br i1 %cmp70, label %logic_short72, label %logic_next71
logic_short67:
  store i1 true, ptr %a61
  br label %logic_end62
logic_next71:
  %ld73 = load i64, ptr %a52
  %ld74 = load i64, ptr %a56
  %bin75 = add i64 %ld73, %ld74
  %ld76 = load i64, ptr %a60
  %call77 = call i32 @axm_cmp_i64(i64 %bin75, i64 %ld76)
  %cmp78 = icmp eq i32 %call77, 2
  store i1 %cmp78, ptr %a61
  br label %logic_end62
logic_short72:
  store i1 true, ptr %a61
  br label %logic_end62
when_then80:
  call void @axm_trap(ptr @axm_str_207)
  unreachable
when_end81:
  %ld82 = load ptr, ptr %a33
  %ld83 = load i64, ptr %a56
  call void @axm_vec_push(ptr %ld82, i64 %ld83)
  %ld84 = load ptr, ptr %a35
  %ld85 = load ptr, ptr %a31
  %ld86 = load i64, ptr %a48
  %call87 = call i64 @axm_vec_at(ptr %ld85, i64 %ld86)
  call void @axm_vec_push(ptr %ld84, i64 %call87)
  %ld88 = load i64, ptr %a40
  %bin89 = add i64 %ld88, 1
  store i64 %bin89, ptr %a40
  br label %iter_hdr41
loop_header92:
  %ld93 = load i64, ptr %a90
  %ld94 = load i64, ptr %a14
  %cmp95 = icmp eq i64 %ld93, %ld94
  br i1 %cmp95, label %then97, label %else98
then97:
  %ld100 = load i64, ptr %a91
  store i64 %ld100, ptr %a96
  br label %ifend99
else98:
  %ld101 = load i64, ptr %a90
  %bin102 = add i64 %ld101, 1
  %ld103 = load i64, ptr %a91
  %ld104 = load ptr, ptr %a2
  %ld105 = load i64, ptr %a90
  %call106 = call i64 @axm_vec_at(ptr %ld104, i64 %ld105)
  %ld107 = load ptr, ptr %a31
  %ld108 = load i64, ptr %a90
  %call109 = call i64 @axm_vec_at(ptr %ld107, i64 %ld108)
  %bin110 = mul i64 %call106, %call109
  %bin111 = add i64 %ld103, %bin110
  store i64 %bin102, ptr %a90
  store i64 %bin111, ptr %a91
  br label %loop_header92
ifend99:
  %ld112 = load i64, ptr %a96
  store i64 %ld112, ptr %a113
  br label %loop_exit114
loop_exit114:
  %ld115 = load i64, ptr %a113
  store i64 %ld115, ptr %a116
  %ld117 = load ptr, ptr %a33
  %call118 = call ptr @axm_fn_tensor_shape_strides(ptr %ld117)
  store ptr %call118, ptr %a119
  %ld120 = load ptr, ptr %a33
  %call121 = call i64 @axm_fn_tensor_shape_size(ptr %ld120)
  store i64 %call121, ptr %a122
  %call123 = call ptr @axm_vec_new(i64 0)
  store ptr %call123, ptr %a124
  store i64 0, ptr %a125
  br label %loop_header126
loop_header126:
  %ld127 = load i64, ptr %a125
  %ld128 = load i64, ptr %a122
  %cmp129 = icmp eq i64 %ld127, %ld128
  br i1 %cmp129, label %then131, label %else132
then131:
  %ld134 = load ptr, ptr %a33
  %ld135 = load ptr, ptr %a124
  %call136 = call ptr @axm_tuple_new(i64 2)
  %cast137 = ptrtoint ptr %ld134 to i64
  call void @axm_tuple_set(ptr %call136, i64 0, i64 %cast137)
  %cast138 = ptrtoint ptr %ld135 to i64
  call void @axm_tuple_set(ptr %call136, i64 1, i64 %cast138)
  store ptr %call136, ptr %a130
  br label %ifend133
else132:
  %ld139 = load i64, ptr %a116
  %ld140 = load ptr, ptr %a35
  %ld141 = load ptr, ptr %a33
  %ld142 = load ptr, ptr %a119
  %ld143 = load i64, ptr %a125
  %call144 = call i64 @axm_fn_tensor_flat_offset(ptr %ld140, ptr %ld141, ptr %ld142, i64 %ld143)
  %bin145 = add i64 %ld139, %call144
  store i64 %bin145, ptr %a146
  %ld147 = load ptr, ptr %a124
  %ld148 = load ptr, ptr %a11
  %ld149 = load i64, ptr %a146
  %call150 = call i64 @axm_vec_at(ptr %ld148, i64 %ld149)
  %cast151 = trunc i64 %call150 to i16
  %cast152 = sext i16 %cast151 to i64
  call void @axm_vec_push(ptr %ld147, i64 %cast152)
  %ld153 = load i64, ptr %a125
  %bin154 = add i64 %ld153, 1
  store i64 %bin154, ptr %a125
  br label %loop_header126
ifend133:
  %ld155 = load ptr, ptr %a130
  store ptr %ld155, ptr %a156
  br label %loop_exit157
loop_exit157:
  %ld158 = load ptr, ptr %a156
  ret ptr %ld158
}


define internal ptr @axm_fn_tensor_f16_row(ptr %p0, i64 %p1) {
entry:
  %a65 = alloca i64
  %a57 = alloca i64
  %a55 = alloca ptr
  %a49 = alloca ptr
  %a47 = alloca ptr
  %a45 = alloca ptr
  %a30 = alloca i1
  %a29 = alloca i64
  %a20 = alloca i64
  %a16 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %cmp11 = icmp eq i64 %ld10, 0
  br i1 %cmp11, label %when_then12, label %when_end13
when_then12:
  call void @axm_trap(ptr @axm_str_208)
  unreachable
when_end13:
  %ld14 = load ptr, ptr %a6
  %call15 = call i64 @axm_vec_at(ptr %ld14, i64 0)
  store i64 %call15, ptr %a16
  %ld17 = load i64, ptr %a2
  %call18 = call i32 @axm_cmp_i64(i64 %ld17, i64 0)
  %cmp19 = icmp eq i32 %call18, 0
  br i1 %cmp19, label %then21, label %else22
then21:
  %ld24 = load i64, ptr %a2
  %ld25 = load i64, ptr %a16
  %bin26 = add i64 %ld24, %ld25
  store i64 %bin26, ptr %a20
  br label %ifend23
else22:
  %ld27 = load i64, ptr %a2
  store i64 %ld27, ptr %a20
  br label %ifend23
ifend23:
  %ld28 = load i64, ptr %a20
  store i64 %ld28, ptr %a29
  %ld32 = load i64, ptr %a29
  %call33 = call i32 @axm_cmp_i64(i64 %ld32, i64 0)
  %cmp34 = icmp eq i32 %call33, 0
  br i1 %cmp34, label %logic_short36, label %logic_next35
logic_end31:
  %ld41 = load i1, ptr %a30
  br i1 %ld41, label %when_then42, label %when_end43
logic_next35:
  %ld37 = load i64, ptr %a29
  %ld38 = load i64, ptr %a16
  %call39 = call i32 @axm_cmp_i64(i64 %ld37, i64 %ld38)
  %cmp40 = icmp ne i32 %call39, 0
  store i1 %cmp40, ptr %a30
  br label %logic_end31
logic_short36:
  store i1 true, ptr %a30
  br label %logic_end31
when_then42:
  call void @axm_trap(ptr @axm_str_209)
  unreachable
when_end43:
  %call44 = call ptr @axm_vec_new(i64 0)
  store ptr %call44, ptr %a45
  %call46 = call ptr @axm_vec_new(i64 0)
  store ptr %call46, ptr %a47
  %call48 = call ptr @axm_vec_new(i64 0)
  store ptr %call48, ptr %a49
  %ld50 = load ptr, ptr %a45
  %ld51 = load i64, ptr %a29
  call void @axm_vec_push(ptr %ld50, i64 %ld51)
  %ld52 = load ptr, ptr %a47
  call void @axm_vec_push(ptr %ld52, i64 1)
  %ld53 = load i64, ptr %a9
  %call54 = call ptr @axm_range(i64 1, i64 %ld53, i64 1)
  store ptr %call54, ptr %a55
  %call56 = call i64 @axm_vec_len(ptr %call54)
  store i64 0, ptr %a57
  br label %iter_hdr58
iter_hdr58:
  %ld61 = load i64, ptr %a57
  %cmp62 = icmp slt i64 %ld61, %call56
  br i1 %cmp62, label %iter_body59, label %iter_exit60
iter_body59:
  %ld63 = load ptr, ptr %a55
  %call64 = call i64 @axm_vec_at(ptr %ld63, i64 %ld61)
  store i64 %call64, ptr %a65
  %ld66 = load ptr, ptr %a45
  call void @axm_vec_push(ptr %ld66, i64 0)
  %ld67 = load ptr, ptr %a47
  %ld68 = load ptr, ptr %a6
  %ld69 = load i64, ptr %a65
  %call70 = call i64 @axm_vec_at(ptr %ld68, i64 %ld69)
  call void @axm_vec_push(ptr %ld67, i64 %call70)
  %ld71 = load ptr, ptr %a49
  %ld72 = load ptr, ptr %a6
  %ld73 = load i64, ptr %a65
  %call74 = call i64 @axm_vec_at(ptr %ld72, i64 %ld73)
  call void @axm_vec_push(ptr %ld71, i64 %call74)
  %ld75 = load i64, ptr %a57
  %bin76 = add i64 %ld75, 1
  store i64 %bin76, ptr %a57
  br label %iter_hdr58
iter_exit60:
  %ld77 = load ptr, ptr %a1
  %ld78 = load ptr, ptr %a45
  %ld79 = load ptr, ptr %a47
  %call80 = call ptr @axm_fn_tensor_f16_slice(ptr %ld77, ptr %ld78, ptr %ld79)
  %ld81 = load ptr, ptr %a49
  %call82 = call ptr @axm_fn_tensor_f16_reshape(ptr %call80, ptr %ld81)
  ret ptr %call82
}


define internal i16 @axm_fn_tensor_f16_at(ptr %p0, ptr %p1) {
entry:
  %a79 = alloca i64
  %a76 = alloca i64
  %a52 = alloca i1
  %a51 = alloca i64
  %a42 = alloca i64
  %a38 = alloca i64
  %a34 = alloca i64
  %a26 = alloca i64
  %a21 = alloca i64
  %a20 = alloca i64
  %a19 = alloca ptr
  %a9 = alloca i64
  %a6 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  store ptr %cast5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a2
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  %ld12 = load i64, ptr %a9
  %cmp13 = icmp eq i64 %call11, %ld12
  %bin14 = xor i1 %cmp13, true
  br i1 %bin14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap(ptr @axm_str_210)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a6
  %call18 = call ptr @axm_fn_tensor_shape_strides(ptr %ld17)
  store ptr %call18, ptr %a19
  store i64 0, ptr %a20
  store i64 0, ptr %a21
  br label %loop_header22
loop_header22:
  %ld23 = load i64, ptr %a20
  %ld24 = load i64, ptr %a9
  %cmp25 = icmp eq i64 %ld23, %ld24
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a21
  store i64 %ld30, ptr %a26
  br label %ifend29
else28:
  %ld31 = load ptr, ptr %a6
  %ld32 = load i64, ptr %a20
  %call33 = call i64 @axm_vec_at(ptr %ld31, i64 %ld32)
  store i64 %call33, ptr %a34
  %ld35 = load ptr, ptr %a2
  %ld36 = load i64, ptr %a20
  %call37 = call i64 @axm_vec_at(ptr %ld35, i64 %ld36)
  store i64 %call37, ptr %a38
  %ld39 = load i64, ptr %a38
  %call40 = call i32 @axm_cmp_i64(i64 %ld39, i64 0)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %then43, label %else44
ifend29:
  %ld75 = load i64, ptr %a26
  store i64 %ld75, ptr %a76
  br label %loop_exit77
then43:
  %ld46 = load i64, ptr %a38
  %ld47 = load i64, ptr %a34
  %bin48 = add i64 %ld46, %ld47
  store i64 %bin48, ptr %a42
  br label %ifend45
else44:
  %ld49 = load i64, ptr %a38
  store i64 %ld49, ptr %a42
  br label %ifend45
ifend45:
  %ld50 = load i64, ptr %a42
  store i64 %ld50, ptr %a51
  %ld54 = load i64, ptr %a51
  %call55 = call i32 @axm_cmp_i64(i64 %ld54, i64 0)
  %cmp56 = icmp eq i32 %call55, 0
  br i1 %cmp56, label %logic_short58, label %logic_next57
logic_end53:
  %ld63 = load i1, ptr %a52
  br i1 %ld63, label %when_then64, label %when_end65
logic_next57:
  %ld59 = load i64, ptr %a51
  %ld60 = load i64, ptr %a34
  %call61 = call i32 @axm_cmp_i64(i64 %ld59, i64 %ld60)
  %cmp62 = icmp ne i32 %call61, 0
  store i1 %cmp62, ptr %a52
  br label %logic_end53
logic_short58:
  store i1 true, ptr %a52
  br label %logic_end53
when_then64:
  call void @axm_trap(ptr @axm_str_211)
  unreachable
when_end65:
  %ld66 = load i64, ptr %a20
  %bin67 = add i64 %ld66, 1
  %ld68 = load i64, ptr %a21
  %ld69 = load i64, ptr %a51
  %ld70 = load ptr, ptr %a19
  %ld71 = load i64, ptr %a20
  %call72 = call i64 @axm_vec_at(ptr %ld70, i64 %ld71)
  %bin73 = mul i64 %ld69, %call72
  %bin74 = add i64 %ld68, %bin73
  store i64 %bin67, ptr %a20
  store i64 %bin74, ptr %a21
  br label %loop_header22
loop_exit77:
  %ld78 = load i64, ptr %a76
  store i64 %ld78, ptr %a79
  %ld80 = load ptr, ptr %a1
  %call81 = call i64 @axm_tuple_get(ptr %ld80, i64 1)
  %cast82 = inttoptr i64 %call81 to ptr
  %ld83 = load i64, ptr %a79
  %call84 = call i64 @axm_vec_at(ptr %cast82, i64 %ld83)
  %cast85 = trunc i64 %call84 to i16
  ret i16 %cast85
}


define internal ptr @axm_fn_tensor_f16_concat(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a232 = alloca ptr
  %a201 = alloca i16
  %a195 = alloca i64
  %a188 = alloca i64
  %a181 = alloca i64
  %a149 = alloca ptr
  %a144 = alloca i64
  %a143 = alloca ptr
  %a141 = alloca i64
  %a137 = alloca i64
  %a134 = alloca ptr
  %a131 = alloca ptr
  %a128 = alloca ptr
  %a109 = alloca i64
  %a86 = alloca i1
  %a85 = alloca i64
  %a77 = alloca i64
  %a75 = alloca ptr
  %a72 = alloca ptr
  %a47 = alloca i1
  %a46 = alloca i64
  %a37 = alloca i64
  %a22 = alloca i64
  %a19 = alloca ptr
  %a15 = alloca ptr
  %a11 = alloca ptr
  %a7 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 0)
  %cast6 = inttoptr i64 %call5 to ptr
  store ptr %cast6, ptr %a7
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  store ptr %cast10, ptr %a11
  %ld12 = load ptr, ptr %a1
  %call13 = call i64 @axm_tuple_get(ptr %ld12, i64 1)
  %cast14 = inttoptr i64 %call13 to ptr
  store ptr %cast14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_tuple_get(ptr %ld16, i64 1)
  %cast18 = inttoptr i64 %call17 to ptr
  store ptr %cast18, ptr %a19
  %ld20 = load ptr, ptr %a7
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  store i64 %call21, ptr %a22
  %ld23 = load i64, ptr %a22
  %ld24 = load ptr, ptr %a11
  %call25 = call i64 @axm_vec_len(ptr %ld24)
  %cmp26 = icmp eq i64 %ld23, %call25
  %bin27 = xor i1 %cmp26, true
  br i1 %bin27, label %when_then28, label %when_end29
when_then28:
  call void @axm_trap(ptr @axm_str_212)
  unreachable
when_end29:
  %ld30 = load i64, ptr %a22
  %cmp31 = icmp eq i64 %ld30, 0
  br i1 %cmp31, label %when_then32, label %when_end33
when_then32:
  call void @axm_trap(ptr @axm_str_213)
  unreachable
when_end33:
  %ld34 = load i64, ptr %a3
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp eq i32 %call35, 0
  br i1 %cmp36, label %then38, label %else39
then38:
  %ld41 = load i64, ptr %a3
  %ld42 = load i64, ptr %a22
  %bin43 = add i64 %ld41, %ld42
  store i64 %bin43, ptr %a37
  br label %ifend40
else39:
  %ld44 = load i64, ptr %a3
  store i64 %ld44, ptr %a37
  br label %ifend40
ifend40:
  %ld45 = load i64, ptr %a37
  store i64 %ld45, ptr %a46
  %ld49 = load i64, ptr %a46
  %call50 = call i32 @axm_cmp_i64(i64 %ld49, i64 0)
  %cmp51 = icmp eq i32 %call50, 0
  br i1 %cmp51, label %logic_short53, label %logic_next52
logic_end48:
  %ld58 = load i1, ptr %a47
  br i1 %ld58, label %when_then59, label %when_end60
logic_next52:
  %ld54 = load i64, ptr %a46
  %ld55 = load i64, ptr %a22
  %call56 = call i32 @axm_cmp_i64(i64 %ld54, i64 %ld55)
  %cmp57 = icmp ne i32 %call56, 0
  store i1 %cmp57, ptr %a47
  br label %logic_end48
logic_short53:
  store i1 true, ptr %a47
  br label %logic_end48
when_then59:
  %ld61 = load i64, ptr %a3
  %ld62 = load i64, ptr %a22
  %call63 = call ptr @axm_vec_new(i64 0)
  %call64 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call64, i64 %ld61)
  %call65 = call ptr @axm_sb_finish(ptr %call64)
  %cast66 = ptrtoint ptr %call65 to i64
  call void @axm_vec_push(ptr %call63, i64 %cast66)
  %call67 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call67, i64 %ld62)
  %call68 = call ptr @axm_sb_finish(ptr %call67)
  %cast69 = ptrtoint ptr %call68 to i64
  call void @axm_vec_push(ptr %call63, i64 %cast69)
  %call70 = call ptr @axm_fmt(ptr @axm_str_214, ptr %call63)
  call void @axm_trap(ptr %call70)
  unreachable
when_end60:
  %call71 = call ptr @axm_vec_new(i64 0)
  store ptr %call71, ptr %a72
  %ld73 = load i64, ptr %a22
  %call74 = call ptr @axm_range(i64 0, i64 %ld73, i64 1)
  store ptr %call74, ptr %a75
  %call76 = call i64 @axm_vec_len(ptr %call74)
  store i64 0, ptr %a77
  br label %iter_hdr78
iter_hdr78:
  %ld81 = load i64, ptr %a77
  %cmp82 = icmp slt i64 %ld81, %call76
  br i1 %cmp82, label %iter_body79, label %iter_exit80
iter_body79:
  %ld83 = load ptr, ptr %a75
  %call84 = call i64 @axm_vec_at(ptr %ld83, i64 %ld81)
  store i64 %call84, ptr %a85
  %ld88 = load i64, ptr %a85
  %ld89 = load i64, ptr %a46
  %cmp90 = icmp eq i64 %ld88, %ld89
  %bin91 = xor i1 %cmp90, true
  br i1 %bin91, label %logic_next92, label %logic_short93
iter_exit80:
  %ld126 = load ptr, ptr %a7
  %call127 = call ptr @axm_fn_tensor_shape_strides(ptr %ld126)
  store ptr %call127, ptr %a128
  %ld129 = load ptr, ptr %a11
  %call130 = call ptr @axm_fn_tensor_shape_strides(ptr %ld129)
  store ptr %call130, ptr %a131
  %ld132 = load ptr, ptr %a72
  %call133 = call ptr @axm_fn_tensor_shape_strides(ptr %ld132)
  store ptr %call133, ptr %a134
  %ld135 = load ptr, ptr %a72
  %call136 = call i64 @axm_fn_tensor_shape_size(ptr %ld135)
  store i64 %call136, ptr %a137
  %ld138 = load ptr, ptr %a7
  %ld139 = load i64, ptr %a46
  %call140 = call i64 @axm_vec_at(ptr %ld138, i64 %ld139)
  store i64 %call140, ptr %a141
  %call142 = call ptr @axm_vec_new(i64 0)
  store ptr %call142, ptr %a143
  store i64 0, ptr %a144
  br label %loop_header145
logic_end87:
  %ld102 = load i1, ptr %a86
  br i1 %ld102, label %when_then103, label %when_end104
logic_next92:
  %ld94 = load ptr, ptr %a7
  %ld95 = load i64, ptr %a85
  %call96 = call i64 @axm_vec_at(ptr %ld94, i64 %ld95)
  %ld97 = load ptr, ptr %a11
  %ld98 = load i64, ptr %a85
  %call99 = call i64 @axm_vec_at(ptr %ld97, i64 %ld98)
  %cmp100 = icmp eq i64 %call96, %call99
  %bin101 = xor i1 %cmp100, true
  store i1 %bin101, ptr %a86
  br label %logic_end87
logic_short93:
  store i1 false, ptr %a86
  br label %logic_end87
when_then103:
  call void @axm_trap(ptr @axm_str_215)
  unreachable
when_end104:
  %ld105 = load ptr, ptr %a72
  %ld106 = load i64, ptr %a85
  %ld107 = load i64, ptr %a46
  %cmp108 = icmp eq i64 %ld106, %ld107
  br i1 %cmp108, label %then110, label %else111
then110:
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a85
  %call115 = call i64 @axm_vec_at(ptr %ld113, i64 %ld114)
  %ld116 = load ptr, ptr %a11
  %ld117 = load i64, ptr %a85
  %call118 = call i64 @axm_vec_at(ptr %ld116, i64 %ld117)
  %bin119 = add i64 %call115, %call118
  store i64 %bin119, ptr %a109
  br label %ifend112
else111:
  %ld120 = load ptr, ptr %a7
  %ld121 = load i64, ptr %a85
  %call122 = call i64 @axm_vec_at(ptr %ld120, i64 %ld121)
  store i64 %call122, ptr %a109
  br label %ifend112
ifend112:
  %ld123 = load i64, ptr %a109
  call void @axm_vec_push(ptr %ld105, i64 %ld123)
  %ld124 = load i64, ptr %a77
  %bin125 = add i64 %ld124, 1
  store i64 %bin125, ptr %a77
  br label %iter_hdr78
loop_header145:
  %ld146 = load i64, ptr %a144
  %ld147 = load i64, ptr %a137
  %cmp148 = icmp eq i64 %ld146, %ld147
  br i1 %cmp148, label %then150, label %else151
then150:
  %ld153 = load ptr, ptr %a72
  %ld154 = load ptr, ptr %a143
  %call155 = call ptr @axm_tuple_new(i64 2)
  %cast156 = ptrtoint ptr %ld153 to i64
  call void @axm_tuple_set(ptr %call155, i64 0, i64 %cast156)
  %cast157 = ptrtoint ptr %ld154 to i64
  call void @axm_tuple_set(ptr %call155, i64 1, i64 %cast157)
  store ptr %call155, ptr %a149
  br label %ifend152
else151:
  %ld158 = load i64, ptr %a144
  %ld159 = load ptr, ptr %a134
  %ld160 = load i64, ptr %a46
  %call161 = call i64 @axm_vec_at(ptr %ld159, i64 %ld160)
  %bin162 = srem i64 %ld158, %call161
  %cmp163 = icmp slt i64 %call161, 0
  %bin164 = sub i64 0, %call161
  %sel165 = select i1 %cmp163, i64 %bin164, i64 %call161
  %cmp166 = icmp slt i64 %bin162, 0
  %bin167 = add i64 %bin162, %sel165
  %sel168 = select i1 %cmp166, i64 %bin167, i64 %bin162
  %bin169 = sub i64 %ld158, %sel168
  %bin170 = sdiv i64 %bin169, %call161
  %ld171 = load ptr, ptr %a72
  %ld172 = load i64, ptr %a46
  %call173 = call i64 @axm_vec_at(ptr %ld171, i64 %ld172)
  %bin174 = srem i64 %bin170, %call173
  %cmp175 = icmp slt i64 %call173, 0
  %bin176 = sub i64 0, %call173
  %sel177 = select i1 %cmp175, i64 %bin176, i64 %call173
  %cmp178 = icmp slt i64 %bin174, 0
  %bin179 = add i64 %bin174, %sel177
  %sel180 = select i1 %cmp178, i64 %bin179, i64 %bin174
  store i64 %sel180, ptr %a181
  %ld182 = load ptr, ptr %a128
  %ld183 = load ptr, ptr %a72
  %ld184 = load ptr, ptr %a134
  %ld185 = load i64, ptr %a144
  %ld186 = load i64, ptr %a46
  %call187 = call i64 @axm_fn_tensor_concat_base(ptr %ld182, ptr %ld183, ptr %ld184, i64 %ld185, i64 %ld186)
  store i64 %call187, ptr %a188
  %ld189 = load ptr, ptr %a131
  %ld190 = load ptr, ptr %a72
  %ld191 = load ptr, ptr %a134
  %ld192 = load i64, ptr %a144
  %ld193 = load i64, ptr %a46
  %call194 = call i64 @axm_fn_tensor_concat_base(ptr %ld189, ptr %ld190, ptr %ld191, i64 %ld192, i64 %ld193)
  store i64 %call194, ptr %a195
  %ld196 = load ptr, ptr %a143
  %ld197 = load i64, ptr %a181
  %ld198 = load i64, ptr %a141
  %call199 = call i32 @axm_cmp_i64(i64 %ld197, i64 %ld198)
  %cmp200 = icmp eq i32 %call199, 0
  br i1 %cmp200, label %then202, label %else203
ifend152:
  %ld231 = load ptr, ptr %a149
  store ptr %ld231, ptr %a232
  br label %loop_exit233
then202:
  %ld205 = load ptr, ptr %a15
  %ld206 = load i64, ptr %a188
  %ld207 = load i64, ptr %a181
  %ld208 = load ptr, ptr %a128
  %ld209 = load i64, ptr %a46
  %call210 = call i64 @axm_vec_at(ptr %ld208, i64 %ld209)
  %bin211 = mul i64 %ld207, %call210
  %bin212 = add i64 %ld206, %bin211
  %call213 = call i64 @axm_vec_at(ptr %ld205, i64 %bin212)
  %cast214 = trunc i64 %call213 to i16
  store i16 %cast214, ptr %a201
  br label %ifend204
else203:
  %ld215 = load ptr, ptr %a19
  %ld216 = load i64, ptr %a195
  %ld217 = load i64, ptr %a181
  %ld218 = load i64, ptr %a141
  %bin219 = sub i64 %ld217, %ld218
  %ld220 = load ptr, ptr %a131
  %ld221 = load i64, ptr %a46
  %call222 = call i64 @axm_vec_at(ptr %ld220, i64 %ld221)
  %bin223 = mul i64 %bin219, %call222
  %bin224 = add i64 %ld216, %bin223
  %call225 = call i64 @axm_vec_at(ptr %ld215, i64 %bin224)
  %cast226 = trunc i64 %call225 to i16
  store i16 %cast226, ptr %a201
  br label %ifend204
ifend204:
  %ld227 = load i16, ptr %a201
  %cast228 = sext i16 %ld227 to i64
  call void @axm_vec_push(ptr %ld196, i64 %cast228)
  %ld229 = load i64, ptr %a144
  %bin230 = add i64 %ld229, 1
  store i64 %bin230, ptr %a144
  br label %loop_header145
loop_exit233:
  %ld234 = load ptr, ptr %a232
  ret ptr %ld234
}


define internal i1 @axm_fn_tensor_f16_all_equal(ptr %p0, ptr %p1) {
entry:
  %a65 = alloca i1
  %a57 = alloca i1
  %a42 = alloca i1
  %a37 = alloca i64
  %a33 = alloca i1
  %a27 = alloca i64
  %a22 = alloca ptr
  %a18 = alloca ptr
  %a11 = alloca i1
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_tuple_get(ptr %ld3, i64 0)
  %cast5 = inttoptr i64 %call4 to ptr
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_tuple_get(ptr %ld6, i64 0)
  %cast8 = inttoptr i64 %call7 to ptr
  %call9 = call i1 @axm_fn_tensor_shape_equal(ptr %cast5, ptr %cast8)
  %bin10 = xor i1 %call9, true
  br i1 %bin10, label %then12, label %else13
then12:
  store i1 false, ptr %a11
  br label %ifend14
else13:
  %ld15 = load ptr, ptr %a1
  %call16 = call i64 @axm_tuple_get(ptr %ld15, i64 1)
  %cast17 = inttoptr i64 %call16 to ptr
  store ptr %cast17, ptr %a18
  %ld19 = load ptr, ptr %a2
  %call20 = call i64 @axm_tuple_get(ptr %ld19, i64 1)
  %cast21 = inttoptr i64 %call20 to ptr
  store ptr %cast21, ptr %a22
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 1)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call i64 @axm_vec_len(ptr %cast25)
  store i64 %call26, ptr %a27
  %ld28 = load i64, ptr %a27
  %ld29 = load ptr, ptr %a22
  %call30 = call i64 @axm_vec_len(ptr %ld29)
  %cmp31 = icmp eq i64 %ld28, %call30
  %bin32 = xor i1 %cmp31, true
  br i1 %bin32, label %then34, label %else35
ifend14:
  %ld69 = load i1, ptr %a11
  ret i1 %ld69
then34:
  store i1 false, ptr %a33
  br label %ifend36
else35:
  store i64 0, ptr %a37
  br label %loop_header38
ifend36:
  %ld68 = load i1, ptr %a33
  store i1 %ld68, ptr %a11
  br label %ifend14
loop_header38:
  %ld39 = load i64, ptr %a37
  %ld40 = load i64, ptr %a27
  %cmp41 = icmp eq i64 %ld39, %ld40
  br i1 %cmp41, label %then43, label %else44
then43:
  store i1 true, ptr %a42
  br label %ifend45
else44:
  %ld46 = load ptr, ptr %a18
  %ld47 = load i64, ptr %a37
  %call48 = call i64 @axm_vec_at(ptr %ld46, i64 %ld47)
  %cast49 = trunc i64 %call48 to i16
  %ld50 = load ptr, ptr %a22
  %ld51 = load i64, ptr %a37
  %call52 = call i64 @axm_vec_at(ptr %ld50, i64 %ld51)
  %cast53 = trunc i64 %call52 to i16
  %cast54 = sext i16 %cast49 to i64
  %cast55 = sext i16 %cast53 to i64
  %cmp56 = icmp eq i64 %cast54, %cast55
  br i1 %cmp56, label %then58, label %else59
ifend45:
  %ld64 = load i1, ptr %a42
  store i1 %ld64, ptr %a65
  br label %loop_exit66
then58:
  %ld61 = load i64, ptr %a37
  %bin62 = add i64 %ld61, 1
  store i64 %bin62, ptr %a37
  br label %loop_header38
else59:
  store i1 false, ptr %a57
  br label %ifend60
ifend60:
  %ld63 = load i1, ptr %a57
  store i1 %ld63, ptr %a42
  br label %ifend45
loop_exit66:
  %ld67 = load i1, ptr %a65
  store i1 %ld67, ptr %a33
  br label %ifend36
}


define internal i1 @axm_fn_tensor_f16_all_close(ptr %p0, ptr %p1, double %p2, double %p3) {
entry:
  %a83 = alloca i1
  %a75 = alloca i1
  %a59 = alloca double
  %a53 = alloca double
  %a44 = alloca i1
  %a39 = alloca i64
  %a35 = alloca i1
  %a29 = alloca i64
  %a24 = alloca ptr
  %a20 = alloca ptr
  %a13 = alloca i1
  %a4 = alloca double
  %a3 = alloca double
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store double %p2, ptr %a3
  store double %p3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %call6 = call i64 @axm_tuple_get(ptr %ld5, i64 0)
  %cast7 = inttoptr i64 %call6 to ptr
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 0)
  %cast10 = inttoptr i64 %call9 to ptr
  %call11 = call i1 @axm_fn_tensor_shape_equal(ptr %cast7, ptr %cast10)
  %bin12 = xor i1 %call11, true
  br i1 %bin12, label %then14, label %else15
then14:
  store i1 false, ptr %a13
  br label %ifend16
else15:
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_tuple_get(ptr %ld17, i64 1)
  %cast19 = inttoptr i64 %call18 to ptr
  store ptr %cast19, ptr %a20
  %ld21 = load ptr, ptr %a2
  %call22 = call i64 @axm_tuple_get(ptr %ld21, i64 1)
  %cast23 = inttoptr i64 %call22 to ptr
  store ptr %cast23, ptr %a24
  %ld25 = load ptr, ptr %a1
  %call26 = call i64 @axm_tuple_get(ptr %ld25, i64 1)
  %cast27 = inttoptr i64 %call26 to ptr
  %call28 = call i64 @axm_vec_len(ptr %cast27)
  store i64 %call28, ptr %a29
  %ld30 = load i64, ptr %a29
  %ld31 = load ptr, ptr %a24
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %cmp33 = icmp eq i64 %ld30, %call32
  %bin34 = xor i1 %cmp33, true
  br i1 %bin34, label %then36, label %else37
ifend16:
  %ld87 = load i1, ptr %a13
  ret i1 %ld87
then36:
  store i1 false, ptr %a35
  br label %ifend38
else37:
  store i64 0, ptr %a39
  br label %loop_header40
ifend38:
  %ld86 = load i1, ptr %a35
  store i1 %ld86, ptr %a13
  br label %ifend16
loop_header40:
  %ld41 = load i64, ptr %a39
  %ld42 = load i64, ptr %a29
  %cmp43 = icmp eq i64 %ld41, %ld42
  br i1 %cmp43, label %then45, label %else46
then45:
  store i1 true, ptr %a44
  br label %ifend47
else46:
  %ld48 = load ptr, ptr %a20
  %ld49 = load i64, ptr %a39
  %call50 = call i64 @axm_vec_at(ptr %ld48, i64 %ld49)
  %cast51 = trunc i64 %call50 to i16
  %call52 = call double @axm_fn_f16_decode(i16 %cast51)
  store double %call52, ptr %a53
  %ld54 = load ptr, ptr %a24
  %ld55 = load i64, ptr %a39
  %call56 = call i64 @axm_vec_at(ptr %ld54, i64 %ld55)
  %cast57 = trunc i64 %call56 to i16
  %call58 = call double @axm_fn_f16_decode(i16 %cast57)
  store double %call58, ptr %a59
  %ld60 = load double, ptr %a53
  %ld61 = load double, ptr %a59
  %bin62 = fsub double %ld60, %ld61
  %cmp63 = fcmp olt double %bin62, 0.0
  %bin64 = fsub double 0.0, %bin62
  %sel65 = select i1 %cmp63, double %bin64, double %bin62
  %ld66 = load double, ptr %a4
  %ld67 = load double, ptr %a3
  %ld68 = load double, ptr %a59
  %cmp69 = fcmp olt double %ld68, 0.0
  %bin70 = fsub double 0.0, %ld68
  %sel71 = select i1 %cmp69, double %bin70, double %ld68
  %bin72 = fmul double %ld67, %sel71
  %bin73 = fadd double %ld66, %bin72
  %cmp74 = fcmp ole double %sel65, %bin73
  br i1 %cmp74, label %then76, label %else77
ifend47:
  %ld82 = load i1, ptr %a44
  store i1 %ld82, ptr %a83
  br label %loop_exit84
then76:
  %ld79 = load i64, ptr %a39
  %bin80 = add i64 %ld79, 1
  store i64 %bin80, ptr %a39
  br label %loop_header40
else77:
  store i1 false, ptr %a75
  br label %ifend78
ifend78:
  %ld81 = load i1, ptr %a75
  store i1 %ld81, ptr %a44
  br label %ifend47
loop_exit84:
  %ld85 = load i1, ptr %a83
  store i1 %ld85, ptr %a35
  br label %ifend38
}


define internal ptr @axm_fn_tensor_f16_add(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 0)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_sub(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 1)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_mul(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 2)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_div(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 3)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_maximum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 4)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_minimum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 5)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_pow(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 6)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_neg(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 0)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_abs(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 1)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_sqrt(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 2)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_exp(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 3)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_log(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 4)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_sin(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 5)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_cos(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 6)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_square(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 7)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_reciprocal(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 8)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_relu(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 9)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_sigmoid(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 10)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_tanh(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 11)
  ret ptr %call3
}


define internal ptr @axm_fn_tensor_f16_sum_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_axis_sum(ptr %ld3, i64 %ld4, i1 false)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_mean_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_axis_sum(ptr %ld3, i64 %ld4, i1 true)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_max_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_axis_extreme(ptr %ld3, i64 %ld4, i1 true)
  ret ptr %call5
}


define internal ptr @axm_fn_tensor_f16_min_axis(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_tensor_f16_axis_extreme(ptr %ld3, i64 %ld4, i1 false)
  ret ptr %call5
}


define internal ptr @axm_fn_cuda_status() {
entry:
  %call1 = call ptr @axm_cuda_probe()
  ret ptr %call1
}


define internal i1 @axm_fn_cuda_available_x003F() {
entry:
  %call1 = call ptr @axm_cuda_probe()
  %call2 = call i64 @axm_str_starts_with(ptr %call1, ptr @axm_str_3)
  %cmp3 = icmp ne i64 %call2, 0
  ret i1 %cmp3
}


define internal ptr @axm_fn_cuda_last_error() {
entry:
  %call1 = call ptr @axm_cuda_error()
  ret ptr %call1
}


define internal void @axm_fn_cuda_check(i64 %p0) {
entry:
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %cmp3 = icmp eq i64 %ld2, 0
  %bin4 = xor i1 %cmp3, true
  br i1 %bin4, label %when_then5, label %when_end6
when_then5:
  %call7 = call ptr @axm_cuda_error()
  %call8 = call ptr @axm_vec_new(i64 0)
  %cast9 = ptrtoint ptr %call7 to i64
  call void @axm_vec_push(ptr %call8, i64 %cast9)
  %call10 = call ptr @axm_fmt(ptr @axm_str_216, ptr %call8)
  call void @axm_trap(ptr %call10)
  unreachable
when_end6:
  ret void
}


define internal i64 @axm_fn_cuda_module() {
entry:
  %a14 = alloca i64
  %a7 = alloca i64
  %a3 = alloca i64
  %ld1 = load ptr, ptr @axm_g_cuda_module_handle
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  store i64 %call2, ptr %a3
  %ld4 = load i64, ptr %a3
  %cmp5 = icmp eq i64 %ld4, 0
  %bin6 = xor i1 %cmp5, true
  br i1 %bin6, label %then8, label %else9
then8:
  %ld11 = load i64, ptr %a3
  store i64 %ld11, ptr %a7
  br label %ifend10
else9:
  %call12 = call ptr @axm_resource_text(ptr @axm_res_1, i64 20333)
  %call13 = call i64 @axm_cuda_compile(ptr @axm_str_217, ptr %call12)
  store i64 %call13, ptr %a14
  %ld15 = load i64, ptr %a14
  %cmp16 = icmp eq i64 %ld15, 0
  br i1 %cmp16, label %when_then17, label %when_end18
ifend10:
  %ld26 = load i64, ptr %a7
  ret i64 %ld26
when_then17:
  %call19 = call ptr @axm_cuda_error()
  %call20 = call ptr @axm_vec_new(i64 0)
  %cast21 = ptrtoint ptr %call19 to i64
  call void @axm_vec_push(ptr %call20, i64 %cast21)
  %call22 = call ptr @axm_fmt(ptr @axm_str_216, ptr %call20)
  call void @axm_trap(ptr %call22)
  unreachable
when_end18:
  %ld23 = load ptr, ptr @axm_g_cuda_module_handle
  %ld24 = load i64, ptr %a14
  call void @axm_ref_set(ptr %ld23, i64 %ld24)
  %ld25 = load i64, ptr %a14
  store i64 %ld25, ptr %a7
  br label %ifend10
}


define internal i64 @axm_fn_cuda_shape_size(ptr %p0) {
entry:
  %a22 = alloca i64
  %a9 = alloca i64
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 0, ptr %a2
  store i64 1, ptr %a3
  br label %loop_header4
loop_header4:
  %ld5 = load i64, ptr %a2
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %cmp8 = icmp eq i64 %ld5, %call7
  br i1 %cmp8, label %then10, label %else11
then10:
  %ld13 = load i64, ptr %a3
  store i64 %ld13, ptr %a9
  br label %ifend12
else11:
  %ld14 = load i64, ptr %a2
  %bin15 = add i64 %ld14, 1
  %ld16 = load i64, ptr %a3
  %ld17 = load ptr, ptr %a1
  %ld18 = load i64, ptr %a2
  %call19 = call i64 @axm_vec_at(ptr %ld17, i64 %ld18)
  %bin20 = mul i64 %ld16, %call19
  store i64 %bin15, ptr %a2
  store i64 %bin20, ptr %a3
  br label %loop_header4
ifend12:
  %ld21 = load i64, ptr %a9
  store i64 %ld21, ptr %a22
  br label %loop_exit23
loop_exit23:
  %ld24 = load i64, ptr %a22
  ret i64 %ld24
}


define internal i64 @axm_fn_cuda_grid(i64 %p0) {
entry:
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %bin3 = add i64 %ld2, 255
  %bin4 = srem i64 %bin3, 256
  %cmp5 = icmp slt i64 256, 0
  %bin6 = sub i64 0, 256
  %sel7 = select i1 %cmp5, i64 %bin6, i64 256
  %cmp8 = icmp slt i64 %bin4, 0
  %bin9 = add i64 %bin4, %sel7
  %sel10 = select i1 %cmp8, i64 %bin9, i64 %bin4
  %bin11 = sub i64 %bin3, %sel10
  %bin12 = sdiv i64 %bin11, 256
  ret i64 %bin12
}


define internal ptr @axm_fn_cuda_flat_f64_2(ptr %p0, ptr %p1) {
entry:
  %a35 = alloca double
  %a26 = alloca i64
  %a24 = alloca ptr
  %a17 = alloca double
  %a8 = alloca i64
  %a6 = alloca ptr
  %a4 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %call3 = call ptr @axm_vec_new(i64 0)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a1
  store ptr %ld5, ptr %a6
  %call7 = call i64 @axm_vec_len(ptr %ld5)
  store i64 0, ptr %a8
  br label %iter_hdr9
iter_hdr9:
  %ld12 = load i64, ptr %a8
  %cmp13 = icmp slt i64 %ld12, %call7
  br i1 %cmp13, label %iter_body10, label %iter_exit11
iter_body10:
  %ld14 = load ptr, ptr %a6
  %call15 = call i64 @axm_vec_at(ptr %ld14, i64 %ld12)
  %cast16 = bitcast i64 %call15 to double
  store double %cast16, ptr %a17
  %ld18 = load ptr, ptr %a4
  %ld19 = load double, ptr %a17
  %cast20 = bitcast double %ld19 to i64
  call void @axm_vec_push(ptr %ld18, i64 %cast20)
  %ld21 = load i64, ptr %a8
  %bin22 = add i64 %ld21, 1
  store i64 %bin22, ptr %a8
  br label %iter_hdr9
iter_exit11:
  %ld23 = load ptr, ptr %a2
  store ptr %ld23, ptr %a24
  %call25 = call i64 @axm_vec_len(ptr %ld23)
  store i64 0, ptr %a26
  br label %iter_hdr27
iter_hdr27:
  %ld30 = load i64, ptr %a26
  %cmp31 = icmp slt i64 %ld30, %call25
  br i1 %cmp31, label %iter_body28, label %iter_exit29
iter_body28:
  %ld32 = load ptr, ptr %a24
  %call33 = call i64 @axm_vec_at(ptr %ld32, i64 %ld30)
  %cast34 = bitcast i64 %call33 to double
  store double %cast34, ptr %a35
  %ld36 = load ptr, ptr %a4
  %ld37 = load double, ptr %a35
  %cast38 = bitcast double %ld37 to i64
  call void @axm_vec_push(ptr %ld36, i64 %cast38)
  %ld39 = load i64, ptr %a26
  %bin40 = add i64 %ld39, 1
  store i64 %bin40, ptr %a26
  br label %iter_hdr27
iter_exit29:
  %ld41 = load ptr, ptr %a4
  ret ptr %ld41
}


define internal ptr @axm_fn_cuda_flat_f32_2(ptr %p0, ptr %p1) {
entry:
  %a38 = alloca float
  %a28 = alloca i64
  %a26 = alloca ptr
  %a18 = alloca float
  %a8 = alloca i64
  %a6 = alloca ptr
  %a4 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %call3 = call ptr @axm_vec_new(i64 0)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a1
  store ptr %ld5, ptr %a6
  %call7 = call i64 @axm_vec_len(ptr %ld5)
  store i64 0, ptr %a8
  br label %iter_hdr9
iter_hdr9:
  %ld12 = load i64, ptr %a8
  %cmp13 = icmp slt i64 %ld12, %call7
  br i1 %cmp13, label %iter_body10, label %iter_exit11
iter_body10:
  %ld14 = load ptr, ptr %a6
  %call15 = call i64 @axm_vec_at(ptr %ld14, i64 %ld12)
  %cast16 = trunc i64 %call15 to i32
  %cast17 = bitcast i32 %cast16 to float
  store float %cast17, ptr %a18
  %ld19 = load ptr, ptr %a4
  %ld20 = load float, ptr %a18
  %cast21 = bitcast float %ld20 to i32
  %cast22 = zext i32 %cast21 to i64
  call void @axm_vec_push(ptr %ld19, i64 %cast22)
  %ld23 = load i64, ptr %a8
  %bin24 = add i64 %ld23, 1
  store i64 %bin24, ptr %a8
  br label %iter_hdr9
iter_exit11:
  %ld25 = load ptr, ptr %a2
  store ptr %ld25, ptr %a26
  %call27 = call i64 @axm_vec_len(ptr %ld25)
  store i64 0, ptr %a28
  br label %iter_hdr29
iter_hdr29:
  %ld32 = load i64, ptr %a28
  %cmp33 = icmp slt i64 %ld32, %call27
  br i1 %cmp33, label %iter_body30, label %iter_exit31
iter_body30:
  %ld34 = load ptr, ptr %a26
  %call35 = call i64 @axm_vec_at(ptr %ld34, i64 %ld32)
  %cast36 = trunc i64 %call35 to i32
  %cast37 = bitcast i32 %cast36 to float
  store float %cast37, ptr %a38
  %ld39 = load ptr, ptr %a4
  %ld40 = load float, ptr %a38
  %cast41 = bitcast float %ld40 to i32
  %cast42 = zext i32 %cast41 to i64
  call void @axm_vec_push(ptr %ld39, i64 %cast42)
  %ld43 = load i64, ptr %a28
  %bin44 = add i64 %ld43, 1
  store i64 %bin44, ptr %a28
  br label %iter_hdr29
iter_exit31:
  %ld45 = load ptr, ptr %a4
  ret ptr %ld45
}


define internal void @axm_fn_cuda_validate_binary(ptr %p0, ptr %p1, ptr %p2, i64 %p3, i64 %p4) {
entry:
  %a64 = alloca i1
  %a32 = alloca i1
  %a31 = alloca i64
  %a27 = alloca i64
  %a23 = alloca i64
  %a11 = alloca i64
  %a10 = alloca i64
  %a9 = alloca i64
  %a8 = alloca i64
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  store i64 %call7, ptr %a8
  store i64 0, ptr %a9
  store i64 0, ptr %a10
  store i64 0, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a9
  %ld14 = load i64, ptr %a8
  %call15 = call i32 @axm_cmp_i64(i64 %ld13, i64 %ld14)
  %cmp16 = icmp eq i32 %call15, 0
  br i1 %cmp16, label %then17, label %else18
then17:
  %ld20 = load ptr, ptr %a1
  %ld21 = load i64, ptr %a9
  %call22 = call i64 @axm_vec_at(ptr %ld20, i64 %ld21)
  store i64 %call22, ptr %a23
  %ld24 = load ptr, ptr %a2
  %ld25 = load i64, ptr %a9
  %call26 = call i64 @axm_vec_at(ptr %ld24, i64 %ld25)
  store i64 %call26, ptr %a27
  %ld28 = load ptr, ptr %a3
  %ld29 = load i64, ptr %a9
  %call30 = call i64 @axm_vec_at(ptr %ld28, i64 %ld29)
  store i64 %call30, ptr %a31
  %ld34 = load i64, ptr %a23
  %call35 = call i32 @axm_cmp_i64(i64 %ld34, i64 0)
  %cmp36 = icmp ne i32 %call35, 2
  br i1 %cmp36, label %logic_short38, label %logic_next37
else18:
  %ld66 = load i64, ptr %a10
  %ld67 = load i64, ptr %a4
  %call68 = call i32 @axm_cmp_i64(i64 %ld66, i64 %ld67)
  %cmp69 = icmp ne i32 %call68, 0
  br i1 %cmp69, label %logic_short71, label %logic_next70
ifend19:
  br label %loop_exit79
logic_end33:
  %ld47 = load i1, ptr %a32
  br i1 %ld47, label %when_then48, label %when_end49
logic_next37:
  %ld39 = load i64, ptr %a27
  %call40 = call i32 @axm_cmp_i64(i64 %ld39, i64 0)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_short38:
  store i1 true, ptr %a32
  br label %logic_end33
logic_next42:
  %ld44 = load i64, ptr %a31
  %call45 = call i32 @axm_cmp_i64(i64 %ld44, i64 0)
  %cmp46 = icmp eq i32 %call45, 0
  store i1 %cmp46, ptr %a32
  br label %logic_end33
logic_short43:
  store i1 true, ptr %a32
  br label %logic_end33
when_then48:
  call void @axm_trap(ptr @axm_str_218)
  unreachable
when_end49:
  %ld50 = load i64, ptr %a9
  %bin51 = add i64 %ld50, 1
  %ld52 = load i64, ptr %a10
  %ld53 = load i64, ptr %a23
  %bin54 = sub i64 %ld53, 1
  %ld55 = load i64, ptr %a27
  %bin56 = mul i64 %bin54, %ld55
  %bin57 = add i64 %ld52, %bin56
  %ld58 = load i64, ptr %a11
  %ld59 = load i64, ptr %a23
  %bin60 = sub i64 %ld59, 1
  %ld61 = load i64, ptr %a31
  %bin62 = mul i64 %bin60, %ld61
  %bin63 = add i64 %ld58, %bin62
  store i64 %bin51, ptr %a9
  store i64 %bin57, ptr %a10
  store i64 %bin63, ptr %a11
  br label %loop_header12
logic_end65:
  %ld76 = load i1, ptr %a64
  br i1 %ld76, label %when_then77, label %when_end78
logic_next70:
  %ld72 = load i64, ptr %a11
  %ld73 = load i64, ptr %a5
  %call74 = call i32 @axm_cmp_i64(i64 %ld72, i64 %ld73)
  %cmp75 = icmp ne i32 %call74, 0
  store i1 %cmp75, ptr %a64
  br label %logic_end65
logic_short71:
  store i1 true, ptr %a64
  br label %logic_end65
when_then77:
  call void @axm_trap(ptr @axm_str_219)
  unreachable
when_end78:
  br label %ifend19
loop_exit79:
  ret void
}


define internal void @axm_fn_cuda_f64_launch(ptr %p0, i64 %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5, ptr %p6, ptr %p7) {
entry:
  %a8 = alloca ptr
  %a7 = alloca ptr
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  store ptr %p6, ptr %a7
  store ptr %p7, ptr %a8
  %ld9 = load i64, ptr %a2
  %call10 = call i32 @axm_cmp_i64(i64 %ld9, i64 0)
  %cmp11 = icmp eq i32 %call10, 2
  br i1 %cmp11, label %when_then12, label %when_end13
when_then12:
  %call14 = call i64 @axm_fn_cuda_module()
  %ld15 = load ptr, ptr %a1
  %ld16 = load i64, ptr %a2
  %call17 = call i64 @axm_fn_cuda_grid(i64 %ld16)
  %ld18 = load ptr, ptr %a3
  %ld19 = load ptr, ptr %a4
  %ld20 = load ptr, ptr %a5
  %ld21 = load ptr, ptr %a6
  %ld22 = load ptr, ptr %a7
  %ld23 = load ptr, ptr %a8
  %call24 = call i64 @axm_cuda_launch(i64 %call14, ptr %ld15, i64 %call17, i64 1, i64 1, i64 256, i64 1, i64 1, i64 0, i64 0, ptr %ld18, ptr %ld19, ptr %ld20, ptr %ld21, ptr %ld22, ptr %ld23)
  call void @axm_fn_cuda_check(i64 %call24)
  br label %when_end13
when_end13:
  ret void
}


define internal void @axm_fn_cuda_f32_launch(ptr %p0, i64 %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5, ptr %p6, ptr %p7) {
entry:
  %a8 = alloca ptr
  %a7 = alloca ptr
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  store ptr %p6, ptr %a7
  store ptr %p7, ptr %a8
  %ld9 = load i64, ptr %a2
  %call10 = call i32 @axm_cmp_i64(i64 %ld9, i64 0)
  %cmp11 = icmp eq i32 %call10, 2
  br i1 %cmp11, label %when_then12, label %when_end13
when_then12:
  %call14 = call i64 @axm_fn_cuda_module()
  %ld15 = load ptr, ptr %a1
  %ld16 = load i64, ptr %a2
  %call17 = call i64 @axm_fn_cuda_grid(i64 %ld16)
  %ld18 = load ptr, ptr %a3
  %ld19 = load ptr, ptr %a4
  %ld20 = load ptr, ptr %a5
  %ld21 = load ptr, ptr %a6
  %ld22 = load ptr, ptr %a7
  %ld23 = load ptr, ptr %a8
  %call24 = call i64 @axm_cuda_launch(i64 %call14, ptr %ld15, i64 %call17, i64 1, i64 1, i64 256, i64 1, i64 1, i64 0, i64 1, ptr %ld18, ptr %ld19, ptr %ld20, ptr %ld21, ptr %ld22, ptr %ld23)
  call void @axm_fn_cuda_check(i64 %call24)
  br label %when_end13
when_end13:
  ret void
}


define internal void @axm_fn_cuda_f64_launch1(ptr %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5, ptr %p6) {
entry:
  %a7 = alloca ptr
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  store ptr %p6, ptr %a7
  %call8 = call i64 @axm_fn_cuda_module()
  %ld9 = load ptr, ptr %a1
  %ld10 = load ptr, ptr %a2
  %ld11 = load ptr, ptr %a3
  %ld12 = load ptr, ptr %a4
  %ld13 = load ptr, ptr %a5
  %ld14 = load ptr, ptr %a6
  %ld15 = load ptr, ptr %a7
  %call16 = call i64 @axm_cuda_launch(i64 %call8, ptr %ld9, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 0, i64 0, ptr %ld10, ptr %ld11, ptr %ld12, ptr %ld13, ptr %ld14, ptr %ld15)
  call void @axm_fn_cuda_check(i64 %call16)
  ret void
}


define internal void @axm_fn_cuda_f32_launch1(ptr %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5, ptr %p6) {
entry:
  %a7 = alloca ptr
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  store ptr %p6, ptr %a7
  %call8 = call i64 @axm_fn_cuda_module()
  %ld9 = load ptr, ptr %a1
  %ld10 = load ptr, ptr %a2
  %ld11 = load ptr, ptr %a3
  %ld12 = load ptr, ptr %a4
  %ld13 = load ptr, ptr %a5
  %ld14 = load ptr, ptr %a6
  %ld15 = load ptr, ptr %a7
  %call16 = call i64 @axm_cuda_launch(i64 %call8, ptr %ld9, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 0, i64 1, ptr %ld10, ptr %ld11, ptr %ld12, ptr %ld13, ptr %ld14, ptr %ld15)
  call void @axm_fn_cuda_check(i64 %call16)
  ret void
}


define internal ptr @axm_fn_cuda_f64_unary(i64 %p0, ptr %p1) {
entry:
  %a25 = alloca ptr
  %a22 = alloca ptr
  %a19 = alloca ptr
  %a16 = alloca ptr
  %a9 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %cast7 = bitcast double 0.0 to i64
  %call8 = call ptr @axm_vec_fill(i64 %ld6, i64 %cast7)
  store ptr %call8, ptr %a9
  %ld10 = load i64, ptr %a5
  %call11 = call i32 @axm_cmp_i64(i64 %ld10, i64 0)
  %cmp12 = icmp eq i32 %call11, 2
  br i1 %cmp12, label %when_then13, label %when_end14
when_then13:
  %call15 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call15, ptr %a16
  %ld17 = load i64, ptr %a5
  %call18 = call ptr @axm_vec_fill(i64 1, i64 %ld17)
  store ptr %call18, ptr %a19
  %ld20 = load i64, ptr %a5
  %call21 = call ptr @axm_vec_fill(i64 1, i64 %ld20)
  store ptr %call21, ptr %a22
  %cast23 = bitcast double 0.0 to i64
  %call24 = call ptr @axm_vec_fill(i64 0, i64 %cast23)
  store ptr %call24, ptr %a25
  %ld26 = load ptr, ptr %a16
  %ld27 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld26, i64 0, i64 %ld27)
  %ld28 = load ptr, ptr %a16
  %ld29 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld28, i64 1, i64 %ld29)
  %ld30 = load i64, ptr %a5
  %ld31 = load ptr, ptr %a2
  %ld32 = load ptr, ptr %a19
  %ld33 = load ptr, ptr %a9
  %ld34 = load ptr, ptr %a22
  %ld35 = load ptr, ptr %a16
  %ld36 = load ptr, ptr %a25
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_220, i64 %ld30, ptr %ld31, ptr %ld32, ptr %ld33, ptr %ld34, ptr %ld35, ptr %ld36)
  br label %when_end14
when_end14:
  %ld37 = load ptr, ptr %a9
  ret ptr %ld37
}


define internal ptr @axm_fn_cuda_f64_binary(i64 %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5) {
entry:
  %a88 = alloca i64
  %a80 = alloca i64
  %a78 = alloca ptr
  %a69 = alloca ptr
  %a65 = alloca ptr
  %a62 = alloca ptr
  %a59 = alloca ptr
  %a57 = alloca ptr
  %a50 = alloca ptr
  %a18 = alloca i1
  %a12 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a4
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a4
  %call11 = call i64 @axm_fn_cuda_shape_size(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load i64, ptr %a9
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 8)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %when_then16, label %when_end17
when_then16:
  call void @axm_trap(ptr @axm_str_221)
  unreachable
when_end17:
  %ld20 = load ptr, ptr %a5
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  %ld22 = load i64, ptr %a9
  %cmp23 = icmp eq i64 %call21, %ld22
  %bin24 = xor i1 %cmp23, true
  br i1 %bin24, label %logic_short26, label %logic_next25
logic_end19:
  %ld32 = load i1, ptr %a18
  br i1 %ld32, label %when_then33, label %when_end34
logic_next25:
  %ld27 = load ptr, ptr %a6
  %call28 = call i64 @axm_vec_len(ptr %ld27)
  %ld29 = load i64, ptr %a9
  %cmp30 = icmp eq i64 %call28, %ld29
  %bin31 = xor i1 %cmp30, true
  store i1 %bin31, ptr %a18
  br label %logic_end19
logic_short26:
  store i1 true, ptr %a18
  br label %logic_end19
when_then33:
  call void @axm_trap(ptr @axm_str_222)
  unreachable
when_end34:
  %ld35 = load i64, ptr %a12
  %call36 = call i32 @axm_cmp_i64(i64 %ld35, i64 0)
  %cmp37 = icmp eq i32 %call36, 2
  br i1 %cmp37, label %when_then38, label %when_end39
when_then38:
  %ld40 = load ptr, ptr %a4
  %ld41 = load ptr, ptr %a5
  %ld42 = load ptr, ptr %a6
  %ld43 = load ptr, ptr %a2
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %ld45 = load ptr, ptr %a3
  %call46 = call i64 @axm_vec_len(ptr %ld45)
  call void @axm_fn_cuda_validate_binary(ptr %ld40, ptr %ld41, ptr %ld42, i64 %call44, i64 %call46)
  br label %when_end39
when_end39:
  %ld47 = load i64, ptr %a12
  %cast48 = bitcast double 0.0 to i64
  %call49 = call ptr @axm_vec_fill(i64 %ld47, i64 %cast48)
  store ptr %call49, ptr %a50
  %ld51 = load i64, ptr %a12
  %call52 = call i32 @axm_cmp_i64(i64 %ld51, i64 0)
  %cmp53 = icmp eq i32 %call52, 2
  br i1 %cmp53, label %when_then54, label %when_end55
when_then54:
  %call56 = call ptr @axm_vec_fill(i64 27, i64 0)
  store ptr %call56, ptr %a57
  %call58 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call58, ptr %a59
  %ld60 = load i64, ptr %a12
  %call61 = call ptr @axm_vec_fill(i64 1, i64 %ld60)
  store ptr %call61, ptr %a62
  %cast63 = bitcast double 0.0 to i64
  %call64 = call ptr @axm_vec_fill(i64 0, i64 %cast63)
  store ptr %call64, ptr %a65
  %ld66 = load ptr, ptr %a2
  %ld67 = load ptr, ptr %a3
  %call68 = call ptr @axm_fn_cuda_flat_f64_2(ptr %ld66, ptr %ld67)
  store ptr %call68, ptr %a69
  %ld70 = load ptr, ptr %a57
  %ld71 = load i64, ptr %a12
  call void @axm_vec_set(ptr %ld70, i64 0, i64 %ld71)
  %ld72 = load ptr, ptr %a57
  %ld73 = load i64, ptr %a9
  call void @axm_vec_set(ptr %ld72, i64 1, i64 %ld73)
  %ld74 = load ptr, ptr %a57
  %ld75 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld74, i64 2, i64 %ld75)
  %ld76 = load i64, ptr %a9
  %call77 = call ptr @axm_range(i64 0, i64 %ld76, i64 1)
  store ptr %call77, ptr %a78
  %call79 = call i64 @axm_vec_len(ptr %call77)
  store i64 0, ptr %a80
  br label %iter_hdr81
when_end55:
  %ld122 = load ptr, ptr %a50
  ret ptr %ld122
iter_hdr81:
  %ld84 = load i64, ptr %a80
  %cmp85 = icmp slt i64 %ld84, %call79
  br i1 %cmp85, label %iter_body82, label %iter_exit83
iter_body82:
  %ld86 = load ptr, ptr %a78
  %call87 = call i64 @axm_vec_at(ptr %ld86, i64 %ld84)
  store i64 %call87, ptr %a88
  %ld89 = load ptr, ptr %a57
  %ld90 = load i64, ptr %a88
  %bin91 = add i64 3, %ld90
  %ld92 = load ptr, ptr %a4
  %ld93 = load i64, ptr %a88
  %call94 = call i64 @axm_vec_at(ptr %ld92, i64 %ld93)
  call void @axm_vec_set(ptr %ld89, i64 %bin91, i64 %call94)
  %ld95 = load ptr, ptr %a57
  %ld96 = load i64, ptr %a88
  %bin97 = add i64 11, %ld96
  %ld98 = load ptr, ptr %a5
  %ld99 = load i64, ptr %a88
  %call100 = call i64 @axm_vec_at(ptr %ld98, i64 %ld99)
  call void @axm_vec_set(ptr %ld95, i64 %bin97, i64 %call100)
  %ld101 = load ptr, ptr %a57
  %ld102 = load i64, ptr %a88
  %bin103 = add i64 19, %ld102
  %ld104 = load ptr, ptr %a6
  %ld105 = load i64, ptr %a88
  %call106 = call i64 @axm_vec_at(ptr %ld104, i64 %ld105)
  call void @axm_vec_set(ptr %ld101, i64 %bin103, i64 %call106)
  %ld107 = load i64, ptr %a80
  %bin108 = add i64 %ld107, 1
  store i64 %bin108, ptr %a80
  br label %iter_hdr81
iter_exit83:
  %ld109 = load ptr, ptr %a59
  %ld110 = load ptr, ptr %a2
  %call111 = call i64 @axm_vec_len(ptr %ld110)
  call void @axm_vec_set(ptr %ld109, i64 0, i64 %call111)
  %ld112 = load ptr, ptr %a59
  %ld113 = load ptr, ptr %a3
  %call114 = call i64 @axm_vec_len(ptr %ld113)
  call void @axm_vec_set(ptr %ld112, i64 1, i64 %call114)
  %ld115 = load i64, ptr %a12
  %ld116 = load ptr, ptr %a69
  %ld117 = load ptr, ptr %a59
  %ld118 = load ptr, ptr %a50
  %ld119 = load ptr, ptr %a62
  %ld120 = load ptr, ptr %a57
  %ld121 = load ptr, ptr %a65
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_223, i64 %ld115, ptr %ld116, ptr %ld117, ptr %ld118, ptr %ld119, ptr %ld120, ptr %ld121)
  br label %when_end55
}


define internal ptr @axm_fn_cuda_f64_matmul(ptr %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a66 = alloca ptr
  %a62 = alloca ptr
  %a59 = alloca ptr
  %a54 = alloca ptr
  %a52 = alloca ptr
  %a50 = alloca ptr
  %a24 = alloca i1
  %a6 = alloca i1
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld8 = load i64, ptr %a3
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld21 = load i1, ptr %a6
  br i1 %ld21, label %when_then22, label %when_end23
logic_next11:
  %ld13 = load i64, ptr %a4
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 0)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %logic_short17, label %logic_next16
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next16:
  %ld18 = load i64, ptr %a5
  %call19 = call i32 @axm_cmp_i64(i64 %ld18, i64 0)
  %cmp20 = icmp ne i32 %call19, 2
  store i1 %cmp20, ptr %a6
  br label %logic_end7
logic_short17:
  store i1 true, ptr %a6
  br label %logic_end7
when_then22:
  call void @axm_trap(ptr @axm_str_224)
  unreachable
when_end23:
  %ld26 = load ptr, ptr %a1
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %ld28 = load i64, ptr %a3
  %ld29 = load i64, ptr %a5
  %bin30 = mul i64 %ld28, %ld29
  %cmp31 = icmp eq i64 %call27, %bin30
  %bin32 = xor i1 %cmp31, true
  br i1 %bin32, label %logic_short34, label %logic_next33
logic_end25:
  %ld42 = load i1, ptr %a24
  br i1 %ld42, label %when_then43, label %when_end44
logic_next33:
  %ld35 = load ptr, ptr %a2
  %call36 = call i64 @axm_vec_len(ptr %ld35)
  %ld37 = load i64, ptr %a5
  %ld38 = load i64, ptr %a4
  %bin39 = mul i64 %ld37, %ld38
  %cmp40 = icmp eq i64 %call36, %bin39
  %bin41 = xor i1 %cmp40, true
  store i1 %bin41, ptr %a24
  br label %logic_end25
logic_short34:
  store i1 true, ptr %a24
  br label %logic_end25
when_then43:
  call void @axm_trap(ptr @axm_str_225)
  unreachable
when_end44:
  %ld45 = load i64, ptr %a3
  %ld46 = load i64, ptr %a4
  %bin47 = mul i64 %ld45, %ld46
  %cast48 = bitcast double 0.0 to i64
  %call49 = call ptr @axm_vec_fill(i64 %bin47, i64 %cast48)
  store ptr %call49, ptr %a50
  %call51 = call ptr @axm_vec_fill(i64 3, i64 0)
  store ptr %call51, ptr %a52
  %call53 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call53, ptr %a54
  %ld55 = load i64, ptr %a3
  %ld56 = load i64, ptr %a4
  %bin57 = mul i64 %ld55, %ld56
  %call58 = call ptr @axm_vec_fill(i64 1, i64 %bin57)
  store ptr %call58, ptr %a59
  %cast60 = bitcast double 0.0 to i64
  %call61 = call ptr @axm_vec_fill(i64 0, i64 %cast60)
  store ptr %call61, ptr %a62
  %ld63 = load ptr, ptr %a1
  %ld64 = load ptr, ptr %a2
  %call65 = call ptr @axm_fn_cuda_flat_f64_2(ptr %ld63, ptr %ld64)
  store ptr %call65, ptr %a66
  %ld67 = load ptr, ptr %a52
  %ld68 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld67, i64 0, i64 %ld68)
  %ld69 = load ptr, ptr %a52
  %ld70 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld69, i64 1, i64 %ld70)
  %ld71 = load ptr, ptr %a52
  %ld72 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld71, i64 2, i64 %ld72)
  %ld73 = load ptr, ptr %a54
  %ld74 = load ptr, ptr %a1
  %call75 = call i64 @axm_vec_len(ptr %ld74)
  call void @axm_vec_set(ptr %ld73, i64 0, i64 %call75)
  %ld76 = load ptr, ptr %a54
  %ld77 = load ptr, ptr %a2
  %call78 = call i64 @axm_vec_len(ptr %ld77)
  call void @axm_vec_set(ptr %ld76, i64 1, i64 %call78)
  %ld79 = load i64, ptr %a3
  %ld80 = load i64, ptr %a4
  %bin81 = mul i64 %ld79, %ld80
  %ld82 = load ptr, ptr %a66
  %ld83 = load ptr, ptr %a54
  %ld84 = load ptr, ptr %a50
  %ld85 = load ptr, ptr %a59
  %ld86 = load ptr, ptr %a52
  %ld87 = load ptr, ptr %a62
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_226, i64 %bin81, ptr %ld82, ptr %ld83, ptr %ld84, ptr %ld85, ptr %ld86, ptr %ld87)
  %ld88 = load ptr, ptr %a50
  ret ptr %ld88
}


define internal ptr @axm_fn_cuda_f64_dot(ptr %p0, ptr %p1) {
entry:
  %a38 = alloca ptr
  %a34 = alloca ptr
  %a31 = alloca ptr
  %a29 = alloca ptr
  %a26 = alloca ptr
  %a23 = alloca ptr
  %a6 = alloca i1
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld8 = load i64, ptr %a5
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld18 = load i1, ptr %a6
  br i1 %ld18, label %when_then19, label %when_end20
logic_next11:
  %ld13 = load ptr, ptr %a2
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %ld15 = load i64, ptr %a5
  %cmp16 = icmp eq i64 %call14, %ld15
  %bin17 = xor i1 %cmp16, true
  store i1 %bin17, ptr %a6
  br label %logic_end7
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
when_then19:
  call void @axm_trap(ptr @axm_str_227)
  unreachable
when_end20:
  %cast21 = bitcast double 0.0 to i64
  %call22 = call ptr @axm_vec_fill(i64 1, i64 %cast21)
  store ptr %call22, ptr %a23
  %ld24 = load i64, ptr %a5
  %call25 = call ptr @axm_vec_fill(i64 1, i64 %ld24)
  store ptr %call25, ptr %a26
  %ld27 = load i64, ptr %a5
  %call28 = call ptr @axm_vec_fill(i64 2, i64 %ld27)
  store ptr %call28, ptr %a29
  %call30 = call ptr @axm_vec_fill(i64 1, i64 1)
  store ptr %call30, ptr %a31
  %cast32 = bitcast double 0.0 to i64
  %call33 = call ptr @axm_vec_fill(i64 0, i64 %cast32)
  store ptr %call33, ptr %a34
  %ld35 = load ptr, ptr %a1
  %ld36 = load ptr, ptr %a2
  %call37 = call ptr @axm_fn_cuda_flat_f64_2(ptr %ld35, ptr %ld36)
  store ptr %call37, ptr %a38
  %ld39 = load ptr, ptr %a38
  %ld40 = load ptr, ptr %a29
  %ld41 = load ptr, ptr %a23
  %ld42 = load ptr, ptr %a31
  %ld43 = load ptr, ptr %a26
  %ld44 = load ptr, ptr %a34
  call void @axm_fn_cuda_f64_launch1(ptr @axm_str_228, ptr %ld39, ptr %ld40, ptr %ld41, ptr %ld42, ptr %ld43, ptr %ld44)
  %ld45 = load ptr, ptr %a23
  ret ptr %ld45
}


define internal ptr @axm_fn_cuda_f64_reduce(i64 %p0, ptr %p1) {
entry:
  %a23 = alloca ptr
  %a20 = alloca ptr
  %a18 = alloca ptr
  %a15 = alloca ptr
  %a13 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %call7 = call i32 @axm_cmp_i64(i64 %ld6, i64 0)
  %cmp8 = icmp ne i32 %call7, 2
  br i1 %cmp8, label %when_then9, label %when_end10
when_then9:
  call void @axm_trap(ptr @axm_str_229)
  unreachable
when_end10:
  %cast11 = bitcast double 0.0 to i64
  %call12 = call ptr @axm_vec_fill(i64 1, i64 %cast11)
  store ptr %call12, ptr %a13
  %call14 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call14, ptr %a15
  %ld16 = load i64, ptr %a5
  %call17 = call ptr @axm_vec_fill(i64 1, i64 %ld16)
  store ptr %call17, ptr %a18
  %call19 = call ptr @axm_vec_fill(i64 1, i64 1)
  store ptr %call19, ptr %a20
  %cast21 = bitcast double 0.0 to i64
  %call22 = call ptr @axm_vec_fill(i64 0, i64 %cast21)
  store ptr %call22, ptr %a23
  %ld24 = load ptr, ptr %a15
  %ld25 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld24, i64 0, i64 %ld25)
  %ld26 = load ptr, ptr %a15
  %ld27 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld26, i64 1, i64 %ld27)
  %ld28 = load ptr, ptr %a2
  %ld29 = load ptr, ptr %a18
  %ld30 = load ptr, ptr %a13
  %ld31 = load ptr, ptr %a20
  %ld32 = load ptr, ptr %a15
  %ld33 = load ptr, ptr %a23
  call void @axm_fn_cuda_f64_launch1(ptr @axm_str_230, ptr %ld28, ptr %ld29, ptr %ld30, ptr %ld31, ptr %ld32, ptr %ld33)
  %ld34 = load ptr, ptr %a13
  ret ptr %ld34
}


define internal ptr @axm_fn_cuda_f64_axis(i64 %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a52 = alloca ptr
  %a49 = alloca ptr
  %a46 = alloca ptr
  %a42 = alloca ptr
  %a40 = alloca ptr
  %a27 = alloca i64
  %a6 = alloca i1
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld8 = load i64, ptr %a3
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld21 = load i1, ptr %a6
  br i1 %ld21, label %when_then22, label %when_end23
logic_next11:
  %ld13 = load i64, ptr %a4
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 0)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %logic_short17, label %logic_next16
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next16:
  %ld18 = load i64, ptr %a5
  %call19 = call i32 @axm_cmp_i64(i64 %ld18, i64 0)
  %cmp20 = icmp ne i32 %call19, 2
  store i1 %cmp20, ptr %a6
  br label %logic_end7
logic_short17:
  store i1 true, ptr %a6
  br label %logic_end7
when_then22:
  call void @axm_trap(ptr @axm_str_231)
  unreachable
when_end23:
  %ld24 = load i64, ptr %a3
  %ld25 = load i64, ptr %a4
  %bin26 = mul i64 %ld24, %ld25
  store i64 %bin26, ptr %a27
  %ld28 = load ptr, ptr %a2
  %call29 = call i64 @axm_vec_len(ptr %ld28)
  %ld30 = load i64, ptr %a27
  %ld31 = load i64, ptr %a5
  %bin32 = mul i64 %ld30, %ld31
  %cmp33 = icmp eq i64 %call29, %bin32
  %bin34 = xor i1 %cmp33, true
  br i1 %bin34, label %when_then35, label %when_end36
when_then35:
  call void @axm_trap(ptr @axm_str_232)
  unreachable
when_end36:
  %ld37 = load i64, ptr %a27
  %cast38 = bitcast double 0.0 to i64
  %call39 = call ptr @axm_vec_fill(i64 %ld37, i64 %cast38)
  store ptr %call39, ptr %a40
  %call41 = call ptr @axm_vec_fill(i64 5, i64 0)
  store ptr %call41, ptr %a42
  %ld43 = load ptr, ptr %a2
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %call45 = call ptr @axm_vec_fill(i64 1, i64 %call44)
  store ptr %call45, ptr %a46
  %ld47 = load i64, ptr %a27
  %call48 = call ptr @axm_vec_fill(i64 1, i64 %ld47)
  store ptr %call48, ptr %a49
  %cast50 = bitcast double 0.0 to i64
  %call51 = call ptr @axm_vec_fill(i64 0, i64 %cast50)
  store ptr %call51, ptr %a52
  %ld53 = load ptr, ptr %a42
  %ld54 = load i64, ptr %a27
  call void @axm_vec_set(ptr %ld53, i64 0, i64 %ld54)
  %ld55 = load ptr, ptr %a42
  %ld56 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld55, i64 1, i64 %ld56)
  %ld57 = load ptr, ptr %a42
  %ld58 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld57, i64 2, i64 %ld58)
  %ld59 = load ptr, ptr %a42
  %ld60 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld59, i64 3, i64 %ld60)
  %ld61 = load ptr, ptr %a42
  %ld62 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld61, i64 4, i64 %ld62)
  %ld63 = load i64, ptr %a27
  %ld64 = load ptr, ptr %a2
  %ld65 = load ptr, ptr %a46
  %ld66 = load ptr, ptr %a40
  %ld67 = load ptr, ptr %a49
  %ld68 = load ptr, ptr %a42
  %ld69 = load ptr, ptr %a52
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_233, i64 %ld63, ptr %ld64, ptr %ld65, ptr %ld66, ptr %ld67, ptr %ld68, ptr %ld69)
  %ld70 = load ptr, ptr %a40
  ret ptr %ld70
}


define internal ptr @axm_fn_cuda_f64_softmax(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a43 = alloca ptr
  %a40 = alloca ptr
  %a36 = alloca ptr
  %a32 = alloca ptr
  %a30 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld6 = load i64, ptr %a2
  %call7 = call i32 @axm_cmp_i64(i64 %ld6, i64 0)
  %cmp8 = icmp ne i32 %call7, 2
  br i1 %cmp8, label %logic_short10, label %logic_next9
logic_end5:
  %ld14 = load i1, ptr %a4
  br i1 %ld14, label %when_then15, label %when_end16
logic_next9:
  %ld11 = load i64, ptr %a3
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp ne i32 %call12, 2
  store i1 %cmp13, ptr %a4
  br label %logic_end5
logic_short10:
  store i1 true, ptr %a4
  br label %logic_end5
when_then15:
  call void @axm_trap(ptr @axm_str_234)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %ld19 = load i64, ptr %a2
  %ld20 = load i64, ptr %a3
  %bin21 = mul i64 %ld19, %ld20
  %cmp22 = icmp eq i64 %call18, %bin21
  %bin23 = xor i1 %cmp22, true
  br i1 %bin23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap(ptr @axm_str_235)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a1
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %cast28 = bitcast double 0.0 to i64
  %call29 = call ptr @axm_vec_fill(i64 %call27, i64 %cast28)
  store ptr %call29, ptr %a30
  %call31 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call31, ptr %a32
  %ld33 = load ptr, ptr %a1
  %call34 = call i64 @axm_vec_len(ptr %ld33)
  %call35 = call ptr @axm_vec_fill(i64 1, i64 %call34)
  store ptr %call35, ptr %a36
  %ld37 = load ptr, ptr %a1
  %call38 = call i64 @axm_vec_len(ptr %ld37)
  %call39 = call ptr @axm_vec_fill(i64 1, i64 %call38)
  store ptr %call39, ptr %a40
  %cast41 = bitcast double 0.0 to i64
  %call42 = call ptr @axm_vec_fill(i64 0, i64 %cast41)
  store ptr %call42, ptr %a43
  %ld44 = load ptr, ptr %a32
  %ld45 = load i64, ptr %a2
  call void @axm_vec_set(ptr %ld44, i64 0, i64 %ld45)
  %ld46 = load ptr, ptr %a32
  %ld47 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld46, i64 1, i64 %ld47)
  %ld48 = load i64, ptr %a2
  %ld49 = load ptr, ptr %a1
  %ld50 = load ptr, ptr %a36
  %ld51 = load ptr, ptr %a30
  %ld52 = load ptr, ptr %a40
  %ld53 = load ptr, ptr %a32
  %ld54 = load ptr, ptr %a43
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_236, i64 %ld48, ptr %ld49, ptr %ld50, ptr %ld51, ptr %ld52, ptr %ld53, ptr %ld54)
  %ld55 = load ptr, ptr %a30
  ret ptr %ld55
}


define internal ptr @axm_fn_cuda_f32_unary(i64 %p0, ptr %p1) {
entry:
  %a26 = alloca ptr
  %a23 = alloca ptr
  %a20 = alloca ptr
  %a17 = alloca ptr
  %a10 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %cast7 = bitcast float 0.0 to i32
  %cast8 = zext i32 %cast7 to i64
  %call9 = call ptr @axm_vec_fill(i64 %ld6, i64 %cast8)
  store ptr %call9, ptr %a10
  %ld11 = load i64, ptr %a5
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp eq i32 %call12, 2
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  %call16 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call16, ptr %a17
  %ld18 = load i64, ptr %a5
  %call19 = call ptr @axm_vec_fill(i64 1, i64 %ld18)
  store ptr %call19, ptr %a20
  %ld21 = load i64, ptr %a5
  %call22 = call ptr @axm_vec_fill(i64 1, i64 %ld21)
  store ptr %call22, ptr %a23
  %cast24 = bitcast double 0.0 to i64
  %call25 = call ptr @axm_vec_fill(i64 0, i64 %cast24)
  store ptr %call25, ptr %a26
  %ld27 = load ptr, ptr %a17
  %ld28 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld27, i64 0, i64 %ld28)
  %ld29 = load ptr, ptr %a17
  %ld30 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld29, i64 1, i64 %ld30)
  %ld31 = load i64, ptr %a5
  %ld32 = load ptr, ptr %a2
  %ld33 = load ptr, ptr %a20
  %ld34 = load ptr, ptr %a10
  %ld35 = load ptr, ptr %a23
  %ld36 = load ptr, ptr %a17
  %ld37 = load ptr, ptr %a26
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_237, i64 %ld31, ptr %ld32, ptr %ld33, ptr %ld34, ptr %ld35, ptr %ld36, ptr %ld37)
  br label %when_end15
when_end15:
  %ld38 = load ptr, ptr %a10
  ret ptr %ld38
}


define internal ptr @axm_fn_cuda_f32_binary(i64 %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5) {
entry:
  %a89 = alloca i64
  %a81 = alloca i64
  %a79 = alloca ptr
  %a70 = alloca ptr
  %a66 = alloca ptr
  %a63 = alloca ptr
  %a60 = alloca ptr
  %a58 = alloca ptr
  %a51 = alloca ptr
  %a18 = alloca i1
  %a12 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a4
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a4
  %call11 = call i64 @axm_fn_cuda_shape_size(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load i64, ptr %a9
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 8)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %when_then16, label %when_end17
when_then16:
  call void @axm_trap(ptr @axm_str_221)
  unreachable
when_end17:
  %ld20 = load ptr, ptr %a5
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  %ld22 = load i64, ptr %a9
  %cmp23 = icmp eq i64 %call21, %ld22
  %bin24 = xor i1 %cmp23, true
  br i1 %bin24, label %logic_short26, label %logic_next25
logic_end19:
  %ld32 = load i1, ptr %a18
  br i1 %ld32, label %when_then33, label %when_end34
logic_next25:
  %ld27 = load ptr, ptr %a6
  %call28 = call i64 @axm_vec_len(ptr %ld27)
  %ld29 = load i64, ptr %a9
  %cmp30 = icmp eq i64 %call28, %ld29
  %bin31 = xor i1 %cmp30, true
  store i1 %bin31, ptr %a18
  br label %logic_end19
logic_short26:
  store i1 true, ptr %a18
  br label %logic_end19
when_then33:
  call void @axm_trap(ptr @axm_str_222)
  unreachable
when_end34:
  %ld35 = load i64, ptr %a12
  %call36 = call i32 @axm_cmp_i64(i64 %ld35, i64 0)
  %cmp37 = icmp eq i32 %call36, 2
  br i1 %cmp37, label %when_then38, label %when_end39
when_then38:
  %ld40 = load ptr, ptr %a4
  %ld41 = load ptr, ptr %a5
  %ld42 = load ptr, ptr %a6
  %ld43 = load ptr, ptr %a2
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %ld45 = load ptr, ptr %a3
  %call46 = call i64 @axm_vec_len(ptr %ld45)
  call void @axm_fn_cuda_validate_binary(ptr %ld40, ptr %ld41, ptr %ld42, i64 %call44, i64 %call46)
  br label %when_end39
when_end39:
  %ld47 = load i64, ptr %a12
  %cast48 = bitcast float 0.0 to i32
  %cast49 = zext i32 %cast48 to i64
  %call50 = call ptr @axm_vec_fill(i64 %ld47, i64 %cast49)
  store ptr %call50, ptr %a51
  %ld52 = load i64, ptr %a12
  %call53 = call i32 @axm_cmp_i64(i64 %ld52, i64 0)
  %cmp54 = icmp eq i32 %call53, 2
  br i1 %cmp54, label %when_then55, label %when_end56
when_then55:
  %call57 = call ptr @axm_vec_fill(i64 27, i64 0)
  store ptr %call57, ptr %a58
  %call59 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call59, ptr %a60
  %ld61 = load i64, ptr %a12
  %call62 = call ptr @axm_vec_fill(i64 1, i64 %ld61)
  store ptr %call62, ptr %a63
  %cast64 = bitcast double 0.0 to i64
  %call65 = call ptr @axm_vec_fill(i64 0, i64 %cast64)
  store ptr %call65, ptr %a66
  %ld67 = load ptr, ptr %a2
  %ld68 = load ptr, ptr %a3
  %call69 = call ptr @axm_fn_cuda_flat_f32_2(ptr %ld67, ptr %ld68)
  store ptr %call69, ptr %a70
  %ld71 = load ptr, ptr %a58
  %ld72 = load i64, ptr %a12
  call void @axm_vec_set(ptr %ld71, i64 0, i64 %ld72)
  %ld73 = load ptr, ptr %a58
  %ld74 = load i64, ptr %a9
  call void @axm_vec_set(ptr %ld73, i64 1, i64 %ld74)
  %ld75 = load ptr, ptr %a58
  %ld76 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld75, i64 2, i64 %ld76)
  %ld77 = load i64, ptr %a9
  %call78 = call ptr @axm_range(i64 0, i64 %ld77, i64 1)
  store ptr %call78, ptr %a79
  %call80 = call i64 @axm_vec_len(ptr %call78)
  store i64 0, ptr %a81
  br label %iter_hdr82
when_end56:
  %ld123 = load ptr, ptr %a51
  ret ptr %ld123
iter_hdr82:
  %ld85 = load i64, ptr %a81
  %cmp86 = icmp slt i64 %ld85, %call80
  br i1 %cmp86, label %iter_body83, label %iter_exit84
iter_body83:
  %ld87 = load ptr, ptr %a79
  %call88 = call i64 @axm_vec_at(ptr %ld87, i64 %ld85)
  store i64 %call88, ptr %a89
  %ld90 = load ptr, ptr %a58
  %ld91 = load i64, ptr %a89
  %bin92 = add i64 3, %ld91
  %ld93 = load ptr, ptr %a4
  %ld94 = load i64, ptr %a89
  %call95 = call i64 @axm_vec_at(ptr %ld93, i64 %ld94)
  call void @axm_vec_set(ptr %ld90, i64 %bin92, i64 %call95)
  %ld96 = load ptr, ptr %a58
  %ld97 = load i64, ptr %a89
  %bin98 = add i64 11, %ld97
  %ld99 = load ptr, ptr %a5
  %ld100 = load i64, ptr %a89
  %call101 = call i64 @axm_vec_at(ptr %ld99, i64 %ld100)
  call void @axm_vec_set(ptr %ld96, i64 %bin98, i64 %call101)
  %ld102 = load ptr, ptr %a58
  %ld103 = load i64, ptr %a89
  %bin104 = add i64 19, %ld103
  %ld105 = load ptr, ptr %a6
  %ld106 = load i64, ptr %a89
  %call107 = call i64 @axm_vec_at(ptr %ld105, i64 %ld106)
  call void @axm_vec_set(ptr %ld102, i64 %bin104, i64 %call107)
  %ld108 = load i64, ptr %a81
  %bin109 = add i64 %ld108, 1
  store i64 %bin109, ptr %a81
  br label %iter_hdr82
iter_exit84:
  %ld110 = load ptr, ptr %a60
  %ld111 = load ptr, ptr %a2
  %call112 = call i64 @axm_vec_len(ptr %ld111)
  call void @axm_vec_set(ptr %ld110, i64 0, i64 %call112)
  %ld113 = load ptr, ptr %a60
  %ld114 = load ptr, ptr %a3
  %call115 = call i64 @axm_vec_len(ptr %ld114)
  call void @axm_vec_set(ptr %ld113, i64 1, i64 %call115)
  %ld116 = load i64, ptr %a12
  %ld117 = load ptr, ptr %a70
  %ld118 = load ptr, ptr %a60
  %ld119 = load ptr, ptr %a51
  %ld120 = load ptr, ptr %a63
  %ld121 = load ptr, ptr %a58
  %ld122 = load ptr, ptr %a66
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_238, i64 %ld116, ptr %ld117, ptr %ld118, ptr %ld119, ptr %ld120, ptr %ld121, ptr %ld122)
  br label %when_end56
}


define internal ptr @axm_fn_cuda_f32_matmul(ptr %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a67 = alloca ptr
  %a63 = alloca ptr
  %a60 = alloca ptr
  %a55 = alloca ptr
  %a53 = alloca ptr
  %a51 = alloca ptr
  %a24 = alloca i1
  %a6 = alloca i1
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld8 = load i64, ptr %a3
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld21 = load i1, ptr %a6
  br i1 %ld21, label %when_then22, label %when_end23
logic_next11:
  %ld13 = load i64, ptr %a4
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 0)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %logic_short17, label %logic_next16
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next16:
  %ld18 = load i64, ptr %a5
  %call19 = call i32 @axm_cmp_i64(i64 %ld18, i64 0)
  %cmp20 = icmp ne i32 %call19, 2
  store i1 %cmp20, ptr %a6
  br label %logic_end7
logic_short17:
  store i1 true, ptr %a6
  br label %logic_end7
when_then22:
  call void @axm_trap(ptr @axm_str_224)
  unreachable
when_end23:
  %ld26 = load ptr, ptr %a1
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %ld28 = load i64, ptr %a3
  %ld29 = load i64, ptr %a5
  %bin30 = mul i64 %ld28, %ld29
  %cmp31 = icmp eq i64 %call27, %bin30
  %bin32 = xor i1 %cmp31, true
  br i1 %bin32, label %logic_short34, label %logic_next33
logic_end25:
  %ld42 = load i1, ptr %a24
  br i1 %ld42, label %when_then43, label %when_end44
logic_next33:
  %ld35 = load ptr, ptr %a2
  %call36 = call i64 @axm_vec_len(ptr %ld35)
  %ld37 = load i64, ptr %a5
  %ld38 = load i64, ptr %a4
  %bin39 = mul i64 %ld37, %ld38
  %cmp40 = icmp eq i64 %call36, %bin39
  %bin41 = xor i1 %cmp40, true
  store i1 %bin41, ptr %a24
  br label %logic_end25
logic_short34:
  store i1 true, ptr %a24
  br label %logic_end25
when_then43:
  call void @axm_trap(ptr @axm_str_225)
  unreachable
when_end44:
  %ld45 = load i64, ptr %a3
  %ld46 = load i64, ptr %a4
  %bin47 = mul i64 %ld45, %ld46
  %cast48 = bitcast float 0.0 to i32
  %cast49 = zext i32 %cast48 to i64
  %call50 = call ptr @axm_vec_fill(i64 %bin47, i64 %cast49)
  store ptr %call50, ptr %a51
  %call52 = call ptr @axm_vec_fill(i64 3, i64 0)
  store ptr %call52, ptr %a53
  %call54 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call54, ptr %a55
  %ld56 = load i64, ptr %a3
  %ld57 = load i64, ptr %a4
  %bin58 = mul i64 %ld56, %ld57
  %call59 = call ptr @axm_vec_fill(i64 1, i64 %bin58)
  store ptr %call59, ptr %a60
  %cast61 = bitcast double 0.0 to i64
  %call62 = call ptr @axm_vec_fill(i64 0, i64 %cast61)
  store ptr %call62, ptr %a63
  %ld64 = load ptr, ptr %a1
  %ld65 = load ptr, ptr %a2
  %call66 = call ptr @axm_fn_cuda_flat_f32_2(ptr %ld64, ptr %ld65)
  store ptr %call66, ptr %a67
  %ld68 = load ptr, ptr %a53
  %ld69 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld68, i64 0, i64 %ld69)
  %ld70 = load ptr, ptr %a53
  %ld71 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld70, i64 1, i64 %ld71)
  %ld72 = load ptr, ptr %a53
  %ld73 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld72, i64 2, i64 %ld73)
  %ld74 = load ptr, ptr %a55
  %ld75 = load ptr, ptr %a1
  %call76 = call i64 @axm_vec_len(ptr %ld75)
  call void @axm_vec_set(ptr %ld74, i64 0, i64 %call76)
  %ld77 = load ptr, ptr %a55
  %ld78 = load ptr, ptr %a2
  %call79 = call i64 @axm_vec_len(ptr %ld78)
  call void @axm_vec_set(ptr %ld77, i64 1, i64 %call79)
  %ld80 = load i64, ptr %a3
  %ld81 = load i64, ptr %a4
  %bin82 = mul i64 %ld80, %ld81
  %ld83 = load ptr, ptr %a67
  %ld84 = load ptr, ptr %a55
  %ld85 = load ptr, ptr %a51
  %ld86 = load ptr, ptr %a60
  %ld87 = load ptr, ptr %a53
  %ld88 = load ptr, ptr %a63
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_239, i64 %bin82, ptr %ld83, ptr %ld84, ptr %ld85, ptr %ld86, ptr %ld87, ptr %ld88)
  %ld89 = load ptr, ptr %a51
  ret ptr %ld89
}


define internal ptr @axm_fn_cuda_f32_dot(ptr %p0, ptr %p1) {
entry:
  %a39 = alloca ptr
  %a35 = alloca ptr
  %a32 = alloca ptr
  %a30 = alloca ptr
  %a27 = alloca ptr
  %a24 = alloca ptr
  %a6 = alloca i1
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld8 = load i64, ptr %a5
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld18 = load i1, ptr %a6
  br i1 %ld18, label %when_then19, label %when_end20
logic_next11:
  %ld13 = load ptr, ptr %a2
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %ld15 = load i64, ptr %a5
  %cmp16 = icmp eq i64 %call14, %ld15
  %bin17 = xor i1 %cmp16, true
  store i1 %bin17, ptr %a6
  br label %logic_end7
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
when_then19:
  call void @axm_trap(ptr @axm_str_227)
  unreachable
when_end20:
  %cast21 = bitcast float 0.0 to i32
  %cast22 = zext i32 %cast21 to i64
  %call23 = call ptr @axm_vec_fill(i64 1, i64 %cast22)
  store ptr %call23, ptr %a24
  %ld25 = load i64, ptr %a5
  %call26 = call ptr @axm_vec_fill(i64 1, i64 %ld25)
  store ptr %call26, ptr %a27
  %ld28 = load i64, ptr %a5
  %call29 = call ptr @axm_vec_fill(i64 2, i64 %ld28)
  store ptr %call29, ptr %a30
  %call31 = call ptr @axm_vec_fill(i64 1, i64 1)
  store ptr %call31, ptr %a32
  %cast33 = bitcast double 0.0 to i64
  %call34 = call ptr @axm_vec_fill(i64 0, i64 %cast33)
  store ptr %call34, ptr %a35
  %ld36 = load ptr, ptr %a1
  %ld37 = load ptr, ptr %a2
  %call38 = call ptr @axm_fn_cuda_flat_f32_2(ptr %ld36, ptr %ld37)
  store ptr %call38, ptr %a39
  %ld40 = load ptr, ptr %a39
  %ld41 = load ptr, ptr %a30
  %ld42 = load ptr, ptr %a24
  %ld43 = load ptr, ptr %a32
  %ld44 = load ptr, ptr %a27
  %ld45 = load ptr, ptr %a35
  call void @axm_fn_cuda_f32_launch1(ptr @axm_str_240, ptr %ld40, ptr %ld41, ptr %ld42, ptr %ld43, ptr %ld44, ptr %ld45)
  %ld46 = load ptr, ptr %a24
  ret ptr %ld46
}


define internal ptr @axm_fn_cuda_f32_reduce(i64 %p0, ptr %p1) {
entry:
  %a24 = alloca ptr
  %a21 = alloca ptr
  %a19 = alloca ptr
  %a16 = alloca ptr
  %a14 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %call7 = call i32 @axm_cmp_i64(i64 %ld6, i64 0)
  %cmp8 = icmp ne i32 %call7, 2
  br i1 %cmp8, label %when_then9, label %when_end10
when_then9:
  call void @axm_trap(ptr @axm_str_229)
  unreachable
when_end10:
  %cast11 = bitcast float 0.0 to i32
  %cast12 = zext i32 %cast11 to i64
  %call13 = call ptr @axm_vec_fill(i64 1, i64 %cast12)
  store ptr %call13, ptr %a14
  %call15 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call15, ptr %a16
  %ld17 = load i64, ptr %a5
  %call18 = call ptr @axm_vec_fill(i64 1, i64 %ld17)
  store ptr %call18, ptr %a19
  %call20 = call ptr @axm_vec_fill(i64 1, i64 1)
  store ptr %call20, ptr %a21
  %cast22 = bitcast double 0.0 to i64
  %call23 = call ptr @axm_vec_fill(i64 0, i64 %cast22)
  store ptr %call23, ptr %a24
  %ld25 = load ptr, ptr %a16
  %ld26 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld25, i64 0, i64 %ld26)
  %ld27 = load ptr, ptr %a16
  %ld28 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld27, i64 1, i64 %ld28)
  %ld29 = load ptr, ptr %a2
  %ld30 = load ptr, ptr %a19
  %ld31 = load ptr, ptr %a14
  %ld32 = load ptr, ptr %a21
  %ld33 = load ptr, ptr %a16
  %ld34 = load ptr, ptr %a24
  call void @axm_fn_cuda_f32_launch1(ptr @axm_str_241, ptr %ld29, ptr %ld30, ptr %ld31, ptr %ld32, ptr %ld33, ptr %ld34)
  %ld35 = load ptr, ptr %a14
  ret ptr %ld35
}


define internal ptr @axm_fn_cuda_f32_axis(i64 %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a53 = alloca ptr
  %a50 = alloca ptr
  %a47 = alloca ptr
  %a43 = alloca ptr
  %a41 = alloca ptr
  %a27 = alloca i64
  %a6 = alloca i1
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld8 = load i64, ptr %a3
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld21 = load i1, ptr %a6
  br i1 %ld21, label %when_then22, label %when_end23
logic_next11:
  %ld13 = load i64, ptr %a4
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 0)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %logic_short17, label %logic_next16
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next16:
  %ld18 = load i64, ptr %a5
  %call19 = call i32 @axm_cmp_i64(i64 %ld18, i64 0)
  %cmp20 = icmp ne i32 %call19, 2
  store i1 %cmp20, ptr %a6
  br label %logic_end7
logic_short17:
  store i1 true, ptr %a6
  br label %logic_end7
when_then22:
  call void @axm_trap(ptr @axm_str_231)
  unreachable
when_end23:
  %ld24 = load i64, ptr %a3
  %ld25 = load i64, ptr %a4
  %bin26 = mul i64 %ld24, %ld25
  store i64 %bin26, ptr %a27
  %ld28 = load ptr, ptr %a2
  %call29 = call i64 @axm_vec_len(ptr %ld28)
  %ld30 = load i64, ptr %a27
  %ld31 = load i64, ptr %a5
  %bin32 = mul i64 %ld30, %ld31
  %cmp33 = icmp eq i64 %call29, %bin32
  %bin34 = xor i1 %cmp33, true
  br i1 %bin34, label %when_then35, label %when_end36
when_then35:
  call void @axm_trap(ptr @axm_str_232)
  unreachable
when_end36:
  %ld37 = load i64, ptr %a27
  %cast38 = bitcast float 0.0 to i32
  %cast39 = zext i32 %cast38 to i64
  %call40 = call ptr @axm_vec_fill(i64 %ld37, i64 %cast39)
  store ptr %call40, ptr %a41
  %call42 = call ptr @axm_vec_fill(i64 5, i64 0)
  store ptr %call42, ptr %a43
  %ld44 = load ptr, ptr %a2
  %call45 = call i64 @axm_vec_len(ptr %ld44)
  %call46 = call ptr @axm_vec_fill(i64 1, i64 %call45)
  store ptr %call46, ptr %a47
  %ld48 = load i64, ptr %a27
  %call49 = call ptr @axm_vec_fill(i64 1, i64 %ld48)
  store ptr %call49, ptr %a50
  %cast51 = bitcast double 0.0 to i64
  %call52 = call ptr @axm_vec_fill(i64 0, i64 %cast51)
  store ptr %call52, ptr %a53
  %ld54 = load ptr, ptr %a43
  %ld55 = load i64, ptr %a27
  call void @axm_vec_set(ptr %ld54, i64 0, i64 %ld55)
  %ld56 = load ptr, ptr %a43
  %ld57 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld56, i64 1, i64 %ld57)
  %ld58 = load ptr, ptr %a43
  %ld59 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld58, i64 2, i64 %ld59)
  %ld60 = load ptr, ptr %a43
  %ld61 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld60, i64 3, i64 %ld61)
  %ld62 = load ptr, ptr %a43
  %ld63 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld62, i64 4, i64 %ld63)
  %ld64 = load i64, ptr %a27
  %ld65 = load ptr, ptr %a2
  %ld66 = load ptr, ptr %a47
  %ld67 = load ptr, ptr %a41
  %ld68 = load ptr, ptr %a50
  %ld69 = load ptr, ptr %a43
  %ld70 = load ptr, ptr %a53
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_242, i64 %ld64, ptr %ld65, ptr %ld66, ptr %ld67, ptr %ld68, ptr %ld69, ptr %ld70)
  %ld71 = load ptr, ptr %a41
  ret ptr %ld71
}


define internal ptr @axm_fn_cuda_f32_softmax(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a44 = alloca ptr
  %a41 = alloca ptr
  %a37 = alloca ptr
  %a33 = alloca ptr
  %a31 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld6 = load i64, ptr %a2
  %call7 = call i32 @axm_cmp_i64(i64 %ld6, i64 0)
  %cmp8 = icmp ne i32 %call7, 2
  br i1 %cmp8, label %logic_short10, label %logic_next9
logic_end5:
  %ld14 = load i1, ptr %a4
  br i1 %ld14, label %when_then15, label %when_end16
logic_next9:
  %ld11 = load i64, ptr %a3
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp ne i32 %call12, 2
  store i1 %cmp13, ptr %a4
  br label %logic_end5
logic_short10:
  store i1 true, ptr %a4
  br label %logic_end5
when_then15:
  call void @axm_trap(ptr @axm_str_234)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %ld19 = load i64, ptr %a2
  %ld20 = load i64, ptr %a3
  %bin21 = mul i64 %ld19, %ld20
  %cmp22 = icmp eq i64 %call18, %bin21
  %bin23 = xor i1 %cmp22, true
  br i1 %bin23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap(ptr @axm_str_235)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a1
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %cast28 = bitcast float 0.0 to i32
  %cast29 = zext i32 %cast28 to i64
  %call30 = call ptr @axm_vec_fill(i64 %call27, i64 %cast29)
  store ptr %call30, ptr %a31
  %call32 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call32, ptr %a33
  %ld34 = load ptr, ptr %a1
  %call35 = call i64 @axm_vec_len(ptr %ld34)
  %call36 = call ptr @axm_vec_fill(i64 1, i64 %call35)
  store ptr %call36, ptr %a37
  %ld38 = load ptr, ptr %a1
  %call39 = call i64 @axm_vec_len(ptr %ld38)
  %call40 = call ptr @axm_vec_fill(i64 1, i64 %call39)
  store ptr %call40, ptr %a41
  %cast42 = bitcast double 0.0 to i64
  %call43 = call ptr @axm_vec_fill(i64 0, i64 %cast42)
  store ptr %call43, ptr %a44
  %ld45 = load ptr, ptr %a33
  %ld46 = load i64, ptr %a2
  call void @axm_vec_set(ptr %ld45, i64 0, i64 %ld46)
  %ld47 = load ptr, ptr %a33
  %ld48 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld47, i64 1, i64 %ld48)
  %ld49 = load i64, ptr %a2
  %ld50 = load ptr, ptr %a1
  %ld51 = load ptr, ptr %a37
  %ld52 = load ptr, ptr %a31
  %ld53 = load ptr, ptr %a41
  %ld54 = load ptr, ptr %a33
  %ld55 = load ptr, ptr %a44
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_243, i64 %ld49, ptr %ld50, ptr %ld51, ptr %ld52, ptr %ld53, ptr %ld54, ptr %ld55)
  %ld56 = load ptr, ptr %a31
  ret ptr %ld56
}


define internal ptr @axm_fn_cuda_flat_f16_2(ptr %p0, ptr %p1) {
entry:
  %a35 = alloca i16
  %a26 = alloca i64
  %a24 = alloca ptr
  %a17 = alloca i16
  %a8 = alloca i64
  %a6 = alloca ptr
  %a4 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %call3 = call ptr @axm_vec_new(i64 0)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a1
  store ptr %ld5, ptr %a6
  %call7 = call i64 @axm_vec_len(ptr %ld5)
  store i64 0, ptr %a8
  br label %iter_hdr9
iter_hdr9:
  %ld12 = load i64, ptr %a8
  %cmp13 = icmp slt i64 %ld12, %call7
  br i1 %cmp13, label %iter_body10, label %iter_exit11
iter_body10:
  %ld14 = load ptr, ptr %a6
  %call15 = call i64 @axm_vec_at(ptr %ld14, i64 %ld12)
  %cast16 = trunc i64 %call15 to i16
  store i16 %cast16, ptr %a17
  %ld18 = load ptr, ptr %a4
  %ld19 = load i16, ptr %a17
  %cast20 = sext i16 %ld19 to i64
  call void @axm_vec_push(ptr %ld18, i64 %cast20)
  %ld21 = load i64, ptr %a8
  %bin22 = add i64 %ld21, 1
  store i64 %bin22, ptr %a8
  br label %iter_hdr9
iter_exit11:
  %ld23 = load ptr, ptr %a2
  store ptr %ld23, ptr %a24
  %call25 = call i64 @axm_vec_len(ptr %ld23)
  store i64 0, ptr %a26
  br label %iter_hdr27
iter_hdr27:
  %ld30 = load i64, ptr %a26
  %cmp31 = icmp slt i64 %ld30, %call25
  br i1 %cmp31, label %iter_body28, label %iter_exit29
iter_body28:
  %ld32 = load ptr, ptr %a24
  %call33 = call i64 @axm_vec_at(ptr %ld32, i64 %ld30)
  %cast34 = trunc i64 %call33 to i16
  store i16 %cast34, ptr %a35
  %ld36 = load ptr, ptr %a4
  %ld37 = load i16, ptr %a35
  %cast38 = sext i16 %ld37 to i64
  call void @axm_vec_push(ptr %ld36, i64 %cast38)
  %ld39 = load i64, ptr %a26
  %bin40 = add i64 %ld39, 1
  store i64 %bin40, ptr %a26
  br label %iter_hdr27
iter_exit29:
  %ld41 = load ptr, ptr %a4
  ret ptr %ld41
}


define internal void @axm_fn_cuda_f16_launch(ptr %p0, i64 %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5, ptr %p6, ptr %p7) {
entry:
  %a8 = alloca ptr
  %a7 = alloca ptr
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  store ptr %p6, ptr %a7
  store ptr %p7, ptr %a8
  %ld9 = load i64, ptr %a2
  %call10 = call i32 @axm_cmp_i64(i64 %ld9, i64 0)
  %cmp11 = icmp eq i32 %call10, 2
  br i1 %cmp11, label %when_then12, label %when_end13
when_then12:
  %call14 = call i64 @axm_fn_cuda_module()
  %ld15 = load ptr, ptr %a1
  %ld16 = load i64, ptr %a2
  %call17 = call i64 @axm_fn_cuda_grid(i64 %ld16)
  %ld18 = load ptr, ptr %a3
  %ld19 = load ptr, ptr %a4
  %ld20 = load ptr, ptr %a5
  %ld21 = load ptr, ptr %a6
  %ld22 = load ptr, ptr %a7
  %ld23 = load ptr, ptr %a8
  %call24 = call i64 @axm_cuda_launch(i64 %call14, ptr %ld15, i64 %call17, i64 1, i64 1, i64 256, i64 1, i64 1, i64 0, i64 2, ptr %ld18, ptr %ld19, ptr %ld20, ptr %ld21, ptr %ld22, ptr %ld23)
  call void @axm_fn_cuda_check(i64 %call24)
  br label %when_end13
when_end13:
  ret void
}


define internal void @axm_fn_cuda_f16_launch1(ptr %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5, ptr %p6) {
entry:
  %a7 = alloca ptr
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  store ptr %p6, ptr %a7
  %call8 = call i64 @axm_fn_cuda_module()
  %ld9 = load ptr, ptr %a1
  %ld10 = load ptr, ptr %a2
  %ld11 = load ptr, ptr %a3
  %ld12 = load ptr, ptr %a4
  %ld13 = load ptr, ptr %a5
  %ld14 = load ptr, ptr %a6
  %ld15 = load ptr, ptr %a7
  %call16 = call i64 @axm_cuda_launch(i64 %call8, ptr %ld9, i64 1, i64 1, i64 1, i64 1, i64 1, i64 1, i64 0, i64 2, ptr %ld10, ptr %ld11, ptr %ld12, ptr %ld13, ptr %ld14, ptr %ld15)
  call void @axm_fn_cuda_check(i64 %call16)
  ret void
}


define internal ptr @axm_fn_cuda_f16_unary(i64 %p0, ptr %p1) {
entry:
  %a25 = alloca ptr
  %a22 = alloca ptr
  %a19 = alloca ptr
  %a16 = alloca ptr
  %a9 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %cast7 = sext i16 0 to i64
  %call8 = call ptr @axm_vec_fill(i64 %ld6, i64 %cast7)
  store ptr %call8, ptr %a9
  %ld10 = load i64, ptr %a5
  %call11 = call i32 @axm_cmp_i64(i64 %ld10, i64 0)
  %cmp12 = icmp eq i32 %call11, 2
  br i1 %cmp12, label %when_then13, label %when_end14
when_then13:
  %call15 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call15, ptr %a16
  %ld17 = load i64, ptr %a5
  %call18 = call ptr @axm_vec_fill(i64 1, i64 %ld17)
  store ptr %call18, ptr %a19
  %ld20 = load i64, ptr %a5
  %call21 = call ptr @axm_vec_fill(i64 1, i64 %ld20)
  store ptr %call21, ptr %a22
  %cast23 = bitcast double 0.0 to i64
  %call24 = call ptr @axm_vec_fill(i64 0, i64 %cast23)
  store ptr %call24, ptr %a25
  %ld26 = load ptr, ptr %a16
  %ld27 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld26, i64 0, i64 %ld27)
  %ld28 = load ptr, ptr %a16
  %ld29 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld28, i64 1, i64 %ld29)
  %ld30 = load i64, ptr %a5
  %ld31 = load ptr, ptr %a2
  %ld32 = load ptr, ptr %a19
  %ld33 = load ptr, ptr %a9
  %ld34 = load ptr, ptr %a22
  %ld35 = load ptr, ptr %a16
  %ld36 = load ptr, ptr %a25
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_244, i64 %ld30, ptr %ld31, ptr %ld32, ptr %ld33, ptr %ld34, ptr %ld35, ptr %ld36)
  br label %when_end14
when_end14:
  %ld37 = load ptr, ptr %a9
  ret ptr %ld37
}


define internal ptr @axm_fn_cuda_f16_binary(i64 %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5) {
entry:
  %a88 = alloca i64
  %a80 = alloca i64
  %a78 = alloca ptr
  %a69 = alloca ptr
  %a65 = alloca ptr
  %a62 = alloca ptr
  %a59 = alloca ptr
  %a57 = alloca ptr
  %a50 = alloca ptr
  %a18 = alloca i1
  %a12 = alloca i64
  %a9 = alloca i64
  %a6 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a4
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld10 = load ptr, ptr %a4
  %call11 = call i64 @axm_fn_cuda_shape_size(ptr %ld10)
  store i64 %call11, ptr %a12
  %ld13 = load i64, ptr %a9
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 8)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %when_then16, label %when_end17
when_then16:
  call void @axm_trap(ptr @axm_str_221)
  unreachable
when_end17:
  %ld20 = load ptr, ptr %a5
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  %ld22 = load i64, ptr %a9
  %cmp23 = icmp eq i64 %call21, %ld22
  %bin24 = xor i1 %cmp23, true
  br i1 %bin24, label %logic_short26, label %logic_next25
logic_end19:
  %ld32 = load i1, ptr %a18
  br i1 %ld32, label %when_then33, label %when_end34
logic_next25:
  %ld27 = load ptr, ptr %a6
  %call28 = call i64 @axm_vec_len(ptr %ld27)
  %ld29 = load i64, ptr %a9
  %cmp30 = icmp eq i64 %call28, %ld29
  %bin31 = xor i1 %cmp30, true
  store i1 %bin31, ptr %a18
  br label %logic_end19
logic_short26:
  store i1 true, ptr %a18
  br label %logic_end19
when_then33:
  call void @axm_trap(ptr @axm_str_222)
  unreachable
when_end34:
  %ld35 = load i64, ptr %a12
  %call36 = call i32 @axm_cmp_i64(i64 %ld35, i64 0)
  %cmp37 = icmp eq i32 %call36, 2
  br i1 %cmp37, label %when_then38, label %when_end39
when_then38:
  %ld40 = load ptr, ptr %a4
  %ld41 = load ptr, ptr %a5
  %ld42 = load ptr, ptr %a6
  %ld43 = load ptr, ptr %a2
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %ld45 = load ptr, ptr %a3
  %call46 = call i64 @axm_vec_len(ptr %ld45)
  call void @axm_fn_cuda_validate_binary(ptr %ld40, ptr %ld41, ptr %ld42, i64 %call44, i64 %call46)
  br label %when_end39
when_end39:
  %ld47 = load i64, ptr %a12
  %cast48 = sext i16 0 to i64
  %call49 = call ptr @axm_vec_fill(i64 %ld47, i64 %cast48)
  store ptr %call49, ptr %a50
  %ld51 = load i64, ptr %a12
  %call52 = call i32 @axm_cmp_i64(i64 %ld51, i64 0)
  %cmp53 = icmp eq i32 %call52, 2
  br i1 %cmp53, label %when_then54, label %when_end55
when_then54:
  %call56 = call ptr @axm_vec_fill(i64 27, i64 0)
  store ptr %call56, ptr %a57
  %call58 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call58, ptr %a59
  %ld60 = load i64, ptr %a12
  %call61 = call ptr @axm_vec_fill(i64 1, i64 %ld60)
  store ptr %call61, ptr %a62
  %cast63 = bitcast double 0.0 to i64
  %call64 = call ptr @axm_vec_fill(i64 0, i64 %cast63)
  store ptr %call64, ptr %a65
  %ld66 = load ptr, ptr %a2
  %ld67 = load ptr, ptr %a3
  %call68 = call ptr @axm_fn_cuda_flat_f16_2(ptr %ld66, ptr %ld67)
  store ptr %call68, ptr %a69
  %ld70 = load ptr, ptr %a57
  %ld71 = load i64, ptr %a12
  call void @axm_vec_set(ptr %ld70, i64 0, i64 %ld71)
  %ld72 = load ptr, ptr %a57
  %ld73 = load i64, ptr %a9
  call void @axm_vec_set(ptr %ld72, i64 1, i64 %ld73)
  %ld74 = load ptr, ptr %a57
  %ld75 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld74, i64 2, i64 %ld75)
  %ld76 = load i64, ptr %a9
  %call77 = call ptr @axm_range(i64 0, i64 %ld76, i64 1)
  store ptr %call77, ptr %a78
  %call79 = call i64 @axm_vec_len(ptr %call77)
  store i64 0, ptr %a80
  br label %iter_hdr81
when_end55:
  %ld122 = load ptr, ptr %a50
  ret ptr %ld122
iter_hdr81:
  %ld84 = load i64, ptr %a80
  %cmp85 = icmp slt i64 %ld84, %call79
  br i1 %cmp85, label %iter_body82, label %iter_exit83
iter_body82:
  %ld86 = load ptr, ptr %a78
  %call87 = call i64 @axm_vec_at(ptr %ld86, i64 %ld84)
  store i64 %call87, ptr %a88
  %ld89 = load ptr, ptr %a57
  %ld90 = load i64, ptr %a88
  %bin91 = add i64 3, %ld90
  %ld92 = load ptr, ptr %a4
  %ld93 = load i64, ptr %a88
  %call94 = call i64 @axm_vec_at(ptr %ld92, i64 %ld93)
  call void @axm_vec_set(ptr %ld89, i64 %bin91, i64 %call94)
  %ld95 = load ptr, ptr %a57
  %ld96 = load i64, ptr %a88
  %bin97 = add i64 11, %ld96
  %ld98 = load ptr, ptr %a5
  %ld99 = load i64, ptr %a88
  %call100 = call i64 @axm_vec_at(ptr %ld98, i64 %ld99)
  call void @axm_vec_set(ptr %ld95, i64 %bin97, i64 %call100)
  %ld101 = load ptr, ptr %a57
  %ld102 = load i64, ptr %a88
  %bin103 = add i64 19, %ld102
  %ld104 = load ptr, ptr %a6
  %ld105 = load i64, ptr %a88
  %call106 = call i64 @axm_vec_at(ptr %ld104, i64 %ld105)
  call void @axm_vec_set(ptr %ld101, i64 %bin103, i64 %call106)
  %ld107 = load i64, ptr %a80
  %bin108 = add i64 %ld107, 1
  store i64 %bin108, ptr %a80
  br label %iter_hdr81
iter_exit83:
  %ld109 = load ptr, ptr %a59
  %ld110 = load ptr, ptr %a2
  %call111 = call i64 @axm_vec_len(ptr %ld110)
  call void @axm_vec_set(ptr %ld109, i64 0, i64 %call111)
  %ld112 = load ptr, ptr %a59
  %ld113 = load ptr, ptr %a3
  %call114 = call i64 @axm_vec_len(ptr %ld113)
  call void @axm_vec_set(ptr %ld112, i64 1, i64 %call114)
  %ld115 = load i64, ptr %a12
  %ld116 = load ptr, ptr %a69
  %ld117 = load ptr, ptr %a59
  %ld118 = load ptr, ptr %a50
  %ld119 = load ptr, ptr %a62
  %ld120 = load ptr, ptr %a57
  %ld121 = load ptr, ptr %a65
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_245, i64 %ld115, ptr %ld116, ptr %ld117, ptr %ld118, ptr %ld119, ptr %ld120, ptr %ld121)
  br label %when_end55
}


define internal ptr @axm_fn_cuda_f16_matmul(ptr %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a66 = alloca ptr
  %a62 = alloca ptr
  %a59 = alloca ptr
  %a54 = alloca ptr
  %a52 = alloca ptr
  %a50 = alloca ptr
  %a24 = alloca i1
  %a6 = alloca i1
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld8 = load i64, ptr %a3
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld21 = load i1, ptr %a6
  br i1 %ld21, label %when_then22, label %when_end23
logic_next11:
  %ld13 = load i64, ptr %a4
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 0)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %logic_short17, label %logic_next16
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next16:
  %ld18 = load i64, ptr %a5
  %call19 = call i32 @axm_cmp_i64(i64 %ld18, i64 0)
  %cmp20 = icmp ne i32 %call19, 2
  store i1 %cmp20, ptr %a6
  br label %logic_end7
logic_short17:
  store i1 true, ptr %a6
  br label %logic_end7
when_then22:
  call void @axm_trap(ptr @axm_str_224)
  unreachable
when_end23:
  %ld26 = load ptr, ptr %a1
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %ld28 = load i64, ptr %a3
  %ld29 = load i64, ptr %a5
  %bin30 = mul i64 %ld28, %ld29
  %cmp31 = icmp eq i64 %call27, %bin30
  %bin32 = xor i1 %cmp31, true
  br i1 %bin32, label %logic_short34, label %logic_next33
logic_end25:
  %ld42 = load i1, ptr %a24
  br i1 %ld42, label %when_then43, label %when_end44
logic_next33:
  %ld35 = load ptr, ptr %a2
  %call36 = call i64 @axm_vec_len(ptr %ld35)
  %ld37 = load i64, ptr %a5
  %ld38 = load i64, ptr %a4
  %bin39 = mul i64 %ld37, %ld38
  %cmp40 = icmp eq i64 %call36, %bin39
  %bin41 = xor i1 %cmp40, true
  store i1 %bin41, ptr %a24
  br label %logic_end25
logic_short34:
  store i1 true, ptr %a24
  br label %logic_end25
when_then43:
  call void @axm_trap(ptr @axm_str_225)
  unreachable
when_end44:
  %ld45 = load i64, ptr %a3
  %ld46 = load i64, ptr %a4
  %bin47 = mul i64 %ld45, %ld46
  %cast48 = sext i16 0 to i64
  %call49 = call ptr @axm_vec_fill(i64 %bin47, i64 %cast48)
  store ptr %call49, ptr %a50
  %call51 = call ptr @axm_vec_fill(i64 3, i64 0)
  store ptr %call51, ptr %a52
  %call53 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call53, ptr %a54
  %ld55 = load i64, ptr %a3
  %ld56 = load i64, ptr %a4
  %bin57 = mul i64 %ld55, %ld56
  %call58 = call ptr @axm_vec_fill(i64 1, i64 %bin57)
  store ptr %call58, ptr %a59
  %cast60 = bitcast double 0.0 to i64
  %call61 = call ptr @axm_vec_fill(i64 0, i64 %cast60)
  store ptr %call61, ptr %a62
  %ld63 = load ptr, ptr %a1
  %ld64 = load ptr, ptr %a2
  %call65 = call ptr @axm_fn_cuda_flat_f16_2(ptr %ld63, ptr %ld64)
  store ptr %call65, ptr %a66
  %ld67 = load ptr, ptr %a52
  %ld68 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld67, i64 0, i64 %ld68)
  %ld69 = load ptr, ptr %a52
  %ld70 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld69, i64 1, i64 %ld70)
  %ld71 = load ptr, ptr %a52
  %ld72 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld71, i64 2, i64 %ld72)
  %ld73 = load ptr, ptr %a54
  %ld74 = load ptr, ptr %a1
  %call75 = call i64 @axm_vec_len(ptr %ld74)
  call void @axm_vec_set(ptr %ld73, i64 0, i64 %call75)
  %ld76 = load ptr, ptr %a54
  %ld77 = load ptr, ptr %a2
  %call78 = call i64 @axm_vec_len(ptr %ld77)
  call void @axm_vec_set(ptr %ld76, i64 1, i64 %call78)
  %ld79 = load i64, ptr %a3
  %ld80 = load i64, ptr %a4
  %bin81 = mul i64 %ld79, %ld80
  %ld82 = load ptr, ptr %a66
  %ld83 = load ptr, ptr %a54
  %ld84 = load ptr, ptr %a50
  %ld85 = load ptr, ptr %a59
  %ld86 = load ptr, ptr %a52
  %ld87 = load ptr, ptr %a62
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_246, i64 %bin81, ptr %ld82, ptr %ld83, ptr %ld84, ptr %ld85, ptr %ld86, ptr %ld87)
  %ld88 = load ptr, ptr %a50
  ret ptr %ld88
}


define internal ptr @axm_fn_cuda_f16_dot(ptr %p0, ptr %p1) {
entry:
  %a38 = alloca ptr
  %a34 = alloca ptr
  %a31 = alloca ptr
  %a29 = alloca ptr
  %a26 = alloca ptr
  %a23 = alloca ptr
  %a6 = alloca i1
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld8 = load i64, ptr %a5
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld18 = load i1, ptr %a6
  br i1 %ld18, label %when_then19, label %when_end20
logic_next11:
  %ld13 = load ptr, ptr %a2
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %ld15 = load i64, ptr %a5
  %cmp16 = icmp eq i64 %call14, %ld15
  %bin17 = xor i1 %cmp16, true
  store i1 %bin17, ptr %a6
  br label %logic_end7
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
when_then19:
  call void @axm_trap(ptr @axm_str_227)
  unreachable
when_end20:
  %cast21 = sext i16 0 to i64
  %call22 = call ptr @axm_vec_fill(i64 1, i64 %cast21)
  store ptr %call22, ptr %a23
  %ld24 = load i64, ptr %a5
  %call25 = call ptr @axm_vec_fill(i64 1, i64 %ld24)
  store ptr %call25, ptr %a26
  %ld27 = load i64, ptr %a5
  %call28 = call ptr @axm_vec_fill(i64 2, i64 %ld27)
  store ptr %call28, ptr %a29
  %call30 = call ptr @axm_vec_fill(i64 1, i64 1)
  store ptr %call30, ptr %a31
  %cast32 = bitcast double 0.0 to i64
  %call33 = call ptr @axm_vec_fill(i64 0, i64 %cast32)
  store ptr %call33, ptr %a34
  %ld35 = load ptr, ptr %a1
  %ld36 = load ptr, ptr %a2
  %call37 = call ptr @axm_fn_cuda_flat_f16_2(ptr %ld35, ptr %ld36)
  store ptr %call37, ptr %a38
  %ld39 = load ptr, ptr %a38
  %ld40 = load ptr, ptr %a29
  %ld41 = load ptr, ptr %a23
  %ld42 = load ptr, ptr %a31
  %ld43 = load ptr, ptr %a26
  %ld44 = load ptr, ptr %a34
  call void @axm_fn_cuda_f16_launch1(ptr @axm_str_247, ptr %ld39, ptr %ld40, ptr %ld41, ptr %ld42, ptr %ld43, ptr %ld44)
  %ld45 = load ptr, ptr %a23
  ret ptr %ld45
}


define internal ptr @axm_fn_cuda_f16_reduce(i64 %p0, ptr %p1) {
entry:
  %a23 = alloca ptr
  %a20 = alloca ptr
  %a18 = alloca ptr
  %a15 = alloca ptr
  %a13 = alloca ptr
  %a5 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %call7 = call i32 @axm_cmp_i64(i64 %ld6, i64 0)
  %cmp8 = icmp ne i32 %call7, 2
  br i1 %cmp8, label %when_then9, label %when_end10
when_then9:
  call void @axm_trap(ptr @axm_str_229)
  unreachable
when_end10:
  %cast11 = sext i16 0 to i64
  %call12 = call ptr @axm_vec_fill(i64 1, i64 %cast11)
  store ptr %call12, ptr %a13
  %call14 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call14, ptr %a15
  %ld16 = load i64, ptr %a5
  %call17 = call ptr @axm_vec_fill(i64 1, i64 %ld16)
  store ptr %call17, ptr %a18
  %call19 = call ptr @axm_vec_fill(i64 1, i64 1)
  store ptr %call19, ptr %a20
  %cast21 = bitcast double 0.0 to i64
  %call22 = call ptr @axm_vec_fill(i64 0, i64 %cast21)
  store ptr %call22, ptr %a23
  %ld24 = load ptr, ptr %a15
  %ld25 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld24, i64 0, i64 %ld25)
  %ld26 = load ptr, ptr %a15
  %ld27 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld26, i64 1, i64 %ld27)
  %ld28 = load ptr, ptr %a2
  %ld29 = load ptr, ptr %a18
  %ld30 = load ptr, ptr %a13
  %ld31 = load ptr, ptr %a20
  %ld32 = load ptr, ptr %a15
  %ld33 = load ptr, ptr %a23
  call void @axm_fn_cuda_f16_launch1(ptr @axm_str_248, ptr %ld28, ptr %ld29, ptr %ld30, ptr %ld31, ptr %ld32, ptr %ld33)
  %ld34 = load ptr, ptr %a13
  ret ptr %ld34
}


define internal ptr @axm_fn_cuda_f16_axis(i64 %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a52 = alloca ptr
  %a49 = alloca ptr
  %a46 = alloca ptr
  %a42 = alloca ptr
  %a40 = alloca ptr
  %a27 = alloca i64
  %a6 = alloca i1
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i64 %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld8 = load i64, ptr %a3
  %call9 = call i32 @axm_cmp_i64(i64 %ld8, i64 0)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %logic_short12, label %logic_next11
logic_end7:
  %ld21 = load i1, ptr %a6
  br i1 %ld21, label %when_then22, label %when_end23
logic_next11:
  %ld13 = load i64, ptr %a4
  %call14 = call i32 @axm_cmp_i64(i64 %ld13, i64 0)
  %cmp15 = icmp ne i32 %call14, 2
  br i1 %cmp15, label %logic_short17, label %logic_next16
logic_short12:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next16:
  %ld18 = load i64, ptr %a5
  %call19 = call i32 @axm_cmp_i64(i64 %ld18, i64 0)
  %cmp20 = icmp ne i32 %call19, 2
  store i1 %cmp20, ptr %a6
  br label %logic_end7
logic_short17:
  store i1 true, ptr %a6
  br label %logic_end7
when_then22:
  call void @axm_trap(ptr @axm_str_231)
  unreachable
when_end23:
  %ld24 = load i64, ptr %a3
  %ld25 = load i64, ptr %a4
  %bin26 = mul i64 %ld24, %ld25
  store i64 %bin26, ptr %a27
  %ld28 = load ptr, ptr %a2
  %call29 = call i64 @axm_vec_len(ptr %ld28)
  %ld30 = load i64, ptr %a27
  %ld31 = load i64, ptr %a5
  %bin32 = mul i64 %ld30, %ld31
  %cmp33 = icmp eq i64 %call29, %bin32
  %bin34 = xor i1 %cmp33, true
  br i1 %bin34, label %when_then35, label %when_end36
when_then35:
  call void @axm_trap(ptr @axm_str_232)
  unreachable
when_end36:
  %ld37 = load i64, ptr %a27
  %cast38 = sext i16 0 to i64
  %call39 = call ptr @axm_vec_fill(i64 %ld37, i64 %cast38)
  store ptr %call39, ptr %a40
  %call41 = call ptr @axm_vec_fill(i64 5, i64 0)
  store ptr %call41, ptr %a42
  %ld43 = load ptr, ptr %a2
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %call45 = call ptr @axm_vec_fill(i64 1, i64 %call44)
  store ptr %call45, ptr %a46
  %ld47 = load i64, ptr %a27
  %call48 = call ptr @axm_vec_fill(i64 1, i64 %ld47)
  store ptr %call48, ptr %a49
  %cast50 = bitcast double 0.0 to i64
  %call51 = call ptr @axm_vec_fill(i64 0, i64 %cast50)
  store ptr %call51, ptr %a52
  %ld53 = load ptr, ptr %a42
  %ld54 = load i64, ptr %a27
  call void @axm_vec_set(ptr %ld53, i64 0, i64 %ld54)
  %ld55 = load ptr, ptr %a42
  %ld56 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld55, i64 1, i64 %ld56)
  %ld57 = load ptr, ptr %a42
  %ld58 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld57, i64 2, i64 %ld58)
  %ld59 = load ptr, ptr %a42
  %ld60 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld59, i64 3, i64 %ld60)
  %ld61 = load ptr, ptr %a42
  %ld62 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld61, i64 4, i64 %ld62)
  %ld63 = load i64, ptr %a27
  %ld64 = load ptr, ptr %a2
  %ld65 = load ptr, ptr %a46
  %ld66 = load ptr, ptr %a40
  %ld67 = load ptr, ptr %a49
  %ld68 = load ptr, ptr %a42
  %ld69 = load ptr, ptr %a52
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_249, i64 %ld63, ptr %ld64, ptr %ld65, ptr %ld66, ptr %ld67, ptr %ld68, ptr %ld69)
  %ld70 = load ptr, ptr %a40
  ret ptr %ld70
}


define internal ptr @axm_fn_cuda_f16_softmax(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a43 = alloca ptr
  %a40 = alloca ptr
  %a36 = alloca ptr
  %a32 = alloca ptr
  %a30 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld6 = load i64, ptr %a2
  %call7 = call i32 @axm_cmp_i64(i64 %ld6, i64 0)
  %cmp8 = icmp ne i32 %call7, 2
  br i1 %cmp8, label %logic_short10, label %logic_next9
logic_end5:
  %ld14 = load i1, ptr %a4
  br i1 %ld14, label %when_then15, label %when_end16
logic_next9:
  %ld11 = load i64, ptr %a3
  %call12 = call i32 @axm_cmp_i64(i64 %ld11, i64 0)
  %cmp13 = icmp ne i32 %call12, 2
  store i1 %cmp13, ptr %a4
  br label %logic_end5
logic_short10:
  store i1 true, ptr %a4
  br label %logic_end5
when_then15:
  call void @axm_trap(ptr @axm_str_234)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %ld19 = load i64, ptr %a2
  %ld20 = load i64, ptr %a3
  %bin21 = mul i64 %ld19, %ld20
  %cmp22 = icmp eq i64 %call18, %bin21
  %bin23 = xor i1 %cmp22, true
  br i1 %bin23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap(ptr @axm_str_235)
  unreachable
when_end25:
  %ld26 = load ptr, ptr %a1
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %cast28 = sext i16 0 to i64
  %call29 = call ptr @axm_vec_fill(i64 %call27, i64 %cast28)
  store ptr %call29, ptr %a30
  %call31 = call ptr @axm_vec_fill(i64 2, i64 0)
  store ptr %call31, ptr %a32
  %ld33 = load ptr, ptr %a1
  %call34 = call i64 @axm_vec_len(ptr %ld33)
  %call35 = call ptr @axm_vec_fill(i64 1, i64 %call34)
  store ptr %call35, ptr %a36
  %ld37 = load ptr, ptr %a1
  %call38 = call i64 @axm_vec_len(ptr %ld37)
  %call39 = call ptr @axm_vec_fill(i64 1, i64 %call38)
  store ptr %call39, ptr %a40
  %cast41 = bitcast double 0.0 to i64
  %call42 = call ptr @axm_vec_fill(i64 0, i64 %cast41)
  store ptr %call42, ptr %a43
  %ld44 = load ptr, ptr %a32
  %ld45 = load i64, ptr %a2
  call void @axm_vec_set(ptr %ld44, i64 0, i64 %ld45)
  %ld46 = load ptr, ptr %a32
  %ld47 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld46, i64 1, i64 %ld47)
  %ld48 = load i64, ptr %a2
  %ld49 = load ptr, ptr %a1
  %ld50 = load ptr, ptr %a36
  %ld51 = load ptr, ptr %a30
  %ld52 = load ptr, ptr %a40
  %ld53 = load ptr, ptr %a32
  %ld54 = load ptr, ptr %a43
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_250, i64 %ld48, ptr %ld49, ptr %ld50, ptr %ld51, ptr %ld52, ptr %ld53, ptr %ld54)
  %ld55 = load ptr, ptr %a30
  ret ptr %ld55
}


define internal ptr @axm_fn_audit_truncate(ptr %p0) {
entry:
  %a7 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_str_len(ptr %ld2)
  %ld4 = load i64, ptr @axm_g_audit_max_value_len
  %call5 = call i32 @axm_cmp_i64(i64 %call3, i64 %ld4)
  %cmp6 = icmp eq i32 %call5, 2
  br i1 %cmp6, label %then8, label %else9
then8:
  %ld11 = load ptr, ptr %a1
  %ld12 = load i64, ptr @axm_g_audit_max_value_len
  %call13 = call ptr @axm_str_slice(ptr %ld11, i64 0, i64 %ld12)
  %call14 = call ptr @axm_str_concat(ptr %call13, ptr @axm_str_251)
  store ptr %call14, ptr %a7
  br label %ifend10
else9:
  %ld15 = load ptr, ptr %a1
  store ptr %ld15, ptr %a7
  br label %ifend10
ifend10:
  %ld16 = load ptr, ptr %a7
  ret ptr %ld16
}


define internal void @axm_fn_audit_add_record(ptr %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, i64 %p5, ptr %p6, double %p7, i1 %p8) {
entry:
  %a144 = alloca ptr
  %a63 = alloca i64
  %a57 = alloca i64
  %a53 = alloca ptr
  %a47 = alloca ptr
  %a39 = alloca ptr
  %a33 = alloca ptr
  %a25 = alloca ptr
  %a19 = alloca ptr
  %a11 = alloca ptr
  %a9 = alloca i1
  %a8 = alloca double
  %a7 = alloca ptr
  %a6 = alloca i64
  %a5 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store ptr %p4, ptr %a5
  store i64 %p5, ptr %a6
  store ptr %p6, ptr %a7
  store double %p7, ptr %a8
  store i1 %p8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %ld12 = load ptr, ptr %a3
  %cast13 = ptrtoint ptr %ld12 to i64
  %cast14 = ptrtoint ptr @axm_str_252 to i64
  %cast15 = inttoptr i64 %cast13 to ptr
  %cast16 = inttoptr i64 %cast14 to ptr
  %call17 = call i64 @axm_str_eq(ptr %cast15, ptr %cast16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  store ptr @axm_str_253, ptr %a19
  br label %ifend22
else21:
  %ld23 = load ptr, ptr %a3
  store ptr %ld23, ptr %a19
  br label %ifend22
ifend22:
  %ld24 = load ptr, ptr %a19
  store ptr %ld24, ptr %a25
  %ld26 = load ptr, ptr %a5
  %cast27 = ptrtoint ptr %ld26 to i64
  %cast28 = ptrtoint ptr @axm_str_252 to i64
  %cast29 = inttoptr i64 %cast27 to ptr
  %cast30 = inttoptr i64 %cast28 to ptr
  %call31 = call i64 @axm_str_eq(ptr %cast29, ptr %cast30)
  %cmp32 = icmp ne i64 %call31, 0
  br i1 %cmp32, label %then34, label %else35
then34:
  store ptr @axm_str_253, ptr %a33
  br label %ifend36
else35:
  %ld37 = load ptr, ptr %a5
  store ptr %ld37, ptr %a33
  br label %ifend36
ifend36:
  %ld38 = load ptr, ptr %a33
  store ptr %ld38, ptr %a39
  %ld40 = load ptr, ptr %a7
  %cast41 = ptrtoint ptr %ld40 to i64
  %cast42 = ptrtoint ptr @axm_str_252 to i64
  %cast43 = inttoptr i64 %cast41 to ptr
  %cast44 = inttoptr i64 %cast42 to ptr
  %call45 = call i64 @axm_str_eq(ptr %cast43, ptr %cast44)
  %cmp46 = icmp ne i64 %call45, 0
  br i1 %cmp46, label %then48, label %else49
then48:
  store ptr @axm_str_253, ptr %a47
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a7
  store ptr %ld51, ptr %a47
  br label %ifend50
ifend50:
  %ld52 = load ptr, ptr %a47
  store ptr %ld52, ptr %a53
  %ld54 = load i64, ptr %a6
  %call55 = call i32 @axm_cmp_i64(i64 %ld54, i64 0)
  %cmp56 = icmp eq i32 %call55, 0
  br i1 %cmp56, label %then58, label %else59
then58:
  store i64 -1, ptr %a57
  br label %ifend60
else59:
  %ld61 = load i64, ptr %a6
  store i64 %ld61, ptr %a57
  br label %ifend60
ifend60:
  %ld62 = load i64, ptr %a57
  store i64 %ld62, ptr %a63
  %ld64 = load ptr, ptr %a11
  %call65 = call i64 @axm_now_ms()
  %call66 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call66, i64 %call65)
  %call67 = call ptr @axm_sb_finish(ptr %call66)
  %call68 = call ptr @axm_fn_json_string(ptr %call67)
  %call69 = call ptr @axm_tuple_new(i64 2)
  %cast70 = ptrtoint ptr @axm_str_254 to i64
  call void @axm_tuple_set(ptr %call69, i64 0, i64 %cast70)
  %cast71 = ptrtoint ptr %call68 to i64
  call void @axm_tuple_set(ptr %call69, i64 1, i64 %cast71)
  %cast72 = ptrtoint ptr %call69 to i64
  call void @axm_vec_push(ptr %ld64, i64 %cast72)
  %ld73 = load ptr, ptr %a11
  %ld74 = load ptr, ptr %a1
  %call75 = call ptr @axm_fn_json_string(ptr %ld74)
  %call76 = call ptr @axm_tuple_new(i64 2)
  %cast77 = ptrtoint ptr @axm_str_255 to i64
  call void @axm_tuple_set(ptr %call76, i64 0, i64 %cast77)
  %cast78 = ptrtoint ptr %call75 to i64
  call void @axm_tuple_set(ptr %call76, i64 1, i64 %cast78)
  %cast79 = ptrtoint ptr %call76 to i64
  call void @axm_vec_push(ptr %ld73, i64 %cast79)
  %ld80 = load ptr, ptr %a11
  %ld81 = load ptr, ptr %a2
  %call82 = call ptr @axm_fn_json_string(ptr %ld81)
  %call83 = call ptr @axm_tuple_new(i64 2)
  %cast84 = ptrtoint ptr @axm_str_256 to i64
  call void @axm_tuple_set(ptr %call83, i64 0, i64 %cast84)
  %cast85 = ptrtoint ptr %call82 to i64
  call void @axm_tuple_set(ptr %call83, i64 1, i64 %cast85)
  %cast86 = ptrtoint ptr %call83 to i64
  call void @axm_vec_push(ptr %ld80, i64 %cast86)
  %ld87 = load ptr, ptr %a11
  %ld88 = load ptr, ptr %a25
  %call89 = call ptr @axm_fn_json_string(ptr %ld88)
  %call90 = call ptr @axm_tuple_new(i64 2)
  %cast91 = ptrtoint ptr @axm_str_257 to i64
  call void @axm_tuple_set(ptr %call90, i64 0, i64 %cast91)
  %cast92 = ptrtoint ptr %call89 to i64
  call void @axm_tuple_set(ptr %call90, i64 1, i64 %cast92)
  %cast93 = ptrtoint ptr %call90 to i64
  call void @axm_vec_push(ptr %ld87, i64 %cast93)
  %ld94 = load ptr, ptr %a11
  %ld95 = load ptr, ptr %a4
  %call96 = call ptr @axm_fn_json_string(ptr %ld95)
  %call97 = call ptr @axm_tuple_new(i64 2)
  %cast98 = ptrtoint ptr @axm_str_258 to i64
  call void @axm_tuple_set(ptr %call97, i64 0, i64 %cast98)
  %cast99 = ptrtoint ptr %call96 to i64
  call void @axm_tuple_set(ptr %call97, i64 1, i64 %cast99)
  %cast100 = ptrtoint ptr %call97 to i64
  call void @axm_vec_push(ptr %ld94, i64 %cast100)
  %ld101 = load ptr, ptr %a11
  %ld102 = load ptr, ptr %a39
  %call103 = call ptr @axm_fn_json_string(ptr %ld102)
  %call104 = call ptr @axm_tuple_new(i64 2)
  %cast105 = ptrtoint ptr @axm_str_259 to i64
  call void @axm_tuple_set(ptr %call104, i64 0, i64 %cast105)
  %cast106 = ptrtoint ptr %call103 to i64
  call void @axm_tuple_set(ptr %call104, i64 1, i64 %cast106)
  %cast107 = ptrtoint ptr %call104 to i64
  call void @axm_vec_push(ptr %ld101, i64 %cast107)
  %ld108 = load ptr, ptr %a11
  %ld109 = load i64, ptr %a63
  %call110 = call ptr @axm_fn_json_int(i64 %ld109)
  %call111 = call ptr @axm_tuple_new(i64 2)
  %cast112 = ptrtoint ptr @axm_str_260 to i64
  call void @axm_tuple_set(ptr %call111, i64 0, i64 %cast112)
  %cast113 = ptrtoint ptr %call110 to i64
  call void @axm_tuple_set(ptr %call111, i64 1, i64 %cast113)
  %cast114 = ptrtoint ptr %call111 to i64
  call void @axm_vec_push(ptr %ld108, i64 %cast114)
  %ld115 = load ptr, ptr %a11
  %ld116 = load ptr, ptr %a53
  %call117 = call ptr @axm_fn_json_string(ptr %ld116)
  %call118 = call ptr @axm_tuple_new(i64 2)
  %cast119 = ptrtoint ptr @axm_str_261 to i64
  call void @axm_tuple_set(ptr %call118, i64 0, i64 %cast119)
  %cast120 = ptrtoint ptr %call117 to i64
  call void @axm_tuple_set(ptr %call118, i64 1, i64 %cast120)
  %cast121 = ptrtoint ptr %call118 to i64
  call void @axm_vec_push(ptr %ld115, i64 %cast121)
  %ld122 = load ptr, ptr %a11
  %call123 = call ptr @axm_fn_json_int(i64 0)
  %call124 = call ptr @axm_tuple_new(i64 2)
  %cast125 = ptrtoint ptr @axm_str_262 to i64
  call void @axm_tuple_set(ptr %call124, i64 0, i64 %cast125)
  %cast126 = ptrtoint ptr %call123 to i64
  call void @axm_tuple_set(ptr %call124, i64 1, i64 %cast126)
  %cast127 = ptrtoint ptr %call124 to i64
  call void @axm_vec_push(ptr %ld122, i64 %cast127)
  %ld128 = load ptr, ptr %a11
  %ld129 = load double, ptr %a8
  %call130 = call ptr @axm_fn_json_f64(double %ld129)
  %call131 = call ptr @axm_tuple_new(i64 2)
  %cast132 = ptrtoint ptr @axm_str_263 to i64
  call void @axm_tuple_set(ptr %call131, i64 0, i64 %cast132)
  %cast133 = ptrtoint ptr %call130 to i64
  call void @axm_tuple_set(ptr %call131, i64 1, i64 %cast133)
  %cast134 = ptrtoint ptr %call131 to i64
  call void @axm_vec_push(ptr %ld128, i64 %cast134)
  %ld135 = load ptr, ptr %a11
  %ld136 = load i1, ptr %a9
  %call137 = call ptr @axm_fn_json_bool(i1 %ld136)
  %call138 = call ptr @axm_tuple_new(i64 2)
  %cast139 = ptrtoint ptr @axm_str_264 to i64
  call void @axm_tuple_set(ptr %call138, i64 0, i64 %cast139)
  %cast140 = ptrtoint ptr %call137 to i64
  call void @axm_tuple_set(ptr %call138, i64 1, i64 %cast140)
  %cast141 = ptrtoint ptr %call138 to i64
  call void @axm_vec_push(ptr %ld135, i64 %cast141)
  %ld142 = load ptr, ptr %a11
  %call143 = call ptr @axm_fn_json_object_from_pairs(ptr %ld142)
  store ptr %call143, ptr %a144
  %ld145 = load ptr, ptr @axm_g_audit_records
  %call146 = call i64 @axm_ref_get(ptr %ld145)
  %cast147 = inttoptr i64 %call146 to ptr
  %ld148 = load ptr, ptr %a144
  %cast149 = ptrtoint ptr %ld148 to i64
  call void @axm_vec_push(ptr %cast147, i64 %cast149)
  %ld150 = load ptr, ptr @axm_g_audit_records
  %call151 = call i64 @axm_ref_get(ptr %ld150)
  %cast152 = inttoptr i64 %call151 to ptr
  %call153 = call i64 @axm_vec_len(ptr %cast152)
  %ld154 = load ptr, ptr @axm_g_audit_max_events
  %call155 = call i64 @axm_ref_get(ptr %ld154)
  %call156 = call i32 @axm_cmp_i64(i64 %call153, i64 %call155)
  %cmp157 = icmp eq i32 %call156, 2
  br i1 %cmp157, label %then158, label %else159
then158:
  %ld161 = load ptr, ptr @axm_g_audit_records
  %ld162 = load ptr, ptr @axm_g_audit_records
  %call163 = call i64 @axm_ref_get(ptr %ld162)
  %cast164 = inttoptr i64 %call163 to ptr
  %ld165 = load ptr, ptr @axm_g_audit_records
  %call166 = call i64 @axm_ref_get(ptr %ld165)
  %cast167 = inttoptr i64 %call166 to ptr
  %call168 = call i64 @axm_vec_len(ptr %cast167)
  %ld169 = load ptr, ptr @axm_g_audit_max_events
  %call170 = call i64 @axm_ref_get(ptr %ld169)
  %bin171 = sub i64 %call168, %call170
  %ld172 = load ptr, ptr @axm_g_audit_records
  %call173 = call i64 @axm_ref_get(ptr %ld172)
  %cast174 = inttoptr i64 %call173 to ptr
  %call175 = call i64 @axm_vec_len(ptr %cast174)
  %call176 = call ptr @axm_vec_slice(ptr %cast164, i64 %bin171, i64 %call175)
  %cast177 = ptrtoint ptr %call176 to i64
  call void @axm_ref_set(ptr %ld161, i64 %cast177)
  br label %ifend160
else159:
  br label %ifend160
ifend160:
  %ld178 = load ptr, ptr %a1
  %cast179 = ptrtoint ptr %ld178 to i64
  %cast180 = ptrtoint ptr @axm_str_265 to i64
  %cast181 = inttoptr i64 %cast179 to ptr
  %cast182 = inttoptr i64 %cast180 to ptr
  %call183 = call i64 @axm_str_eq(ptr %cast181, ptr %cast182)
  %cmp184 = icmp ne i64 %call183, 0
  br i1 %cmp184, label %then185, label %else186
then185:
  %ld188 = load ptr, ptr @axm_g_audit_failure_count
  %ld189 = load ptr, ptr @axm_g_audit_failure_count
  %call190 = call i64 @axm_ref_get(ptr %ld189)
  %bin191 = add i64 %call190, 1
  call void @axm_ref_set(ptr %ld188, i64 %bin191)
  %ld192 = load ptr, ptr @axm_g_audit_last_failure
  %ld193 = load ptr, ptr %a144
  %cast194 = ptrtoint ptr %ld193 to i64
  call void @axm_ref_set(ptr %ld192, i64 %cast194)
  %ld195 = load ptr, ptr %a4
  %call196 = call ptr @axm_vec_new(i64 0)
  %cast197 = ptrtoint ptr %ld195 to i64
  call void @axm_vec_push(ptr %call196, i64 %cast197)
  %call198 = call ptr @axm_fmt(ptr @axm_str_266, ptr %call196)
  call void @axm_eprint_str(ptr %call198)
  call void @axm_eprint_str(ptr @axm_str_267)
  br label %ifend187
else186:
  br label %ifend187
ifend187:
  ret void
}


define internal ptr @axm_fn_audit_failure_of(ptr %p0, ptr %p1) {
entry:
  %a24 = alloca ptr
  %a16 = alloca ptr
  %a10 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %cast4 = ptrtoint ptr %ld3 to i64
  %cast5 = ptrtoint ptr @axm_str_252 to i64
  %cast6 = inttoptr i64 %cast4 to ptr
  %cast7 = inttoptr i64 %cast5 to ptr
  %call8 = call i64 @axm_str_eq(ptr %cast6, ptr %cast7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %then11, label %else12
then11:
  store ptr @axm_str_253, ptr %a10
  br label %ifend13
else12:
  %ld14 = load ptr, ptr %a1
  store ptr %ld14, ptr %a10
  br label %ifend13
ifend13:
  %ld15 = load ptr, ptr %a10
  store ptr %ld15, ptr %a16
  %ld17 = load ptr, ptr %a2
  %cast18 = ptrtoint ptr %ld17 to i64
  %cast19 = ptrtoint ptr @axm_str_252 to i64
  %cast20 = inttoptr i64 %cast18 to ptr
  %cast21 = inttoptr i64 %cast19 to ptr
  %call22 = call i64 @axm_str_eq(ptr %cast20, ptr %cast21)
  %cmp23 = icmp ne i64 %call22, 0
  br i1 %cmp23, label %then25, label %else26
then25:
  %ld28 = load ptr, ptr %a16
  %call29 = call ptr @axm_vec_new(i64 0)
  %cast30 = ptrtoint ptr %ld28 to i64
  call void @axm_vec_push(ptr %call29, i64 %cast30)
  %call31 = call ptr @axm_fmt(ptr @axm_str_268, ptr %call29)
  store ptr %call31, ptr %a24
  br label %ifend27
else26:
  %ld32 = load ptr, ptr %a2
  %ld33 = load ptr, ptr %a16
  %call34 = call ptr @axm_vec_new(i64 0)
  %cast35 = ptrtoint ptr %ld32 to i64
  call void @axm_vec_push(ptr %call34, i64 %cast35)
  %cast36 = ptrtoint ptr %ld33 to i64
  call void @axm_vec_push(ptr %call34, i64 %cast36)
  %call37 = call ptr @axm_fmt(ptr @axm_str_269, ptr %call34)
  store ptr %call37, ptr %a24
  br label %ifend27
ifend27:
  %ld38 = load ptr, ptr %a24
  ret ptr %ld38
}


define internal i1 @axm_fn_audit_report_failure(ptr %p0, ptr %p1, ptr %p2, i64 %p3, ptr %p4, i1 %p5) {
entry:
  %a25 = alloca i1
  %a16 = alloca i1
  %a10 = alloca ptr
  %a6 = alloca i1
  %a5 = alloca ptr
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store ptr %p4, ptr %a5
  store i1 %p5, ptr %a6
  %ld7 = load ptr, ptr %a1
  %ld8 = load ptr, ptr %a2
  %call9 = call ptr @axm_fn_audit_failure_of(ptr %ld7, ptr %ld8)
  store ptr %call9, ptr %a10
  %ld11 = load ptr, ptr %a1
  %ld12 = load ptr, ptr %a10
  %ld13 = load ptr, ptr %a3
  %ld14 = load i64, ptr %a4
  %ld15 = load ptr, ptr %a5
  call void @axm_fn_audit_add_record(ptr @axm_str_265, ptr @axm_str_270, ptr %ld11, ptr %ld12, ptr %ld13, i64 %ld14, ptr %ld15, double 0.0, i1 false)
  %ld18 = load i1, ptr %a6
  br i1 %ld18, label %logic_short20, label %logic_next19
logic_end17:
  %ld24 = load i1, ptr %a16
  br i1 %ld24, label %then26, label %else27
logic_next19:
  %ld21 = load ptr, ptr @axm_g_audit_throw_on_failure
  %call22 = call i64 @axm_ref_get(ptr %ld21)
  %cast23 = trunc i64 %call22 to i1
  store i1 %cast23, ptr %a16
  br label %logic_end17
logic_short20:
  store i1 true, ptr %a16
  br label %logic_end17
then26:
  %ld29 = load ptr, ptr %a10
  call void @axm_trap(ptr %ld29)
  unreachable
else27:
  store i1 false, ptr %a25
  br label %ifend28
ifend28:
  %ld30 = load i1, ptr %a25
  ret i1 %ld30
}


define internal void @axm_fn_audit_capture_str(ptr %p0, ptr %p1) {
entry:
  %a16 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %cast4 = ptrtoint ptr %ld3 to i64
  %cast5 = ptrtoint ptr @axm_str_252 to i64
  %cast6 = inttoptr i64 %cast4 to ptr
  %cast7 = inttoptr i64 %cast5 to ptr
  %call8 = call i64 @axm_str_eq(ptr %cast6, ptr %cast7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %then10, label %else11
then10:
  br label %ifend12
else11:
  %ld13 = load ptr, ptr @axm_g_audit_captures
  %call14 = call i64 @axm_ref_get(ptr %ld13)
  %cast15 = inttoptr i64 %call14 to ptr
  store ptr %cast15, ptr %a16
  %ld17 = load ptr, ptr %a16
  %ld18 = load ptr, ptr %a1
  %cast19 = ptrtoint ptr %ld18 to i64
  %ld20 = load ptr, ptr %a2
  %call21 = call ptr @axm_fn_audit_truncate(ptr %ld20)
  %call22 = call ptr @axm_fn_json_quote(ptr %call21)
  %cast23 = ptrtoint ptr %call22 to i64
  call void @axm_map_set(ptr %ld17, i64 %cast19, i64 %cast23)
  br label %ifend12
ifend12:
  ret void
}


define internal void @axm_fn_debug_audit_capture(ptr %p0, ptr %p1, ptr %p2, i64 %p3, ptr %p4) {
entry:
  %a5 = alloca ptr
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store ptr %p4, ptr %a5
  %ld6 = load ptr, ptr %a2
  %ld7 = load ptr, ptr %a1
  call void @axm_fn_audit_capture_str(ptr %ld6, ptr %ld7)
  ret void
}


define internal void @axm_fn_debug_audit_capture_as(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  call void @axm_fn_audit_capture_str(ptr %ld3, ptr %ld4)
  ret void
}


define internal void @axm_fn_debug_audit_snapshot(ptr %p0, ptr %p1) {
entry:
  %a14 = alloca i64
  %a13 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %ld5 = load ptr, ptr %a2
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %cmp7 = icmp eq i64 %call4, %call6
  br i1 %cmp7, label %then8, label %else9
then8:
  %call11 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_2)
  %call12 = call ptr @axm_map_new(ptr %call11)
  store ptr %call12, ptr %a13
  store i64 0, ptr %a14
  br label %loop_header15
else9:
  call void @axm_trap(ptr @axm_str_274)
  unreachable
ifend10:
  ret void
loop_header15:
  %ld16 = load i64, ptr %a14
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %cmp19 = icmp eq i64 %ld16, %call18
  br i1 %cmp19, label %then20, label %else21
then20:
  %ld23 = load ptr, ptr @axm_g_audit_captures
  %ld24 = load ptr, ptr %a13
  %cast25 = ptrtoint ptr %ld24 to i64
  call void @axm_ref_set(ptr %ld23, i64 %cast25)
  %ld26 = load ptr, ptr %a1
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %call28 = call ptr @axm_vec_new(i64 0)
  %call29 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call29, i64 %call27)
  %call30 = call ptr @axm_sb_finish(ptr %call29)
  %cast31 = ptrtoint ptr %call30 to i64
  call void @axm_vec_push(ptr %call28, i64 %cast31)
  %call32 = call ptr @axm_fmt(ptr @axm_str_273, ptr %call28)
  call void @axm_fn_audit_add_record(ptr @axm_str_271, ptr @axm_str_272, ptr @axm_str_252, ptr %call32, ptr @axm_str_253, i64 -1, ptr @axm_str_253, double 0.0, i1 true)
  br label %ifend22
else21:
  %ld33 = load ptr, ptr %a13
  %ld34 = load ptr, ptr %a1
  %ld35 = load i64, ptr %a14
  %call36 = call i64 @axm_vec_at(ptr %ld34, i64 %ld35)
  %cast37 = inttoptr i64 %call36 to ptr
  %cast38 = ptrtoint ptr %cast37 to i64
  %ld39 = load ptr, ptr %a2
  %ld40 = load i64, ptr %a14
  %call41 = call i64 @axm_vec_at(ptr %ld39, i64 %ld40)
  %cast42 = inttoptr i64 %call41 to ptr
  %cast43 = ptrtoint ptr %cast42 to i64
  call void @axm_map_set(ptr %ld33, i64 %cast38, i64 %cast43)
  %ld44 = load i64, ptr %a14
  %bin45 = add i64 %ld44, 1
  store i64 %bin45, ptr %a14
  br label %loop_header15
ifend22:
  br label %loop_exit46
loop_exit46:
  br label %ifend10
}


define internal void @axm_fn_debug_audit_check(i1 %p0, ptr %p1, ptr %p2, i64 %p3, ptr %p4) {
entry:
  %a16 = alloca i1
  %a5 = alloca ptr
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca i1
  store i1 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store ptr %p4, ptr %a5
  %ld6 = load i1, ptr %a1
  %bin7 = xor i1 %ld6, true
  br i1 %bin7, label %then8, label %else9
then8:
  %ld11 = load ptr, ptr %a2
  %ld12 = load ptr, ptr %a3
  %ld13 = load i64, ptr %a4
  %ld14 = load ptr, ptr %a5
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_252, ptr %ld12, i64 %ld13, ptr %ld14, i1 false)
  store i1 %call15, ptr %a16
  br label %ifend10
else9:
  br label %ifend10
ifend10:
  ret void
}


define internal void @axm_fn_debug_audit_check_always(i1 %p0, ptr %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a18 = alloca i1
  %a6 = alloca ptr
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca i1
  store i1 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load i1, ptr %a1
  %bin8 = xor i1 %ld7, true
  br i1 %bin8, label %then9, label %else10
then9:
  %ld12 = load ptr, ptr %a3
  %ld13 = load ptr, ptr %a2
  %ld14 = load ptr, ptr %a4
  %ld15 = load i64, ptr %a5
  %ld16 = load ptr, ptr %a6
  %call17 = call i1 @axm_fn_audit_report_failure(ptr %ld12, ptr %ld13, ptr %ld14, i64 %ld15, ptr %ld16, i1 false)
  store i1 %call17, ptr %a18
  br label %ifend11
else10:
  br label %ifend11
ifend11:
  ret void
}


define internal i1 @axm_fn_debug_audit_test(i1 %p0, ptr %p1, ptr %p2, i64 %p3, ptr %p4) {
entry:
  %a7 = alloca i1
  %a5 = alloca ptr
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca i1
  store i1 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store ptr %p4, ptr %a5
  %ld6 = load i1, ptr %a1
  br i1 %ld6, label %then8, label %else9
then8:
  store i1 true, ptr %a7
  br label %ifend10
else9:
  %ld11 = load ptr, ptr %a2
  %ld12 = load ptr, ptr %a3
  %ld13 = load i64, ptr %a4
  %ld14 = load ptr, ptr %a5
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_252, ptr %ld12, i64 %ld13, ptr %ld14, i1 false)
  store i1 %call15, ptr %a7
  br label %ifend10
ifend10:
  %ld16 = load i1, ptr %a7
  ret i1 %ld16
}


define internal i1 @axm_fn_debug_audit_require(i1 %p0, ptr %p1, ptr %p2, i64 %p3, ptr %p4) {
entry:
  %a7 = alloca i1
  %a5 = alloca ptr
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca i1
  store i1 %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store ptr %p4, ptr %a5
  %ld6 = load i1, ptr %a1
  br i1 %ld6, label %then8, label %else9
then8:
  store i1 true, ptr %a7
  br label %ifend10
else9:
  %ld11 = load ptr, ptr %a2
  %ld12 = load ptr, ptr %a3
  %ld13 = load i64, ptr %a4
  %ld14 = load ptr, ptr %a5
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_252, ptr %ld12, i64 %ld13, ptr %ld14, i1 true)
  store i1 %call15, ptr %a7
  br label %ifend10
ifend10:
  %ld16 = load i1, ptr %a7
  ret i1 %ld16
}


define internal i1 @axm_fn_debug_audit_are_equal(ptr %p0, ptr %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a15 = alloca i1
  %a6 = alloca ptr
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a1
  %ld8 = load ptr, ptr %a2
  %cast9 = ptrtoint ptr %ld7 to i64
  %cast10 = ptrtoint ptr %ld8 to i64
  %cast11 = inttoptr i64 %cast9 to ptr
  %cast12 = inttoptr i64 %cast10 to ptr
  %call13 = call i64 @axm_str_eq(ptr %cast11, ptr %cast12)
  %cmp14 = icmp ne i64 %call13, 0
  br i1 %cmp14, label %then16, label %else17
then16:
  store i1 true, ptr %a15
  br label %ifend18
else17:
  %ld19 = load ptr, ptr %a3
  %ld20 = load ptr, ptr %a1
  %ld21 = load ptr, ptr %a2
  %call22 = call ptr @axm_vec_new(i64 0)
  %cast23 = ptrtoint ptr %ld20 to i64
  call void @axm_vec_push(ptr %call22, i64 %cast23)
  %cast24 = ptrtoint ptr %ld21 to i64
  call void @axm_vec_push(ptr %call22, i64 %cast24)
  %call25 = call ptr @axm_fmt(ptr @axm_str_275, ptr %call22)
  %ld26 = load ptr, ptr %a4
  %ld27 = load i64, ptr %a5
  %ld28 = load ptr, ptr %a6
  %call29 = call i1 @axm_fn_audit_report_failure(ptr %ld19, ptr %call25, ptr %ld26, i64 %ld27, ptr %ld28, i1 false)
  store i1 %call29, ptr %a15
  br label %ifend18
ifend18:
  %ld30 = load i1, ptr %a15
  ret i1 %ld30
}


define internal i64 @axm_fn_debug_audit_watch_begin(ptr %p0, ptr %p1, i64 %p2, ptr %p3) {
entry:
  %a8 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i64 %p2, ptr %a3
  store ptr %p3, ptr %a4
  %ld5 = load ptr, ptr @axm_g_audit_watch_stack
  %call6 = call i64 @axm_ref_get(ptr %ld5)
  %cast7 = inttoptr i64 %call6 to ptr
  store ptr %cast7, ptr %a8
  %ld9 = load ptr, ptr %a8
  %ld10 = load ptr, ptr %a1
  %call11 = call i64 @axm_now_ms()
  %call12 = call ptr @axm_tuple_new(i64 2)
  %cast13 = ptrtoint ptr %ld10 to i64
  call void @axm_tuple_set(ptr %call12, i64 0, i64 %cast13)
  call void @axm_tuple_set(ptr %call12, i64 1, i64 %call11)
  %cast14 = ptrtoint ptr %call12 to i64
  call void @axm_vec_push(ptr %ld9, i64 %cast14)
  %ld15 = load ptr, ptr %a8
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  ret i64 %call16
}


define internal void @axm_fn_debug_audit_watch_end() {
entry:
  %a68 = alloca ptr
  %a45 = alloca ptr
  %a32 = alloca i64
  %a31 = alloca ptr
  %a27 = alloca ptr
  %a23 = alloca i64
  %a18 = alloca ptr
  %a4 = alloca ptr
  %ld1 = load ptr, ptr @axm_g_audit_watch_stack
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  store ptr %cast3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %call7 = call i32 @axm_cmp_i64(i64 %call6, i64 0)
  %cmp8 = icmp eq i32 %call7, 2
  br i1 %cmp8, label %then9, label %else10
then9:
  %ld12 = load ptr, ptr %a4
  %ld13 = load ptr, ptr %a4
  %call14 = call i64 @axm_vec_len(ptr %ld13)
  %bin15 = sub i64 %call14, 1
  %call16 = call i64 @axm_vec_at(ptr %ld12, i64 %bin15)
  %cast17 = inttoptr i64 %call16 to ptr
  store ptr %cast17, ptr %a18
  %call19 = call i64 @axm_now_ms()
  %ld20 = load ptr, ptr %a18
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 1)
  %bin22 = sub i64 %call19, %call21
  store i64 %bin22, ptr %a23
  %ld24 = load ptr, ptr @axm_g_audit_scope_captures
  %call25 = call i64 @axm_ref_get(ptr %ld24)
  %cast26 = inttoptr i64 %call25 to ptr
  store ptr %cast26, ptr %a27
  %ld28 = load ptr, ptr @axm_g_audit_captures
  %call29 = call i64 @axm_ref_get(ptr %ld28)
  %cast30 = inttoptr i64 %call29 to ptr
  store ptr %cast30, ptr %a31
  store i64 0, ptr %a32
  br label %loop_header33
else10:
  br label %ifend11
ifend11:
  ret void
loop_header33:
  %ld34 = load i64, ptr %a32
  %ld35 = load ptr, ptr %a27
  %call36 = call i64 @axm_vec_len(ptr %ld35)
  %cmp37 = icmp eq i64 %ld34, %call36
  br i1 %cmp37, label %then38, label %else39
then38:
  br label %ifend40
else39:
  %ld41 = load ptr, ptr %a27
  %ld42 = load i64, ptr %a32
  %call43 = call i64 @axm_vec_at(ptr %ld41, i64 %ld42)
  %cast44 = inttoptr i64 %call43 to ptr
  store ptr %cast44, ptr %a45
  %ld46 = load ptr, ptr %a31
  %ld47 = load ptr, ptr %a45
  %call48 = call i64 @axm_tuple_get(ptr %ld47, i64 0)
  %cast49 = inttoptr i64 %call48 to ptr
  %cast50 = ptrtoint ptr %cast49 to i64
  %ld51 = load ptr, ptr %a45
  %call52 = call i64 @axm_tuple_get(ptr %ld51, i64 1)
  %cast53 = inttoptr i64 %call52 to ptr
  %cast54 = ptrtoint ptr %cast53 to i64
  call void @axm_map_set(ptr %ld46, i64 %cast50, i64 %cast54)
  %ld55 = load i64, ptr %a32
  %bin56 = add i64 %ld55, 1
  store i64 %bin56, ptr %a32
  br label %loop_header33
ifend40:
  br label %loop_exit57
loop_exit57:
  %ld58 = load ptr, ptr %a18
  %call59 = call i64 @axm_tuple_get(ptr %ld58, i64 0)
  %cast60 = inttoptr i64 %call59 to ptr
  %call61 = call ptr @axm_vec_new(i64 0)
  %cast62 = ptrtoint ptr %cast60 to i64
  call void @axm_vec_push(ptr %call61, i64 %cast62)
  %call63 = call ptr @axm_fmt(ptr @axm_str_277, ptr %call61)
  %ld64 = load i64, ptr %a23
  %cast65 = sitofp i64 %ld64 to double
  call void @axm_fn_audit_add_record(ptr @axm_str_276, ptr @axm_str_272, ptr @axm_str_252, ptr %call63, ptr @axm_str_253, i64 -1, ptr @axm_str_253, double %cast65, i1 true)
  %ld66 = load ptr, ptr @axm_g_audit_scope_captures
  %call67 = call ptr @axm_vec_new(i64 0)
  store ptr %call67, ptr %a68
  %ld69 = load ptr, ptr %a68
  %cast70 = ptrtoint ptr %ld69 to i64
  call void @axm_ref_set(ptr %ld66, i64 %cast70)
  %ld71 = load ptr, ptr @axm_g_audit_watch_stack
  %ld72 = load ptr, ptr %a4
  %ld73 = load ptr, ptr %a4
  %call74 = call i64 @axm_vec_len(ptr %ld73)
  %bin75 = sub i64 %call74, 1
  %call76 = call ptr @axm_vec_slice(ptr %ld72, i64 0, i64 %bin75)
  %cast77 = ptrtoint ptr %call76 to i64
  call void @axm_ref_set(ptr %ld71, i64 %cast77)
  br label %ifend11
}


define internal void @axm_fn_debug_audit_mark(ptr %p0, ptr %p1, ptr %p2, i64 %p3, ptr %p4) {
entry:
  %a25 = alloca ptr
  %a13 = alloca ptr
  %a5 = alloca ptr
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 %p3, ptr %a4
  store ptr %p4, ptr %a5
  %ld6 = load ptr, ptr %a2
  %cast7 = ptrtoint ptr %ld6 to i64
  %cast8 = ptrtoint ptr @axm_str_252 to i64
  %cast9 = inttoptr i64 %cast7 to ptr
  %cast10 = inttoptr i64 %cast8 to ptr
  %call11 = call i64 @axm_str_eq(ptr %cast9, ptr %cast10)
  %cmp12 = icmp ne i64 %call11, 0
  br i1 %cmp12, label %then14, label %else15
then14:
  %ld17 = load ptr, ptr %a1
  store ptr %ld17, ptr %a13
  br label %ifend16
else15:
  %ld18 = load ptr, ptr %a1
  %ld19 = load ptr, ptr %a2
  %call20 = call ptr @axm_vec_new(i64 0)
  %cast21 = ptrtoint ptr %ld18 to i64
  call void @axm_vec_push(ptr %call20, i64 %cast21)
  %cast22 = ptrtoint ptr %ld19 to i64
  call void @axm_vec_push(ptr %call20, i64 %cast22)
  %call23 = call ptr @axm_fmt(ptr @axm_str_278, ptr %call20)
  store ptr %call23, ptr %a13
  br label %ifend16
ifend16:
  %ld24 = load ptr, ptr %a13
  store ptr %ld24, ptr %a25
  %ld26 = load ptr, ptr %a1
  %ld27 = load ptr, ptr %a25
  %ld28 = load ptr, ptr %a3
  %ld29 = load i64, ptr %a4
  %ld30 = load ptr, ptr %a5
  call void @axm_fn_audit_add_record(ptr @axm_str_279, ptr @axm_str_280, ptr %ld26, ptr %ld27, ptr %ld28, i64 %ld29, ptr %ld30, double 0.0, i1 true)
  ret void
}


define internal i64 @axm_fn_debug_audit_failure_count() {
entry:
  %ld1 = load ptr, ptr @axm_g_audit_failure_count
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  ret i64 %call2
}


define internal ptr @axm_fn_debug_audit_last_failure() {
entry:
  %ld1 = load ptr, ptr @axm_g_audit_last_failure
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  ret ptr %cast3
}


define internal ptr @axm_fn_debug_audit_records() {
entry:
  %ld1 = load ptr, ptr @axm_g_audit_records
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  ret ptr %cast3
}


define internal ptr @axm_fn_debug_audit_captures() {
entry:
  %ld1 = load ptr, ptr @axm_g_audit_captures
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  ret ptr %cast3
}


define internal void @axm_fn_debug_audit_set_max_events(i64 %p0) {
entry:
  %a6 = alloca i64
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load ptr, ptr @axm_g_audit_max_events
  %ld3 = load i64, ptr %a1
  %call4 = call i32 @axm_cmp_i64(i64 %ld3, i64 1)
  %cmp5 = icmp eq i32 %call4, 0
  br i1 %cmp5, label %then7, label %else8
then7:
  store i64 1, ptr %a6
  br label %ifend9
else8:
  %ld10 = load i64, ptr %a1
  store i64 %ld10, ptr %a6
  br label %ifend9
ifend9:
  %ld11 = load i64, ptr %a6
  call void @axm_ref_set(ptr %ld2, i64 %ld11)
  ret void
}


define internal void @axm_fn_debug_audit_set_throw_on_failure(i1 %p0) {
entry:
  %a1 = alloca i1
  store i1 %p0, ptr %a1
  %ld2 = load ptr, ptr @axm_g_audit_throw_on_failure
  %ld3 = load i1, ptr %a1
  %cast4 = zext i1 %ld3 to i64
  call void @axm_ref_set(ptr %ld2, i64 %cast4)
  ret void
}


define internal void @axm_fn_debug_audit_clear_captures() {
entry:
  %a4 = alloca ptr
  %ld1 = load ptr, ptr @axm_g_audit_captures
  %call2 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_2)
  %call3 = call ptr @axm_map_new(ptr %call2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %cast6 = ptrtoint ptr %ld5 to i64
  call void @axm_ref_set(ptr %ld1, i64 %cast6)
  ret void
}


define internal void @axm_fn_debug_audit_reset() {
entry:
  %a22 = alloca ptr
  %a17 = alloca ptr
  %a9 = alloca ptr
  %a4 = alloca ptr
  %ld1 = load ptr, ptr @axm_g_audit_captures
  %call2 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_2)
  %call3 = call ptr @axm_map_new(ptr %call2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %cast6 = ptrtoint ptr %ld5 to i64
  call void @axm_ref_set(ptr %ld1, i64 %cast6)
  %ld7 = load ptr, ptr @axm_g_audit_records
  %call8 = call ptr @axm_vec_new(i64 0)
  store ptr %call8, ptr %a9
  %ld10 = load ptr, ptr %a9
  %cast11 = ptrtoint ptr %ld10 to i64
  call void @axm_ref_set(ptr %ld7, i64 %cast11)
  %ld12 = load ptr, ptr @axm_g_audit_failure_count
  call void @axm_ref_set(ptr %ld12, i64 0)
  %ld13 = load ptr, ptr @axm_g_audit_last_failure
  %cast14 = ptrtoint ptr @axm_str_252 to i64
  call void @axm_ref_set(ptr %ld13, i64 %cast14)
  %ld15 = load ptr, ptr @axm_g_audit_watch_stack
  %call16 = call ptr @axm_vec_new(i64 0)
  store ptr %call16, ptr %a17
  %ld18 = load ptr, ptr %a17
  %cast19 = ptrtoint ptr %ld18 to i64
  call void @axm_ref_set(ptr %ld15, i64 %cast19)
  %ld20 = load ptr, ptr @axm_g_audit_scope_captures
  %call21 = call ptr @axm_vec_new(i64 0)
  store ptr %call21, ptr %a22
  %ld23 = load ptr, ptr %a22
  %cast24 = ptrtoint ptr %ld23 to i64
  call void @axm_ref_set(ptr %ld20, i64 %cast24)
  ret void
}


define internal ptr @axm_fn_audit_field(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a17 = alloca i64
  %a9 = alloca ptr
  %a8 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load i64, ptr %a2
  %ld6 = load ptr, ptr %a3
  %call7 = call ptr @axm_fn_json_get(ptr %ld4, i64 %ld5, ptr %ld6)
  store ptr %call7, ptr %a8
  %ld11 = load ptr, ptr %a8
  %call12 = call i64 @axm_opt_is_some(ptr %ld11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %match_case14, label %match_next15
match_end10:
  %ld26 = load ptr, ptr %a9
  ret ptr %ld26
match_case14:
  %call16 = call i64 @axm_opt_get(ptr %ld11)
  store i64 %call16, ptr %a17
  %ld18 = load ptr, ptr %a1
  %ld19 = load i64, ptr %a17
  %call20 = call ptr @axm_fn_json_text(ptr %ld18, i64 %ld19)
  store ptr %call20, ptr %a9
  br label %match_end10
match_next15:
  %ld21 = load ptr, ptr %a8
  %call22 = call i64 @axm_opt_is_some(ptr %ld21)
  %cmp23 = icmp eq i64 %call22, 0
  br i1 %cmp23, label %match_case24, label %match_next25
match_case24:
  store ptr @axm_str_252, ptr %a9
  br label %match_end10
match_next25:
  call void @axm_trap(ptr @axm_str_281)
  unreachable
}


define internal ptr @axm_fn_audit_record_line(ptr %p0) {
entry:
  %a28 = alloca ptr
  %a25 = alloca ptr
  %a22 = alloca ptr
  %a19 = alloca ptr
  %a16 = alloca ptr
  %a13 = alloca ptr
  %a10 = alloca ptr
  %a7 = alloca ptr
  %a4 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_json_parse(ptr %ld2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call ptr @axm_fn_audit_field(ptr %ld5, i64 0, ptr @axm_str_255)
  store ptr %call6, ptr %a7
  %ld8 = load ptr, ptr %a4
  %call9 = call ptr @axm_fn_audit_field(ptr %ld8, i64 0, ptr @axm_str_256)
  store ptr %call9, ptr %a10
  %ld11 = load ptr, ptr %a4
  %call12 = call ptr @axm_fn_audit_field(ptr %ld11, i64 0, ptr @axm_str_258)
  store ptr %call12, ptr %a13
  %ld14 = load ptr, ptr %a4
  %call15 = call ptr @axm_fn_audit_field(ptr %ld14, i64 0, ptr @axm_str_259)
  store ptr %call15, ptr %a16
  %ld17 = load ptr, ptr %a4
  %call18 = call ptr @axm_fn_audit_field(ptr %ld17, i64 0, ptr @axm_str_260)
  store ptr %call18, ptr %a19
  %ld20 = load ptr, ptr %a4
  %call21 = call ptr @axm_fn_audit_field(ptr %ld20, i64 0, ptr @axm_str_261)
  store ptr %call21, ptr %a22
  %ld23 = load ptr, ptr %a4
  %call24 = call ptr @axm_fn_audit_field(ptr %ld23, i64 0, ptr @axm_str_263)
  store ptr %call24, ptr %a25
  %ld26 = load ptr, ptr %a4
  %call27 = call ptr @axm_fn_audit_field(ptr %ld26, i64 0, ptr @axm_str_264)
  store ptr %call27, ptr %a28
  %ld29 = load ptr, ptr %a7
  %ld30 = load ptr, ptr %a10
  %ld31 = load ptr, ptr %a13
  %ld32 = load ptr, ptr %a22
  %ld33 = load ptr, ptr %a16
  %ld34 = load ptr, ptr %a19
  %ld35 = load ptr, ptr %a25
  %ld36 = load ptr, ptr %a28
  %call37 = call ptr @axm_vec_new(i64 0)
  %cast38 = ptrtoint ptr %ld29 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast38)
  %cast39 = ptrtoint ptr %ld30 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast39)
  %cast40 = ptrtoint ptr %ld31 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast40)
  %cast41 = ptrtoint ptr %ld32 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast41)
  %cast42 = ptrtoint ptr %ld33 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast42)
  %cast43 = ptrtoint ptr %ld34 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast43)
  %cast44 = ptrtoint ptr %ld35 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast44)
  %cast45 = ptrtoint ptr %ld36 to i64
  call void @axm_vec_push(ptr %call37, i64 %cast45)
  %call46 = call ptr @axm_fmt(ptr @axm_str_282, ptr %call37)
  ret ptr %call46
}


define internal ptr @axm_fn_debug_audit_dump(i1 %p0) {
entry:
  %a91 = alloca ptr
  %a82 = alloca i64
  %a80 = alloca ptr
  %a48 = alloca ptr
  %a39 = alloca i64
  %a37 = alloca ptr
  %a12 = alloca ptr
  %a10 = alloca ptr
  %a5 = alloca ptr
  %a1 = alloca i1
  store i1 %p0, ptr %a1
  %ld2 = load ptr, ptr @axm_g_audit_captures
  %call3 = call i64 @axm_ref_get(ptr %ld2)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr @axm_g_audit_captures
  %call7 = call i64 @axm_ref_get(ptr %ld6)
  %cast8 = inttoptr i64 %call7 to ptr
  %call9 = call ptr @axm_map_keys(ptr %cast8)
  store ptr %call9, ptr %a10
  %call11 = call ptr @axm_vec_new(i64 0)
  store ptr %call11, ptr %a12
  %ld13 = load ptr, ptr %a12
  %ld14 = load ptr, ptr %a10
  %call15 = call i64 @axm_vec_len(ptr %ld14)
  %ld16 = load ptr, ptr @axm_g_audit_failure_count
  %call17 = call i64 @axm_ref_get(ptr %ld16)
  %ld18 = load ptr, ptr @axm_g_audit_records
  %call19 = call i64 @axm_ref_get(ptr %ld18)
  %cast20 = inttoptr i64 %call19 to ptr
  %call21 = call i64 @axm_vec_len(ptr %cast20)
  %call22 = call ptr @axm_vec_new(i64 0)
  %call23 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call23, i64 %call15)
  %call24 = call ptr @axm_sb_finish(ptr %call23)
  %cast25 = ptrtoint ptr %call24 to i64
  call void @axm_vec_push(ptr %call22, i64 %cast25)
  %call26 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call26, i64 %call17)
  %call27 = call ptr @axm_sb_finish(ptr %call26)
  %cast28 = ptrtoint ptr %call27 to i64
  call void @axm_vec_push(ptr %call22, i64 %cast28)
  %call29 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call29, i64 %call21)
  %call30 = call ptr @axm_sb_finish(ptr %call29)
  %cast31 = ptrtoint ptr %call30 to i64
  call void @axm_vec_push(ptr %call22, i64 %cast31)
  %call32 = call ptr @axm_fmt(ptr @axm_str_283, ptr %call22)
  %cast33 = ptrtoint ptr %call32 to i64
  call void @axm_vec_push(ptr %ld13, i64 %cast33)
  %ld34 = load ptr, ptr %a12
  %cast35 = ptrtoint ptr @axm_str_284 to i64
  call void @axm_vec_push(ptr %ld34, i64 %cast35)
  %ld36 = load ptr, ptr %a10
  store ptr %ld36, ptr %a37
  %call38 = call i64 @axm_vec_len(ptr %ld36)
  store i64 0, ptr %a39
  br label %iter_hdr40
iter_hdr40:
  %ld43 = load i64, ptr %a39
  %cmp44 = icmp slt i64 %ld43, %call38
  br i1 %cmp44, label %iter_body41, label %iter_exit42
iter_body41:
  %ld45 = load ptr, ptr %a37
  %call46 = call i64 @axm_vec_at(ptr %ld45, i64 %ld43)
  %cast47 = inttoptr i64 %call46 to ptr
  store ptr %cast47, ptr %a48
  %ld49 = load ptr, ptr %a12
  %ld50 = load ptr, ptr %a48
  %ld51 = load ptr, ptr %a5
  %ld52 = load ptr, ptr %a48
  %cast53 = ptrtoint ptr %ld52 to i64
  %call54 = call i64 @axm_map_at(ptr %ld51, i64 %cast53)
  %cast55 = inttoptr i64 %call54 to ptr
  %call56 = call ptr @axm_vec_new(i64 0)
  %cast57 = ptrtoint ptr %ld50 to i64
  call void @axm_vec_push(ptr %call56, i64 %cast57)
  %cast58 = ptrtoint ptr %cast55 to i64
  call void @axm_vec_push(ptr %call56, i64 %cast58)
  %call59 = call ptr @axm_fmt(ptr @axm_str_285, ptr %call56)
  %cast60 = ptrtoint ptr %call59 to i64
  call void @axm_vec_push(ptr %ld49, i64 %cast60)
  %ld61 = load i64, ptr %a39
  %bin62 = add i64 %ld61, 1
  store i64 %bin62, ptr %a39
  br label %iter_hdr40
iter_exit42:
  %ld63 = load ptr, ptr %a10
  %call64 = call i64 @axm_vec_len(ptr %ld63)
  %cmp65 = icmp eq i64 %call64, 0
  br i1 %cmp65, label %then66, label %else67
then66:
  %ld69 = load ptr, ptr %a12
  %cast70 = ptrtoint ptr @axm_str_286 to i64
  call void @axm_vec_push(ptr %ld69, i64 %cast70)
  br label %ifend68
else67:
  br label %ifend68
ifend68:
  %ld71 = load i1, ptr %a1
  br i1 %ld71, label %then72, label %else73
then72:
  %ld75 = load ptr, ptr %a12
  %cast76 = ptrtoint ptr @axm_str_287 to i64
  call void @axm_vec_push(ptr %ld75, i64 %cast76)
  %ld77 = load ptr, ptr @axm_g_audit_records
  %call78 = call i64 @axm_ref_get(ptr %ld77)
  %cast79 = inttoptr i64 %call78 to ptr
  store ptr %cast79, ptr %a80
  %call81 = call i64 @axm_vec_len(ptr %cast79)
  store i64 0, ptr %a82
  br label %iter_hdr83
else73:
  br label %ifend74
ifend74:
  %ld111 = load ptr, ptr %a12
  %call112 = call ptr @axm_str_join(ptr @axm_str_267, ptr %ld111)
  ret ptr %call112
iter_hdr83:
  %ld86 = load i64, ptr %a82
  %cmp87 = icmp slt i64 %ld86, %call81
  br i1 %cmp87, label %iter_body84, label %iter_exit85
iter_body84:
  %ld88 = load ptr, ptr %a80
  %call89 = call i64 @axm_vec_at(ptr %ld88, i64 %ld86)
  %cast90 = inttoptr i64 %call89 to ptr
  store ptr %cast90, ptr %a91
  %ld92 = load ptr, ptr %a12
  %ld93 = load ptr, ptr %a91
  %call94 = call ptr @axm_fn_audit_record_line(ptr %ld93)
  %call95 = call ptr @axm_vec_new(i64 0)
  %cast96 = ptrtoint ptr %call94 to i64
  call void @axm_vec_push(ptr %call95, i64 %cast96)
  %call97 = call ptr @axm_fmt(ptr @axm_str_288, ptr %call95)
  %cast98 = ptrtoint ptr %call97 to i64
  call void @axm_vec_push(ptr %ld92, i64 %cast98)
  %ld99 = load i64, ptr %a82
  %bin100 = add i64 %ld99, 1
  store i64 %bin100, ptr %a82
  br label %iter_hdr83
iter_exit85:
  %ld101 = load ptr, ptr @axm_g_audit_records
  %call102 = call i64 @axm_ref_get(ptr %ld101)
  %cast103 = inttoptr i64 %call102 to ptr
  %call104 = call i64 @axm_vec_len(ptr %cast103)
  %cmp105 = icmp eq i64 %call104, 0
  br i1 %cmp105, label %then106, label %else107
then106:
  %ld109 = load ptr, ptr %a12
  %cast110 = ptrtoint ptr @axm_str_289 to i64
  call void @axm_vec_push(ptr %ld109, i64 %cast110)
  br label %ifend108
else107:
  br label %ifend108
ifend108:
  br label %ifend74
}


define internal ptr @axm_fn_audit_captures_json() {
entry:
  %a20 = alloca ptr
  %a11 = alloca i64
  %a9 = alloca ptr
  %a6 = alloca ptr
  %a4 = alloca ptr
  %ld1 = load ptr, ptr @axm_g_audit_captures
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  store ptr %cast3, ptr %a4
  %call5 = call ptr @axm_vec_new(i64 0)
  store ptr %call5, ptr %a6
  %ld7 = load ptr, ptr %a4
  %call8 = call ptr @axm_map_keys(ptr %ld7)
  store ptr %call8, ptr %a9
  %call10 = call i64 @axm_vec_len(ptr %call8)
  store i64 0, ptr %a11
  br label %iter_hdr12
iter_hdr12:
  %ld15 = load i64, ptr %a11
  %cmp16 = icmp slt i64 %ld15, %call10
  br i1 %cmp16, label %iter_body13, label %iter_exit14
iter_body13:
  %ld17 = load ptr, ptr %a9
  %call18 = call i64 @axm_vec_at(ptr %ld17, i64 %ld15)
  %cast19 = inttoptr i64 %call18 to ptr
  store ptr %cast19, ptr %a20
  %ld21 = load ptr, ptr %a6
  %ld22 = load ptr, ptr %a20
  %ld23 = load ptr, ptr %a4
  %ld24 = load ptr, ptr %a20
  %cast25 = ptrtoint ptr %ld24 to i64
  %call26 = call i64 @axm_map_at(ptr %ld23, i64 %cast25)
  %cast27 = inttoptr i64 %call26 to ptr
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = ptrtoint ptr %ld22 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  %cast30 = ptrtoint ptr %cast27 to i64
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %cast30)
  %cast31 = ptrtoint ptr %call28 to i64
  call void @axm_vec_push(ptr %ld21, i64 %cast31)
  %ld32 = load i64, ptr %a11
  %bin33 = add i64 %ld32, 1
  store i64 %bin33, ptr %a11
  br label %iter_hdr12
iter_exit14:
  %ld34 = load ptr, ptr %a6
  %call35 = call ptr @axm_fn_json_object_from_pairs(ptr %ld34)
  ret ptr %call35
}


define internal ptr @axm_fn_debug_audit_to_json() {
entry:
  %a2 = alloca ptr
  %call1 = call ptr @axm_vec_new(i64 0)
  store ptr %call1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call ptr @axm_fn_audit_captures_json()
  %call5 = call ptr @axm_tuple_new(i64 2)
  %cast6 = ptrtoint ptr @axm_str_290 to i64
  call void @axm_tuple_set(ptr %call5, i64 0, i64 %cast6)
  %cast7 = ptrtoint ptr %call4 to i64
  call void @axm_tuple_set(ptr %call5, i64 1, i64 %cast7)
  %cast8 = ptrtoint ptr %call5 to i64
  call void @axm_vec_push(ptr %ld3, i64 %cast8)
  %ld9 = load ptr, ptr %a2
  %ld10 = load ptr, ptr @axm_g_audit_failure_count
  %call11 = call i64 @axm_ref_get(ptr %ld10)
  %call12 = call ptr @axm_fn_json_int(i64 %call11)
  %call13 = call ptr @axm_tuple_new(i64 2)
  %cast14 = ptrtoint ptr @axm_str_291 to i64
  call void @axm_tuple_set(ptr %call13, i64 0, i64 %cast14)
  %cast15 = ptrtoint ptr %call12 to i64
  call void @axm_tuple_set(ptr %call13, i64 1, i64 %cast15)
  %cast16 = ptrtoint ptr %call13 to i64
  call void @axm_vec_push(ptr %ld9, i64 %cast16)
  %ld17 = load ptr, ptr %a2
  %ld18 = load ptr, ptr @axm_g_audit_records
  %call19 = call i64 @axm_ref_get(ptr %ld18)
  %cast20 = inttoptr i64 %call19 to ptr
  %call21 = call ptr @axm_fn_json_array(ptr %cast20)
  %call22 = call ptr @axm_tuple_new(i64 2)
  %cast23 = ptrtoint ptr @axm_str_292 to i64
  call void @axm_tuple_set(ptr %call22, i64 0, i64 %cast23)
  %cast24 = ptrtoint ptr %call21 to i64
  call void @axm_tuple_set(ptr %call22, i64 1, i64 %cast24)
  %cast25 = ptrtoint ptr %call22 to i64
  call void @axm_vec_push(ptr %ld17, i64 %cast25)
  %ld26 = load ptr, ptr %a2
  %call27 = call ptr @axm_fn_json_object_from_pairs(ptr %ld26)
  ret ptr %call27
}


define internal void @axm_fn_debug_audit_save_report(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %cast3 = ptrtoint ptr %ld2 to i64
  %cast4 = ptrtoint ptr @axm_str_252 to i64
  %cast5 = inttoptr i64 %cast3 to ptr
  %cast6 = inttoptr i64 %cast4 to ptr
  %call7 = call i64 @axm_str_eq(ptr %cast5, ptr %cast6)
  %cmp8 = icmp ne i64 %call7, 0
  br i1 %cmp8, label %then9, label %else10
then9:
  br label %ifend11
else10:
  %ld12 = load ptr, ptr %a1
  %call13 = call ptr @axm_fn_debug_audit_to_json()
  call void @axm_write_file(ptr %ld12, ptr %call13)
  br label %ifend11
ifend11:
  ret void
}


define internal i1 @axm_fn_json_is_ws(i64 %p0) {
entry:
  %a2 = alloca i1
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld4 = load i64, ptr %a1
  %cmp5 = icmp eq i64 %ld4, 32
  br i1 %cmp5, label %logic_short7, label %logic_next6
logic_end3:
  %ld18 = load i1, ptr %a2
  ret i1 %ld18
logic_next6:
  %ld8 = load i64, ptr %a1
  %cmp9 = icmp eq i64 %ld8, 9
  br i1 %cmp9, label %logic_short11, label %logic_next10
logic_short7:
  store i1 true, ptr %a2
  br label %logic_end3
logic_next10:
  %ld12 = load i64, ptr %a1
  %cmp13 = icmp eq i64 %ld12, 10
  br i1 %cmp13, label %logic_short15, label %logic_next14
logic_short11:
  store i1 true, ptr %a2
  br label %logic_end3
logic_next14:
  %ld16 = load i64, ptr %a1
  %cmp17 = icmp eq i64 %ld16, 13
  store i1 %cmp17, ptr %a2
  br label %logic_end3
logic_short15:
  store i1 true, ptr %a2
  br label %logic_end3
}


define internal i1 @axm_fn_json_is_digit(i64 %p0) {
entry:
  %a2 = alloca i1
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld4 = load i64, ptr %a1
  %call5 = call i32 @axm_cmp_i64(i64 %ld4, i64 48)
  %cmp6 = icmp ne i32 %call5, 0
  br i1 %cmp6, label %logic_next7, label %logic_short8
logic_end3:
  %ld12 = load i1, ptr %a2
  ret i1 %ld12
logic_next7:
  %ld9 = load i64, ptr %a1
  %call10 = call i32 @axm_cmp_i64(i64 %ld9, i64 57)
  %cmp11 = icmp ne i32 %call10, 2
  store i1 %cmp11, ptr %a2
  br label %logic_end3
logic_short8:
  store i1 false, ptr %a2
  br label %logic_end3
}


define internal void @axm_fn_json_skip_ws(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  br label %loop_header4
loop_header4:
  %ld5 = load ptr, ptr %a3
  %call6 = call i64 @axm_ref_get(ptr %ld5)
  %ld7 = load i64, ptr %a2
  %call8 = call i32 @axm_cmp_i64(i64 %call6, i64 %ld7)
  %cmp9 = icmp ne i32 %call8, 0
  br i1 %cmp9, label %then10, label %else11
then10:
  br label %ifend12
else11:
  %ld13 = load ptr, ptr %a1
  %ld14 = load ptr, ptr %a3
  %call15 = call i64 @axm_ref_get(ptr %ld14)
  %call16 = call i64 @axm_vec_at(ptr %ld13, i64 %call15)
  %cast17 = trunc i64 %call16 to i32
  %call18 = call i64 @axm_ord(i32 %cast17)
  %call19 = call i1 @axm_fn_json_is_ws(i64 %call18)
  br i1 %call19, label %then20, label %else21
ifend12:
  br label %loop_exit27
then20:
  %ld23 = load ptr, ptr %a3
  %ld24 = load ptr, ptr %a3
  %call25 = call i64 @axm_ref_get(ptr %ld24)
  %bin26 = add i64 %call25, 1
  call void @axm_ref_set(ptr %ld23, i64 %bin26)
  br label %loop_header4
else21:
  br label %ifend22
ifend22:
  br label %ifend12
loop_exit27:
  ret void
}


define internal void @axm_fn_json_expect(ptr %p0, i64 %p1, ptr %p2, i32 %p3) {
entry:
  %a4 = alloca i32
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i32 %p3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %ld6 = load i64, ptr %a2
  %ld7 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld5, i64 %ld6, ptr %ld7)
  %ld8 = load ptr, ptr %a3
  %call9 = call i64 @axm_ref_get(ptr %ld8)
  %ld10 = load i64, ptr %a2
  %call11 = call i32 @axm_cmp_i64(i64 %call9, i64 %ld10)
  %cmp12 = icmp ne i32 %call11, 0
  br i1 %cmp12, label %then13, label %else14
then13:
  call void @axm_trap(ptr @axm_str_293)
  unreachable
else14:
  %ld16 = load ptr, ptr %a1
  %ld17 = load ptr, ptr %a3
  %call18 = call i64 @axm_ref_get(ptr %ld17)
  %call19 = call i64 @axm_vec_at(ptr %ld16, i64 %call18)
  %cast20 = trunc i64 %call19 to i32
  %ld21 = load i32, ptr %a4
  %cast22 = zext i32 %cast20 to i64
  %cast23 = zext i32 %ld21 to i64
  %cmp24 = icmp eq i64 %cast22, %cast23
  br i1 %cmp24, label %then25, label %else26
ifend15:
  ret void
then25:
  %ld28 = load ptr, ptr %a3
  %ld29 = load ptr, ptr %a3
  %call30 = call i64 @axm_ref_get(ptr %ld29)
  %bin31 = add i64 %call30, 1
  call void @axm_ref_set(ptr %ld28, i64 %bin31)
  br label %ifend27
else26:
  %ld32 = load i32, ptr %a4
  %call33 = call ptr @axm_sb_new()
  %cast34 = zext i32 %ld32 to i64
  call void @axm_tf_3(ptr %call33, i64 %cast34)
  %call35 = call ptr @axm_sb_finish(ptr %call33)
  %call36 = call ptr @axm_vec_new(i64 0)
  %cast37 = ptrtoint ptr %call35 to i64
  call void @axm_vec_push(ptr %call36, i64 %cast37)
  %call38 = call ptr @axm_fmt(ptr @axm_str_294, ptr %call36)
  call void @axm_trap(ptr %call38)
  unreachable
ifend27:
  br label %ifend15
}


define internal i64 @axm_fn_json_hex_digit(i64 %p0) {
entry:
  %a47 = alloca i64
  %a36 = alloca i1
  %a30 = alloca i64
  %a19 = alloca i1
  %a13 = alloca i64
  %a2 = alloca i1
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld4 = load i64, ptr %a1
  %call5 = call i32 @axm_cmp_i64(i64 %ld4, i64 48)
  %cmp6 = icmp ne i32 %call5, 0
  br i1 %cmp6, label %logic_next7, label %logic_short8
logic_end3:
  %ld12 = load i1, ptr %a2
  br i1 %ld12, label %then14, label %else15
logic_next7:
  %ld9 = load i64, ptr %a1
  %call10 = call i32 @axm_cmp_i64(i64 %ld9, i64 57)
  %cmp11 = icmp ne i32 %call10, 2
  store i1 %cmp11, ptr %a2
  br label %logic_end3
logic_short8:
  store i1 false, ptr %a2
  br label %logic_end3
then14:
  %ld17 = load i64, ptr %a1
  %bin18 = sub i64 %ld17, 48
  store i64 %bin18, ptr %a13
  br label %ifend16
else15:
  %ld21 = load i64, ptr %a1
  %call22 = call i32 @axm_cmp_i64(i64 %ld21, i64 65)
  %cmp23 = icmp ne i32 %call22, 0
  br i1 %cmp23, label %logic_next24, label %logic_short25
ifend16:
  %ld55 = load i64, ptr %a13
  ret i64 %ld55
logic_end20:
  %ld29 = load i1, ptr %a19
  br i1 %ld29, label %then31, label %else32
logic_next24:
  %ld26 = load i64, ptr %a1
  %call27 = call i32 @axm_cmp_i64(i64 %ld26, i64 70)
  %cmp28 = icmp ne i32 %call27, 2
  store i1 %cmp28, ptr %a19
  br label %logic_end20
logic_short25:
  store i1 false, ptr %a19
  br label %logic_end20
then31:
  %ld34 = load i64, ptr %a1
  %bin35 = sub i64 %ld34, 55
  store i64 %bin35, ptr %a30
  br label %ifend33
else32:
  %ld38 = load i64, ptr %a1
  %call39 = call i32 @axm_cmp_i64(i64 %ld38, i64 97)
  %cmp40 = icmp ne i32 %call39, 0
  br i1 %cmp40, label %logic_next41, label %logic_short42
ifend33:
  %ld54 = load i64, ptr %a30
  store i64 %ld54, ptr %a13
  br label %ifend16
logic_end37:
  %ld46 = load i1, ptr %a36
  br i1 %ld46, label %then48, label %else49
logic_next41:
  %ld43 = load i64, ptr %a1
  %call44 = call i32 @axm_cmp_i64(i64 %ld43, i64 102)
  %cmp45 = icmp ne i32 %call44, 2
  store i1 %cmp45, ptr %a36
  br label %logic_end37
logic_short42:
  store i1 false, ptr %a36
  br label %logic_end37
then48:
  %ld51 = load i64, ptr %a1
  %bin52 = sub i64 %ld51, 87
  store i64 %bin52, ptr %a47
  br label %ifend50
else49:
  call void @axm_trap(ptr @axm_str_295)
  unreachable
ifend50:
  %ld53 = load i64, ptr %a47
  store i64 %ld53, ptr %a30
  br label %ifend33
}


define internal i64 @axm_fn_json_hex4(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a41 = alloca i64
  %a28 = alloca i64
  %a9 = alloca i64
  %a5 = alloca i64
  %a4 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store i64 0, ptr %a4
  store i64 0, ptr %a5
  br label %loop_header6
loop_header6:
  %ld7 = load i64, ptr %a5
  %cmp8 = icmp eq i64 %ld7, 4
  br i1 %cmp8, label %then10, label %else11
then10:
  %ld13 = load i64, ptr %a4
  store i64 %ld13, ptr %a9
  br label %ifend12
else11:
  %ld14 = load ptr, ptr %a3
  %call15 = call i64 @axm_ref_get(ptr %ld14)
  %ld16 = load i64, ptr %a2
  %call17 = call i32 @axm_cmp_i64(i64 %call15, i64 %ld16)
  %cmp18 = icmp ne i32 %call17, 0
  br i1 %cmp18, label %then19, label %else20
ifend12:
  %ld40 = load i64, ptr %a9
  store i64 %ld40, ptr %a41
  br label %loop_exit42
then19:
  call void @axm_trap(ptr @axm_str_296)
  unreachable
else20:
  %ld22 = load ptr, ptr %a1
  %ld23 = load ptr, ptr %a3
  %call24 = call i64 @axm_ref_get(ptr %ld23)
  %call25 = call i64 @axm_vec_at(ptr %ld22, i64 %call24)
  %cast26 = trunc i64 %call25 to i32
  %call27 = call i64 @axm_ord(i32 %cast26)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a3
  %ld30 = load ptr, ptr %a3
  %call31 = call i64 @axm_ref_get(ptr %ld30)
  %bin32 = add i64 %call31, 1
  call void @axm_ref_set(ptr %ld29, i64 %bin32)
  %ld33 = load i64, ptr %a4
  %bin34 = mul i64 %ld33, 16
  %ld35 = load i64, ptr %a28
  %call36 = call i64 @axm_fn_json_hex_digit(i64 %ld35)
  %bin37 = add i64 %bin34, %call36
  %ld38 = load i64, ptr %a5
  %bin39 = add i64 %ld38, 1
  store i64 %bin37, ptr %a4
  store i64 %bin39, ptr %a5
  br label %loop_header6
ifend21:
  unreachable
loop_exit42:
  %ld43 = load i64, ptr %a41
  ret i64 %ld43
}


define internal i64 @axm_fn_json_append(ptr %p0, ptr %p1, ptr %p2, ptr %p3, i64 %p4) {
entry:
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  %ld6 = load ptr, ptr %a1
  %ld7 = load ptr, ptr %a2
  %ld8 = load ptr, ptr %a3
  %ld9 = load ptr, ptr %a4
  %ld10 = load i64, ptr %a5
  %call11 = call ptr @axm_tuple_new(i64 4)
  %cast12 = ptrtoint ptr %ld7 to i64
  call void @axm_tuple_set(ptr %call11, i64 0, i64 %cast12)
  %cast13 = ptrtoint ptr %ld8 to i64
  call void @axm_tuple_set(ptr %call11, i64 1, i64 %cast13)
  %cast14 = ptrtoint ptr %ld9 to i64
  call void @axm_tuple_set(ptr %call11, i64 2, i64 %cast14)
  call void @axm_tuple_set(ptr %call11, i64 3, i64 %ld10)
  %cast15 = ptrtoint ptr %call11 to i64
  call void @axm_vec_push(ptr %ld6, i64 %cast15)
  %ld16 = load ptr, ptr %a1
  %call17 = call i64 @axm_vec_len(ptr %ld16)
  %bin18 = sub i64 %call17, 1
  ret i64 %bin18
}


define internal ptr @axm_fn_json_escape_decoded(i64 %p0) {
entry:
  %a62 = alloca ptr
  %a52 = alloca ptr
  %a42 = alloca ptr
  %a32 = alloca ptr
  %a22 = alloca ptr
  %a16 = alloca ptr
  %a10 = alloca ptr
  %a4 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %cmp3 = icmp eq i64 %ld2, 34
  br i1 %cmp3, label %then5, label %else6
then5:
  store ptr @axm_str_297, ptr %a4
  br label %ifend7
else6:
  %ld8 = load i64, ptr %a1
  %cmp9 = icmp eq i64 %ld8, 92
  br i1 %cmp9, label %then11, label %else12
ifend7:
  %ld77 = load ptr, ptr %a4
  ret ptr %ld77
then11:
  store ptr @axm_str_298, ptr %a10
  br label %ifend13
else12:
  %ld14 = load i64, ptr %a1
  %cmp15 = icmp eq i64 %ld14, 47
  br i1 %cmp15, label %then17, label %else18
ifend13:
  %ld76 = load ptr, ptr %a10
  store ptr %ld76, ptr %a4
  br label %ifend7
then17:
  store ptr @axm_str_299, ptr %a16
  br label %ifend19
else18:
  %ld20 = load i64, ptr %a1
  %cmp21 = icmp eq i64 %ld20, 98
  br i1 %cmp21, label %then23, label %else24
ifend19:
  %ld75 = load ptr, ptr %a16
  store ptr %ld75, ptr %a10
  br label %ifend13
then23:
  %call26 = call i32 @axm_chr(i64 8)
  %call27 = call ptr @axm_sb_new()
  %cast28 = zext i32 %call26 to i64
  call void @axm_tf_3(ptr %call27, i64 %cast28)
  %call29 = call ptr @axm_sb_finish(ptr %call27)
  store ptr %call29, ptr %a22
  br label %ifend25
else24:
  %ld30 = load i64, ptr %a1
  %cmp31 = icmp eq i64 %ld30, 102
  br i1 %cmp31, label %then33, label %else34
ifend25:
  %ld74 = load ptr, ptr %a22
  store ptr %ld74, ptr %a16
  br label %ifend19
then33:
  %call36 = call i32 @axm_chr(i64 12)
  %call37 = call ptr @axm_sb_new()
  %cast38 = zext i32 %call36 to i64
  call void @axm_tf_3(ptr %call37, i64 %cast38)
  %call39 = call ptr @axm_sb_finish(ptr %call37)
  store ptr %call39, ptr %a32
  br label %ifend35
else34:
  %ld40 = load i64, ptr %a1
  %cmp41 = icmp eq i64 %ld40, 110
  br i1 %cmp41, label %then43, label %else44
ifend35:
  %ld73 = load ptr, ptr %a32
  store ptr %ld73, ptr %a22
  br label %ifend25
then43:
  %call46 = call i32 @axm_chr(i64 10)
  %call47 = call ptr @axm_sb_new()
  %cast48 = zext i32 %call46 to i64
  call void @axm_tf_3(ptr %call47, i64 %cast48)
  %call49 = call ptr @axm_sb_finish(ptr %call47)
  store ptr %call49, ptr %a42
  br label %ifend45
else44:
  %ld50 = load i64, ptr %a1
  %cmp51 = icmp eq i64 %ld50, 114
  br i1 %cmp51, label %then53, label %else54
ifend45:
  %ld72 = load ptr, ptr %a42
  store ptr %ld72, ptr %a32
  br label %ifend35
then53:
  %call56 = call i32 @axm_chr(i64 13)
  %call57 = call ptr @axm_sb_new()
  %cast58 = zext i32 %call56 to i64
  call void @axm_tf_3(ptr %call57, i64 %cast58)
  %call59 = call ptr @axm_sb_finish(ptr %call57)
  store ptr %call59, ptr %a52
  br label %ifend55
else54:
  %ld60 = load i64, ptr %a1
  %cmp61 = icmp eq i64 %ld60, 116
  br i1 %cmp61, label %then63, label %else64
ifend55:
  %ld71 = load ptr, ptr %a52
  store ptr %ld71, ptr %a42
  br label %ifend45
then63:
  %call66 = call i32 @axm_chr(i64 9)
  %call67 = call ptr @axm_sb_new()
  %cast68 = zext i32 %call66 to i64
  call void @axm_tf_3(ptr %call67, i64 %cast68)
  %call69 = call ptr @axm_sb_finish(ptr %call67)
  store ptr %call69, ptr %a62
  br label %ifend65
else64:
  store ptr @axm_str_252, ptr %a62
  br label %ifend65
ifend65:
  %ld70 = load ptr, ptr %a62
  store ptr %ld70, ptr %a52
  br label %ifend55
}


define internal ptr @axm_fn_json_parse_escape(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a122 = alloca ptr
  %a114 = alloca ptr
  %a101 = alloca ptr
  %a90 = alloca i1
  %a74 = alloca ptr
  %a63 = alloca i1
  %a62 = alloca i64
  %a46 = alloca ptr
  %a35 = alloca i1
  %a34 = alloca i64
  %a26 = alloca ptr
  %a19 = alloca i64
  %a9 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a3
  %call5 = call i64 @axm_ref_get(ptr %ld4)
  %ld6 = load i64, ptr %a2
  %call7 = call i32 @axm_cmp_i64(i64 %call5, i64 %ld6)
  %cmp8 = icmp ne i32 %call7, 0
  br i1 %cmp8, label %then10, label %else11
then10:
  call void @axm_trap(ptr @axm_str_300)
  unreachable
else11:
  %ld13 = load ptr, ptr %a1
  %ld14 = load ptr, ptr %a3
  %call15 = call i64 @axm_ref_get(ptr %ld14)
  %call16 = call i64 @axm_vec_at(ptr %ld13, i64 %call15)
  %cast17 = trunc i64 %call16 to i32
  %call18 = call i64 @axm_ord(i32 %cast17)
  store i64 %call18, ptr %a19
  %ld20 = load ptr, ptr %a3
  %ld21 = load ptr, ptr %a3
  %call22 = call i64 @axm_ref_get(ptr %ld21)
  %bin23 = add i64 %call22, 1
  call void @axm_ref_set(ptr %ld20, i64 %bin23)
  %ld24 = load i64, ptr %a19
  %cmp25 = icmp eq i64 %ld24, 117
  br i1 %cmp25, label %then27, label %else28
ifend12:
  %ld129 = load ptr, ptr %a9
  ret ptr %ld129
then27:
  %ld30 = load ptr, ptr %a1
  %ld31 = load i64, ptr %a2
  %ld32 = load ptr, ptr %a3
  %call33 = call i64 @axm_fn_json_hex4(ptr %ld30, i64 %ld31, ptr %ld32)
  store i64 %call33, ptr %a34
  %ld37 = load i64, ptr %a34
  %call38 = call i32 @axm_cmp_i64(i64 %ld37, i64 55296)
  %cmp39 = icmp ne i32 %call38, 0
  br i1 %cmp39, label %logic_next40, label %logic_short41
else28:
  %ld112 = load i64, ptr %a19
  %call113 = call ptr @axm_fn_json_escape_decoded(i64 %ld112)
  store ptr %call113, ptr %a114
  %ld115 = load ptr, ptr %a114
  %cast116 = ptrtoint ptr %ld115 to i64
  %cast117 = ptrtoint ptr @axm_str_252 to i64
  %cast118 = inttoptr i64 %cast116 to ptr
  %cast119 = inttoptr i64 %cast117 to ptr
  %call120 = call i64 @axm_str_eq(ptr %cast118, ptr %cast119)
  %cmp121 = icmp ne i64 %call120, 0
  br i1 %cmp121, label %then123, label %else124
ifend29:
  %ld128 = load ptr, ptr %a26
  store ptr %ld128, ptr %a9
  br label %ifend12
logic_end36:
  %ld45 = load i1, ptr %a35
  br i1 %ld45, label %then47, label %else48
logic_next40:
  %ld42 = load i64, ptr %a34
  %call43 = call i32 @axm_cmp_i64(i64 %ld42, i64 56319)
  %cmp44 = icmp ne i32 %call43, 2
  store i1 %cmp44, ptr %a35
  br label %logic_end36
logic_short41:
  store i1 false, ptr %a35
  br label %logic_end36
then47:
  %ld50 = load ptr, ptr %a1
  %ld51 = load i64, ptr %a2
  %ld52 = load ptr, ptr %a3
  %call53 = call i32 @axm_chr(i64 92)
  call void @axm_fn_json_expect(ptr %ld50, i64 %ld51, ptr %ld52, i32 %call53)
  %ld54 = load ptr, ptr %a1
  %ld55 = load i64, ptr %a2
  %ld56 = load ptr, ptr %a3
  %call57 = call i32 @axm_chr(i64 117)
  call void @axm_fn_json_expect(ptr %ld54, i64 %ld55, ptr %ld56, i32 %call57)
  %ld58 = load ptr, ptr %a1
  %ld59 = load i64, ptr %a2
  %ld60 = load ptr, ptr %a3
  %call61 = call i64 @axm_fn_json_hex4(ptr %ld58, i64 %ld59, ptr %ld60)
  store i64 %call61, ptr %a62
  %ld65 = load i64, ptr %a62
  %call66 = call i32 @axm_cmp_i64(i64 %ld65, i64 56320)
  %cmp67 = icmp ne i32 %call66, 0
  br i1 %cmp67, label %logic_next68, label %logic_short69
else48:
  %ld92 = load i64, ptr %a34
  %call93 = call i32 @axm_cmp_i64(i64 %ld92, i64 56320)
  %cmp94 = icmp ne i32 %call93, 0
  br i1 %cmp94, label %logic_next95, label %logic_short96
ifend49:
  %ld111 = load ptr, ptr %a46
  store ptr %ld111, ptr %a26
  br label %ifend29
logic_end64:
  %ld73 = load i1, ptr %a63
  br i1 %ld73, label %then75, label %else76
logic_next68:
  %ld70 = load i64, ptr %a62
  %call71 = call i32 @axm_cmp_i64(i64 %ld70, i64 57343)
  %cmp72 = icmp ne i32 %call71, 2
  store i1 %cmp72, ptr %a63
  br label %logic_end64
logic_short69:
  store i1 false, ptr %a63
  br label %logic_end64
then75:
  %ld78 = load i64, ptr %a34
  %bin79 = sub i64 %ld78, 55296
  %bin80 = mul i64 %bin79, 1024
  %ld81 = load i64, ptr %a62
  %bin82 = sub i64 %ld81, 56320
  %bin83 = add i64 65536, %bin80
  %bin84 = add i64 %bin83, %bin82
  %call85 = call i32 @axm_chr(i64 %bin84)
  %call86 = call ptr @axm_sb_new()
  %cast87 = zext i32 %call85 to i64
  call void @axm_tf_3(ptr %call86, i64 %cast87)
  %call88 = call ptr @axm_sb_finish(ptr %call86)
  store ptr %call88, ptr %a74
  br label %ifend77
else76:
  call void @axm_trap(ptr @axm_str_301)
  unreachable
ifend77:
  %ld89 = load ptr, ptr %a74
  store ptr %ld89, ptr %a46
  br label %ifend49
logic_end91:
  %ld100 = load i1, ptr %a90
  br i1 %ld100, label %then102, label %else103
logic_next95:
  %ld97 = load i64, ptr %a34
  %call98 = call i32 @axm_cmp_i64(i64 %ld97, i64 57343)
  %cmp99 = icmp ne i32 %call98, 2
  store i1 %cmp99, ptr %a90
  br label %logic_end91
logic_short96:
  store i1 false, ptr %a90
  br label %logic_end91
then102:
  call void @axm_trap(ptr @axm_str_302)
  unreachable
else103:
  %ld105 = load i64, ptr %a34
  %call106 = call i32 @axm_chr(i64 %ld105)
  %call107 = call ptr @axm_sb_new()
  %cast108 = zext i32 %call106 to i64
  call void @axm_tf_3(ptr %call107, i64 %cast108)
  %call109 = call ptr @axm_sb_finish(ptr %call107)
  store ptr %call109, ptr %a101
  br label %ifend104
ifend104:
  %ld110 = load ptr, ptr %a101
  store ptr %ld110, ptr %a46
  br label %ifend49
then123:
  call void @axm_trap(ptr @axm_str_303)
  unreachable
else124:
  %ld126 = load ptr, ptr %a114
  store ptr %ld126, ptr %a122
  br label %ifend125
ifend125:
  %ld127 = load ptr, ptr %a122
  store ptr %ld127, ptr %a26
  br label %ifend29
}


define internal ptr @axm_fn_json_parse_string(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a64 = alloca ptr
  %a34 = alloca ptr
  %a27 = alloca i64
  %a24 = alloca i32
  %a15 = alloca ptr
  %a8 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load i64, ptr %a2
  %ld6 = load ptr, ptr %a3
  %call7 = call i32 @axm_chr(i64 34)
  call void @axm_fn_json_expect(ptr %ld4, i64 %ld5, ptr %ld6, i32 %call7)
  store ptr @axm_str_252, ptr %a8
  br label %loop_header9
loop_header9:
  %ld10 = load ptr, ptr %a3
  %call11 = call i64 @axm_ref_get(ptr %ld10)
  %ld12 = load i64, ptr %a2
  %call13 = call i32 @axm_cmp_i64(i64 %call11, i64 %ld12)
  %cmp14 = icmp ne i32 %call13, 0
  br i1 %cmp14, label %then16, label %else17
then16:
  call void @axm_trap(ptr @axm_str_304)
  unreachable
else17:
  %ld19 = load ptr, ptr %a1
  %ld20 = load ptr, ptr %a3
  %call21 = call i64 @axm_ref_get(ptr %ld20)
  %call22 = call i64 @axm_vec_at(ptr %ld19, i64 %call21)
  %cast23 = trunc i64 %call22 to i32
  store i32 %cast23, ptr %a24
  %ld25 = load i32, ptr %a24
  %call26 = call i64 @axm_ord(i32 %ld25)
  store i64 %call26, ptr %a27
  %ld28 = load ptr, ptr %a3
  %ld29 = load ptr, ptr %a3
  %call30 = call i64 @axm_ref_get(ptr %ld29)
  %bin31 = add i64 %call30, 1
  call void @axm_ref_set(ptr %ld28, i64 %bin31)
  %ld32 = load i64, ptr %a27
  %cmp33 = icmp eq i64 %ld32, 34
  br i1 %cmp33, label %then35, label %else36
ifend18:
  %ld63 = load ptr, ptr %a15
  store ptr %ld63, ptr %a64
  br label %loop_exit65
then35:
  %ld38 = load ptr, ptr %a8
  store ptr %ld38, ptr %a34
  br label %ifend37
else36:
  %ld39 = load i64, ptr %a27
  %call40 = call i32 @axm_cmp_i64(i64 %ld39, i64 32)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %then42, label %else43
ifend37:
  %ld62 = load ptr, ptr %a34
  store ptr %ld62, ptr %a15
  br label %ifend18
then42:
  call void @axm_trap(ptr @axm_str_305)
  unreachable
else43:
  %ld45 = load i64, ptr %a27
  %cmp46 = icmp eq i64 %ld45, 92
  br i1 %cmp46, label %then47, label %else48
ifend44:
  unreachable
then47:
  %ld50 = load ptr, ptr %a8
  %ld51 = load ptr, ptr %a1
  %ld52 = load i64, ptr %a2
  %ld53 = load ptr, ptr %a3
  %call54 = call ptr @axm_fn_json_parse_escape(ptr %ld51, i64 %ld52, ptr %ld53)
  %call55 = call ptr @axm_str_concat(ptr %ld50, ptr %call54)
  store ptr %call55, ptr %a8
  br label %loop_header9
else48:
  %ld56 = load ptr, ptr %a8
  %ld57 = load i32, ptr %a24
  %call58 = call ptr @axm_sb_new()
  %cast59 = zext i32 %ld57 to i64
  call void @axm_tf_3(ptr %call58, i64 %cast59)
  %call60 = call ptr @axm_sb_finish(ptr %call58)
  %call61 = call ptr @axm_str_concat(ptr %ld56, ptr %call60)
  store ptr %call61, ptr %a8
  br label %loop_header9
ifend49:
  unreachable
loop_exit65:
  %ld66 = load ptr, ptr %a64
  ret ptr %ld66
}


define internal ptr @axm_fn_json_hex_byte(i64 %p0) {
entry:
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load ptr, ptr @axm_g_json_hex_digits
  %ld3 = load i64, ptr %a1
  %bin4 = srem i64 %ld3, 16
  %cmp5 = icmp slt i64 16, 0
  %bin6 = sub i64 0, 16
  %sel7 = select i1 %cmp5, i64 %bin6, i64 16
  %cmp8 = icmp slt i64 %bin4, 0
  %bin9 = add i64 %bin4, %sel7
  %sel10 = select i1 %cmp8, i64 %bin9, i64 %bin4
  %bin11 = sub i64 %ld3, %sel10
  %bin12 = sdiv i64 %bin11, 16
  %call13 = call i32 @axm_str_at(ptr %ld2, i64 %bin12)
  %call14 = call ptr @axm_sb_new()
  %cast15 = zext i32 %call13 to i64
  call void @axm_tf_3(ptr %call14, i64 %cast15)
  %call16 = call ptr @axm_sb_finish(ptr %call14)
  %ld17 = load ptr, ptr @axm_g_json_hex_digits
  %ld18 = load i64, ptr %a1
  %bin19 = srem i64 %ld18, 16
  %cmp20 = icmp slt i64 16, 0
  %bin21 = sub i64 0, 16
  %sel22 = select i1 %cmp20, i64 %bin21, i64 16
  %cmp23 = icmp slt i64 %bin19, 0
  %bin24 = add i64 %bin19, %sel22
  %sel25 = select i1 %cmp23, i64 %bin24, i64 %bin19
  %call26 = call i32 @axm_str_at(ptr %ld17, i64 %sel25)
  %call27 = call ptr @axm_sb_new()
  %cast28 = zext i32 %call26 to i64
  call void @axm_tf_3(ptr %call27, i64 %cast28)
  %call29 = call ptr @axm_sb_finish(ptr %call27)
  %call30 = call ptr @axm_str_concat(ptr %call16, ptr %call29)
  ret ptr %call30
}


define internal ptr @axm_fn_json_quote(ptr %p0) {
entry:
  %a113 = alloca ptr
  %a27 = alloca i64
  %a24 = alloca i32
  %a14 = alloca ptr
  %a9 = alloca ptr
  %a8 = alloca i64
  %a7 = alloca i64
  %a4 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_str_chars(ptr %ld2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  store i64 %call6, ptr %a7
  store i64 0, ptr %a8
  store ptr @axm_str_297, ptr %a9
  br label %loop_header10
loop_header10:
  %ld11 = load i64, ptr %a8
  %ld12 = load i64, ptr %a7
  %cmp13 = icmp eq i64 %ld11, %ld12
  br i1 %cmp13, label %then15, label %else16
then15:
  %ld18 = load ptr, ptr %a9
  %call19 = call ptr @axm_str_concat(ptr %ld18, ptr @axm_str_297)
  store ptr %call19, ptr %a14
  br label %ifend17
else16:
  %ld20 = load ptr, ptr %a4
  %ld21 = load i64, ptr %a8
  %call22 = call i64 @axm_vec_at(ptr %ld20, i64 %ld21)
  %cast23 = trunc i64 %call22 to i32
  store i32 %cast23, ptr %a24
  %ld25 = load i32, ptr %a24
  %call26 = call i64 @axm_ord(i32 %ld25)
  store i64 %call26, ptr %a27
  %ld28 = load i64, ptr %a27
  %cmp29 = icmp eq i64 %ld28, 34
  br i1 %cmp29, label %then30, label %else31
ifend17:
  %ld112 = load ptr, ptr %a14
  store ptr %ld112, ptr %a113
  br label %loop_exit114
then30:
  %ld33 = load i64, ptr %a8
  %bin34 = add i64 %ld33, 1
  %ld35 = load ptr, ptr %a9
  %call36 = call ptr @axm_str_concat(ptr %ld35, ptr @axm_str_306)
  store i64 %bin34, ptr %a8
  store ptr %call36, ptr %a9
  br label %loop_header10
else31:
  %ld37 = load i64, ptr %a27
  %cmp38 = icmp eq i64 %ld37, 92
  br i1 %cmp38, label %then39, label %else40
ifend32:
  unreachable
then39:
  %ld42 = load i64, ptr %a8
  %bin43 = add i64 %ld42, 1
  %ld44 = load ptr, ptr %a9
  %call45 = call ptr @axm_str_concat(ptr %ld44, ptr @axm_str_307)
  store i64 %bin43, ptr %a8
  store ptr %call45, ptr %a9
  br label %loop_header10
else40:
  %ld46 = load i64, ptr %a27
  %cmp47 = icmp eq i64 %ld46, 8
  br i1 %cmp47, label %then48, label %else49
ifend41:
  unreachable
then48:
  %ld51 = load i64, ptr %a8
  %bin52 = add i64 %ld51, 1
  %ld53 = load ptr, ptr %a9
  %call54 = call ptr @axm_str_concat(ptr %ld53, ptr @axm_str_308)
  store i64 %bin52, ptr %a8
  store ptr %call54, ptr %a9
  br label %loop_header10
else49:
  %ld55 = load i64, ptr %a27
  %cmp56 = icmp eq i64 %ld55, 12
  br i1 %cmp56, label %then57, label %else58
ifend50:
  unreachable
then57:
  %ld60 = load i64, ptr %a8
  %bin61 = add i64 %ld60, 1
  %ld62 = load ptr, ptr %a9
  %call63 = call ptr @axm_str_concat(ptr %ld62, ptr @axm_str_309)
  store i64 %bin61, ptr %a8
  store ptr %call63, ptr %a9
  br label %loop_header10
else58:
  %ld64 = load i64, ptr %a27
  %cmp65 = icmp eq i64 %ld64, 10
  br i1 %cmp65, label %then66, label %else67
ifend59:
  unreachable
then66:
  %ld69 = load i64, ptr %a8
  %bin70 = add i64 %ld69, 1
  %ld71 = load ptr, ptr %a9
  %call72 = call ptr @axm_str_concat(ptr %ld71, ptr @axm_str_310)
  store i64 %bin70, ptr %a8
  store ptr %call72, ptr %a9
  br label %loop_header10
else67:
  %ld73 = load i64, ptr %a27
  %cmp74 = icmp eq i64 %ld73, 13
  br i1 %cmp74, label %then75, label %else76
ifend68:
  unreachable
then75:
  %ld78 = load i64, ptr %a8
  %bin79 = add i64 %ld78, 1
  %ld80 = load ptr, ptr %a9
  %call81 = call ptr @axm_str_concat(ptr %ld80, ptr @axm_str_311)
  store i64 %bin79, ptr %a8
  store ptr %call81, ptr %a9
  br label %loop_header10
else76:
  %ld82 = load i64, ptr %a27
  %cmp83 = icmp eq i64 %ld82, 9
  br i1 %cmp83, label %then84, label %else85
ifend77:
  unreachable
then84:
  %ld87 = load i64, ptr %a8
  %bin88 = add i64 %ld87, 1
  %ld89 = load ptr, ptr %a9
  %call90 = call ptr @axm_str_concat(ptr %ld89, ptr @axm_str_312)
  store i64 %bin88, ptr %a8
  store ptr %call90, ptr %a9
  br label %loop_header10
else85:
  %ld91 = load i64, ptr %a27
  %call92 = call i32 @axm_cmp_i64(i64 %ld91, i64 32)
  %cmp93 = icmp eq i32 %call92, 0
  br i1 %cmp93, label %then94, label %else95
ifend86:
  unreachable
then94:
  %ld97 = load i64, ptr %a8
  %bin98 = add i64 %ld97, 1
  %ld99 = load ptr, ptr %a9
  %ld100 = load i64, ptr %a27
  %call101 = call ptr @axm_fn_json_hex_byte(i64 %ld100)
  %call102 = call ptr @axm_str_concat(ptr @axm_str_313, ptr %call101)
  %call103 = call ptr @axm_str_concat(ptr %ld99, ptr %call102)
  store i64 %bin98, ptr %a8
  store ptr %call103, ptr %a9
  br label %loop_header10
else95:
  %ld104 = load i64, ptr %a8
  %bin105 = add i64 %ld104, 1
  %ld106 = load ptr, ptr %a9
  %ld107 = load i32, ptr %a24
  %call108 = call ptr @axm_sb_new()
  %cast109 = zext i32 %ld107 to i64
  call void @axm_tf_3(ptr %call108, i64 %cast109)
  %call110 = call ptr @axm_sb_finish(ptr %call108)
  %call111 = call ptr @axm_str_concat(ptr %ld106, ptr %call110)
  store i64 %bin105, ptr %a8
  store ptr %call111, ptr %a9
  br label %loop_header10
ifend96:
  unreachable
loop_exit114:
  %ld115 = load ptr, ptr %a113
  ret ptr %ld115
}


define internal ptr @axm_fn_json_chars_to_str(ptr %p0) {
entry:
  %a26 = alloca ptr
  %a9 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 0, ptr %a2
  store ptr @axm_str_252, ptr %a3
  br label %loop_header4
loop_header4:
  %ld5 = load i64, ptr %a2
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %cmp8 = icmp eq i64 %ld5, %call7
  br i1 %cmp8, label %then10, label %else11
then10:
  %ld13 = load ptr, ptr %a3
  store ptr %ld13, ptr %a9
  br label %ifend12
else11:
  %ld14 = load i64, ptr %a2
  %bin15 = add i64 %ld14, 1
  %ld16 = load ptr, ptr %a3
  %ld17 = load ptr, ptr %a1
  %ld18 = load i64, ptr %a2
  %call19 = call i64 @axm_vec_at(ptr %ld17, i64 %ld18)
  %cast20 = trunc i64 %call19 to i32
  %call21 = call ptr @axm_sb_new()
  %cast22 = zext i32 %cast20 to i64
  call void @axm_tf_3(ptr %call21, i64 %cast22)
  %call23 = call ptr @axm_sb_finish(ptr %call21)
  %call24 = call ptr @axm_str_concat(ptr %ld16, ptr %call23)
  store i64 %bin15, ptr %a2
  store ptr %call24, ptr %a3
  br label %loop_header4
ifend12:
  %ld25 = load ptr, ptr %a9
  store ptr %ld25, ptr %a26
  br label %loop_exit27
loop_exit27:
  %ld28 = load ptr, ptr %a26
  ret ptr %ld28
}


define internal i64 @axm_fn_json_parse_number(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a232 = alloca double
  %a223 = alloca i64
  %a222 = alloca ptr
  %a216 = alloca i64
  %a191 = alloca i1
  %a182 = alloca i1
  %a164 = alloca i1
  %a163 = alloca ptr
  %a156 = alloca ptr
  %a118 = alloca i1
  %a109 = alloca i1
  %a88 = alloca i1
  %a86 = alloca i1
  %a65 = alloca i1
  %a53 = alloca i64
  %a37 = alloca i1
  %a36 = alloca i1
  %a10 = alloca i1
  %a9 = alloca i64
  %a6 = alloca ptr
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a3
  %call8 = call i64 @axm_ref_get(ptr %ld7)
  store i64 %call8, ptr %a9
  %ld12 = load ptr, ptr %a3
  %call13 = call i64 @axm_ref_get(ptr %ld12)
  %ld14 = load i64, ptr %a2
  %call15 = call i32 @axm_cmp_i64(i64 %call13, i64 %ld14)
  %cmp16 = icmp eq i32 %call15, 0
  br i1 %cmp16, label %logic_next17, label %logic_short18
logic_end11:
  %ld28 = load i1, ptr %a10
  br i1 %ld28, label %then29, label %else30
logic_next17:
  %ld19 = load ptr, ptr %a1
  %ld20 = load ptr, ptr %a3
  %call21 = call i64 @axm_ref_get(ptr %ld20)
  %call22 = call i64 @axm_vec_at(ptr %ld19, i64 %call21)
  %cast23 = trunc i64 %call22 to i32
  %call24 = call i32 @axm_chr(i64 45)
  %cast25 = zext i32 %cast23 to i64
  %cast26 = zext i32 %call24 to i64
  %cmp27 = icmp eq i64 %cast25, %cast26
  store i1 %cmp27, ptr %a10
  br label %logic_end11
logic_short18:
  store i1 false, ptr %a10
  br label %logic_end11
then29:
  %ld32 = load ptr, ptr %a3
  %ld33 = load ptr, ptr %a3
  %call34 = call i64 @axm_ref_get(ptr %ld33)
  %bin35 = add i64 %call34, 1
  call void @axm_ref_set(ptr %ld32, i64 %bin35)
  br label %ifend31
else30:
  br label %ifend31
ifend31:
  store i1 false, ptr %a36
  store i1 false, ptr %a37
  br label %loop_header38
loop_header38:
  %ld39 = load ptr, ptr %a3
  %call40 = call i64 @axm_ref_get(ptr %ld39)
  %ld41 = load i64, ptr %a2
  %call42 = call i32 @axm_cmp_i64(i64 %call40, i64 %ld41)
  %cmp43 = icmp ne i32 %call42, 0
  br i1 %cmp43, label %then44, label %else45
then44:
  br label %ifend46
else45:
  %ld47 = load ptr, ptr %a1
  %ld48 = load ptr, ptr %a3
  %call49 = call i64 @axm_ref_get(ptr %ld48)
  %call50 = call i64 @axm_vec_at(ptr %ld47, i64 %call49)
  %cast51 = trunc i64 %call50 to i32
  %call52 = call i64 @axm_ord(i32 %cast51)
  store i64 %call52, ptr %a53
  %ld54 = load i64, ptr %a53
  %call55 = call i1 @axm_fn_json_is_digit(i64 %ld54)
  br i1 %call55, label %then56, label %else57
ifend46:
  br label %loop_exit150
then56:
  %ld59 = load ptr, ptr %a3
  %ld60 = load ptr, ptr %a3
  %call61 = call i64 @axm_ref_get(ptr %ld60)
  %bin62 = add i64 %call61, 1
  call void @axm_ref_set(ptr %ld59, i64 %bin62)
  %ld63 = load i1, ptr %a36
  %ld64 = load i1, ptr %a37
  store i1 %ld63, ptr %a36
  store i1 %ld64, ptr %a37
  br label %loop_header38
else57:
  %ld67 = load i64, ptr %a53
  %cmp68 = icmp eq i64 %ld67, 46
  br i1 %cmp68, label %logic_next69, label %logic_short70
ifend58:
  br label %ifend46
logic_end66:
  %ld77 = load i1, ptr %a65
  br i1 %ld77, label %then78, label %else79
logic_next69:
  %ld71 = load i1, ptr %a36
  %bin72 = xor i1 %ld71, true
  br i1 %bin72, label %logic_next73, label %logic_short74
logic_short70:
  store i1 false, ptr %a65
  br label %logic_end66
logic_next73:
  %ld75 = load i1, ptr %a37
  %bin76 = xor i1 %ld75, true
  store i1 %bin76, ptr %a65
  br label %logic_end66
logic_short74:
  store i1 false, ptr %a65
  br label %logic_end66
then78:
  %ld81 = load ptr, ptr %a3
  %ld82 = load ptr, ptr %a3
  %call83 = call i64 @axm_ref_get(ptr %ld82)
  %bin84 = add i64 %call83, 1
  call void @axm_ref_set(ptr %ld81, i64 %bin84)
  %ld85 = load i1, ptr %a37
  store i1 true, ptr %a36
  store i1 %ld85, ptr %a37
  br label %loop_header38
else79:
  %ld90 = load i64, ptr %a53
  %cmp91 = icmp eq i64 %ld90, 101
  br i1 %cmp91, label %logic_short93, label %logic_next92
ifend80:
  br label %ifend58
logic_end87:
  %ld101 = load i1, ptr %a86
  br i1 %ld101, label %then102, label %else103
logic_end89:
  %ld96 = load i1, ptr %a88
  br i1 %ld96, label %logic_next97, label %logic_short98
logic_next92:
  %ld94 = load i64, ptr %a53
  %cmp95 = icmp eq i64 %ld94, 69
  store i1 %cmp95, ptr %a88
  br label %logic_end89
logic_short93:
  store i1 true, ptr %a88
  br label %logic_end89
logic_next97:
  %ld99 = load i1, ptr %a37
  %bin100 = xor i1 %ld99, true
  store i1 %bin100, ptr %a86
  br label %logic_end87
logic_short98:
  store i1 false, ptr %a86
  br label %logic_end87
then102:
  %ld105 = load ptr, ptr %a3
  %ld106 = load ptr, ptr %a3
  %call107 = call i64 @axm_ref_get(ptr %ld106)
  %bin108 = add i64 %call107, 1
  call void @axm_ref_set(ptr %ld105, i64 %bin108)
  %ld111 = load ptr, ptr %a3
  %call112 = call i64 @axm_ref_get(ptr %ld111)
  %ld113 = load i64, ptr %a2
  %call114 = call i32 @axm_cmp_i64(i64 %call112, i64 %ld113)
  %cmp115 = icmp eq i32 %call114, 0
  br i1 %cmp115, label %logic_next116, label %logic_short117
else103:
  br label %ifend104
ifend104:
  br label %ifend80
logic_end110:
  %ld141 = load i1, ptr %a109
  br i1 %ld141, label %then142, label %else143
logic_next116:
  %ld120 = load ptr, ptr %a1
  %ld121 = load ptr, ptr %a3
  %call122 = call i64 @axm_ref_get(ptr %ld121)
  %call123 = call i64 @axm_vec_at(ptr %ld120, i64 %call122)
  %cast124 = trunc i64 %call123 to i32
  %call125 = call i32 @axm_chr(i64 43)
  %cast126 = zext i32 %cast124 to i64
  %cast127 = zext i32 %call125 to i64
  %cmp128 = icmp eq i64 %cast126, %cast127
  br i1 %cmp128, label %logic_short130, label %logic_next129
logic_short117:
  store i1 false, ptr %a109
  br label %logic_end110
logic_end119:
  %ld140 = load i1, ptr %a118
  store i1 %ld140, ptr %a109
  br label %logic_end110
logic_next129:
  %ld131 = load ptr, ptr %a1
  %ld132 = load ptr, ptr %a3
  %call133 = call i64 @axm_ref_get(ptr %ld132)
  %call134 = call i64 @axm_vec_at(ptr %ld131, i64 %call133)
  %cast135 = trunc i64 %call134 to i32
  %call136 = call i32 @axm_chr(i64 45)
  %cast137 = zext i32 %cast135 to i64
  %cast138 = zext i32 %call136 to i64
  %cmp139 = icmp eq i64 %cast137, %cast138
  store i1 %cmp139, ptr %a118
  br label %logic_end119
logic_short130:
  store i1 true, ptr %a118
  br label %logic_end119
then142:
  %ld145 = load ptr, ptr %a3
  %ld146 = load ptr, ptr %a3
  %call147 = call i64 @axm_ref_get(ptr %ld146)
  %bin148 = add i64 %call147, 1
  call void @axm_ref_set(ptr %ld145, i64 %bin148)
  br label %ifend144
else143:
  br label %ifend144
ifend144:
  %ld149 = load i1, ptr %a36
  store i1 %ld149, ptr %a36
  store i1 true, ptr %a37
  br label %loop_header38
loop_exit150:
  %ld151 = load ptr, ptr %a1
  %ld152 = load i64, ptr %a9
  %ld153 = load ptr, ptr %a3
  %call154 = call i64 @axm_ref_get(ptr %ld153)
  %call155 = call ptr @axm_vec_slice(ptr %ld151, i64 %ld152, i64 %call154)
  store ptr %call155, ptr %a156
  %ld157 = load ptr, ptr %a1
  %ld158 = load i64, ptr %a9
  %ld159 = load ptr, ptr %a3
  %call160 = call i64 @axm_ref_get(ptr %ld159)
  %call161 = call ptr @axm_vec_slice(ptr %ld157, i64 %ld158, i64 %call160)
  %call162 = call ptr @axm_fn_json_chars_to_str(ptr %call161)
  store ptr %call162, ptr %a163
  %ld166 = load ptr, ptr %a156
  %call167 = call i64 @axm_vec_len(ptr %ld166)
  %call168 = call i32 @axm_cmp_i64(i64 %call167, i64 0)
  %cmp169 = icmp eq i32 %call168, 2
  br i1 %cmp169, label %logic_next170, label %logic_short171
logic_end165:
  %ld215 = load i1, ptr %a164
  br i1 %ld215, label %then217, label %else218
logic_next170:
  %ld172 = load ptr, ptr %a156
  %ld173 = load ptr, ptr %a156
  %call174 = call i64 @axm_vec_len(ptr %ld173)
  %bin175 = sub i64 %call174, 1
  %call176 = call i64 @axm_vec_at(ptr %ld172, i64 %bin175)
  %cast177 = trunc i64 %call176 to i32
  %call178 = call i64 @axm_ord(i32 %cast177)
  %call179 = call i1 @axm_fn_json_is_digit(i64 %call178)
  br i1 %call179, label %logic_next180, label %logic_short181
logic_short171:
  store i1 false, ptr %a164
  br label %logic_end165
logic_next180:
  %ld184 = load ptr, ptr %a156
  %call185 = call i64 @axm_vec_at(ptr %ld184, i64 0)
  %cast186 = trunc i64 %call185 to i32
  %call187 = call i64 @axm_ord(i32 %cast186)
  %call188 = call i1 @axm_fn_json_is_digit(i64 %call187)
  br i1 %call188, label %logic_short190, label %logic_next189
logic_short181:
  store i1 false, ptr %a164
  br label %logic_end165
logic_end183:
  %ld214 = load i1, ptr %a182
  store i1 %ld214, ptr %a164
  br label %logic_end165
logic_next189:
  %ld193 = load ptr, ptr %a156
  %call194 = call i64 @axm_vec_at(ptr %ld193, i64 0)
  %cast195 = trunc i64 %call194 to i32
  %call196 = call i32 @axm_chr(i64 45)
  %cast197 = zext i32 %cast195 to i64
  %cast198 = zext i32 %call196 to i64
  %cmp199 = icmp eq i64 %cast197, %cast198
  br i1 %cmp199, label %logic_next200, label %logic_short201
logic_short190:
  store i1 true, ptr %a182
  br label %logic_end183
logic_end192:
  %ld213 = load i1, ptr %a191
  store i1 %ld213, ptr %a182
  br label %logic_end183
logic_next200:
  %ld202 = load ptr, ptr %a156
  %call203 = call i64 @axm_vec_len(ptr %ld202)
  %call204 = call i32 @axm_cmp_i64(i64 %call203, i64 1)
  %cmp205 = icmp eq i32 %call204, 2
  br i1 %cmp205, label %logic_next206, label %logic_short207
logic_short201:
  store i1 false, ptr %a191
  br label %logic_end192
logic_next206:
  %ld208 = load ptr, ptr %a156
  %call209 = call i64 @axm_vec_at(ptr %ld208, i64 1)
  %cast210 = trunc i64 %call209 to i32
  %call211 = call i64 @axm_ord(i32 %cast210)
  %call212 = call i1 @axm_fn_json_is_digit(i64 %call211)
  store i1 %call212, ptr %a191
  br label %logic_end192
logic_short207:
  store i1 false, ptr %a191
  br label %logic_end192
then217:
  %ld220 = load ptr, ptr %a163
  %call221 = call ptr @axm_parse_f64_opt(ptr %ld220)
  store ptr %call221, ptr %a222
  %ld225 = load ptr, ptr %a222
  %call226 = call i64 @axm_opt_is_some(ptr %ld225)
  %cmp227 = icmp ne i64 %call226, 0
  br i1 %cmp227, label %match_case228, label %match_next229
else218:
  call void @axm_trap(ptr @axm_str_315)
  unreachable
ifend219:
  %ld244 = load i64, ptr %a216
  ret i64 %ld244
match_end224:
  %ld243 = load i64, ptr %a223
  store i64 %ld243, ptr %a216
  br label %ifend219
match_case228:
  %call230 = call i64 @axm_opt_get(ptr %ld225)
  %cast231 = bitcast i64 %call230 to double
  store double %cast231, ptr %a232
  %ld233 = load ptr, ptr %a4
  %ld234 = load ptr, ptr %a163
  %ld235 = load ptr, ptr %a6
  %ld236 = load i64, ptr %a5
  %call237 = call i64 @axm_fn_json_append(ptr %ld233, ptr @axm_str_314, ptr %ld234, ptr %ld235, i64 %ld236)
  store i64 %call237, ptr %a223
  br label %match_end224
match_next229:
  %ld238 = load ptr, ptr %a222
  %call239 = call i64 @axm_opt_is_some(ptr %ld238)
  %cmp240 = icmp eq i64 %call239, 0
  br i1 %cmp240, label %match_case241, label %match_next242
match_case241:
  call void @axm_trap(ptr @axm_str_315)
  unreachable
match_next242:
  call void @axm_trap(ptr @axm_str_281)
  unreachable
}


define internal i64 @axm_fn_json_parse_array(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a105 = alloca i64
  %a93 = alloca i64
  %a76 = alloca i64
  %a63 = alloca i64
  %a54 = alloca i64
  %a38 = alloca i64
  %a19 = alloca i1
  %a15 = alloca i64
  %a6 = alloca ptr
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a1
  %ld8 = load i64, ptr %a2
  %ld9 = load ptr, ptr %a3
  %call10 = call i32 @axm_chr(i64 91)
  call void @axm_fn_json_expect(ptr %ld7, i64 %ld8, ptr %ld9, i32 %call10)
  %ld11 = load ptr, ptr %a4
  %ld12 = load ptr, ptr %a6
  %ld13 = load i64, ptr %a5
  %call14 = call i64 @axm_fn_json_append(ptr %ld11, ptr @axm_str_316, ptr @axm_str_252, ptr %ld12, i64 %ld13)
  store i64 %call14, ptr %a15
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %ld18 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld16, i64 %ld17, ptr %ld18)
  %ld21 = load ptr, ptr %a3
  %call22 = call i64 @axm_ref_get(ptr %ld21)
  %ld23 = load i64, ptr %a2
  %call24 = call i32 @axm_cmp_i64(i64 %call22, i64 %ld23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %logic_next26, label %logic_short27
logic_end20:
  %ld37 = load i1, ptr %a19
  br i1 %ld37, label %then39, label %else40
logic_next26:
  %ld28 = load ptr, ptr %a1
  %ld29 = load ptr, ptr %a3
  %call30 = call i64 @axm_ref_get(ptr %ld29)
  %call31 = call i64 @axm_vec_at(ptr %ld28, i64 %call30)
  %cast32 = trunc i64 %call31 to i32
  %call33 = call i32 @axm_chr(i64 93)
  %cast34 = zext i32 %cast32 to i64
  %cast35 = zext i32 %call33 to i64
  %cmp36 = icmp eq i64 %cast34, %cast35
  store i1 %cmp36, ptr %a19
  br label %logic_end20
logic_short27:
  store i1 false, ptr %a19
  br label %logic_end20
then39:
  %ld42 = load ptr, ptr %a3
  %ld43 = load ptr, ptr %a3
  %call44 = call i64 @axm_ref_get(ptr %ld43)
  %bin45 = add i64 %call44, 1
  call void @axm_ref_set(ptr %ld42, i64 %bin45)
  %ld46 = load i64, ptr %a15
  store i64 %ld46, ptr %a38
  br label %ifend41
else40:
  br label %loop_header47
ifend41:
  %ld108 = load i64, ptr %a38
  ret i64 %ld108
loop_header47:
  %ld48 = load ptr, ptr %a1
  %ld49 = load i64, ptr %a2
  %ld50 = load ptr, ptr %a3
  %ld51 = load ptr, ptr %a4
  %ld52 = load i64, ptr %a15
  %call53 = call i64 @axm_fn_json_parse_value(ptr %ld48, i64 %ld49, ptr %ld50, ptr %ld51, i64 %ld52, ptr @axm_str_252)
  store i64 %call53, ptr %a54
  %ld55 = load ptr, ptr %a1
  %ld56 = load i64, ptr %a2
  %ld57 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld55, i64 %ld56, ptr %ld57)
  %ld58 = load ptr, ptr %a3
  %call59 = call i64 @axm_ref_get(ptr %ld58)
  %ld60 = load i64, ptr %a2
  %call61 = call i32 @axm_cmp_i64(i64 %call59, i64 %ld60)
  %cmp62 = icmp ne i32 %call61, 0
  br i1 %cmp62, label %then64, label %else65
then64:
  call void @axm_trap(ptr @axm_str_317)
  unreachable
else65:
  %ld67 = load ptr, ptr %a1
  %ld68 = load ptr, ptr %a3
  %call69 = call i64 @axm_ref_get(ptr %ld68)
  %call70 = call i64 @axm_vec_at(ptr %ld67, i64 %call69)
  %cast71 = trunc i64 %call70 to i32
  %call72 = call i32 @axm_chr(i64 44)
  %cast73 = zext i32 %cast71 to i64
  %cast74 = zext i32 %call72 to i64
  %cmp75 = icmp eq i64 %cast73, %cast74
  br i1 %cmp75, label %then77, label %else78
ifend66:
  %ld104 = load i64, ptr %a63
  store i64 %ld104, ptr %a105
  br label %loop_exit106
then77:
  %ld80 = load ptr, ptr %a3
  %ld81 = load ptr, ptr %a3
  %call82 = call i64 @axm_ref_get(ptr %ld81)
  %bin83 = add i64 %call82, 1
  call void @axm_ref_set(ptr %ld80, i64 %bin83)
  br label %loop_header47
else78:
  %ld84 = load ptr, ptr %a1
  %ld85 = load ptr, ptr %a3
  %call86 = call i64 @axm_ref_get(ptr %ld85)
  %call87 = call i64 @axm_vec_at(ptr %ld84, i64 %call86)
  %cast88 = trunc i64 %call87 to i32
  %call89 = call i32 @axm_chr(i64 93)
  %cast90 = zext i32 %cast88 to i64
  %cast91 = zext i32 %call89 to i64
  %cmp92 = icmp eq i64 %cast90, %cast91
  br i1 %cmp92, label %then94, label %else95
ifend79:
  %ld103 = load i64, ptr %a76
  store i64 %ld103, ptr %a63
  br label %ifend66
then94:
  %ld97 = load ptr, ptr %a3
  %ld98 = load ptr, ptr %a3
  %call99 = call i64 @axm_ref_get(ptr %ld98)
  %bin100 = add i64 %call99, 1
  call void @axm_ref_set(ptr %ld97, i64 %bin100)
  %ld101 = load i64, ptr %a15
  store i64 %ld101, ptr %a93
  br label %ifend96
else95:
  call void @axm_trap(ptr @axm_str_318)
  unreachable
ifend96:
  %ld102 = load i64, ptr %a93
  store i64 %ld102, ptr %a76
  br label %ifend79
loop_exit106:
  %ld107 = load i64, ptr %a105
  store i64 %ld107, ptr %a38
  br label %ifend41
}


define internal i64 @axm_fn_json_parse_object(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a115 = alloca i64
  %a103 = alloca i64
  %a86 = alloca i64
  %a73 = alloca i64
  %a64 = alloca i64
  %a52 = alloca ptr
  %a38 = alloca i64
  %a19 = alloca i1
  %a15 = alloca i64
  %a6 = alloca ptr
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a1
  %ld8 = load i64, ptr %a2
  %ld9 = load ptr, ptr %a3
  %call10 = call i32 @axm_chr(i64 123)
  call void @axm_fn_json_expect(ptr %ld7, i64 %ld8, ptr %ld9, i32 %call10)
  %ld11 = load ptr, ptr %a4
  %ld12 = load ptr, ptr %a6
  %ld13 = load i64, ptr %a5
  %call14 = call i64 @axm_fn_json_append(ptr %ld11, ptr @axm_str_319, ptr @axm_str_252, ptr %ld12, i64 %ld13)
  store i64 %call14, ptr %a15
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %ld18 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld16, i64 %ld17, ptr %ld18)
  %ld21 = load ptr, ptr %a3
  %call22 = call i64 @axm_ref_get(ptr %ld21)
  %ld23 = load i64, ptr %a2
  %call24 = call i32 @axm_cmp_i64(i64 %call22, i64 %ld23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %logic_next26, label %logic_short27
logic_end20:
  %ld37 = load i1, ptr %a19
  br i1 %ld37, label %then39, label %else40
logic_next26:
  %ld28 = load ptr, ptr %a1
  %ld29 = load ptr, ptr %a3
  %call30 = call i64 @axm_ref_get(ptr %ld29)
  %call31 = call i64 @axm_vec_at(ptr %ld28, i64 %call30)
  %cast32 = trunc i64 %call31 to i32
  %call33 = call i32 @axm_chr(i64 125)
  %cast34 = zext i32 %cast32 to i64
  %cast35 = zext i32 %call33 to i64
  %cmp36 = icmp eq i64 %cast34, %cast35
  store i1 %cmp36, ptr %a19
  br label %logic_end20
logic_short27:
  store i1 false, ptr %a19
  br label %logic_end20
then39:
  %ld42 = load ptr, ptr %a3
  %ld43 = load ptr, ptr %a3
  %call44 = call i64 @axm_ref_get(ptr %ld43)
  %bin45 = add i64 %call44, 1
  call void @axm_ref_set(ptr %ld42, i64 %bin45)
  %ld46 = load i64, ptr %a15
  store i64 %ld46, ptr %a38
  br label %ifend41
else40:
  br label %loop_header47
ifend41:
  %ld118 = load i64, ptr %a38
  ret i64 %ld118
loop_header47:
  %ld48 = load ptr, ptr %a1
  %ld49 = load i64, ptr %a2
  %ld50 = load ptr, ptr %a3
  %call51 = call ptr @axm_fn_json_parse_string(ptr %ld48, i64 %ld49, ptr %ld50)
  store ptr %call51, ptr %a52
  %ld53 = load ptr, ptr %a1
  %ld54 = load i64, ptr %a2
  %ld55 = load ptr, ptr %a3
  %call56 = call i32 @axm_chr(i64 58)
  call void @axm_fn_json_expect(ptr %ld53, i64 %ld54, ptr %ld55, i32 %call56)
  %ld57 = load ptr, ptr %a1
  %ld58 = load i64, ptr %a2
  %ld59 = load ptr, ptr %a3
  %ld60 = load ptr, ptr %a4
  %ld61 = load i64, ptr %a15
  %ld62 = load ptr, ptr %a52
  %call63 = call i64 @axm_fn_json_parse_value(ptr %ld57, i64 %ld58, ptr %ld59, ptr %ld60, i64 %ld61, ptr %ld62)
  store i64 %call63, ptr %a64
  %ld65 = load ptr, ptr %a1
  %ld66 = load i64, ptr %a2
  %ld67 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld65, i64 %ld66, ptr %ld67)
  %ld68 = load ptr, ptr %a3
  %call69 = call i64 @axm_ref_get(ptr %ld68)
  %ld70 = load i64, ptr %a2
  %call71 = call i32 @axm_cmp_i64(i64 %call69, i64 %ld70)
  %cmp72 = icmp ne i32 %call71, 0
  br i1 %cmp72, label %then74, label %else75
then74:
  call void @axm_trap(ptr @axm_str_320)
  unreachable
else75:
  %ld77 = load ptr, ptr %a1
  %ld78 = load ptr, ptr %a3
  %call79 = call i64 @axm_ref_get(ptr %ld78)
  %call80 = call i64 @axm_vec_at(ptr %ld77, i64 %call79)
  %cast81 = trunc i64 %call80 to i32
  %call82 = call i32 @axm_chr(i64 44)
  %cast83 = zext i32 %cast81 to i64
  %cast84 = zext i32 %call82 to i64
  %cmp85 = icmp eq i64 %cast83, %cast84
  br i1 %cmp85, label %then87, label %else88
ifend76:
  %ld114 = load i64, ptr %a73
  store i64 %ld114, ptr %a115
  br label %loop_exit116
then87:
  %ld90 = load ptr, ptr %a3
  %ld91 = load ptr, ptr %a3
  %call92 = call i64 @axm_ref_get(ptr %ld91)
  %bin93 = add i64 %call92, 1
  call void @axm_ref_set(ptr %ld90, i64 %bin93)
  br label %loop_header47
else88:
  %ld94 = load ptr, ptr %a1
  %ld95 = load ptr, ptr %a3
  %call96 = call i64 @axm_ref_get(ptr %ld95)
  %call97 = call i64 @axm_vec_at(ptr %ld94, i64 %call96)
  %cast98 = trunc i64 %call97 to i32
  %call99 = call i32 @axm_chr(i64 125)
  %cast100 = zext i32 %cast98 to i64
  %cast101 = zext i32 %call99 to i64
  %cmp102 = icmp eq i64 %cast100, %cast101
  br i1 %cmp102, label %then104, label %else105
ifend89:
  %ld113 = load i64, ptr %a86
  store i64 %ld113, ptr %a73
  br label %ifend76
then104:
  %ld107 = load ptr, ptr %a3
  %ld108 = load ptr, ptr %a3
  %call109 = call i64 @axm_ref_get(ptr %ld108)
  %bin110 = add i64 %call109, 1
  call void @axm_ref_set(ptr %ld107, i64 %bin110)
  %ld111 = load i64, ptr %a15
  store i64 %ld111, ptr %a103
  br label %ifend106
else105:
  call void @axm_trap(ptr @axm_str_321)
  unreachable
ifend106:
  %ld112 = load i64, ptr %a103
  store i64 %ld112, ptr %a86
  br label %ifend89
loop_exit116:
  %ld117 = load i64, ptr %a115
  store i64 %ld117, ptr %a38
  br label %ifend41
}


define internal i64 @axm_fn_json_parse_literal(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5, ptr %p6, ptr %p7) {
entry:
  %a71 = alloca i64
  %a35 = alloca i1
  %a20 = alloca i64
  %a15 = alloca i64
  %a14 = alloca i64
  %a11 = alloca ptr
  %a8 = alloca ptr
  %a7 = alloca ptr
  %a6 = alloca ptr
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  store ptr %p5, ptr %a6
  store ptr %p6, ptr %a7
  store ptr %p7, ptr %a8
  %ld9 = load ptr, ptr %a7
  %call10 = call ptr @axm_str_chars(ptr %ld9)
  store ptr %call10, ptr %a11
  %ld12 = load ptr, ptr %a11
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  store i64 %call13, ptr %a14
  store i64 0, ptr %a15
  br label %loop_header16
loop_header16:
  %ld17 = load i64, ptr %a15
  %ld18 = load i64, ptr %a14
  %cmp19 = icmp eq i64 %ld17, %ld18
  br i1 %cmp19, label %then21, label %else22
then21:
  %ld24 = load ptr, ptr %a3
  %ld25 = load ptr, ptr %a3
  %call26 = call i64 @axm_ref_get(ptr %ld25)
  %ld27 = load i64, ptr %a14
  %bin28 = add i64 %call26, %ld27
  call void @axm_ref_set(ptr %ld24, i64 %bin28)
  %ld29 = load ptr, ptr %a4
  %ld30 = load ptr, ptr %a8
  %ld31 = load ptr, ptr %a7
  %ld32 = load ptr, ptr %a6
  %ld33 = load i64, ptr %a5
  %call34 = call i64 @axm_fn_json_append(ptr %ld29, ptr %ld30, ptr %ld31, ptr %ld32, i64 %ld33)
  store i64 %call34, ptr %a20
  br label %ifend23
else22:
  %ld37 = load ptr, ptr %a3
  %call38 = call i64 @axm_ref_get(ptr %ld37)
  %ld39 = load i64, ptr %a15
  %bin40 = add i64 %call38, %ld39
  %ld41 = load i64, ptr %a2
  %call42 = call i32 @axm_cmp_i64(i64 %bin40, i64 %ld41)
  %cmp43 = icmp eq i32 %call42, 0
  br i1 %cmp43, label %logic_next44, label %logic_short45
ifend23:
  %ld70 = load i64, ptr %a20
  store i64 %ld70, ptr %a71
  br label %loop_exit72
logic_end36:
  %ld60 = load i1, ptr %a35
  br i1 %ld60, label %then61, label %else62
logic_next44:
  %ld46 = load ptr, ptr %a1
  %ld47 = load ptr, ptr %a3
  %call48 = call i64 @axm_ref_get(ptr %ld47)
  %ld49 = load i64, ptr %a15
  %bin50 = add i64 %call48, %ld49
  %call51 = call i64 @axm_vec_at(ptr %ld46, i64 %bin50)
  %cast52 = trunc i64 %call51 to i32
  %ld53 = load ptr, ptr %a11
  %ld54 = load i64, ptr %a15
  %call55 = call i64 @axm_vec_at(ptr %ld53, i64 %ld54)
  %cast56 = trunc i64 %call55 to i32
  %cast57 = zext i32 %cast52 to i64
  %cast58 = zext i32 %cast56 to i64
  %cmp59 = icmp eq i64 %cast57, %cast58
  store i1 %cmp59, ptr %a35
  br label %logic_end36
logic_short45:
  store i1 false, ptr %a35
  br label %logic_end36
then61:
  %ld64 = load i64, ptr %a15
  %bin65 = add i64 %ld64, 1
  store i64 %bin65, ptr %a15
  br label %loop_header16
else62:
  %ld66 = load ptr, ptr %a7
  %call67 = call ptr @axm_vec_new(i64 0)
  %cast68 = ptrtoint ptr %ld66 to i64
  call void @axm_vec_push(ptr %call67, i64 %cast68)
  %call69 = call ptr @axm_fmt(ptr @axm_str_322, ptr %call67)
  call void @axm_trap(ptr %call69)
  unreachable
ifend63:
  unreachable
loop_exit72:
  %ld73 = load i64, ptr %a71
  ret i64 %ld73
}


define internal i64 @axm_fn_json_parse_value(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a114 = alloca i64
  %a105 = alloca i1
  %a94 = alloca i64
  %a81 = alloca i64
  %a68 = alloca i64
  %a54 = alloca i64
  %a41 = alloca i64
  %a28 = alloca i64
  %a25 = alloca i64
  %a15 = alloca i64
  %a6 = alloca ptr
  %a5 = alloca i64
  %a4 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  store ptr %p3, ptr %a4
  store i64 %p4, ptr %a5
  store ptr %p5, ptr %a6
  %ld7 = load ptr, ptr %a1
  %ld8 = load i64, ptr %a2
  %ld9 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld7, i64 %ld8, ptr %ld9)
  %ld10 = load ptr, ptr %a3
  %call11 = call i64 @axm_ref_get(ptr %ld10)
  %ld12 = load i64, ptr %a2
  %call13 = call i32 @axm_cmp_i64(i64 %call11, i64 %ld12)
  %cmp14 = icmp ne i32 %call13, 0
  br i1 %cmp14, label %then16, label %else17
then16:
  call void @axm_trap(ptr @axm_str_293)
  unreachable
else17:
  %ld19 = load ptr, ptr %a1
  %ld20 = load ptr, ptr %a3
  %call21 = call i64 @axm_ref_get(ptr %ld20)
  %call22 = call i64 @axm_vec_at(ptr %ld19, i64 %call21)
  %cast23 = trunc i64 %call22 to i32
  %call24 = call i64 @axm_ord(i32 %cast23)
  store i64 %call24, ptr %a25
  %ld26 = load i64, ptr %a25
  %cmp27 = icmp eq i64 %ld26, 123
  br i1 %cmp27, label %then29, label %else30
ifend18:
  %ld132 = load i64, ptr %a15
  ret i64 %ld132
then29:
  %ld32 = load ptr, ptr %a1
  %ld33 = load i64, ptr %a2
  %ld34 = load ptr, ptr %a3
  %ld35 = load ptr, ptr %a4
  %ld36 = load i64, ptr %a5
  %ld37 = load ptr, ptr %a6
  %call38 = call i64 @axm_fn_json_parse_object(ptr %ld32, i64 %ld33, ptr %ld34, ptr %ld35, i64 %ld36, ptr %ld37)
  store i64 %call38, ptr %a28
  br label %ifend31
else30:
  %ld39 = load i64, ptr %a25
  %cmp40 = icmp eq i64 %ld39, 91
  br i1 %cmp40, label %then42, label %else43
ifend31:
  %ld131 = load i64, ptr %a28
  store i64 %ld131, ptr %a15
  br label %ifend18
then42:
  %ld45 = load ptr, ptr %a1
  %ld46 = load i64, ptr %a2
  %ld47 = load ptr, ptr %a3
  %ld48 = load ptr, ptr %a4
  %ld49 = load i64, ptr %a5
  %ld50 = load ptr, ptr %a6
  %call51 = call i64 @axm_fn_json_parse_array(ptr %ld45, i64 %ld46, ptr %ld47, ptr %ld48, i64 %ld49, ptr %ld50)
  store i64 %call51, ptr %a41
  br label %ifend44
else43:
  %ld52 = load i64, ptr %a25
  %cmp53 = icmp eq i64 %ld52, 34
  br i1 %cmp53, label %then55, label %else56
ifend44:
  %ld130 = load i64, ptr %a41
  store i64 %ld130, ptr %a28
  br label %ifend31
then55:
  %ld58 = load ptr, ptr %a4
  %ld59 = load ptr, ptr %a1
  %ld60 = load i64, ptr %a2
  %ld61 = load ptr, ptr %a3
  %call62 = call ptr @axm_fn_json_parse_string(ptr %ld59, i64 %ld60, ptr %ld61)
  %ld63 = load ptr, ptr %a6
  %ld64 = load i64, ptr %a5
  %call65 = call i64 @axm_fn_json_append(ptr %ld58, ptr @axm_str_323, ptr %call62, ptr %ld63, i64 %ld64)
  store i64 %call65, ptr %a54
  br label %ifend57
else56:
  %ld66 = load i64, ptr %a25
  %cmp67 = icmp eq i64 %ld66, 116
  br i1 %cmp67, label %then69, label %else70
ifend57:
  %ld129 = load i64, ptr %a54
  store i64 %ld129, ptr %a41
  br label %ifend44
then69:
  %ld72 = load ptr, ptr %a1
  %ld73 = load i64, ptr %a2
  %ld74 = load ptr, ptr %a3
  %ld75 = load ptr, ptr %a4
  %ld76 = load i64, ptr %a5
  %ld77 = load ptr, ptr %a6
  %call78 = call i64 @axm_fn_json_parse_literal(ptr %ld72, i64 %ld73, ptr %ld74, ptr %ld75, i64 %ld76, ptr %ld77, ptr @axm_str_1, ptr @axm_str_324)
  store i64 %call78, ptr %a68
  br label %ifend71
else70:
  %ld79 = load i64, ptr %a25
  %cmp80 = icmp eq i64 %ld79, 102
  br i1 %cmp80, label %then82, label %else83
ifend71:
  %ld128 = load i64, ptr %a68
  store i64 %ld128, ptr %a54
  br label %ifend57
then82:
  %ld85 = load ptr, ptr %a1
  %ld86 = load i64, ptr %a2
  %ld87 = load ptr, ptr %a3
  %ld88 = load ptr, ptr %a4
  %ld89 = load i64, ptr %a5
  %ld90 = load ptr, ptr %a6
  %call91 = call i64 @axm_fn_json_parse_literal(ptr %ld85, i64 %ld86, ptr %ld87, ptr %ld88, i64 %ld89, ptr %ld90, ptr @axm_str_2, ptr @axm_str_324)
  store i64 %call91, ptr %a81
  br label %ifend84
else83:
  %ld92 = load i64, ptr %a25
  %cmp93 = icmp eq i64 %ld92, 110
  br i1 %cmp93, label %then95, label %else96
ifend84:
  %ld127 = load i64, ptr %a81
  store i64 %ld127, ptr %a68
  br label %ifend71
then95:
  %ld98 = load ptr, ptr %a1
  %ld99 = load i64, ptr %a2
  %ld100 = load ptr, ptr %a3
  %ld101 = load ptr, ptr %a4
  %ld102 = load i64, ptr %a5
  %ld103 = load ptr, ptr %a6
  %call104 = call i64 @axm_fn_json_parse_literal(ptr %ld98, i64 %ld99, ptr %ld100, ptr %ld101, i64 %ld102, ptr %ld103, ptr @axm_str_325, ptr @axm_str_325)
  store i64 %call104, ptr %a94
  br label %ifend97
else96:
  %ld107 = load i64, ptr %a25
  %cmp108 = icmp eq i64 %ld107, 45
  br i1 %cmp108, label %logic_short110, label %logic_next109
ifend97:
  %ld126 = load i64, ptr %a94
  store i64 %ld126, ptr %a81
  br label %ifend84
logic_end106:
  %ld113 = load i1, ptr %a105
  br i1 %ld113, label %then115, label %else116
logic_next109:
  %ld111 = load i64, ptr %a25
  %call112 = call i1 @axm_fn_json_is_digit(i64 %ld111)
  store i1 %call112, ptr %a105
  br label %logic_end106
logic_short110:
  store i1 true, ptr %a105
  br label %logic_end106
then115:
  %ld118 = load ptr, ptr %a1
  %ld119 = load i64, ptr %a2
  %ld120 = load ptr, ptr %a3
  %ld121 = load ptr, ptr %a4
  %ld122 = load i64, ptr %a5
  %ld123 = load ptr, ptr %a6
  %call124 = call i64 @axm_fn_json_parse_number(ptr %ld118, i64 %ld119, ptr %ld120, ptr %ld121, i64 %ld122, ptr %ld123)
  store i64 %call124, ptr %a114
  br label %ifend117
else116:
  call void @axm_trap(ptr @axm_str_326)
  unreachable
ifend117:
  %ld125 = load i64, ptr %a114
  store i64 %ld125, ptr %a94
  br label %ifend97
}


define internal ptr @axm_fn_json_parse(ptr %p0) {
entry:
  %a25 = alloca ptr
  %a17 = alloca i64
  %a11 = alloca ptr
  %a9 = alloca ptr
  %a7 = alloca i64
  %a4 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_str_chars(ptr %ld2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  store i64 %call6, ptr %a7
  %call8 = call ptr @axm_ref_new(i64 0)
  store ptr %call8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %ld12 = load ptr, ptr %a4
  %ld13 = load i64, ptr %a7
  %ld14 = load ptr, ptr %a9
  %ld15 = load ptr, ptr %a11
  %call16 = call i64 @axm_fn_json_parse_value(ptr %ld12, i64 %ld13, ptr %ld14, ptr %ld15, i64 -1, ptr @axm_str_252)
  store i64 %call16, ptr %a17
  %ld18 = load ptr, ptr %a4
  %ld19 = load i64, ptr %a7
  %ld20 = load ptr, ptr %a9
  call void @axm_fn_json_skip_ws(ptr %ld18, i64 %ld19, ptr %ld20)
  %ld21 = load ptr, ptr %a9
  %call22 = call i64 @axm_ref_get(ptr %ld21)
  %ld23 = load i64, ptr %a7
  %cmp24 = icmp eq i64 %call22, %ld23
  br i1 %cmp24, label %then26, label %else27
then26:
  %ld29 = load ptr, ptr %a11
  store ptr %ld29, ptr %a25
  br label %ifend28
else27:
  call void @axm_trap(ptr @axm_str_327)
  unreachable
ifend28:
  %ld30 = load ptr, ptr %a25
  ret ptr %ld30
}


define internal i64 @axm_fn_json_node_count(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  ret i64 %call3
}


define internal ptr @axm_fn_json_kind(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_vec_at(ptr %ld3, i64 %ld4)
  %cast6 = inttoptr i64 %call5 to ptr
  %call7 = call i64 @axm_tuple_get(ptr %cast6, i64 0)
  %cast8 = inttoptr i64 %call7 to ptr
  ret ptr %cast8
}


define internal ptr @axm_fn_json_text(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_vec_at(ptr %ld3, i64 %ld4)
  %cast6 = inttoptr i64 %call5 to ptr
  %call7 = call i64 @axm_tuple_get(ptr %cast6, i64 1)
  %cast8 = inttoptr i64 %call7 to ptr
  ret ptr %cast8
}


define internal ptr @axm_fn_json_key(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_vec_at(ptr %ld3, i64 %ld4)
  %cast6 = inttoptr i64 %call5 to ptr
  %call7 = call i64 @axm_tuple_get(ptr %cast6, i64 2)
  %cast8 = inttoptr i64 %call7 to ptr
  ret ptr %cast8
}


define internal i64 @axm_fn_json_parent(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_vec_at(ptr %ld3, i64 %ld4)
  %cast6 = inttoptr i64 %call5 to ptr
  %call7 = call i64 @axm_tuple_get(ptr %cast6, i64 3)
  ret i64 %call7
}


define internal ptr @axm_fn_json_child_indices(ptr %p0, i64 %p1) {
entry:
  %a18 = alloca i64
  %a10 = alloca i64
  %a8 = alloca ptr
  %a4 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %call3 = call ptr @axm_vec_new(i64 0)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %call7 = call ptr @axm_range(i64 1, i64 %call6, i64 1)
  store ptr %call7, ptr %a8
  %call9 = call i64 @axm_vec_len(ptr %call7)
  store i64 0, ptr %a10
  br label %iter_hdr11
iter_hdr11:
  %ld14 = load i64, ptr %a10
  %cmp15 = icmp slt i64 %ld14, %call9
  br i1 %cmp15, label %iter_body12, label %iter_exit13
iter_body12:
  %ld16 = load ptr, ptr %a8
  %call17 = call i64 @axm_vec_at(ptr %ld16, i64 %ld14)
  store i64 %call17, ptr %a18
  %ld19 = load ptr, ptr %a1
  %ld20 = load i64, ptr %a18
  %call21 = call i64 @axm_fn_json_parent(ptr %ld19, i64 %ld20)
  %ld22 = load i64, ptr %a2
  %cmp23 = icmp eq i64 %call21, %ld22
  br i1 %cmp23, label %then24, label %else25
iter_exit13:
  %ld31 = load ptr, ptr %a4
  ret ptr %ld31
then24:
  %ld27 = load ptr, ptr %a4
  %ld28 = load i64, ptr %a18
  call void @axm_vec_push(ptr %ld27, i64 %ld28)
  br label %ifend26
else25:
  br label %ifend26
ifend26:
  %ld29 = load i64, ptr %a10
  %bin30 = add i64 %ld29, 1
  store i64 %bin30, ptr %a10
  br label %iter_hdr11
}


define internal i64 @axm_fn_json_child_count(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_json_child_indices(ptr %ld3, i64 %ld4)
  %call6 = call i64 @axm_vec_len(ptr %call5)
  ret i64 %call6
}


define internal ptr @axm_fn_json_child_at(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a21 = alloca ptr
  %a8 = alloca i1
  %a7 = alloca ptr
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load i64, ptr %a2
  %call6 = call ptr @axm_fn_json_child_indices(ptr %ld4, i64 %ld5)
  store ptr %call6, ptr %a7
  %ld10 = load i64, ptr %a3
  %call11 = call i32 @axm_cmp_i64(i64 %ld10, i64 0)
  %cmp12 = icmp ne i32 %call11, 0
  br i1 %cmp12, label %logic_next13, label %logic_short14
logic_end9:
  %ld20 = load i1, ptr %a8
  br i1 %ld20, label %then22, label %else23
logic_next13:
  %ld15 = load i64, ptr %a3
  %ld16 = load ptr, ptr %a7
  %call17 = call i64 @axm_vec_len(ptr %ld16)
  %call18 = call i32 @axm_cmp_i64(i64 %ld15, i64 %call17)
  %cmp19 = icmp eq i32 %call18, 0
  store i1 %cmp19, ptr %a8
  br label %logic_end9
logic_short14:
  store i1 false, ptr %a8
  br label %logic_end9
then22:
  %ld25 = load ptr, ptr %a7
  %ld26 = load i64, ptr %a3
  %call27 = call i64 @axm_vec_at(ptr %ld25, i64 %ld26)
  %call28 = call ptr @axm_opt_some(i64 %call27)
  store ptr %call28, ptr %a21
  br label %ifend24
else23:
  %ld29 = load ptr, ptr @axm_g_json_none_int
  store ptr %ld29, ptr %a21
  br label %ifend24
ifend24:
  %ld30 = load ptr, ptr %a21
  ret ptr %ld30
}


define internal ptr @axm_fn_json_get(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a44 = alloca ptr
  %a34 = alloca ptr
  %a23 = alloca i64
  %a15 = alloca ptr
  %a8 = alloca i64
  %a7 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load i64, ptr %a2
  %call6 = call ptr @axm_fn_json_child_indices(ptr %ld4, i64 %ld5)
  store ptr %call6, ptr %a7
  store i64 0, ptr %a8
  br label %loop_header9
loop_header9:
  %ld10 = load i64, ptr %a8
  %ld11 = load ptr, ptr %a7
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %call13 = call i32 @axm_cmp_i64(i64 %ld10, i64 %call12)
  %cmp14 = icmp ne i32 %call13, 0
  br i1 %cmp14, label %then16, label %else17
then16:
  %ld19 = load ptr, ptr @axm_g_json_none_int
  store ptr %ld19, ptr %a15
  br label %ifend18
else17:
  %ld20 = load ptr, ptr %a7
  %ld21 = load i64, ptr %a8
  %call22 = call i64 @axm_vec_at(ptr %ld20, i64 %ld21)
  store i64 %call22, ptr %a23
  %ld24 = load ptr, ptr %a1
  %ld25 = load i64, ptr %a23
  %call26 = call ptr @axm_fn_json_key(ptr %ld24, i64 %ld25)
  %ld27 = load ptr, ptr %a3
  %cast28 = ptrtoint ptr %call26 to i64
  %cast29 = ptrtoint ptr %ld27 to i64
  %cast30 = inttoptr i64 %cast28 to ptr
  %cast31 = inttoptr i64 %cast29 to ptr
  %call32 = call i64 @axm_str_eq(ptr %cast30, ptr %cast31)
  %cmp33 = icmp ne i64 %call32, 0
  br i1 %cmp33, label %then35, label %else36
ifend18:
  %ld43 = load ptr, ptr %a15
  store ptr %ld43, ptr %a44
  br label %loop_exit45
then35:
  %ld38 = load i64, ptr %a23
  %call39 = call ptr @axm_opt_some(i64 %ld38)
  store ptr %call39, ptr %a34
  br label %ifend37
else36:
  %ld40 = load i64, ptr %a8
  %bin41 = add i64 %ld40, 1
  store i64 %bin41, ptr %a8
  br label %loop_header9
ifend37:
  %ld42 = load ptr, ptr %a34
  store ptr %ld42, ptr %a15
  br label %ifend18
loop_exit45:
  %ld46 = load ptr, ptr %a44
  ret ptr %ld46
}


define internal ptr @axm_fn_json_value_str(ptr %p0, i64 %p1) {
entry:
  %a12 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_json_kind(ptr %ld3, i64 %ld4)
  %cast6 = ptrtoint ptr %call5 to i64
  %cast7 = ptrtoint ptr @axm_str_323 to i64
  %cast8 = inttoptr i64 %cast6 to ptr
  %cast9 = inttoptr i64 %cast7 to ptr
  %call10 = call i64 @axm_str_eq(ptr %cast8, ptr %cast9)
  %cmp11 = icmp ne i64 %call10, 0
  br i1 %cmp11, label %then13, label %else14
then13:
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %call18 = call ptr @axm_fn_json_text(ptr %ld16, i64 %ld17)
  %cast19 = ptrtoint ptr %call18 to i64
  %call20 = call ptr @axm_opt_some(i64 %cast19)
  store ptr %call20, ptr %a12
  br label %ifend15
else14:
  %ld21 = load ptr, ptr @axm_g_json_none_str
  store ptr %ld21, ptr %a12
  br label %ifend15
ifend15:
  %ld22 = load ptr, ptr %a12
  ret ptr %ld22
}


define internal ptr @axm_fn_json_value_int(ptr %p0, i64 %p1) {
entry:
  %a12 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_json_kind(ptr %ld3, i64 %ld4)
  %cast6 = ptrtoint ptr %call5 to i64
  %cast7 = ptrtoint ptr @axm_str_314 to i64
  %cast8 = inttoptr i64 %cast6 to ptr
  %cast9 = inttoptr i64 %cast7 to ptr
  %call10 = call i64 @axm_str_eq(ptr %cast8, ptr %cast9)
  %cmp11 = icmp ne i64 %call10, 0
  br i1 %cmp11, label %then13, label %else14
then13:
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %call18 = call ptr @axm_fn_json_text(ptr %ld16, i64 %ld17)
  %call19 = call ptr @axm_parse_int_opt(ptr %call18)
  store ptr %call19, ptr %a12
  br label %ifend15
else14:
  %ld20 = load ptr, ptr @axm_g_json_none_int
  store ptr %ld20, ptr %a12
  br label %ifend15
ifend15:
  %ld21 = load ptr, ptr %a12
  ret ptr %ld21
}


define internal ptr @axm_fn_json_value_f64(ptr %p0, i64 %p1) {
entry:
  %a12 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_json_kind(ptr %ld3, i64 %ld4)
  %cast6 = ptrtoint ptr %call5 to i64
  %cast7 = ptrtoint ptr @axm_str_314 to i64
  %cast8 = inttoptr i64 %cast6 to ptr
  %cast9 = inttoptr i64 %cast7 to ptr
  %call10 = call i64 @axm_str_eq(ptr %cast8, ptr %cast9)
  %cmp11 = icmp ne i64 %call10, 0
  br i1 %cmp11, label %then13, label %else14
then13:
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %call18 = call ptr @axm_fn_json_text(ptr %ld16, i64 %ld17)
  %call19 = call ptr @axm_parse_f64_opt(ptr %call18)
  store ptr %call19, ptr %a12
  br label %ifend15
else14:
  %ld20 = load ptr, ptr @axm_g_json_none_f64
  store ptr %ld20, ptr %a12
  br label %ifend15
ifend15:
  %ld21 = load ptr, ptr %a12
  ret ptr %ld21
}


define internal ptr @axm_fn_json_value_bool(ptr %p0, i64 %p1) {
entry:
  %a12 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call ptr @axm_fn_json_kind(ptr %ld3, i64 %ld4)
  %cast6 = ptrtoint ptr %call5 to i64
  %cast7 = ptrtoint ptr @axm_str_324 to i64
  %cast8 = inttoptr i64 %cast6 to ptr
  %cast9 = inttoptr i64 %cast7 to ptr
  %call10 = call i64 @axm_str_eq(ptr %cast8, ptr %cast9)
  %cmp11 = icmp ne i64 %call10, 0
  br i1 %cmp11, label %then13, label %else14
then13:
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %call18 = call ptr @axm_fn_json_text(ptr %ld16, i64 %ld17)
  %cast19 = ptrtoint ptr %call18 to i64
  %cast20 = ptrtoint ptr @axm_str_1 to i64
  %cast21 = inttoptr i64 %cast19 to ptr
  %cast22 = inttoptr i64 %cast20 to ptr
  %call23 = call i64 @axm_str_eq(ptr %cast21, ptr %cast22)
  %cmp24 = icmp ne i64 %call23, 0
  %cast25 = zext i1 %cmp24 to i64
  %call26 = call ptr @axm_opt_some(i64 %cast25)
  store ptr %call26, ptr %a12
  br label %ifend15
else14:
  %ld27 = load ptr, ptr @axm_g_json_none_bool
  store ptr %ld27, ptr %a12
  br label %ifend15
ifend15:
  %ld28 = load ptr, ptr %a12
  ret ptr %ld28
}


define internal ptr @axm_fn_json_join_children(ptr %p0, i64 %p1, i64 %p2, i1 %p3) {
entry:
  %a176 = alloca ptr
  %a151 = alloca ptr
  %a142 = alloca ptr
  %a138 = alloca i64
  %a127 = alloca ptr
  %a118 = alloca ptr
  %a109 = alloca ptr
  %a101 = alloca i64
  %a93 = alloca i64
  %a91 = alloca ptr
  %a88 = alloca ptr
  %a79 = alloca ptr
  %a74 = alloca ptr
  %a68 = alloca ptr
  %a63 = alloca ptr
  %a56 = alloca ptr
  %a50 = alloca i64
  %a49 = alloca ptr
  %a41 = alloca i64
  %a33 = alloca i64
  %a31 = alloca ptr
  %a27 = alloca ptr
  %a22 = alloca ptr
  %a20 = alloca i1
  %a10 = alloca ptr
  %a8 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i1 %p3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %ld6 = load i64, ptr %a2
  %call7 = call ptr @axm_fn_json_child_indices(ptr %ld5, i64 %ld6)
  store ptr %call7, ptr %a8
  %call9 = call ptr @axm_vec_new(i64 0)
  store ptr %call9, ptr %a10
  %ld11 = load ptr, ptr %a1
  %ld12 = load i64, ptr %a2
  %call13 = call ptr @axm_fn_json_kind(ptr %ld11, i64 %ld12)
  %cast14 = ptrtoint ptr %call13 to i64
  %cast15 = ptrtoint ptr @axm_str_319 to i64
  %cast16 = inttoptr i64 %cast14 to ptr
  %cast17 = inttoptr i64 %cast15 to ptr
  %call18 = call i64 @axm_str_eq(ptr %cast16, ptr %cast17)
  %cmp19 = icmp ne i64 %call18, 0
  store i1 %cmp19, ptr %a20
  %ld21 = load i1, ptr %a4
  br i1 %ld21, label %then23, label %else24
then23:
  %call26 = call ptr @axm_vec_new(i64 0)
  store ptr %call26, ptr %a27
  %ld28 = load i64, ptr %a3
  %bin29 = add i64 %ld28, 1
  %call30 = call ptr @axm_range(i64 0, i64 %bin29, i64 1)
  store ptr %call30, ptr %a31
  %call32 = call i64 @axm_vec_len(ptr %call30)
  store i64 0, ptr %a33
  br label %iter_hdr34
else24:
  store ptr @axm_str_252, ptr %a22
  br label %ifend25
ifend25:
  %ld48 = load ptr, ptr %a22
  store ptr %ld48, ptr %a49
  store i64 0, ptr %a50
  br label %loop_header51
iter_hdr34:
  %ld37 = load i64, ptr %a33
  %cmp38 = icmp slt i64 %ld37, %call32
  br i1 %cmp38, label %iter_body35, label %iter_exit36
iter_body35:
  %ld39 = load ptr, ptr %a31
  %call40 = call i64 @axm_vec_at(ptr %ld39, i64 %ld37)
  store i64 %call40, ptr %a41
  %cast42 = ptrtoint ptr @axm_str_328 to i64
  %ld43 = load ptr, ptr %a27
  call void @axm_vec_push(ptr %ld43, i64 %cast42)
  %ld44 = load i64, ptr %a33
  %bin45 = add i64 %ld44, 1
  store i64 %bin45, ptr %a33
  br label %iter_hdr34
iter_exit36:
  %ld46 = load ptr, ptr %a27
  %call47 = call ptr @axm_str_join(ptr @axm_str_252, ptr %ld46)
  store ptr %call47, ptr %a22
  br label %ifend25
loop_header51:
  %ld52 = load i64, ptr %a50
  %ld53 = load ptr, ptr %a8
  %call54 = call i64 @axm_vec_len(ptr %ld53)
  %cmp55 = icmp eq i64 %ld52, %call54
  br i1 %cmp55, label %then57, label %else58
then57:
  %ld60 = load ptr, ptr %a10
  %call61 = call i64 @axm_vec_len(ptr %ld60)
  %cmp62 = icmp eq i64 %call61, 0
  br i1 %cmp62, label %then64, label %else65
else58:
  %ld135 = load ptr, ptr %a8
  %ld136 = load i64, ptr %a50
  %call137 = call i64 @axm_vec_at(ptr %ld135, i64 %ld136)
  store i64 %call137, ptr %a138
  %ld139 = load ptr, ptr %a10
  %ld140 = load ptr, ptr %a49
  %ld141 = load i1, ptr %a20
  br i1 %ld141, label %then143, label %else144
ifend59:
  %ld175 = load ptr, ptr %a56
  store ptr %ld175, ptr %a176
  br label %loop_exit177
then64:
  %ld67 = load i1, ptr %a20
  br i1 %ld67, label %then69, label %else70
else65:
  %ld73 = load i1, ptr %a4
  br i1 %ld73, label %then75, label %else76
ifend66:
  %ld134 = load ptr, ptr %a63
  store ptr %ld134, ptr %a56
  br label %ifend59
then69:
  store ptr @axm_str_329, ptr %a68
  br label %ifend71
else70:
  store ptr @axm_str_330, ptr %a68
  br label %ifend71
ifend71:
  %ld72 = load ptr, ptr %a68
  store ptr %ld72, ptr %a63
  br label %ifend66
then75:
  %ld78 = load i1, ptr %a20
  br i1 %ld78, label %then80, label %else81
else76:
  %ld117 = load i1, ptr %a20
  br i1 %ld117, label %then119, label %else120
ifend77:
  %ld133 = load ptr, ptr %a74
  store ptr %ld133, ptr %a63
  br label %ifend66
then80:
  store ptr @axm_str_331, ptr %a79
  br label %ifend82
else81:
  store ptr @axm_str_332, ptr %a79
  br label %ifend82
ifend82:
  %ld83 = load ptr, ptr %a79
  %ld84 = load ptr, ptr %a10
  %call85 = call ptr @axm_str_join(ptr @axm_str_333, ptr %ld84)
  %call86 = call ptr @axm_str_concat(ptr %ld83, ptr %call85)
  %call87 = call ptr @axm_vec_new(i64 0)
  store ptr %call87, ptr %a88
  %ld89 = load i64, ptr %a3
  %call90 = call ptr @axm_range(i64 0, i64 %ld89, i64 1)
  store ptr %call90, ptr %a91
  %call92 = call i64 @axm_vec_len(ptr %call90)
  store i64 0, ptr %a93
  br label %iter_hdr94
iter_hdr94:
  %ld97 = load i64, ptr %a93
  %cmp98 = icmp slt i64 %ld97, %call92
  br i1 %cmp98, label %iter_body95, label %iter_exit96
iter_body95:
  %ld99 = load ptr, ptr %a91
  %call100 = call i64 @axm_vec_at(ptr %ld99, i64 %ld97)
  store i64 %call100, ptr %a101
  %cast102 = ptrtoint ptr @axm_str_328 to i64
  %ld103 = load ptr, ptr %a88
  call void @axm_vec_push(ptr %ld103, i64 %cast102)
  %ld104 = load i64, ptr %a93
  %bin105 = add i64 %ld104, 1
  store i64 %bin105, ptr %a93
  br label %iter_hdr94
iter_exit96:
  %ld106 = load ptr, ptr %a88
  %call107 = call ptr @axm_str_join(ptr @axm_str_252, ptr %ld106)
  %ld108 = load i1, ptr %a20
  br i1 %ld108, label %then110, label %else111
then110:
  store ptr @axm_str_334, ptr %a109
  br label %ifend112
else111:
  store ptr @axm_str_335, ptr %a109
  br label %ifend112
ifend112:
  %ld113 = load ptr, ptr %a109
  %call114 = call ptr @axm_str_concat(ptr %call107, ptr %ld113)
  %call115 = call ptr @axm_str_concat(ptr @axm_str_267, ptr %call114)
  %call116 = call ptr @axm_str_concat(ptr %call86, ptr %call115)
  store ptr %call116, ptr %a74
  br label %ifend77
then119:
  store ptr @axm_str_336, ptr %a118
  br label %ifend121
else120:
  store ptr @axm_str_337, ptr %a118
  br label %ifend121
ifend121:
  %ld122 = load ptr, ptr %a118
  %ld123 = load ptr, ptr %a10
  %call124 = call ptr @axm_str_join(ptr @axm_str_338, ptr %ld123)
  %call125 = call ptr @axm_str_concat(ptr %ld122, ptr %call124)
  %ld126 = load i1, ptr %a20
  br i1 %ld126, label %then128, label %else129
then128:
  store ptr @axm_str_334, ptr %a127
  br label %ifend130
else129:
  store ptr @axm_str_335, ptr %a127
  br label %ifend130
ifend130:
  %ld131 = load ptr, ptr %a127
  %call132 = call ptr @axm_str_concat(ptr %call125, ptr %ld131)
  store ptr %call132, ptr %a74
  br label %ifend77
then143:
  %ld146 = load ptr, ptr %a1
  %ld147 = load i64, ptr %a138
  %call148 = call ptr @axm_fn_json_key(ptr %ld146, i64 %ld147)
  %call149 = call ptr @axm_fn_json_quote(ptr %call148)
  %ld150 = load i1, ptr %a4
  br i1 %ld150, label %then152, label %else153
else144:
  %ld164 = load ptr, ptr %a1
  %ld165 = load i64, ptr %a138
  %ld166 = load i64, ptr %a3
  %bin167 = add i64 %ld166, 1
  %ld168 = load i1, ptr %a4
  %call169 = call ptr @axm_fn_json_write_node(ptr %ld164, i64 %ld165, i64 %bin167, i1 %ld168)
  store ptr %call169, ptr %a142
  br label %ifend145
ifend145:
  %ld170 = load ptr, ptr %a142
  %call171 = call ptr @axm_str_concat(ptr %ld140, ptr %ld170)
  %cast172 = ptrtoint ptr %call171 to i64
  call void @axm_vec_push(ptr %ld139, i64 %cast172)
  %ld173 = load i64, ptr %a50
  %bin174 = add i64 %ld173, 1
  store i64 %bin174, ptr %a50
  br label %loop_header51
then152:
  store ptr @axm_str_339, ptr %a151
  br label %ifend154
else153:
  store ptr @axm_str_340, ptr %a151
  br label %ifend154
ifend154:
  %ld155 = load ptr, ptr %a151
  %ld156 = load ptr, ptr %a1
  %ld157 = load i64, ptr %a138
  %ld158 = load i64, ptr %a3
  %bin159 = add i64 %ld158, 1
  %ld160 = load i1, ptr %a4
  %call161 = call ptr @axm_fn_json_write_node(ptr %ld156, i64 %ld157, i64 %bin159, i1 %ld160)
  %call162 = call ptr @axm_str_concat(ptr %ld155, ptr %call161)
  %call163 = call ptr @axm_str_concat(ptr %call149, ptr %call162)
  store ptr %call163, ptr %a142
  br label %ifend145
loop_exit177:
  %ld178 = load ptr, ptr %a176
  ret ptr %ld178
}


define internal ptr @axm_fn_json_write_node(ptr %p0, i64 %p1, i64 %p2, i1 %p3) {
entry:
  %a55 = alloca ptr
  %a43 = alloca ptr
  %a31 = alloca ptr
  %a20 = alloca ptr
  %a12 = alloca ptr
  %a8 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  store i1 %p3, ptr %a4
  %ld5 = load ptr, ptr %a1
  %ld6 = load i64, ptr %a2
  %call7 = call ptr @axm_fn_json_kind(ptr %ld5, i64 %ld6)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a1
  %ld10 = load i64, ptr %a2
  %call11 = call ptr @axm_fn_json_text(ptr %ld9, i64 %ld10)
  store ptr %call11, ptr %a12
  %ld13 = load ptr, ptr %a8
  %cast14 = ptrtoint ptr %ld13 to i64
  %cast15 = ptrtoint ptr @axm_str_325 to i64
  %cast16 = inttoptr i64 %cast14 to ptr
  %cast17 = inttoptr i64 %cast15 to ptr
  %call18 = call i64 @axm_str_eq(ptr %cast16, ptr %cast17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %then21, label %else22
then21:
  store ptr @axm_str_325, ptr %a20
  br label %ifend23
else22:
  %ld24 = load ptr, ptr %a8
  %cast25 = ptrtoint ptr %ld24 to i64
  %cast26 = ptrtoint ptr @axm_str_324 to i64
  %cast27 = inttoptr i64 %cast25 to ptr
  %cast28 = inttoptr i64 %cast26 to ptr
  %call29 = call i64 @axm_str_eq(ptr %cast27, ptr %cast28)
  %cmp30 = icmp ne i64 %call29, 0
  br i1 %cmp30, label %then32, label %else33
ifend23:
  %ld69 = load ptr, ptr %a20
  ret ptr %ld69
then32:
  %ld35 = load ptr, ptr %a12
  store ptr %ld35, ptr %a31
  br label %ifend34
else33:
  %ld36 = load ptr, ptr %a8
  %cast37 = ptrtoint ptr %ld36 to i64
  %cast38 = ptrtoint ptr @axm_str_314 to i64
  %cast39 = inttoptr i64 %cast37 to ptr
  %cast40 = inttoptr i64 %cast38 to ptr
  %call41 = call i64 @axm_str_eq(ptr %cast39, ptr %cast40)
  %cmp42 = icmp ne i64 %call41, 0
  br i1 %cmp42, label %then44, label %else45
ifend34:
  %ld68 = load ptr, ptr %a31
  store ptr %ld68, ptr %a20
  br label %ifend23
then44:
  %ld47 = load ptr, ptr %a12
  store ptr %ld47, ptr %a43
  br label %ifend46
else45:
  %ld48 = load ptr, ptr %a8
  %cast49 = ptrtoint ptr %ld48 to i64
  %cast50 = ptrtoint ptr @axm_str_323 to i64
  %cast51 = inttoptr i64 %cast49 to ptr
  %cast52 = inttoptr i64 %cast50 to ptr
  %call53 = call i64 @axm_str_eq(ptr %cast51, ptr %cast52)
  %cmp54 = icmp ne i64 %call53, 0
  br i1 %cmp54, label %then56, label %else57
ifend46:
  %ld67 = load ptr, ptr %a43
  store ptr %ld67, ptr %a31
  br label %ifend34
then56:
  %ld59 = load ptr, ptr %a12
  %call60 = call ptr @axm_fn_json_quote(ptr %ld59)
  store ptr %call60, ptr %a55
  br label %ifend58
else57:
  %ld61 = load ptr, ptr %a1
  %ld62 = load i64, ptr %a2
  %ld63 = load i64, ptr %a3
  %ld64 = load i1, ptr %a4
  %call65 = call ptr @axm_fn_json_join_children(ptr %ld61, i64 %ld62, i64 %ld63, i1 %ld64)
  store ptr %call65, ptr %a55
  br label %ifend58
ifend58:
  %ld66 = load ptr, ptr %a55
  store ptr %ld66, ptr %a43
  br label %ifend46
}


define internal ptr @axm_fn_json_stringify(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_json_write_node(ptr %ld2, i64 0, i64 0, i1 false)
  ret ptr %call3
}


define internal ptr @axm_fn_json_pretty(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_json_write_node(ptr %ld2, i64 0, i64 0, i1 true)
  ret ptr %call3
}


define internal ptr @axm_fn_json_string(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_json_quote(ptr %ld2)
  ret ptr %call3
}


define internal ptr @axm_fn_json_int(i64 %p0) {
entry:
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call3, i64 %ld2)
  %call4 = call ptr @axm_sb_finish(ptr %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_json_f64(double %p0) {
entry:
  %a1 = alloca double
  store double %p0, ptr %a1
  %ld2 = load double, ptr %a1
  %call3 = call ptr @axm_sb_new()
  %cast4 = bitcast double %ld2 to i64
  call void @axm_tf_4(ptr %call3, i64 %cast4)
  %call5 = call ptr @axm_sb_finish(ptr %call3)
  ret ptr %call5
}


define internal ptr @axm_fn_json_bool(i1 %p0) {
entry:
  %a3 = alloca ptr
  %a1 = alloca i1
  store i1 %p0, ptr %a1
  %ld2 = load i1, ptr %a1
  br i1 %ld2, label %then4, label %else5
then4:
  store ptr @axm_str_1, ptr %a3
  br label %ifend6
else5:
  store ptr @axm_str_2, ptr %a3
  br label %ifend6
ifend6:
  %ld7 = load ptr, ptr %a3
  ret ptr %ld7
}


define internal ptr @axm_fn_json_null() {
entry:
  ret ptr @axm_str_325
}


define internal ptr @axm_fn_json_array(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_str_join(ptr @axm_str_338, ptr %ld2)
  %call4 = call ptr @axm_str_concat(ptr @axm_str_337, ptr %call3)
  %call5 = call ptr @axm_str_concat(ptr %call4, ptr @axm_str_335)
  ret ptr %call5
}


define internal ptr @axm_fn_json_object(ptr %p0, ptr %p1) {
entry:
  %a44 = alloca ptr
  %a20 = alloca ptr
  %a14 = alloca i64
  %a13 = alloca ptr
  %a8 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %ld5 = load ptr, ptr %a2
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %cmp7 = icmp eq i64 %call4, %call6
  br i1 %cmp7, label %then9, label %else10
then9:
  %call12 = call ptr @axm_vec_new(i64 0)
  store ptr %call12, ptr %a13
  store i64 0, ptr %a14
  br label %loop_header15
else10:
  call void @axm_trap(ptr @axm_str_341)
  unreachable
ifend11:
  %ld47 = load ptr, ptr %a8
  ret ptr %ld47
loop_header15:
  %ld16 = load i64, ptr %a14
  %ld17 = load ptr, ptr %a1
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %cmp19 = icmp eq i64 %ld16, %call18
  br i1 %cmp19, label %then21, label %else22
then21:
  %ld24 = load ptr, ptr %a13
  %call25 = call ptr @axm_str_join(ptr @axm_str_338, ptr %ld24)
  %call26 = call ptr @axm_str_concat(ptr @axm_str_336, ptr %call25)
  %call27 = call ptr @axm_str_concat(ptr %call26, ptr @axm_str_334)
  store ptr %call27, ptr %a20
  br label %ifend23
else22:
  %ld28 = load ptr, ptr %a13
  %ld29 = load ptr, ptr %a1
  %ld30 = load i64, ptr %a14
  %call31 = call i64 @axm_vec_at(ptr %ld29, i64 %ld30)
  %cast32 = inttoptr i64 %call31 to ptr
  %call33 = call ptr @axm_fn_json_quote(ptr %cast32)
  %ld34 = load ptr, ptr %a2
  %ld35 = load i64, ptr %a14
  %call36 = call i64 @axm_vec_at(ptr %ld34, i64 %ld35)
  %cast37 = inttoptr i64 %call36 to ptr
  %call38 = call ptr @axm_str_concat(ptr @axm_str_340, ptr %cast37)
  %call39 = call ptr @axm_str_concat(ptr %call33, ptr %call38)
  %cast40 = ptrtoint ptr %call39 to i64
  call void @axm_vec_push(ptr %ld28, i64 %cast40)
  %ld41 = load i64, ptr %a14
  %bin42 = add i64 %ld41, 1
  store i64 %bin42, ptr %a14
  br label %loop_header15
ifend23:
  %ld43 = load ptr, ptr %a20
  store ptr %ld43, ptr %a44
  br label %loop_exit45
loop_exit45:
  %ld46 = load ptr, ptr %a44
  store ptr %ld46, ptr %a8
  br label %ifend11
}


define internal ptr @axm_fn_json_object_from_pairs(ptr %p0) {
entry:
  %a18 = alloca ptr
  %a9 = alloca i64
  %a7 = alloca ptr
  %a5 = alloca ptr
  %a3 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call ptr @axm_vec_new(i64 0)
  store ptr %call2, ptr %a3
  %call4 = call ptr @axm_vec_new(i64 0)
  store ptr %call4, ptr %a5
  %ld6 = load ptr, ptr %a1
  store ptr %ld6, ptr %a7
  %call8 = call i64 @axm_vec_len(ptr %ld6)
  store i64 0, ptr %a9
  br label %iter_hdr10
iter_hdr10:
  %ld13 = load i64, ptr %a9
  %cmp14 = icmp slt i64 %ld13, %call8
  br i1 %cmp14, label %iter_body11, label %iter_exit12
iter_body11:
  %ld15 = load ptr, ptr %a7
  %call16 = call i64 @axm_vec_at(ptr %ld15, i64 %ld13)
  %cast17 = inttoptr i64 %call16 to ptr
  store ptr %cast17, ptr %a18
  %ld19 = load ptr, ptr %a3
  %ld20 = load ptr, ptr %a18
  %call21 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast22 = inttoptr i64 %call21 to ptr
  %cast23 = ptrtoint ptr %cast22 to i64
  call void @axm_vec_push(ptr %ld19, i64 %cast23)
  %ld24 = load ptr, ptr %a5
  %ld25 = load ptr, ptr %a18
  %call26 = call i64 @axm_tuple_get(ptr %ld25, i64 1)
  %cast27 = inttoptr i64 %call26 to ptr
  %cast28 = ptrtoint ptr %cast27 to i64
  call void @axm_vec_push(ptr %ld24, i64 %cast28)
  %ld29 = load i64, ptr %a9
  %bin30 = add i64 %ld29, 1
  store i64 %bin30, ptr %a9
  br label %iter_hdr10
iter_exit12:
  %ld31 = load ptr, ptr %a3
  %ld32 = load ptr, ptr %a5
  %call33 = call ptr @axm_fn_json_object(ptr %ld31, ptr %ld32)
  ret ptr %call33
}


define internal i64 @axm_fn_main() {
entry:
  %a16 = alloca i64
  call void @axm_fn_debug_audit_reset()
  %call1 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_342, ptr @axm_str_343, i64 4, ptr @axm_str_344)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_345, ptr @axm_str_342, ptr @axm_str_343, i64 5, ptr @axm_str_344)
  %call2 = call i1 @axm_fn_test_cuda_runtime_and_kernel()
  call void @axm_fn_debug_audit_check_always(i1 %call2, ptr @axm_str_342, ptr @axm_str_346, ptr @axm_str_343, i64 6, ptr @axm_str_344)
  call void @axm_fn_debug_audit_watch_end()
  %call3 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_347, ptr @axm_str_343, i64 8, ptr @axm_str_344)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_345, ptr @axm_str_347, ptr @axm_str_343, i64 9, ptr @axm_str_344)
  %call4 = call i1 @axm_fn_test_tensor_f64_backend()
  call void @axm_fn_debug_audit_check_always(i1 %call4, ptr @axm_str_347, ptr @axm_str_348, ptr @axm_str_343, i64 10, ptr @axm_str_344)
  call void @axm_fn_debug_audit_watch_end()
  %call5 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_349, ptr @axm_str_343, i64 12, ptr @axm_str_344)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_345, ptr @axm_str_349, ptr @axm_str_343, i64 13, ptr @axm_str_344)
  %call6 = call i1 @axm_fn_test_tensor_f32_backend()
  call void @axm_fn_debug_audit_check_always(i1 %call6, ptr @axm_str_349, ptr @axm_str_350, ptr @axm_str_343, i64 14, ptr @axm_str_344)
  call void @axm_fn_debug_audit_watch_end()
  %call7 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_351, ptr @axm_str_343, i64 16, ptr @axm_str_344)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_345, ptr @axm_str_351, ptr @axm_str_343, i64 17, ptr @axm_str_344)
  %call8 = call i1 @axm_fn_test_tensor_auto_mode()
  call void @axm_fn_debug_audit_check_always(i1 %call8, ptr @axm_str_351, ptr @axm_str_352, ptr @axm_str_343, i64 18, ptr @axm_str_344)
  call void @axm_fn_debug_audit_watch_end()
  %call9 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_353, ptr @axm_str_343, i64 20, ptr @axm_str_344)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_345, ptr @axm_str_353, ptr @axm_str_343, i64 21, ptr @axm_str_344)
  %call10 = call i1 @axm_fn_test_tensor_f16_cpu()
  call void @axm_fn_debug_audit_check_always(i1 %call10, ptr @axm_str_353, ptr @axm_str_354, ptr @axm_str_343, i64 22, ptr @axm_str_344)
  call void @axm_fn_debug_audit_watch_end()
  %call11 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_355, ptr @axm_str_343, i64 24, ptr @axm_str_344)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_345, ptr @axm_str_355, ptr @axm_str_343, i64 25, ptr @axm_str_344)
  %call12 = call i1 @axm_fn_test_tensor_f16_cuda()
  call void @axm_fn_debug_audit_check_always(i1 %call12, ptr @axm_str_355, ptr @axm_str_356, ptr @axm_str_343, i64 26, ptr @axm_str_344)
  call void @axm_fn_debug_audit_watch_end()
  %call13 = call ptr @axm_fn_debug_audit_dump(i1 true)
  call void @axm_print_str(ptr %call13)
  call void @axm_print_str(ptr @axm_str_267)
  call void @axm_fn_debug_audit_save_report(ptr @axm_str_252)
  %call14 = call i64 @axm_fn_debug_audit_failure_count()
  %cmp15 = icmp eq i64 %call14, 0
  br i1 %cmp15, label %then17, label %else18
then17:
  store i64 0, ptr %a16
  br label %ifend19
else18:
  store i64 1, ptr %a16
  br label %ifend19
ifend19:
  %ld20 = load i64, ptr %a16
  ret i64 %ld20
}


declare ptr @axm_vec_fill(i64, i64)

declare void @axm_vec_set(ptr, i64, i64)

declare i64 @axm_str_starts_with(ptr, ptr)

declare i64 @axm_cuda_compile(ptr, ptr)

declare i64 @axm_str_len(ptr)

declare i32 @axm_cmp_i64(i64, i64)

declare i64 @axm_vec_len(ptr)

declare i64 @axm_vec_at(ptr, i64)

declare ptr @axm_vec_new(i64)

declare void @axm_vec_push(ptr, i64)

declare i64 @axm_str_eq(ptr, ptr)

declare i64 @axm_tuple_get(ptr, i64)

declare i64 @axm_ref_get(ptr)

declare ptr @axm_fmt(ptr, ptr)

declare void @axm_trap(ptr)

declare void @axm_ref_set(ptr, i64)

declare ptr @axm_vec_slice(ptr, i64, i64)

declare ptr @axm_range(i64, i64, i64)

declare double @axm_log_f64(double)

declare double @axm_exp_f64(double)

declare double @axm_floor_f64(double)

declare i64 @axm_f64_to_i64(double)

declare i32 @axm_cmp_f64_bits(i64, i64)

declare double @llvm.sqrt.f64(double)

declare double @axm_sin_f64(double)

declare double @axm_cos_f64(double)

declare ptr @axm_tuple_new(i64)

declare void @axm_tuple_set(ptr, i64, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_i64(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_i64(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare i32 @axm_cmp_f32_bits(i64, i64)

declare float @llvm.sqrt.f32(float)

declare ptr @axm_cuda_probe()

declare ptr @axm_cuda_error()

declare ptr @axm_resource_text(ptr, i64)

declare i64 @axm_cuda_launch(i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr)

declare ptr @axm_str_slice(ptr, i64, i64)

declare ptr @axm_str_concat(ptr, ptr)

declare i64 @axm_now_ms()

declare void @axm_eprint_str(ptr)

declare void @axm_map_set(ptr, i64, i64)

define internal i64 @axm_tc_2(ptr %clos, i64 %a, i64 %b) {
entry:
  %cast1 = inttoptr i64 %a to ptr
  %cast2 = inttoptr i64 %b to ptr
  %call3 = call i32 @axm_cmp_str(ptr %cast1, ptr %cast2)
  %cast4 = zext i32 %call3 to i64
  ret i64 %cast4
}


declare i32 @axm_cmp_str(ptr, ptr)

declare ptr @axm_closure_new(i64, ptr)

declare ptr @axm_map_new(ptr)

declare i64 @axm_opt_is_some(ptr)

declare i64 @axm_opt_get(ptr)

declare ptr @axm_map_keys(ptr)

declare i64 @axm_map_at(ptr, i64)

declare ptr @axm_str_join(ptr, ptr)

declare void @axm_write_file(ptr, ptr)

declare i64 @axm_ord(i32)

define internal void @axm_tf_3(ptr %sb, i64 %w) {
entry:
  %cast1 = trunc i64 %w to i32
  call void @axm_sb_add_char(ptr %sb, i32 %cast1)
  ret void
}


declare void @axm_sb_add_char(ptr, i32)

declare i32 @axm_chr(i64)

declare i32 @axm_str_at(ptr, i64)

declare ptr @axm_str_chars(ptr)

declare ptr @axm_parse_f64_opt(ptr)

declare ptr @axm_ref_new(i64)

declare ptr @axm_opt_some(i64)

declare ptr @axm_parse_int_opt(ptr)

define internal void @axm_tf_4(ptr %sb, i64 %w) {
entry:
  %cast1 = bitcast i64 %w to double
  %call2 = call ptr @axm_str_f64(double %cast1)
  call void @axm_sb_add_str(ptr %sb, ptr %call2)
  ret void
}


declare ptr @axm_str_f64(double)

declare void @axm_sb_add_str(ptr, ptr)

declare void @axm_print_str(ptr)

define dso_local i32 @main() {
entry:
  %a37 = alloca ptr
  %a35 = alloca ptr
  %a33 = alloca ptr
  %a31 = alloca ptr
  %a27 = alloca ptr
  %a22 = alloca ptr
  %a11 = alloca ptr
  %a6 = alloca ptr
  %cast1 = ptrtoint ptr @axm_str_16 to i64
  %call2 = call ptr @axm_ref_new(i64 %cast1)
  store ptr %call2, ptr @axm_g_tensor_backend_mode
  %call3 = call ptr @axm_ref_new(i64 0)
  store ptr %call3, ptr @axm_g_cuda_module_handle
  store i64 512, ptr @axm_g_audit_max_value_len
  %call4 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_2)
  %call5 = call ptr @axm_map_new(ptr %call4)
  store ptr %call5, ptr %a6
  %ld7 = load ptr, ptr %a6
  %cast8 = ptrtoint ptr %ld7 to i64
  %call9 = call ptr @axm_ref_new(i64 %cast8)
  store ptr %call9, ptr @axm_g_audit_captures
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %ld12 = load ptr, ptr %a11
  %cast13 = ptrtoint ptr %ld12 to i64
  %call14 = call ptr @axm_ref_new(i64 %cast13)
  store ptr %call14, ptr @axm_g_audit_records
  %call15 = call ptr @axm_ref_new(i64 0)
  store ptr %call15, ptr @axm_g_audit_failure_count
  %cast16 = ptrtoint ptr @axm_str_252 to i64
  %call17 = call ptr @axm_ref_new(i64 %cast16)
  store ptr %call17, ptr @axm_g_audit_last_failure
  %call18 = call ptr @axm_ref_new(i64 256)
  store ptr %call18, ptr @axm_g_audit_max_events
  %cast19 = zext i1 false to i64
  %call20 = call ptr @axm_ref_new(i64 %cast19)
  store ptr %call20, ptr @axm_g_audit_throw_on_failure
  %call21 = call ptr @axm_vec_new(i64 0)
  store ptr %call21, ptr %a22
  %ld23 = load ptr, ptr %a22
  %cast24 = ptrtoint ptr %ld23 to i64
  %call25 = call ptr @axm_ref_new(i64 %cast24)
  store ptr %call25, ptr @axm_g_audit_watch_stack
  %call26 = call ptr @axm_vec_new(i64 0)
  store ptr %call26, ptr %a27
  %ld28 = load ptr, ptr %a27
  %cast29 = ptrtoint ptr %ld28 to i64
  %call30 = call ptr @axm_ref_new(i64 %cast29)
  store ptr %call30, ptr @axm_g_audit_scope_captures
  store ptr @axm_str_357, ptr @axm_g_json_hex_digits
  store ptr null, ptr %a31
  %ld32 = load ptr, ptr %a31
  store ptr %ld32, ptr @axm_g_json_none_int
  store ptr null, ptr %a33
  %ld34 = load ptr, ptr %a33
  store ptr %ld34, ptr @axm_g_json_none_str
  store ptr null, ptr %a35
  %ld36 = load ptr, ptr %a35
  store ptr %ld36, ptr @axm_g_json_none_f64
  store ptr null, ptr %a37
  %ld38 = load ptr, ptr %a37
  store ptr %ld38, ptr @axm_g_json_none_bool
  %call39 = call i64 @axm_fn_main()
  %cast40 = trunc i64 %call39 to i32
  ret i32 %cast40
}

