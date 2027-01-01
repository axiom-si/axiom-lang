; AXIOM annotations: {"ok":true,"count":33,"annotations":[{"name":"shape","targetKind":"function","targetName":"matmul_check","parentName":"","arguments":["a [2 3]","b [3 2]"],"sourceFile":"shape_test.axm","line":1,"column":1,"expression":"[@shape \"a [2 3]\" \"b [3 2]\"]","paramCount":2,"returnType":"F64Tensor"},{"name":"test","targetKind":"function","targetName":"test_shape","parentName":"","arguments":["shape check passes"],"sourceFile":"shape_test.axm","line":4,"column":1,"expression":"[@test \"shape check passes\"]","paramCount":0,"returnType":"Bool"},{"name":"caller_arg","targetKind":"parameter","targetName":"name","parentName":"debug_audit_capture","arguments":["value"],"sourceFile":"audit_capture.axm","line":10,"column":40,"expression":"[@caller_arg \"value\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_capture","arguments":[],"sourceFile":"audit_capture.axm","line":10,"column":73,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_capture","arguments":[],"sourceFile":"audit_capture.axm","line":11,"column":29,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_capture","arguments":[],"sourceFile":"audit_capture.axm","line":11,"column":55,"expression":"[@caller_member]"},{"name":"conditional","targetKind":"function","targetName":"debug_audit_check","parentName":"","arguments":["DEBUG"],"sourceFile":"audit_capture.axm","line":37,"column":1,"expression":"[@conditional \"DEBUG\"]","paramCount":5,"returnType":"Unit"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_check","arguments":["flag"],"sourceFile":"audit_capture.axm","line":38,"column":38,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_check","arguments":[],"sourceFile":"audit_capture.axm","line":38,"column":70,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_check","arguments":[],"sourceFile":"audit_capture.axm","line":39,"column":27,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_check","arguments":[],"sourceFile":"audit_capture.axm","line":39,"column":53,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_check_always","arguments":["flag"],"sourceFile":"audit_capture.axm","line":45,"column":55,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"audit_capture.axm","line":46,"column":34,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"audit_capture.axm","line":46,"column":66,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"audit_capture.axm","line":47,"column":34,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_test","arguments":["flag"],"sourceFile":"audit_capture.axm","line":53,"column":37,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_test","arguments":[],"sourceFile":"audit_capture.axm","line":53,"column":69,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_test","arguments":[],"sourceFile":"audit_capture.axm","line":54,"column":26,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_test","arguments":[],"sourceFile":"audit_capture.axm","line":54,"column":52,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_require","arguments":["flag"],"sourceFile":"audit_capture.axm","line":59,"column":40,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_require","arguments":[],"sourceFile":"audit_capture.axm","line":59,"column":72,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_require","arguments":[],"sourceFile":"audit_capture.axm","line":60,"column":29,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_require","arguments":[],"sourceFile":"audit_capture.axm","line":60,"column":55,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_are_equal","arguments":["actual"],"sourceFile":"audit_capture.axm","line":65,"column":58,"expression":"[@caller_arg \"actual\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"audit_capture.axm","line":66,"column":31,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"audit_capture.axm","line":66,"column":63,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"audit_capture.axm","line":67,"column":31,"expression":"[@caller_member]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"audit_capture.axm","line":75,"column":43,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"audit_capture.axm","line":76,"column":33,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"audit_capture.axm","line":76,"column":59,"expression":"[@caller_member]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_mark","arguments":[],"sourceFile":"audit_capture.axm","line":102,"column":48,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_mark","arguments":[],"sourceFile":"audit_capture.axm","line":103,"column":26,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_mark","arguments":[],"sourceFile":"audit_capture.axm","line":103,"column":52,"expression":"[@caller_member]"}]}
; ModuleID = 'ShapeTest'
source_filename = "shape_test.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
@axm_g_tensor_backend_mode = internal global ptr null
@axm_g_cuda_module_handle = internal global ptr null
@axm_g_json_none_int = internal global ptr null
@axm_g_json_none_str = internal global ptr null
@axm_g_json_none_f64 = internal global ptr null
@axm_g_json_none_bool = internal global ptr null
@axm_g_json_hex_digits = internal global ptr null
@axm_g_audit_max_value_len = internal global i64 zeroinitializer
@axm_g_audit_captures = internal global ptr null
@axm_g_audit_records = internal global ptr null
@axm_g_audit_failure_count = internal global ptr null
@axm_g_audit_last_failure = internal global ptr null
@axm_g_audit_max_events = internal global ptr null
@axm_g_audit_throw_on_failure = internal global ptr null
@axm_g_audit_watch_stack = internal global ptr null
@axm_g_audit_scope_captures = internal global ptr null
@axm_str_3 = internal unnamed_addr constant [2 x i8] c"2\00"
@axm_str_4 = internal unnamed_addr constant [21 x i8] c"matmul_check.shape.a\00"
@axm_str_5 = internal unnamed_addr constant [2 x i8] c" \00"
@axm_str_6 = internal unnamed_addr constant [6 x i8] c"E2013\00"
@axm_str_7 = internal unnamed_addr constant [2 x i8] c"0\00"
@axm_str_8 = internal unnamed_addr constant [2 x i8] c"1\00"
@axm_str_9 = internal unnamed_addr constant [2 x i8] c"3\00"
@axm_str_10 = internal unnamed_addr constant [21 x i8] c"matmul_check.shape.b\00"
@axm_str_11 = internal unnamed_addr constant [2 x i8] c"4\00"
@axm_str_12 = internal unnamed_addr constant [43 x i8] c"(= (tensor_f64_size (matmul_check a b)) 4)\00"
@axm_str_13 = internal unnamed_addr constant [15 x i8] c"shape_test.axm\00"
@axm_str_14 = internal unnamed_addr constant [2 x i8] c"8\00"
@axm_str_15 = internal unnamed_addr constant [11 x i8] c"test_shape\00"
@axm_str_16 = internal unnamed_addr constant [44 x i8] c"tensor_set_backend: CUDA is unavailable: {}\00"
@axm_str_17 = internal unnamed_addr constant [6 x i8] c"E1007\00"
@axm_str_18 = internal unnamed_addr constant [5 x i8] c"cuda\00"
@axm_str_19 = internal unnamed_addr constant [4 x i8] c"cpu\00"
@axm_str_20 = internal unnamed_addr constant [5 x i8] c"auto\00"
@axm_str_21 = internal unnamed_addr constant [64 x i8] c"tensor_set_backend: unknown backend '{}'; use cpu, cuda or auto\00"
@axm_str_22 = internal unnamed_addr constant [6 x i8] c"65536\00"
@axm_str_23 = internal unnamed_addr constant [6 x i8] c"32768\00"
@axm_str_24 = internal unnamed_addr constant [5 x i8] c"1024\00"
@axm_str_25 = internal unnamed_addr constant [3 x i8] c"31\00"
@axm_str_26 = internal unnamed_addr constant [4 x i8] c"-24\00"
@axm_str_27 = internal unnamed_addr constant [3 x i8] c"15\00"
@axm_str_28 = internal unnamed_addr constant [6 x i8] c"31744\00"
@axm_str_29 = internal unnamed_addr constant [60 x i8] c"tensor_f16_new: data length {} does not match shape size {}\00"
@axm_str_30 = internal unnamed_addr constant [39 x i8] c"tensor_f16_eye: n must be non-negative\00"
@axm_str_31 = internal unnamed_addr constant [40 x i8] c"tensor_f16_arange: step is zero in FP16\00"
@axm_str_32 = internal unnamed_addr constant [51 x i8] c"tensor_f16_from_rows: at least one row is required\00"
@axm_str_33 = internal unnamed_addr constant [50 x i8] c"tensor_f16_from_rows: ragged rows are not allowed\00"
@axm_str_34 = internal unnamed_addr constant [49 x i8] c"tensor_f16_matmul: left operand must have rank 2\00"
@axm_str_35 = internal unnamed_addr constant [50 x i8] c"tensor_f16_matmul: right operand must have rank 2\00"
@axm_str_36 = internal unnamed_addr constant [56 x i8] c"tensor_f16_matmul: inner dimensions mismatch ({} vs {})\00"
@axm_str_37 = internal unnamed_addr constant [45 x i8] c"tensor_f16_dot: both operands must be rank 1\00"
@axm_str_38 = internal unnamed_addr constant [43 x i8] c"tensor_f16_dot: length mismatch ({} vs {})\00"
@axm_str_39 = internal unnamed_addr constant [3 x i8] c"-1\00"
@axm_str_40 = internal unnamed_addr constant [38 x i8] c"tensor_f16_reshape: invalid dimension\00"
@axm_str_41 = internal unnamed_addr constant [56 x i8] c"tensor_f16_reshape: at most one -1 dimension is allowed\00"
@axm_str_42 = internal unnamed_addr constant [46 x i8] c"tensor_f16_reshape: cannot infer -1 dimension\00"
@axm_str_43 = internal unnamed_addr constant [69 x i8] c"tensor_f16_reshape: cannot reshape {} elements into shape of size {}\00"
@axm_str_44 = internal unnamed_addr constant [48 x i8] c"tensor_f16_slice: starts length must equal rank\00"
@axm_str_45 = internal unnamed_addr constant [47 x i8] c"tensor_f16_slice: sizes length must equal rank\00"
@axm_str_46 = internal unnamed_addr constant [44 x i8] c"tensor_f16_slice: slice bounds out of range\00"
@axm_str_47 = internal unnamed_addr constant [43 x i8] c"tensor_f16_row: tensor must have rank >= 1\00"
@axm_str_48 = internal unnamed_addr constant [39 x i8] c"tensor_f16_row: row index out of range\00"
@axm_str_49 = internal unnamed_addr constant [35 x i8] c"tensor_f16_at: index rank mismatch\00"
@axm_str_50 = internal unnamed_addr constant [35 x i8] c"tensor_f16_at: index out of bounds\00"
@axm_str_51 = internal unnamed_addr constant [32 x i8] c"tensor_f16: index rank mismatch\00"
@axm_str_52 = internal unnamed_addr constant [32 x i8] c"tensor_f16: index out of bounds\00"
@axm_str_53 = internal unnamed_addr constant [6 x i8] c"E2017\00"
@axm_str_54 = internal unnamed_addr constant [52 x i8] c"tensor_f16_concat: operands must have the same rank\00"
@axm_str_55 = internal unnamed_addr constant [48 x i8] c"tensor_f16_concat: operands must have rank >= 1\00"
@axm_str_56 = internal unnamed_addr constant [52 x i8] c"tensor_f16_concat: axis {} out of range for rank {}\00"
@axm_str_57 = internal unnamed_addr constant [58 x i8] c"tensor_f16_concat: non-concatenated dimensions must match\00"
@axm_str_58 = internal unnamed_addr constant [4 x i8] c"F16\00"
@axm_str_59 = internal unnamed_addr constant [57 x i8] c"tensor_f16_item: tensor must contain exactly one element\00"
@axm_str_60 = internal unnamed_addr constant [2 x i8] c"5\00"
@axm_str_61 = internal unnamed_addr constant [2 x i8] c"6\00"
@axm_str_62 = internal unnamed_addr constant [2 x i8] c"7\00"
@axm_str_63 = internal unnamed_addr constant [2 x i8] c"9\00"
@axm_str_64 = internal unnamed_addr constant [3 x i8] c"10\00"
@axm_str_65 = internal unnamed_addr constant [3 x i8] c"11\00"
@axm_str_66 = internal unnamed_addr constant [37 x i8] c"tensor_f16_reduce_mean: empty tensor\00"
@axm_str_67 = internal unnamed_addr constant [36 x i8] c"tensor_f16_reduce_max: empty tensor\00"
@axm_str_68 = internal unnamed_addr constant [36 x i8] c"tensor_f16_reduce_min: empty tensor\00"
@axm_str_69 = internal unnamed_addr constant [46 x i8] c"tensor_f16: axis reduction requires rank >= 1\00"
@axm_str_70 = internal unnamed_addr constant [45 x i8] c"tensor_f16: axis {} out of range for rank {}\00"
@axm_str_71 = internal unnamed_addr constant [50 x i8] c"tensor_f16_mean_axis: cannot reduce an empty axis\00"
@axm_str_72 = internal unnamed_addr constant [54 x i8] c"tensor_f16: cannot reduce axis of size 0 with max/min\00"
@axm_str_73 = internal unnamed_addr constant [47 x i8] c"tensor_f16_softmax: tensor must have rank >= 1\00"
@axm_str_74 = internal unnamed_addr constant [33 x i8] c"tensor_f16_softmax: empty tensor\00"
@axm_str_75 = internal unnamed_addr constant [52 x i8] c"tensor_f16_softmax: last dimension must be non-zero\00"
@axm_str_76 = internal unnamed_addr constant [60 x i8] c"tensor_f32_new: data length {} does not match shape size {}\00"
@axm_str_77 = internal unnamed_addr constant [39 x i8] c"tensor_f32_eye: n must be non-negative\00"
@axm_str_78 = internal unnamed_addr constant [41 x i8] c"tensor_f32_arange: step must be non-zero\00"
@axm_str_79 = internal unnamed_addr constant [51 x i8] c"tensor_f32_from_rows: at least one row is required\00"
@axm_str_80 = internal unnamed_addr constant [50 x i8] c"tensor_f32_from_rows: ragged rows are not allowed\00"
@axm_str_81 = internal unnamed_addr constant [49 x i8] c"tensor_f32_matmul: left operand must have rank 2\00"
@axm_str_82 = internal unnamed_addr constant [50 x i8] c"tensor_f32_matmul: right operand must have rank 2\00"
@axm_str_83 = internal unnamed_addr constant [56 x i8] c"tensor_f32_matmul: inner dimensions mismatch ({} vs {})\00"
@axm_str_84 = internal unnamed_addr constant [47 x i8] c"tensor_f32_dot: both operands must have rank 1\00"
@axm_str_85 = internal unnamed_addr constant [43 x i8] c"tensor_f32_dot: length mismatch ({} vs {})\00"
@axm_str_86 = internal unnamed_addr constant [38 x i8] c"tensor_f32_reshape: invalid dimension\00"
@axm_str_87 = internal unnamed_addr constant [56 x i8] c"tensor_f32_reshape: at most one -1 dimension is allowed\00"
@axm_str_88 = internal unnamed_addr constant [46 x i8] c"tensor_f32_reshape: cannot infer -1 dimension\00"
@axm_str_89 = internal unnamed_addr constant [69 x i8] c"tensor_f32_reshape: cannot reshape {} elements into shape of size {}\00"
@axm_str_90 = internal unnamed_addr constant [48 x i8] c"tensor_f32_slice: starts length must equal rank\00"
@axm_str_91 = internal unnamed_addr constant [47 x i8] c"tensor_f32_slice: sizes length must equal rank\00"
@axm_str_92 = internal unnamed_addr constant [44 x i8] c"tensor_f32_slice: slice bounds out of range\00"
@axm_str_93 = internal unnamed_addr constant [43 x i8] c"tensor_f32_row: tensor must have rank >= 1\00"
@axm_str_94 = internal unnamed_addr constant [39 x i8] c"tensor_f32_row: row index out of range\00"
@axm_str_95 = internal unnamed_addr constant [35 x i8] c"tensor_f32_at: index rank mismatch\00"
@axm_str_96 = internal unnamed_addr constant [35 x i8] c"tensor_f32_at: index out of bounds\00"
@axm_str_97 = internal unnamed_addr constant [32 x i8] c"tensor_f32: index rank mismatch\00"
@axm_str_98 = internal unnamed_addr constant [32 x i8] c"tensor_f32: index out of bounds\00"
@axm_str_99 = internal unnamed_addr constant [52 x i8] c"tensor_f32_concat: operands must have the same rank\00"
@axm_str_100 = internal unnamed_addr constant [48 x i8] c"tensor_f32_concat: operands must have rank >= 1\00"
@axm_str_101 = internal unnamed_addr constant [52 x i8] c"tensor_f32_concat: axis {} out of range for rank {}\00"
@axm_str_102 = internal unnamed_addr constant [58 x i8] c"tensor_f32_concat: non-concatenated dimensions must match\00"
@axm_str_103 = internal unnamed_addr constant [4 x i8] c"F32\00"
@axm_str_104 = internal unnamed_addr constant [57 x i8] c"tensor_f32_item: tensor must contain exactly one element\00"
@axm_str_105 = internal unnamed_addr constant [37 x i8] c"tensor_f32_reduce_mean: empty tensor\00"
@axm_str_106 = internal unnamed_addr constant [36 x i8] c"tensor_f32_reduce_max: empty tensor\00"
@axm_str_107 = internal unnamed_addr constant [36 x i8] c"tensor_f32_reduce_min: empty tensor\00"
@axm_str_108 = internal unnamed_addr constant [46 x i8] c"tensor_f32: axis reduction requires rank >= 1\00"
@axm_str_109 = internal unnamed_addr constant [45 x i8] c"tensor_f32: axis {} out of range for rank {}\00"
@axm_str_110 = internal unnamed_addr constant [50 x i8] c"tensor_f32_mean_axis: cannot reduce an empty axis\00"
@axm_str_111 = internal unnamed_addr constant [54 x i8] c"tensor_f32: cannot reduce axis of size 0 with max/min\00"
@axm_str_112 = internal unnamed_addr constant [47 x i8] c"tensor_f32_softmax: tensor must have rank >= 1\00"
@axm_str_113 = internal unnamed_addr constant [33 x i8] c"tensor_f32_softmax: empty tensor\00"
@axm_str_114 = internal unnamed_addr constant [52 x i8] c"tensor_f32_softmax: last dimension must be non-zero\00"
@axm_str_115 = internal unnamed_addr constant [60 x i8] c"tensor_f64_new: data length {} does not match shape size {}\00"
@axm_str_116 = internal unnamed_addr constant [39 x i8] c"tensor_f64_eye: n must be non-negative\00"
@axm_str_117 = internal unnamed_addr constant [41 x i8] c"tensor_f64_arange: step must be non-zero\00"
@axm_str_118 = internal unnamed_addr constant [51 x i8] c"tensor_f64_from_rows: at least one row is required\00"
@axm_str_119 = internal unnamed_addr constant [50 x i8] c"tensor_f64_from_rows: ragged rows are not allowed\00"
@axm_str_120 = internal unnamed_addr constant [49 x i8] c"tensor_f64_matmul: left operand must have rank 2\00"
@axm_str_121 = internal unnamed_addr constant [50 x i8] c"tensor_f64_matmul: right operand must have rank 2\00"
@axm_str_122 = internal unnamed_addr constant [56 x i8] c"tensor_f64_matmul: inner dimensions mismatch ({} vs {})\00"
@axm_str_123 = internal unnamed_addr constant [47 x i8] c"tensor_f64_dot: both operands must have rank 1\00"
@axm_str_124 = internal unnamed_addr constant [43 x i8] c"tensor_f64_dot: length mismatch ({} vs {})\00"
@axm_str_125 = internal unnamed_addr constant [38 x i8] c"tensor_f64_reshape: invalid dimension\00"
@axm_str_126 = internal unnamed_addr constant [56 x i8] c"tensor_f64_reshape: at most one -1 dimension is allowed\00"
@axm_str_127 = internal unnamed_addr constant [46 x i8] c"tensor_f64_reshape: cannot infer -1 dimension\00"
@axm_str_128 = internal unnamed_addr constant [69 x i8] c"tensor_f64_reshape: cannot reshape {} elements into shape of size {}\00"
@axm_str_129 = internal unnamed_addr constant [48 x i8] c"tensor_f64_slice: starts length must equal rank\00"
@axm_str_130 = internal unnamed_addr constant [47 x i8] c"tensor_f64_slice: sizes length must equal rank\00"
@axm_str_131 = internal unnamed_addr constant [44 x i8] c"tensor_f64_slice: slice bounds out of range\00"
@axm_str_132 = internal unnamed_addr constant [43 x i8] c"tensor_f64_row: tensor must have rank >= 1\00"
@axm_str_133 = internal unnamed_addr constant [39 x i8] c"tensor_f64_row: row index out of range\00"
@axm_str_134 = internal unnamed_addr constant [35 x i8] c"tensor_f64_at: index rank mismatch\00"
@axm_str_135 = internal unnamed_addr constant [35 x i8] c"tensor_f64_at: index out of bounds\00"
@axm_str_136 = internal unnamed_addr constant [32 x i8] c"tensor_f64: index rank mismatch\00"
@axm_str_137 = internal unnamed_addr constant [32 x i8] c"tensor_f64: index out of bounds\00"
@axm_str_138 = internal unnamed_addr constant [52 x i8] c"tensor_f64_concat: operands must have the same rank\00"
@axm_str_139 = internal unnamed_addr constant [48 x i8] c"tensor_f64_concat: operands must have rank >= 1\00"
@axm_str_140 = internal unnamed_addr constant [52 x i8] c"tensor_f64_concat: axis {} out of range for rank {}\00"
@axm_str_141 = internal unnamed_addr constant [58 x i8] c"tensor_f64_concat: non-concatenated dimensions must match\00"
@axm_str_142 = internal unnamed_addr constant [4 x i8] c"F64\00"
@axm_str_143 = internal unnamed_addr constant [57 x i8] c"tensor_f64_item: tensor must contain exactly one element\00"
@axm_str_144 = internal unnamed_addr constant [37 x i8] c"tensor_f64_reduce_mean: empty tensor\00"
@axm_str_145 = internal unnamed_addr constant [36 x i8] c"tensor_f64_reduce_max: empty tensor\00"
@axm_str_146 = internal unnamed_addr constant [36 x i8] c"tensor_f64_reduce_min: empty tensor\00"
@axm_str_147 = internal unnamed_addr constant [46 x i8] c"tensor_f64: axis reduction requires rank >= 1\00"
@axm_str_148 = internal unnamed_addr constant [45 x i8] c"tensor_f64: axis {} out of range for rank {}\00"
@axm_str_149 = internal unnamed_addr constant [50 x i8] c"tensor_f64_mean_axis: cannot reduce an empty axis\00"
@axm_str_150 = internal unnamed_addr constant [54 x i8] c"tensor_f64: cannot reduce axis of size 0 with max/min\00"
@axm_str_151 = internal unnamed_addr constant [47 x i8] c"tensor_f64_softmax: tensor must have rank >= 1\00"
@axm_str_152 = internal unnamed_addr constant [33 x i8] c"tensor_f64_softmax: empty tensor\00"
@axm_str_153 = internal unnamed_addr constant [52 x i8] c"tensor_f64_softmax: last dimension must be non-zero\00"
@axm_str_154 = internal unnamed_addr constant [46 x i8] c"tensor: shape dimensions must be non-negative\00"
@axm_str_155 = internal unnamed_addr constant [44 x i8] c"tensor: shapes are not broadcast-compatible\00"
@axm_str_156 = internal unnamed_addr constant [4 x i8] c"255\00"
@axm_str_157 = internal unnamed_addr constant [4 x i8] c"256\00"
@axm_str_158 = internal unnamed_addr constant [49 x i8] c"cuda: invalid shape or negative broadcast stride\00"
@axm_str_159 = internal unnamed_addr constant [56 x i8] c"cuda: broadcast strides address outside an input vector\00"
@axm_str_160 = internal unnamed_addr constant [4 x i8] c"ok:\00"
@axm_str_161 = internal unnamed_addr constant [9 x i8] c"cuda: {}\00"
@axm_str_162 = internal unnamed_addr constant [20 x i8] c"axiom_tensor_ops.cu\00"
@axm_res_1 = internal unnamed_addr constant [20334 x i8] c"/* AXIOM Tensor CUDA kernels. Self-contained NVRTC source: no host headers.\0A   Kernel argument order follows the CUDA bridge: input pointers, output\0A   pointers, int64 scalars, then double scalars. */\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_exp(T x);\0Atemplate <> __device__ __forceinline__ double ax_exp<double>(double x) { return exp(x); }\0Atemplate <> __device__ __forceinline__ float ax_exp<float>(float x) { return expf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_log(T x);\0Atemplate <> __device__ __forceinline__ double ax_log<double>(double x) { return log(x); }\0Atemplate <> __device__ __forceinline__ float ax_log<float>(float x) { return logf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_sqrt(T x);\0Atemplate <> __device__ __forceinline__ double ax_sqrt<double>(double x) { return sqrt(x); }\0Atemplate <> __device__ __forceinline__ float ax_sqrt<float>(float x) { return sqrtf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_sin(T x);\0Atemplate <> __device__ __forceinline__ double ax_sin<double>(double x) { return sin(x); }\0Atemplate <> __device__ __forceinline__ float ax_sin<float>(float x) { return sinf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_cos(T x);\0Atemplate <> __device__ __forceinline__ double ax_cos<double>(double x) { return cos(x); }\0Atemplate <> __device__ __forceinline__ float ax_cos<float>(float x) { return cosf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_abs(T x);\0Atemplate <> __device__ __forceinline__ double ax_abs<double>(double x) { return fabs(x); }\0Atemplate <> __device__ __forceinline__ float ax_abs<float>(float x) { return fabsf(x); }\0Atemplate <typename T> __device__ __forceinline__ T ax_floor(T x);\0Atemplate <> __device__ __forceinline__ double ax_floor<double>(double x) { return floor(x); }\0Atemplate <> __device__ __forceinline__ float ax_floor<float>(float x) { return floorf(x); }\0Atemplate <typename T> __device__ __forceinline__ bool ax_isnan(T x) { return x != x; }\0Atemplate <typename T> __device__ __forceinline__ bool ax_isinf(T x) { return !ax_isnan(x) && (x > 0 ? x - x != 0 : x - x != 0); }\0Atemplate <typename T> __device__ __forceinline__ T ax_nan();\0Atemplate <> __device__ __forceinline__ double ax_nan<double>() { return __longlong_as_double(0x7ff8000000000000ULL); }\0Atemplate <> __device__ __forceinline__ float ax_nan<float>() { return __int_as_float(0x7fc00000); }\0Atemplate <typename T> __device__ __forceinline__ T ax_inf();\0Atemplate <> __device__ __forceinline__ double ax_inf<double>() { return __longlong_as_double(0x7ff0000000000000ULL); }\0Atemplate <> __device__ __forceinline__ float ax_inf<float>() { return __int_as_float(0x7f800000); }\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_pow_real(T x, T y) {\0A    /* Same branch structure as tensor_pow_real in the AXIOM CPU implementation. */\0A    if (x > (T)0) return ax_exp(y * ax_log(x));\0A    if (x == (T)0) {\0A        if (y > (T)0) return (T)0;\0A        if (y == (T)0) return (T)1;\0A        return ax_inf<T>();\0A    }\0A    if (y == ax_floor(y) && ax_abs(y) < (T)1.0e9) {\0A        T magnitude = ax_exp(y * ax_log(-x));\0A        long long n = (long long)y;\0A        return (n % 2 == 0) ? magnitude : -magnitude;\0A    }\0A    return ax_nan<T>();\0A}\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_binary(T x, T y, long long op) {\0A    if (op == 0) return x + y;\0A    if (op == 1) return x - y;\0A    if (op == 2) return x * y;\0A    if (op == 3) return x / y;\0A    if (op == 4) return x > y ? x : y;\0A    if (op == 5) return x < y ? x : y;\0A    if (op == 6) return ax_pow_real(x, y);\0A    return x + y;\0A}\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_unary(T x, long long op) {\0A    if (op == 0) return -x;\0A    if (op == 1) return ax_abs(x);\0A    if (op == 2) return ax_sqrt(x);\0A    if (op == 3) return ax_exp(x);\0A    if (op == 4) return ax_log(x);\0A    if (op == 5) return ax_sin(x);\0A    if (op == 6) return ax_cos(x);\0A    if (op == 7) return x * x;\0A    if (op == 8) return (T)1 / x;\0A    if (op == 9) return x > (T)0 ? x : (T)0;\0A    if (op == 10) return (T)1 / ((T)1 + ax_exp(-x));\0A    if (op == 11) {\0A        T t = ax_exp((T)-2 * ax_abs(x));\0A        T r = ((T)1 - t) / ((T)1 + t);\0A        return x < (T)0 ? -r : r;\0A    }\0A    return x;\0A}\0A\0Atemplate <typename T>\0A__device__ void ax_unary_body(const T* a, T* out, long long n, long long op) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i < n) out[i] = ax_unary(a[i], op);\0A}\0A\0Aextern \22C\22 __global__ void axm_unary_f64(const double* a, double* out, long long n, long long op) { ax_unary_body<double>(a, out, n, op); }\0Aextern \22C\22 __global__ void axm_unary_f32(const float* a, float* out, long long n, long long op) { ax_unary_body<float>(a, out, n, op); }\0A\0Atemplate <typename T>\0A__device__ void ax_binary_body(const T* a, const T* b, T* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i >= n) return;\0A    long long shape[8] = {sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7};\0A    long long ast[8] = {as0, as1, as2, as3, as4, as5, as6, as7};\0A    long long bst[8] = {bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7};\0A    long long rem = i, ao = 0, bo = 0;\0A    for (long long d = rank - 1; d >= 0; --d) {\0A        long long coord = rem % shape[d];\0A        rem /= shape[d];\0A        ao += coord * ast[d];\0A        bo += coord * bst[d];\0A    }\0A    out[i] = ax_binary(a[ao], b[bo], op);\0A}\0A\0Aextern \22C\22 __global__ void axm_binary_f64(const double* a, const double* b, double* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    ax_binary_body<double>(a, b, out, n, rank, op, sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7,\0A        as0, as1, as2, as3, as4, as5, as6, as7, bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7);\0A}\0A\0Aextern \22C\22 __global__ void axm_binary_f32(const float* a, const float* b, float* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    ax_binary_body<float>(a, b, out, n, rank, op, sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7,\0A        as0, as1, as2, as3, as4, as5, as6, as7, bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7);\0A}\0A\0Atemplate <typename T>\0A__device__ void ax_matmul_body(const T* a, const T* b, T* out, long long m, long long n, long long k) {\0A    long long idx = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (idx >= m * n) return;\0A    long long row = idx / n, col = idx % n;\0A    T acc = (T)0;\0A    for (long long p = 0; p < k; ++p) acc += a[row * k + p] * b[p * n + col];\0A    out[idx] = acc;\0A}\0Aextern \22C\22 __global__ void axm_matmul_f64(const double* a, const double* b, double* out, long long m, long long n, long long k) { ax_matmul_body<double>(a, b, out, m, n, k); }\0Aextern \22C\22 __global__ void axm_matmul_f32(const float* a, const float* b, float* out, long long m, long long n, long long k) { ax_matmul_body<float>(a, b, out, m, n, k); }\0A\0Atemplate <typename T>\0A__device__ void ax_dot_body(const T* a, const T* b, T* out, long long n) {\0A    if (threadIdx.x != 0 || blockIdx.x != 0) return;\0A    T acc = (T)0;\0A    for (long long i = 0; i < n; ++i) acc += a[i] * b[i];\0A    out[0] = acc;\0A}\0Aextern \22C\22 __global__ void axm_dot_f64(const double* a, const double* b, double* out, long long n) { ax_dot_body<double>(a, b, out, n); }\0Aextern \22C\22 __global__ void axm_dot_f32(const float* a, const float* b, float* out, long long n) { ax_dot_body<float>(a, b, out, n); }\0A\0Atemplate <typename T>\0A__device__ void ax_reduce_body(const T* a, T* out, long long n, long long op) {\0A    /* One deterministic accumulation order per process/device. */\0A    if (blockIdx.x != 0 || threadIdx.x != 0) return;\0A    if (op == 0 || op == 2) {\0A        T acc = (T)0;\0A        for (long long i = 0; i < n; ++i) acc += a[i];\0A        out[0] = op == 2 ? acc / (T)n : acc;\0A    } else if (op == 1) {\0A        T acc = (T)1;\0A        for (long long i = 0; i < n; ++i) acc *= a[i];\0A        out[0] = acc;\0A    } else if (op == 3) {\0A        T best = a[0];\0A        for (long long i = 1; i < n; ++i) { T v = a[i]; if (v > best) best = v; }\0A        out[0] = best;\0A    } else {\0A        T best = a[0];\0A        for (long long i = 1; i < n; ++i) { T v = a[i]; if (v < best) best = v; }\0A        out[0] = best;\0A    }\0A}\0Aextern \22C\22 __global__ void axm_reduce_f64(const double* a, double* out, long long n, long long op) { ax_reduce_body<double>(a, out, n, op); }\0Aextern \22C\22 __global__ void axm_reduce_f32(const float* a, float* out, long long n, long long op) { ax_reduce_body<float>(a, out, n, op); }\0A\0Atemplate <typename T>\0A__device__ void ax_axis_body(const T* a, T* out, long long nout, long long outer, long long inner, long long ksize, long long op) {\0A    long long o = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (o >= nout) return;\0A    long long oi = o / inner, ii = o % inner;\0A    long long base = (oi * ksize) * inner + ii;\0A    if (op == 0 || op == 1) {\0A        T acc = (T)0;\0A        for (long long k = 0; k < ksize; ++k) acc += a[base + k * inner];\0A        out[o] = op == 1 ? acc / (T)ksize : acc;\0A    } else if (op == 2) {\0A        T best = a[base];\0A        for (long long k = 1; k < ksize; ++k) { T v = a[base + k * inner]; if (v > best) best = v; }\0A        out[o] = best;\0A    } else {\0A        T best = a[base];\0A        for (long long k = 1; k < ksize; ++k) { T v = a[base + k * inner]; if (v < best) best = v; }\0A        out[o] = best;\0A    }\0A}\0Aextern \22C\22 __global__ void axm_axis_f64(const double* a, double* out, long long nout, long long outer, long long inner, long long ksize, long long op) { ax_axis_body<double>(a, out, nout, outer, inner, ksize, op); }\0Aextern \22C\22 __global__ void axm_axis_f32(const float* a, float* out, long long nout, long long outer, long long inner, long long ksize, long long op) { ax_axis_body<float>(a, out, nout, outer, inner, ksize, op); }\0A\0Atemplate <typename T>\0A__device__ void ax_softmax_body(const T* a, T* out, long long rows, long long dim) {\0A    long long r = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (r >= rows) return;\0A    long long base = r * dim;\0A    T best = a[base];\0A    for (long long k = 1; k < dim; ++k) { T v = a[base + k]; if (v > best) best = v; }\0A    T sum = (T)0;\0A    for (long long k = 0; k < dim; ++k) {\0A        T e = ax_exp(a[base + k] - best);\0A        out[base + k] = e;\0A        sum += e;\0A    }\0A    for (long long k = 0; k < dim; ++k) out[base + k] = out[base + k] / sum;\0A}\0Aextern \22C\22 __global__ void axm_softmax_f64(const double* a, double* out, long long rows, long long dim) { ax_softmax_body<double>(a, out, rows, dim); }\0Aextern \22C\22 __global__ void axm_softmax_f32(const float* a, float* out, long long rows, long long dim) { ax_softmax_body<float>(a, out, rows, dim); }\0A\0A/* ------------------------------------------------------------------ */\0A/* IEEE binary16 stored as unsigned short; arithmetic uses float and   */\0A/* rounds each external result to nearest-even.                        */\0A/* ------------------------------------------------------------------ */\0A\0A__device__ __forceinline__ float ax_h2f(unsigned short h) {\0A    unsigned u = (unsigned)h;\0A    unsigned sign = (u & 0x8000u) << 16;\0A    unsigned exp = (u >> 10) & 0x1fu;\0A    unsigned frac = u & 0x3ffu;\0A    if (exp == 0u) {\0A        if (frac == 0u) return __uint_as_float(sign);\0A        float v = ldexpf((float)frac, -24);\0A        return sign ? -v : v;\0A    }\0A    if (exp == 31u) return __uint_as_float(sign | 0x7f800000u | (frac << 13));\0A    return __uint_as_float(sign | ((exp + 112u) << 23) | (frac << 13));\0A}\0A\0A__device__ __forceinline__ unsigned short ax_f2h(float f) {\0A    unsigned x = __float_as_uint(f);\0A    unsigned sign = (x >> 16) & 0x8000u;\0A    unsigned exp = (x >> 23) & 0xffu;\0A    unsigned frac = x & 0x7fffffu;\0A    if (exp == 0xffu) return (unsigned short)(frac ? 0x7e00u : (sign | 0x7c00u));\0A    int e = (int)exp - 127;\0A    if (e > 15) return (unsigned short)(sign | 0x7c00u);\0A    if (e >= -14) {\0A        unsigned mant = frac >> 13;\0A        unsigned rem = frac & 0x1fffu;\0A        unsigned h = sign | ((unsigned)(e + 15) << 10) | mant;\0A        if (rem > 0x1000u || (rem == 0x1000u && (mant & 1u))) h++;\0A        return (unsigned short)h;\0A    }\0A    if (e < -25) return (unsigned short)sign;\0A    unsigned sig = frac | 0x800000u;\0A    unsigned shift = (unsigned)(-e - 1);\0A    if (shift >= 32u) return (unsigned short)sign;\0A    unsigned mant = sig >> shift;\0A    unsigned rem = sig & ((1u << shift) - 1u);\0A    unsigned half = 1u << (shift - 1);\0A    if (rem > half || (rem == half && (mant & 1u))) mant++;\0A    return (unsigned short)(sign | mant);\0A}\0A\0Atemplate <typename T> __device__ __forceinline__ T ax_from_h(unsigned short h);\0Atemplate <> __device__ __forceinline__ float ax_from_h<float>(unsigned short h) { return ax_h2f(h); }\0Atemplate <> __device__ __forceinline__ double ax_from_h<double>(unsigned short h) { return (double)ax_h2f(h); }\0Atemplate <typename T> __device__ __forceinline__ unsigned short ax_to_h(T x);\0Atemplate <> __device__ __forceinline__ unsigned short ax_to_h<float>(float x) { return ax_f2h(x); }\0Atemplate <> __device__ __forceinline__ unsigned short ax_to_h<double>(double x) { return ax_f2h((float)x); }\0A\0A__device__ void ax_unary_f16_body(const unsigned short* a, unsigned short* out, long long n, long long op) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i < n) out[i] = ax_f2h(ax_unary(ax_h2f(a[i]), op));\0A}\0Aextern \22C\22 __global__ void axm_unary_f16(const unsigned short* a, unsigned short* out, long long n, long long op) { ax_unary_f16_body(a, out, n, op); }\0A\0A__device__ void ax_binary_f16_body(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    long long i = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (i >= n) return;\0A    long long shape[8] = {sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7};\0A    long long ast[8] = {as0, as1, as2, as3, as4, as5, as6, as7};\0A    long long bst[8] = {bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7};\0A    long long rem = i, ao = 0, bo = 0;\0A    for (long long d = rank - 1; d >= 0; --d) {\0A        long long coord = rem % shape[d];\0A        rem /= shape[d];\0A        ao += coord * ast[d];\0A        bo += coord * bst[d];\0A    }\0A    out[i] = ax_f2h(ax_binary(ax_h2f(a[ao]), ax_h2f(b[bo]), op));\0A}\0Aextern \22C\22 __global__ void axm_binary_f16(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n, long long rank, long long op,\0A    long long sh0, long long sh1, long long sh2, long long sh3, long long sh4, long long sh5, long long sh6, long long sh7,\0A    long long as0, long long as1, long long as2, long long as3, long long as4, long long as5, long long as6, long long as7,\0A    long long bs0, long long bs1, long long bs2, long long bs3, long long bs4, long long bs5, long long bs6, long long bs7) {\0A    ax_binary_f16_body(a, b, out, n, rank, op, sh0, sh1, sh2, sh3, sh4, sh5, sh6, sh7,\0A        as0, as1, as2, as3, as4, as5, as6, as7, bs0, bs1, bs2, bs3, bs4, bs5, bs6, bs7);\0A}\0A\0A__device__ void ax_matmul_f16_body(const unsigned short* a, const unsigned short* b, unsigned short* out, long long m, long long n, long long k) {\0A    long long idx = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (idx >= m * n) return;\0A    long long row = idx / n, col = idx % n;\0A    float acc = 0.0f;\0A    for (long long p = 0; p < k; ++p) acc += ax_h2f(a[row * k + p]) * ax_h2f(b[p * n + col]);\0A    out[idx] = ax_f2h(acc);\0A}\0Aextern \22C\22 __global__ void axm_matmul_f16(const unsigned short* a, const unsigned short* b, unsigned short* out, long long m, long long n, long long k) { ax_matmul_f16_body(a, b, out, m, n, k); }\0A\0A__device__ void ax_dot_f16_body(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n) {\0A    if (threadIdx.x != 0 || blockIdx.x != 0) return;\0A    float acc = 0.0f;\0A    for (long long i = 0; i < n; ++i) acc += ax_h2f(a[i]) * ax_h2f(b[i]);\0A    out[0] = ax_f2h(acc);\0A}\0Aextern \22C\22 __global__ void axm_dot_f16(const unsigned short* a, const unsigned short* b, unsigned short* out, long long n) { ax_dot_f16_body(a, b, out, n); }\0A\0A__device__ void ax_reduce_f16_body(const unsigned short* a, unsigned short* out, long long n, long long op) {\0A    if (blockIdx.x != 0 || threadIdx.x != 0) return;\0A    if (op == 0 || op == 2) {\0A        float acc = 0.0f;\0A        for (long long i = 0; i < n; ++i) acc += ax_h2f(a[i]);\0A        out[0] = ax_f2h(op == 2 ? acc / (float)n : acc);\0A    } else if (op == 1) {\0A        float acc = 1.0f;\0A        for (long long i = 0; i < n; ++i) acc *= ax_h2f(a[i]);\0A        out[0] = ax_f2h(acc);\0A    } else if (op == 3) {\0A        float best = ax_h2f(a[0]);\0A        for (long long i = 1; i < n; ++i) { float v = ax_h2f(a[i]); if (v > best) best = v; }\0A        out[0] = ax_f2h(best);\0A    } else {\0A        float best = ax_h2f(a[0]);\0A        for (long long i = 1; i < n; ++i) { float v = ax_h2f(a[i]); if (v < best) best = v; }\0A        out[0] = ax_f2h(best);\0A    }\0A}\0Aextern \22C\22 __global__ void axm_reduce_f16(const unsigned short* a, unsigned short* out, long long n, long long op) { ax_reduce_f16_body(a, out, n, op); }\0A\0A__device__ void ax_axis_f16_body(const unsigned short* a, unsigned short* out, long long nout, long long outer, long long inner, long long ksize, long long op) {\0A    long long o = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (o >= nout) return;\0A    long long oi = o / inner, ii = o % inner;\0A    long long base = (oi * ksize) * inner + ii;\0A    if (op == 0 || op == 1) {\0A        float acc = 0.0f;\0A        for (long long k = 0; k < ksize; ++k) acc += ax_h2f(a[base + k * inner]);\0A        out[o] = ax_f2h(op == 1 ? acc / (float)ksize : acc);\0A    } else if (op == 2) {\0A        float best = ax_h2f(a[base]);\0A        for (long long k = 1; k < ksize; ++k) { float v = ax_h2f(a[base + k * inner]); if (v > best) best = v; }\0A        out[o] = ax_f2h(best);\0A    } else {\0A        float best = ax_h2f(a[base]);\0A        for (long long k = 1; k < ksize; ++k) { float v = ax_h2f(a[base + k * inner]); if (v < best) best = v; }\0A        out[o] = ax_f2h(best);\0A    }\0A}\0Aextern \22C\22 __global__ void axm_axis_f16(const unsigned short* a, unsigned short* out, long long nout, long long outer, long long inner, long long ksize, long long op) { ax_axis_f16_body(a, out, nout, outer, inner, ksize, op); }\0A\0A__device__ void ax_softmax_f16_body(const unsigned short* a, unsigned short* out, long long rows, long long dim) {\0A    long long r = (long long)blockIdx.x * blockDim.x + threadIdx.x;\0A    if (r >= rows) return;\0A    long long base = r * dim;\0A    float best = ax_h2f(a[base]);\0A    for (long long k = 1; k < dim; ++k) { float v = ax_h2f(a[base + k]); if (v > best) best = v; }\0A    float sum = 0.0f;\0A    for (long long k = 0; k < dim; ++k) sum += expf(ax_h2f(a[base + k]) - best);\0A    for (long long k = 0; k < dim; ++k) out[base + k] = ax_f2h(expf(ax_h2f(a[base + k]) - best) / sum);\0A}\0Aextern \22C\22 __global__ void axm_softmax_f16(const unsigned short* a, unsigned short* out, long long rows, long long dim) { ax_softmax_f16_body(a, out, rows, dim); }\0A\00"
@axm_str_163 = internal unnamed_addr constant [14 x i8] c"axm_unary_f16\00"
@axm_str_164 = internal unnamed_addr constant [57 x i8] c"cuda: binary kernels support at most 8 tensor dimensions\00"
@axm_str_165 = internal unnamed_addr constant [56 x i8] c"cuda: broadcast stride count does not match output rank\00"
@axm_str_166 = internal unnamed_addr constant [3 x i8] c"27\00"
@axm_str_167 = internal unnamed_addr constant [3 x i8] c"19\00"
@axm_str_168 = internal unnamed_addr constant [15 x i8] c"axm_binary_f16\00"
@axm_str_169 = internal unnamed_addr constant [41 x i8] c"cuda: matmul dimensions must be positive\00"
@axm_str_170 = internal unnamed_addr constant [50 x i8] c"cuda: matmul buffer sizes do not match dimensions\00"
@axm_str_171 = internal unnamed_addr constant [15 x i8] c"axm_matmul_f16\00"
@axm_str_172 = internal unnamed_addr constant [54 x i8] c"cuda: dot operands must have the same non-zero length\00"
@axm_str_173 = internal unnamed_addr constant [12 x i8] c"axm_dot_f16\00"
@axm_str_174 = internal unnamed_addr constant [49 x i8] c"cuda: full reduction requires a non-empty tensor\00"
@axm_str_175 = internal unnamed_addr constant [15 x i8] c"axm_reduce_f16\00"
@axm_str_176 = internal unnamed_addr constant [39 x i8] c"cuda: axis dimensions must be positive\00"
@axm_str_177 = internal unnamed_addr constant [59 x i8] c"cuda: axis reduction buffer size does not match dimensions\00"
@axm_str_178 = internal unnamed_addr constant [13 x i8] c"axm_axis_f16\00"
@axm_str_179 = internal unnamed_addr constant [42 x i8] c"cuda: softmax dimensions must be positive\00"
@axm_str_180 = internal unnamed_addr constant [52 x i8] c"cuda: softmax buffer size does not match dimensions\00"
@axm_str_181 = internal unnamed_addr constant [16 x i8] c"axm_softmax_f16\00"
@axm_str_182 = internal unnamed_addr constant [14 x i8] c"axm_unary_f32\00"
@axm_str_183 = internal unnamed_addr constant [15 x i8] c"axm_binary_f32\00"
@axm_str_184 = internal unnamed_addr constant [15 x i8] c"axm_matmul_f32\00"
@axm_str_185 = internal unnamed_addr constant [12 x i8] c"axm_dot_f32\00"
@axm_str_186 = internal unnamed_addr constant [15 x i8] c"axm_reduce_f32\00"
@axm_str_187 = internal unnamed_addr constant [13 x i8] c"axm_axis_f32\00"
@axm_str_188 = internal unnamed_addr constant [16 x i8] c"axm_softmax_f32\00"
@axm_str_189 = internal unnamed_addr constant [14 x i8] c"axm_unary_f64\00"
@axm_str_190 = internal unnamed_addr constant [15 x i8] c"axm_binary_f64\00"
@axm_str_191 = internal unnamed_addr constant [15 x i8] c"axm_matmul_f64\00"
@axm_str_192 = internal unnamed_addr constant [12 x i8] c"axm_dot_f64\00"
@axm_str_193 = internal unnamed_addr constant [15 x i8] c"axm_reduce_f64\00"
@axm_str_194 = internal unnamed_addr constant [13 x i8] c"axm_axis_f64\00"
@axm_str_195 = internal unnamed_addr constant [16 x i8] c"axm_softmax_f64\00"
@axm_str_196 = internal unnamed_addr constant [5 x i8] c"null\00"
@axm_str_197 = internal unnamed_addr constant [2 x i8] c"[\00"
@axm_str_198 = internal unnamed_addr constant [2 x i8] c",\00"
@axm_str_199 = internal unnamed_addr constant [2 x i8] c"]\00"
@axm_str_200 = internal unnamed_addr constant [2 x i8] c"{\00"
@axm_str_201 = internal unnamed_addr constant [2 x i8] c"}\00"
@axm_str_202 = internal unnamed_addr constant [2 x i8] c":\00"
@axm_str_203 = internal unnamed_addr constant [39 x i8] c"json_object: key/value length mismatch\00"
@axm_str_204 = internal unnamed_addr constant [7 x i8] c"string\00"
@axm_str_205 = internal unnamed_addr constant [7 x i8] c"number\00"
@axm_str_206 = internal unnamed_addr constant [5 x i8] c"bool\00"
@axm_str_207 = internal unnamed_addr constant [3 x i8] c"45\00"
@axm_str_208 = internal unnamed_addr constant [3 x i8] c"46\00"
@axm_str_209 = internal unnamed_addr constant [4 x i8] c"101\00"
@axm_str_210 = internal unnamed_addr constant [3 x i8] c"69\00"
@axm_str_211 = internal unnamed_addr constant [3 x i8] c"43\00"
@axm_str_212 = internal unnamed_addr constant [29 x i8] c"json: invalid number literal\00"
@axm_str_213 = internal unnamed_addr constant [25 x i8] c"match: no clause matched\00"
@axm_str_214 = internal unnamed_addr constant [3 x i8] c"91\00"
@axm_str_215 = internal unnamed_addr constant [6 x i8] c"array\00"
@axm_str_216 = internal unnamed_addr constant [1 x i8] c"\00"
@axm_str_217 = internal unnamed_addr constant [3 x i8] c"93\00"
@axm_str_218 = internal unnamed_addr constant [25 x i8] c"json: unterminated array\00"
@axm_str_219 = internal unnamed_addr constant [3 x i8] c"44\00"
@axm_str_220 = internal unnamed_addr constant [35 x i8] c"json: expected ',' or ']' in array\00"
@axm_str_221 = internal unnamed_addr constant [4 x i8] c"123\00"
@axm_str_222 = internal unnamed_addr constant [7 x i8] c"object\00"
@axm_str_223 = internal unnamed_addr constant [4 x i8] c"125\00"
@axm_str_224 = internal unnamed_addr constant [3 x i8] c"58\00"
@axm_str_225 = internal unnamed_addr constant [26 x i8] c"json: unterminated object\00"
@axm_str_226 = internal unnamed_addr constant [36 x i8] c"json: expected ',' or '}' in object\00"
@axm_str_227 = internal unnamed_addr constant [37 x i8] c"json: invalid literal, expected '{}'\00"
@axm_str_228 = internal unnamed_addr constant [30 x i8] c"json: unexpected end of input\00"
@axm_str_229 = internal unnamed_addr constant [3 x i8] c"34\00"
@axm_str_230 = internal unnamed_addr constant [4 x i8] c"116\00"
@axm_str_231 = internal unnamed_addr constant [4 x i8] c"102\00"
@axm_str_232 = internal unnamed_addr constant [4 x i8] c"110\00"
@axm_str_233 = internal unnamed_addr constant [27 x i8] c"json: unexpected character\00"
@axm_str_234 = internal unnamed_addr constant [43 x i8] c"json: trailing characters after root value\00"
@axm_str_235 = internal unnamed_addr constant [3 x i8] c"32\00"
@axm_str_236 = internal unnamed_addr constant [3 x i8] c"13\00"
@axm_str_237 = internal unnamed_addr constant [3 x i8] c"48\00"
@axm_str_238 = internal unnamed_addr constant [3 x i8] c"57\00"
@axm_str_239 = internal unnamed_addr constant [20 x i8] c"json: expected '{}'\00"
@axm_str_240 = internal unnamed_addr constant [3 x i8] c"65\00"
@axm_str_241 = internal unnamed_addr constant [3 x i8] c"70\00"
@axm_str_242 = internal unnamed_addr constant [3 x i8] c"55\00"
@axm_str_243 = internal unnamed_addr constant [3 x i8] c"97\00"
@axm_str_244 = internal unnamed_addr constant [3 x i8] c"87\00"
@axm_str_245 = internal unnamed_addr constant [37 x i8] c"json: invalid hex digit in \5Cu escape\00"
@axm_str_246 = internal unnamed_addr constant [26 x i8] c"json: truncated \5Cu escape\00"
@axm_str_247 = internal unnamed_addr constant [3 x i8] c"16\00"
@axm_str_248 = internal unnamed_addr constant [2 x i8] c"\22\00"
@axm_str_249 = internal unnamed_addr constant [3 x i8] c"92\00"
@axm_str_250 = internal unnamed_addr constant [2 x i8] c"\5C\00"
@axm_str_251 = internal unnamed_addr constant [3 x i8] c"47\00"
@axm_str_252 = internal unnamed_addr constant [2 x i8] c"/\00"
@axm_str_253 = internal unnamed_addr constant [3 x i8] c"98\00"
@axm_str_254 = internal unnamed_addr constant [3 x i8] c"12\00"
@axm_str_255 = internal unnamed_addr constant [4 x i8] c"114\00"
@axm_str_256 = internal unnamed_addr constant [26 x i8] c"json: unterminated escape\00"
@axm_str_257 = internal unnamed_addr constant [4 x i8] c"117\00"
@axm_str_258 = internal unnamed_addr constant [6 x i8] c"55296\00"
@axm_str_259 = internal unnamed_addr constant [6 x i8] c"56319\00"
@axm_str_260 = internal unnamed_addr constant [6 x i8] c"56320\00"
@axm_str_261 = internal unnamed_addr constant [6 x i8] c"57343\00"
@axm_str_262 = internal unnamed_addr constant [28 x i8] c"json: invalid low surrogate\00"
@axm_str_263 = internal unnamed_addr constant [31 x i8] c"json: unexpected low surrogate\00"
@axm_str_264 = internal unnamed_addr constant [31 x i8] c"json: invalid escape character\00"
@axm_str_265 = internal unnamed_addr constant [26 x i8] c"json: unterminated string\00"
@axm_str_266 = internal unnamed_addr constant [44 x i8] c"json: unescaped control character in string\00"
@axm_str_267 = internal unnamed_addr constant [3 x i8] c"\5C\22\00"
@axm_str_268 = internal unnamed_addr constant [3 x i8] c"\5C\5C\00"
@axm_str_269 = internal unnamed_addr constant [3 x i8] c"\5Cb\00"
@axm_str_270 = internal unnamed_addr constant [3 x i8] c"\5Cf\00"
@axm_str_271 = internal unnamed_addr constant [3 x i8] c"\5Cn\00"
@axm_str_272 = internal unnamed_addr constant [3 x i8] c"\5Cr\00"
@axm_str_273 = internal unnamed_addr constant [3 x i8] c"\5Ct\00"
@axm_str_274 = internal unnamed_addr constant [3 x i8] c"\5Cu\00"
@axm_str_275 = internal unnamed_addr constant [3 x i8] c"  \00"
@axm_str_276 = internal unnamed_addr constant [3 x i8] c"{}\00"
@axm_str_277 = internal unnamed_addr constant [3 x i8] c"[]\00"
@axm_str_278 = internal unnamed_addr constant [3 x i8] c"{\0A\00"
@axm_str_279 = internal unnamed_addr constant [3 x i8] c"[\0A\00"
@axm_str_280 = internal unnamed_addr constant [3 x i8] c",\0A\00"
@axm_str_281 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_282 = internal unnamed_addr constant [3 x i8] c": \00"
@axm_str_283 = internal unnamed_addr constant [8 x i8] c"Capture\00"
@axm_str_284 = internal unnamed_addr constant [6 x i8] c"debug\00"
@axm_str_285 = internal unnamed_addr constant [24 x i8] c"captured {} variable(s)\00"
@axm_str_286 = internal unnamed_addr constant [10 x i8] c"<unknown>\00"
@axm_str_287 = internal unnamed_addr constant [44 x i8] c"audit_snapshot: keys/values length mismatch\00"
@axm_str_288 = internal unnamed_addr constant [35 x i8] c"expected '{}' but actually is '{}'\00"
@axm_str_289 = internal unnamed_addr constant [6 x i8] c"Scope\00"
@axm_str_290 = internal unnamed_addr constant [18 x i8] c"scope {} finished\00"
@axm_str_291 = internal unnamed_addr constant [8 x i8] c"{} = {}\00"
@axm_str_292 = internal unnamed_addr constant [5 x i8] c"Mark\00"
@axm_str_293 = internal unnamed_addr constant [4 x i8] c"inf\00"
@axm_str_294 = internal unnamed_addr constant [4 x i8] c"...\00"
@axm_str_295 = internal unnamed_addr constant [5 x i8] c"time\00"
@axm_str_296 = internal unnamed_addr constant [5 x i8] c"kind\00"
@axm_str_297 = internal unnamed_addr constant [6 x i8] c"level\00"
@axm_str_298 = internal unnamed_addr constant [11 x i8] c"expression\00"
@axm_str_299 = internal unnamed_addr constant [8 x i8] c"message\00"
@axm_str_300 = internal unnamed_addr constant [11 x i8] c"sourceFile\00"
@axm_str_301 = internal unnamed_addr constant [5 x i8] c"line\00"
@axm_str_302 = internal unnamed_addr constant [7 x i8] c"member\00"
@axm_str_303 = internal unnamed_addr constant [9 x i8] c"threadId\00"
@axm_str_304 = internal unnamed_addr constant [10 x i8] c"elapsedMs\00"
@axm_str_305 = internal unnamed_addr constant [10 x i8] c"succeeded\00"
@axm_str_306 = internal unnamed_addr constant [10 x i8] c"Assertion\00"
@axm_str_307 = internal unnamed_addr constant [11 x i8] c"[audit] {}\00"
@axm_str_308 = internal unnamed_addr constant [21 x i8] c"Assertion failed: {}\00"
@axm_str_309 = internal unnamed_addr constant [8 x i8] c"{} ({})\00"
@axm_str_310 = internal unnamed_addr constant [4 x i8] c"wrn\00"
@axm_str_311 = internal unnamed_addr constant [41 x i8] c"[{}] [{}] {} ({}) @ {}:{} {}ms status={}\00"
@axm_str_312 = internal unnamed_addr constant [55 x i8] c"DebugAudit: {} capture(s), {} failure(s), {} record(s)\00"
@axm_str_313 = internal unnamed_addr constant [32 x i8] c"--- Captures (Name | Value) ---\00"
@axm_str_314 = internal unnamed_addr constant [10 x i8] c"  {} | {}\00"
@axm_str_315 = internal unnamed_addr constant [16 x i8] c"  <no captures>\00"
@axm_str_316 = internal unnamed_addr constant [82 x i8] c"--- Records (Time | Kind | Level | Message | Location | Elapsed(ms) | Status) ---\00"
@axm_str_317 = internal unnamed_addr constant [5 x i8] c"  {}\00"
@axm_str_318 = internal unnamed_addr constant [15 x i8] c"  <no records>\00"
@axm_str_319 = internal unnamed_addr constant [9 x i8] c"captures\00"
@axm_str_320 = internal unnamed_addr constant [13 x i8] c"failureCount\00"
@axm_str_321 = internal unnamed_addr constant [8 x i8] c"records\00"
@axm_str_322 = internal unnamed_addr constant [19 x i8] c"shape check passes\00"
@axm_str_323 = internal unnamed_addr constant [24 x i8] c"__axc_verify_runner.axm\00"
@axm_str_324 = internal unnamed_addr constant [5 x i8] c"main\00"
@axm_str_325 = internal unnamed_addr constant [5 x i8] c"test\00"
@axm_str_326 = internal unnamed_addr constant [13 x i8] c"(test_shape)\00"
@axm_str_327 = internal unnamed_addr constant [17 x i8] c"0123456789abcdef\00"
@axm_str_328 = internal unnamed_addr constant [4 x i8] c"512\00"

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

define internal ptr @axm_fn_matmul_check(ptr %p0, ptr %p1) {
entry:
  %a8 = alloca ptr
  %a5 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call ptr @axm_fn_tensor_f64_shape(ptr %ld3)
  store ptr %call4, ptr %a5
  %ld6 = load ptr, ptr %a2
  %call7 = call ptr @axm_fn_tensor_f64_shape(ptr %ld6)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a5
  %call10 = call i64 @axm_vec_len(ptr %ld9)
  %call11 = call i64 @axm_int_from_i64(i64 %call10)
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call13 = call i64 @axm_int_eq(i64 %call11, i64 %call12)
  %cmp14 = icmp ne i64 %call13, 0
  %bin15 = xor i1 %cmp14, true
  br i1 %bin15, label %when_then16, label %when_end17
when_then16:
  %call18 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call18, ptr @axm_str_4)
  call void @axm_sb_add_str(ptr %call18, ptr @axm_str_5)
  %ld19 = load ptr, ptr %a5
  %call20 = call i64 @axm_vec_len(ptr %ld19)
  %call21 = call i64 @axm_int_from_i64(i64 %call20)
  %call22 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call22, i64 %call21)
  %call23 = call ptr @axm_sb_finish(ptr %call22)
  call void @axm_sb_add_str(ptr %call18, ptr %call23)
  call void @axm_sb_add_str(ptr %call18, ptr @axm_str_5)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call25 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call25, i64 %call24)
  %call26 = call ptr @axm_sb_finish(ptr %call25)
  call void @axm_sb_add_str(ptr %call18, ptr %call26)
  %call27 = call ptr @axm_sb_finish(ptr %call18)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call27)
  unreachable
when_end17:
  %ld28 = load ptr, ptr %a5
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call30 = call i64 @axm_int_to_index(i64 %call29)
  %call31 = call i64 @axm_vec_at(ptr %ld28, i64 %call30)
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call33 = call i64 @axm_int_eq(i64 %call31, i64 %call32)
  %cmp34 = icmp ne i64 %call33, 0
  %bin35 = xor i1 %cmp34, true
  br i1 %bin35, label %when_then36, label %when_end37
when_then36:
  %call38 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call38, ptr @axm_str_4)
  call void @axm_sb_add_str(ptr %call38, ptr @axm_str_5)
  %ld39 = load ptr, ptr %a5
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i64 @axm_int_to_index(i64 %call40)
  %call42 = call i64 @axm_vec_at(ptr %ld39, i64 %call41)
  %call43 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call43, i64 %call42)
  %call44 = call ptr @axm_sb_finish(ptr %call43)
  call void @axm_sb_add_str(ptr %call38, ptr %call44)
  call void @axm_sb_add_str(ptr %call38, ptr @axm_str_5)
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call46 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call46, i64 %call45)
  %call47 = call ptr @axm_sb_finish(ptr %call46)
  call void @axm_sb_add_str(ptr %call38, ptr %call47)
  %call48 = call ptr @axm_sb_finish(ptr %call38)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call48)
  unreachable
when_end37:
  %ld49 = load ptr, ptr %a5
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call51 = call i64 @axm_int_to_index(i64 %call50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %call53 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call54 = call i64 @axm_int_eq(i64 %call52, i64 %call53)
  %cmp55 = icmp ne i64 %call54, 0
  %bin56 = xor i1 %cmp55, true
  br i1 %bin56, label %when_then57, label %when_end58
when_then57:
  %call59 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call59, ptr @axm_str_4)
  call void @axm_sb_add_str(ptr %call59, ptr @axm_str_5)
  %ld60 = load ptr, ptr %a5
  %call61 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call62 = call i64 @axm_int_to_index(i64 %call61)
  %call63 = call i64 @axm_vec_at(ptr %ld60, i64 %call62)
  %call64 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call64, i64 %call63)
  %call65 = call ptr @axm_sb_finish(ptr %call64)
  call void @axm_sb_add_str(ptr %call59, ptr %call65)
  call void @axm_sb_add_str(ptr %call59, ptr @axm_str_5)
  %call66 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call67 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call67, i64 %call66)
  %call68 = call ptr @axm_sb_finish(ptr %call67)
  call void @axm_sb_add_str(ptr %call59, ptr %call68)
  %call69 = call ptr @axm_sb_finish(ptr %call59)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call69)
  unreachable
when_end58:
  %ld70 = load ptr, ptr %a8
  %call71 = call i64 @axm_vec_len(ptr %ld70)
  %call72 = call i64 @axm_int_from_i64(i64 %call71)
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call74 = call i64 @axm_int_eq(i64 %call72, i64 %call73)
  %cmp75 = icmp ne i64 %call74, 0
  %bin76 = xor i1 %cmp75, true
  br i1 %bin76, label %when_then77, label %when_end78
when_then77:
  %call79 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call79, ptr @axm_str_10)
  call void @axm_sb_add_str(ptr %call79, ptr @axm_str_5)
  %ld80 = load ptr, ptr %a8
  %call81 = call i64 @axm_vec_len(ptr %ld80)
  %call82 = call i64 @axm_int_from_i64(i64 %call81)
  %call83 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call83, i64 %call82)
  %call84 = call ptr @axm_sb_finish(ptr %call83)
  call void @axm_sb_add_str(ptr %call79, ptr %call84)
  call void @axm_sb_add_str(ptr %call79, ptr @axm_str_5)
  %call85 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call86 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call86, i64 %call85)
  %call87 = call ptr @axm_sb_finish(ptr %call86)
  call void @axm_sb_add_str(ptr %call79, ptr %call87)
  %call88 = call ptr @axm_sb_finish(ptr %call79)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call88)
  unreachable
when_end78:
  %ld89 = load ptr, ptr %a8
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call91 = call i64 @axm_int_to_index(i64 %call90)
  %call92 = call i64 @axm_vec_at(ptr %ld89, i64 %call91)
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call94 = call i64 @axm_int_eq(i64 %call92, i64 %call93)
  %cmp95 = icmp ne i64 %call94, 0
  %bin96 = xor i1 %cmp95, true
  br i1 %bin96, label %when_then97, label %when_end98
when_then97:
  %call99 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call99, ptr @axm_str_10)
  call void @axm_sb_add_str(ptr %call99, ptr @axm_str_5)
  %ld100 = load ptr, ptr %a8
  %call101 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call102 = call i64 @axm_int_to_index(i64 %call101)
  %call103 = call i64 @axm_vec_at(ptr %ld100, i64 %call102)
  %call104 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call104, i64 %call103)
  %call105 = call ptr @axm_sb_finish(ptr %call104)
  call void @axm_sb_add_str(ptr %call99, ptr %call105)
  call void @axm_sb_add_str(ptr %call99, ptr @axm_str_5)
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call107 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call107, i64 %call106)
  %call108 = call ptr @axm_sb_finish(ptr %call107)
  call void @axm_sb_add_str(ptr %call99, ptr %call108)
  %call109 = call ptr @axm_sb_finish(ptr %call99)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call109)
  unreachable
when_end98:
  %ld110 = load ptr, ptr %a8
  %call111 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call112 = call i64 @axm_int_to_index(i64 %call111)
  %call113 = call i64 @axm_vec_at(ptr %ld110, i64 %call112)
  %call114 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call115 = call i64 @axm_int_eq(i64 %call113, i64 %call114)
  %cmp116 = icmp ne i64 %call115, 0
  %bin117 = xor i1 %cmp116, true
  br i1 %bin117, label %when_then118, label %when_end119
when_then118:
  %call120 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call120, ptr @axm_str_10)
  call void @axm_sb_add_str(ptr %call120, ptr @axm_str_5)
  %ld121 = load ptr, ptr %a8
  %call122 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call123 = call i64 @axm_int_to_index(i64 %call122)
  %call124 = call i64 @axm_vec_at(ptr %ld121, i64 %call123)
  %call125 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call125, i64 %call124)
  %call126 = call ptr @axm_sb_finish(ptr %call125)
  call void @axm_sb_add_str(ptr %call120, ptr %call126)
  call void @axm_sb_add_str(ptr %call120, ptr @axm_str_5)
  %call127 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call128 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call128, i64 %call127)
  %call129 = call ptr @axm_sb_finish(ptr %call128)
  call void @axm_sb_add_str(ptr %call120, ptr %call129)
  %call130 = call ptr @axm_sb_finish(ptr %call120)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call130)
  unreachable
when_end119:
  %ld131 = load ptr, ptr %a1
  %ld132 = load ptr, ptr %a2
  %call133 = call ptr @axm_fn_tensor_f64_matmul(ptr %ld131, ptr %ld132)
  ret ptr %call133
}


define internal i1 @axm_fn_test_shape() {
entry:
  %a28 = alloca ptr
  %a13 = alloca ptr
  %call1 = call ptr @axm_vec_new(i64 0)
  %call2 = call ptr @axm_vec_new(i64 0)
  %cast3 = bitcast double 1.0 to i64
  call void @axm_vec_push(ptr %call2, i64 %cast3)
  %cast4 = bitcast double 2.0 to i64
  call void @axm_vec_push(ptr %call2, i64 %cast4)
  %cast5 = bitcast double 3.0 to i64
  call void @axm_vec_push(ptr %call2, i64 %cast5)
  %cast6 = ptrtoint ptr %call2 to i64
  call void @axm_vec_push(ptr %call1, i64 %cast6)
  %call7 = call ptr @axm_vec_new(i64 0)
  %cast8 = bitcast double 4.0 to i64
  call void @axm_vec_push(ptr %call7, i64 %cast8)
  %cast9 = bitcast double 5.0 to i64
  call void @axm_vec_push(ptr %call7, i64 %cast9)
  %cast10 = bitcast double 6.0 to i64
  call void @axm_vec_push(ptr %call7, i64 %cast10)
  %cast11 = ptrtoint ptr %call7 to i64
  call void @axm_vec_push(ptr %call1, i64 %cast11)
  %call12 = call ptr @axm_fn_tensor_f64_from_rows(ptr %call1)
  store ptr %call12, ptr %a13
  %call14 = call ptr @axm_vec_new(i64 0)
  %call15 = call ptr @axm_vec_new(i64 0)
  %cast16 = bitcast double 1.0 to i64
  call void @axm_vec_push(ptr %call15, i64 %cast16)
  %cast17 = bitcast double 2.0 to i64
  call void @axm_vec_push(ptr %call15, i64 %cast17)
  %cast18 = ptrtoint ptr %call15 to i64
  call void @axm_vec_push(ptr %call14, i64 %cast18)
  %call19 = call ptr @axm_vec_new(i64 0)
  %cast20 = bitcast double 3.0 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast20)
  %cast21 = bitcast double 4.0 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast21)
  %cast22 = ptrtoint ptr %call19 to i64
  call void @axm_vec_push(ptr %call14, i64 %cast22)
  %call23 = call ptr @axm_vec_new(i64 0)
  %cast24 = bitcast double 5.0 to i64
  call void @axm_vec_push(ptr %call23, i64 %cast24)
  %cast25 = bitcast double 6.0 to i64
  call void @axm_vec_push(ptr %call23, i64 %cast25)
  %cast26 = ptrtoint ptr %call23 to i64
  call void @axm_vec_push(ptr %call14, i64 %cast26)
  %call27 = call ptr @axm_fn_tensor_f64_from_rows(ptr %call14)
  store ptr %call27, ptr %a28
  %ld29 = load ptr, ptr %a13
  %ld30 = load ptr, ptr %a28
  %call31 = call ptr @axm_fn_matmul_check(ptr %ld29, ptr %ld30)
  %call32 = call i64 @axm_fn_tensor_f64_size(ptr %call31)
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call34 = call i64 @axm_int_eq(i64 %call32, i64 %call33)
  %cmp35 = icmp ne i64 %call34, 0
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call37 = call i1 @axm_fn_debug_audit_test(i1 %cmp35, ptr @axm_str_12, ptr @axm_str_13, i64 %call36, ptr @axm_str_15)
  ret i1 %call37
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
  %call8 = call ptr @axm_fmt(ptr @axm_str_16, ptr %call6)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call8)
  unreachable
when_end4:
  %ld9 = load ptr, ptr @axm_g_tensor_backend_mode
  %cast10 = ptrtoint ptr @axm_str_18 to i64
  call void @axm_ref_set(ptr %ld9, i64 %cast10)
  ret void
}


define internal void @axm_fn_tensor_set_backend(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld3 = load ptr, ptr %a1
  %cast4 = ptrtoint ptr %ld3 to i64
  %cast5 = ptrtoint ptr @axm_str_19 to i64
  %cast6 = inttoptr i64 %cast4 to ptr
  %cast7 = inttoptr i64 %cast5 to ptr
  %call8 = call i64 @axm_str_eq(ptr %cast6, ptr %cast7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %cond_then10, label %cond_next11
cond_end2:
  ret void
cond_then10:
  %ld12 = load ptr, ptr @axm_g_tensor_backend_mode
  %cast13 = ptrtoint ptr @axm_str_19 to i64
  call void @axm_ref_set(ptr %ld12, i64 %cast13)
  br label %cond_end2
cond_next11:
  %ld14 = load ptr, ptr %a1
  %cast15 = ptrtoint ptr %ld14 to i64
  %cast16 = ptrtoint ptr @axm_str_20 to i64
  %cast17 = inttoptr i64 %cast15 to ptr
  %cast18 = inttoptr i64 %cast16 to ptr
  %call19 = call i64 @axm_str_eq(ptr %cast17, ptr %cast18)
  %cmp20 = icmp ne i64 %call19, 0
  br i1 %cmp20, label %cond_then21, label %cond_next22
cond_then21:
  %ld23 = load ptr, ptr @axm_g_tensor_backend_mode
  %cast24 = ptrtoint ptr @axm_str_20 to i64
  call void @axm_ref_set(ptr %ld23, i64 %cast24)
  br label %cond_end2
cond_next22:
  %ld25 = load ptr, ptr %a1
  %cast26 = ptrtoint ptr %ld25 to i64
  %cast27 = ptrtoint ptr @axm_str_18 to i64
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
  %call37 = call ptr @axm_fmt(ptr @axm_str_21, ptr %call35)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call37)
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
  %cast9 = ptrtoint ptr @axm_str_18 to i64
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
  %cast18 = ptrtoint ptr @axm_str_20 to i64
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
  %cast10 = ptrtoint ptr @axm_str_18 to i64
  %cast11 = inttoptr i64 %cast9 to ptr
  %cast12 = inttoptr i64 %cast10 to ptr
  %call13 = call i64 @axm_str_eq(ptr %cast11, ptr %cast12)
  %cmp14 = icmp ne i64 %call13, 0
  br i1 %cmp14, label %cond_then15, label %cond_next16
cond_end7:
  %ld36 = load i1, ptr %a6
  ret i1 %ld36
cond_then15:
  store i1 true, ptr %a6
  br label %cond_end7
cond_next16:
  %ld17 = load ptr, ptr %a5
  %cast18 = ptrtoint ptr %ld17 to i64
  %cast19 = ptrtoint ptr @axm_str_20 to i64
  %cast20 = inttoptr i64 %cast18 to ptr
  %cast21 = inttoptr i64 %cast19 to ptr
  %call22 = call i64 @axm_str_eq(ptr %cast20, ptr %cast21)
  %cmp23 = icmp ne i64 %call22, 0
  br i1 %cmp23, label %cond_then24, label %cond_next25
cond_then24:
  %ld28 = load i64, ptr %a1
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call30 = call i32 @axm_int_cmp(i64 %ld28, i64 %call29)
  %cmp31 = icmp ne i32 %call30, 2
  br i1 %cmp31, label %logic_next32, label %logic_short33
cond_next25:
  store i1 false, ptr %a6
  br label %cond_end7
logic_end27:
  %ld35 = load i1, ptr %a26
  store i1 %ld35, ptr %a6
  br label %cond_end7
logic_next32:
  %call34 = call i1 @axm_fn_cuda_available_x003F()
  store i1 %call34, ptr %a26
  br label %logic_end27
logic_short33:
  store i1 false, ptr %a26
  br label %logic_end27
}


define internal i64 @axm_fn_tensor_f16_round_even(double %p0) {
entry:
  %a35 = alloca i64
  %a24 = alloca i64
  %a15 = alloca i64
  %a12 = alloca double
  %a8 = alloca i64
  %a4 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  %ld2 = load double, ptr %a1
  %call3 = call double @axm_floor_f64(double %ld2)
  store double %call3, ptr %a4
  %ld5 = load double, ptr %a4
  %call6 = call i64 @axm_f64_to_i64(double %ld5)
  %call7 = call i64 @axm_int_from_i64(i64 %call6)
  store i64 %call7, ptr %a8
  %ld9 = load double, ptr %a1
  %ld10 = load double, ptr %a4
  %bin11 = fsub double %ld9, %ld10
  store double %bin11, ptr %a12
  %ld13 = load double, ptr %a12
  %cmp14 = fcmp ogt double %ld13, 0.5
  br i1 %cmp14, label %then16, label %else17
then16:
  %ld19 = load i64, ptr %a8
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call21 = call i64 @axm_int_add(i64 %ld19, i64 %call20)
  store i64 %call21, ptr %a15
  br label %ifend18
else17:
  %ld22 = load double, ptr %a12
  %cmp23 = fcmp olt double %ld22, 0.5
  br i1 %cmp23, label %then25, label %else26
ifend18:
  %ld45 = load i64, ptr %a15
  ret i64 %ld45
then25:
  %ld28 = load i64, ptr %a8
  store i64 %ld28, ptr %a24
  br label %ifend27
else26:
  %ld29 = load i64, ptr %a8
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call31 = call i64 @axm_int_mod(i64 %ld29, i64 %call30)
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call33 = call i64 @axm_int_eq(i64 %call31, i64 %call32)
  %cmp34 = icmp ne i64 %call33, 0
  br i1 %cmp34, label %then36, label %else37
ifend27:
  %ld44 = load i64, ptr %a24
  store i64 %ld44, ptr %a15
  br label %ifend18
then36:
  %ld39 = load i64, ptr %a8
  store i64 %ld39, ptr %a35
  br label %ifend38
else37:
  %ld40 = load i64, ptr %a8
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call42 = call i64 @axm_int_add(i64 %ld40, i64 %call41)
  store i64 %call42, ptr %a35
  br label %ifend38
ifend38:
  %ld43 = load i64, ptr %a35
  store i64 %ld43, ptr %a24
  br label %ifend27
}


define internal ptr @axm_fn_tensor_f16_normalize(double %p0) {
entry:
  %a35 = alloca ptr
  %a20 = alloca ptr
  %a9 = alloca ptr
  %a5 = alloca i64
  %a3 = alloca double
  %a1 = alloca double
  store double %p0, ptr %a1
  %ld2 = load double, ptr %a1
  store double %ld2, ptr %a3
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call4, ptr %a5
  br label %loop_header6
loop_header6:
  %ld7 = load double, ptr %a3
  %cmp8 = fcmp oge double %ld7, 2.0
  br i1 %cmp8, label %then10, label %else11
then10:
  %ld13 = load double, ptr %a3
  %bin14 = fdiv double %ld13, 2.0
  %ld15 = load i64, ptr %a5
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call17 = call i64 @axm_int_add(i64 %ld15, i64 %call16)
  store double %bin14, ptr %a3
  store i64 %call17, ptr %a5
  br label %loop_header6
else11:
  %ld18 = load double, ptr %a3
  %cmp19 = fcmp olt double %ld18, 1.0
  br i1 %cmp19, label %then21, label %else22
ifend12:
  %ld34 = load ptr, ptr %a9
  store ptr %ld34, ptr %a35
  br label %loop_exit36
then21:
  %ld24 = load double, ptr %a3
  %bin25 = fmul double %ld24, 2.0
  %ld26 = load i64, ptr %a5
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call28 = call i64 @axm_int_sub(i64 %ld26, i64 %call27)
  store double %bin25, ptr %a3
  store i64 %call28, ptr %a5
  br label %loop_header6
else22:
  %ld29 = load double, ptr %a3
  %ld30 = load i64, ptr %a5
  %call31 = call ptr @axm_tuple_new(i64 2)
  %cast32 = bitcast double %ld29 to i64
  call void @axm_tuple_set(ptr %call31, i64 0, i64 %cast32)
  call void @axm_tuple_set(ptr %call31, i64 1, i64 %ld30)
  store ptr %call31, ptr %a20
  br label %ifend23
ifend23:
  %ld33 = load ptr, ptr %a20
  store ptr %ld33, ptr %a9
  br label %ifend12
loop_exit36:
  %ld37 = load ptr, ptr %a35
  ret ptr %ld37
}


define internal double @axm_fn_tensor_f16_pow2(i64 %p0) {
entry:
  %a53 = alloca double
  %a42 = alloca double
  %a34 = alloca double
  %a33 = alloca i64
  %a29 = alloca double
  %a18 = alloca double
  %a12 = alloca double
  %a11 = alloca i64
  %a6 = alloca double
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call i32 @axm_int_cmp(i64 %ld2, i64 %call3)
  %cmp5 = icmp ne i32 %call4, 0
  br i1 %cmp5, label %then7, label %else8
then7:
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call10, ptr %a11
  store double 1.0, ptr %a12
  br label %loop_header13
else8:
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call32, ptr %a33
  store double 1.0, ptr %a34
  br label %loop_header35
ifend9:
  %ld56 = load double, ptr %a6
  ret double %ld56
loop_header13:
  %ld14 = load i64, ptr %a11
  %ld15 = load i64, ptr %a1
  %call16 = call i64 @axm_int_eq(i64 %ld14, i64 %ld15)
  %cmp17 = icmp ne i64 %call16, 0
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load double, ptr %a12
  store double %ld22, ptr %a18
  br label %ifend21
else20:
  %ld23 = load i64, ptr %a11
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call25 = call i64 @axm_int_add(i64 %ld23, i64 %call24)
  %ld26 = load double, ptr %a12
  %bin27 = fmul double %ld26, 2.0
  store i64 %call25, ptr %a11
  store double %bin27, ptr %a12
  br label %loop_header13
ifend21:
  %ld28 = load double, ptr %a18
  store double %ld28, ptr %a29
  br label %loop_exit30
loop_exit30:
  %ld31 = load double, ptr %a29
  store double %ld31, ptr %a6
  br label %ifend9
loop_header35:
  %ld36 = load i64, ptr %a33
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld38 = load i64, ptr %a1
  %call39 = call i64 @axm_int_sub(i64 %call37, i64 %ld38)
  %call40 = call i64 @axm_int_eq(i64 %ld36, i64 %call39)
  %cmp41 = icmp ne i64 %call40, 0
  br i1 %cmp41, label %then43, label %else44
then43:
  %ld46 = load double, ptr %a34
  store double %ld46, ptr %a42
  br label %ifend45
else44:
  %ld47 = load i64, ptr %a33
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call49 = call i64 @axm_int_add(i64 %ld47, i64 %call48)
  %ld50 = load double, ptr %a34
  %bin51 = fmul double %ld50, 0.5
  store i64 %call49, ptr %a33
  store double %bin51, ptr %a34
  br label %loop_header35
ifend45:
  %ld52 = load double, ptr %a42
  store double %ld52, ptr %a53
  br label %loop_exit54
loop_exit54:
  %ld55 = load double, ptr %a53
  store double %ld55, ptr %a6
  br label %ifend9
}


define internal double @axm_fn_f16_decode(i16 %p0) {
entry:
  %a103 = alloca double
  %a101 = alloca double
  %a81 = alloca double
  %a64 = alloca double
  %a52 = alloca double
  %a51 = alloca i64
  %a43 = alloca i64
  %a39 = alloca double
  %a38 = alloca i64
  %a29 = alloca i64
  %a24 = alloca i1
  %a19 = alloca i64
  %a10 = alloca i64
  %a5 = alloca i64
  %a1 = alloca i16
  store i16 %p0, ptr %a1
  %ld2 = load i16, ptr %a1
  %cast3 = zext i16 %ld2 to i64
  %call4 = call i64 @axm_int_from_i64(i64 %cast3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i32 @axm_int_cmp(i64 %ld6, i64 %call7)
  %cmp9 = icmp eq i32 %call8, 0
  br i1 %cmp9, label %then11, label %else12
then11:
  %ld14 = load i64, ptr %a5
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_22)
  %call16 = call i64 @axm_int_add(i64 %ld14, i64 %call15)
  store i64 %call16, ptr %a10
  br label %ifend13
else12:
  %ld17 = load i64, ptr %a5
  store i64 %ld17, ptr %a10
  br label %ifend13
ifend13:
  %ld18 = load i64, ptr %a10
  store i64 %ld18, ptr %a19
  %ld20 = load i64, ptr %a19
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call22 = call i32 @axm_int_cmp(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i32 %call22, 0
  store i1 %cmp23, ptr %a24
  %ld25 = load i64, ptr %a19
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call27 = call i32 @axm_int_cmp(i64 %ld25, i64 %call26)
  %cmp28 = icmp ne i32 %call27, 0
  br i1 %cmp28, label %then30, label %else31
then30:
  %ld33 = load i64, ptr %a19
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_23)
  %call35 = call i64 @axm_int_sub(i64 %ld33, i64 %call34)
  store i64 %call35, ptr %a29
  br label %ifend32
else31:
  %ld36 = load i64, ptr %a19
  store i64 %ld36, ptr %a29
  br label %ifend32
ifend32:
  %ld37 = load i64, ptr %a29
  store i64 %ld37, ptr %a38
  store double 0.0, ptr %a39
  %ld40 = load i64, ptr %a38
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_24)
  %call42 = call i64 @axm_int_div(i64 %ld40, i64 %call41)
  store i64 %call42, ptr %a43
  %ld44 = load i64, ptr %a38
  %ld45 = load i64, ptr %a38
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_24)
  %call47 = call i64 @axm_int_div(i64 %ld45, i64 %call46)
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_24)
  %call49 = call i64 @axm_int_mul(i64 %call47, i64 %call48)
  %call50 = call i64 @axm_int_sub(i64 %ld44, i64 %call49)
  store i64 %call50, ptr %a51
  %ld54 = load i64, ptr %a43
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_25)
  %call56 = call i64 @axm_int_eq(i64 %ld54, i64 %call55)
  %cmp57 = icmp ne i64 %call56, 0
  br i1 %cmp57, label %cond_then58, label %cond_next59
cond_end53:
  %ld100 = load double, ptr %a52
  store double %ld100, ptr %a101
  %ld102 = load i1, ptr %a24
  br i1 %ld102, label %then104, label %else105
cond_then58:
  %ld60 = load i64, ptr %a51
  %call61 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call62 = call i64 @axm_int_eq(i64 %ld60, i64 %call61)
  %cmp63 = icmp ne i64 %call62, 0
  br i1 %cmp63, label %then65, label %else66
cond_next59:
  %ld71 = load i64, ptr %a43
  %call72 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call73 = call i64 @axm_int_eq(i64 %ld71, i64 %call72)
  %cmp74 = icmp ne i64 %call73, 0
  br i1 %cmp74, label %cond_then75, label %cond_next76
then65:
  %bin68 = fdiv double 1.0, 0.0
  store double %bin68, ptr %a64
  br label %ifend67
else66:
  %bin69 = fdiv double 0.0, 0.0
  store double %bin69, ptr %a64
  br label %ifend67
ifend67:
  %ld70 = load double, ptr %a64
  store double %ld70, ptr %a52
  br label %cond_end53
cond_then75:
  %ld77 = load i64, ptr %a51
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call79 = call i64 @axm_int_eq(i64 %ld77, i64 %call78)
  %cmp80 = icmp ne i64 %call79, 0
  br i1 %cmp80, label %then82, label %else83
cond_next76:
  %ld91 = load i64, ptr %a51
  %call92 = call double @axm_int_to_f64(i64 %ld91)
  %bin93 = fdiv double %call92, 1024.0
  %bin94 = fadd double 1.0, %bin93
  %ld95 = load i64, ptr %a43
  %call96 = call i64 @axm_int_from_str(ptr @axm_str_27)
  %call97 = call i64 @axm_int_sub(i64 %ld95, i64 %call96)
  %call98 = call double @axm_fn_tensor_f16_pow2(i64 %call97)
  %bin99 = fmul double %bin94, %call98
  store double %bin99, ptr %a52
  br label %cond_end53
then82:
  store double 0.0, ptr %a81
  br label %ifend84
else83:
  %ld85 = load i64, ptr %a51
  %call86 = call double @axm_int_to_f64(i64 %ld85)
  %call87 = call i64 @axm_int_from_str(ptr @axm_str_26)
  %call88 = call double @axm_fn_tensor_f16_pow2(i64 %call87)
  %bin89 = fmul double %call86, %call88
  store double %bin89, ptr %a81
  br label %ifend84
ifend84:
  %ld90 = load double, ptr %a81
  store double %ld90, ptr %a52
  br label %cond_end53
then104:
  %ld107 = load double, ptr %a101
  %bin108 = fmul double -1.0, %ld107
  store double %bin108, ptr %a103
  br label %ifend106
else105:
  %ld109 = load double, ptr %a101
  store double %ld109, ptr %a103
  br label %ifend106
ifend106:
  %ld110 = load double, ptr %a103
  ret double %ld110
}


define internal i16 @axm_fn_f16_encode(double %p0) {
entry:
  %a104 = alloca i64
  %a99 = alloca i64
  %a94 = alloca double
  %a88 = alloca ptr
  %a71 = alloca i16
  %a50 = alloca i16
  %a49 = alloca i64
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
  %ld117 = load i16, ptr %a10
  ret i16 %ld117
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
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_23)
  store i64 %call46, ptr %a42
  br label %ifend45
else44:
  %call47 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call47, ptr %a42
  br label %ifend45
ifend45:
  %ld48 = load i64, ptr %a42
  store i64 %ld48, ptr %a49
  %ld52 = load double, ptr %a40
  %cmp53 = fcmp oge double %ld52, 65520.0
  br i1 %cmp53, label %cond_then54, label %cond_next55
cond_end51:
  %ld116 = load i16, ptr %a50
  store i16 %ld116, ptr %a10
  br label %ifend13
cond_then54:
  %ld56 = load i64, ptr %a49
  %call57 = call i64 @axm_int_from_str(ptr @axm_str_28)
  %call58 = call i64 @axm_int_add(i64 %ld56, i64 %call57)
  %call59 = call i64 @axm_int_to_fixed(i64 %call58, i64 16, i64 1)
  %cast60 = trunc i64 %call59 to i16
  store i16 %cast60, ptr %a50
  br label %cond_end51
cond_next55:
  %ld61 = load double, ptr %a40
  %cmp62 = fcmp olt double %ld61, 6.103515625E-05
  br i1 %cmp62, label %cond_then63, label %cond_next64
cond_then63:
  %ld65 = load double, ptr %a40
  %cast66 = bitcast double %ld65 to i64
  %cast67 = bitcast double 0.0 to i64
  %cast68 = bitcast i64 %cast66 to double
  %cast69 = bitcast i64 %cast67 to double
  %cmp70 = fcmp oeq double %cast68, %cast69
  br i1 %cmp70, label %then72, label %else73
cond_next64:
  %ld86 = load double, ptr %a40
  %call87 = call ptr @axm_fn_tensor_f16_normalize(double %ld86)
  store ptr %call87, ptr %a88
  %ld89 = load ptr, ptr %a88
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call91 = call i64 @axm_int_to_index(i64 %call90)
  %call92 = call i64 @axm_tuple_get(ptr %ld89, i64 0)
  %cast93 = bitcast i64 %call92 to double
  store double %cast93, ptr %a94
  %ld95 = load ptr, ptr %a88
  %call96 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call97 = call i64 @axm_int_to_index(i64 %call96)
  %call98 = call i64 @axm_tuple_get(ptr %ld95, i64 1)
  store i64 %call98, ptr %a99
  %ld100 = load double, ptr %a94
  %bin101 = fsub double %ld100, 1.0
  %bin102 = fmul double %bin101, 1024.0
  %call103 = call i64 @axm_fn_tensor_f16_round_even(double %bin102)
  store i64 %call103, ptr %a104
  %ld105 = load i64, ptr %a49
  %ld106 = load i64, ptr %a99
  %call107 = call i64 @axm_int_from_str(ptr @axm_str_27)
  %call108 = call i64 @axm_int_add(i64 %ld106, i64 %call107)
  %call109 = call i64 @axm_int_from_str(ptr @axm_str_24)
  %call110 = call i64 @axm_int_mul(i64 %call108, i64 %call109)
  %ld111 = load i64, ptr %a104
  %call112 = call i64 @axm_int_add(i64 %ld105, i64 %call110)
  %call113 = call i64 @axm_int_add(i64 %call112, i64 %ld111)
  %call114 = call i64 @axm_int_to_fixed(i64 %call113, i64 16, i64 1)
  %cast115 = trunc i64 %call114 to i16
  store i16 %cast115, ptr %a50
  br label %cond_end51
then72:
  %ld75 = load i64, ptr %a49
  %call76 = call i64 @axm_int_to_fixed(i64 %ld75, i64 16, i64 1)
  %cast77 = trunc i64 %call76 to i16
  store i16 %cast77, ptr %a71
  br label %ifend74
else73:
  %ld78 = load i64, ptr %a49
  %ld79 = load double, ptr %a40
  %bin80 = fmul double %ld79, 16777216.0
  %call81 = call i64 @axm_fn_tensor_f16_round_even(double %bin80)
  %call82 = call i64 @axm_int_add(i64 %ld78, i64 %call81)
  %call83 = call i64 @axm_int_to_fixed(i64 %call82, i64 16, i64 1)
  %cast84 = trunc i64 %call83 to i16
  store i16 %cast84, ptr %a71
  br label %ifend74
ifend74:
  %ld85 = load i16, ptr %a71
  store i16 %ld85, ptr %a50
  br label %cond_end51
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  %call10 = call i64 @axm_int_eq(i64 %ld6, i64 %call9)
  %cmp11 = icmp ne i64 %call10, 0
  %bin12 = xor i1 %cmp11, true
  br i1 %bin12, label %when_then13, label %when_end14
when_then13:
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %ld18 = load i64, ptr %a5
  %call19 = call ptr @axm_vec_new(i64 0)
  %call20 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call20, i64 %call17)
  %call21 = call ptr @axm_sb_finish(ptr %call20)
  %cast22 = ptrtoint ptr %call21 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast22)
  %call23 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call23, i64 %ld18)
  %call24 = call ptr @axm_sb_finish(ptr %call23)
  %cast25 = ptrtoint ptr %call24 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast25)
  %call26 = call ptr @axm_fmt(ptr @axm_str_29, ptr %call19)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call26)
  unreachable
when_end14:
  %ld27 = load ptr, ptr %a1
  %call28 = call ptr @axm_fn_tensor_shape_copy(ptr %ld27)
  %ld29 = load ptr, ptr %a2
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld31 = load ptr, ptr %a2
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %call34 = call i64 @axm_int_to_index(i64 %call30)
  %call35 = call i64 @axm_int_to_index(i64 %call33)
  %call36 = call ptr @axm_vec_slice(ptr %ld29, i64 %call34, i64 %call35)
  %call37 = call ptr @axm_tuple_new(i64 2)
  %cast38 = ptrtoint ptr %call28 to i64
  call void @axm_tuple_set(ptr %call37, i64 0, i64 %cast38)
  %cast39 = ptrtoint ptr %call36 to i64
  call void @axm_tuple_set(ptr %call37, i64 1, i64 %cast39)
  ret ptr %call37
}


define internal ptr @axm_fn_tensor_f16_zeros(ptr %p0) {
entry:
  %a9 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = sext i16 0 to i64
  %call7 = call i64 @axm_int_to_i64(i64 %ld5)
  %call8 = call ptr @axm_vec_fill(i64 %call7, i64 %cast6)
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


define internal ptr @axm_fn_tensor_f16_ones(ptr %p0) {
entry:
  %a9 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = sext i16 15360 to i64
  %call7 = call i64 @axm_int_to_i64(i64 %ld5)
  %call8 = call ptr @axm_vec_fill(i64 %call7, i64 %cast6)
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


define internal ptr @axm_fn_tensor_f16_full(ptr %p0, i16 %p1) {
entry:
  %a11 = alloca ptr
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
  %call9 = call i64 @axm_int_to_i64(i64 %ld6)
  %call10 = call ptr @axm_vec_fill(i64 %call9, i64 %cast8)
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
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  call void @axm_vec_push(ptr %call2, i64 %call5)
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_to_index(i64 %call7)
  %call12 = call i64 @axm_int_to_index(i64 %call10)
  %call13 = call ptr @axm_vec_slice(ptr %ld6, i64 %call11, i64 %call12)
  %call14 = call ptr @axm_tuple_new(i64 2)
  %cast15 = ptrtoint ptr %call2 to i64
  call void @axm_tuple_set(ptr %call14, i64 0, i64 %cast15)
  %cast16 = ptrtoint ptr %call13 to i64
  call void @axm_tuple_set(ptr %call14, i64 1, i64 %cast16)
  ret ptr %call14
}


define internal ptr @axm_fn_tensor_f16_eye(i64 %p0) {
entry:
  %a30 = alloca i64
  %a22 = alloca i64
  %a20 = alloca ptr
  %a14 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call i32 @axm_int_cmp(i64 %ld2, i64 %call3)
  %cmp5 = icmp eq i32 %call4, 0
  br i1 %cmp5, label %when_then6, label %when_end7
when_then6:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_30)
  unreachable
when_end7:
  %ld8 = load i64, ptr %a1
  %ld9 = load i64, ptr %a1
  %call10 = call i64 @axm_int_mul(i64 %ld8, i64 %ld9)
  %cast11 = sext i16 0 to i64
  %call12 = call i64 @axm_int_to_i64(i64 %call10)
  %call13 = call ptr @axm_vec_fill(i64 %call12, i64 %cast11)
  store ptr %call13, ptr %a14
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld16 = load i64, ptr %a1
  %call17 = call i64 @axm_int_from_i64(i64 0)
  %call18 = call i64 @axm_int_from_i64(i64 1)
  %call19 = call ptr @axm_range(i64 %call15, i64 %ld16, i64 %call18)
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
  %ld31 = load ptr, ptr %a14
  %ld32 = load i64, ptr %a30
  %ld33 = load i64, ptr %a1
  %call34 = call i64 @axm_int_mul(i64 %ld32, i64 %ld33)
  %ld35 = load i64, ptr %a30
  %call36 = call i64 @axm_int_add(i64 %call34, i64 %ld35)
  %call37 = call i64 @axm_int_to_index(i64 %call36)
  %cast38 = sext i16 15360 to i64
  call void @axm_vec_set(ptr %ld31, i64 %call37, i64 %cast38)
  %ld39 = load i64, ptr %a22
  %bin40 = add i64 %ld39, 1
  store i64 %bin40, ptr %a22
  br label %iter_hdr23
iter_exit25:
  %call41 = call ptr @axm_vec_new(i64 0)
  %ld42 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call41, i64 %ld42)
  %ld43 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call41, i64 %ld43)
  %ld44 = load ptr, ptr %a14
  %call45 = call ptr @axm_tuple_new(i64 2)
  %cast46 = ptrtoint ptr %call41 to i64
  call void @axm_tuple_set(ptr %call45, i64 0, i64 %cast46)
  %cast47 = ptrtoint ptr %ld44 to i64
  call void @axm_tuple_set(ptr %call45, i64 1, i64 %cast47)
  ret ptr %call45
}


define internal ptr @axm_fn_tensor_f16_arange(double %p0, double %p1, double %p2) {
entry:
  %a83 = alloca ptr
  %a67 = alloca double
  %a58 = alloca ptr
  %a56 = alloca i1
  %a45 = alloca i1
  %a33 = alloca i1
  %a31 = alloca i1
  %a29 = alloca i64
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
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_31)
  unreachable
when_end25:
  %ld26 = load double, ptr %a7
  store double %ld26, ptr %a27
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call28, ptr %a29
  br label %loop_header30
loop_header30:
  %ld35 = load double, ptr %a15
  %cmp36 = fcmp ogt double %ld35, 0.0
  br i1 %cmp36, label %logic_next37, label %logic_short38
logic_end32:
  %ld55 = load i1, ptr %a31
  store i1 %ld55, ptr %a56
  %ld57 = load i1, ptr %a56
  br i1 %ld57, label %then59, label %else60
logic_end34:
  %ld42 = load i1, ptr %a33
  br i1 %ld42, label %logic_short44, label %logic_next43
logic_next37:
  %ld39 = load double, ptr %a27
  %ld40 = load double, ptr %a11
  %cmp41 = fcmp olt double %ld39, %ld40
  store i1 %cmp41, ptr %a33
  br label %logic_end34
logic_short38:
  store i1 false, ptr %a33
  br label %logic_end34
logic_next43:
  %ld47 = load double, ptr %a15
  %cmp48 = fcmp olt double %ld47, 0.0
  br i1 %cmp48, label %logic_next49, label %logic_short50
logic_short44:
  store i1 true, ptr %a31
  br label %logic_end32
logic_end46:
  %ld54 = load i1, ptr %a45
  store i1 %ld54, ptr %a31
  br label %logic_end32
logic_next49:
  %ld51 = load double, ptr %a27
  %ld52 = load double, ptr %a11
  %cmp53 = fcmp ogt double %ld51, %ld52
  store i1 %cmp53, ptr %a45
  br label %logic_end46
logic_short50:
  store i1 false, ptr %a45
  br label %logic_end46
then59:
  %ld62 = load double, ptr %a27
  %ld63 = load double, ptr %a15
  %bin64 = fadd double %ld62, %ld63
  %call65 = call i16 @axm_fn_f16_encode(double %bin64)
  %call66 = call double @axm_fn_f16_decode(i16 %call65)
  store double %call66, ptr %a67
  %ld68 = load ptr, ptr %a17
  %ld69 = load double, ptr %a27
  %call70 = call i16 @axm_fn_f16_encode(double %ld69)
  %cast71 = sext i16 %call70 to i64
  call void @axm_vec_push(ptr %ld68, i64 %cast71)
  %ld72 = load double, ptr %a67
  %ld73 = load i64, ptr %a29
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call75 = call i64 @axm_int_add(i64 %ld73, i64 %call74)
  store double %ld72, ptr %a27
  store i64 %call75, ptr %a29
  br label %loop_header30
else60:
  %call76 = call ptr @axm_vec_new(i64 0)
  %ld77 = load i64, ptr %a29
  call void @axm_vec_push(ptr %call76, i64 %ld77)
  %ld78 = load ptr, ptr %a17
  %call79 = call ptr @axm_tuple_new(i64 2)
  %cast80 = ptrtoint ptr %call76 to i64
  call void @axm_tuple_set(ptr %call79, i64 0, i64 %cast80)
  %cast81 = ptrtoint ptr %ld78 to i64
  call void @axm_tuple_set(ptr %call79, i64 1, i64 %cast81)
  store ptr %call79, ptr %a58
  br label %ifend61
ifend61:
  %ld82 = load ptr, ptr %a58
  store ptr %ld82, ptr %a83
  br label %loop_exit84
loop_exit84:
  %ld85 = load ptr, ptr %a83
  ret ptr %ld85
}


define internal ptr @axm_fn_tensor_f16_from_rows(ptr %p0) {
entry:
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a45 = alloca ptr
  %a39 = alloca i64
  %a31 = alloca i64
  %a29 = alloca ptr
  %a23 = alloca ptr
  %a21 = alloca i64
  %a13 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %call4 = call i64 @axm_int_from_i64(i64 %call3)
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call i64 @axm_int_eq(i64 %call4, i64 %call5)
  %cmp7 = icmp ne i64 %call6, 0
  br i1 %cmp7, label %when_then8, label %when_end9
when_then8:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_32)
  unreachable
when_end9:
  %ld10 = load ptr, ptr %a1
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load ptr, ptr %a1
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i64 @axm_int_to_index(i64 %call15)
  %call17 = call i64 @axm_vec_at(ptr %ld14, i64 %call16)
  %cast18 = inttoptr i64 %call17 to ptr
  %call19 = call i64 @axm_vec_len(ptr %cast18)
  %call20 = call i64 @axm_int_from_i64(i64 %call19)
  store i64 %call20, ptr %a21
  %call22 = call ptr @axm_vec_new(i64 0)
  store ptr %call22, ptr %a23
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld25 = load i64, ptr %a13
  %call26 = call i64 @axm_int_from_i64(i64 0)
  %call27 = call i64 @axm_int_from_i64(i64 1)
  %call28 = call ptr @axm_range(i64 %call24, i64 %ld25, i64 %call27)
  store ptr %call28, ptr %a29
  %call30 = call i64 @axm_vec_len(ptr %call28)
  store i64 0, ptr %a31
  br label %iter_hdr32
iter_hdr32:
  %ld35 = load i64, ptr %a31
  %cmp36 = icmp slt i64 %ld35, %call30
  br i1 %cmp36, label %iter_body33, label %iter_exit34
iter_body33:
  %ld37 = load ptr, ptr %a29
  %call38 = call i64 @axm_vec_at(ptr %ld37, i64 %ld35)
  store i64 %call38, ptr %a39
  %ld40 = load ptr, ptr %a1
  %ld41 = load i64, ptr %a39
  %call42 = call i64 @axm_int_to_index(i64 %ld41)
  %call43 = call i64 @axm_vec_at(ptr %ld40, i64 %call42)
  %cast44 = inttoptr i64 %call43 to ptr
  store ptr %cast44, ptr %a45
  %ld46 = load ptr, ptr %a45
  %call47 = call i64 @axm_vec_len(ptr %ld46)
  %call48 = call i64 @axm_int_from_i64(i64 %call47)
  %ld49 = load i64, ptr %a21
  %call50 = call i64 @axm_int_eq(i64 %call48, i64 %ld49)
  %cmp51 = icmp ne i64 %call50, 0
  %bin52 = xor i1 %cmp51, true
  br i1 %bin52, label %when_then53, label %when_end54
iter_exit34:
  %call82 = call ptr @axm_vec_new(i64 0)
  %ld83 = load i64, ptr %a13
  call void @axm_vec_push(ptr %call82, i64 %ld83)
  %ld84 = load i64, ptr %a21
  call void @axm_vec_push(ptr %call82, i64 %ld84)
  %ld85 = load ptr, ptr %a23
  %call86 = call ptr @axm_tuple_new(i64 2)
  %cast87 = ptrtoint ptr %call82 to i64
  call void @axm_tuple_set(ptr %call86, i64 0, i64 %cast87)
  %cast88 = ptrtoint ptr %ld85 to i64
  call void @axm_tuple_set(ptr %call86, i64 1, i64 %cast88)
  ret ptr %call86
when_then53:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_33)
  unreachable
when_end54:
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld56 = load i64, ptr %a21
  %call57 = call i64 @axm_int_from_i64(i64 0)
  %call58 = call i64 @axm_int_from_i64(i64 1)
  %call59 = call ptr @axm_range(i64 %call55, i64 %ld56, i64 %call58)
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
  %ld71 = load ptr, ptr %a23
  %ld72 = load ptr, ptr %a45
  %ld73 = load i64, ptr %a70
  %call74 = call i64 @axm_int_to_index(i64 %ld73)
  %call75 = call i64 @axm_vec_at(ptr %ld72, i64 %call74)
  %cast76 = trunc i64 %call75 to i16
  %cast77 = sext i16 %cast76 to i64
  call void @axm_vec_push(ptr %ld71, i64 %cast77)
  %ld78 = load i64, ptr %a62
  %bin79 = add i64 %ld78, 1
  store i64 %bin79, ptr %a62
  br label %iter_hdr63
iter_exit65:
  %ld80 = load i64, ptr %a31
  %bin81 = add i64 %ld80, 1
  store i64 %bin81, ptr %a31
  br label %iter_hdr32
}


define internal ptr @axm_fn_tensor_f16_binary(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a114 = alloca ptr
  %a95 = alloca i64
  %a89 = alloca i64
  %a75 = alloca ptr
  %a69 = alloca i64
  %a67 = alloca ptr
  %a51 = alloca ptr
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
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call42 = call i32 @axm_int_cmp(i64 %ld40, i64 %call41)
  %cmp43 = icmp eq i32 %call42, 2
  br i1 %cmp43, label %logic_next44, label %logic_short45
logic_end39:
  %ld50 = load i1, ptr %a38
  br i1 %ld50, label %then52, label %else53
logic_next44:
  %ld46 = load ptr, ptr %a23
  %call47 = call i64 @axm_vec_len(ptr %ld46)
  %call48 = call i64 @axm_int_from_i64(i64 %call47)
  %call49 = call i1 @axm_fn_tensor_cuda_binary_selected(i64 %call48)
  store i1 %call49, ptr %a38
  br label %logic_end39
logic_short45:
  store i1 false, ptr %a38
  br label %logic_end39
then52:
  %ld55 = load ptr, ptr %a23
  %ld56 = load i64, ptr %a3
  %ld57 = load ptr, ptr %a15
  %ld58 = load ptr, ptr %a19
  %ld59 = load ptr, ptr %a23
  %ld60 = load ptr, ptr %a27
  %ld61 = load ptr, ptr %a31
  %call62 = call ptr @axm_fn_cuda_f16_binary(i64 %ld56, ptr %ld57, ptr %ld58, ptr %ld59, ptr %ld60, ptr %ld61)
  %call63 = call ptr @axm_tuple_new(i64 2)
  %cast64 = ptrtoint ptr %ld55 to i64
  call void @axm_tuple_set(ptr %call63, i64 0, i64 %cast64)
  %cast65 = ptrtoint ptr %call62 to i64
  call void @axm_tuple_set(ptr %call63, i64 1, i64 %cast65)
  store ptr %call63, ptr %a51
  br label %ifend54
else53:
  %call66 = call ptr @axm_vec_new(i64 0)
  store ptr %call66, ptr %a67
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call68, ptr %a69
  br label %loop_header70
ifend54:
  %ld117 = load ptr, ptr %a51
  ret ptr %ld117
loop_header70:
  %ld71 = load i64, ptr %a69
  %ld72 = load i64, ptr %a37
  %call73 = call i64 @axm_int_eq(i64 %ld71, i64 %ld72)
  %cmp74 = icmp ne i64 %call73, 0
  br i1 %cmp74, label %then76, label %else77
then76:
  %ld79 = load ptr, ptr %a23
  %ld80 = load ptr, ptr %a67
  %call81 = call ptr @axm_tuple_new(i64 2)
  %cast82 = ptrtoint ptr %ld79 to i64
  call void @axm_tuple_set(ptr %call81, i64 0, i64 %cast82)
  %cast83 = ptrtoint ptr %ld80 to i64
  call void @axm_tuple_set(ptr %call81, i64 1, i64 %cast83)
  store ptr %call81, ptr %a75
  br label %ifend78
else77:
  %ld84 = load ptr, ptr %a27
  %ld85 = load ptr, ptr %a23
  %ld86 = load ptr, ptr %a34
  %ld87 = load i64, ptr %a69
  %call88 = call i64 @axm_fn_tensor_flat_offset(ptr %ld84, ptr %ld85, ptr %ld86, i64 %ld87)
  store i64 %call88, ptr %a89
  %ld90 = load ptr, ptr %a31
  %ld91 = load ptr, ptr %a23
  %ld92 = load ptr, ptr %a34
  %ld93 = load i64, ptr %a69
  %call94 = call i64 @axm_fn_tensor_flat_offset(ptr %ld90, ptr %ld91, ptr %ld92, i64 %ld93)
  store i64 %call94, ptr %a95
  %ld96 = load ptr, ptr %a67
  %ld97 = load i64, ptr %a3
  %ld98 = load ptr, ptr %a15
  %ld99 = load i64, ptr %a89
  %call100 = call i64 @axm_int_to_index(i64 %ld99)
  %call101 = call i64 @axm_vec_at(ptr %ld98, i64 %call100)
  %cast102 = trunc i64 %call101 to i16
  %ld103 = load ptr, ptr %a19
  %ld104 = load i64, ptr %a95
  %call105 = call i64 @axm_int_to_index(i64 %ld104)
  %call106 = call i64 @axm_vec_at(ptr %ld103, i64 %call105)
  %cast107 = trunc i64 %call106 to i16
  %call108 = call i16 @axm_fn_tensor_f16_bin_apply(i64 %ld97, i16 %cast102, i16 %cast107)
  %cast109 = sext i16 %call108 to i64
  call void @axm_vec_push(ptr %ld96, i64 %cast109)
  %ld110 = load i64, ptr %a69
  %call111 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call112 = call i64 @axm_int_add(i64 %ld110, i64 %call111)
  store i64 %call112, ptr %a69
  br label %loop_header70
ifend78:
  %ld113 = load ptr, ptr %a75
  store ptr %ld113, ptr %a114
  br label %loop_exit115
loop_exit115:
  %ld116 = load ptr, ptr %a114
  store ptr %ld116, ptr %a51
  br label %ifend54
}


define internal ptr @axm_fn_tensor_f16_unary(ptr %p0, i64 %p1) {
entry:
  %a71 = alloca ptr
  %a61 = alloca i16
  %a44 = alloca ptr
  %a38 = alloca i64
  %a36 = alloca ptr
  %a21 = alloca ptr
  %a11 = alloca i1
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld13 = load i64, ptr %a10
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call15 = call i32 @axm_int_cmp(i64 %ld13, i64 %call14)
  %cmp16 = icmp eq i32 %call15, 2
  br i1 %cmp16, label %logic_next17, label %logic_short18
logic_end12:
  %ld20 = load i1, ptr %a11
  br i1 %ld20, label %then22, label %else23
logic_next17:
  %call19 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call19, ptr %a11
  br label %logic_end12
logic_short18:
  store i1 false, ptr %a11
  br label %logic_end12
then22:
  %ld25 = load ptr, ptr %a1
  %call26 = call i64 @axm_tuple_get(ptr %ld25, i64 0)
  %cast27 = inttoptr i64 %call26 to ptr
  %call28 = call ptr @axm_fn_tensor_shape_copy(ptr %cast27)
  %ld29 = load i64, ptr %a2
  %ld30 = load ptr, ptr %a6
  %call31 = call ptr @axm_fn_cuda_f16_unary(i64 %ld29, ptr %ld30)
  %call32 = call ptr @axm_tuple_new(i64 2)
  %cast33 = ptrtoint ptr %call28 to i64
  call void @axm_tuple_set(ptr %call32, i64 0, i64 %cast33)
  %cast34 = ptrtoint ptr %call31 to i64
  call void @axm_tuple_set(ptr %call32, i64 1, i64 %cast34)
  store ptr %call32, ptr %a21
  br label %ifend24
else23:
  %call35 = call ptr @axm_vec_new(i64 0)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call37, ptr %a38
  br label %loop_header39
ifend24:
  %ld74 = load ptr, ptr %a21
  ret ptr %ld74
loop_header39:
  %ld40 = load i64, ptr %a38
  %ld41 = load i64, ptr %a10
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %ld41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
then45:
  %ld48 = load ptr, ptr %a1
  %call49 = call i64 @axm_tuple_get(ptr %ld48, i64 0)
  %cast50 = inttoptr i64 %call49 to ptr
  %call51 = call ptr @axm_fn_tensor_shape_copy(ptr %cast50)
  %ld52 = load ptr, ptr %a36
  %call53 = call ptr @axm_tuple_new(i64 2)
  %cast54 = ptrtoint ptr %call51 to i64
  call void @axm_tuple_set(ptr %call53, i64 0, i64 %cast54)
  %cast55 = ptrtoint ptr %ld52 to i64
  call void @axm_tuple_set(ptr %call53, i64 1, i64 %cast55)
  store ptr %call53, ptr %a44
  br label %ifend47
else46:
  %ld56 = load ptr, ptr %a6
  %ld57 = load i64, ptr %a38
  %call58 = call i64 @axm_int_to_index(i64 %ld57)
  %call59 = call i64 @axm_vec_at(ptr %ld56, i64 %call58)
  %cast60 = trunc i64 %call59 to i16
  store i16 %cast60, ptr %a61
  %ld62 = load ptr, ptr %a36
  %ld63 = load i64, ptr %a2
  %ld64 = load i16, ptr %a61
  %call65 = call i16 @axm_fn_tensor_f16_un_apply(i64 %ld63, i16 %ld64)
  %cast66 = sext i16 %call65 to i64
  call void @axm_vec_push(ptr %ld62, i64 %cast66)
  %ld67 = load i64, ptr %a38
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call69 = call i64 @axm_int_add(i64 %ld67, i64 %call68)
  store i64 %call69, ptr %a38
  br label %loop_header39
ifend47:
  %ld70 = load ptr, ptr %a44
  store ptr %ld70, ptr %a71
  br label %loop_exit72
loop_exit72:
  %ld73 = load ptr, ptr %a71
  store ptr %ld73, ptr %a21
  br label %ifend24
}


define internal ptr @axm_fn_tensor_f16_matmul(ptr %p0, ptr %p1) {
entry:
  %a170 = alloca float
  %a167 = alloca float
  %a133 = alloca float
  %a127 = alloca float
  %a126 = alloca i64
  %a124 = alloca i64
  %a116 = alloca i64
  %a114 = alloca ptr
  %a108 = alloca i64
  %a100 = alloca i64
  %a98 = alloca ptr
  %a92 = alloca ptr
  %a75 = alloca ptr
  %a73 = alloca ptr
  %a69 = alloca ptr
  %a48 = alloca i64
  %a43 = alloca i64
  %a38 = alloca i64
  %a33 = alloca i64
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
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %call14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_34)
  unreachable
when_end19:
  %ld20 = load ptr, ptr %a10
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  %call22 = call i64 @axm_int_from_i64(i64 %call21)
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call24 = call i64 @axm_int_eq(i64 %call22, i64 %call23)
  %cmp25 = icmp ne i64 %call24, 0
  %bin26 = xor i1 %cmp25, true
  br i1 %bin26, label %when_then27, label %when_end28
when_then27:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_35)
  unreachable
when_end28:
  %ld29 = load ptr, ptr %a6
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call31 = call i64 @axm_int_to_index(i64 %call30)
  %call32 = call i64 @axm_vec_at(ptr %ld29, i64 %call31)
  store i64 %call32, ptr %a33
  %ld34 = load ptr, ptr %a6
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call36 = call i64 @axm_int_to_index(i64 %call35)
  %call37 = call i64 @axm_vec_at(ptr %ld34, i64 %call36)
  store i64 %call37, ptr %a38
  %ld39 = load ptr, ptr %a10
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i64 @axm_int_to_index(i64 %call40)
  %call42 = call i64 @axm_vec_at(ptr %ld39, i64 %call41)
  store i64 %call42, ptr %a43
  %ld44 = load ptr, ptr %a10
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call46 = call i64 @axm_int_to_index(i64 %call45)
  %call47 = call i64 @axm_vec_at(ptr %ld44, i64 %call46)
  store i64 %call47, ptr %a48
  %ld49 = load i64, ptr %a38
  %ld50 = load i64, ptr %a43
  %call51 = call i64 @axm_int_eq(i64 %ld49, i64 %ld50)
  %cmp52 = icmp ne i64 %call51, 0
  %bin53 = xor i1 %cmp52, true
  br i1 %bin53, label %when_then54, label %when_end55
when_then54:
  %ld56 = load i64, ptr %a38
  %ld57 = load i64, ptr %a43
  %call58 = call ptr @axm_vec_new(i64 0)
  %call59 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call59, i64 %ld56)
  %call60 = call ptr @axm_sb_finish(ptr %call59)
  %cast61 = ptrtoint ptr %call60 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast61)
  %call62 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call62, i64 %ld57)
  %call63 = call ptr @axm_sb_finish(ptr %call62)
  %cast64 = ptrtoint ptr %call63 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast64)
  %call65 = call ptr @axm_fmt(ptr @axm_str_36, ptr %call58)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call65)
  unreachable
when_end55:
  %ld66 = load ptr, ptr %a1
  %call67 = call i64 @axm_tuple_get(ptr %ld66, i64 1)
  %cast68 = inttoptr i64 %call67 to ptr
  store ptr %cast68, ptr %a69
  %ld70 = load ptr, ptr %a2
  %call71 = call i64 @axm_tuple_get(ptr %ld70, i64 1)
  %cast72 = inttoptr i64 %call71 to ptr
  store ptr %cast72, ptr %a73
  %call74 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call74, label %then76, label %else77
then76:
  %call79 = call ptr @axm_vec_new(i64 0)
  %ld80 = load i64, ptr %a33
  call void @axm_vec_push(ptr %call79, i64 %ld80)
  %ld81 = load i64, ptr %a48
  call void @axm_vec_push(ptr %call79, i64 %ld81)
  %ld82 = load ptr, ptr %a69
  %ld83 = load ptr, ptr %a73
  %ld84 = load i64, ptr %a33
  %ld85 = load i64, ptr %a48
  %ld86 = load i64, ptr %a38
  %call87 = call ptr @axm_fn_cuda_f16_matmul(ptr %ld82, ptr %ld83, i64 %ld84, i64 %ld85, i64 %ld86)
  %call88 = call ptr @axm_tuple_new(i64 2)
  %cast89 = ptrtoint ptr %call79 to i64
  call void @axm_tuple_set(ptr %call88, i64 0, i64 %cast89)
  %cast90 = ptrtoint ptr %call87 to i64
  call void @axm_tuple_set(ptr %call88, i64 1, i64 %cast90)
  store ptr %call88, ptr %a75
  br label %ifend78
else77:
  %call91 = call ptr @axm_vec_new(i64 0)
  store ptr %call91, ptr %a92
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld94 = load i64, ptr %a33
  %call95 = call i64 @axm_int_from_i64(i64 0)
  %call96 = call i64 @axm_int_from_i64(i64 1)
  %call97 = call ptr @axm_range(i64 %call93, i64 %ld94, i64 %call96)
  store ptr %call97, ptr %a98
  %call99 = call i64 @axm_vec_len(ptr %call97)
  store i64 0, ptr %a100
  br label %iter_hdr101
ifend78:
  %ld187 = load ptr, ptr %a75
  ret ptr %ld187
iter_hdr101:
  %ld104 = load i64, ptr %a100
  %cmp105 = icmp slt i64 %ld104, %call99
  br i1 %cmp105, label %iter_body102, label %iter_exit103
iter_body102:
  %ld106 = load ptr, ptr %a98
  %call107 = call i64 @axm_vec_at(ptr %ld106, i64 %ld104)
  store i64 %call107, ptr %a108
  %call109 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld110 = load i64, ptr %a48
  %call111 = call i64 @axm_int_from_i64(i64 0)
  %call112 = call i64 @axm_int_from_i64(i64 1)
  %call113 = call ptr @axm_range(i64 %call109, i64 %ld110, i64 %call112)
  store ptr %call113, ptr %a114
  %call115 = call i64 @axm_vec_len(ptr %call113)
  store i64 0, ptr %a116
  br label %iter_hdr117
iter_exit103:
  %call180 = call ptr @axm_vec_new(i64 0)
  %ld181 = load i64, ptr %a33
  call void @axm_vec_push(ptr %call180, i64 %ld181)
  %ld182 = load i64, ptr %a48
  call void @axm_vec_push(ptr %call180, i64 %ld182)
  %ld183 = load ptr, ptr %a92
  %call184 = call ptr @axm_tuple_new(i64 2)
  %cast185 = ptrtoint ptr %call180 to i64
  call void @axm_tuple_set(ptr %call184, i64 0, i64 %cast185)
  %cast186 = ptrtoint ptr %ld183 to i64
  call void @axm_tuple_set(ptr %call184, i64 1, i64 %cast186)
  store ptr %call184, ptr %a75
  br label %ifend78
iter_hdr117:
  %ld120 = load i64, ptr %a116
  %cmp121 = icmp slt i64 %ld120, %call115
  br i1 %cmp121, label %iter_body118, label %iter_exit119
iter_body118:
  %ld122 = load ptr, ptr %a114
  %call123 = call i64 @axm_vec_at(ptr %ld122, i64 %ld120)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call125, ptr %a126
  store float 0.0, ptr %a127
  br label %loop_header128
iter_exit119:
  %ld178 = load i64, ptr %a100
  %bin179 = add i64 %ld178, 1
  store i64 %bin179, ptr %a100
  br label %iter_hdr101
loop_header128:
  %ld129 = load i64, ptr %a126
  %ld130 = load i64, ptr %a38
  %call131 = call i64 @axm_int_eq(i64 %ld129, i64 %ld130)
  %cmp132 = icmp ne i64 %call131, 0
  br i1 %cmp132, label %then134, label %else135
then134:
  %ld137 = load float, ptr %a127
  store float %ld137, ptr %a133
  br label %ifend136
else135:
  %ld138 = load i64, ptr %a126
  %call139 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call140 = call i64 @axm_int_add(i64 %ld138, i64 %call139)
  %ld141 = load float, ptr %a127
  %ld142 = load ptr, ptr %a69
  %ld143 = load i64, ptr %a108
  %ld144 = load i64, ptr %a38
  %call145 = call i64 @axm_int_mul(i64 %ld143, i64 %ld144)
  %ld146 = load i64, ptr %a126
  %call147 = call i64 @axm_int_add(i64 %call145, i64 %ld146)
  %call148 = call i64 @axm_int_to_index(i64 %call147)
  %call149 = call i64 @axm_vec_at(ptr %ld142, i64 %call148)
  %cast150 = trunc i64 %call149 to i16
  %call151 = call double @axm_fn_f16_decode(i16 %cast150)
  %cast152 = fptrunc double %call151 to float
  %ld153 = load ptr, ptr %a73
  %ld154 = load i64, ptr %a126
  %ld155 = load i64, ptr %a48
  %call156 = call i64 @axm_int_mul(i64 %ld154, i64 %ld155)
  %ld157 = load i64, ptr %a124
  %call158 = call i64 @axm_int_add(i64 %call156, i64 %ld157)
  %call159 = call i64 @axm_int_to_index(i64 %call158)
  %call160 = call i64 @axm_vec_at(ptr %ld153, i64 %call159)
  %cast161 = trunc i64 %call160 to i16
  %call162 = call double @axm_fn_f16_decode(i16 %cast161)
  %cast163 = fptrunc double %call162 to float
  %bin164 = fmul float %cast152, %cast163
  %bin165 = fadd float %ld141, %bin164
  store i64 %call140, ptr %a126
  store float %bin165, ptr %a127
  br label %loop_header128
ifend136:
  %ld166 = load float, ptr %a133
  store float %ld166, ptr %a167
  br label %loop_exit168
loop_exit168:
  %ld169 = load float, ptr %a167
  store float %ld169, ptr %a170
  %ld171 = load ptr, ptr %a92
  %ld172 = load float, ptr %a170
  %cast173 = fpext float %ld172 to double
  %call174 = call i16 @axm_fn_f16_encode(double %cast173)
  %cast175 = sext i16 %call174 to i64
  call void @axm_vec_push(ptr %ld171, i64 %cast175)
  %ld176 = load i64, ptr %a116
  %bin177 = add i64 %ld176, 1
  store i64 %bin177, ptr %a116
  br label %iter_hdr117
}


define internal ptr @axm_fn_tensor_f16_dot(ptr %p0, ptr %p1) {
entry:
  %a126 = alloca float
  %a123 = alloca float
  %a97 = alloca float
  %a91 = alloca float
  %a90 = alloca i64
  %a77 = alloca ptr
  %a67 = alloca i1
  %a66 = alloca ptr
  %a62 = alloca ptr
  %a41 = alloca i64
  %a36 = alloca i64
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
  %call15 = call i64 @axm_int_from_i64(i64 %call14)
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call17 = call i64 @axm_int_eq(i64 %call15, i64 %call16)
  %cmp18 = icmp ne i64 %call17, 0
  %bin19 = xor i1 %cmp18, true
  br i1 %bin19, label %logic_short21, label %logic_next20
logic_end12:
  %ld29 = load i1, ptr %a11
  br i1 %ld29, label %when_then30, label %when_end31
logic_next20:
  %ld22 = load ptr, ptr %a10
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %call24 = call i64 @axm_int_from_i64(i64 %call23)
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call26 = call i64 @axm_int_eq(i64 %call24, i64 %call25)
  %cmp27 = icmp ne i64 %call26, 0
  %bin28 = xor i1 %cmp27, true
  store i1 %bin28, ptr %a11
  br label %logic_end12
logic_short21:
  store i1 true, ptr %a11
  br label %logic_end12
when_then30:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_37)
  unreachable
when_end31:
  %ld32 = load ptr, ptr %a6
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call34 = call i64 @axm_int_to_index(i64 %call33)
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %call34)
  store i64 %call35, ptr %a36
  %ld37 = load ptr, ptr %a10
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call39 = call i64 @axm_int_to_index(i64 %call38)
  %call40 = call i64 @axm_vec_at(ptr %ld37, i64 %call39)
  store i64 %call40, ptr %a41
  %ld42 = load i64, ptr %a36
  %ld43 = load i64, ptr %a41
  %call44 = call i64 @axm_int_eq(i64 %ld42, i64 %ld43)
  %cmp45 = icmp ne i64 %call44, 0
  %bin46 = xor i1 %cmp45, true
  br i1 %bin46, label %when_then47, label %when_end48
when_then47:
  %ld49 = load i64, ptr %a36
  %ld50 = load i64, ptr %a41
  %call51 = call ptr @axm_vec_new(i64 0)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld49)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call51, i64 %cast54)
  %call55 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call55, i64 %ld50)
  %call56 = call ptr @axm_sb_finish(ptr %call55)
  %cast57 = ptrtoint ptr %call56 to i64
  call void @axm_vec_push(ptr %call51, i64 %cast57)
  %call58 = call ptr @axm_fmt(ptr @axm_str_38, ptr %call51)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call58)
  unreachable
when_end48:
  %ld59 = load ptr, ptr %a1
  %call60 = call i64 @axm_tuple_get(ptr %ld59, i64 1)
  %cast61 = inttoptr i64 %call60 to ptr
  store ptr %cast61, ptr %a62
  %ld63 = load ptr, ptr %a2
  %call64 = call i64 @axm_tuple_get(ptr %ld63, i64 1)
  %cast65 = inttoptr i64 %call64 to ptr
  store ptr %cast65, ptr %a66
  %ld69 = load i64, ptr %a36
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call71 = call i32 @axm_int_cmp(i64 %ld69, i64 %call70)
  %cmp72 = icmp eq i32 %call71, 2
  br i1 %cmp72, label %logic_next73, label %logic_short74
logic_end68:
  %ld76 = load i1, ptr %a67
  br i1 %ld76, label %then78, label %else79
logic_next73:
  %call75 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call75, ptr %a67
  br label %logic_end68
logic_short74:
  store i1 false, ptr %a67
  br label %logic_end68
then78:
  %ld81 = load ptr, ptr %a62
  %ld82 = load ptr, ptr %a66
  %call83 = call ptr @axm_fn_cuda_f16_dot(ptr %ld81, ptr %ld82)
  %call84 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call85 = call i64 @axm_int_to_index(i64 %call84)
  %call86 = call i64 @axm_vec_at(ptr %call83, i64 %call85)
  %cast87 = trunc i64 %call86 to i16
  %call88 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast87)
  store ptr %call88, ptr %a77
  br label %ifend80
else79:
  %call89 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call89, ptr %a90
  store float 0.0, ptr %a91
  br label %loop_header92
ifend80:
  %ld131 = load ptr, ptr %a77
  ret ptr %ld131
loop_header92:
  %ld93 = load i64, ptr %a90
  %ld94 = load i64, ptr %a36
  %call95 = call i64 @axm_int_eq(i64 %ld93, i64 %ld94)
  %cmp96 = icmp ne i64 %call95, 0
  br i1 %cmp96, label %then98, label %else99
then98:
  %ld101 = load float, ptr %a91
  store float %ld101, ptr %a97
  br label %ifend100
else99:
  %ld102 = load i64, ptr %a90
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call104 = call i64 @axm_int_add(i64 %ld102, i64 %call103)
  %ld105 = load float, ptr %a91
  %ld106 = load ptr, ptr %a62
  %ld107 = load i64, ptr %a90
  %call108 = call i64 @axm_int_to_index(i64 %ld107)
  %call109 = call i64 @axm_vec_at(ptr %ld106, i64 %call108)
  %cast110 = trunc i64 %call109 to i16
  %call111 = call double @axm_fn_f16_decode(i16 %cast110)
  %cast112 = fptrunc double %call111 to float
  %ld113 = load ptr, ptr %a66
  %ld114 = load i64, ptr %a90
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %cast117 = trunc i64 %call116 to i16
  %call118 = call double @axm_fn_f16_decode(i16 %cast117)
  %cast119 = fptrunc double %call118 to float
  %bin120 = fmul float %cast112, %cast119
  %bin121 = fadd float %ld105, %bin120
  store i64 %call104, ptr %a90
  store float %bin121, ptr %a91
  br label %loop_header92
ifend100:
  %ld122 = load float, ptr %a97
  store float %ld122, ptr %a123
  br label %loop_exit124
loop_exit124:
  %ld125 = load float, ptr %a123
  store float %ld125, ptr %a126
  %ld127 = load float, ptr %a126
  %cast128 = fpext float %ld127 to double
  %call129 = call i16 @axm_fn_f16_encode(double %cast128)
  %call130 = call ptr @axm_fn_tensor_f16_scalar(i16 %call129)
  store ptr %call130, ptr %a77
  br label %ifend80
}


define internal ptr @axm_fn_tensor_f16_transpose(ptr %p0) {
entry:
  %a137 = alloca ptr
  %a125 = alloca i64
  %a111 = alloca ptr
  %a105 = alloca i64
  %a103 = alloca ptr
  %a101 = alloca i64
  %a98 = alloca ptr
  %a84 = alloca i64
  %a76 = alloca i64
  %a74 = alloca ptr
  %a68 = alloca ptr
  %a66 = alloca ptr
  %a52 = alloca i64
  %a44 = alloca i64
  %a42 = alloca ptr
  %a36 = alloca ptr
  %a18 = alloca ptr
  %a13 = alloca i64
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
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load i64, ptr %a13
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %ld22)
  %ld24 = load ptr, ptr %a9
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld26 = load ptr, ptr %a9
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %call28 = call i64 @axm_int_from_i64(i64 %call27)
  %call29 = call i64 @axm_int_to_index(i64 %call25)
  %call30 = call i64 @axm_int_to_index(i64 %call28)
  %call31 = call ptr @axm_vec_slice(ptr %ld24, i64 %call29, i64 %call30)
  %call32 = call ptr @axm_tuple_new(i64 2)
  %cast33 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call32, i64 0, i64 %cast33)
  %cast34 = ptrtoint ptr %call31 to i64
  call void @axm_tuple_set(ptr %call32, i64 1, i64 %cast34)
  store ptr %call32, ptr %a18
  br label %ifend21
else20:
  %call35 = call ptr @axm_vec_new(i64 0)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld38 = load i64, ptr %a13
  %call39 = call i64 @axm_int_from_i64(i64 0)
  %call40 = call i64 @axm_int_from_i64(i64 1)
  %call41 = call ptr @axm_range(i64 %call37, i64 %ld38, i64 %call40)
  store ptr %call41, ptr %a42
  %call43 = call i64 @axm_vec_len(ptr %call41)
  store i64 0, ptr %a44
  br label %iter_hdr45
ifend21:
  %ld140 = load ptr, ptr %a18
  ret ptr %ld140
iter_hdr45:
  %ld48 = load i64, ptr %a44
  %cmp49 = icmp slt i64 %ld48, %call43
  br i1 %cmp49, label %iter_body46, label %iter_exit47
iter_body46:
  %ld50 = load ptr, ptr %a42
  %call51 = call i64 @axm_vec_at(ptr %ld50, i64 %ld48)
  store i64 %call51, ptr %a52
  %ld53 = load ptr, ptr %a36
  %ld54 = load ptr, ptr %a5
  %ld55 = load i64, ptr %a13
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call57 = call i64 @axm_int_sub(i64 %ld55, i64 %call56)
  %ld58 = load i64, ptr %a52
  %call59 = call i64 @axm_int_sub(i64 %call57, i64 %ld58)
  %call60 = call i64 @axm_int_to_index(i64 %call59)
  %call61 = call i64 @axm_vec_at(ptr %ld54, i64 %call60)
  call void @axm_vec_push(ptr %ld53, i64 %call61)
  %ld62 = load i64, ptr %a44
  %bin63 = add i64 %ld62, 1
  store i64 %bin63, ptr %a44
  br label %iter_hdr45
iter_exit47:
  %ld64 = load ptr, ptr %a5
  %call65 = call ptr @axm_fn_tensor_shape_strides(ptr %ld64)
  store ptr %call65, ptr %a66
  %call67 = call ptr @axm_vec_new(i64 0)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld70 = load i64, ptr %a13
  %call71 = call i64 @axm_int_from_i64(i64 0)
  %call72 = call i64 @axm_int_from_i64(i64 1)
  %call73 = call ptr @axm_range(i64 %call69, i64 %ld70, i64 %call72)
  store ptr %call73, ptr %a74
  %call75 = call i64 @axm_vec_len(ptr %call73)
  store i64 0, ptr %a76
  br label %iter_hdr77
iter_hdr77:
  %ld80 = load i64, ptr %a76
  %cmp81 = icmp slt i64 %ld80, %call75
  br i1 %cmp81, label %iter_body78, label %iter_exit79
iter_body78:
  %ld82 = load ptr, ptr %a74
  %call83 = call i64 @axm_vec_at(ptr %ld82, i64 %ld80)
  store i64 %call83, ptr %a84
  %ld85 = load ptr, ptr %a68
  %ld86 = load ptr, ptr %a66
  %ld87 = load i64, ptr %a13
  %call88 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call89 = call i64 @axm_int_sub(i64 %ld87, i64 %call88)
  %ld90 = load i64, ptr %a84
  %call91 = call i64 @axm_int_sub(i64 %call89, i64 %ld90)
  %call92 = call i64 @axm_int_to_index(i64 %call91)
  %call93 = call i64 @axm_vec_at(ptr %ld86, i64 %call92)
  call void @axm_vec_push(ptr %ld85, i64 %call93)
  %ld94 = load i64, ptr %a76
  %bin95 = add i64 %ld94, 1
  store i64 %bin95, ptr %a76
  br label %iter_hdr77
iter_exit79:
  %ld96 = load ptr, ptr %a36
  %call97 = call ptr @axm_fn_tensor_shape_strides(ptr %ld96)
  store ptr %call97, ptr %a98
  %ld99 = load ptr, ptr %a36
  %call100 = call i64 @axm_fn_tensor_shape_size(ptr %ld99)
  store i64 %call100, ptr %a101
  %call102 = call ptr @axm_vec_new(i64 0)
  store ptr %call102, ptr %a103
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call104, ptr %a105
  br label %loop_header106
loop_header106:
  %ld107 = load i64, ptr %a105
  %ld108 = load i64, ptr %a101
  %call109 = call i64 @axm_int_eq(i64 %ld107, i64 %ld108)
  %cmp110 = icmp ne i64 %call109, 0
  br i1 %cmp110, label %then112, label %else113
then112:
  %ld115 = load ptr, ptr %a36
  %ld116 = load ptr, ptr %a103
  %call117 = call ptr @axm_tuple_new(i64 2)
  %cast118 = ptrtoint ptr %ld115 to i64
  call void @axm_tuple_set(ptr %call117, i64 0, i64 %cast118)
  %cast119 = ptrtoint ptr %ld116 to i64
  call void @axm_tuple_set(ptr %call117, i64 1, i64 %cast119)
  store ptr %call117, ptr %a111
  br label %ifend114
else113:
  %ld120 = load ptr, ptr %a68
  %ld121 = load ptr, ptr %a36
  %ld122 = load ptr, ptr %a98
  %ld123 = load i64, ptr %a105
  %call124 = call i64 @axm_fn_tensor_flat_offset(ptr %ld120, ptr %ld121, ptr %ld122, i64 %ld123)
  store i64 %call124, ptr %a125
  %ld126 = load ptr, ptr %a103
  %ld127 = load ptr, ptr %a9
  %ld128 = load i64, ptr %a125
  %call129 = call i64 @axm_int_to_index(i64 %ld128)
  %call130 = call i64 @axm_vec_at(ptr %ld127, i64 %call129)
  %cast131 = trunc i64 %call130 to i16
  %cast132 = sext i16 %cast131 to i64
  call void @axm_vec_push(ptr %ld126, i64 %cast132)
  %ld133 = load i64, ptr %a105
  %call134 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call135 = call i64 @axm_int_add(i64 %ld133, i64 %call134)
  store i64 %call135, ptr %a105
  br label %loop_header106
ifend114:
  %ld136 = load ptr, ptr %a111
  store ptr %ld136, ptr %a137
  br label %loop_exit138
loop_exit138:
  %ld139 = load ptr, ptr %a137
  store ptr %ld139, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f16_reshape(ptr %p0, ptr %p1) {
entry:
  %a195 = alloca ptr
  %a174 = alloca i64
  %a158 = alloca i64
  %a153 = alloca i64
  %a145 = alloca i64
  %a143 = alloca ptr
  %a135 = alloca ptr
  %a119 = alloca i1
  %a118 = alloca i64
  %a106 = alloca i64
  %a95 = alloca i64
  %a87 = alloca i64
  %a76 = alloca i64
  %a71 = alloca i64
  %a66 = alloca ptr
  %a63 = alloca ptr
  %a34 = alloca i64
  %a23 = alloca ptr
  %a15 = alloca i64
  %a13 = alloca i64
  %a11 = alloca i64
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call14, ptr %a15
  br label %loop_header16
loop_header16:
  %ld17 = load i64, ptr %a11
  %ld18 = load ptr, ptr %a2
  %call19 = call i64 @axm_vec_len(ptr %ld18)
  %call20 = call i64 @axm_int_from_i64(i64 %call19)
  %call21 = call i64 @axm_int_eq(i64 %ld17, i64 %call20)
  %cmp22 = icmp ne i64 %call21, 0
  br i1 %cmp22, label %then24, label %else25
then24:
  %ld27 = load i64, ptr %a13
  %ld28 = load i64, ptr %a15
  %call29 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call29, i64 0, i64 %ld27)
  call void @axm_tuple_set(ptr %call29, i64 1, i64 %ld28)
  store ptr %call29, ptr %a23
  br label %ifend26
else25:
  %ld30 = load ptr, ptr %a2
  %ld31 = load i64, ptr %a11
  %call32 = call i64 @axm_int_to_index(i64 %ld31)
  %call33 = call i64 @axm_vec_at(ptr %ld30, i64 %call32)
  store i64 %call33, ptr %a34
  %ld35 = load i64, ptr %a34
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call37 = call i32 @axm_int_cmp(i64 %ld35, i64 %call36)
  %cmp38 = icmp eq i32 %call37, 0
  br i1 %cmp38, label %when_then39, label %when_end40
ifend26:
  %ld62 = load ptr, ptr %a23
  store ptr %ld62, ptr %a63
  br label %loop_exit64
when_then39:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_40)
  unreachable
when_end40:
  %ld41 = load i64, ptr %a34
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call43 = call i64 @axm_int_eq(i64 %ld41, i64 %call42)
  %cmp44 = icmp ne i64 %call43, 0
  br i1 %cmp44, label %then45, label %else46
then45:
  %ld48 = load i64, ptr %a11
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call50 = call i64 @axm_int_add(i64 %ld48, i64 %call49)
  %ld51 = load i64, ptr %a13
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call53 = call i64 @axm_int_add(i64 %ld51, i64 %call52)
  %ld54 = load i64, ptr %a15
  store i64 %call50, ptr %a11
  store i64 %call53, ptr %a13
  store i64 %ld54, ptr %a15
  br label %loop_header16
else46:
  %ld55 = load i64, ptr %a11
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call57 = call i64 @axm_int_add(i64 %ld55, i64 %call56)
  %ld58 = load i64, ptr %a13
  %ld59 = load i64, ptr %a15
  %ld60 = load i64, ptr %a34
  %call61 = call i64 @axm_int_mul(i64 %ld59, i64 %ld60)
  store i64 %call57, ptr %a11
  store i64 %ld58, ptr %a13
  store i64 %call61, ptr %a15
  br label %loop_header16
ifend47:
  unreachable
loop_exit64:
  %ld65 = load ptr, ptr %a63
  store ptr %ld65, ptr %a66
  %ld67 = load ptr, ptr %a66
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call69 = call i64 @axm_int_to_index(i64 %call68)
  %call70 = call i64 @axm_tuple_get(ptr %ld67, i64 0)
  store i64 %call70, ptr %a71
  %ld72 = load ptr, ptr %a66
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call74 = call i64 @axm_int_to_index(i64 %call73)
  %call75 = call i64 @axm_tuple_get(ptr %ld72, i64 1)
  store i64 %call75, ptr %a76
  %ld77 = load i64, ptr %a71
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call79 = call i32 @axm_int_cmp(i64 %ld77, i64 %call78)
  %cmp80 = icmp eq i32 %call79, 2
  br i1 %cmp80, label %when_then81, label %when_end82
when_then81:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_41)
  unreachable
when_end82:
  %ld83 = load i64, ptr %a71
  %call84 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call85 = call i64 @axm_int_eq(i64 %ld83, i64 %call84)
  %cmp86 = icmp ne i64 %call85, 0
  br i1 %cmp86, label %then88, label %else89
then88:
  %ld91 = load i64, ptr %a76
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call93 = call i64 @axm_int_eq(i64 %ld91, i64 %call92)
  %cmp94 = icmp ne i64 %call93, 0
  br i1 %cmp94, label %then96, label %else97
else89:
  %call116 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call116, ptr %a87
  br label %ifend90
ifend90:
  %ld117 = load i64, ptr %a87
  store i64 %ld117, ptr %a118
  %ld121 = load i64, ptr %a71
  %call122 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call123 = call i64 @axm_int_eq(i64 %ld121, i64 %call122)
  %cmp124 = icmp ne i64 %call123, 0
  br i1 %cmp124, label %logic_next125, label %logic_short126
then96:
  %call99 = call i64 @axm_int_from_str(ptr @axm_str_39)
  store i64 %call99, ptr %a95
  br label %ifend98
else97:
  %ld100 = load i64, ptr %a9
  %ld101 = load i64, ptr %a76
  %call102 = call i64 @axm_int_mod(i64 %ld100, i64 %ld101)
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call104 = call i64 @axm_int_eq(i64 %call102, i64 %call103)
  %cmp105 = icmp ne i64 %call104, 0
  br i1 %cmp105, label %then107, label %else108
ifend98:
  %ld115 = load i64, ptr %a95
  store i64 %ld115, ptr %a87
  br label %ifend90
then107:
  %ld110 = load i64, ptr %a9
  %ld111 = load i64, ptr %a76
  %call112 = call i64 @axm_int_div(i64 %ld110, i64 %ld111)
  store i64 %call112, ptr %a106
  br label %ifend109
else108:
  %call113 = call i64 @axm_int_from_str(ptr @axm_str_39)
  store i64 %call113, ptr %a106
  br label %ifend109
ifend109:
  %ld114 = load i64, ptr %a106
  store i64 %ld114, ptr %a95
  br label %ifend98
logic_end120:
  %ld131 = load i1, ptr %a119
  br i1 %ld131, label %when_then132, label %when_end133
logic_next125:
  %ld127 = load i64, ptr %a118
  %call128 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call129 = call i32 @axm_int_cmp(i64 %ld127, i64 %call128)
  %cmp130 = icmp eq i32 %call129, 0
  store i1 %cmp130, ptr %a119
  br label %logic_end120
logic_short126:
  store i1 false, ptr %a119
  br label %logic_end120
when_then132:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_42)
  unreachable
when_end133:
  %call134 = call ptr @axm_vec_new(i64 0)
  store ptr %call134, ptr %a135
  %call136 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld137 = load ptr, ptr %a2
  %call138 = call i64 @axm_vec_len(ptr %ld137)
  %call139 = call i64 @axm_int_from_i64(i64 %call138)
  %call140 = call i64 @axm_int_from_i64(i64 0)
  %call141 = call i64 @axm_int_from_i64(i64 1)
  %call142 = call ptr @axm_range(i64 %call136, i64 %call139, i64 %call141)
  store ptr %call142, ptr %a143
  %call144 = call i64 @axm_vec_len(ptr %call142)
  store i64 0, ptr %a145
  br label %iter_hdr146
iter_hdr146:
  %ld149 = load i64, ptr %a145
  %cmp150 = icmp slt i64 %ld149, %call144
  br i1 %cmp150, label %iter_body147, label %iter_exit148
iter_body147:
  %ld151 = load ptr, ptr %a143
  %call152 = call i64 @axm_vec_at(ptr %ld151, i64 %ld149)
  store i64 %call152, ptr %a153
  %ld154 = load ptr, ptr %a2
  %ld155 = load i64, ptr %a153
  %call156 = call i64 @axm_int_to_index(i64 %ld155)
  %call157 = call i64 @axm_vec_at(ptr %ld154, i64 %call156)
  store i64 %call157, ptr %a158
  %ld159 = load i64, ptr %a158
  %call160 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call161 = call i64 @axm_int_eq(i64 %ld159, i64 %call160)
  %cmp162 = icmp ne i64 %call161, 0
  br i1 %cmp162, label %then163, label %else164
iter_exit148:
  %ld172 = load ptr, ptr %a135
  %call173 = call i64 @axm_fn_tensor_shape_size(ptr %ld172)
  store i64 %call173, ptr %a174
  %ld175 = load i64, ptr %a174
  %ld176 = load i64, ptr %a9
  %call177 = call i64 @axm_int_eq(i64 %ld175, i64 %ld176)
  %cmp178 = icmp ne i64 %call177, 0
  %bin179 = xor i1 %cmp178, true
  br i1 %bin179, label %when_then180, label %when_end181
then163:
  %ld166 = load ptr, ptr %a135
  %ld167 = load i64, ptr %a118
  call void @axm_vec_push(ptr %ld166, i64 %ld167)
  br label %ifend165
else164:
  %ld168 = load ptr, ptr %a135
  %ld169 = load i64, ptr %a158
  call void @axm_vec_push(ptr %ld168, i64 %ld169)
  br label %ifend165
ifend165:
  %ld170 = load i64, ptr %a145
  %bin171 = add i64 %ld170, 1
  store i64 %bin171, ptr %a145
  br label %iter_hdr146
when_then180:
  %ld182 = load i64, ptr %a9
  %ld183 = load i64, ptr %a174
  %call184 = call ptr @axm_vec_new(i64 0)
  %call185 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call185, i64 %ld182)
  %call186 = call ptr @axm_sb_finish(ptr %call185)
  %cast187 = ptrtoint ptr %call186 to i64
  call void @axm_vec_push(ptr %call184, i64 %cast187)
  %call188 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call188, i64 %ld183)
  %call189 = call ptr @axm_sb_finish(ptr %call188)
  %cast190 = ptrtoint ptr %call189 to i64
  call void @axm_vec_push(ptr %call184, i64 %cast190)
  %call191 = call ptr @axm_fmt(ptr @axm_str_43, ptr %call184)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call191)
  unreachable
when_end181:
  %ld192 = load ptr, ptr %a1
  %call193 = call i64 @axm_tuple_get(ptr %ld192, i64 1)
  %cast194 = inttoptr i64 %call193 to ptr
  store ptr %cast194, ptr %a195
  %ld196 = load ptr, ptr %a135
  %ld197 = load ptr, ptr %a195
  %call198 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld199 = load ptr, ptr %a195
  %call200 = call i64 @axm_vec_len(ptr %ld199)
  %call201 = call i64 @axm_int_from_i64(i64 %call200)
  %call202 = call i64 @axm_int_to_index(i64 %call198)
  %call203 = call i64 @axm_int_to_index(i64 %call201)
  %call204 = call ptr @axm_vec_slice(ptr %ld197, i64 %call202, i64 %call203)
  %call205 = call ptr @axm_tuple_new(i64 2)
  %cast206 = ptrtoint ptr %ld196 to i64
  call void @axm_tuple_set(ptr %call205, i64 0, i64 %cast206)
  %cast207 = ptrtoint ptr %call204 to i64
  call void @axm_tuple_set(ptr %call205, i64 1, i64 %cast207)
  ret ptr %call205
}


define internal ptr @axm_fn_tensor_f16_slice(ptr %p0, ptr %p1, ptr %p2) {
entry:
  %a180 = alloca ptr
  %a168 = alloca i64
  %a152 = alloca ptr
  %a146 = alloca i64
  %a144 = alloca ptr
  %a142 = alloca i64
  %a139 = alloca ptr
  %a136 = alloca i64
  %a133 = alloca i64
  %a113 = alloca i64
  %a107 = alloca i64
  %a105 = alloca i64
  %a72 = alloca i1
  %a71 = alloca i64
  %a66 = alloca i64
  %a61 = alloca i64
  %a56 = alloca i64
  %a48 = alloca i64
  %a46 = alloca ptr
  %a40 = alloca ptr
  %a38 = alloca ptr
  %a36 = alloca ptr
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_vec_len(ptr %ld16)
  %call18 = call i64 @axm_int_from_i64(i64 %call17)
  %ld19 = load i64, ptr %a15
  %call20 = call i64 @axm_int_eq(i64 %call18, i64 %ld19)
  %cmp21 = icmp ne i64 %call20, 0
  %bin22 = xor i1 %cmp21, true
  br i1 %bin22, label %when_then23, label %when_end24
when_then23:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_44)
  unreachable
when_end24:
  %ld25 = load ptr, ptr %a3
  %call26 = call i64 @axm_vec_len(ptr %ld25)
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  %ld28 = load i64, ptr %a15
  %call29 = call i64 @axm_int_eq(i64 %call27, i64 %ld28)
  %cmp30 = icmp ne i64 %call29, 0
  %bin31 = xor i1 %cmp30, true
  br i1 %bin31, label %when_then32, label %when_end33
when_then32:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_45)
  unreachable
when_end33:
  %ld34 = load ptr, ptr %a7
  %call35 = call ptr @axm_fn_tensor_shape_strides(ptr %ld34)
  store ptr %call35, ptr %a36
  %call37 = call ptr @axm_vec_new(i64 0)
  store ptr %call37, ptr %a38
  %call39 = call ptr @axm_vec_new(i64 0)
  store ptr %call39, ptr %a40
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld42 = load i64, ptr %a15
  %call43 = call i64 @axm_int_from_i64(i64 0)
  %call44 = call i64 @axm_int_from_i64(i64 1)
  %call45 = call ptr @axm_range(i64 %call41, i64 %ld42, i64 %call44)
  store ptr %call45, ptr %a46
  %call47 = call i64 @axm_vec_len(ptr %call45)
  store i64 0, ptr %a48
  br label %iter_hdr49
iter_hdr49:
  %ld52 = load i64, ptr %a48
  %cmp53 = icmp slt i64 %ld52, %call47
  br i1 %cmp53, label %iter_body50, label %iter_exit51
iter_body50:
  %ld54 = load ptr, ptr %a46
  %call55 = call i64 @axm_vec_at(ptr %ld54, i64 %ld52)
  store i64 %call55, ptr %a56
  %ld57 = load ptr, ptr %a2
  %ld58 = load i64, ptr %a56
  %call59 = call i64 @axm_int_to_index(i64 %ld58)
  %call60 = call i64 @axm_vec_at(ptr %ld57, i64 %call59)
  store i64 %call60, ptr %a61
  %ld62 = load ptr, ptr %a3
  %ld63 = load i64, ptr %a56
  %call64 = call i64 @axm_int_to_index(i64 %ld63)
  %call65 = call i64 @axm_vec_at(ptr %ld62, i64 %call64)
  store i64 %call65, ptr %a66
  %ld67 = load ptr, ptr %a7
  %ld68 = load i64, ptr %a56
  %call69 = call i64 @axm_int_to_index(i64 %ld68)
  %call70 = call i64 @axm_vec_at(ptr %ld67, i64 %call69)
  store i64 %call70, ptr %a71
  %ld74 = load i64, ptr %a61
  %call75 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call76 = call i32 @axm_int_cmp(i64 %ld74, i64 %call75)
  %cmp77 = icmp eq i32 %call76, 0
  br i1 %cmp77, label %logic_short79, label %logic_next78
iter_exit51:
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call104, ptr %a105
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call106, ptr %a107
  br label %loop_header108
logic_end73:
  %ld92 = load i1, ptr %a72
  br i1 %ld92, label %when_then93, label %when_end94
logic_next78:
  %ld80 = load i64, ptr %a66
  %call81 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call82 = call i32 @axm_int_cmp(i64 %ld80, i64 %call81)
  %cmp83 = icmp eq i32 %call82, 0
  br i1 %cmp83, label %logic_short85, label %logic_next84
logic_short79:
  store i1 true, ptr %a72
  br label %logic_end73
logic_next84:
  %ld86 = load i64, ptr %a61
  %ld87 = load i64, ptr %a66
  %call88 = call i64 @axm_int_add(i64 %ld86, i64 %ld87)
  %ld89 = load i64, ptr %a71
  %call90 = call i32 @axm_int_cmp(i64 %call88, i64 %ld89)
  %cmp91 = icmp eq i32 %call90, 2
  store i1 %cmp91, ptr %a72
  br label %logic_end73
logic_short85:
  store i1 true, ptr %a72
  br label %logic_end73
when_then93:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_46)
  unreachable
when_end94:
  %ld95 = load ptr, ptr %a38
  %ld96 = load i64, ptr %a66
  call void @axm_vec_push(ptr %ld95, i64 %ld96)
  %ld97 = load ptr, ptr %a40
  %ld98 = load ptr, ptr %a36
  %ld99 = load i64, ptr %a56
  %call100 = call i64 @axm_int_to_index(i64 %ld99)
  %call101 = call i64 @axm_vec_at(ptr %ld98, i64 %call100)
  call void @axm_vec_push(ptr %ld97, i64 %call101)
  %ld102 = load i64, ptr %a48
  %bin103 = add i64 %ld102, 1
  store i64 %bin103, ptr %a48
  br label %iter_hdr49
loop_header108:
  %ld109 = load i64, ptr %a105
  %ld110 = load i64, ptr %a15
  %call111 = call i64 @axm_int_eq(i64 %ld109, i64 %ld110)
  %cmp112 = icmp ne i64 %call111, 0
  br i1 %cmp112, label %then114, label %else115
then114:
  %ld117 = load i64, ptr %a107
  store i64 %ld117, ptr %a113
  br label %ifend116
else115:
  %ld118 = load i64, ptr %a105
  %call119 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call120 = call i64 @axm_int_add(i64 %ld118, i64 %call119)
  %ld121 = load i64, ptr %a107
  %ld122 = load ptr, ptr %a2
  %ld123 = load i64, ptr %a105
  %call124 = call i64 @axm_int_to_index(i64 %ld123)
  %call125 = call i64 @axm_vec_at(ptr %ld122, i64 %call124)
  %ld126 = load ptr, ptr %a36
  %ld127 = load i64, ptr %a105
  %call128 = call i64 @axm_int_to_index(i64 %ld127)
  %call129 = call i64 @axm_vec_at(ptr %ld126, i64 %call128)
  %call130 = call i64 @axm_int_mul(i64 %call125, i64 %call129)
  %call131 = call i64 @axm_int_add(i64 %ld121, i64 %call130)
  store i64 %call120, ptr %a105
  store i64 %call131, ptr %a107
  br label %loop_header108
ifend116:
  %ld132 = load i64, ptr %a113
  store i64 %ld132, ptr %a133
  br label %loop_exit134
loop_exit134:
  %ld135 = load i64, ptr %a133
  store i64 %ld135, ptr %a136
  %ld137 = load ptr, ptr %a38
  %call138 = call ptr @axm_fn_tensor_shape_strides(ptr %ld137)
  store ptr %call138, ptr %a139
  %ld140 = load ptr, ptr %a38
  %call141 = call i64 @axm_fn_tensor_shape_size(ptr %ld140)
  store i64 %call141, ptr %a142
  %call143 = call ptr @axm_vec_new(i64 0)
  store ptr %call143, ptr %a144
  %call145 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call145, ptr %a146
  br label %loop_header147
loop_header147:
  %ld148 = load i64, ptr %a146
  %ld149 = load i64, ptr %a142
  %call150 = call i64 @axm_int_eq(i64 %ld148, i64 %ld149)
  %cmp151 = icmp ne i64 %call150, 0
  br i1 %cmp151, label %then153, label %else154
then153:
  %ld156 = load ptr, ptr %a38
  %ld157 = load ptr, ptr %a144
  %call158 = call ptr @axm_tuple_new(i64 2)
  %cast159 = ptrtoint ptr %ld156 to i64
  call void @axm_tuple_set(ptr %call158, i64 0, i64 %cast159)
  %cast160 = ptrtoint ptr %ld157 to i64
  call void @axm_tuple_set(ptr %call158, i64 1, i64 %cast160)
  store ptr %call158, ptr %a152
  br label %ifend155
else154:
  %ld161 = load i64, ptr %a136
  %ld162 = load ptr, ptr %a40
  %ld163 = load ptr, ptr %a38
  %ld164 = load ptr, ptr %a139
  %ld165 = load i64, ptr %a146
  %call166 = call i64 @axm_fn_tensor_flat_offset(ptr %ld162, ptr %ld163, ptr %ld164, i64 %ld165)
  %call167 = call i64 @axm_int_add(i64 %ld161, i64 %call166)
  store i64 %call167, ptr %a168
  %ld169 = load ptr, ptr %a144
  %ld170 = load ptr, ptr %a11
  %ld171 = load i64, ptr %a168
  %call172 = call i64 @axm_int_to_index(i64 %ld171)
  %call173 = call i64 @axm_vec_at(ptr %ld170, i64 %call172)
  %cast174 = trunc i64 %call173 to i16
  %cast175 = sext i16 %cast174 to i64
  call void @axm_vec_push(ptr %ld169, i64 %cast175)
  %ld176 = load i64, ptr %a146
  %call177 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call178 = call i64 @axm_int_add(i64 %ld176, i64 %call177)
  store i64 %call178, ptr %a146
  br label %loop_header147
ifend155:
  %ld179 = load ptr, ptr %a152
  store ptr %ld179, ptr %a180
  br label %loop_exit181
loop_exit181:
  %ld182 = load ptr, ptr %a180
  ret ptr %ld182
}


define internal ptr @axm_fn_tensor_f16_row(ptr %p0, i64 %p1) {
entry:
  %a76 = alloca i64
  %a68 = alloca i64
  %a66 = alloca ptr
  %a56 = alloca ptr
  %a54 = alloca ptr
  %a52 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a21 = alloca i64
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load i64, ptr %a10
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call13 = call i64 @axm_int_eq(i64 %ld11, i64 %call12)
  %cmp14 = icmp ne i64 %call13, 0
  br i1 %cmp14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_47)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a6
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call19 = call i64 @axm_int_to_index(i64 %call18)
  %call20 = call i64 @axm_vec_at(ptr %ld17, i64 %call19)
  store i64 %call20, ptr %a21
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a21
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a21
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_48)
  unreachable
when_end50:
  %call51 = call ptr @axm_vec_new(i64 0)
  store ptr %call51, ptr %a52
  %call53 = call ptr @axm_vec_new(i64 0)
  store ptr %call53, ptr %a54
  %call55 = call ptr @axm_vec_new(i64 0)
  store ptr %call55, ptr %a56
  %ld57 = load ptr, ptr %a52
  %ld58 = load i64, ptr %a35
  call void @axm_vec_push(ptr %ld57, i64 %ld58)
  %ld59 = load ptr, ptr %a54
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_8)
  call void @axm_vec_push(ptr %ld59, i64 %call60)
  %call61 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld62 = load i64, ptr %a10
  %call63 = call i64 @axm_int_from_i64(i64 0)
  %call64 = call i64 @axm_int_from_i64(i64 1)
  %call65 = call ptr @axm_range(i64 %call61, i64 %ld62, i64 %call64)
  store ptr %call65, ptr %a66
  %call67 = call i64 @axm_vec_len(ptr %call65)
  store i64 0, ptr %a68
  br label %iter_hdr69
iter_hdr69:
  %ld72 = load i64, ptr %a68
  %cmp73 = icmp slt i64 %ld72, %call67
  br i1 %cmp73, label %iter_body70, label %iter_exit71
iter_body70:
  %ld74 = load ptr, ptr %a66
  %call75 = call i64 @axm_vec_at(ptr %ld74, i64 %ld72)
  store i64 %call75, ptr %a76
  %ld77 = load ptr, ptr %a52
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %ld77, i64 %call78)
  %ld79 = load ptr, ptr %a54
  %ld80 = load ptr, ptr %a6
  %ld81 = load i64, ptr %a76
  %call82 = call i64 @axm_int_to_index(i64 %ld81)
  %call83 = call i64 @axm_vec_at(ptr %ld80, i64 %call82)
  call void @axm_vec_push(ptr %ld79, i64 %call83)
  %ld84 = load ptr, ptr %a56
  %ld85 = load ptr, ptr %a6
  %ld86 = load i64, ptr %a76
  %call87 = call i64 @axm_int_to_index(i64 %ld86)
  %call88 = call i64 @axm_vec_at(ptr %ld85, i64 %call87)
  call void @axm_vec_push(ptr %ld84, i64 %call88)
  %ld89 = load i64, ptr %a68
  %bin90 = add i64 %ld89, 1
  store i64 %bin90, ptr %a68
  br label %iter_hdr69
iter_exit71:
  %ld91 = load ptr, ptr %a1
  %ld92 = load ptr, ptr %a52
  %ld93 = load ptr, ptr %a54
  %call94 = call ptr @axm_fn_tensor_f16_slice(ptr %ld91, ptr %ld92, ptr %ld93)
  %ld95 = load ptr, ptr %a56
  %call96 = call ptr @axm_fn_tensor_f16_reshape(ptr %call94, ptr %ld95)
  ret ptr %call96
}


define internal i16 @axm_fn_tensor_f16_at(ptr %p0, ptr %p1) {
entry:
  %a91 = alloca i64
  %a88 = alloca i64
  %a61 = alloca i1
  %a60 = alloca i64
  %a51 = alloca i64
  %a46 = alloca i64
  %a41 = alloca i64
  %a32 = alloca i64
  %a26 = alloca i64
  %a24 = alloca i64
  %a22 = alloca ptr
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a2
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_49)
  unreachable
when_end19:
  %ld20 = load ptr, ptr %a6
  %call21 = call ptr @axm_fn_tensor_shape_strides(ptr %ld20)
  store ptr %call21, ptr %a22
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call23, ptr %a24
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call25, ptr %a26
  br label %loop_header27
loop_header27:
  %ld28 = load i64, ptr %a24
  %ld29 = load i64, ptr %a10
  %call30 = call i64 @axm_int_eq(i64 %ld28, i64 %ld29)
  %cmp31 = icmp ne i64 %call30, 0
  br i1 %cmp31, label %then33, label %else34
then33:
  %ld36 = load i64, ptr %a26
  store i64 %ld36, ptr %a32
  br label %ifend35
else34:
  %ld37 = load ptr, ptr %a6
  %ld38 = load i64, ptr %a24
  %call39 = call i64 @axm_int_to_index(i64 %ld38)
  %call40 = call i64 @axm_vec_at(ptr %ld37, i64 %call39)
  store i64 %call40, ptr %a41
  %ld42 = load ptr, ptr %a2
  %ld43 = load i64, ptr %a24
  %call44 = call i64 @axm_int_to_index(i64 %ld43)
  %call45 = call i64 @axm_vec_at(ptr %ld42, i64 %call44)
  store i64 %call45, ptr %a46
  %ld47 = load i64, ptr %a46
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call49 = call i32 @axm_int_cmp(i64 %ld47, i64 %call48)
  %cmp50 = icmp eq i32 %call49, 0
  br i1 %cmp50, label %then52, label %else53
ifend35:
  %ld87 = load i64, ptr %a32
  store i64 %ld87, ptr %a88
  br label %loop_exit89
then52:
  %ld55 = load i64, ptr %a46
  %ld56 = load i64, ptr %a41
  %call57 = call i64 @axm_int_add(i64 %ld55, i64 %ld56)
  store i64 %call57, ptr %a51
  br label %ifend54
else53:
  %ld58 = load i64, ptr %a46
  store i64 %ld58, ptr %a51
  br label %ifend54
ifend54:
  %ld59 = load i64, ptr %a51
  store i64 %ld59, ptr %a60
  %ld63 = load i64, ptr %a60
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call65 = call i32 @axm_int_cmp(i64 %ld63, i64 %call64)
  %cmp66 = icmp eq i32 %call65, 0
  br i1 %cmp66, label %logic_short68, label %logic_next67
logic_end62:
  %ld73 = load i1, ptr %a61
  br i1 %ld73, label %when_then74, label %when_end75
logic_next67:
  %ld69 = load i64, ptr %a60
  %ld70 = load i64, ptr %a41
  %call71 = call i32 @axm_int_cmp(i64 %ld69, i64 %ld70)
  %cmp72 = icmp ne i32 %call71, 0
  store i1 %cmp72, ptr %a61
  br label %logic_end62
logic_short68:
  store i1 true, ptr %a61
  br label %logic_end62
when_then74:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_50)
  unreachable
when_end75:
  %ld76 = load i64, ptr %a24
  %call77 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call78 = call i64 @axm_int_add(i64 %ld76, i64 %call77)
  %ld79 = load i64, ptr %a26
  %ld80 = load i64, ptr %a60
  %ld81 = load ptr, ptr %a22
  %ld82 = load i64, ptr %a24
  %call83 = call i64 @axm_int_to_index(i64 %ld82)
  %call84 = call i64 @axm_vec_at(ptr %ld81, i64 %call83)
  %call85 = call i64 @axm_int_mul(i64 %ld80, i64 %call84)
  %call86 = call i64 @axm_int_add(i64 %ld79, i64 %call85)
  store i64 %call78, ptr %a24
  store i64 %call86, ptr %a26
  br label %loop_header27
loop_exit89:
  %ld90 = load i64, ptr %a88
  store i64 %ld90, ptr %a91
  %ld92 = load ptr, ptr %a1
  %call93 = call i64 @axm_tuple_get(ptr %ld92, i64 1)
  %cast94 = inttoptr i64 %call93 to ptr
  %ld95 = load i64, ptr %a91
  %call96 = call i64 @axm_int_to_index(i64 %ld95)
  %call97 = call i64 @axm_vec_at(ptr %cast94, i64 %call96)
  %cast98 = trunc i64 %call97 to i16
  ret i16 %cast98
}


define internal i64 @axm_fn_tensor_f16_flat_offset(ptr %p0, ptr %p1) {
entry:
  %a106 = alloca i64
  %a71 = alloca i1
  %a70 = alloca i64
  %a61 = alloca i64
  %a56 = alloca i64
  %a51 = alloca i64
  %a42 = alloca i64
  %a36 = alloca i64
  %a34 = alloca i64
  %a32 = alloca ptr
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a2
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  %call20 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_51)
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_5)
  %ld21 = load i64, ptr %a10
  %call22 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call22, i64 %ld21)
  %call23 = call ptr @axm_sb_finish(ptr %call22)
  call void @axm_sb_add_str(ptr %call20, ptr %call23)
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_5)
  %ld24 = load ptr, ptr %a2
  %call25 = call i64 @axm_vec_len(ptr %ld24)
  %call26 = call i64 @axm_int_from_i64(i64 %call25)
  %call27 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call27, i64 %call26)
  %call28 = call ptr @axm_sb_finish(ptr %call27)
  call void @axm_sb_add_str(ptr %call20, ptr %call28)
  %call29 = call ptr @axm_sb_finish(ptr %call20)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call29)
  unreachable
when_end19:
  %ld30 = load ptr, ptr %a6
  %call31 = call ptr @axm_fn_tensor_shape_strides(ptr %ld30)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call33, ptr %a34
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call35, ptr %a36
  br label %loop_header37
loop_header37:
  %ld38 = load i64, ptr %a34
  %ld39 = load i64, ptr %a10
  %call40 = call i64 @axm_int_eq(i64 %ld38, i64 %ld39)
  %cmp41 = icmp ne i64 %call40, 0
  br i1 %cmp41, label %then43, label %else44
then43:
  %ld46 = load i64, ptr %a36
  store i64 %ld46, ptr %a42
  br label %ifend45
else44:
  %ld47 = load ptr, ptr %a6
  %ld48 = load i64, ptr %a34
  %call49 = call i64 @axm_int_to_index(i64 %ld48)
  %call50 = call i64 @axm_vec_at(ptr %ld47, i64 %call49)
  store i64 %call50, ptr %a51
  %ld52 = load ptr, ptr %a2
  %ld53 = load i64, ptr %a34
  %call54 = call i64 @axm_int_to_index(i64 %ld53)
  %call55 = call i64 @axm_vec_at(ptr %ld52, i64 %call54)
  store i64 %call55, ptr %a56
  %ld57 = load i64, ptr %a56
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call59 = call i32 @axm_int_cmp(i64 %ld57, i64 %call58)
  %cmp60 = icmp eq i32 %call59, 0
  br i1 %cmp60, label %then62, label %else63
ifend45:
  %ld105 = load i64, ptr %a42
  store i64 %ld105, ptr %a106
  br label %loop_exit107
then62:
  %ld65 = load i64, ptr %a56
  %ld66 = load i64, ptr %a51
  %call67 = call i64 @axm_int_add(i64 %ld65, i64 %ld66)
  store i64 %call67, ptr %a61
  br label %ifend64
else63:
  %ld68 = load i64, ptr %a56
  store i64 %ld68, ptr %a61
  br label %ifend64
ifend64:
  %ld69 = load i64, ptr %a61
  store i64 %ld69, ptr %a70
  %ld73 = load i64, ptr %a70
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call75 = call i32 @axm_int_cmp(i64 %ld73, i64 %call74)
  %cmp76 = icmp eq i32 %call75, 0
  br i1 %cmp76, label %logic_short78, label %logic_next77
logic_end72:
  %ld83 = load i1, ptr %a71
  br i1 %ld83, label %when_then84, label %when_end85
logic_next77:
  %ld79 = load i64, ptr %a70
  %ld80 = load i64, ptr %a51
  %call81 = call i32 @axm_int_cmp(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i32 %call81, 0
  store i1 %cmp82, ptr %a71
  br label %logic_end72
logic_short78:
  store i1 true, ptr %a71
  br label %logic_end72
when_then84:
  %call86 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_52)
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_5)
  %ld87 = load i64, ptr %a56
  %call88 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call88, i64 %ld87)
  %call89 = call ptr @axm_sb_finish(ptr %call88)
  call void @axm_sb_add_str(ptr %call86, ptr %call89)
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_5)
  %ld90 = load i64, ptr %a51
  %call91 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call91, i64 %ld90)
  %call92 = call ptr @axm_sb_finish(ptr %call91)
  call void @axm_sb_add_str(ptr %call86, ptr %call92)
  %call93 = call ptr @axm_sb_finish(ptr %call86)
  call void @axm_trap_code(ptr @axm_str_53, ptr %call93)
  unreachable
when_end85:
  %ld94 = load i64, ptr %a34
  %call95 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call96 = call i64 @axm_int_add(i64 %ld94, i64 %call95)
  %ld97 = load i64, ptr %a36
  %ld98 = load i64, ptr %a70
  %ld99 = load ptr, ptr %a32
  %ld100 = load i64, ptr %a34
  %call101 = call i64 @axm_int_to_index(i64 %ld100)
  %call102 = call i64 @axm_vec_at(ptr %ld99, i64 %call101)
  %call103 = call i64 @axm_int_mul(i64 %ld98, i64 %call102)
  %call104 = call i64 @axm_int_add(i64 %ld97, i64 %call103)
  store i64 %call96, ptr %a34
  store i64 %call104, ptr %a36
  br label %loop_header37
loop_exit107:
  %ld108 = load i64, ptr %a106
  ret i64 %ld108
}


define internal void @axm_fn_tensor_f16_set_x0021(ptr %p0, ptr %p1, i16 %p2) {
entry:
  %a3 = alloca i16
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store i16 %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 1)
  %cast6 = inttoptr i64 %call5 to ptr
  %ld7 = load ptr, ptr %a1
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_fn_tensor_f16_flat_offset(ptr %ld7, ptr %ld8)
  %call10 = call i64 @axm_int_to_index(i64 %call9)
  %ld11 = load i16, ptr %a3
  %cast12 = sext i16 %ld11 to i64
  call void @axm_vec_set(ptr %cast6, i64 %call10, i64 %cast12)
  ret void
}


define internal void @axm_fn_tensor_f16_acc_x0021(ptr %p0, ptr %p1, double %p2) {
entry:
  %a7 = alloca i64
  %a3 = alloca double
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store double %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load ptr, ptr %a2
  %call6 = call i64 @axm_fn_tensor_f16_flat_offset(ptr %ld4, ptr %ld5)
  store i64 %call6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  %ld11 = load i64, ptr %a7
  %call12 = call i64 @axm_int_to_index(i64 %ld11)
  %ld13 = load ptr, ptr %a1
  %call14 = call i64 @axm_tuple_get(ptr %ld13, i64 1)
  %cast15 = inttoptr i64 %call14 to ptr
  %ld16 = load i64, ptr %a7
  %call17 = call i64 @axm_int_to_index(i64 %ld16)
  %call18 = call i64 @axm_vec_at(ptr %cast15, i64 %call17)
  %cast19 = trunc i64 %call18 to i16
  %call20 = call double @axm_fn_f16_decode(i16 %cast19)
  %ld21 = load double, ptr %a3
  %bin22 = fadd double %call20, %ld21
  %call23 = call i16 @axm_fn_f16_encode(double %bin22)
  %cast24 = sext i16 %call23 to i64
  call void @axm_vec_set(ptr %cast10, i64 %call12, i64 %cast24)
  ret void
}


define internal ptr @axm_fn_tensor_f16_concat(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a246 = alloca ptr
  %a210 = alloca i16
  %a204 = alloca i64
  %a197 = alloca i64
  %a190 = alloca i64
  %a170 = alloca ptr
  %a164 = alloca i64
  %a162 = alloca ptr
  %a160 = alloca i64
  %a155 = alloca i64
  %a152 = alloca ptr
  %a149 = alloca ptr
  %a146 = alloca ptr
  %a124 = alloca i64
  %a96 = alloca i1
  %a95 = alloca i64
  %a87 = alloca i64
  %a85 = alloca ptr
  %a79 = alloca ptr
  %a53 = alloca i1
  %a52 = alloca i64
  %a43 = alloca i64
  %a23 = alloca i64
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
  %call22 = call i64 @axm_int_from_i64(i64 %call21)
  store i64 %call22, ptr %a23
  %ld24 = load i64, ptr %a23
  %ld25 = load ptr, ptr %a11
  %call26 = call i64 @axm_vec_len(ptr %ld25)
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  %call28 = call i64 @axm_int_eq(i64 %ld24, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  %bin30 = xor i1 %cmp29, true
  br i1 %bin30, label %when_then31, label %when_end32
when_then31:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_54)
  unreachable
when_end32:
  %ld33 = load i64, ptr %a23
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call35 = call i64 @axm_int_eq(i64 %ld33, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %when_then37, label %when_end38
when_then37:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_55)
  unreachable
when_end38:
  %ld39 = load i64, ptr %a3
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i32 @axm_int_cmp(i64 %ld39, i64 %call40)
  %cmp42 = icmp eq i32 %call41, 0
  br i1 %cmp42, label %then44, label %else45
then44:
  %ld47 = load i64, ptr %a3
  %ld48 = load i64, ptr %a23
  %call49 = call i64 @axm_int_add(i64 %ld47, i64 %ld48)
  store i64 %call49, ptr %a43
  br label %ifend46
else45:
  %ld50 = load i64, ptr %a3
  store i64 %ld50, ptr %a43
  br label %ifend46
ifend46:
  %ld51 = load i64, ptr %a43
  store i64 %ld51, ptr %a52
  %ld55 = load i64, ptr %a52
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call57 = call i32 @axm_int_cmp(i64 %ld55, i64 %call56)
  %cmp58 = icmp eq i32 %call57, 0
  br i1 %cmp58, label %logic_short60, label %logic_next59
logic_end54:
  %ld65 = load i1, ptr %a53
  br i1 %ld65, label %when_then66, label %when_end67
logic_next59:
  %ld61 = load i64, ptr %a52
  %ld62 = load i64, ptr %a23
  %call63 = call i32 @axm_int_cmp(i64 %ld61, i64 %ld62)
  %cmp64 = icmp ne i32 %call63, 0
  store i1 %cmp64, ptr %a53
  br label %logic_end54
logic_short60:
  store i1 true, ptr %a53
  br label %logic_end54
when_then66:
  %ld68 = load i64, ptr %a3
  %ld69 = load i64, ptr %a23
  %call70 = call ptr @axm_vec_new(i64 0)
  %call71 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call71, i64 %ld68)
  %call72 = call ptr @axm_sb_finish(ptr %call71)
  %cast73 = ptrtoint ptr %call72 to i64
  call void @axm_vec_push(ptr %call70, i64 %cast73)
  %call74 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call74, i64 %ld69)
  %call75 = call ptr @axm_sb_finish(ptr %call74)
  %cast76 = ptrtoint ptr %call75 to i64
  call void @axm_vec_push(ptr %call70, i64 %cast76)
  %call77 = call ptr @axm_fmt(ptr @axm_str_56, ptr %call70)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call77)
  unreachable
when_end67:
  %call78 = call ptr @axm_vec_new(i64 0)
  store ptr %call78, ptr %a79
  %call80 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld81 = load i64, ptr %a23
  %call82 = call i64 @axm_int_from_i64(i64 0)
  %call83 = call i64 @axm_int_from_i64(i64 1)
  %call84 = call ptr @axm_range(i64 %call80, i64 %ld81, i64 %call83)
  store ptr %call84, ptr %a85
  %call86 = call i64 @axm_vec_len(ptr %call84)
  store i64 0, ptr %a87
  br label %iter_hdr88
iter_hdr88:
  %ld91 = load i64, ptr %a87
  %cmp92 = icmp slt i64 %ld91, %call86
  br i1 %cmp92, label %iter_body89, label %iter_exit90
iter_body89:
  %ld93 = load ptr, ptr %a85
  %call94 = call i64 @axm_vec_at(ptr %ld93, i64 %ld91)
  store i64 %call94, ptr %a95
  %ld98 = load i64, ptr %a95
  %ld99 = load i64, ptr %a52
  %call100 = call i64 @axm_int_eq(i64 %ld98, i64 %ld99)
  %cmp101 = icmp ne i64 %call100, 0
  %bin102 = xor i1 %cmp101, true
  br i1 %bin102, label %logic_next103, label %logic_short104
iter_exit90:
  %ld144 = load ptr, ptr %a7
  %call145 = call ptr @axm_fn_tensor_shape_strides(ptr %ld144)
  store ptr %call145, ptr %a146
  %ld147 = load ptr, ptr %a11
  %call148 = call ptr @axm_fn_tensor_shape_strides(ptr %ld147)
  store ptr %call148, ptr %a149
  %ld150 = load ptr, ptr %a79
  %call151 = call ptr @axm_fn_tensor_shape_strides(ptr %ld150)
  store ptr %call151, ptr %a152
  %ld153 = load ptr, ptr %a79
  %call154 = call i64 @axm_fn_tensor_shape_size(ptr %ld153)
  store i64 %call154, ptr %a155
  %ld156 = load ptr, ptr %a7
  %ld157 = load i64, ptr %a52
  %call158 = call i64 @axm_int_to_index(i64 %ld157)
  %call159 = call i64 @axm_vec_at(ptr %ld156, i64 %call158)
  store i64 %call159, ptr %a160
  %call161 = call ptr @axm_vec_new(i64 0)
  store ptr %call161, ptr %a162
  %call163 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call163, ptr %a164
  br label %loop_header165
logic_end97:
  %ld116 = load i1, ptr %a96
  br i1 %ld116, label %when_then117, label %when_end118
logic_next103:
  %ld105 = load ptr, ptr %a7
  %ld106 = load i64, ptr %a95
  %call107 = call i64 @axm_int_to_index(i64 %ld106)
  %call108 = call i64 @axm_vec_at(ptr %ld105, i64 %call107)
  %ld109 = load ptr, ptr %a11
  %ld110 = load i64, ptr %a95
  %call111 = call i64 @axm_int_to_index(i64 %ld110)
  %call112 = call i64 @axm_vec_at(ptr %ld109, i64 %call111)
  %call113 = call i64 @axm_int_eq(i64 %call108, i64 %call112)
  %cmp114 = icmp ne i64 %call113, 0
  %bin115 = xor i1 %cmp114, true
  store i1 %bin115, ptr %a96
  br label %logic_end97
logic_short104:
  store i1 false, ptr %a96
  br label %logic_end97
when_then117:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_57)
  unreachable
when_end118:
  %ld119 = load ptr, ptr %a79
  %ld120 = load i64, ptr %a95
  %ld121 = load i64, ptr %a52
  %call122 = call i64 @axm_int_eq(i64 %ld120, i64 %ld121)
  %cmp123 = icmp ne i64 %call122, 0
  br i1 %cmp123, label %then125, label %else126
then125:
  %ld128 = load ptr, ptr %a7
  %ld129 = load i64, ptr %a95
  %call130 = call i64 @axm_int_to_index(i64 %ld129)
  %call131 = call i64 @axm_vec_at(ptr %ld128, i64 %call130)
  %ld132 = load ptr, ptr %a11
  %ld133 = load i64, ptr %a95
  %call134 = call i64 @axm_int_to_index(i64 %ld133)
  %call135 = call i64 @axm_vec_at(ptr %ld132, i64 %call134)
  %call136 = call i64 @axm_int_add(i64 %call131, i64 %call135)
  store i64 %call136, ptr %a124
  br label %ifend127
else126:
  %ld137 = load ptr, ptr %a7
  %ld138 = load i64, ptr %a95
  %call139 = call i64 @axm_int_to_index(i64 %ld138)
  %call140 = call i64 @axm_vec_at(ptr %ld137, i64 %call139)
  store i64 %call140, ptr %a124
  br label %ifend127
ifend127:
  %ld141 = load i64, ptr %a124
  call void @axm_vec_push(ptr %ld119, i64 %ld141)
  %ld142 = load i64, ptr %a87
  %bin143 = add i64 %ld142, 1
  store i64 %bin143, ptr %a87
  br label %iter_hdr88
loop_header165:
  %ld166 = load i64, ptr %a164
  %ld167 = load i64, ptr %a155
  %call168 = call i64 @axm_int_eq(i64 %ld166, i64 %ld167)
  %cmp169 = icmp ne i64 %call168, 0
  br i1 %cmp169, label %then171, label %else172
then171:
  %ld174 = load ptr, ptr %a79
  %ld175 = load ptr, ptr %a162
  %call176 = call ptr @axm_tuple_new(i64 2)
  %cast177 = ptrtoint ptr %ld174 to i64
  call void @axm_tuple_set(ptr %call176, i64 0, i64 %cast177)
  %cast178 = ptrtoint ptr %ld175 to i64
  call void @axm_tuple_set(ptr %call176, i64 1, i64 %cast178)
  store ptr %call176, ptr %a170
  br label %ifend173
else172:
  %ld179 = load i64, ptr %a164
  %ld180 = load ptr, ptr %a152
  %ld181 = load i64, ptr %a52
  %call182 = call i64 @axm_int_to_index(i64 %ld181)
  %call183 = call i64 @axm_vec_at(ptr %ld180, i64 %call182)
  %call184 = call i64 @axm_int_div(i64 %ld179, i64 %call183)
  %ld185 = load ptr, ptr %a79
  %ld186 = load i64, ptr %a52
  %call187 = call i64 @axm_int_to_index(i64 %ld186)
  %call188 = call i64 @axm_vec_at(ptr %ld185, i64 %call187)
  %call189 = call i64 @axm_int_mod(i64 %call184, i64 %call188)
  store i64 %call189, ptr %a190
  %ld191 = load ptr, ptr %a146
  %ld192 = load ptr, ptr %a79
  %ld193 = load ptr, ptr %a152
  %ld194 = load i64, ptr %a164
  %ld195 = load i64, ptr %a52
  %call196 = call i64 @axm_fn_tensor_concat_base(ptr %ld191, ptr %ld192, ptr %ld193, i64 %ld194, i64 %ld195)
  store i64 %call196, ptr %a197
  %ld198 = load ptr, ptr %a149
  %ld199 = load ptr, ptr %a79
  %ld200 = load ptr, ptr %a152
  %ld201 = load i64, ptr %a164
  %ld202 = load i64, ptr %a52
  %call203 = call i64 @axm_fn_tensor_concat_base(ptr %ld198, ptr %ld199, ptr %ld200, i64 %ld201, i64 %ld202)
  store i64 %call203, ptr %a204
  %ld205 = load ptr, ptr %a162
  %ld206 = load i64, ptr %a190
  %ld207 = load i64, ptr %a160
  %call208 = call i32 @axm_int_cmp(i64 %ld206, i64 %ld207)
  %cmp209 = icmp eq i32 %call208, 0
  br i1 %cmp209, label %then211, label %else212
ifend173:
  %ld245 = load ptr, ptr %a170
  store ptr %ld245, ptr %a246
  br label %loop_exit247
then211:
  %ld214 = load ptr, ptr %a15
  %ld215 = load i64, ptr %a197
  %ld216 = load i64, ptr %a190
  %ld217 = load ptr, ptr %a146
  %ld218 = load i64, ptr %a52
  %call219 = call i64 @axm_int_to_index(i64 %ld218)
  %call220 = call i64 @axm_vec_at(ptr %ld217, i64 %call219)
  %call221 = call i64 @axm_int_mul(i64 %ld216, i64 %call220)
  %call222 = call i64 @axm_int_add(i64 %ld215, i64 %call221)
  %call223 = call i64 @axm_int_to_index(i64 %call222)
  %call224 = call i64 @axm_vec_at(ptr %ld214, i64 %call223)
  %cast225 = trunc i64 %call224 to i16
  store i16 %cast225, ptr %a210
  br label %ifend213
else212:
  %ld226 = load ptr, ptr %a19
  %ld227 = load i64, ptr %a204
  %ld228 = load i64, ptr %a190
  %ld229 = load i64, ptr %a160
  %call230 = call i64 @axm_int_sub(i64 %ld228, i64 %ld229)
  %ld231 = load ptr, ptr %a149
  %ld232 = load i64, ptr %a52
  %call233 = call i64 @axm_int_to_index(i64 %ld232)
  %call234 = call i64 @axm_vec_at(ptr %ld231, i64 %call233)
  %call235 = call i64 @axm_int_mul(i64 %call230, i64 %call234)
  %call236 = call i64 @axm_int_add(i64 %ld227, i64 %call235)
  %call237 = call i64 @axm_int_to_index(i64 %call236)
  %call238 = call i64 @axm_vec_at(ptr %ld226, i64 %call237)
  %cast239 = trunc i64 %call238 to i16
  store i16 %cast239, ptr %a210
  br label %ifend213
ifend213:
  %ld240 = load i16, ptr %a210
  %cast241 = sext i16 %ld240 to i64
  call void @axm_vec_push(ptr %ld205, i64 %cast241)
  %ld242 = load i64, ptr %a164
  %call243 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call244 = call i64 @axm_int_add(i64 %ld242, i64 %call243)
  store i64 %call244, ptr %a164
  br label %loop_header165
loop_exit247:
  %ld248 = load ptr, ptr %a246
  ret ptr %ld248
}


define internal i1 @axm_fn_tensor_f16_all_equal(ptr %p0, ptr %p1) {
entry:
  %a73 = alloca i1
  %a64 = alloca i1
  %a47 = alloca i1
  %a41 = alloca i64
  %a36 = alloca i1
  %a28 = alloca i64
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
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  store i64 %call27, ptr %a28
  %ld29 = load i64, ptr %a28
  %ld30 = load ptr, ptr %a22
  %call31 = call i64 @axm_vec_len(ptr %ld30)
  %call32 = call i64 @axm_int_from_i64(i64 %call31)
  %call33 = call i64 @axm_int_eq(i64 %ld29, i64 %call32)
  %cmp34 = icmp ne i64 %call33, 0
  %bin35 = xor i1 %cmp34, true
  br i1 %bin35, label %then37, label %else38
ifend14:
  %ld77 = load i1, ptr %a11
  ret i1 %ld77
then37:
  store i1 false, ptr %a36
  br label %ifend39
else38:
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call40, ptr %a41
  br label %loop_header42
ifend39:
  %ld76 = load i1, ptr %a36
  store i1 %ld76, ptr %a11
  br label %ifend14
loop_header42:
  %ld43 = load i64, ptr %a41
  %ld44 = load i64, ptr %a28
  %call45 = call i64 @axm_int_eq(i64 %ld43, i64 %ld44)
  %cmp46 = icmp ne i64 %call45, 0
  br i1 %cmp46, label %then48, label %else49
then48:
  store i1 true, ptr %a47
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a18
  %ld52 = load i64, ptr %a41
  %call53 = call i64 @axm_int_to_index(i64 %ld52)
  %call54 = call i64 @axm_vec_at(ptr %ld51, i64 %call53)
  %cast55 = trunc i64 %call54 to i16
  %ld56 = load ptr, ptr %a22
  %ld57 = load i64, ptr %a41
  %call58 = call i64 @axm_int_to_index(i64 %ld57)
  %call59 = call i64 @axm_vec_at(ptr %ld56, i64 %call58)
  %cast60 = trunc i64 %call59 to i16
  %cast61 = sext i16 %cast55 to i64
  %cast62 = sext i16 %cast60 to i64
  %cmp63 = icmp eq i64 %cast61, %cast62
  br i1 %cmp63, label %then65, label %else66
ifend50:
  %ld72 = load i1, ptr %a47
  store i1 %ld72, ptr %a73
  br label %loop_exit74
then65:
  %ld68 = load i64, ptr %a41
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call70 = call i64 @axm_int_add(i64 %ld68, i64 %call69)
  store i64 %call70, ptr %a41
  br label %loop_header42
else66:
  store i1 false, ptr %a64
  br label %ifend67
ifend67:
  %ld71 = load i1, ptr %a64
  store i1 %ld71, ptr %a47
  br label %ifend50
loop_exit74:
  %ld75 = load i1, ptr %a73
  store i1 %ld75, ptr %a36
  br label %ifend39
}


define internal i1 @axm_fn_tensor_f16_all_close(ptr %p0, ptr %p1, double %p2, double %p3) {
entry:
  %a91 = alloca i1
  %a82 = alloca i1
  %a66 = alloca double
  %a59 = alloca double
  %a49 = alloca i1
  %a43 = alloca i64
  %a38 = alloca i1
  %a30 = alloca i64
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
  %call29 = call i64 @axm_int_from_i64(i64 %call28)
  store i64 %call29, ptr %a30
  %ld31 = load i64, ptr %a30
  %ld32 = load ptr, ptr %a24
  %call33 = call i64 @axm_vec_len(ptr %ld32)
  %call34 = call i64 @axm_int_from_i64(i64 %call33)
  %call35 = call i64 @axm_int_eq(i64 %ld31, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  br i1 %bin37, label %then39, label %else40
ifend16:
  %ld95 = load i1, ptr %a13
  ret i1 %ld95
then39:
  store i1 false, ptr %a38
  br label %ifend41
else40:
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call42, ptr %a43
  br label %loop_header44
ifend41:
  %ld94 = load i1, ptr %a38
  store i1 %ld94, ptr %a13
  br label %ifend16
loop_header44:
  %ld45 = load i64, ptr %a43
  %ld46 = load i64, ptr %a30
  %call47 = call i64 @axm_int_eq(i64 %ld45, i64 %ld46)
  %cmp48 = icmp ne i64 %call47, 0
  br i1 %cmp48, label %then50, label %else51
then50:
  store i1 true, ptr %a49
  br label %ifend52
else51:
  %ld53 = load ptr, ptr %a20
  %ld54 = load i64, ptr %a43
  %call55 = call i64 @axm_int_to_index(i64 %ld54)
  %call56 = call i64 @axm_vec_at(ptr %ld53, i64 %call55)
  %cast57 = trunc i64 %call56 to i16
  %call58 = call double @axm_fn_f16_decode(i16 %cast57)
  store double %call58, ptr %a59
  %ld60 = load ptr, ptr %a24
  %ld61 = load i64, ptr %a43
  %call62 = call i64 @axm_int_to_index(i64 %ld61)
  %call63 = call i64 @axm_vec_at(ptr %ld60, i64 %call62)
  %cast64 = trunc i64 %call63 to i16
  %call65 = call double @axm_fn_f16_decode(i16 %cast64)
  store double %call65, ptr %a66
  %ld67 = load double, ptr %a59
  %ld68 = load double, ptr %a66
  %bin69 = fsub double %ld67, %ld68
  %cmp70 = fcmp olt double %bin69, 0.0
  %bin71 = fsub double 0.0, %bin69
  %sel72 = select i1 %cmp70, double %bin71, double %bin69
  %ld73 = load double, ptr %a4
  %ld74 = load double, ptr %a3
  %ld75 = load double, ptr %a66
  %cmp76 = fcmp olt double %ld75, 0.0
  %bin77 = fsub double 0.0, %ld75
  %sel78 = select i1 %cmp76, double %bin77, double %ld75
  %bin79 = fmul double %ld74, %sel78
  %bin80 = fadd double %ld73, %bin79
  %cmp81 = fcmp ole double %sel72, %bin80
  br i1 %cmp81, label %then83, label %else84
ifend52:
  %ld90 = load i1, ptr %a49
  store i1 %ld90, ptr %a91
  br label %loop_exit92
then83:
  %ld86 = load i64, ptr %a43
  %call87 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call88 = call i64 @axm_int_add(i64 %ld86, i64 %call87)
  store i64 %call88, ptr %a43
  br label %loop_header44
else84:
  store i1 false, ptr %a82
  br label %ifend85
ifend85:
  %ld89 = load i1, ptr %a82
  store i1 %ld89, ptr %a49
  br label %ifend52
loop_exit92:
  %ld93 = load i1, ptr %a91
  store i1 %ld93, ptr %a38
  br label %ifend41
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
  %call6 = call i64 @axm_int_from_i64(i64 %call5)
  ret i64 %call6
}


define internal i64 @axm_fn_tensor_f16_size(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  %call6 = call i64 @axm_int_from_i64(i64 %call5)
  ret i64 %call6
}


define internal ptr @axm_fn_tensor_f16_dtype(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  ret ptr @axm_str_58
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
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld8 = load ptr, ptr %a5
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_to_index(i64 %call7)
  %call12 = call i64 @axm_int_to_index(i64 %call10)
  %call13 = call ptr @axm_vec_slice(ptr %ld6, i64 %call11, i64 %call12)
  ret ptr %call13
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
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call10 = call i64 @axm_int_eq(i64 %call8, i64 %call9)
  %cmp11 = icmp ne i64 %call10, 0
  %bin12 = xor i1 %cmp11, true
  br i1 %bin12, label %when_then13, label %when_end14
when_then13:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_59)
  unreachable
when_end14:
  %ld15 = load ptr, ptr %a5
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call17 = call i64 @axm_int_to_index(i64 %call16)
  %call18 = call i64 @axm_vec_at(ptr %ld15, i64 %call17)
  %cast19 = trunc i64 %call18 to i16
  ret i16 %cast19
}


define internal ptr @axm_fn_tensor_f16_to_f64(ptr %p0) {
entry:
  %a45 = alloca ptr
  %a36 = alloca i16
  %a19 = alloca ptr
  %a13 = alloca i64
  %a11 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  br label %loop_header14
loop_header14:
  %ld15 = load i64, ptr %a13
  %ld16 = load i64, ptr %a9
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %ld16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load ptr, ptr %a11
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  %cast30 = ptrtoint ptr %ld27 to i64
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %cast30)
  store ptr %call28, ptr %a19
  br label %ifend22
else21:
  %ld31 = load ptr, ptr %a5
  %ld32 = load i64, ptr %a13
  %call33 = call i64 @axm_int_to_index(i64 %ld32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = trunc i64 %call34 to i16
  store i16 %cast35, ptr %a36
  %ld37 = load ptr, ptr %a11
  %ld38 = load i16, ptr %a36
  %call39 = call double @axm_fn_f16_decode(i16 %ld38)
  %cast40 = bitcast double %call39 to i64
  call void @axm_vec_push(ptr %ld37, i64 %cast40)
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call43 = call i64 @axm_int_add(i64 %ld41, i64 %call42)
  store i64 %call43, ptr %a13
  br label %loop_header14
ifend22:
  %ld44 = load ptr, ptr %a19
  store ptr %ld44, ptr %a45
  br label %loop_exit46
loop_exit46:
  %ld47 = load ptr, ptr %a45
  ret ptr %ld47
}


define internal ptr @axm_fn_tensor_f64_to_f16(ptr %p0) {
entry:
  %a45 = alloca ptr
  %a36 = alloca double
  %a19 = alloca ptr
  %a13 = alloca i64
  %a11 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  br label %loop_header14
loop_header14:
  %ld15 = load i64, ptr %a13
  %ld16 = load i64, ptr %a9
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %ld16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load ptr, ptr %a11
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  %cast30 = ptrtoint ptr %ld27 to i64
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %cast30)
  store ptr %call28, ptr %a19
  br label %ifend22
else21:
  %ld31 = load ptr, ptr %a5
  %ld32 = load i64, ptr %a13
  %call33 = call i64 @axm_int_to_index(i64 %ld32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = bitcast i64 %call34 to double
  store double %cast35, ptr %a36
  %ld37 = load ptr, ptr %a11
  %ld38 = load double, ptr %a36
  %call39 = call i16 @axm_fn_f16_encode(double %ld38)
  %cast40 = sext i16 %call39 to i64
  call void @axm_vec_push(ptr %ld37, i64 %cast40)
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call43 = call i64 @axm_int_add(i64 %ld41, i64 %call42)
  store i64 %call43, ptr %a13
  br label %loop_header14
ifend22:
  %ld44 = load ptr, ptr %a19
  store ptr %ld44, ptr %a45
  br label %loop_exit46
loop_exit46:
  %ld47 = load ptr, ptr %a45
  ret ptr %ld47
}


define internal ptr @axm_fn_tensor_f16_to_f32(ptr %p0) {
entry:
  %a47 = alloca ptr
  %a36 = alloca i16
  %a19 = alloca ptr
  %a13 = alloca i64
  %a11 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  br label %loop_header14
loop_header14:
  %ld15 = load i64, ptr %a13
  %ld16 = load i64, ptr %a9
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %ld16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load ptr, ptr %a11
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  %cast30 = ptrtoint ptr %ld27 to i64
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %cast30)
  store ptr %call28, ptr %a19
  br label %ifend22
else21:
  %ld31 = load ptr, ptr %a5
  %ld32 = load i64, ptr %a13
  %call33 = call i64 @axm_int_to_index(i64 %ld32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = trunc i64 %call34 to i16
  store i16 %cast35, ptr %a36
  %ld37 = load ptr, ptr %a11
  %ld38 = load i16, ptr %a36
  %call39 = call double @axm_fn_f16_decode(i16 %ld38)
  %cast40 = fptrunc double %call39 to float
  %cast41 = bitcast float %cast40 to i32
  %cast42 = zext i32 %cast41 to i64
  call void @axm_vec_push(ptr %ld37, i64 %cast42)
  %ld43 = load i64, ptr %a13
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call45 = call i64 @axm_int_add(i64 %ld43, i64 %call44)
  store i64 %call45, ptr %a13
  br label %loop_header14
ifend22:
  %ld46 = load ptr, ptr %a19
  store ptr %ld46, ptr %a47
  br label %loop_exit48
loop_exit48:
  %ld49 = load ptr, ptr %a47
  ret ptr %ld49
}


define internal ptr @axm_fn_tensor_f32_to_f16(ptr %p0) {
entry:
  %a47 = alloca ptr
  %a37 = alloca float
  %a19 = alloca ptr
  %a13 = alloca i64
  %a11 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  br label %loop_header14
loop_header14:
  %ld15 = load i64, ptr %a13
  %ld16 = load i64, ptr %a9
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %ld16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load ptr, ptr %a11
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  %cast30 = ptrtoint ptr %ld27 to i64
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %cast30)
  store ptr %call28, ptr %a19
  br label %ifend22
else21:
  %ld31 = load ptr, ptr %a5
  %ld32 = load i64, ptr %a13
  %call33 = call i64 @axm_int_to_index(i64 %ld32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = trunc i64 %call34 to i32
  %cast36 = bitcast i32 %cast35 to float
  store float %cast36, ptr %a37
  %ld38 = load ptr, ptr %a11
  %ld39 = load float, ptr %a37
  %cast40 = fpext float %ld39 to double
  %call41 = call i16 @axm_fn_f16_encode(double %cast40)
  %cast42 = sext i16 %call41 to i64
  call void @axm_vec_push(ptr %ld38, i64 %cast42)
  %ld43 = load i64, ptr %a13
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call45 = call i64 @axm_int_add(i64 %ld43, i64 %call44)
  store i64 %call45, ptr %a13
  br label %loop_header14
ifend22:
  %ld46 = load ptr, ptr %a19
  store ptr %ld46, ptr %a47
  br label %loop_exit48
loop_exit48:
  %ld49 = load ptr, ptr %a47
  ret ptr %ld49
}


define internal ptr @axm_fn_tensor_f16_add(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f16_sub(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call6 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f16_mul(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call6 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f16_div(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call6 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f16_maximum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call6 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f16_minimum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call6 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f16_pow(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call6 = call ptr @axm_fn_tensor_f16_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f16_neg(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_abs(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_sqrt(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_exp(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_log(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_sin(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_cos(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_square(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_62)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_reciprocal(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_relu(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_sigmoid(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f16_tanh(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call4 = call ptr @axm_fn_tensor_f16_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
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


define internal ptr @axm_fn_tensor_f16_reduce_sum(ptr %p0) {
entry:
  %a61 = alloca float
  %a58 = alloca float
  %a40 = alloca float
  %a34 = alloca float
  %a33 = alloca i64
  %a20 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %logic_next16, label %logic_short17
logic_end11:
  %ld19 = load i1, ptr %a10
  br i1 %ld19, label %then21, label %else22
logic_next16:
  %call18 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call18, ptr %a10
  br label %logic_end11
logic_short17:
  store i1 false, ptr %a10
  br label %logic_end11
then21:
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld25 = load ptr, ptr %a5
  %call26 = call ptr @axm_fn_cuda_f16_reduce(i64 %call24, ptr %ld25)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_to_index(i64 %call27)
  %call29 = call i64 @axm_vec_at(ptr %call26, i64 %call28)
  %cast30 = trunc i64 %call29 to i16
  %call31 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast30)
  store ptr %call31, ptr %a20
  br label %ifend23
else22:
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call32, ptr %a33
  store float 0.0, ptr %a34
  br label %loop_header35
ifend23:
  %ld66 = load ptr, ptr %a20
  ret ptr %ld66
loop_header35:
  %ld36 = load i64, ptr %a33
  %ld37 = load i64, ptr %a9
  %call38 = call i64 @axm_int_eq(i64 %ld36, i64 %ld37)
  %cmp39 = icmp ne i64 %call38, 0
  br i1 %cmp39, label %then41, label %else42
then41:
  %ld44 = load float, ptr %a34
  store float %ld44, ptr %a40
  br label %ifend43
else42:
  %ld45 = load i64, ptr %a33
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call47 = call i64 @axm_int_add(i64 %ld45, i64 %call46)
  %ld48 = load float, ptr %a34
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a33
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = trunc i64 %call52 to i16
  %call54 = call double @axm_fn_f16_decode(i16 %cast53)
  %cast55 = fptrunc double %call54 to float
  %bin56 = fadd float %ld48, %cast55
  store i64 %call47, ptr %a33
  store float %bin56, ptr %a34
  br label %loop_header35
ifend43:
  %ld57 = load float, ptr %a40
  store float %ld57, ptr %a58
  br label %loop_exit59
loop_exit59:
  %ld60 = load float, ptr %a58
  store float %ld60, ptr %a61
  %ld62 = load float, ptr %a61
  %cast63 = fpext float %ld62 to double
  %call64 = call i16 @axm_fn_f16_encode(double %cast63)
  %call65 = call ptr @axm_fn_tensor_f16_scalar(i16 %call64)
  store ptr %call65, ptr %a20
  br label %ifend23
}


define internal ptr @axm_fn_tensor_f16_reduce_prod(ptr %p0) {
entry:
  %a61 = alloca float
  %a58 = alloca float
  %a40 = alloca float
  %a34 = alloca float
  %a33 = alloca i64
  %a20 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %logic_next16, label %logic_short17
logic_end11:
  %ld19 = load i1, ptr %a10
  br i1 %ld19, label %then21, label %else22
logic_next16:
  %call18 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call18, ptr %a10
  br label %logic_end11
logic_short17:
  store i1 false, ptr %a10
  br label %logic_end11
then21:
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld25 = load ptr, ptr %a5
  %call26 = call ptr @axm_fn_cuda_f16_reduce(i64 %call24, ptr %ld25)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_to_index(i64 %call27)
  %call29 = call i64 @axm_vec_at(ptr %call26, i64 %call28)
  %cast30 = trunc i64 %call29 to i16
  %call31 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast30)
  store ptr %call31, ptr %a20
  br label %ifend23
else22:
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call32, ptr %a33
  store float 1.0, ptr %a34
  br label %loop_header35
ifend23:
  %ld66 = load ptr, ptr %a20
  ret ptr %ld66
loop_header35:
  %ld36 = load i64, ptr %a33
  %ld37 = load i64, ptr %a9
  %call38 = call i64 @axm_int_eq(i64 %ld36, i64 %ld37)
  %cmp39 = icmp ne i64 %call38, 0
  br i1 %cmp39, label %then41, label %else42
then41:
  %ld44 = load float, ptr %a34
  store float %ld44, ptr %a40
  br label %ifend43
else42:
  %ld45 = load i64, ptr %a33
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call47 = call i64 @axm_int_add(i64 %ld45, i64 %call46)
  %ld48 = load float, ptr %a34
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a33
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = trunc i64 %call52 to i16
  %call54 = call double @axm_fn_f16_decode(i16 %cast53)
  %cast55 = fptrunc double %call54 to float
  %bin56 = fmul float %ld48, %cast55
  store i64 %call47, ptr %a33
  store float %bin56, ptr %a34
  br label %loop_header35
ifend43:
  %ld57 = load float, ptr %a40
  store float %ld57, ptr %a58
  br label %loop_exit59
loop_exit59:
  %ld60 = load float, ptr %a58
  store float %ld60, ptr %a61
  %ld62 = load float, ptr %a61
  %cast63 = fpext float %ld62 to double
  %call64 = call i16 @axm_fn_f16_encode(double %cast63)
  %call65 = call ptr @axm_fn_tensor_f16_scalar(i16 %call64)
  store ptr %call65, ptr %a20
  br label %ifend23
}


define internal ptr @axm_fn_tensor_f16_reduce_mean(ptr %p0) {
entry:
  %a58 = alloca float
  %a55 = alloca float
  %a37 = alloca float
  %a31 = alloca float
  %a30 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_66)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f16_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = trunc i64 %call26 to i16
  %call28 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast27)
  store ptr %call28, ptr %a17
  br label %ifend20
else19:
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call29, ptr %a30
  store float 0.0, ptr %a31
  br label %loop_header32
ifend20:
  %ld67 = load ptr, ptr %a17
  ret ptr %ld67
loop_header32:
  %ld33 = load i64, ptr %a30
  %ld34 = load i64, ptr %a9
  %call35 = call i64 @axm_int_eq(i64 %ld33, i64 %ld34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %then38, label %else39
then38:
  %ld41 = load float, ptr %a31
  store float %ld41, ptr %a37
  br label %ifend40
else39:
  %ld42 = load i64, ptr %a30
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_add(i64 %ld42, i64 %call43)
  %ld45 = load float, ptr %a31
  %ld46 = load ptr, ptr %a5
  %ld47 = load i64, ptr %a30
  %call48 = call i64 @axm_int_to_index(i64 %ld47)
  %call49 = call i64 @axm_vec_at(ptr %ld46, i64 %call48)
  %cast50 = trunc i64 %call49 to i16
  %call51 = call double @axm_fn_f16_decode(i16 %cast50)
  %cast52 = fptrunc double %call51 to float
  %bin53 = fadd float %ld45, %cast52
  store i64 %call44, ptr %a30
  store float %bin53, ptr %a31
  br label %loop_header32
ifend40:
  %ld54 = load float, ptr %a37
  store float %ld54, ptr %a55
  br label %loop_exit56
loop_exit56:
  %ld57 = load float, ptr %a55
  store float %ld57, ptr %a58
  %ld59 = load float, ptr %a58
  %ld60 = load i64, ptr %a9
  %call61 = call double @axm_int_to_f64(i64 %ld60)
  %cast62 = fptrunc double %call61 to float
  %bin63 = fdiv float %ld59, %cast62
  %cast64 = fpext float %bin63 to double
  %call65 = call i16 @axm_fn_f16_encode(double %cast64)
  %call66 = call ptr @axm_fn_tensor_f16_scalar(i16 %call65)
  store ptr %call66, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f16_reduce_max(ptr %p0) {
entry:
  %a74 = alloca float
  %a71 = alloca float
  %a63 = alloca float
  %a56 = alloca float
  %a44 = alloca float
  %a38 = alloca float
  %a30 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_67)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f16_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = trunc i64 %call26 to i16
  %call28 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast27)
  store ptr %call28, ptr %a17
  br label %ifend20
else19:
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a5
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call33 = call i64 @axm_int_to_index(i64 %call32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = trunc i64 %call34 to i16
  %call36 = call double @axm_fn_f16_decode(i16 %cast35)
  %cast37 = fptrunc double %call36 to float
  store float %cast37, ptr %a38
  br label %loop_header39
ifend20:
  %ld79 = load ptr, ptr %a17
  ret ptr %ld79
loop_header39:
  %ld40 = load i64, ptr %a30
  %ld41 = load i64, ptr %a9
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %ld41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
then45:
  %ld48 = load float, ptr %a38
  store float %ld48, ptr %a44
  br label %ifend47
else46:
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a30
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = trunc i64 %call52 to i16
  %call54 = call double @axm_fn_f16_decode(i16 %cast53)
  %cast55 = fptrunc double %call54 to float
  store float %cast55, ptr %a56
  %ld57 = load i64, ptr %a30
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call59 = call i64 @axm_int_add(i64 %ld57, i64 %call58)
  %ld60 = load float, ptr %a56
  %ld61 = load float, ptr %a38
  %cmp62 = fcmp ogt float %ld60, %ld61
  br i1 %cmp62, label %then64, label %else65
ifend47:
  %ld70 = load float, ptr %a44
  store float %ld70, ptr %a71
  br label %loop_exit72
then64:
  %ld67 = load float, ptr %a56
  store float %ld67, ptr %a63
  br label %ifend66
else65:
  %ld68 = load float, ptr %a38
  store float %ld68, ptr %a63
  br label %ifend66
ifend66:
  %ld69 = load float, ptr %a63
  store i64 %call59, ptr %a30
  store float %ld69, ptr %a38
  br label %loop_header39
loop_exit72:
  %ld73 = load float, ptr %a71
  store float %ld73, ptr %a74
  %ld75 = load float, ptr %a74
  %cast76 = fpext float %ld75 to double
  %call77 = call i16 @axm_fn_f16_encode(double %cast76)
  %call78 = call ptr @axm_fn_tensor_f16_scalar(i16 %call77)
  store ptr %call78, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f16_reduce_min(ptr %p0) {
entry:
  %a74 = alloca float
  %a71 = alloca float
  %a63 = alloca float
  %a56 = alloca float
  %a44 = alloca float
  %a38 = alloca float
  %a30 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_68)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f16_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = trunc i64 %call26 to i16
  %call28 = call ptr @axm_fn_tensor_f16_scalar(i16 %cast27)
  store ptr %call28, ptr %a17
  br label %ifend20
else19:
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a5
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call33 = call i64 @axm_int_to_index(i64 %call32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = trunc i64 %call34 to i16
  %call36 = call double @axm_fn_f16_decode(i16 %cast35)
  %cast37 = fptrunc double %call36 to float
  store float %cast37, ptr %a38
  br label %loop_header39
ifend20:
  %ld79 = load ptr, ptr %a17
  ret ptr %ld79
loop_header39:
  %ld40 = load i64, ptr %a30
  %ld41 = load i64, ptr %a9
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %ld41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
then45:
  %ld48 = load float, ptr %a38
  store float %ld48, ptr %a44
  br label %ifend47
else46:
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a30
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = trunc i64 %call52 to i16
  %call54 = call double @axm_fn_f16_decode(i16 %cast53)
  %cast55 = fptrunc double %call54 to float
  store float %cast55, ptr %a56
  %ld57 = load i64, ptr %a30
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call59 = call i64 @axm_int_add(i64 %ld57, i64 %call58)
  %ld60 = load float, ptr %a56
  %ld61 = load float, ptr %a38
  %cmp62 = fcmp olt float %ld60, %ld61
  br i1 %cmp62, label %then64, label %else65
ifend47:
  %ld70 = load float, ptr %a44
  store float %ld70, ptr %a71
  br label %loop_exit72
then64:
  %ld67 = load float, ptr %a56
  store float %ld67, ptr %a63
  br label %ifend66
else65:
  %ld68 = load float, ptr %a38
  store float %ld68, ptr %a63
  br label %ifend66
ifend66:
  %ld69 = load float, ptr %a63
  store i64 %call59, ptr %a30
  store float %ld69, ptr %a38
  br label %loop_header39
loop_exit72:
  %ld73 = load float, ptr %a71
  store float %ld73, ptr %a74
  %ld75 = load float, ptr %a74
  %cast76 = fpext float %ld75 to double
  %call77 = call i16 @axm_fn_f16_encode(double %cast76)
  %call78 = call ptr @axm_fn_tensor_f16_scalar(i16 %call77)
  store ptr %call78, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f16_axis_sum(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a271 = alloca float
  %a268 = alloca float
  %a265 = alloca float
  %a241 = alloca float
  %a235 = alloca float
  %a234 = alloca i64
  %a232 = alloca i64
  %a226 = alloca i64
  %a222 = alloca i64
  %a218 = alloca i64
  %a210 = alloca i64
  %a208 = alloca ptr
  %a200 = alloca ptr
  %a184 = alloca i64
  %a178 = alloca ptr
  %a168 = alloca i1
  %a156 = alloca i1
  %a155 = alloca i64
  %a150 = alloca i64
  %a147 = alloca i64
  %a132 = alloca i64
  %a126 = alloca i64
  %a124 = alloca i64
  %a122 = alloca i64
  %a119 = alloca i64
  %a104 = alloca i64
  %a98 = alloca i64
  %a96 = alloca i64
  %a78 = alloca i64
  %a70 = alloca i64
  %a68 = alloca ptr
  %a62 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load i64, ptr %a15
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_69)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a15
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a15
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  %ld51 = load i64, ptr %a2
  %ld52 = load i64, ptr %a15
  %call53 = call ptr @axm_vec_new(i64 0)
  %call54 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call54, i64 %ld51)
  %call55 = call ptr @axm_sb_finish(ptr %call54)
  %cast56 = ptrtoint ptr %call55 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast56)
  %call57 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call57, i64 %ld52)
  %call58 = call ptr @axm_sb_finish(ptr %call57)
  %cast59 = ptrtoint ptr %call58 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast59)
  %call60 = call ptr @axm_fmt(ptr @axm_str_70, ptr %call53)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call60)
  unreachable
when_end50:
  %call61 = call ptr @axm_vec_new(i64 0)
  store ptr %call61, ptr %a62
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld64 = load i64, ptr %a15
  %call65 = call i64 @axm_int_from_i64(i64 0)
  %call66 = call i64 @axm_int_from_i64(i64 1)
  %call67 = call ptr @axm_range(i64 %call63, i64 %ld64, i64 %call66)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_vec_len(ptr %call67)
  store i64 0, ptr %a70
  br label %iter_hdr71
iter_hdr71:
  %ld74 = load i64, ptr %a70
  %cmp75 = icmp slt i64 %ld74, %call69
  br i1 %cmp75, label %iter_body72, label %iter_exit73
iter_body72:
  %ld76 = load ptr, ptr %a68
  %call77 = call i64 @axm_vec_at(ptr %ld76, i64 %ld74)
  store i64 %call77, ptr %a78
  %ld79 = load i64, ptr %a78
  %ld80 = load i64, ptr %a35
  %call81 = call i64 @axm_int_eq(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i64 %call81, 0
  %bin83 = xor i1 %cmp82, true
  br i1 %bin83, label %when_then84, label %when_end85
iter_exit73:
  %ld93 = load i64, ptr %a35
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call95 = call i64 @axm_int_add(i64 %ld93, i64 %call94)
  store i64 %call95, ptr %a96
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call97, ptr %a98
  br label %loop_header99
when_then84:
  %ld86 = load ptr, ptr %a62
  %ld87 = load ptr, ptr %a7
  %ld88 = load i64, ptr %a78
  %call89 = call i64 @axm_int_to_index(i64 %ld88)
  %call90 = call i64 @axm_vec_at(ptr %ld87, i64 %call89)
  call void @axm_vec_push(ptr %ld86, i64 %call90)
  br label %when_end85
when_end85:
  %ld91 = load i64, ptr %a70
  %bin92 = add i64 %ld91, 1
  store i64 %bin92, ptr %a70
  br label %iter_hdr71
loop_header99:
  %ld100 = load i64, ptr %a96
  %ld101 = load i64, ptr %a15
  %call102 = call i64 @axm_int_eq(i64 %ld100, i64 %ld101)
  %cmp103 = icmp ne i64 %call102, 0
  br i1 %cmp103, label %then105, label %else106
then105:
  %ld108 = load i64, ptr %a98
  store i64 %ld108, ptr %a104
  br label %ifend107
else106:
  %ld109 = load i64, ptr %a96
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call111 = call i64 @axm_int_add(i64 %ld109, i64 %call110)
  %ld112 = load i64, ptr %a98
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a96
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %call117 = call i64 @axm_int_mul(i64 %ld112, i64 %call116)
  store i64 %call111, ptr %a96
  store i64 %call117, ptr %a98
  br label %loop_header99
ifend107:
  %ld118 = load i64, ptr %a104
  store i64 %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load i64, ptr %a119
  store i64 %ld121, ptr %a122
  %call123 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call125, ptr %a126
  br label %loop_header127
loop_header127:
  %ld128 = load i64, ptr %a124
  %ld129 = load i64, ptr %a35
  %call130 = call i64 @axm_int_eq(i64 %ld128, i64 %ld129)
  %cmp131 = icmp ne i64 %call130, 0
  br i1 %cmp131, label %then133, label %else134
then133:
  %ld136 = load i64, ptr %a126
  store i64 %ld136, ptr %a132
  br label %ifend135
else134:
  %ld137 = load i64, ptr %a124
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call139 = call i64 @axm_int_add(i64 %ld137, i64 %call138)
  %ld140 = load i64, ptr %a126
  %ld141 = load ptr, ptr %a7
  %ld142 = load i64, ptr %a124
  %call143 = call i64 @axm_int_to_index(i64 %ld142)
  %call144 = call i64 @axm_vec_at(ptr %ld141, i64 %call143)
  %call145 = call i64 @axm_int_mul(i64 %ld140, i64 %call144)
  store i64 %call139, ptr %a124
  store i64 %call145, ptr %a126
  br label %loop_header127
ifend135:
  %ld146 = load i64, ptr %a132
  store i64 %ld146, ptr %a147
  br label %loop_exit148
loop_exit148:
  %ld149 = load i64, ptr %a147
  store i64 %ld149, ptr %a150
  %ld151 = load ptr, ptr %a7
  %ld152 = load i64, ptr %a35
  %call153 = call i64 @axm_int_to_index(i64 %ld152)
  %call154 = call i64 @axm_vec_at(ptr %ld151, i64 %call153)
  store i64 %call154, ptr %a155
  %ld158 = load i1, ptr %a3
  br i1 %ld158, label %logic_next159, label %logic_short160
logic_end157:
  %ld165 = load i1, ptr %a156
  br i1 %ld165, label %when_then166, label %when_end167
logic_next159:
  %ld161 = load i64, ptr %a155
  %call162 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call163 = call i64 @axm_int_eq(i64 %ld161, i64 %call162)
  %cmp164 = icmp ne i64 %call163, 0
  store i1 %cmp164, ptr %a156
  br label %logic_end157
logic_short160:
  store i1 false, ptr %a156
  br label %logic_end157
when_then166:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_71)
  unreachable
when_end167:
  %ld170 = load i64, ptr %a155
  %call171 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call172 = call i32 @axm_int_cmp(i64 %ld170, i64 %call171)
  %cmp173 = icmp eq i32 %call172, 2
  br i1 %cmp173, label %logic_next174, label %logic_short175
logic_end169:
  %ld177 = load i1, ptr %a168
  br i1 %ld177, label %then179, label %else180
logic_next174:
  %call176 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call176, ptr %a168
  br label %logic_end169
logic_short175:
  store i1 false, ptr %a168
  br label %logic_end169
then179:
  %ld182 = load ptr, ptr %a62
  %ld183 = load i1, ptr %a3
  br i1 %ld183, label %then185, label %else186
else180:
  %call199 = call ptr @axm_vec_new(i64 0)
  store ptr %call199, ptr %a200
  %call201 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld202 = load i64, ptr %a150
  %ld203 = load i64, ptr %a122
  %call204 = call i64 @axm_int_mul(i64 %ld202, i64 %ld203)
  %call205 = call i64 @axm_int_from_i64(i64 0)
  %call206 = call i64 @axm_int_from_i64(i64 1)
  %call207 = call ptr @axm_range(i64 %call201, i64 %call204, i64 %call206)
  store ptr %call207, ptr %a208
  %call209 = call i64 @axm_vec_len(ptr %call207)
  store i64 0, ptr %a210
  br label %iter_hdr211
ifend181:
  %ld292 = load ptr, ptr %a178
  ret ptr %ld292
then185:
  %call188 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call188, ptr %a184
  br label %ifend187
else186:
  %call189 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call189, ptr %a184
  br label %ifend187
ifend187:
  %ld190 = load i64, ptr %a184
  %ld191 = load ptr, ptr %a11
  %ld192 = load i64, ptr %a150
  %ld193 = load i64, ptr %a122
  %ld194 = load i64, ptr %a155
  %call195 = call ptr @axm_fn_cuda_f16_axis(i64 %ld190, ptr %ld191, i64 %ld192, i64 %ld193, i64 %ld194)
  %call196 = call ptr @axm_tuple_new(i64 2)
  %cast197 = ptrtoint ptr %ld182 to i64
  call void @axm_tuple_set(ptr %call196, i64 0, i64 %cast197)
  %cast198 = ptrtoint ptr %call195 to i64
  call void @axm_tuple_set(ptr %call196, i64 1, i64 %cast198)
  store ptr %call196, ptr %a178
  br label %ifend181
iter_hdr211:
  %ld214 = load i64, ptr %a210
  %cmp215 = icmp slt i64 %ld214, %call209
  br i1 %cmp215, label %iter_body212, label %iter_exit213
iter_body212:
  %ld216 = load ptr, ptr %a208
  %call217 = call i64 @axm_vec_at(ptr %ld216, i64 %ld214)
  store i64 %call217, ptr %a218
  %ld219 = load i64, ptr %a218
  %ld220 = load i64, ptr %a122
  %call221 = call i64 @axm_int_div(i64 %ld219, i64 %ld220)
  store i64 %call221, ptr %a222
  %ld223 = load i64, ptr %a218
  %ld224 = load i64, ptr %a122
  %call225 = call i64 @axm_int_mod(i64 %ld223, i64 %ld224)
  store i64 %call225, ptr %a226
  %ld227 = load i64, ptr %a222
  %ld228 = load i64, ptr %a155
  %call229 = call i64 @axm_int_mul(i64 %ld227, i64 %ld228)
  %ld230 = load i64, ptr %a122
  %call231 = call i64 @axm_int_mul(i64 %call229, i64 %ld230)
  store i64 %call231, ptr %a232
  %call233 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call233, ptr %a234
  store float 0.0, ptr %a235
  br label %loop_header236
iter_exit213:
  %ld287 = load ptr, ptr %a62
  %ld288 = load ptr, ptr %a200
  %call289 = call ptr @axm_tuple_new(i64 2)
  %cast290 = ptrtoint ptr %ld287 to i64
  call void @axm_tuple_set(ptr %call289, i64 0, i64 %cast290)
  %cast291 = ptrtoint ptr %ld288 to i64
  call void @axm_tuple_set(ptr %call289, i64 1, i64 %cast291)
  store ptr %call289, ptr %a178
  br label %ifend181
loop_header236:
  %ld237 = load i64, ptr %a234
  %ld238 = load i64, ptr %a155
  %call239 = call i64 @axm_int_eq(i64 %ld237, i64 %ld238)
  %cmp240 = icmp ne i64 %call239, 0
  br i1 %cmp240, label %then242, label %else243
then242:
  %ld245 = load float, ptr %a235
  store float %ld245, ptr %a241
  br label %ifend244
else243:
  %ld246 = load i64, ptr %a234
  %call247 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call248 = call i64 @axm_int_add(i64 %ld246, i64 %call247)
  %ld249 = load float, ptr %a235
  %ld250 = load ptr, ptr %a11
  %ld251 = load i64, ptr %a232
  %ld252 = load i64, ptr %a226
  %call253 = call i64 @axm_int_add(i64 %ld251, i64 %ld252)
  %ld254 = load i64, ptr %a234
  %ld255 = load i64, ptr %a122
  %call256 = call i64 @axm_int_mul(i64 %ld254, i64 %ld255)
  %call257 = call i64 @axm_int_add(i64 %call253, i64 %call256)
  %call258 = call i64 @axm_int_to_index(i64 %call257)
  %call259 = call i64 @axm_vec_at(ptr %ld250, i64 %call258)
  %cast260 = trunc i64 %call259 to i16
  %call261 = call double @axm_fn_f16_decode(i16 %cast260)
  %cast262 = fptrunc double %call261 to float
  %bin263 = fadd float %ld249, %cast262
  store i64 %call248, ptr %a234
  store float %bin263, ptr %a235
  br label %loop_header236
ifend244:
  %ld264 = load float, ptr %a241
  store float %ld264, ptr %a265
  br label %loop_exit266
loop_exit266:
  %ld267 = load float, ptr %a265
  store float %ld267, ptr %a268
  %ld269 = load ptr, ptr %a200
  %ld270 = load i1, ptr %a3
  br i1 %ld270, label %then272, label %else273
then272:
  %ld275 = load float, ptr %a268
  %ld276 = load i64, ptr %a155
  %call277 = call double @axm_int_to_f64(i64 %ld276)
  %cast278 = fptrunc double %call277 to float
  %bin279 = fdiv float %ld275, %cast278
  store float %bin279, ptr %a271
  br label %ifend274
else273:
  %ld280 = load float, ptr %a268
  store float %ld280, ptr %a271
  br label %ifend274
ifend274:
  %ld281 = load float, ptr %a271
  %cast282 = fpext float %ld281 to double
  %call283 = call i16 @axm_fn_f16_encode(double %cast282)
  %cast284 = sext i16 %call283 to i64
  call void @axm_vec_push(ptr %ld269, i64 %cast284)
  %ld285 = load i64, ptr %a210
  %bin286 = add i64 %ld285, 1
  store i64 %bin286, ptr %a210
  br label %iter_hdr211
}


define internal ptr @axm_fn_tensor_f16_axis_extreme(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a287 = alloca float
  %a284 = alloca float
  %a275 = alloca float
  %a265 = alloca float
  %a258 = alloca float
  %a253 = alloca float
  %a235 = alloca float
  %a229 = alloca float
  %a219 = alloca i64
  %a217 = alloca i64
  %a211 = alloca i64
  %a207 = alloca i64
  %a203 = alloca i64
  %a195 = alloca i64
  %a193 = alloca ptr
  %a185 = alloca ptr
  %a169 = alloca i64
  %a163 = alloca ptr
  %a155 = alloca i64
  %a150 = alloca i64
  %a147 = alloca i64
  %a132 = alloca i64
  %a126 = alloca i64
  %a124 = alloca i64
  %a122 = alloca i64
  %a119 = alloca i64
  %a104 = alloca i64
  %a98 = alloca i64
  %a96 = alloca i64
  %a78 = alloca i64
  %a70 = alloca i64
  %a68 = alloca ptr
  %a62 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load i64, ptr %a15
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_69)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a15
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a15
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  %ld51 = load i64, ptr %a2
  %ld52 = load i64, ptr %a15
  %call53 = call ptr @axm_vec_new(i64 0)
  %call54 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call54, i64 %ld51)
  %call55 = call ptr @axm_sb_finish(ptr %call54)
  %cast56 = ptrtoint ptr %call55 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast56)
  %call57 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call57, i64 %ld52)
  %call58 = call ptr @axm_sb_finish(ptr %call57)
  %cast59 = ptrtoint ptr %call58 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast59)
  %call60 = call ptr @axm_fmt(ptr @axm_str_70, ptr %call53)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call60)
  unreachable
when_end50:
  %call61 = call ptr @axm_vec_new(i64 0)
  store ptr %call61, ptr %a62
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld64 = load i64, ptr %a15
  %call65 = call i64 @axm_int_from_i64(i64 0)
  %call66 = call i64 @axm_int_from_i64(i64 1)
  %call67 = call ptr @axm_range(i64 %call63, i64 %ld64, i64 %call66)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_vec_len(ptr %call67)
  store i64 0, ptr %a70
  br label %iter_hdr71
iter_hdr71:
  %ld74 = load i64, ptr %a70
  %cmp75 = icmp slt i64 %ld74, %call69
  br i1 %cmp75, label %iter_body72, label %iter_exit73
iter_body72:
  %ld76 = load ptr, ptr %a68
  %call77 = call i64 @axm_vec_at(ptr %ld76, i64 %ld74)
  store i64 %call77, ptr %a78
  %ld79 = load i64, ptr %a78
  %ld80 = load i64, ptr %a35
  %call81 = call i64 @axm_int_eq(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i64 %call81, 0
  %bin83 = xor i1 %cmp82, true
  br i1 %bin83, label %when_then84, label %when_end85
iter_exit73:
  %ld93 = load i64, ptr %a35
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call95 = call i64 @axm_int_add(i64 %ld93, i64 %call94)
  store i64 %call95, ptr %a96
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call97, ptr %a98
  br label %loop_header99
when_then84:
  %ld86 = load ptr, ptr %a62
  %ld87 = load ptr, ptr %a7
  %ld88 = load i64, ptr %a78
  %call89 = call i64 @axm_int_to_index(i64 %ld88)
  %call90 = call i64 @axm_vec_at(ptr %ld87, i64 %call89)
  call void @axm_vec_push(ptr %ld86, i64 %call90)
  br label %when_end85
when_end85:
  %ld91 = load i64, ptr %a70
  %bin92 = add i64 %ld91, 1
  store i64 %bin92, ptr %a70
  br label %iter_hdr71
loop_header99:
  %ld100 = load i64, ptr %a96
  %ld101 = load i64, ptr %a15
  %call102 = call i64 @axm_int_eq(i64 %ld100, i64 %ld101)
  %cmp103 = icmp ne i64 %call102, 0
  br i1 %cmp103, label %then105, label %else106
then105:
  %ld108 = load i64, ptr %a98
  store i64 %ld108, ptr %a104
  br label %ifend107
else106:
  %ld109 = load i64, ptr %a96
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call111 = call i64 @axm_int_add(i64 %ld109, i64 %call110)
  %ld112 = load i64, ptr %a98
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a96
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %call117 = call i64 @axm_int_mul(i64 %ld112, i64 %call116)
  store i64 %call111, ptr %a96
  store i64 %call117, ptr %a98
  br label %loop_header99
ifend107:
  %ld118 = load i64, ptr %a104
  store i64 %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load i64, ptr %a119
  store i64 %ld121, ptr %a122
  %call123 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call125, ptr %a126
  br label %loop_header127
loop_header127:
  %ld128 = load i64, ptr %a124
  %ld129 = load i64, ptr %a35
  %call130 = call i64 @axm_int_eq(i64 %ld128, i64 %ld129)
  %cmp131 = icmp ne i64 %call130, 0
  br i1 %cmp131, label %then133, label %else134
then133:
  %ld136 = load i64, ptr %a126
  store i64 %ld136, ptr %a132
  br label %ifend135
else134:
  %ld137 = load i64, ptr %a124
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call139 = call i64 @axm_int_add(i64 %ld137, i64 %call138)
  %ld140 = load i64, ptr %a126
  %ld141 = load ptr, ptr %a7
  %ld142 = load i64, ptr %a124
  %call143 = call i64 @axm_int_to_index(i64 %ld142)
  %call144 = call i64 @axm_vec_at(ptr %ld141, i64 %call143)
  %call145 = call i64 @axm_int_mul(i64 %ld140, i64 %call144)
  store i64 %call139, ptr %a124
  store i64 %call145, ptr %a126
  br label %loop_header127
ifend135:
  %ld146 = load i64, ptr %a132
  store i64 %ld146, ptr %a147
  br label %loop_exit148
loop_exit148:
  %ld149 = load i64, ptr %a147
  store i64 %ld149, ptr %a150
  %ld151 = load ptr, ptr %a7
  %ld152 = load i64, ptr %a35
  %call153 = call i64 @axm_int_to_index(i64 %ld152)
  %call154 = call i64 @axm_vec_at(ptr %ld151, i64 %call153)
  store i64 %call154, ptr %a155
  %ld156 = load i64, ptr %a155
  %call157 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call158 = call i64 @axm_int_eq(i64 %ld156, i64 %call157)
  %cmp159 = icmp ne i64 %call158, 0
  br i1 %cmp159, label %when_then160, label %when_end161
when_then160:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_72)
  unreachable
when_end161:
  %call162 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call162, label %then164, label %else165
then164:
  %ld167 = load ptr, ptr %a62
  %ld168 = load i1, ptr %a3
  br i1 %ld168, label %then170, label %else171
else165:
  %call184 = call ptr @axm_vec_new(i64 0)
  store ptr %call184, ptr %a185
  %call186 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld187 = load i64, ptr %a150
  %ld188 = load i64, ptr %a122
  %call189 = call i64 @axm_int_mul(i64 %ld187, i64 %ld188)
  %call190 = call i64 @axm_int_from_i64(i64 0)
  %call191 = call i64 @axm_int_from_i64(i64 1)
  %call192 = call ptr @axm_range(i64 %call186, i64 %call189, i64 %call191)
  store ptr %call192, ptr %a193
  %call194 = call i64 @axm_vec_len(ptr %call192)
  store i64 0, ptr %a195
  br label %iter_hdr196
ifend166:
  %ld300 = load ptr, ptr %a163
  ret ptr %ld300
then170:
  %call173 = call i64 @axm_int_from_str(ptr @axm_str_3)
  store i64 %call173, ptr %a169
  br label %ifend172
else171:
  %call174 = call i64 @axm_int_from_str(ptr @axm_str_9)
  store i64 %call174, ptr %a169
  br label %ifend172
ifend172:
  %ld175 = load i64, ptr %a169
  %ld176 = load ptr, ptr %a11
  %ld177 = load i64, ptr %a150
  %ld178 = load i64, ptr %a122
  %ld179 = load i64, ptr %a155
  %call180 = call ptr @axm_fn_cuda_f16_axis(i64 %ld175, ptr %ld176, i64 %ld177, i64 %ld178, i64 %ld179)
  %call181 = call ptr @axm_tuple_new(i64 2)
  %cast182 = ptrtoint ptr %ld167 to i64
  call void @axm_tuple_set(ptr %call181, i64 0, i64 %cast182)
  %cast183 = ptrtoint ptr %call180 to i64
  call void @axm_tuple_set(ptr %call181, i64 1, i64 %cast183)
  store ptr %call181, ptr %a163
  br label %ifend166
iter_hdr196:
  %ld199 = load i64, ptr %a195
  %cmp200 = icmp slt i64 %ld199, %call194
  br i1 %cmp200, label %iter_body197, label %iter_exit198
iter_body197:
  %ld201 = load ptr, ptr %a193
  %call202 = call i64 @axm_vec_at(ptr %ld201, i64 %ld199)
  store i64 %call202, ptr %a203
  %ld204 = load i64, ptr %a203
  %ld205 = load i64, ptr %a122
  %call206 = call i64 @axm_int_div(i64 %ld204, i64 %ld205)
  store i64 %call206, ptr %a207
  %ld208 = load i64, ptr %a203
  %ld209 = load i64, ptr %a122
  %call210 = call i64 @axm_int_mod(i64 %ld208, i64 %ld209)
  store i64 %call210, ptr %a211
  %ld212 = load i64, ptr %a207
  %ld213 = load i64, ptr %a155
  %call214 = call i64 @axm_int_mul(i64 %ld212, i64 %ld213)
  %ld215 = load i64, ptr %a122
  %call216 = call i64 @axm_int_mul(i64 %call214, i64 %ld215)
  store i64 %call216, ptr %a217
  %call218 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call218, ptr %a219
  %ld220 = load ptr, ptr %a11
  %ld221 = load i64, ptr %a217
  %ld222 = load i64, ptr %a211
  %call223 = call i64 @axm_int_add(i64 %ld221, i64 %ld222)
  %call224 = call i64 @axm_int_to_index(i64 %call223)
  %call225 = call i64 @axm_vec_at(ptr %ld220, i64 %call224)
  %cast226 = trunc i64 %call225 to i16
  %call227 = call double @axm_fn_f16_decode(i16 %cast226)
  %cast228 = fptrunc double %call227 to float
  store float %cast228, ptr %a229
  br label %loop_header230
iter_exit198:
  %ld295 = load ptr, ptr %a62
  %ld296 = load ptr, ptr %a185
  %call297 = call ptr @axm_tuple_new(i64 2)
  %cast298 = ptrtoint ptr %ld295 to i64
  call void @axm_tuple_set(ptr %call297, i64 0, i64 %cast298)
  %cast299 = ptrtoint ptr %ld296 to i64
  call void @axm_tuple_set(ptr %call297, i64 1, i64 %cast299)
  store ptr %call297, ptr %a163
  br label %ifend166
loop_header230:
  %ld231 = load i64, ptr %a219
  %ld232 = load i64, ptr %a155
  %call233 = call i64 @axm_int_eq(i64 %ld231, i64 %ld232)
  %cmp234 = icmp ne i64 %call233, 0
  br i1 %cmp234, label %then236, label %else237
then236:
  %ld239 = load float, ptr %a229
  store float %ld239, ptr %a235
  br label %ifend238
else237:
  %ld240 = load ptr, ptr %a11
  %ld241 = load i64, ptr %a217
  %ld242 = load i64, ptr %a211
  %call243 = call i64 @axm_int_add(i64 %ld241, i64 %ld242)
  %ld244 = load i64, ptr %a219
  %ld245 = load i64, ptr %a122
  %call246 = call i64 @axm_int_mul(i64 %ld244, i64 %ld245)
  %call247 = call i64 @axm_int_add(i64 %call243, i64 %call246)
  %call248 = call i64 @axm_int_to_index(i64 %call247)
  %call249 = call i64 @axm_vec_at(ptr %ld240, i64 %call248)
  %cast250 = trunc i64 %call249 to i16
  %call251 = call double @axm_fn_f16_decode(i16 %cast250)
  %cast252 = fptrunc double %call251 to float
  store float %cast252, ptr %a253
  %ld254 = load i64, ptr %a219
  %call255 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call256 = call i64 @axm_int_add(i64 %ld254, i64 %call255)
  %ld257 = load i1, ptr %a3
  br i1 %ld257, label %then259, label %else260
ifend238:
  %ld283 = load float, ptr %a235
  store float %ld283, ptr %a284
  br label %loop_exit285
then259:
  %ld262 = load float, ptr %a253
  %ld263 = load float, ptr %a229
  %cmp264 = fcmp ogt float %ld262, %ld263
  br i1 %cmp264, label %then266, label %else267
else260:
  %ld272 = load float, ptr %a253
  %ld273 = load float, ptr %a229
  %cmp274 = fcmp olt float %ld272, %ld273
  br i1 %cmp274, label %then276, label %else277
ifend261:
  %ld282 = load float, ptr %a258
  store i64 %call256, ptr %a219
  store float %ld282, ptr %a229
  br label %loop_header230
then266:
  %ld269 = load float, ptr %a253
  store float %ld269, ptr %a265
  br label %ifend268
else267:
  %ld270 = load float, ptr %a229
  store float %ld270, ptr %a265
  br label %ifend268
ifend268:
  %ld271 = load float, ptr %a265
  store float %ld271, ptr %a258
  br label %ifend261
then276:
  %ld279 = load float, ptr %a253
  store float %ld279, ptr %a275
  br label %ifend278
else277:
  %ld280 = load float, ptr %a229
  store float %ld280, ptr %a275
  br label %ifend278
ifend278:
  %ld281 = load float, ptr %a275
  store float %ld281, ptr %a258
  br label %ifend261
loop_exit285:
  %ld286 = load float, ptr %a284
  store float %ld286, ptr %a287
  %ld288 = load ptr, ptr %a185
  %ld289 = load float, ptr %a287
  %cast290 = fpext float %ld289 to double
  %call291 = call i16 @axm_fn_f16_encode(double %cast290)
  %cast292 = sext i16 %call291 to i64
  call void @axm_vec_push(ptr %ld288, i64 %cast292)
  %ld293 = load i64, ptr %a195
  %bin294 = add i64 %ld293, 1
  store i64 %bin294, ptr %a195
  br label %iter_hdr196
}


define internal ptr @axm_fn_tensor_f16_softmax(ptr %p0) {
entry:
  %a205 = alloca float
  %a190 = alloca i64
  %a182 = alloca i64
  %a180 = alloca ptr
  %a174 = alloca float
  %a171 = alloca float
  %a146 = alloca float
  %a140 = alloca float
  %a139 = alloca i64
  %a137 = alloca float
  %a134 = alloca float
  %a126 = alloca float
  %a119 = alloca float
  %a105 = alloca float
  %a99 = alloca float
  %a91 = alloca i64
  %a89 = alloca i64
  %a85 = alloca i64
  %a77 = alloca i64
  %a75 = alloca ptr
  %a69 = alloca ptr
  %a55 = alloca ptr
  %a47 = alloca i64
  %a38 = alloca i64
  %a19 = alloca i64
  %a13 = alloca i64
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
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load ptr, ptr %a1
  %call15 = call i64 @axm_tuple_get(ptr %ld14, i64 1)
  %cast16 = inttoptr i64 %call15 to ptr
  %call17 = call i64 @axm_vec_len(ptr %cast16)
  %call18 = call i64 @axm_int_from_i64(i64 %call17)
  store i64 %call18, ptr %a19
  %ld20 = load i64, ptr %a13
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i64 @axm_int_eq(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i64 %call22, 0
  br i1 %cmp23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_73)
  unreachable
when_end25:
  %ld26 = load i64, ptr %a19
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_eq(i64 %ld26, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  br i1 %cmp29, label %when_then30, label %when_end31
when_then30:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_74)
  unreachable
when_end31:
  %ld32 = load ptr, ptr %a5
  %ld33 = load i64, ptr %a13
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call35 = call i64 @axm_int_sub(i64 %ld33, i64 %call34)
  %call36 = call i64 @axm_int_to_index(i64 %call35)
  %call37 = call i64 @axm_vec_at(ptr %ld32, i64 %call36)
  store i64 %call37, ptr %a38
  %ld39 = load i64, ptr %a19
  %ld40 = load ptr, ptr %a5
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call43 = call i64 @axm_int_sub(i64 %ld41, i64 %call42)
  %call44 = call i64 @axm_int_to_index(i64 %call43)
  %call45 = call i64 @axm_vec_at(ptr %ld40, i64 %call44)
  %call46 = call i64 @axm_int_div(i64 %ld39, i64 %call45)
  store i64 %call46, ptr %a47
  %ld48 = load i64, ptr %a38
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call50 = call i64 @axm_int_eq(i64 %ld48, i64 %call49)
  %cmp51 = icmp ne i64 %call50, 0
  br i1 %cmp51, label %when_then52, label %when_end53
when_then52:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_75)
  unreachable
when_end53:
  %call54 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call54, label %then56, label %else57
then56:
  %ld59 = load ptr, ptr %a5
  %call60 = call ptr @axm_fn_tensor_shape_copy(ptr %ld59)
  %ld61 = load ptr, ptr %a9
  %ld62 = load i64, ptr %a47
  %ld63 = load i64, ptr %a38
  %call64 = call ptr @axm_fn_cuda_f16_softmax(ptr %ld61, i64 %ld62, i64 %ld63)
  %call65 = call ptr @axm_tuple_new(i64 2)
  %cast66 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call65, i64 0, i64 %cast66)
  %cast67 = ptrtoint ptr %call64 to i64
  call void @axm_tuple_set(ptr %call65, i64 1, i64 %cast67)
  store ptr %call65, ptr %a55
  br label %ifend58
else57:
  %call68 = call ptr @axm_vec_new(i64 0)
  store ptr %call68, ptr %a69
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld71 = load i64, ptr %a47
  %call72 = call i64 @axm_int_from_i64(i64 0)
  %call73 = call i64 @axm_int_from_i64(i64 1)
  %call74 = call ptr @axm_range(i64 %call70, i64 %ld71, i64 %call73)
  store ptr %call74, ptr %a75
  %call76 = call i64 @axm_vec_len(ptr %call74)
  store i64 0, ptr %a77
  br label %iter_hdr78
ifend58:
  %ld223 = load ptr, ptr %a55
  ret ptr %ld223
iter_hdr78:
  %ld81 = load i64, ptr %a77
  %cmp82 = icmp slt i64 %ld81, %call76
  br i1 %cmp82, label %iter_body79, label %iter_exit80
iter_body79:
  %ld83 = load ptr, ptr %a75
  %call84 = call i64 @axm_vec_at(ptr %ld83, i64 %ld81)
  store i64 %call84, ptr %a85
  %ld86 = load i64, ptr %a85
  %ld87 = load i64, ptr %a38
  %call88 = call i64 @axm_int_mul(i64 %ld86, i64 %ld87)
  store i64 %call88, ptr %a89
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call90, ptr %a91
  %ld92 = load ptr, ptr %a9
  %ld93 = load i64, ptr %a89
  %call94 = call i64 @axm_int_to_index(i64 %ld93)
  %call95 = call i64 @axm_vec_at(ptr %ld92, i64 %call94)
  %cast96 = trunc i64 %call95 to i16
  %call97 = call double @axm_fn_f16_decode(i16 %cast96)
  %cast98 = fptrunc double %call97 to float
  store float %cast98, ptr %a99
  br label %loop_header100
iter_exit80:
  %ld217 = load ptr, ptr %a5
  %call218 = call ptr @axm_fn_tensor_shape_copy(ptr %ld217)
  %ld219 = load ptr, ptr %a69
  %call220 = call ptr @axm_tuple_new(i64 2)
  %cast221 = ptrtoint ptr %call218 to i64
  call void @axm_tuple_set(ptr %call220, i64 0, i64 %cast221)
  %cast222 = ptrtoint ptr %ld219 to i64
  call void @axm_tuple_set(ptr %call220, i64 1, i64 %cast222)
  store ptr %call220, ptr %a55
  br label %ifend58
loop_header100:
  %ld101 = load i64, ptr %a91
  %ld102 = load i64, ptr %a38
  %call103 = call i64 @axm_int_eq(i64 %ld101, i64 %ld102)
  %cmp104 = icmp ne i64 %call103, 0
  br i1 %cmp104, label %then106, label %else107
then106:
  %ld109 = load float, ptr %a99
  store float %ld109, ptr %a105
  br label %ifend108
else107:
  %ld110 = load ptr, ptr %a9
  %ld111 = load i64, ptr %a89
  %ld112 = load i64, ptr %a91
  %call113 = call i64 @axm_int_add(i64 %ld111, i64 %ld112)
  %call114 = call i64 @axm_int_to_index(i64 %call113)
  %call115 = call i64 @axm_vec_at(ptr %ld110, i64 %call114)
  %cast116 = trunc i64 %call115 to i16
  %call117 = call double @axm_fn_f16_decode(i16 %cast116)
  %cast118 = fptrunc double %call117 to float
  store float %cast118, ptr %a119
  %ld120 = load i64, ptr %a91
  %call121 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call122 = call i64 @axm_int_add(i64 %ld120, i64 %call121)
  %ld123 = load float, ptr %a119
  %ld124 = load float, ptr %a99
  %cmp125 = fcmp ogt float %ld123, %ld124
  br i1 %cmp125, label %then127, label %else128
ifend108:
  %ld133 = load float, ptr %a105
  store float %ld133, ptr %a134
  br label %loop_exit135
then127:
  %ld130 = load float, ptr %a119
  store float %ld130, ptr %a126
  br label %ifend129
else128:
  %ld131 = load float, ptr %a99
  store float %ld131, ptr %a126
  br label %ifend129
ifend129:
  %ld132 = load float, ptr %a126
  store i64 %call122, ptr %a91
  store float %ld132, ptr %a99
  br label %loop_header100
loop_exit135:
  %ld136 = load float, ptr %a134
  store float %ld136, ptr %a137
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call138, ptr %a139
  store float 0.0, ptr %a140
  br label %loop_header141
loop_header141:
  %ld142 = load i64, ptr %a139
  %ld143 = load i64, ptr %a38
  %call144 = call i64 @axm_int_eq(i64 %ld142, i64 %ld143)
  %cmp145 = icmp ne i64 %call144, 0
  br i1 %cmp145, label %then147, label %else148
then147:
  %ld150 = load float, ptr %a140
  store float %ld150, ptr %a146
  br label %ifend149
else148:
  %ld151 = load i64, ptr %a139
  %call152 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call153 = call i64 @axm_int_add(i64 %ld151, i64 %call152)
  %ld154 = load float, ptr %a140
  %ld155 = load ptr, ptr %a9
  %ld156 = load i64, ptr %a89
  %ld157 = load i64, ptr %a139
  %call158 = call i64 @axm_int_add(i64 %ld156, i64 %ld157)
  %call159 = call i64 @axm_int_to_index(i64 %call158)
  %call160 = call i64 @axm_vec_at(ptr %ld155, i64 %call159)
  %cast161 = trunc i64 %call160 to i16
  %call162 = call double @axm_fn_f16_decode(i16 %cast161)
  %cast163 = fptrunc double %call162 to float
  %ld164 = load float, ptr %a137
  %bin165 = fsub float %cast163, %ld164
  %cast166 = fpext float %bin165 to double
  %call167 = call double @axm_exp_f64(double %cast166)
  %cast168 = fptrunc double %call167 to float
  %bin169 = fadd float %ld154, %cast168
  store i64 %call153, ptr %a139
  store float %bin169, ptr %a140
  br label %loop_header141
ifend149:
  %ld170 = load float, ptr %a146
  store float %ld170, ptr %a171
  br label %loop_exit172
loop_exit172:
  %ld173 = load float, ptr %a171
  store float %ld173, ptr %a174
  %call175 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld176 = load i64, ptr %a38
  %call177 = call i64 @axm_int_from_i64(i64 0)
  %call178 = call i64 @axm_int_from_i64(i64 1)
  %call179 = call ptr @axm_range(i64 %call175, i64 %ld176, i64 %call178)
  store ptr %call179, ptr %a180
  %call181 = call i64 @axm_vec_len(ptr %call179)
  store i64 0, ptr %a182
  br label %iter_hdr183
iter_hdr183:
  %ld186 = load i64, ptr %a182
  %cmp187 = icmp slt i64 %ld186, %call181
  br i1 %cmp187, label %iter_body184, label %iter_exit185
iter_body184:
  %ld188 = load ptr, ptr %a180
  %call189 = call i64 @axm_vec_at(ptr %ld188, i64 %ld186)
  store i64 %call189, ptr %a190
  %ld191 = load ptr, ptr %a9
  %ld192 = load i64, ptr %a89
  %ld193 = load i64, ptr %a190
  %call194 = call i64 @axm_int_add(i64 %ld192, i64 %ld193)
  %call195 = call i64 @axm_int_to_index(i64 %call194)
  %call196 = call i64 @axm_vec_at(ptr %ld191, i64 %call195)
  %cast197 = trunc i64 %call196 to i16
  %call198 = call double @axm_fn_f16_decode(i16 %cast197)
  %cast199 = fptrunc double %call198 to float
  %ld200 = load float, ptr %a137
  %bin201 = fsub float %cast199, %ld200
  %cast202 = fpext float %bin201 to double
  %call203 = call double @axm_exp_f64(double %cast202)
  %cast204 = fptrunc double %call203 to float
  store float %cast204, ptr %a205
  %ld206 = load ptr, ptr %a69
  %ld207 = load float, ptr %a205
  %ld208 = load float, ptr %a174
  %bin209 = fdiv float %ld207, %ld208
  %cast210 = fpext float %bin209 to double
  %call211 = call i16 @axm_fn_f16_encode(double %cast210)
  %cast212 = sext i16 %call211 to i64
  call void @axm_vec_push(ptr %ld206, i64 %cast212)
  %ld213 = load i64, ptr %a182
  %bin214 = add i64 %ld213, 1
  store i64 %bin214, ptr %a182
  br label %iter_hdr183
iter_exit185:
  %ld215 = load i64, ptr %a77
  %bin216 = add i64 %ld215, 1
  store i64 %bin216, ptr %a77
  br label %iter_hdr78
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
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i64 @axm_int_eq(i64 %ld6, i64 %call7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %cond_then10, label %cond_next11
cond_end5:
  %ld87 = load float, ptr %a4
  ret float %ld87
cond_then10:
  %ld12 = load float, ptr %a2
  %ld13 = load float, ptr %a3
  %bin14 = fadd float %ld12, %ld13
  store float %bin14, ptr %a4
  br label %cond_end5
cond_next11:
  %ld15 = load i64, ptr %a1
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %call16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %cond_then19, label %cond_next20
cond_then19:
  %ld21 = load float, ptr %a2
  %ld22 = load float, ptr %a3
  %bin23 = fsub float %ld21, %ld22
  store float %bin23, ptr %a4
  br label %cond_end5
cond_next20:
  %ld24 = load i64, ptr %a1
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call26 = call i64 @axm_int_eq(i64 %ld24, i64 %call25)
  %cmp27 = icmp ne i64 %call26, 0
  br i1 %cmp27, label %cond_then28, label %cond_next29
cond_then28:
  %ld30 = load float, ptr %a2
  %ld31 = load float, ptr %a3
  %bin32 = fmul float %ld30, %ld31
  store float %bin32, ptr %a4
  br label %cond_end5
cond_next29:
  %ld33 = load i64, ptr %a1
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call35 = call i64 @axm_int_eq(i64 %ld33, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %cond_then37, label %cond_next38
cond_then37:
  %ld39 = load float, ptr %a2
  %ld40 = load float, ptr %a3
  %bin41 = fdiv float %ld39, %ld40
  store float %bin41, ptr %a4
  br label %cond_end5
cond_next38:
  %ld42 = load i64, ptr %a1
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call44 = call i64 @axm_int_eq(i64 %ld42, i64 %call43)
  %cmp45 = icmp ne i64 %call44, 0
  br i1 %cmp45, label %cond_then46, label %cond_next47
cond_then46:
  %ld48 = load float, ptr %a2
  %ld49 = load float, ptr %a3
  %cast50 = bitcast float %ld48 to i32
  %cast51 = zext i32 %cast50 to i64
  %cast52 = bitcast float %ld49 to i32
  %cast53 = zext i32 %cast52 to i64
  %call54 = call i32 @axm_cmp_f32_bits(i64 %cast51, i64 %cast53)
  %cmp55 = icmp eq i32 %call54, 2
  %sel56 = select i1 %cmp55, float %ld48, float %ld49
  store float %sel56, ptr %a4
  br label %cond_end5
cond_next47:
  %ld57 = load i64, ptr %a1
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call59 = call i64 @axm_int_eq(i64 %ld57, i64 %call58)
  %cmp60 = icmp ne i64 %call59, 0
  br i1 %cmp60, label %cond_then61, label %cond_next62
cond_then61:
  %ld63 = load float, ptr %a2
  %ld64 = load float, ptr %a3
  %cast65 = bitcast float %ld63 to i32
  %cast66 = zext i32 %cast65 to i64
  %cast67 = bitcast float %ld64 to i32
  %cast68 = zext i32 %cast67 to i64
  %call69 = call i32 @axm_cmp_f32_bits(i64 %cast66, i64 %cast68)
  %cmp70 = icmp eq i32 %call69, 0
  %sel71 = select i1 %cmp70, float %ld63, float %ld64
  store float %sel71, ptr %a4
  br label %cond_end5
cond_next62:
  %ld72 = load i64, ptr %a1
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call74 = call i64 @axm_int_eq(i64 %ld72, i64 %call73)
  %cmp75 = icmp ne i64 %call74, 0
  br i1 %cmp75, label %cond_then76, label %cond_next77
cond_then76:
  %ld78 = load float, ptr %a2
  %cast79 = fpext float %ld78 to double
  %ld80 = load float, ptr %a3
  %cast81 = fpext float %ld80 to double
  %call82 = call double @axm_fn_tensor_pow_real(double %cast79, double %cast81)
  %cast83 = fptrunc double %call82 to float
  store float %cast83, ptr %a4
  br label %cond_end5
cond_next77:
  %ld84 = load float, ptr %a2
  %ld85 = load float, ptr %a3
  %bin86 = fadd float %ld84, %ld85
  store float %bin86, ptr %a4
  br label %cond_end5
}


define internal float @axm_fn_tensor_f32_un_apply(i64 %p0, float %p1) {
entry:
  %a138 = alloca float
  %a135 = alloca float
  %a129 = alloca float
  %a96 = alloca float
  %a3 = alloca float
  %a2 = alloca float
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store float %p1, ptr %a2
  %ld5 = load i64, ptr %a1
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call7 = call i64 @axm_int_eq(i64 %ld5, i64 %call6)
  %cmp8 = icmp ne i64 %call7, 0
  br i1 %cmp8, label %cond_then9, label %cond_next10
cond_end4:
  %ld147 = load float, ptr %a3
  ret float %ld147
cond_then9:
  %ld11 = load float, ptr %a2
  %bin12 = fsub float 0.0, %ld11
  store float %bin12, ptr %a3
  br label %cond_end4
cond_next10:
  %ld13 = load i64, ptr %a1
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call15 = call i64 @axm_int_eq(i64 %ld13, i64 %call14)
  %cmp16 = icmp ne i64 %call15, 0
  br i1 %cmp16, label %cond_then17, label %cond_next18
cond_then17:
  %ld19 = load float, ptr %a2
  %cmp20 = fcmp olt float %ld19, 0.0
  %bin21 = fsub float 0.0, %ld19
  %sel22 = select i1 %cmp20, float %bin21, float %ld19
  store float %sel22, ptr %a3
  br label %cond_end4
cond_next18:
  %ld23 = load i64, ptr %a1
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call25 = call i64 @axm_int_eq(i64 %ld23, i64 %call24)
  %cmp26 = icmp ne i64 %call25, 0
  br i1 %cmp26, label %cond_then27, label %cond_next28
cond_then27:
  %ld29 = load float, ptr %a2
  %call30 = call float @llvm.sqrt.f32(float %ld29)
  store float %call30, ptr %a3
  br label %cond_end4
cond_next28:
  %ld31 = load i64, ptr %a1
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call33 = call i64 @axm_int_eq(i64 %ld31, i64 %call32)
  %cmp34 = icmp ne i64 %call33, 0
  br i1 %cmp34, label %cond_then35, label %cond_next36
cond_then35:
  %ld37 = load float, ptr %a2
  %cast38 = fpext float %ld37 to double
  %call39 = call double @axm_exp_f64(double %cast38)
  %cast40 = fptrunc double %call39 to float
  store float %cast40, ptr %a3
  br label %cond_end4
cond_next36:
  %ld41 = load i64, ptr %a1
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call43 = call i64 @axm_int_eq(i64 %ld41, i64 %call42)
  %cmp44 = icmp ne i64 %call43, 0
  br i1 %cmp44, label %cond_then45, label %cond_next46
cond_then45:
  %ld47 = load float, ptr %a2
  %cast48 = fpext float %ld47 to double
  %call49 = call double @axm_log_f64(double %cast48)
  %cast50 = fptrunc double %call49 to float
  store float %cast50, ptr %a3
  br label %cond_end4
cond_next46:
  %ld51 = load i64, ptr %a1
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call53 = call i64 @axm_int_eq(i64 %ld51, i64 %call52)
  %cmp54 = icmp ne i64 %call53, 0
  br i1 %cmp54, label %cond_then55, label %cond_next56
cond_then55:
  %ld57 = load float, ptr %a2
  %cast58 = fpext float %ld57 to double
  %call59 = call double @axm_sin_f64(double %cast58)
  %cast60 = fptrunc double %call59 to float
  store float %cast60, ptr %a3
  br label %cond_end4
cond_next56:
  %ld61 = load i64, ptr %a1
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call63 = call i64 @axm_int_eq(i64 %ld61, i64 %call62)
  %cmp64 = icmp ne i64 %call63, 0
  br i1 %cmp64, label %cond_then65, label %cond_next66
cond_then65:
  %ld67 = load float, ptr %a2
  %cast68 = fpext float %ld67 to double
  %call69 = call double @axm_cos_f64(double %cast68)
  %cast70 = fptrunc double %call69 to float
  store float %cast70, ptr %a3
  br label %cond_end4
cond_next66:
  %ld71 = load i64, ptr %a1
  %call72 = call i64 @axm_int_from_str(ptr @axm_str_62)
  %call73 = call i64 @axm_int_eq(i64 %ld71, i64 %call72)
  %cmp74 = icmp ne i64 %call73, 0
  br i1 %cmp74, label %cond_then75, label %cond_next76
cond_then75:
  %ld77 = load float, ptr %a2
  %ld78 = load float, ptr %a2
  %bin79 = fmul float %ld77, %ld78
  store float %bin79, ptr %a3
  br label %cond_end4
cond_next76:
  %ld80 = load i64, ptr %a1
  %call81 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call82 = call i64 @axm_int_eq(i64 %ld80, i64 %call81)
  %cmp83 = icmp ne i64 %call82, 0
  br i1 %cmp83, label %cond_then84, label %cond_next85
cond_then84:
  %ld86 = load float, ptr %a2
  %bin87 = fdiv float 1.0, %ld86
  store float %bin87, ptr %a3
  br label %cond_end4
cond_next85:
  %ld88 = load i64, ptr %a1
  %call89 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call90 = call i64 @axm_int_eq(i64 %ld88, i64 %call89)
  %cmp91 = icmp ne i64 %call90, 0
  br i1 %cmp91, label %cond_then92, label %cond_next93
cond_then92:
  %ld94 = load float, ptr %a2
  %cmp95 = fcmp ogt float %ld94, 0.0
  br i1 %cmp95, label %then97, label %else98
cond_next93:
  %ld102 = load i64, ptr %a1
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call104 = call i64 @axm_int_eq(i64 %ld102, i64 %call103)
  %cmp105 = icmp ne i64 %call104, 0
  br i1 %cmp105, label %cond_then106, label %cond_next107
then97:
  %ld100 = load float, ptr %a2
  store float %ld100, ptr %a96
  br label %ifend99
else98:
  store float 0.0, ptr %a96
  br label %ifend99
ifend99:
  %ld101 = load float, ptr %a96
  store float %ld101, ptr %a3
  br label %cond_end4
cond_then106:
  %ld108 = load float, ptr %a2
  %bin109 = fsub float 0.0, %ld108
  %cast110 = fpext float %bin109 to double
  %call111 = call double @axm_exp_f64(double %cast110)
  %cast112 = fptrunc double %call111 to float
  %bin113 = fadd float 1.0, %cast112
  %bin114 = fdiv float 1.0, %bin113
  store float %bin114, ptr %a3
  br label %cond_end4
cond_next107:
  %ld115 = load i64, ptr %a1
  %call116 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call117 = call i64 @axm_int_eq(i64 %ld115, i64 %call116)
  %cmp118 = icmp ne i64 %call117, 0
  br i1 %cmp118, label %cond_then119, label %cond_next120
cond_then119:
  %ld121 = load float, ptr %a2
  %cmp122 = fcmp olt float %ld121, 0.0
  %bin123 = fsub float 0.0, %ld121
  %sel124 = select i1 %cmp122, float %bin123, float %ld121
  %bin125 = fmul float -2.0, %sel124
  %cast126 = fpext float %bin125 to double
  %call127 = call double @axm_exp_f64(double %cast126)
  %cast128 = fptrunc double %call127 to float
  store float %cast128, ptr %a129
  %ld130 = load float, ptr %a129
  %bin131 = fsub float 1.0, %ld130
  %ld132 = load float, ptr %a129
  %bin133 = fadd float 1.0, %ld132
  %bin134 = fdiv float %bin131, %bin133
  store float %bin134, ptr %a135
  %ld136 = load float, ptr %a2
  %cmp137 = fcmp olt float %ld136, 0.0
  br i1 %cmp137, label %then139, label %else140
cond_next120:
  %ld146 = load float, ptr %a2
  store float %ld146, ptr %a3
  br label %cond_end4
then139:
  %ld142 = load float, ptr %a135
  %bin143 = fsub float 0.0, %ld142
  store float %bin143, ptr %a138
  br label %ifend141
else140:
  %ld144 = load float, ptr %a135
  store float %ld144, ptr %a138
  br label %ifend141
ifend141:
  %ld145 = load float, ptr %a138
  store float %ld145, ptr %a3
  br label %cond_end4
}


define internal ptr @axm_fn_tensor_f32_binary(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a117 = alloca ptr
  %a95 = alloca i64
  %a89 = alloca i64
  %a75 = alloca ptr
  %a69 = alloca i64
  %a67 = alloca ptr
  %a51 = alloca ptr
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
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call42 = call i32 @axm_int_cmp(i64 %ld40, i64 %call41)
  %cmp43 = icmp eq i32 %call42, 2
  br i1 %cmp43, label %logic_next44, label %logic_short45
logic_end39:
  %ld50 = load i1, ptr %a38
  br i1 %ld50, label %then52, label %else53
logic_next44:
  %ld46 = load ptr, ptr %a23
  %call47 = call i64 @axm_vec_len(ptr %ld46)
  %call48 = call i64 @axm_int_from_i64(i64 %call47)
  %call49 = call i1 @axm_fn_tensor_cuda_binary_selected(i64 %call48)
  store i1 %call49, ptr %a38
  br label %logic_end39
logic_short45:
  store i1 false, ptr %a38
  br label %logic_end39
then52:
  %ld55 = load ptr, ptr %a23
  %ld56 = load i64, ptr %a3
  %ld57 = load ptr, ptr %a15
  %ld58 = load ptr, ptr %a19
  %ld59 = load ptr, ptr %a23
  %ld60 = load ptr, ptr %a27
  %ld61 = load ptr, ptr %a31
  %call62 = call ptr @axm_fn_cuda_f32_binary(i64 %ld56, ptr %ld57, ptr %ld58, ptr %ld59, ptr %ld60, ptr %ld61)
  %call63 = call ptr @axm_tuple_new(i64 2)
  %cast64 = ptrtoint ptr %ld55 to i64
  call void @axm_tuple_set(ptr %call63, i64 0, i64 %cast64)
  %cast65 = ptrtoint ptr %call62 to i64
  call void @axm_tuple_set(ptr %call63, i64 1, i64 %cast65)
  store ptr %call63, ptr %a51
  br label %ifend54
else53:
  %call66 = call ptr @axm_vec_new(i64 0)
  store ptr %call66, ptr %a67
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call68, ptr %a69
  br label %loop_header70
ifend54:
  %ld120 = load ptr, ptr %a51
  ret ptr %ld120
loop_header70:
  %ld71 = load i64, ptr %a69
  %ld72 = load i64, ptr %a37
  %call73 = call i64 @axm_int_eq(i64 %ld71, i64 %ld72)
  %cmp74 = icmp ne i64 %call73, 0
  br i1 %cmp74, label %then76, label %else77
then76:
  %ld79 = load ptr, ptr %a23
  %ld80 = load ptr, ptr %a67
  %call81 = call ptr @axm_tuple_new(i64 2)
  %cast82 = ptrtoint ptr %ld79 to i64
  call void @axm_tuple_set(ptr %call81, i64 0, i64 %cast82)
  %cast83 = ptrtoint ptr %ld80 to i64
  call void @axm_tuple_set(ptr %call81, i64 1, i64 %cast83)
  store ptr %call81, ptr %a75
  br label %ifend78
else77:
  %ld84 = load ptr, ptr %a27
  %ld85 = load ptr, ptr %a23
  %ld86 = load ptr, ptr %a34
  %ld87 = load i64, ptr %a69
  %call88 = call i64 @axm_fn_tensor_flat_offset(ptr %ld84, ptr %ld85, ptr %ld86, i64 %ld87)
  store i64 %call88, ptr %a89
  %ld90 = load ptr, ptr %a31
  %ld91 = load ptr, ptr %a23
  %ld92 = load ptr, ptr %a34
  %ld93 = load i64, ptr %a69
  %call94 = call i64 @axm_fn_tensor_flat_offset(ptr %ld90, ptr %ld91, ptr %ld92, i64 %ld93)
  store i64 %call94, ptr %a95
  %ld96 = load ptr, ptr %a67
  %ld97 = load i64, ptr %a3
  %ld98 = load ptr, ptr %a15
  %ld99 = load i64, ptr %a89
  %call100 = call i64 @axm_int_to_index(i64 %ld99)
  %call101 = call i64 @axm_vec_at(ptr %ld98, i64 %call100)
  %cast102 = trunc i64 %call101 to i32
  %cast103 = bitcast i32 %cast102 to float
  %ld104 = load ptr, ptr %a19
  %ld105 = load i64, ptr %a95
  %call106 = call i64 @axm_int_to_index(i64 %ld105)
  %call107 = call i64 @axm_vec_at(ptr %ld104, i64 %call106)
  %cast108 = trunc i64 %call107 to i32
  %cast109 = bitcast i32 %cast108 to float
  %call110 = call float @axm_fn_tensor_f32_bin_apply(i64 %ld97, float %cast103, float %cast109)
  %cast111 = bitcast float %call110 to i32
  %cast112 = zext i32 %cast111 to i64
  call void @axm_vec_push(ptr %ld96, i64 %cast112)
  %ld113 = load i64, ptr %a69
  %call114 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call115 = call i64 @axm_int_add(i64 %ld113, i64 %call114)
  store i64 %call115, ptr %a69
  br label %loop_header70
ifend78:
  %ld116 = load ptr, ptr %a75
  store ptr %ld116, ptr %a117
  br label %loop_exit118
loop_exit118:
  %ld119 = load ptr, ptr %a117
  store ptr %ld119, ptr %a51
  br label %ifend54
}


define internal ptr @axm_fn_tensor_f32_unary(ptr %p0, i64 %p1) {
entry:
  %a73 = alloca ptr
  %a62 = alloca float
  %a44 = alloca ptr
  %a38 = alloca i64
  %a36 = alloca ptr
  %a21 = alloca ptr
  %a11 = alloca i1
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld13 = load i64, ptr %a10
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call15 = call i32 @axm_int_cmp(i64 %ld13, i64 %call14)
  %cmp16 = icmp eq i32 %call15, 2
  br i1 %cmp16, label %logic_next17, label %logic_short18
logic_end12:
  %ld20 = load i1, ptr %a11
  br i1 %ld20, label %then22, label %else23
logic_next17:
  %call19 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call19, ptr %a11
  br label %logic_end12
logic_short18:
  store i1 false, ptr %a11
  br label %logic_end12
then22:
  %ld25 = load ptr, ptr %a1
  %call26 = call i64 @axm_tuple_get(ptr %ld25, i64 0)
  %cast27 = inttoptr i64 %call26 to ptr
  %call28 = call ptr @axm_fn_tensor_shape_copy(ptr %cast27)
  %ld29 = load i64, ptr %a2
  %ld30 = load ptr, ptr %a6
  %call31 = call ptr @axm_fn_cuda_f32_unary(i64 %ld29, ptr %ld30)
  %call32 = call ptr @axm_tuple_new(i64 2)
  %cast33 = ptrtoint ptr %call28 to i64
  call void @axm_tuple_set(ptr %call32, i64 0, i64 %cast33)
  %cast34 = ptrtoint ptr %call31 to i64
  call void @axm_tuple_set(ptr %call32, i64 1, i64 %cast34)
  store ptr %call32, ptr %a21
  br label %ifend24
else23:
  %call35 = call ptr @axm_vec_new(i64 0)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call37, ptr %a38
  br label %loop_header39
ifend24:
  %ld76 = load ptr, ptr %a21
  ret ptr %ld76
loop_header39:
  %ld40 = load i64, ptr %a38
  %ld41 = load i64, ptr %a10
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %ld41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
then45:
  %ld48 = load ptr, ptr %a1
  %call49 = call i64 @axm_tuple_get(ptr %ld48, i64 0)
  %cast50 = inttoptr i64 %call49 to ptr
  %call51 = call ptr @axm_fn_tensor_shape_copy(ptr %cast50)
  %ld52 = load ptr, ptr %a36
  %call53 = call ptr @axm_tuple_new(i64 2)
  %cast54 = ptrtoint ptr %call51 to i64
  call void @axm_tuple_set(ptr %call53, i64 0, i64 %cast54)
  %cast55 = ptrtoint ptr %ld52 to i64
  call void @axm_tuple_set(ptr %call53, i64 1, i64 %cast55)
  store ptr %call53, ptr %a44
  br label %ifend47
else46:
  %ld56 = load ptr, ptr %a6
  %ld57 = load i64, ptr %a38
  %call58 = call i64 @axm_int_to_index(i64 %ld57)
  %call59 = call i64 @axm_vec_at(ptr %ld56, i64 %call58)
  %cast60 = trunc i64 %call59 to i32
  %cast61 = bitcast i32 %cast60 to float
  store float %cast61, ptr %a62
  %ld63 = load ptr, ptr %a36
  %ld64 = load i64, ptr %a2
  %ld65 = load float, ptr %a62
  %call66 = call float @axm_fn_tensor_f32_un_apply(i64 %ld64, float %ld65)
  %cast67 = bitcast float %call66 to i32
  %cast68 = zext i32 %cast67 to i64
  call void @axm_vec_push(ptr %ld63, i64 %cast68)
  %ld69 = load i64, ptr %a38
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call71 = call i64 @axm_int_add(i64 %ld69, i64 %call70)
  store i64 %call71, ptr %a38
  br label %loop_header39
ifend47:
  %ld72 = load ptr, ptr %a44
  store ptr %ld72, ptr %a73
  br label %loop_exit74
loop_exit74:
  %ld75 = load ptr, ptr %a73
  store ptr %ld75, ptr %a21
  br label %ifend24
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  %call10 = call i64 @axm_int_eq(i64 %ld6, i64 %call9)
  %cmp11 = icmp ne i64 %call10, 0
  %bin12 = xor i1 %cmp11, true
  br i1 %bin12, label %when_then13, label %when_end14
when_then13:
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %ld18 = load i64, ptr %a5
  %call19 = call ptr @axm_vec_new(i64 0)
  %call20 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call20, i64 %call17)
  %call21 = call ptr @axm_sb_finish(ptr %call20)
  %cast22 = ptrtoint ptr %call21 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast22)
  %call23 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call23, i64 %ld18)
  %call24 = call ptr @axm_sb_finish(ptr %call23)
  %cast25 = ptrtoint ptr %call24 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast25)
  %call26 = call ptr @axm_fmt(ptr @axm_str_76, ptr %call19)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call26)
  unreachable
when_end14:
  %ld27 = load ptr, ptr %a1
  %call28 = call ptr @axm_fn_tensor_shape_copy(ptr %ld27)
  %ld29 = load ptr, ptr %a2
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld31 = load ptr, ptr %a2
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %call34 = call i64 @axm_int_to_index(i64 %call30)
  %call35 = call i64 @axm_int_to_index(i64 %call33)
  %call36 = call ptr @axm_vec_slice(ptr %ld29, i64 %call34, i64 %call35)
  %call37 = call ptr @axm_tuple_new(i64 2)
  %cast38 = ptrtoint ptr %call28 to i64
  call void @axm_tuple_set(ptr %call37, i64 0, i64 %cast38)
  %cast39 = ptrtoint ptr %call36 to i64
  call void @axm_tuple_set(ptr %call37, i64 1, i64 %cast39)
  ret ptr %call37
}


define internal ptr @axm_fn_tensor_f32_zeros(ptr %p0) {
entry:
  %a10 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast float 0.0 to i32
  %cast7 = zext i32 %cast6 to i64
  %call8 = call i64 @axm_int_to_i64(i64 %ld5)
  %call9 = call ptr @axm_vec_fill(i64 %call8, i64 %cast7)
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


define internal ptr @axm_fn_tensor_f32_ones(ptr %p0) {
entry:
  %a10 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast float 1.0 to i32
  %cast7 = zext i32 %cast6 to i64
  %call8 = call i64 @axm_int_to_i64(i64 %ld5)
  %call9 = call ptr @axm_vec_fill(i64 %call8, i64 %cast7)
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


define internal ptr @axm_fn_tensor_f32_full(ptr %p0, float %p1) {
entry:
  %a12 = alloca ptr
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
  %call10 = call i64 @axm_int_to_i64(i64 %ld6)
  %call11 = call ptr @axm_vec_fill(i64 %call10, i64 %cast9)
  store ptr %call11, ptr %a12
  %ld13 = load ptr, ptr %a1
  %call14 = call ptr @axm_fn_tensor_shape_copy(ptr %ld13)
  %ld15 = load ptr, ptr %a12
  %call16 = call ptr @axm_tuple_new(i64 2)
  %cast17 = ptrtoint ptr %call14 to i64
  call void @axm_tuple_set(ptr %call16, i64 0, i64 %cast17)
  %cast18 = ptrtoint ptr %ld15 to i64
  call void @axm_tuple_set(ptr %call16, i64 1, i64 %cast18)
  ret ptr %call16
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
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  call void @axm_vec_push(ptr %call2, i64 %call5)
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_to_index(i64 %call7)
  %call12 = call i64 @axm_int_to_index(i64 %call10)
  %call13 = call ptr @axm_vec_slice(ptr %ld6, i64 %call11, i64 %call12)
  %call14 = call ptr @axm_tuple_new(i64 2)
  %cast15 = ptrtoint ptr %call2 to i64
  call void @axm_tuple_set(ptr %call14, i64 0, i64 %cast15)
  %cast16 = ptrtoint ptr %call13 to i64
  call void @axm_tuple_set(ptr %call14, i64 1, i64 %cast16)
  ret ptr %call14
}


define internal ptr @axm_fn_tensor_f32_eye(i64 %p0) {
entry:
  %a31 = alloca i64
  %a23 = alloca i64
  %a21 = alloca ptr
  %a15 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call i32 @axm_int_cmp(i64 %ld2, i64 %call3)
  %cmp5 = icmp eq i32 %call4, 0
  br i1 %cmp5, label %when_then6, label %when_end7
when_then6:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_77)
  unreachable
when_end7:
  %ld8 = load i64, ptr %a1
  %ld9 = load i64, ptr %a1
  %call10 = call i64 @axm_int_mul(i64 %ld8, i64 %ld9)
  %cast11 = bitcast float 0.0 to i32
  %cast12 = zext i32 %cast11 to i64
  %call13 = call i64 @axm_int_to_i64(i64 %call10)
  %call14 = call ptr @axm_vec_fill(i64 %call13, i64 %cast12)
  store ptr %call14, ptr %a15
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld17 = load i64, ptr %a1
  %call18 = call i64 @axm_int_from_i64(i64 0)
  %call19 = call i64 @axm_int_from_i64(i64 1)
  %call20 = call ptr @axm_range(i64 %call16, i64 %ld17, i64 %call19)
  store ptr %call20, ptr %a21
  %call22 = call i64 @axm_vec_len(ptr %call20)
  store i64 0, ptr %a23
  br label %iter_hdr24
iter_hdr24:
  %ld27 = load i64, ptr %a23
  %cmp28 = icmp slt i64 %ld27, %call22
  br i1 %cmp28, label %iter_body25, label %iter_exit26
iter_body25:
  %ld29 = load ptr, ptr %a21
  %call30 = call i64 @axm_vec_at(ptr %ld29, i64 %ld27)
  store i64 %call30, ptr %a31
  %ld32 = load ptr, ptr %a15
  %ld33 = load i64, ptr %a31
  %ld34 = load i64, ptr %a1
  %call35 = call i64 @axm_int_mul(i64 %ld33, i64 %ld34)
  %ld36 = load i64, ptr %a31
  %call37 = call i64 @axm_int_add(i64 %call35, i64 %ld36)
  %call38 = call i64 @axm_int_to_index(i64 %call37)
  %cast39 = bitcast float 1.0 to i32
  %cast40 = zext i32 %cast39 to i64
  call void @axm_vec_set(ptr %ld32, i64 %call38, i64 %cast40)
  %ld41 = load i64, ptr %a23
  %bin42 = add i64 %ld41, 1
  store i64 %bin42, ptr %a23
  br label %iter_hdr24
iter_exit26:
  %call43 = call ptr @axm_vec_new(i64 0)
  %ld44 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call43, i64 %ld44)
  %ld45 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call43, i64 %ld45)
  %ld46 = load ptr, ptr %a15
  %call47 = call ptr @axm_tuple_new(i64 2)
  %cast48 = ptrtoint ptr %call43 to i64
  call void @axm_tuple_set(ptr %call47, i64 0, i64 %cast48)
  %cast49 = ptrtoint ptr %ld46 to i64
  call void @axm_tuple_set(ptr %call47, i64 1, i64 %cast49)
  ret ptr %call47
}


define internal ptr @axm_fn_tensor_f32_arange(float %p0, float %p1, float %p2) {
entry:
  %a73 = alloca ptr
  %a57 = alloca float
  %a50 = alloca ptr
  %a48 = alloca i1
  %a37 = alloca i1
  %a25 = alloca i1
  %a23 = alloca i1
  %a21 = alloca i64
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
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_78)
  unreachable
when_end15:
  %call16 = call ptr @axm_vec_new(i64 0)
  store ptr %call16, ptr %a17
  %ld18 = load float, ptr %a1
  store float %ld18, ptr %a19
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call20, ptr %a21
  br label %loop_header22
loop_header22:
  %ld27 = load float, ptr %a3
  %cmp28 = fcmp ogt float %ld27, 0.0
  br i1 %cmp28, label %logic_next29, label %logic_short30
logic_end24:
  %ld47 = load i1, ptr %a23
  store i1 %ld47, ptr %a48
  %ld49 = load i1, ptr %a48
  br i1 %ld49, label %then51, label %else52
logic_end26:
  %ld34 = load i1, ptr %a25
  br i1 %ld34, label %logic_short36, label %logic_next35
logic_next29:
  %ld31 = load float, ptr %a19
  %ld32 = load float, ptr %a2
  %cmp33 = fcmp olt float %ld31, %ld32
  store i1 %cmp33, ptr %a25
  br label %logic_end26
logic_short30:
  store i1 false, ptr %a25
  br label %logic_end26
logic_next35:
  %ld39 = load float, ptr %a3
  %cmp40 = fcmp olt float %ld39, 0.0
  br i1 %cmp40, label %logic_next41, label %logic_short42
logic_short36:
  store i1 true, ptr %a23
  br label %logic_end24
logic_end38:
  %ld46 = load i1, ptr %a37
  store i1 %ld46, ptr %a23
  br label %logic_end24
logic_next41:
  %ld43 = load float, ptr %a19
  %ld44 = load float, ptr %a2
  %cmp45 = fcmp ogt float %ld43, %ld44
  store i1 %cmp45, ptr %a37
  br label %logic_end38
logic_short42:
  store i1 false, ptr %a37
  br label %logic_end38
then51:
  %ld54 = load float, ptr %a19
  %ld55 = load float, ptr %a3
  %bin56 = fadd float %ld54, %ld55
  store float %bin56, ptr %a57
  %ld58 = load ptr, ptr %a17
  %ld59 = load float, ptr %a19
  %cast60 = bitcast float %ld59 to i32
  %cast61 = zext i32 %cast60 to i64
  call void @axm_vec_push(ptr %ld58, i64 %cast61)
  %ld62 = load float, ptr %a57
  %ld63 = load i64, ptr %a21
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call65 = call i64 @axm_int_add(i64 %ld63, i64 %call64)
  store float %ld62, ptr %a19
  store i64 %call65, ptr %a21
  br label %loop_header22
else52:
  %call66 = call ptr @axm_vec_new(i64 0)
  %ld67 = load i64, ptr %a21
  call void @axm_vec_push(ptr %call66, i64 %ld67)
  %ld68 = load ptr, ptr %a17
  %call69 = call ptr @axm_tuple_new(i64 2)
  %cast70 = ptrtoint ptr %call66 to i64
  call void @axm_tuple_set(ptr %call69, i64 0, i64 %cast70)
  %cast71 = ptrtoint ptr %ld68 to i64
  call void @axm_tuple_set(ptr %call69, i64 1, i64 %cast71)
  store ptr %call69, ptr %a50
  br label %ifend53
ifend53:
  %ld72 = load ptr, ptr %a50
  store ptr %ld72, ptr %a73
  br label %loop_exit74
loop_exit74:
  %ld75 = load ptr, ptr %a73
  ret ptr %ld75
}


define internal ptr @axm_fn_tensor_f32_from_rows(ptr %p0) {
entry:
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a45 = alloca ptr
  %a39 = alloca i64
  %a31 = alloca i64
  %a29 = alloca ptr
  %a23 = alloca ptr
  %a21 = alloca i64
  %a13 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %call4 = call i64 @axm_int_from_i64(i64 %call3)
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call i64 @axm_int_eq(i64 %call4, i64 %call5)
  %cmp7 = icmp ne i64 %call6, 0
  br i1 %cmp7, label %when_then8, label %when_end9
when_then8:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_79)
  unreachable
when_end9:
  %ld10 = load ptr, ptr %a1
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load ptr, ptr %a1
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i64 @axm_int_to_index(i64 %call15)
  %call17 = call i64 @axm_vec_at(ptr %ld14, i64 %call16)
  %cast18 = inttoptr i64 %call17 to ptr
  %call19 = call i64 @axm_vec_len(ptr %cast18)
  %call20 = call i64 @axm_int_from_i64(i64 %call19)
  store i64 %call20, ptr %a21
  %call22 = call ptr @axm_vec_new(i64 0)
  store ptr %call22, ptr %a23
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld25 = load i64, ptr %a13
  %call26 = call i64 @axm_int_from_i64(i64 0)
  %call27 = call i64 @axm_int_from_i64(i64 1)
  %call28 = call ptr @axm_range(i64 %call24, i64 %ld25, i64 %call27)
  store ptr %call28, ptr %a29
  %call30 = call i64 @axm_vec_len(ptr %call28)
  store i64 0, ptr %a31
  br label %iter_hdr32
iter_hdr32:
  %ld35 = load i64, ptr %a31
  %cmp36 = icmp slt i64 %ld35, %call30
  br i1 %cmp36, label %iter_body33, label %iter_exit34
iter_body33:
  %ld37 = load ptr, ptr %a29
  %call38 = call i64 @axm_vec_at(ptr %ld37, i64 %ld35)
  store i64 %call38, ptr %a39
  %ld40 = load ptr, ptr %a1
  %ld41 = load i64, ptr %a39
  %call42 = call i64 @axm_int_to_index(i64 %ld41)
  %call43 = call i64 @axm_vec_at(ptr %ld40, i64 %call42)
  %cast44 = inttoptr i64 %call43 to ptr
  store ptr %cast44, ptr %a45
  %ld46 = load ptr, ptr %a45
  %call47 = call i64 @axm_vec_len(ptr %ld46)
  %call48 = call i64 @axm_int_from_i64(i64 %call47)
  %ld49 = load i64, ptr %a21
  %call50 = call i64 @axm_int_eq(i64 %call48, i64 %ld49)
  %cmp51 = icmp ne i64 %call50, 0
  %bin52 = xor i1 %cmp51, true
  br i1 %bin52, label %when_then53, label %when_end54
iter_exit34:
  %call84 = call ptr @axm_vec_new(i64 0)
  %ld85 = load i64, ptr %a13
  call void @axm_vec_push(ptr %call84, i64 %ld85)
  %ld86 = load i64, ptr %a21
  call void @axm_vec_push(ptr %call84, i64 %ld86)
  %ld87 = load ptr, ptr %a23
  %call88 = call ptr @axm_tuple_new(i64 2)
  %cast89 = ptrtoint ptr %call84 to i64
  call void @axm_tuple_set(ptr %call88, i64 0, i64 %cast89)
  %cast90 = ptrtoint ptr %ld87 to i64
  call void @axm_tuple_set(ptr %call88, i64 1, i64 %cast90)
  ret ptr %call88
when_then53:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_80)
  unreachable
when_end54:
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld56 = load i64, ptr %a21
  %call57 = call i64 @axm_int_from_i64(i64 0)
  %call58 = call i64 @axm_int_from_i64(i64 1)
  %call59 = call ptr @axm_range(i64 %call55, i64 %ld56, i64 %call58)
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
  %ld71 = load ptr, ptr %a23
  %ld72 = load ptr, ptr %a45
  %ld73 = load i64, ptr %a70
  %call74 = call i64 @axm_int_to_index(i64 %ld73)
  %call75 = call i64 @axm_vec_at(ptr %ld72, i64 %call74)
  %cast76 = trunc i64 %call75 to i32
  %cast77 = bitcast i32 %cast76 to float
  %cast78 = bitcast float %cast77 to i32
  %cast79 = zext i32 %cast78 to i64
  call void @axm_vec_push(ptr %ld71, i64 %cast79)
  %ld80 = load i64, ptr %a62
  %bin81 = add i64 %ld80, 1
  store i64 %bin81, ptr %a62
  br label %iter_hdr63
iter_exit65:
  %ld82 = load i64, ptr %a31
  %bin83 = add i64 %ld82, 1
  store i64 %bin83, ptr %a31
  br label %iter_hdr32
}


define internal ptr @axm_fn_tensor_f32_matmul(ptr %p0, ptr %p1) {
entry:
  %a168 = alloca float
  %a165 = alloca float
  %a133 = alloca float
  %a127 = alloca float
  %a126 = alloca i64
  %a124 = alloca i64
  %a116 = alloca i64
  %a114 = alloca ptr
  %a108 = alloca i64
  %a100 = alloca i64
  %a98 = alloca ptr
  %a92 = alloca ptr
  %a75 = alloca ptr
  %a73 = alloca ptr
  %a69 = alloca ptr
  %a48 = alloca i64
  %a43 = alloca i64
  %a38 = alloca i64
  %a33 = alloca i64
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
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %call14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_81)
  unreachable
when_end19:
  %ld20 = load ptr, ptr %a10
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  %call22 = call i64 @axm_int_from_i64(i64 %call21)
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call24 = call i64 @axm_int_eq(i64 %call22, i64 %call23)
  %cmp25 = icmp ne i64 %call24, 0
  %bin26 = xor i1 %cmp25, true
  br i1 %bin26, label %when_then27, label %when_end28
when_then27:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_82)
  unreachable
when_end28:
  %ld29 = load ptr, ptr %a6
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call31 = call i64 @axm_int_to_index(i64 %call30)
  %call32 = call i64 @axm_vec_at(ptr %ld29, i64 %call31)
  store i64 %call32, ptr %a33
  %ld34 = load ptr, ptr %a6
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call36 = call i64 @axm_int_to_index(i64 %call35)
  %call37 = call i64 @axm_vec_at(ptr %ld34, i64 %call36)
  store i64 %call37, ptr %a38
  %ld39 = load ptr, ptr %a10
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i64 @axm_int_to_index(i64 %call40)
  %call42 = call i64 @axm_vec_at(ptr %ld39, i64 %call41)
  store i64 %call42, ptr %a43
  %ld44 = load ptr, ptr %a10
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call46 = call i64 @axm_int_to_index(i64 %call45)
  %call47 = call i64 @axm_vec_at(ptr %ld44, i64 %call46)
  store i64 %call47, ptr %a48
  %ld49 = load i64, ptr %a38
  %ld50 = load i64, ptr %a43
  %call51 = call i64 @axm_int_eq(i64 %ld49, i64 %ld50)
  %cmp52 = icmp ne i64 %call51, 0
  %bin53 = xor i1 %cmp52, true
  br i1 %bin53, label %when_then54, label %when_end55
when_then54:
  %ld56 = load i64, ptr %a38
  %ld57 = load i64, ptr %a43
  %call58 = call ptr @axm_vec_new(i64 0)
  %call59 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call59, i64 %ld56)
  %call60 = call ptr @axm_sb_finish(ptr %call59)
  %cast61 = ptrtoint ptr %call60 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast61)
  %call62 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call62, i64 %ld57)
  %call63 = call ptr @axm_sb_finish(ptr %call62)
  %cast64 = ptrtoint ptr %call63 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast64)
  %call65 = call ptr @axm_fmt(ptr @axm_str_83, ptr %call58)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call65)
  unreachable
when_end55:
  %ld66 = load ptr, ptr %a1
  %call67 = call i64 @axm_tuple_get(ptr %ld66, i64 1)
  %cast68 = inttoptr i64 %call67 to ptr
  store ptr %cast68, ptr %a69
  %ld70 = load ptr, ptr %a2
  %call71 = call i64 @axm_tuple_get(ptr %ld70, i64 1)
  %cast72 = inttoptr i64 %call71 to ptr
  store ptr %cast72, ptr %a73
  %call74 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call74, label %then76, label %else77
then76:
  %call79 = call ptr @axm_vec_new(i64 0)
  %ld80 = load i64, ptr %a33
  call void @axm_vec_push(ptr %call79, i64 %ld80)
  %ld81 = load i64, ptr %a48
  call void @axm_vec_push(ptr %call79, i64 %ld81)
  %ld82 = load ptr, ptr %a69
  %ld83 = load ptr, ptr %a73
  %ld84 = load i64, ptr %a33
  %ld85 = load i64, ptr %a48
  %ld86 = load i64, ptr %a38
  %call87 = call ptr @axm_fn_cuda_f32_matmul(ptr %ld82, ptr %ld83, i64 %ld84, i64 %ld85, i64 %ld86)
  %call88 = call ptr @axm_tuple_new(i64 2)
  %cast89 = ptrtoint ptr %call79 to i64
  call void @axm_tuple_set(ptr %call88, i64 0, i64 %cast89)
  %cast90 = ptrtoint ptr %call87 to i64
  call void @axm_tuple_set(ptr %call88, i64 1, i64 %cast90)
  store ptr %call88, ptr %a75
  br label %ifend78
else77:
  %call91 = call ptr @axm_vec_new(i64 0)
  store ptr %call91, ptr %a92
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld94 = load i64, ptr %a33
  %call95 = call i64 @axm_int_from_i64(i64 0)
  %call96 = call i64 @axm_int_from_i64(i64 1)
  %call97 = call ptr @axm_range(i64 %call93, i64 %ld94, i64 %call96)
  store ptr %call97, ptr %a98
  %call99 = call i64 @axm_vec_len(ptr %call97)
  store i64 0, ptr %a100
  br label %iter_hdr101
ifend78:
  %ld184 = load ptr, ptr %a75
  ret ptr %ld184
iter_hdr101:
  %ld104 = load i64, ptr %a100
  %cmp105 = icmp slt i64 %ld104, %call99
  br i1 %cmp105, label %iter_body102, label %iter_exit103
iter_body102:
  %ld106 = load ptr, ptr %a98
  %call107 = call i64 @axm_vec_at(ptr %ld106, i64 %ld104)
  store i64 %call107, ptr %a108
  %call109 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld110 = load i64, ptr %a48
  %call111 = call i64 @axm_int_from_i64(i64 0)
  %call112 = call i64 @axm_int_from_i64(i64 1)
  %call113 = call ptr @axm_range(i64 %call109, i64 %ld110, i64 %call112)
  store ptr %call113, ptr %a114
  %call115 = call i64 @axm_vec_len(ptr %call113)
  store i64 0, ptr %a116
  br label %iter_hdr117
iter_exit103:
  %call177 = call ptr @axm_vec_new(i64 0)
  %ld178 = load i64, ptr %a33
  call void @axm_vec_push(ptr %call177, i64 %ld178)
  %ld179 = load i64, ptr %a48
  call void @axm_vec_push(ptr %call177, i64 %ld179)
  %ld180 = load ptr, ptr %a92
  %call181 = call ptr @axm_tuple_new(i64 2)
  %cast182 = ptrtoint ptr %call177 to i64
  call void @axm_tuple_set(ptr %call181, i64 0, i64 %cast182)
  %cast183 = ptrtoint ptr %ld180 to i64
  call void @axm_tuple_set(ptr %call181, i64 1, i64 %cast183)
  store ptr %call181, ptr %a75
  br label %ifend78
iter_hdr117:
  %ld120 = load i64, ptr %a116
  %cmp121 = icmp slt i64 %ld120, %call115
  br i1 %cmp121, label %iter_body118, label %iter_exit119
iter_body118:
  %ld122 = load ptr, ptr %a114
  %call123 = call i64 @axm_vec_at(ptr %ld122, i64 %ld120)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call125, ptr %a126
  store float 0.0, ptr %a127
  br label %loop_header128
iter_exit119:
  %ld175 = load i64, ptr %a100
  %bin176 = add i64 %ld175, 1
  store i64 %bin176, ptr %a100
  br label %iter_hdr101
loop_header128:
  %ld129 = load i64, ptr %a126
  %ld130 = load i64, ptr %a38
  %call131 = call i64 @axm_int_eq(i64 %ld129, i64 %ld130)
  %cmp132 = icmp ne i64 %call131, 0
  br i1 %cmp132, label %then134, label %else135
then134:
  %ld137 = load float, ptr %a127
  store float %ld137, ptr %a133
  br label %ifend136
else135:
  %ld138 = load i64, ptr %a126
  %call139 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call140 = call i64 @axm_int_add(i64 %ld138, i64 %call139)
  %ld141 = load float, ptr %a127
  %ld142 = load ptr, ptr %a69
  %ld143 = load i64, ptr %a108
  %ld144 = load i64, ptr %a38
  %call145 = call i64 @axm_int_mul(i64 %ld143, i64 %ld144)
  %ld146 = load i64, ptr %a126
  %call147 = call i64 @axm_int_add(i64 %call145, i64 %ld146)
  %call148 = call i64 @axm_int_to_index(i64 %call147)
  %call149 = call i64 @axm_vec_at(ptr %ld142, i64 %call148)
  %cast150 = trunc i64 %call149 to i32
  %cast151 = bitcast i32 %cast150 to float
  %ld152 = load ptr, ptr %a73
  %ld153 = load i64, ptr %a126
  %ld154 = load i64, ptr %a48
  %call155 = call i64 @axm_int_mul(i64 %ld153, i64 %ld154)
  %ld156 = load i64, ptr %a124
  %call157 = call i64 @axm_int_add(i64 %call155, i64 %ld156)
  %call158 = call i64 @axm_int_to_index(i64 %call157)
  %call159 = call i64 @axm_vec_at(ptr %ld152, i64 %call158)
  %cast160 = trunc i64 %call159 to i32
  %cast161 = bitcast i32 %cast160 to float
  %bin162 = fmul float %cast151, %cast161
  %bin163 = fadd float %ld141, %bin162
  store i64 %call140, ptr %a126
  store float %bin163, ptr %a127
  br label %loop_header128
ifend136:
  %ld164 = load float, ptr %a133
  store float %ld164, ptr %a165
  br label %loop_exit166
loop_exit166:
  %ld167 = load float, ptr %a165
  store float %ld167, ptr %a168
  %ld169 = load ptr, ptr %a92
  %ld170 = load float, ptr %a168
  %cast171 = bitcast float %ld170 to i32
  %cast172 = zext i32 %cast171 to i64
  call void @axm_vec_push(ptr %ld169, i64 %cast172)
  %ld173 = load i64, ptr %a116
  %bin174 = add i64 %ld173, 1
  store i64 %bin174, ptr %a116
  br label %iter_hdr117
}


define internal ptr @axm_fn_tensor_f32_dot(ptr %p0, ptr %p1) {
entry:
  %a125 = alloca float
  %a122 = alloca float
  %a98 = alloca float
  %a92 = alloca float
  %a91 = alloca i64
  %a77 = alloca ptr
  %a67 = alloca i1
  %a66 = alloca ptr
  %a62 = alloca ptr
  %a41 = alloca i64
  %a36 = alloca i64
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
  %call15 = call i64 @axm_int_from_i64(i64 %call14)
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call17 = call i64 @axm_int_eq(i64 %call15, i64 %call16)
  %cmp18 = icmp ne i64 %call17, 0
  %bin19 = xor i1 %cmp18, true
  br i1 %bin19, label %logic_short21, label %logic_next20
logic_end12:
  %ld29 = load i1, ptr %a11
  br i1 %ld29, label %when_then30, label %when_end31
logic_next20:
  %ld22 = load ptr, ptr %a10
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %call24 = call i64 @axm_int_from_i64(i64 %call23)
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call26 = call i64 @axm_int_eq(i64 %call24, i64 %call25)
  %cmp27 = icmp ne i64 %call26, 0
  %bin28 = xor i1 %cmp27, true
  store i1 %bin28, ptr %a11
  br label %logic_end12
logic_short21:
  store i1 true, ptr %a11
  br label %logic_end12
when_then30:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_84)
  unreachable
when_end31:
  %ld32 = load ptr, ptr %a6
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call34 = call i64 @axm_int_to_index(i64 %call33)
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %call34)
  store i64 %call35, ptr %a36
  %ld37 = load ptr, ptr %a10
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call39 = call i64 @axm_int_to_index(i64 %call38)
  %call40 = call i64 @axm_vec_at(ptr %ld37, i64 %call39)
  store i64 %call40, ptr %a41
  %ld42 = load i64, ptr %a36
  %ld43 = load i64, ptr %a41
  %call44 = call i64 @axm_int_eq(i64 %ld42, i64 %ld43)
  %cmp45 = icmp ne i64 %call44, 0
  %bin46 = xor i1 %cmp45, true
  br i1 %bin46, label %when_then47, label %when_end48
when_then47:
  %ld49 = load i64, ptr %a36
  %ld50 = load i64, ptr %a41
  %call51 = call ptr @axm_vec_new(i64 0)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld49)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call51, i64 %cast54)
  %call55 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call55, i64 %ld50)
  %call56 = call ptr @axm_sb_finish(ptr %call55)
  %cast57 = ptrtoint ptr %call56 to i64
  call void @axm_vec_push(ptr %call51, i64 %cast57)
  %call58 = call ptr @axm_fmt(ptr @axm_str_85, ptr %call51)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call58)
  unreachable
when_end48:
  %ld59 = load ptr, ptr %a1
  %call60 = call i64 @axm_tuple_get(ptr %ld59, i64 1)
  %cast61 = inttoptr i64 %call60 to ptr
  store ptr %cast61, ptr %a62
  %ld63 = load ptr, ptr %a2
  %call64 = call i64 @axm_tuple_get(ptr %ld63, i64 1)
  %cast65 = inttoptr i64 %call64 to ptr
  store ptr %cast65, ptr %a66
  %ld69 = load i64, ptr %a36
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call71 = call i32 @axm_int_cmp(i64 %ld69, i64 %call70)
  %cmp72 = icmp eq i32 %call71, 2
  br i1 %cmp72, label %logic_next73, label %logic_short74
logic_end68:
  %ld76 = load i1, ptr %a67
  br i1 %ld76, label %then78, label %else79
logic_next73:
  %call75 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call75, ptr %a67
  br label %logic_end68
logic_short74:
  store i1 false, ptr %a67
  br label %logic_end68
then78:
  %ld81 = load ptr, ptr %a62
  %ld82 = load ptr, ptr %a66
  %call83 = call ptr @axm_fn_cuda_f32_dot(ptr %ld81, ptr %ld82)
  %call84 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call85 = call i64 @axm_int_to_index(i64 %call84)
  %call86 = call i64 @axm_vec_at(ptr %call83, i64 %call85)
  %cast87 = trunc i64 %call86 to i32
  %cast88 = bitcast i32 %cast87 to float
  %call89 = call ptr @axm_fn_tensor_f32_scalar(float %cast88)
  store ptr %call89, ptr %a77
  br label %ifend80
else79:
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call90, ptr %a91
  store float 0.0, ptr %a92
  br label %loop_header93
ifend80:
  %ld128 = load ptr, ptr %a77
  ret ptr %ld128
loop_header93:
  %ld94 = load i64, ptr %a91
  %ld95 = load i64, ptr %a36
  %call96 = call i64 @axm_int_eq(i64 %ld94, i64 %ld95)
  %cmp97 = icmp ne i64 %call96, 0
  br i1 %cmp97, label %then99, label %else100
then99:
  %ld102 = load float, ptr %a92
  store float %ld102, ptr %a98
  br label %ifend101
else100:
  %ld103 = load i64, ptr %a91
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call105 = call i64 @axm_int_add(i64 %ld103, i64 %call104)
  %ld106 = load float, ptr %a92
  %ld107 = load ptr, ptr %a62
  %ld108 = load i64, ptr %a91
  %call109 = call i64 @axm_int_to_index(i64 %ld108)
  %call110 = call i64 @axm_vec_at(ptr %ld107, i64 %call109)
  %cast111 = trunc i64 %call110 to i32
  %cast112 = bitcast i32 %cast111 to float
  %ld113 = load ptr, ptr %a66
  %ld114 = load i64, ptr %a91
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %cast117 = trunc i64 %call116 to i32
  %cast118 = bitcast i32 %cast117 to float
  %bin119 = fmul float %cast112, %cast118
  %bin120 = fadd float %ld106, %bin119
  store i64 %call105, ptr %a91
  store float %bin120, ptr %a92
  br label %loop_header93
ifend101:
  %ld121 = load float, ptr %a98
  store float %ld121, ptr %a122
  br label %loop_exit123
loop_exit123:
  %ld124 = load float, ptr %a122
  store float %ld124, ptr %a125
  %ld126 = load float, ptr %a125
  %call127 = call ptr @axm_fn_tensor_f32_scalar(float %ld126)
  store ptr %call127, ptr %a77
  br label %ifend80
}


define internal ptr @axm_fn_tensor_f32_transpose(ptr %p0) {
entry:
  %a139 = alloca ptr
  %a125 = alloca i64
  %a111 = alloca ptr
  %a105 = alloca i64
  %a103 = alloca ptr
  %a101 = alloca i64
  %a98 = alloca ptr
  %a84 = alloca i64
  %a76 = alloca i64
  %a74 = alloca ptr
  %a68 = alloca ptr
  %a66 = alloca ptr
  %a52 = alloca i64
  %a44 = alloca i64
  %a42 = alloca ptr
  %a36 = alloca ptr
  %a18 = alloca ptr
  %a13 = alloca i64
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
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load i64, ptr %a13
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %ld22)
  %ld24 = load ptr, ptr %a9
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld26 = load ptr, ptr %a9
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %call28 = call i64 @axm_int_from_i64(i64 %call27)
  %call29 = call i64 @axm_int_to_index(i64 %call25)
  %call30 = call i64 @axm_int_to_index(i64 %call28)
  %call31 = call ptr @axm_vec_slice(ptr %ld24, i64 %call29, i64 %call30)
  %call32 = call ptr @axm_tuple_new(i64 2)
  %cast33 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call32, i64 0, i64 %cast33)
  %cast34 = ptrtoint ptr %call31 to i64
  call void @axm_tuple_set(ptr %call32, i64 1, i64 %cast34)
  store ptr %call32, ptr %a18
  br label %ifend21
else20:
  %call35 = call ptr @axm_vec_new(i64 0)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld38 = load i64, ptr %a13
  %call39 = call i64 @axm_int_from_i64(i64 0)
  %call40 = call i64 @axm_int_from_i64(i64 1)
  %call41 = call ptr @axm_range(i64 %call37, i64 %ld38, i64 %call40)
  store ptr %call41, ptr %a42
  %call43 = call i64 @axm_vec_len(ptr %call41)
  store i64 0, ptr %a44
  br label %iter_hdr45
ifend21:
  %ld142 = load ptr, ptr %a18
  ret ptr %ld142
iter_hdr45:
  %ld48 = load i64, ptr %a44
  %cmp49 = icmp slt i64 %ld48, %call43
  br i1 %cmp49, label %iter_body46, label %iter_exit47
iter_body46:
  %ld50 = load ptr, ptr %a42
  %call51 = call i64 @axm_vec_at(ptr %ld50, i64 %ld48)
  store i64 %call51, ptr %a52
  %ld53 = load ptr, ptr %a36
  %ld54 = load ptr, ptr %a5
  %ld55 = load i64, ptr %a13
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call57 = call i64 @axm_int_sub(i64 %ld55, i64 %call56)
  %ld58 = load i64, ptr %a52
  %call59 = call i64 @axm_int_sub(i64 %call57, i64 %ld58)
  %call60 = call i64 @axm_int_to_index(i64 %call59)
  %call61 = call i64 @axm_vec_at(ptr %ld54, i64 %call60)
  call void @axm_vec_push(ptr %ld53, i64 %call61)
  %ld62 = load i64, ptr %a44
  %bin63 = add i64 %ld62, 1
  store i64 %bin63, ptr %a44
  br label %iter_hdr45
iter_exit47:
  %ld64 = load ptr, ptr %a5
  %call65 = call ptr @axm_fn_tensor_shape_strides(ptr %ld64)
  store ptr %call65, ptr %a66
  %call67 = call ptr @axm_vec_new(i64 0)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld70 = load i64, ptr %a13
  %call71 = call i64 @axm_int_from_i64(i64 0)
  %call72 = call i64 @axm_int_from_i64(i64 1)
  %call73 = call ptr @axm_range(i64 %call69, i64 %ld70, i64 %call72)
  store ptr %call73, ptr %a74
  %call75 = call i64 @axm_vec_len(ptr %call73)
  store i64 0, ptr %a76
  br label %iter_hdr77
iter_hdr77:
  %ld80 = load i64, ptr %a76
  %cmp81 = icmp slt i64 %ld80, %call75
  br i1 %cmp81, label %iter_body78, label %iter_exit79
iter_body78:
  %ld82 = load ptr, ptr %a74
  %call83 = call i64 @axm_vec_at(ptr %ld82, i64 %ld80)
  store i64 %call83, ptr %a84
  %ld85 = load ptr, ptr %a68
  %ld86 = load ptr, ptr %a66
  %ld87 = load i64, ptr %a13
  %call88 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call89 = call i64 @axm_int_sub(i64 %ld87, i64 %call88)
  %ld90 = load i64, ptr %a84
  %call91 = call i64 @axm_int_sub(i64 %call89, i64 %ld90)
  %call92 = call i64 @axm_int_to_index(i64 %call91)
  %call93 = call i64 @axm_vec_at(ptr %ld86, i64 %call92)
  call void @axm_vec_push(ptr %ld85, i64 %call93)
  %ld94 = load i64, ptr %a76
  %bin95 = add i64 %ld94, 1
  store i64 %bin95, ptr %a76
  br label %iter_hdr77
iter_exit79:
  %ld96 = load ptr, ptr %a36
  %call97 = call ptr @axm_fn_tensor_shape_strides(ptr %ld96)
  store ptr %call97, ptr %a98
  %ld99 = load ptr, ptr %a36
  %call100 = call i64 @axm_fn_tensor_shape_size(ptr %ld99)
  store i64 %call100, ptr %a101
  %call102 = call ptr @axm_vec_new(i64 0)
  store ptr %call102, ptr %a103
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call104, ptr %a105
  br label %loop_header106
loop_header106:
  %ld107 = load i64, ptr %a105
  %ld108 = load i64, ptr %a101
  %call109 = call i64 @axm_int_eq(i64 %ld107, i64 %ld108)
  %cmp110 = icmp ne i64 %call109, 0
  br i1 %cmp110, label %then112, label %else113
then112:
  %ld115 = load ptr, ptr %a36
  %ld116 = load ptr, ptr %a103
  %call117 = call ptr @axm_tuple_new(i64 2)
  %cast118 = ptrtoint ptr %ld115 to i64
  call void @axm_tuple_set(ptr %call117, i64 0, i64 %cast118)
  %cast119 = ptrtoint ptr %ld116 to i64
  call void @axm_tuple_set(ptr %call117, i64 1, i64 %cast119)
  store ptr %call117, ptr %a111
  br label %ifend114
else113:
  %ld120 = load ptr, ptr %a68
  %ld121 = load ptr, ptr %a36
  %ld122 = load ptr, ptr %a98
  %ld123 = load i64, ptr %a105
  %call124 = call i64 @axm_fn_tensor_flat_offset(ptr %ld120, ptr %ld121, ptr %ld122, i64 %ld123)
  store i64 %call124, ptr %a125
  %ld126 = load ptr, ptr %a103
  %ld127 = load ptr, ptr %a9
  %ld128 = load i64, ptr %a125
  %call129 = call i64 @axm_int_to_index(i64 %ld128)
  %call130 = call i64 @axm_vec_at(ptr %ld127, i64 %call129)
  %cast131 = trunc i64 %call130 to i32
  %cast132 = bitcast i32 %cast131 to float
  %cast133 = bitcast float %cast132 to i32
  %cast134 = zext i32 %cast133 to i64
  call void @axm_vec_push(ptr %ld126, i64 %cast134)
  %ld135 = load i64, ptr %a105
  %call136 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call137 = call i64 @axm_int_add(i64 %ld135, i64 %call136)
  store i64 %call137, ptr %a105
  br label %loop_header106
ifend114:
  %ld138 = load ptr, ptr %a111
  store ptr %ld138, ptr %a139
  br label %loop_exit140
loop_exit140:
  %ld141 = load ptr, ptr %a139
  store ptr %ld141, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f32_reshape(ptr %p0, ptr %p1) {
entry:
  %a195 = alloca ptr
  %a174 = alloca i64
  %a158 = alloca i64
  %a153 = alloca i64
  %a145 = alloca i64
  %a143 = alloca ptr
  %a135 = alloca ptr
  %a119 = alloca i1
  %a118 = alloca i64
  %a106 = alloca i64
  %a95 = alloca i64
  %a87 = alloca i64
  %a76 = alloca i64
  %a71 = alloca i64
  %a66 = alloca ptr
  %a63 = alloca ptr
  %a34 = alloca i64
  %a23 = alloca ptr
  %a15 = alloca i64
  %a13 = alloca i64
  %a11 = alloca i64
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call14, ptr %a15
  br label %loop_header16
loop_header16:
  %ld17 = load i64, ptr %a11
  %ld18 = load ptr, ptr %a2
  %call19 = call i64 @axm_vec_len(ptr %ld18)
  %call20 = call i64 @axm_int_from_i64(i64 %call19)
  %call21 = call i64 @axm_int_eq(i64 %ld17, i64 %call20)
  %cmp22 = icmp ne i64 %call21, 0
  br i1 %cmp22, label %then24, label %else25
then24:
  %ld27 = load i64, ptr %a13
  %ld28 = load i64, ptr %a15
  %call29 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call29, i64 0, i64 %ld27)
  call void @axm_tuple_set(ptr %call29, i64 1, i64 %ld28)
  store ptr %call29, ptr %a23
  br label %ifend26
else25:
  %ld30 = load ptr, ptr %a2
  %ld31 = load i64, ptr %a11
  %call32 = call i64 @axm_int_to_index(i64 %ld31)
  %call33 = call i64 @axm_vec_at(ptr %ld30, i64 %call32)
  store i64 %call33, ptr %a34
  %ld35 = load i64, ptr %a34
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call37 = call i32 @axm_int_cmp(i64 %ld35, i64 %call36)
  %cmp38 = icmp eq i32 %call37, 0
  br i1 %cmp38, label %when_then39, label %when_end40
ifend26:
  %ld62 = load ptr, ptr %a23
  store ptr %ld62, ptr %a63
  br label %loop_exit64
when_then39:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_86)
  unreachable
when_end40:
  %ld41 = load i64, ptr %a34
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call43 = call i64 @axm_int_eq(i64 %ld41, i64 %call42)
  %cmp44 = icmp ne i64 %call43, 0
  br i1 %cmp44, label %then45, label %else46
then45:
  %ld48 = load i64, ptr %a11
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call50 = call i64 @axm_int_add(i64 %ld48, i64 %call49)
  %ld51 = load i64, ptr %a13
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call53 = call i64 @axm_int_add(i64 %ld51, i64 %call52)
  %ld54 = load i64, ptr %a15
  store i64 %call50, ptr %a11
  store i64 %call53, ptr %a13
  store i64 %ld54, ptr %a15
  br label %loop_header16
else46:
  %ld55 = load i64, ptr %a11
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call57 = call i64 @axm_int_add(i64 %ld55, i64 %call56)
  %ld58 = load i64, ptr %a13
  %ld59 = load i64, ptr %a15
  %ld60 = load i64, ptr %a34
  %call61 = call i64 @axm_int_mul(i64 %ld59, i64 %ld60)
  store i64 %call57, ptr %a11
  store i64 %ld58, ptr %a13
  store i64 %call61, ptr %a15
  br label %loop_header16
ifend47:
  unreachable
loop_exit64:
  %ld65 = load ptr, ptr %a63
  store ptr %ld65, ptr %a66
  %ld67 = load ptr, ptr %a66
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call69 = call i64 @axm_int_to_index(i64 %call68)
  %call70 = call i64 @axm_tuple_get(ptr %ld67, i64 0)
  store i64 %call70, ptr %a71
  %ld72 = load ptr, ptr %a66
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call74 = call i64 @axm_int_to_index(i64 %call73)
  %call75 = call i64 @axm_tuple_get(ptr %ld72, i64 1)
  store i64 %call75, ptr %a76
  %ld77 = load i64, ptr %a71
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call79 = call i32 @axm_int_cmp(i64 %ld77, i64 %call78)
  %cmp80 = icmp eq i32 %call79, 2
  br i1 %cmp80, label %when_then81, label %when_end82
when_then81:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_87)
  unreachable
when_end82:
  %ld83 = load i64, ptr %a71
  %call84 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call85 = call i64 @axm_int_eq(i64 %ld83, i64 %call84)
  %cmp86 = icmp ne i64 %call85, 0
  br i1 %cmp86, label %then88, label %else89
then88:
  %ld91 = load i64, ptr %a76
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call93 = call i64 @axm_int_eq(i64 %ld91, i64 %call92)
  %cmp94 = icmp ne i64 %call93, 0
  br i1 %cmp94, label %then96, label %else97
else89:
  %call116 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call116, ptr %a87
  br label %ifend90
ifend90:
  %ld117 = load i64, ptr %a87
  store i64 %ld117, ptr %a118
  %ld121 = load i64, ptr %a71
  %call122 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call123 = call i64 @axm_int_eq(i64 %ld121, i64 %call122)
  %cmp124 = icmp ne i64 %call123, 0
  br i1 %cmp124, label %logic_next125, label %logic_short126
then96:
  %call99 = call i64 @axm_int_from_str(ptr @axm_str_39)
  store i64 %call99, ptr %a95
  br label %ifend98
else97:
  %ld100 = load i64, ptr %a9
  %ld101 = load i64, ptr %a76
  %call102 = call i64 @axm_int_mod(i64 %ld100, i64 %ld101)
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call104 = call i64 @axm_int_eq(i64 %call102, i64 %call103)
  %cmp105 = icmp ne i64 %call104, 0
  br i1 %cmp105, label %then107, label %else108
ifend98:
  %ld115 = load i64, ptr %a95
  store i64 %ld115, ptr %a87
  br label %ifend90
then107:
  %ld110 = load i64, ptr %a9
  %ld111 = load i64, ptr %a76
  %call112 = call i64 @axm_int_div(i64 %ld110, i64 %ld111)
  store i64 %call112, ptr %a106
  br label %ifend109
else108:
  %call113 = call i64 @axm_int_from_str(ptr @axm_str_39)
  store i64 %call113, ptr %a106
  br label %ifend109
ifend109:
  %ld114 = load i64, ptr %a106
  store i64 %ld114, ptr %a95
  br label %ifend98
logic_end120:
  %ld131 = load i1, ptr %a119
  br i1 %ld131, label %when_then132, label %when_end133
logic_next125:
  %ld127 = load i64, ptr %a118
  %call128 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call129 = call i32 @axm_int_cmp(i64 %ld127, i64 %call128)
  %cmp130 = icmp eq i32 %call129, 0
  store i1 %cmp130, ptr %a119
  br label %logic_end120
logic_short126:
  store i1 false, ptr %a119
  br label %logic_end120
when_then132:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_88)
  unreachable
when_end133:
  %call134 = call ptr @axm_vec_new(i64 0)
  store ptr %call134, ptr %a135
  %call136 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld137 = load ptr, ptr %a2
  %call138 = call i64 @axm_vec_len(ptr %ld137)
  %call139 = call i64 @axm_int_from_i64(i64 %call138)
  %call140 = call i64 @axm_int_from_i64(i64 0)
  %call141 = call i64 @axm_int_from_i64(i64 1)
  %call142 = call ptr @axm_range(i64 %call136, i64 %call139, i64 %call141)
  store ptr %call142, ptr %a143
  %call144 = call i64 @axm_vec_len(ptr %call142)
  store i64 0, ptr %a145
  br label %iter_hdr146
iter_hdr146:
  %ld149 = load i64, ptr %a145
  %cmp150 = icmp slt i64 %ld149, %call144
  br i1 %cmp150, label %iter_body147, label %iter_exit148
iter_body147:
  %ld151 = load ptr, ptr %a143
  %call152 = call i64 @axm_vec_at(ptr %ld151, i64 %ld149)
  store i64 %call152, ptr %a153
  %ld154 = load ptr, ptr %a2
  %ld155 = load i64, ptr %a153
  %call156 = call i64 @axm_int_to_index(i64 %ld155)
  %call157 = call i64 @axm_vec_at(ptr %ld154, i64 %call156)
  store i64 %call157, ptr %a158
  %ld159 = load i64, ptr %a158
  %call160 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call161 = call i64 @axm_int_eq(i64 %ld159, i64 %call160)
  %cmp162 = icmp ne i64 %call161, 0
  br i1 %cmp162, label %then163, label %else164
iter_exit148:
  %ld172 = load ptr, ptr %a135
  %call173 = call i64 @axm_fn_tensor_shape_size(ptr %ld172)
  store i64 %call173, ptr %a174
  %ld175 = load i64, ptr %a174
  %ld176 = load i64, ptr %a9
  %call177 = call i64 @axm_int_eq(i64 %ld175, i64 %ld176)
  %cmp178 = icmp ne i64 %call177, 0
  %bin179 = xor i1 %cmp178, true
  br i1 %bin179, label %when_then180, label %when_end181
then163:
  %ld166 = load ptr, ptr %a135
  %ld167 = load i64, ptr %a118
  call void @axm_vec_push(ptr %ld166, i64 %ld167)
  br label %ifend165
else164:
  %ld168 = load ptr, ptr %a135
  %ld169 = load i64, ptr %a158
  call void @axm_vec_push(ptr %ld168, i64 %ld169)
  br label %ifend165
ifend165:
  %ld170 = load i64, ptr %a145
  %bin171 = add i64 %ld170, 1
  store i64 %bin171, ptr %a145
  br label %iter_hdr146
when_then180:
  %ld182 = load i64, ptr %a9
  %ld183 = load i64, ptr %a174
  %call184 = call ptr @axm_vec_new(i64 0)
  %call185 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call185, i64 %ld182)
  %call186 = call ptr @axm_sb_finish(ptr %call185)
  %cast187 = ptrtoint ptr %call186 to i64
  call void @axm_vec_push(ptr %call184, i64 %cast187)
  %call188 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call188, i64 %ld183)
  %call189 = call ptr @axm_sb_finish(ptr %call188)
  %cast190 = ptrtoint ptr %call189 to i64
  call void @axm_vec_push(ptr %call184, i64 %cast190)
  %call191 = call ptr @axm_fmt(ptr @axm_str_89, ptr %call184)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call191)
  unreachable
when_end181:
  %ld192 = load ptr, ptr %a1
  %call193 = call i64 @axm_tuple_get(ptr %ld192, i64 1)
  %cast194 = inttoptr i64 %call193 to ptr
  store ptr %cast194, ptr %a195
  %ld196 = load ptr, ptr %a135
  %ld197 = load ptr, ptr %a195
  %call198 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld199 = load ptr, ptr %a195
  %call200 = call i64 @axm_vec_len(ptr %ld199)
  %call201 = call i64 @axm_int_from_i64(i64 %call200)
  %call202 = call i64 @axm_int_to_index(i64 %call198)
  %call203 = call i64 @axm_int_to_index(i64 %call201)
  %call204 = call ptr @axm_vec_slice(ptr %ld197, i64 %call202, i64 %call203)
  %call205 = call ptr @axm_tuple_new(i64 2)
  %cast206 = ptrtoint ptr %ld196 to i64
  call void @axm_tuple_set(ptr %call205, i64 0, i64 %cast206)
  %cast207 = ptrtoint ptr %call204 to i64
  call void @axm_tuple_set(ptr %call205, i64 1, i64 %cast207)
  ret ptr %call205
}


define internal ptr @axm_fn_tensor_f32_slice(ptr %p0, ptr %p1, ptr %p2) {
entry:
  %a182 = alloca ptr
  %a168 = alloca i64
  %a152 = alloca ptr
  %a146 = alloca i64
  %a144 = alloca ptr
  %a142 = alloca i64
  %a139 = alloca ptr
  %a136 = alloca i64
  %a133 = alloca i64
  %a113 = alloca i64
  %a107 = alloca i64
  %a105 = alloca i64
  %a72 = alloca i1
  %a71 = alloca i64
  %a66 = alloca i64
  %a61 = alloca i64
  %a56 = alloca i64
  %a48 = alloca i64
  %a46 = alloca ptr
  %a40 = alloca ptr
  %a38 = alloca ptr
  %a36 = alloca ptr
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_vec_len(ptr %ld16)
  %call18 = call i64 @axm_int_from_i64(i64 %call17)
  %ld19 = load i64, ptr %a15
  %call20 = call i64 @axm_int_eq(i64 %call18, i64 %ld19)
  %cmp21 = icmp ne i64 %call20, 0
  %bin22 = xor i1 %cmp21, true
  br i1 %bin22, label %when_then23, label %when_end24
when_then23:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_90)
  unreachable
when_end24:
  %ld25 = load ptr, ptr %a3
  %call26 = call i64 @axm_vec_len(ptr %ld25)
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  %ld28 = load i64, ptr %a15
  %call29 = call i64 @axm_int_eq(i64 %call27, i64 %ld28)
  %cmp30 = icmp ne i64 %call29, 0
  %bin31 = xor i1 %cmp30, true
  br i1 %bin31, label %when_then32, label %when_end33
when_then32:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_91)
  unreachable
when_end33:
  %ld34 = load ptr, ptr %a7
  %call35 = call ptr @axm_fn_tensor_shape_strides(ptr %ld34)
  store ptr %call35, ptr %a36
  %call37 = call ptr @axm_vec_new(i64 0)
  store ptr %call37, ptr %a38
  %call39 = call ptr @axm_vec_new(i64 0)
  store ptr %call39, ptr %a40
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld42 = load i64, ptr %a15
  %call43 = call i64 @axm_int_from_i64(i64 0)
  %call44 = call i64 @axm_int_from_i64(i64 1)
  %call45 = call ptr @axm_range(i64 %call41, i64 %ld42, i64 %call44)
  store ptr %call45, ptr %a46
  %call47 = call i64 @axm_vec_len(ptr %call45)
  store i64 0, ptr %a48
  br label %iter_hdr49
iter_hdr49:
  %ld52 = load i64, ptr %a48
  %cmp53 = icmp slt i64 %ld52, %call47
  br i1 %cmp53, label %iter_body50, label %iter_exit51
iter_body50:
  %ld54 = load ptr, ptr %a46
  %call55 = call i64 @axm_vec_at(ptr %ld54, i64 %ld52)
  store i64 %call55, ptr %a56
  %ld57 = load ptr, ptr %a2
  %ld58 = load i64, ptr %a56
  %call59 = call i64 @axm_int_to_index(i64 %ld58)
  %call60 = call i64 @axm_vec_at(ptr %ld57, i64 %call59)
  store i64 %call60, ptr %a61
  %ld62 = load ptr, ptr %a3
  %ld63 = load i64, ptr %a56
  %call64 = call i64 @axm_int_to_index(i64 %ld63)
  %call65 = call i64 @axm_vec_at(ptr %ld62, i64 %call64)
  store i64 %call65, ptr %a66
  %ld67 = load ptr, ptr %a7
  %ld68 = load i64, ptr %a56
  %call69 = call i64 @axm_int_to_index(i64 %ld68)
  %call70 = call i64 @axm_vec_at(ptr %ld67, i64 %call69)
  store i64 %call70, ptr %a71
  %ld74 = load i64, ptr %a61
  %call75 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call76 = call i32 @axm_int_cmp(i64 %ld74, i64 %call75)
  %cmp77 = icmp eq i32 %call76, 0
  br i1 %cmp77, label %logic_short79, label %logic_next78
iter_exit51:
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call104, ptr %a105
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call106, ptr %a107
  br label %loop_header108
logic_end73:
  %ld92 = load i1, ptr %a72
  br i1 %ld92, label %when_then93, label %when_end94
logic_next78:
  %ld80 = load i64, ptr %a66
  %call81 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call82 = call i32 @axm_int_cmp(i64 %ld80, i64 %call81)
  %cmp83 = icmp eq i32 %call82, 0
  br i1 %cmp83, label %logic_short85, label %logic_next84
logic_short79:
  store i1 true, ptr %a72
  br label %logic_end73
logic_next84:
  %ld86 = load i64, ptr %a61
  %ld87 = load i64, ptr %a66
  %call88 = call i64 @axm_int_add(i64 %ld86, i64 %ld87)
  %ld89 = load i64, ptr %a71
  %call90 = call i32 @axm_int_cmp(i64 %call88, i64 %ld89)
  %cmp91 = icmp eq i32 %call90, 2
  store i1 %cmp91, ptr %a72
  br label %logic_end73
logic_short85:
  store i1 true, ptr %a72
  br label %logic_end73
when_then93:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_92)
  unreachable
when_end94:
  %ld95 = load ptr, ptr %a38
  %ld96 = load i64, ptr %a66
  call void @axm_vec_push(ptr %ld95, i64 %ld96)
  %ld97 = load ptr, ptr %a40
  %ld98 = load ptr, ptr %a36
  %ld99 = load i64, ptr %a56
  %call100 = call i64 @axm_int_to_index(i64 %ld99)
  %call101 = call i64 @axm_vec_at(ptr %ld98, i64 %call100)
  call void @axm_vec_push(ptr %ld97, i64 %call101)
  %ld102 = load i64, ptr %a48
  %bin103 = add i64 %ld102, 1
  store i64 %bin103, ptr %a48
  br label %iter_hdr49
loop_header108:
  %ld109 = load i64, ptr %a105
  %ld110 = load i64, ptr %a15
  %call111 = call i64 @axm_int_eq(i64 %ld109, i64 %ld110)
  %cmp112 = icmp ne i64 %call111, 0
  br i1 %cmp112, label %then114, label %else115
then114:
  %ld117 = load i64, ptr %a107
  store i64 %ld117, ptr %a113
  br label %ifend116
else115:
  %ld118 = load i64, ptr %a105
  %call119 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call120 = call i64 @axm_int_add(i64 %ld118, i64 %call119)
  %ld121 = load i64, ptr %a107
  %ld122 = load ptr, ptr %a2
  %ld123 = load i64, ptr %a105
  %call124 = call i64 @axm_int_to_index(i64 %ld123)
  %call125 = call i64 @axm_vec_at(ptr %ld122, i64 %call124)
  %ld126 = load ptr, ptr %a36
  %ld127 = load i64, ptr %a105
  %call128 = call i64 @axm_int_to_index(i64 %ld127)
  %call129 = call i64 @axm_vec_at(ptr %ld126, i64 %call128)
  %call130 = call i64 @axm_int_mul(i64 %call125, i64 %call129)
  %call131 = call i64 @axm_int_add(i64 %ld121, i64 %call130)
  store i64 %call120, ptr %a105
  store i64 %call131, ptr %a107
  br label %loop_header108
ifend116:
  %ld132 = load i64, ptr %a113
  store i64 %ld132, ptr %a133
  br label %loop_exit134
loop_exit134:
  %ld135 = load i64, ptr %a133
  store i64 %ld135, ptr %a136
  %ld137 = load ptr, ptr %a38
  %call138 = call ptr @axm_fn_tensor_shape_strides(ptr %ld137)
  store ptr %call138, ptr %a139
  %ld140 = load ptr, ptr %a38
  %call141 = call i64 @axm_fn_tensor_shape_size(ptr %ld140)
  store i64 %call141, ptr %a142
  %call143 = call ptr @axm_vec_new(i64 0)
  store ptr %call143, ptr %a144
  %call145 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call145, ptr %a146
  br label %loop_header147
loop_header147:
  %ld148 = load i64, ptr %a146
  %ld149 = load i64, ptr %a142
  %call150 = call i64 @axm_int_eq(i64 %ld148, i64 %ld149)
  %cmp151 = icmp ne i64 %call150, 0
  br i1 %cmp151, label %then153, label %else154
then153:
  %ld156 = load ptr, ptr %a38
  %ld157 = load ptr, ptr %a144
  %call158 = call ptr @axm_tuple_new(i64 2)
  %cast159 = ptrtoint ptr %ld156 to i64
  call void @axm_tuple_set(ptr %call158, i64 0, i64 %cast159)
  %cast160 = ptrtoint ptr %ld157 to i64
  call void @axm_tuple_set(ptr %call158, i64 1, i64 %cast160)
  store ptr %call158, ptr %a152
  br label %ifend155
else154:
  %ld161 = load i64, ptr %a136
  %ld162 = load ptr, ptr %a40
  %ld163 = load ptr, ptr %a38
  %ld164 = load ptr, ptr %a139
  %ld165 = load i64, ptr %a146
  %call166 = call i64 @axm_fn_tensor_flat_offset(ptr %ld162, ptr %ld163, ptr %ld164, i64 %ld165)
  %call167 = call i64 @axm_int_add(i64 %ld161, i64 %call166)
  store i64 %call167, ptr %a168
  %ld169 = load ptr, ptr %a144
  %ld170 = load ptr, ptr %a11
  %ld171 = load i64, ptr %a168
  %call172 = call i64 @axm_int_to_index(i64 %ld171)
  %call173 = call i64 @axm_vec_at(ptr %ld170, i64 %call172)
  %cast174 = trunc i64 %call173 to i32
  %cast175 = bitcast i32 %cast174 to float
  %cast176 = bitcast float %cast175 to i32
  %cast177 = zext i32 %cast176 to i64
  call void @axm_vec_push(ptr %ld169, i64 %cast177)
  %ld178 = load i64, ptr %a146
  %call179 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call180 = call i64 @axm_int_add(i64 %ld178, i64 %call179)
  store i64 %call180, ptr %a146
  br label %loop_header147
ifend155:
  %ld181 = load ptr, ptr %a152
  store ptr %ld181, ptr %a182
  br label %loop_exit183
loop_exit183:
  %ld184 = load ptr, ptr %a182
  ret ptr %ld184
}


define internal ptr @axm_fn_tensor_f32_row(ptr %p0, i64 %p1) {
entry:
  %a76 = alloca i64
  %a68 = alloca i64
  %a66 = alloca ptr
  %a56 = alloca ptr
  %a54 = alloca ptr
  %a52 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a21 = alloca i64
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load i64, ptr %a10
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call13 = call i64 @axm_int_eq(i64 %ld11, i64 %call12)
  %cmp14 = icmp ne i64 %call13, 0
  br i1 %cmp14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_93)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a6
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call19 = call i64 @axm_int_to_index(i64 %call18)
  %call20 = call i64 @axm_vec_at(ptr %ld17, i64 %call19)
  store i64 %call20, ptr %a21
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a21
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a21
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_94)
  unreachable
when_end50:
  %call51 = call ptr @axm_vec_new(i64 0)
  store ptr %call51, ptr %a52
  %call53 = call ptr @axm_vec_new(i64 0)
  store ptr %call53, ptr %a54
  %call55 = call ptr @axm_vec_new(i64 0)
  store ptr %call55, ptr %a56
  %ld57 = load ptr, ptr %a52
  %ld58 = load i64, ptr %a35
  call void @axm_vec_push(ptr %ld57, i64 %ld58)
  %ld59 = load ptr, ptr %a54
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_8)
  call void @axm_vec_push(ptr %ld59, i64 %call60)
  %call61 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld62 = load i64, ptr %a10
  %call63 = call i64 @axm_int_from_i64(i64 0)
  %call64 = call i64 @axm_int_from_i64(i64 1)
  %call65 = call ptr @axm_range(i64 %call61, i64 %ld62, i64 %call64)
  store ptr %call65, ptr %a66
  %call67 = call i64 @axm_vec_len(ptr %call65)
  store i64 0, ptr %a68
  br label %iter_hdr69
iter_hdr69:
  %ld72 = load i64, ptr %a68
  %cmp73 = icmp slt i64 %ld72, %call67
  br i1 %cmp73, label %iter_body70, label %iter_exit71
iter_body70:
  %ld74 = load ptr, ptr %a66
  %call75 = call i64 @axm_vec_at(ptr %ld74, i64 %ld72)
  store i64 %call75, ptr %a76
  %ld77 = load ptr, ptr %a52
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %ld77, i64 %call78)
  %ld79 = load ptr, ptr %a54
  %ld80 = load ptr, ptr %a6
  %ld81 = load i64, ptr %a76
  %call82 = call i64 @axm_int_to_index(i64 %ld81)
  %call83 = call i64 @axm_vec_at(ptr %ld80, i64 %call82)
  call void @axm_vec_push(ptr %ld79, i64 %call83)
  %ld84 = load ptr, ptr %a56
  %ld85 = load ptr, ptr %a6
  %ld86 = load i64, ptr %a76
  %call87 = call i64 @axm_int_to_index(i64 %ld86)
  %call88 = call i64 @axm_vec_at(ptr %ld85, i64 %call87)
  call void @axm_vec_push(ptr %ld84, i64 %call88)
  %ld89 = load i64, ptr %a68
  %bin90 = add i64 %ld89, 1
  store i64 %bin90, ptr %a68
  br label %iter_hdr69
iter_exit71:
  %ld91 = load ptr, ptr %a1
  %ld92 = load ptr, ptr %a52
  %ld93 = load ptr, ptr %a54
  %call94 = call ptr @axm_fn_tensor_f32_slice(ptr %ld91, ptr %ld92, ptr %ld93)
  %ld95 = load ptr, ptr %a56
  %call96 = call ptr @axm_fn_tensor_f32_reshape(ptr %call94, ptr %ld95)
  ret ptr %call96
}


define internal float @axm_fn_tensor_f32_at(ptr %p0, ptr %p1) {
entry:
  %a91 = alloca i64
  %a88 = alloca i64
  %a61 = alloca i1
  %a60 = alloca i64
  %a51 = alloca i64
  %a46 = alloca i64
  %a41 = alloca i64
  %a32 = alloca i64
  %a26 = alloca i64
  %a24 = alloca i64
  %a22 = alloca ptr
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a2
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_95)
  unreachable
when_end19:
  %ld20 = load ptr, ptr %a6
  %call21 = call ptr @axm_fn_tensor_shape_strides(ptr %ld20)
  store ptr %call21, ptr %a22
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call23, ptr %a24
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call25, ptr %a26
  br label %loop_header27
loop_header27:
  %ld28 = load i64, ptr %a24
  %ld29 = load i64, ptr %a10
  %call30 = call i64 @axm_int_eq(i64 %ld28, i64 %ld29)
  %cmp31 = icmp ne i64 %call30, 0
  br i1 %cmp31, label %then33, label %else34
then33:
  %ld36 = load i64, ptr %a26
  store i64 %ld36, ptr %a32
  br label %ifend35
else34:
  %ld37 = load ptr, ptr %a6
  %ld38 = load i64, ptr %a24
  %call39 = call i64 @axm_int_to_index(i64 %ld38)
  %call40 = call i64 @axm_vec_at(ptr %ld37, i64 %call39)
  store i64 %call40, ptr %a41
  %ld42 = load ptr, ptr %a2
  %ld43 = load i64, ptr %a24
  %call44 = call i64 @axm_int_to_index(i64 %ld43)
  %call45 = call i64 @axm_vec_at(ptr %ld42, i64 %call44)
  store i64 %call45, ptr %a46
  %ld47 = load i64, ptr %a46
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call49 = call i32 @axm_int_cmp(i64 %ld47, i64 %call48)
  %cmp50 = icmp eq i32 %call49, 0
  br i1 %cmp50, label %then52, label %else53
ifend35:
  %ld87 = load i64, ptr %a32
  store i64 %ld87, ptr %a88
  br label %loop_exit89
then52:
  %ld55 = load i64, ptr %a46
  %ld56 = load i64, ptr %a41
  %call57 = call i64 @axm_int_add(i64 %ld55, i64 %ld56)
  store i64 %call57, ptr %a51
  br label %ifend54
else53:
  %ld58 = load i64, ptr %a46
  store i64 %ld58, ptr %a51
  br label %ifend54
ifend54:
  %ld59 = load i64, ptr %a51
  store i64 %ld59, ptr %a60
  %ld63 = load i64, ptr %a60
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call65 = call i32 @axm_int_cmp(i64 %ld63, i64 %call64)
  %cmp66 = icmp eq i32 %call65, 0
  br i1 %cmp66, label %logic_short68, label %logic_next67
logic_end62:
  %ld73 = load i1, ptr %a61
  br i1 %ld73, label %when_then74, label %when_end75
logic_next67:
  %ld69 = load i64, ptr %a60
  %ld70 = load i64, ptr %a41
  %call71 = call i32 @axm_int_cmp(i64 %ld69, i64 %ld70)
  %cmp72 = icmp ne i32 %call71, 0
  store i1 %cmp72, ptr %a61
  br label %logic_end62
logic_short68:
  store i1 true, ptr %a61
  br label %logic_end62
when_then74:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_96)
  unreachable
when_end75:
  %ld76 = load i64, ptr %a24
  %call77 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call78 = call i64 @axm_int_add(i64 %ld76, i64 %call77)
  %ld79 = load i64, ptr %a26
  %ld80 = load i64, ptr %a60
  %ld81 = load ptr, ptr %a22
  %ld82 = load i64, ptr %a24
  %call83 = call i64 @axm_int_to_index(i64 %ld82)
  %call84 = call i64 @axm_vec_at(ptr %ld81, i64 %call83)
  %call85 = call i64 @axm_int_mul(i64 %ld80, i64 %call84)
  %call86 = call i64 @axm_int_add(i64 %ld79, i64 %call85)
  store i64 %call78, ptr %a24
  store i64 %call86, ptr %a26
  br label %loop_header27
loop_exit89:
  %ld90 = load i64, ptr %a88
  store i64 %ld90, ptr %a91
  %ld92 = load ptr, ptr %a1
  %call93 = call i64 @axm_tuple_get(ptr %ld92, i64 1)
  %cast94 = inttoptr i64 %call93 to ptr
  %ld95 = load i64, ptr %a91
  %call96 = call i64 @axm_int_to_index(i64 %ld95)
  %call97 = call i64 @axm_vec_at(ptr %cast94, i64 %call96)
  %cast98 = trunc i64 %call97 to i32
  %cast99 = bitcast i32 %cast98 to float
  ret float %cast99
}


define internal i64 @axm_fn_tensor_f32_flat_offset(ptr %p0, ptr %p1) {
entry:
  %a106 = alloca i64
  %a71 = alloca i1
  %a70 = alloca i64
  %a61 = alloca i64
  %a56 = alloca i64
  %a51 = alloca i64
  %a42 = alloca i64
  %a36 = alloca i64
  %a34 = alloca i64
  %a32 = alloca ptr
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a2
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  %call20 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_97)
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_5)
  %ld21 = load i64, ptr %a10
  %call22 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call22, i64 %ld21)
  %call23 = call ptr @axm_sb_finish(ptr %call22)
  call void @axm_sb_add_str(ptr %call20, ptr %call23)
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_5)
  %ld24 = load ptr, ptr %a2
  %call25 = call i64 @axm_vec_len(ptr %ld24)
  %call26 = call i64 @axm_int_from_i64(i64 %call25)
  %call27 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call27, i64 %call26)
  %call28 = call ptr @axm_sb_finish(ptr %call27)
  call void @axm_sb_add_str(ptr %call20, ptr %call28)
  %call29 = call ptr @axm_sb_finish(ptr %call20)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call29)
  unreachable
when_end19:
  %ld30 = load ptr, ptr %a6
  %call31 = call ptr @axm_fn_tensor_shape_strides(ptr %ld30)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call33, ptr %a34
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call35, ptr %a36
  br label %loop_header37
loop_header37:
  %ld38 = load i64, ptr %a34
  %ld39 = load i64, ptr %a10
  %call40 = call i64 @axm_int_eq(i64 %ld38, i64 %ld39)
  %cmp41 = icmp ne i64 %call40, 0
  br i1 %cmp41, label %then43, label %else44
then43:
  %ld46 = load i64, ptr %a36
  store i64 %ld46, ptr %a42
  br label %ifend45
else44:
  %ld47 = load ptr, ptr %a6
  %ld48 = load i64, ptr %a34
  %call49 = call i64 @axm_int_to_index(i64 %ld48)
  %call50 = call i64 @axm_vec_at(ptr %ld47, i64 %call49)
  store i64 %call50, ptr %a51
  %ld52 = load ptr, ptr %a2
  %ld53 = load i64, ptr %a34
  %call54 = call i64 @axm_int_to_index(i64 %ld53)
  %call55 = call i64 @axm_vec_at(ptr %ld52, i64 %call54)
  store i64 %call55, ptr %a56
  %ld57 = load i64, ptr %a56
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call59 = call i32 @axm_int_cmp(i64 %ld57, i64 %call58)
  %cmp60 = icmp eq i32 %call59, 0
  br i1 %cmp60, label %then62, label %else63
ifend45:
  %ld105 = load i64, ptr %a42
  store i64 %ld105, ptr %a106
  br label %loop_exit107
then62:
  %ld65 = load i64, ptr %a56
  %ld66 = load i64, ptr %a51
  %call67 = call i64 @axm_int_add(i64 %ld65, i64 %ld66)
  store i64 %call67, ptr %a61
  br label %ifend64
else63:
  %ld68 = load i64, ptr %a56
  store i64 %ld68, ptr %a61
  br label %ifend64
ifend64:
  %ld69 = load i64, ptr %a61
  store i64 %ld69, ptr %a70
  %ld73 = load i64, ptr %a70
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call75 = call i32 @axm_int_cmp(i64 %ld73, i64 %call74)
  %cmp76 = icmp eq i32 %call75, 0
  br i1 %cmp76, label %logic_short78, label %logic_next77
logic_end72:
  %ld83 = load i1, ptr %a71
  br i1 %ld83, label %when_then84, label %when_end85
logic_next77:
  %ld79 = load i64, ptr %a70
  %ld80 = load i64, ptr %a51
  %call81 = call i32 @axm_int_cmp(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i32 %call81, 0
  store i1 %cmp82, ptr %a71
  br label %logic_end72
logic_short78:
  store i1 true, ptr %a71
  br label %logic_end72
when_then84:
  %call86 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_98)
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_5)
  %ld87 = load i64, ptr %a56
  %call88 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call88, i64 %ld87)
  %call89 = call ptr @axm_sb_finish(ptr %call88)
  call void @axm_sb_add_str(ptr %call86, ptr %call89)
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_5)
  %ld90 = load i64, ptr %a51
  %call91 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call91, i64 %ld90)
  %call92 = call ptr @axm_sb_finish(ptr %call91)
  call void @axm_sb_add_str(ptr %call86, ptr %call92)
  %call93 = call ptr @axm_sb_finish(ptr %call86)
  call void @axm_trap_code(ptr @axm_str_53, ptr %call93)
  unreachable
when_end85:
  %ld94 = load i64, ptr %a34
  %call95 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call96 = call i64 @axm_int_add(i64 %ld94, i64 %call95)
  %ld97 = load i64, ptr %a36
  %ld98 = load i64, ptr %a70
  %ld99 = load ptr, ptr %a32
  %ld100 = load i64, ptr %a34
  %call101 = call i64 @axm_int_to_index(i64 %ld100)
  %call102 = call i64 @axm_vec_at(ptr %ld99, i64 %call101)
  %call103 = call i64 @axm_int_mul(i64 %ld98, i64 %call102)
  %call104 = call i64 @axm_int_add(i64 %ld97, i64 %call103)
  store i64 %call96, ptr %a34
  store i64 %call104, ptr %a36
  br label %loop_header37
loop_exit107:
  %ld108 = load i64, ptr %a106
  ret i64 %ld108
}


define internal void @axm_fn_tensor_f32_set_x0021(ptr %p0, ptr %p1, float %p2) {
entry:
  %a3 = alloca float
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store float %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 1)
  %cast6 = inttoptr i64 %call5 to ptr
  %ld7 = load ptr, ptr %a1
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_fn_tensor_f32_flat_offset(ptr %ld7, ptr %ld8)
  %call10 = call i64 @axm_int_to_index(i64 %call9)
  %ld11 = load float, ptr %a3
  %cast12 = bitcast float %ld11 to i32
  %cast13 = zext i32 %cast12 to i64
  call void @axm_vec_set(ptr %cast6, i64 %call10, i64 %cast13)
  ret void
}


define internal void @axm_fn_tensor_f32_acc_x0021(ptr %p0, ptr %p1, float %p2) {
entry:
  %a7 = alloca i64
  %a3 = alloca float
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store float %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load ptr, ptr %a2
  %call6 = call i64 @axm_fn_tensor_f32_flat_offset(ptr %ld4, ptr %ld5)
  store i64 %call6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  %ld11 = load i64, ptr %a7
  %call12 = call i64 @axm_int_to_index(i64 %ld11)
  %ld13 = load ptr, ptr %a1
  %call14 = call i64 @axm_tuple_get(ptr %ld13, i64 1)
  %cast15 = inttoptr i64 %call14 to ptr
  %ld16 = load i64, ptr %a7
  %call17 = call i64 @axm_int_to_index(i64 %ld16)
  %call18 = call i64 @axm_vec_at(ptr %cast15, i64 %call17)
  %cast19 = trunc i64 %call18 to i32
  %cast20 = bitcast i32 %cast19 to float
  %ld21 = load float, ptr %a3
  %bin22 = fadd float %cast20, %ld21
  %cast23 = bitcast float %bin22 to i32
  %cast24 = zext i32 %cast23 to i64
  call void @axm_vec_set(ptr %cast10, i64 %call12, i64 %cast24)
  ret void
}


define internal ptr @axm_fn_tensor_f32_concat(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a249 = alloca ptr
  %a210 = alloca float
  %a204 = alloca i64
  %a197 = alloca i64
  %a190 = alloca i64
  %a170 = alloca ptr
  %a164 = alloca i64
  %a162 = alloca ptr
  %a160 = alloca i64
  %a155 = alloca i64
  %a152 = alloca ptr
  %a149 = alloca ptr
  %a146 = alloca ptr
  %a124 = alloca i64
  %a96 = alloca i1
  %a95 = alloca i64
  %a87 = alloca i64
  %a85 = alloca ptr
  %a79 = alloca ptr
  %a53 = alloca i1
  %a52 = alloca i64
  %a43 = alloca i64
  %a23 = alloca i64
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
  %call22 = call i64 @axm_int_from_i64(i64 %call21)
  store i64 %call22, ptr %a23
  %ld24 = load i64, ptr %a23
  %ld25 = load ptr, ptr %a11
  %call26 = call i64 @axm_vec_len(ptr %ld25)
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  %call28 = call i64 @axm_int_eq(i64 %ld24, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  %bin30 = xor i1 %cmp29, true
  br i1 %bin30, label %when_then31, label %when_end32
when_then31:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_99)
  unreachable
when_end32:
  %ld33 = load i64, ptr %a23
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call35 = call i64 @axm_int_eq(i64 %ld33, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %when_then37, label %when_end38
when_then37:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_100)
  unreachable
when_end38:
  %ld39 = load i64, ptr %a3
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i32 @axm_int_cmp(i64 %ld39, i64 %call40)
  %cmp42 = icmp eq i32 %call41, 0
  br i1 %cmp42, label %then44, label %else45
then44:
  %ld47 = load i64, ptr %a3
  %ld48 = load i64, ptr %a23
  %call49 = call i64 @axm_int_add(i64 %ld47, i64 %ld48)
  store i64 %call49, ptr %a43
  br label %ifend46
else45:
  %ld50 = load i64, ptr %a3
  store i64 %ld50, ptr %a43
  br label %ifend46
ifend46:
  %ld51 = load i64, ptr %a43
  store i64 %ld51, ptr %a52
  %ld55 = load i64, ptr %a52
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call57 = call i32 @axm_int_cmp(i64 %ld55, i64 %call56)
  %cmp58 = icmp eq i32 %call57, 0
  br i1 %cmp58, label %logic_short60, label %logic_next59
logic_end54:
  %ld65 = load i1, ptr %a53
  br i1 %ld65, label %when_then66, label %when_end67
logic_next59:
  %ld61 = load i64, ptr %a52
  %ld62 = load i64, ptr %a23
  %call63 = call i32 @axm_int_cmp(i64 %ld61, i64 %ld62)
  %cmp64 = icmp ne i32 %call63, 0
  store i1 %cmp64, ptr %a53
  br label %logic_end54
logic_short60:
  store i1 true, ptr %a53
  br label %logic_end54
when_then66:
  %ld68 = load i64, ptr %a3
  %ld69 = load i64, ptr %a23
  %call70 = call ptr @axm_vec_new(i64 0)
  %call71 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call71, i64 %ld68)
  %call72 = call ptr @axm_sb_finish(ptr %call71)
  %cast73 = ptrtoint ptr %call72 to i64
  call void @axm_vec_push(ptr %call70, i64 %cast73)
  %call74 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call74, i64 %ld69)
  %call75 = call ptr @axm_sb_finish(ptr %call74)
  %cast76 = ptrtoint ptr %call75 to i64
  call void @axm_vec_push(ptr %call70, i64 %cast76)
  %call77 = call ptr @axm_fmt(ptr @axm_str_101, ptr %call70)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call77)
  unreachable
when_end67:
  %call78 = call ptr @axm_vec_new(i64 0)
  store ptr %call78, ptr %a79
  %call80 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld81 = load i64, ptr %a23
  %call82 = call i64 @axm_int_from_i64(i64 0)
  %call83 = call i64 @axm_int_from_i64(i64 1)
  %call84 = call ptr @axm_range(i64 %call80, i64 %ld81, i64 %call83)
  store ptr %call84, ptr %a85
  %call86 = call i64 @axm_vec_len(ptr %call84)
  store i64 0, ptr %a87
  br label %iter_hdr88
iter_hdr88:
  %ld91 = load i64, ptr %a87
  %cmp92 = icmp slt i64 %ld91, %call86
  br i1 %cmp92, label %iter_body89, label %iter_exit90
iter_body89:
  %ld93 = load ptr, ptr %a85
  %call94 = call i64 @axm_vec_at(ptr %ld93, i64 %ld91)
  store i64 %call94, ptr %a95
  %ld98 = load i64, ptr %a95
  %ld99 = load i64, ptr %a52
  %call100 = call i64 @axm_int_eq(i64 %ld98, i64 %ld99)
  %cmp101 = icmp ne i64 %call100, 0
  %bin102 = xor i1 %cmp101, true
  br i1 %bin102, label %logic_next103, label %logic_short104
iter_exit90:
  %ld144 = load ptr, ptr %a7
  %call145 = call ptr @axm_fn_tensor_shape_strides(ptr %ld144)
  store ptr %call145, ptr %a146
  %ld147 = load ptr, ptr %a11
  %call148 = call ptr @axm_fn_tensor_shape_strides(ptr %ld147)
  store ptr %call148, ptr %a149
  %ld150 = load ptr, ptr %a79
  %call151 = call ptr @axm_fn_tensor_shape_strides(ptr %ld150)
  store ptr %call151, ptr %a152
  %ld153 = load ptr, ptr %a79
  %call154 = call i64 @axm_fn_tensor_shape_size(ptr %ld153)
  store i64 %call154, ptr %a155
  %ld156 = load ptr, ptr %a7
  %ld157 = load i64, ptr %a52
  %call158 = call i64 @axm_int_to_index(i64 %ld157)
  %call159 = call i64 @axm_vec_at(ptr %ld156, i64 %call158)
  store i64 %call159, ptr %a160
  %call161 = call ptr @axm_vec_new(i64 0)
  store ptr %call161, ptr %a162
  %call163 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call163, ptr %a164
  br label %loop_header165
logic_end97:
  %ld116 = load i1, ptr %a96
  br i1 %ld116, label %when_then117, label %when_end118
logic_next103:
  %ld105 = load ptr, ptr %a7
  %ld106 = load i64, ptr %a95
  %call107 = call i64 @axm_int_to_index(i64 %ld106)
  %call108 = call i64 @axm_vec_at(ptr %ld105, i64 %call107)
  %ld109 = load ptr, ptr %a11
  %ld110 = load i64, ptr %a95
  %call111 = call i64 @axm_int_to_index(i64 %ld110)
  %call112 = call i64 @axm_vec_at(ptr %ld109, i64 %call111)
  %call113 = call i64 @axm_int_eq(i64 %call108, i64 %call112)
  %cmp114 = icmp ne i64 %call113, 0
  %bin115 = xor i1 %cmp114, true
  store i1 %bin115, ptr %a96
  br label %logic_end97
logic_short104:
  store i1 false, ptr %a96
  br label %logic_end97
when_then117:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_102)
  unreachable
when_end118:
  %ld119 = load ptr, ptr %a79
  %ld120 = load i64, ptr %a95
  %ld121 = load i64, ptr %a52
  %call122 = call i64 @axm_int_eq(i64 %ld120, i64 %ld121)
  %cmp123 = icmp ne i64 %call122, 0
  br i1 %cmp123, label %then125, label %else126
then125:
  %ld128 = load ptr, ptr %a7
  %ld129 = load i64, ptr %a95
  %call130 = call i64 @axm_int_to_index(i64 %ld129)
  %call131 = call i64 @axm_vec_at(ptr %ld128, i64 %call130)
  %ld132 = load ptr, ptr %a11
  %ld133 = load i64, ptr %a95
  %call134 = call i64 @axm_int_to_index(i64 %ld133)
  %call135 = call i64 @axm_vec_at(ptr %ld132, i64 %call134)
  %call136 = call i64 @axm_int_add(i64 %call131, i64 %call135)
  store i64 %call136, ptr %a124
  br label %ifend127
else126:
  %ld137 = load ptr, ptr %a7
  %ld138 = load i64, ptr %a95
  %call139 = call i64 @axm_int_to_index(i64 %ld138)
  %call140 = call i64 @axm_vec_at(ptr %ld137, i64 %call139)
  store i64 %call140, ptr %a124
  br label %ifend127
ifend127:
  %ld141 = load i64, ptr %a124
  call void @axm_vec_push(ptr %ld119, i64 %ld141)
  %ld142 = load i64, ptr %a87
  %bin143 = add i64 %ld142, 1
  store i64 %bin143, ptr %a87
  br label %iter_hdr88
loop_header165:
  %ld166 = load i64, ptr %a164
  %ld167 = load i64, ptr %a155
  %call168 = call i64 @axm_int_eq(i64 %ld166, i64 %ld167)
  %cmp169 = icmp ne i64 %call168, 0
  br i1 %cmp169, label %then171, label %else172
then171:
  %ld174 = load ptr, ptr %a79
  %ld175 = load ptr, ptr %a162
  %call176 = call ptr @axm_tuple_new(i64 2)
  %cast177 = ptrtoint ptr %ld174 to i64
  call void @axm_tuple_set(ptr %call176, i64 0, i64 %cast177)
  %cast178 = ptrtoint ptr %ld175 to i64
  call void @axm_tuple_set(ptr %call176, i64 1, i64 %cast178)
  store ptr %call176, ptr %a170
  br label %ifend173
else172:
  %ld179 = load i64, ptr %a164
  %ld180 = load ptr, ptr %a152
  %ld181 = load i64, ptr %a52
  %call182 = call i64 @axm_int_to_index(i64 %ld181)
  %call183 = call i64 @axm_vec_at(ptr %ld180, i64 %call182)
  %call184 = call i64 @axm_int_div(i64 %ld179, i64 %call183)
  %ld185 = load ptr, ptr %a79
  %ld186 = load i64, ptr %a52
  %call187 = call i64 @axm_int_to_index(i64 %ld186)
  %call188 = call i64 @axm_vec_at(ptr %ld185, i64 %call187)
  %call189 = call i64 @axm_int_mod(i64 %call184, i64 %call188)
  store i64 %call189, ptr %a190
  %ld191 = load ptr, ptr %a146
  %ld192 = load ptr, ptr %a79
  %ld193 = load ptr, ptr %a152
  %ld194 = load i64, ptr %a164
  %ld195 = load i64, ptr %a52
  %call196 = call i64 @axm_fn_tensor_concat_base(ptr %ld191, ptr %ld192, ptr %ld193, i64 %ld194, i64 %ld195)
  store i64 %call196, ptr %a197
  %ld198 = load ptr, ptr %a149
  %ld199 = load ptr, ptr %a79
  %ld200 = load ptr, ptr %a152
  %ld201 = load i64, ptr %a164
  %ld202 = load i64, ptr %a52
  %call203 = call i64 @axm_fn_tensor_concat_base(ptr %ld198, ptr %ld199, ptr %ld200, i64 %ld201, i64 %ld202)
  store i64 %call203, ptr %a204
  %ld205 = load ptr, ptr %a162
  %ld206 = load i64, ptr %a190
  %ld207 = load i64, ptr %a160
  %call208 = call i32 @axm_int_cmp(i64 %ld206, i64 %ld207)
  %cmp209 = icmp eq i32 %call208, 0
  br i1 %cmp209, label %then211, label %else212
ifend173:
  %ld248 = load ptr, ptr %a170
  store ptr %ld248, ptr %a249
  br label %loop_exit250
then211:
  %ld214 = load ptr, ptr %a15
  %ld215 = load i64, ptr %a197
  %ld216 = load i64, ptr %a190
  %ld217 = load ptr, ptr %a146
  %ld218 = load i64, ptr %a52
  %call219 = call i64 @axm_int_to_index(i64 %ld218)
  %call220 = call i64 @axm_vec_at(ptr %ld217, i64 %call219)
  %call221 = call i64 @axm_int_mul(i64 %ld216, i64 %call220)
  %call222 = call i64 @axm_int_add(i64 %ld215, i64 %call221)
  %call223 = call i64 @axm_int_to_index(i64 %call222)
  %call224 = call i64 @axm_vec_at(ptr %ld214, i64 %call223)
  %cast225 = trunc i64 %call224 to i32
  %cast226 = bitcast i32 %cast225 to float
  store float %cast226, ptr %a210
  br label %ifend213
else212:
  %ld227 = load ptr, ptr %a19
  %ld228 = load i64, ptr %a204
  %ld229 = load i64, ptr %a190
  %ld230 = load i64, ptr %a160
  %call231 = call i64 @axm_int_sub(i64 %ld229, i64 %ld230)
  %ld232 = load ptr, ptr %a149
  %ld233 = load i64, ptr %a52
  %call234 = call i64 @axm_int_to_index(i64 %ld233)
  %call235 = call i64 @axm_vec_at(ptr %ld232, i64 %call234)
  %call236 = call i64 @axm_int_mul(i64 %call231, i64 %call235)
  %call237 = call i64 @axm_int_add(i64 %ld228, i64 %call236)
  %call238 = call i64 @axm_int_to_index(i64 %call237)
  %call239 = call i64 @axm_vec_at(ptr %ld227, i64 %call238)
  %cast240 = trunc i64 %call239 to i32
  %cast241 = bitcast i32 %cast240 to float
  store float %cast241, ptr %a210
  br label %ifend213
ifend213:
  %ld242 = load float, ptr %a210
  %cast243 = bitcast float %ld242 to i32
  %cast244 = zext i32 %cast243 to i64
  call void @axm_vec_push(ptr %ld205, i64 %cast244)
  %ld245 = load i64, ptr %a164
  %call246 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call247 = call i64 @axm_int_add(i64 %ld245, i64 %call246)
  store i64 %call247, ptr %a164
  br label %loop_header165
loop_exit250:
  %ld251 = load ptr, ptr %a249
  ret ptr %ld251
}


define internal i1 @axm_fn_tensor_f32_all_equal(ptr %p0, ptr %p1) {
entry:
  %a81 = alloca i1
  %a72 = alloca i1
  %a47 = alloca i1
  %a41 = alloca i64
  %a36 = alloca i1
  %a28 = alloca i64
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
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  store i64 %call27, ptr %a28
  %ld29 = load i64, ptr %a28
  %ld30 = load ptr, ptr %a22
  %call31 = call i64 @axm_vec_len(ptr %ld30)
  %call32 = call i64 @axm_int_from_i64(i64 %call31)
  %call33 = call i64 @axm_int_eq(i64 %ld29, i64 %call32)
  %cmp34 = icmp ne i64 %call33, 0
  %bin35 = xor i1 %cmp34, true
  br i1 %bin35, label %then37, label %else38
ifend14:
  %ld85 = load i1, ptr %a11
  ret i1 %ld85
then37:
  store i1 false, ptr %a36
  br label %ifend39
else38:
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call40, ptr %a41
  br label %loop_header42
ifend39:
  %ld84 = load i1, ptr %a36
  store i1 %ld84, ptr %a11
  br label %ifend14
loop_header42:
  %ld43 = load i64, ptr %a41
  %ld44 = load i64, ptr %a28
  %call45 = call i64 @axm_int_eq(i64 %ld43, i64 %ld44)
  %cmp46 = icmp ne i64 %call45, 0
  br i1 %cmp46, label %then48, label %else49
then48:
  store i1 true, ptr %a47
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a18
  %ld52 = load i64, ptr %a41
  %call53 = call i64 @axm_int_to_index(i64 %ld52)
  %call54 = call i64 @axm_vec_at(ptr %ld51, i64 %call53)
  %cast55 = trunc i64 %call54 to i32
  %cast56 = bitcast i32 %cast55 to float
  %ld57 = load ptr, ptr %a22
  %ld58 = load i64, ptr %a41
  %call59 = call i64 @axm_int_to_index(i64 %ld58)
  %call60 = call i64 @axm_vec_at(ptr %ld57, i64 %call59)
  %cast61 = trunc i64 %call60 to i32
  %cast62 = bitcast i32 %cast61 to float
  %cast63 = bitcast float %cast56 to i32
  %cast64 = zext i32 %cast63 to i64
  %cast65 = bitcast float %cast62 to i32
  %cast66 = zext i32 %cast65 to i64
  %cast67 = trunc i64 %cast64 to i32
  %cast68 = bitcast i32 %cast67 to float
  %cast69 = trunc i64 %cast66 to i32
  %cast70 = bitcast i32 %cast69 to float
  %cmp71 = fcmp oeq float %cast68, %cast70
  br i1 %cmp71, label %then73, label %else74
ifend50:
  %ld80 = load i1, ptr %a47
  store i1 %ld80, ptr %a81
  br label %loop_exit82
then73:
  %ld76 = load i64, ptr %a41
  %call77 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call78 = call i64 @axm_int_add(i64 %ld76, i64 %call77)
  store i64 %call78, ptr %a41
  br label %loop_header42
else74:
  store i1 false, ptr %a72
  br label %ifend75
ifend75:
  %ld79 = load i1, ptr %a72
  store i1 %ld79, ptr %a47
  br label %ifend50
loop_exit82:
  %ld83 = load i1, ptr %a81
  store i1 %ld83, ptr %a36
  br label %ifend39
}


define internal i1 @axm_fn_tensor_f32_all_close(ptr %p0, ptr %p1, float %p2, float %p3) {
entry:
  %a91 = alloca i1
  %a82 = alloca i1
  %a66 = alloca float
  %a59 = alloca float
  %a49 = alloca i1
  %a43 = alloca i64
  %a38 = alloca i1
  %a30 = alloca i64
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
  %call29 = call i64 @axm_int_from_i64(i64 %call28)
  store i64 %call29, ptr %a30
  %ld31 = load i64, ptr %a30
  %ld32 = load ptr, ptr %a24
  %call33 = call i64 @axm_vec_len(ptr %ld32)
  %call34 = call i64 @axm_int_from_i64(i64 %call33)
  %call35 = call i64 @axm_int_eq(i64 %ld31, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  br i1 %bin37, label %then39, label %else40
ifend16:
  %ld95 = load i1, ptr %a13
  ret i1 %ld95
then39:
  store i1 false, ptr %a38
  br label %ifend41
else40:
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call42, ptr %a43
  br label %loop_header44
ifend41:
  %ld94 = load i1, ptr %a38
  store i1 %ld94, ptr %a13
  br label %ifend16
loop_header44:
  %ld45 = load i64, ptr %a43
  %ld46 = load i64, ptr %a30
  %call47 = call i64 @axm_int_eq(i64 %ld45, i64 %ld46)
  %cmp48 = icmp ne i64 %call47, 0
  br i1 %cmp48, label %then50, label %else51
then50:
  store i1 true, ptr %a49
  br label %ifend52
else51:
  %ld53 = load ptr, ptr %a20
  %ld54 = load i64, ptr %a43
  %call55 = call i64 @axm_int_to_index(i64 %ld54)
  %call56 = call i64 @axm_vec_at(ptr %ld53, i64 %call55)
  %cast57 = trunc i64 %call56 to i32
  %cast58 = bitcast i32 %cast57 to float
  store float %cast58, ptr %a59
  %ld60 = load ptr, ptr %a24
  %ld61 = load i64, ptr %a43
  %call62 = call i64 @axm_int_to_index(i64 %ld61)
  %call63 = call i64 @axm_vec_at(ptr %ld60, i64 %call62)
  %cast64 = trunc i64 %call63 to i32
  %cast65 = bitcast i32 %cast64 to float
  store float %cast65, ptr %a66
  %ld67 = load float, ptr %a59
  %ld68 = load float, ptr %a66
  %bin69 = fsub float %ld67, %ld68
  %cmp70 = fcmp olt float %bin69, 0.0
  %bin71 = fsub float 0.0, %bin69
  %sel72 = select i1 %cmp70, float %bin71, float %bin69
  %ld73 = load float, ptr %a4
  %ld74 = load float, ptr %a3
  %ld75 = load float, ptr %a66
  %cmp76 = fcmp olt float %ld75, 0.0
  %bin77 = fsub float 0.0, %ld75
  %sel78 = select i1 %cmp76, float %bin77, float %ld75
  %bin79 = fmul float %ld74, %sel78
  %bin80 = fadd float %ld73, %bin79
  %cmp81 = fcmp ole float %sel72, %bin80
  br i1 %cmp81, label %then83, label %else84
ifend52:
  %ld90 = load i1, ptr %a49
  store i1 %ld90, ptr %a91
  br label %loop_exit92
then83:
  %ld86 = load i64, ptr %a43
  %call87 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call88 = call i64 @axm_int_add(i64 %ld86, i64 %call87)
  store i64 %call88, ptr %a43
  br label %loop_header44
else84:
  store i1 false, ptr %a82
  br label %ifend85
ifend85:
  %ld89 = load i1, ptr %a82
  store i1 %ld89, ptr %a49
  br label %ifend52
loop_exit92:
  %ld93 = load i1, ptr %a91
  store i1 %ld93, ptr %a38
  br label %ifend41
}


define internal ptr @axm_fn_tensor_f32_to_f64(ptr %p0) {
entry:
  %a46 = alloca ptr
  %a37 = alloca float
  %a19 = alloca ptr
  %a13 = alloca i64
  %a11 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  br label %loop_header14
loop_header14:
  %ld15 = load i64, ptr %a13
  %ld16 = load i64, ptr %a9
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %ld16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load ptr, ptr %a11
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  %cast30 = ptrtoint ptr %ld27 to i64
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %cast30)
  store ptr %call28, ptr %a19
  br label %ifend22
else21:
  %ld31 = load ptr, ptr %a5
  %ld32 = load i64, ptr %a13
  %call33 = call i64 @axm_int_to_index(i64 %ld32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = trunc i64 %call34 to i32
  %cast36 = bitcast i32 %cast35 to float
  store float %cast36, ptr %a37
  %ld38 = load ptr, ptr %a11
  %ld39 = load float, ptr %a37
  %cast40 = fpext float %ld39 to double
  %cast41 = bitcast double %cast40 to i64
  call void @axm_vec_push(ptr %ld38, i64 %cast41)
  %ld42 = load i64, ptr %a13
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_add(i64 %ld42, i64 %call43)
  store i64 %call44, ptr %a13
  br label %loop_header14
ifend22:
  %ld45 = load ptr, ptr %a19
  store ptr %ld45, ptr %a46
  br label %loop_exit47
loop_exit47:
  %ld48 = load ptr, ptr %a46
  ret ptr %ld48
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
  %call6 = call i64 @axm_int_from_i64(i64 %call5)
  ret i64 %call6
}


define internal i64 @axm_fn_tensor_f32_size(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  %call6 = call i64 @axm_int_from_i64(i64 %call5)
  ret i64 %call6
}


define internal ptr @axm_fn_tensor_f32_dtype(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  ret ptr @axm_str_103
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
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld8 = load ptr, ptr %a5
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_to_index(i64 %call7)
  %call12 = call i64 @axm_int_to_index(i64 %call10)
  %call13 = call ptr @axm_vec_slice(ptr %ld6, i64 %call11, i64 %call12)
  ret ptr %call13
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
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call10 = call i64 @axm_int_eq(i64 %call8, i64 %call9)
  %cmp11 = icmp ne i64 %call10, 0
  %bin12 = xor i1 %cmp11, true
  br i1 %bin12, label %when_then13, label %when_end14
when_then13:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_104)
  unreachable
when_end14:
  %ld15 = load ptr, ptr %a5
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call17 = call i64 @axm_int_to_index(i64 %call16)
  %call18 = call i64 @axm_vec_at(ptr %ld15, i64 %call17)
  %cast19 = trunc i64 %call18 to i32
  %cast20 = bitcast i32 %cast19 to float
  ret float %cast20
}


define internal ptr @axm_fn_tensor_f32_add(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f32_sub(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call6 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f32_mul(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call6 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f32_div(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call6 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f32_maximum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call6 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f32_minimum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call6 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f32_pow(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call6 = call ptr @axm_fn_tensor_f32_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f32_neg(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_abs(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_sqrt(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_exp(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_log(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_sin(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_cos(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_square(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_62)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_reciprocal(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_relu(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_sigmoid(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f32_tanh(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call4 = call ptr @axm_fn_tensor_f32_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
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


define internal ptr @axm_fn_tensor_f32_reduce_sum(ptr %p0) {
entry:
  %a58 = alloca float
  %a41 = alloca float
  %a35 = alloca float
  %a34 = alloca i64
  %a20 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %logic_next16, label %logic_short17
logic_end11:
  %ld19 = load i1, ptr %a10
  br i1 %ld19, label %then21, label %else22
logic_next16:
  %call18 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call18, ptr %a10
  br label %logic_end11
logic_short17:
  store i1 false, ptr %a10
  br label %logic_end11
then21:
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld25 = load ptr, ptr %a5
  %call26 = call ptr @axm_fn_cuda_f32_reduce(i64 %call24, ptr %ld25)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_to_index(i64 %call27)
  %call29 = call i64 @axm_vec_at(ptr %call26, i64 %call28)
  %cast30 = trunc i64 %call29 to i32
  %cast31 = bitcast i32 %cast30 to float
  %call32 = call ptr @axm_fn_tensor_f32_scalar(float %cast31)
  store ptr %call32, ptr %a20
  br label %ifend23
else22:
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call33, ptr %a34
  store float 0.0, ptr %a35
  br label %loop_header36
ifend23:
  %ld62 = load ptr, ptr %a20
  ret ptr %ld62
loop_header36:
  %ld37 = load i64, ptr %a34
  %ld38 = load i64, ptr %a9
  %call39 = call i64 @axm_int_eq(i64 %ld37, i64 %ld38)
  %cmp40 = icmp ne i64 %call39, 0
  br i1 %cmp40, label %then42, label %else43
then42:
  %ld45 = load float, ptr %a35
  store float %ld45, ptr %a41
  br label %ifend44
else43:
  %ld46 = load i64, ptr %a34
  %call47 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call48 = call i64 @axm_int_add(i64 %ld46, i64 %call47)
  %ld49 = load float, ptr %a35
  %ld50 = load ptr, ptr %a5
  %ld51 = load i64, ptr %a34
  %call52 = call i64 @axm_int_to_index(i64 %ld51)
  %call53 = call i64 @axm_vec_at(ptr %ld50, i64 %call52)
  %cast54 = trunc i64 %call53 to i32
  %cast55 = bitcast i32 %cast54 to float
  %bin56 = fadd float %ld49, %cast55
  store i64 %call48, ptr %a34
  store float %bin56, ptr %a35
  br label %loop_header36
ifend44:
  %ld57 = load float, ptr %a41
  store float %ld57, ptr %a58
  br label %loop_exit59
loop_exit59:
  %ld60 = load float, ptr %a58
  %call61 = call ptr @axm_fn_tensor_f32_scalar(float %ld60)
  store ptr %call61, ptr %a20
  br label %ifend23
}


define internal ptr @axm_fn_tensor_f32_reduce_prod(ptr %p0) {
entry:
  %a58 = alloca float
  %a41 = alloca float
  %a35 = alloca float
  %a34 = alloca i64
  %a20 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %logic_next16, label %logic_short17
logic_end11:
  %ld19 = load i1, ptr %a10
  br i1 %ld19, label %then21, label %else22
logic_next16:
  %call18 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call18, ptr %a10
  br label %logic_end11
logic_short17:
  store i1 false, ptr %a10
  br label %logic_end11
then21:
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld25 = load ptr, ptr %a5
  %call26 = call ptr @axm_fn_cuda_f32_reduce(i64 %call24, ptr %ld25)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_to_index(i64 %call27)
  %call29 = call i64 @axm_vec_at(ptr %call26, i64 %call28)
  %cast30 = trunc i64 %call29 to i32
  %cast31 = bitcast i32 %cast30 to float
  %call32 = call ptr @axm_fn_tensor_f32_scalar(float %cast31)
  store ptr %call32, ptr %a20
  br label %ifend23
else22:
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call33, ptr %a34
  store float 1.0, ptr %a35
  br label %loop_header36
ifend23:
  %ld62 = load ptr, ptr %a20
  ret ptr %ld62
loop_header36:
  %ld37 = load i64, ptr %a34
  %ld38 = load i64, ptr %a9
  %call39 = call i64 @axm_int_eq(i64 %ld37, i64 %ld38)
  %cmp40 = icmp ne i64 %call39, 0
  br i1 %cmp40, label %then42, label %else43
then42:
  %ld45 = load float, ptr %a35
  store float %ld45, ptr %a41
  br label %ifend44
else43:
  %ld46 = load i64, ptr %a34
  %call47 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call48 = call i64 @axm_int_add(i64 %ld46, i64 %call47)
  %ld49 = load float, ptr %a35
  %ld50 = load ptr, ptr %a5
  %ld51 = load i64, ptr %a34
  %call52 = call i64 @axm_int_to_index(i64 %ld51)
  %call53 = call i64 @axm_vec_at(ptr %ld50, i64 %call52)
  %cast54 = trunc i64 %call53 to i32
  %cast55 = bitcast i32 %cast54 to float
  %bin56 = fmul float %ld49, %cast55
  store i64 %call48, ptr %a34
  store float %bin56, ptr %a35
  br label %loop_header36
ifend44:
  %ld57 = load float, ptr %a41
  store float %ld57, ptr %a58
  br label %loop_exit59
loop_exit59:
  %ld60 = load float, ptr %a58
  %call61 = call ptr @axm_fn_tensor_f32_scalar(float %ld60)
  store ptr %call61, ptr %a20
  br label %ifend23
}


define internal ptr @axm_fn_tensor_f32_reduce_mean(ptr %p0) {
entry:
  %a58 = alloca float
  %a55 = alloca float
  %a38 = alloca float
  %a32 = alloca float
  %a31 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_105)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f32_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = trunc i64 %call26 to i32
  %cast28 = bitcast i32 %cast27 to float
  %call29 = call ptr @axm_fn_tensor_f32_scalar(float %cast28)
  store ptr %call29, ptr %a17
  br label %ifend20
else19:
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call30, ptr %a31
  store float 0.0, ptr %a32
  br label %loop_header33
ifend20:
  %ld65 = load ptr, ptr %a17
  ret ptr %ld65
loop_header33:
  %ld34 = load i64, ptr %a31
  %ld35 = load i64, ptr %a9
  %call36 = call i64 @axm_int_eq(i64 %ld34, i64 %ld35)
  %cmp37 = icmp ne i64 %call36, 0
  br i1 %cmp37, label %then39, label %else40
then39:
  %ld42 = load float, ptr %a32
  store float %ld42, ptr %a38
  br label %ifend41
else40:
  %ld43 = load i64, ptr %a31
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call45 = call i64 @axm_int_add(i64 %ld43, i64 %call44)
  %ld46 = load float, ptr %a32
  %ld47 = load ptr, ptr %a5
  %ld48 = load i64, ptr %a31
  %call49 = call i64 @axm_int_to_index(i64 %ld48)
  %call50 = call i64 @axm_vec_at(ptr %ld47, i64 %call49)
  %cast51 = trunc i64 %call50 to i32
  %cast52 = bitcast i32 %cast51 to float
  %bin53 = fadd float %ld46, %cast52
  store i64 %call45, ptr %a31
  store float %bin53, ptr %a32
  br label %loop_header33
ifend41:
  %ld54 = load float, ptr %a38
  store float %ld54, ptr %a55
  br label %loop_exit56
loop_exit56:
  %ld57 = load float, ptr %a55
  store float %ld57, ptr %a58
  %ld59 = load float, ptr %a58
  %ld60 = load i64, ptr %a9
  %call61 = call double @axm_int_to_f64(i64 %ld60)
  %cast62 = fptrunc double %call61 to float
  %bin63 = fdiv float %ld59, %cast62
  %call64 = call ptr @axm_fn_tensor_f32_scalar(float %bin63)
  store ptr %call64, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f32_reduce_max(ptr %p0) {
entry:
  %a70 = alloca float
  %a62 = alloca float
  %a55 = alloca float
  %a44 = alloca float
  %a38 = alloca float
  %a31 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_106)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f32_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = trunc i64 %call26 to i32
  %cast28 = bitcast i32 %cast27 to float
  %call29 = call ptr @axm_fn_tensor_f32_scalar(float %cast28)
  store ptr %call29, ptr %a17
  br label %ifend20
else19:
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call30, ptr %a31
  %ld32 = load ptr, ptr %a5
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call34 = call i64 @axm_int_to_index(i64 %call33)
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %call34)
  %cast36 = trunc i64 %call35 to i32
  %cast37 = bitcast i32 %cast36 to float
  store float %cast37, ptr %a38
  br label %loop_header39
ifend20:
  %ld74 = load ptr, ptr %a17
  ret ptr %ld74
loop_header39:
  %ld40 = load i64, ptr %a31
  %ld41 = load i64, ptr %a9
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %ld41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
then45:
  %ld48 = load float, ptr %a38
  store float %ld48, ptr %a44
  br label %ifend47
else46:
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a31
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = trunc i64 %call52 to i32
  %cast54 = bitcast i32 %cast53 to float
  store float %cast54, ptr %a55
  %ld56 = load i64, ptr %a31
  %call57 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call58 = call i64 @axm_int_add(i64 %ld56, i64 %call57)
  %ld59 = load float, ptr %a55
  %ld60 = load float, ptr %a38
  %cmp61 = fcmp ogt float %ld59, %ld60
  br i1 %cmp61, label %then63, label %else64
ifend47:
  %ld69 = load float, ptr %a44
  store float %ld69, ptr %a70
  br label %loop_exit71
then63:
  %ld66 = load float, ptr %a55
  store float %ld66, ptr %a62
  br label %ifend65
else64:
  %ld67 = load float, ptr %a38
  store float %ld67, ptr %a62
  br label %ifend65
ifend65:
  %ld68 = load float, ptr %a62
  store i64 %call58, ptr %a31
  store float %ld68, ptr %a38
  br label %loop_header39
loop_exit71:
  %ld72 = load float, ptr %a70
  %call73 = call ptr @axm_fn_tensor_f32_scalar(float %ld72)
  store ptr %call73, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f32_reduce_min(ptr %p0) {
entry:
  %a70 = alloca float
  %a62 = alloca float
  %a55 = alloca float
  %a44 = alloca float
  %a38 = alloca float
  %a31 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_107)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f32_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = trunc i64 %call26 to i32
  %cast28 = bitcast i32 %cast27 to float
  %call29 = call ptr @axm_fn_tensor_f32_scalar(float %cast28)
  store ptr %call29, ptr %a17
  br label %ifend20
else19:
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call30, ptr %a31
  %ld32 = load ptr, ptr %a5
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call34 = call i64 @axm_int_to_index(i64 %call33)
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %call34)
  %cast36 = trunc i64 %call35 to i32
  %cast37 = bitcast i32 %cast36 to float
  store float %cast37, ptr %a38
  br label %loop_header39
ifend20:
  %ld74 = load ptr, ptr %a17
  ret ptr %ld74
loop_header39:
  %ld40 = load i64, ptr %a31
  %ld41 = load i64, ptr %a9
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %ld41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
then45:
  %ld48 = load float, ptr %a38
  store float %ld48, ptr %a44
  br label %ifend47
else46:
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a31
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = trunc i64 %call52 to i32
  %cast54 = bitcast i32 %cast53 to float
  store float %cast54, ptr %a55
  %ld56 = load i64, ptr %a31
  %call57 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call58 = call i64 @axm_int_add(i64 %ld56, i64 %call57)
  %ld59 = load float, ptr %a55
  %ld60 = load float, ptr %a38
  %cmp61 = fcmp olt float %ld59, %ld60
  br i1 %cmp61, label %then63, label %else64
ifend47:
  %ld69 = load float, ptr %a44
  store float %ld69, ptr %a70
  br label %loop_exit71
then63:
  %ld66 = load float, ptr %a55
  store float %ld66, ptr %a62
  br label %ifend65
else64:
  %ld67 = load float, ptr %a38
  store float %ld67, ptr %a62
  br label %ifend65
ifend65:
  %ld68 = load float, ptr %a62
  store i64 %call58, ptr %a31
  store float %ld68, ptr %a38
  br label %loop_header39
loop_exit71:
  %ld72 = load float, ptr %a70
  %call73 = call ptr @axm_fn_tensor_f32_scalar(float %ld72)
  store ptr %call73, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f32_axis_sum(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a270 = alloca float
  %a267 = alloca float
  %a264 = alloca float
  %a241 = alloca float
  %a235 = alloca float
  %a234 = alloca i64
  %a232 = alloca i64
  %a226 = alloca i64
  %a222 = alloca i64
  %a218 = alloca i64
  %a210 = alloca i64
  %a208 = alloca ptr
  %a200 = alloca ptr
  %a184 = alloca i64
  %a178 = alloca ptr
  %a168 = alloca i1
  %a156 = alloca i1
  %a155 = alloca i64
  %a150 = alloca i64
  %a147 = alloca i64
  %a132 = alloca i64
  %a126 = alloca i64
  %a124 = alloca i64
  %a122 = alloca i64
  %a119 = alloca i64
  %a104 = alloca i64
  %a98 = alloca i64
  %a96 = alloca i64
  %a78 = alloca i64
  %a70 = alloca i64
  %a68 = alloca ptr
  %a62 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load i64, ptr %a15
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_108)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a15
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a15
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  %ld51 = load i64, ptr %a2
  %ld52 = load i64, ptr %a15
  %call53 = call ptr @axm_vec_new(i64 0)
  %call54 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call54, i64 %ld51)
  %call55 = call ptr @axm_sb_finish(ptr %call54)
  %cast56 = ptrtoint ptr %call55 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast56)
  %call57 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call57, i64 %ld52)
  %call58 = call ptr @axm_sb_finish(ptr %call57)
  %cast59 = ptrtoint ptr %call58 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast59)
  %call60 = call ptr @axm_fmt(ptr @axm_str_109, ptr %call53)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call60)
  unreachable
when_end50:
  %call61 = call ptr @axm_vec_new(i64 0)
  store ptr %call61, ptr %a62
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld64 = load i64, ptr %a15
  %call65 = call i64 @axm_int_from_i64(i64 0)
  %call66 = call i64 @axm_int_from_i64(i64 1)
  %call67 = call ptr @axm_range(i64 %call63, i64 %ld64, i64 %call66)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_vec_len(ptr %call67)
  store i64 0, ptr %a70
  br label %iter_hdr71
iter_hdr71:
  %ld74 = load i64, ptr %a70
  %cmp75 = icmp slt i64 %ld74, %call69
  br i1 %cmp75, label %iter_body72, label %iter_exit73
iter_body72:
  %ld76 = load ptr, ptr %a68
  %call77 = call i64 @axm_vec_at(ptr %ld76, i64 %ld74)
  store i64 %call77, ptr %a78
  %ld79 = load i64, ptr %a78
  %ld80 = load i64, ptr %a35
  %call81 = call i64 @axm_int_eq(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i64 %call81, 0
  %bin83 = xor i1 %cmp82, true
  br i1 %bin83, label %when_then84, label %when_end85
iter_exit73:
  %ld93 = load i64, ptr %a35
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call95 = call i64 @axm_int_add(i64 %ld93, i64 %call94)
  store i64 %call95, ptr %a96
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call97, ptr %a98
  br label %loop_header99
when_then84:
  %ld86 = load ptr, ptr %a62
  %ld87 = load ptr, ptr %a7
  %ld88 = load i64, ptr %a78
  %call89 = call i64 @axm_int_to_index(i64 %ld88)
  %call90 = call i64 @axm_vec_at(ptr %ld87, i64 %call89)
  call void @axm_vec_push(ptr %ld86, i64 %call90)
  br label %when_end85
when_end85:
  %ld91 = load i64, ptr %a70
  %bin92 = add i64 %ld91, 1
  store i64 %bin92, ptr %a70
  br label %iter_hdr71
loop_header99:
  %ld100 = load i64, ptr %a96
  %ld101 = load i64, ptr %a15
  %call102 = call i64 @axm_int_eq(i64 %ld100, i64 %ld101)
  %cmp103 = icmp ne i64 %call102, 0
  br i1 %cmp103, label %then105, label %else106
then105:
  %ld108 = load i64, ptr %a98
  store i64 %ld108, ptr %a104
  br label %ifend107
else106:
  %ld109 = load i64, ptr %a96
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call111 = call i64 @axm_int_add(i64 %ld109, i64 %call110)
  %ld112 = load i64, ptr %a98
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a96
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %call117 = call i64 @axm_int_mul(i64 %ld112, i64 %call116)
  store i64 %call111, ptr %a96
  store i64 %call117, ptr %a98
  br label %loop_header99
ifend107:
  %ld118 = load i64, ptr %a104
  store i64 %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load i64, ptr %a119
  store i64 %ld121, ptr %a122
  %call123 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call125, ptr %a126
  br label %loop_header127
loop_header127:
  %ld128 = load i64, ptr %a124
  %ld129 = load i64, ptr %a35
  %call130 = call i64 @axm_int_eq(i64 %ld128, i64 %ld129)
  %cmp131 = icmp ne i64 %call130, 0
  br i1 %cmp131, label %then133, label %else134
then133:
  %ld136 = load i64, ptr %a126
  store i64 %ld136, ptr %a132
  br label %ifend135
else134:
  %ld137 = load i64, ptr %a124
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call139 = call i64 @axm_int_add(i64 %ld137, i64 %call138)
  %ld140 = load i64, ptr %a126
  %ld141 = load ptr, ptr %a7
  %ld142 = load i64, ptr %a124
  %call143 = call i64 @axm_int_to_index(i64 %ld142)
  %call144 = call i64 @axm_vec_at(ptr %ld141, i64 %call143)
  %call145 = call i64 @axm_int_mul(i64 %ld140, i64 %call144)
  store i64 %call139, ptr %a124
  store i64 %call145, ptr %a126
  br label %loop_header127
ifend135:
  %ld146 = load i64, ptr %a132
  store i64 %ld146, ptr %a147
  br label %loop_exit148
loop_exit148:
  %ld149 = load i64, ptr %a147
  store i64 %ld149, ptr %a150
  %ld151 = load ptr, ptr %a7
  %ld152 = load i64, ptr %a35
  %call153 = call i64 @axm_int_to_index(i64 %ld152)
  %call154 = call i64 @axm_vec_at(ptr %ld151, i64 %call153)
  store i64 %call154, ptr %a155
  %ld158 = load i1, ptr %a3
  br i1 %ld158, label %logic_next159, label %logic_short160
logic_end157:
  %ld165 = load i1, ptr %a156
  br i1 %ld165, label %when_then166, label %when_end167
logic_next159:
  %ld161 = load i64, ptr %a155
  %call162 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call163 = call i64 @axm_int_eq(i64 %ld161, i64 %call162)
  %cmp164 = icmp ne i64 %call163, 0
  store i1 %cmp164, ptr %a156
  br label %logic_end157
logic_short160:
  store i1 false, ptr %a156
  br label %logic_end157
when_then166:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_110)
  unreachable
when_end167:
  %ld170 = load i64, ptr %a155
  %call171 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call172 = call i32 @axm_int_cmp(i64 %ld170, i64 %call171)
  %cmp173 = icmp eq i32 %call172, 2
  br i1 %cmp173, label %logic_next174, label %logic_short175
logic_end169:
  %ld177 = load i1, ptr %a168
  br i1 %ld177, label %then179, label %else180
logic_next174:
  %call176 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call176, ptr %a168
  br label %logic_end169
logic_short175:
  store i1 false, ptr %a168
  br label %logic_end169
then179:
  %ld182 = load ptr, ptr %a62
  %ld183 = load i1, ptr %a3
  br i1 %ld183, label %then185, label %else186
else180:
  %call199 = call ptr @axm_vec_new(i64 0)
  store ptr %call199, ptr %a200
  %call201 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld202 = load i64, ptr %a150
  %ld203 = load i64, ptr %a122
  %call204 = call i64 @axm_int_mul(i64 %ld202, i64 %ld203)
  %call205 = call i64 @axm_int_from_i64(i64 0)
  %call206 = call i64 @axm_int_from_i64(i64 1)
  %call207 = call ptr @axm_range(i64 %call201, i64 %call204, i64 %call206)
  store ptr %call207, ptr %a208
  %call209 = call i64 @axm_vec_len(ptr %call207)
  store i64 0, ptr %a210
  br label %iter_hdr211
ifend181:
  %ld290 = load ptr, ptr %a178
  ret ptr %ld290
then185:
  %call188 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call188, ptr %a184
  br label %ifend187
else186:
  %call189 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call189, ptr %a184
  br label %ifend187
ifend187:
  %ld190 = load i64, ptr %a184
  %ld191 = load ptr, ptr %a11
  %ld192 = load i64, ptr %a150
  %ld193 = load i64, ptr %a122
  %ld194 = load i64, ptr %a155
  %call195 = call ptr @axm_fn_cuda_f32_axis(i64 %ld190, ptr %ld191, i64 %ld192, i64 %ld193, i64 %ld194)
  %call196 = call ptr @axm_tuple_new(i64 2)
  %cast197 = ptrtoint ptr %ld182 to i64
  call void @axm_tuple_set(ptr %call196, i64 0, i64 %cast197)
  %cast198 = ptrtoint ptr %call195 to i64
  call void @axm_tuple_set(ptr %call196, i64 1, i64 %cast198)
  store ptr %call196, ptr %a178
  br label %ifend181
iter_hdr211:
  %ld214 = load i64, ptr %a210
  %cmp215 = icmp slt i64 %ld214, %call209
  br i1 %cmp215, label %iter_body212, label %iter_exit213
iter_body212:
  %ld216 = load ptr, ptr %a208
  %call217 = call i64 @axm_vec_at(ptr %ld216, i64 %ld214)
  store i64 %call217, ptr %a218
  %ld219 = load i64, ptr %a218
  %ld220 = load i64, ptr %a122
  %call221 = call i64 @axm_int_div(i64 %ld219, i64 %ld220)
  store i64 %call221, ptr %a222
  %ld223 = load i64, ptr %a218
  %ld224 = load i64, ptr %a122
  %call225 = call i64 @axm_int_mod(i64 %ld223, i64 %ld224)
  store i64 %call225, ptr %a226
  %ld227 = load i64, ptr %a222
  %ld228 = load i64, ptr %a155
  %call229 = call i64 @axm_int_mul(i64 %ld227, i64 %ld228)
  %ld230 = load i64, ptr %a122
  %call231 = call i64 @axm_int_mul(i64 %call229, i64 %ld230)
  store i64 %call231, ptr %a232
  %call233 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call233, ptr %a234
  store float 0.0, ptr %a235
  br label %loop_header236
iter_exit213:
  %ld285 = load ptr, ptr %a62
  %ld286 = load ptr, ptr %a200
  %call287 = call ptr @axm_tuple_new(i64 2)
  %cast288 = ptrtoint ptr %ld285 to i64
  call void @axm_tuple_set(ptr %call287, i64 0, i64 %cast288)
  %cast289 = ptrtoint ptr %ld286 to i64
  call void @axm_tuple_set(ptr %call287, i64 1, i64 %cast289)
  store ptr %call287, ptr %a178
  br label %ifend181
loop_header236:
  %ld237 = load i64, ptr %a234
  %ld238 = load i64, ptr %a155
  %call239 = call i64 @axm_int_eq(i64 %ld237, i64 %ld238)
  %cmp240 = icmp ne i64 %call239, 0
  br i1 %cmp240, label %then242, label %else243
then242:
  %ld245 = load float, ptr %a235
  store float %ld245, ptr %a241
  br label %ifend244
else243:
  %ld246 = load i64, ptr %a234
  %call247 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call248 = call i64 @axm_int_add(i64 %ld246, i64 %call247)
  %ld249 = load float, ptr %a235
  %ld250 = load ptr, ptr %a11
  %ld251 = load i64, ptr %a232
  %ld252 = load i64, ptr %a226
  %call253 = call i64 @axm_int_add(i64 %ld251, i64 %ld252)
  %ld254 = load i64, ptr %a234
  %ld255 = load i64, ptr %a122
  %call256 = call i64 @axm_int_mul(i64 %ld254, i64 %ld255)
  %call257 = call i64 @axm_int_add(i64 %call253, i64 %call256)
  %call258 = call i64 @axm_int_to_index(i64 %call257)
  %call259 = call i64 @axm_vec_at(ptr %ld250, i64 %call258)
  %cast260 = trunc i64 %call259 to i32
  %cast261 = bitcast i32 %cast260 to float
  %bin262 = fadd float %ld249, %cast261
  store i64 %call248, ptr %a234
  store float %bin262, ptr %a235
  br label %loop_header236
ifend244:
  %ld263 = load float, ptr %a241
  store float %ld263, ptr %a264
  br label %loop_exit265
loop_exit265:
  %ld266 = load float, ptr %a264
  store float %ld266, ptr %a267
  %ld268 = load ptr, ptr %a200
  %ld269 = load i1, ptr %a3
  br i1 %ld269, label %then271, label %else272
then271:
  %ld274 = load float, ptr %a267
  %ld275 = load i64, ptr %a155
  %call276 = call double @axm_int_to_f64(i64 %ld275)
  %cast277 = fptrunc double %call276 to float
  %bin278 = fdiv float %ld274, %cast277
  store float %bin278, ptr %a270
  br label %ifend273
else272:
  %ld279 = load float, ptr %a267
  store float %ld279, ptr %a270
  br label %ifend273
ifend273:
  %ld280 = load float, ptr %a270
  %cast281 = bitcast float %ld280 to i32
  %cast282 = zext i32 %cast281 to i64
  call void @axm_vec_push(ptr %ld268, i64 %cast282)
  %ld283 = load i64, ptr %a210
  %bin284 = add i64 %ld283, 1
  store i64 %bin284, ptr %a210
  br label %iter_hdr211
}


define internal ptr @axm_fn_tensor_f32_axis_extreme(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a285 = alloca float
  %a282 = alloca float
  %a273 = alloca float
  %a263 = alloca float
  %a256 = alloca float
  %a251 = alloca float
  %a234 = alloca float
  %a228 = alloca float
  %a219 = alloca i64
  %a217 = alloca i64
  %a211 = alloca i64
  %a207 = alloca i64
  %a203 = alloca i64
  %a195 = alloca i64
  %a193 = alloca ptr
  %a185 = alloca ptr
  %a169 = alloca i64
  %a163 = alloca ptr
  %a155 = alloca i64
  %a150 = alloca i64
  %a147 = alloca i64
  %a132 = alloca i64
  %a126 = alloca i64
  %a124 = alloca i64
  %a122 = alloca i64
  %a119 = alloca i64
  %a104 = alloca i64
  %a98 = alloca i64
  %a96 = alloca i64
  %a78 = alloca i64
  %a70 = alloca i64
  %a68 = alloca ptr
  %a62 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load i64, ptr %a15
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_108)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a15
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a15
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  %ld51 = load i64, ptr %a2
  %ld52 = load i64, ptr %a15
  %call53 = call ptr @axm_vec_new(i64 0)
  %call54 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call54, i64 %ld51)
  %call55 = call ptr @axm_sb_finish(ptr %call54)
  %cast56 = ptrtoint ptr %call55 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast56)
  %call57 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call57, i64 %ld52)
  %call58 = call ptr @axm_sb_finish(ptr %call57)
  %cast59 = ptrtoint ptr %call58 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast59)
  %call60 = call ptr @axm_fmt(ptr @axm_str_109, ptr %call53)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call60)
  unreachable
when_end50:
  %call61 = call ptr @axm_vec_new(i64 0)
  store ptr %call61, ptr %a62
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld64 = load i64, ptr %a15
  %call65 = call i64 @axm_int_from_i64(i64 0)
  %call66 = call i64 @axm_int_from_i64(i64 1)
  %call67 = call ptr @axm_range(i64 %call63, i64 %ld64, i64 %call66)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_vec_len(ptr %call67)
  store i64 0, ptr %a70
  br label %iter_hdr71
iter_hdr71:
  %ld74 = load i64, ptr %a70
  %cmp75 = icmp slt i64 %ld74, %call69
  br i1 %cmp75, label %iter_body72, label %iter_exit73
iter_body72:
  %ld76 = load ptr, ptr %a68
  %call77 = call i64 @axm_vec_at(ptr %ld76, i64 %ld74)
  store i64 %call77, ptr %a78
  %ld79 = load i64, ptr %a78
  %ld80 = load i64, ptr %a35
  %call81 = call i64 @axm_int_eq(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i64 %call81, 0
  %bin83 = xor i1 %cmp82, true
  br i1 %bin83, label %when_then84, label %when_end85
iter_exit73:
  %ld93 = load i64, ptr %a35
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call95 = call i64 @axm_int_add(i64 %ld93, i64 %call94)
  store i64 %call95, ptr %a96
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call97, ptr %a98
  br label %loop_header99
when_then84:
  %ld86 = load ptr, ptr %a62
  %ld87 = load ptr, ptr %a7
  %ld88 = load i64, ptr %a78
  %call89 = call i64 @axm_int_to_index(i64 %ld88)
  %call90 = call i64 @axm_vec_at(ptr %ld87, i64 %call89)
  call void @axm_vec_push(ptr %ld86, i64 %call90)
  br label %when_end85
when_end85:
  %ld91 = load i64, ptr %a70
  %bin92 = add i64 %ld91, 1
  store i64 %bin92, ptr %a70
  br label %iter_hdr71
loop_header99:
  %ld100 = load i64, ptr %a96
  %ld101 = load i64, ptr %a15
  %call102 = call i64 @axm_int_eq(i64 %ld100, i64 %ld101)
  %cmp103 = icmp ne i64 %call102, 0
  br i1 %cmp103, label %then105, label %else106
then105:
  %ld108 = load i64, ptr %a98
  store i64 %ld108, ptr %a104
  br label %ifend107
else106:
  %ld109 = load i64, ptr %a96
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call111 = call i64 @axm_int_add(i64 %ld109, i64 %call110)
  %ld112 = load i64, ptr %a98
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a96
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %call117 = call i64 @axm_int_mul(i64 %ld112, i64 %call116)
  store i64 %call111, ptr %a96
  store i64 %call117, ptr %a98
  br label %loop_header99
ifend107:
  %ld118 = load i64, ptr %a104
  store i64 %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load i64, ptr %a119
  store i64 %ld121, ptr %a122
  %call123 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call125, ptr %a126
  br label %loop_header127
loop_header127:
  %ld128 = load i64, ptr %a124
  %ld129 = load i64, ptr %a35
  %call130 = call i64 @axm_int_eq(i64 %ld128, i64 %ld129)
  %cmp131 = icmp ne i64 %call130, 0
  br i1 %cmp131, label %then133, label %else134
then133:
  %ld136 = load i64, ptr %a126
  store i64 %ld136, ptr %a132
  br label %ifend135
else134:
  %ld137 = load i64, ptr %a124
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call139 = call i64 @axm_int_add(i64 %ld137, i64 %call138)
  %ld140 = load i64, ptr %a126
  %ld141 = load ptr, ptr %a7
  %ld142 = load i64, ptr %a124
  %call143 = call i64 @axm_int_to_index(i64 %ld142)
  %call144 = call i64 @axm_vec_at(ptr %ld141, i64 %call143)
  %call145 = call i64 @axm_int_mul(i64 %ld140, i64 %call144)
  store i64 %call139, ptr %a124
  store i64 %call145, ptr %a126
  br label %loop_header127
ifend135:
  %ld146 = load i64, ptr %a132
  store i64 %ld146, ptr %a147
  br label %loop_exit148
loop_exit148:
  %ld149 = load i64, ptr %a147
  store i64 %ld149, ptr %a150
  %ld151 = load ptr, ptr %a7
  %ld152 = load i64, ptr %a35
  %call153 = call i64 @axm_int_to_index(i64 %ld152)
  %call154 = call i64 @axm_vec_at(ptr %ld151, i64 %call153)
  store i64 %call154, ptr %a155
  %ld156 = load i64, ptr %a155
  %call157 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call158 = call i64 @axm_int_eq(i64 %ld156, i64 %call157)
  %cmp159 = icmp ne i64 %call158, 0
  br i1 %cmp159, label %when_then160, label %when_end161
when_then160:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_111)
  unreachable
when_end161:
  %call162 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call162, label %then164, label %else165
then164:
  %ld167 = load ptr, ptr %a62
  %ld168 = load i1, ptr %a3
  br i1 %ld168, label %then170, label %else171
else165:
  %call184 = call ptr @axm_vec_new(i64 0)
  store ptr %call184, ptr %a185
  %call186 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld187 = load i64, ptr %a150
  %ld188 = load i64, ptr %a122
  %call189 = call i64 @axm_int_mul(i64 %ld187, i64 %ld188)
  %call190 = call i64 @axm_int_from_i64(i64 0)
  %call191 = call i64 @axm_int_from_i64(i64 1)
  %call192 = call ptr @axm_range(i64 %call186, i64 %call189, i64 %call191)
  store ptr %call192, ptr %a193
  %call194 = call i64 @axm_vec_len(ptr %call192)
  store i64 0, ptr %a195
  br label %iter_hdr196
ifend166:
  %ld297 = load ptr, ptr %a163
  ret ptr %ld297
then170:
  %call173 = call i64 @axm_int_from_str(ptr @axm_str_3)
  store i64 %call173, ptr %a169
  br label %ifend172
else171:
  %call174 = call i64 @axm_int_from_str(ptr @axm_str_9)
  store i64 %call174, ptr %a169
  br label %ifend172
ifend172:
  %ld175 = load i64, ptr %a169
  %ld176 = load ptr, ptr %a11
  %ld177 = load i64, ptr %a150
  %ld178 = load i64, ptr %a122
  %ld179 = load i64, ptr %a155
  %call180 = call ptr @axm_fn_cuda_f32_axis(i64 %ld175, ptr %ld176, i64 %ld177, i64 %ld178, i64 %ld179)
  %call181 = call ptr @axm_tuple_new(i64 2)
  %cast182 = ptrtoint ptr %ld167 to i64
  call void @axm_tuple_set(ptr %call181, i64 0, i64 %cast182)
  %cast183 = ptrtoint ptr %call180 to i64
  call void @axm_tuple_set(ptr %call181, i64 1, i64 %cast183)
  store ptr %call181, ptr %a163
  br label %ifend166
iter_hdr196:
  %ld199 = load i64, ptr %a195
  %cmp200 = icmp slt i64 %ld199, %call194
  br i1 %cmp200, label %iter_body197, label %iter_exit198
iter_body197:
  %ld201 = load ptr, ptr %a193
  %call202 = call i64 @axm_vec_at(ptr %ld201, i64 %ld199)
  store i64 %call202, ptr %a203
  %ld204 = load i64, ptr %a203
  %ld205 = load i64, ptr %a122
  %call206 = call i64 @axm_int_div(i64 %ld204, i64 %ld205)
  store i64 %call206, ptr %a207
  %ld208 = load i64, ptr %a203
  %ld209 = load i64, ptr %a122
  %call210 = call i64 @axm_int_mod(i64 %ld208, i64 %ld209)
  store i64 %call210, ptr %a211
  %ld212 = load i64, ptr %a207
  %ld213 = load i64, ptr %a155
  %call214 = call i64 @axm_int_mul(i64 %ld212, i64 %ld213)
  %ld215 = load i64, ptr %a122
  %call216 = call i64 @axm_int_mul(i64 %call214, i64 %ld215)
  store i64 %call216, ptr %a217
  %call218 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call218, ptr %a219
  %ld220 = load ptr, ptr %a11
  %ld221 = load i64, ptr %a217
  %ld222 = load i64, ptr %a211
  %call223 = call i64 @axm_int_add(i64 %ld221, i64 %ld222)
  %call224 = call i64 @axm_int_to_index(i64 %call223)
  %call225 = call i64 @axm_vec_at(ptr %ld220, i64 %call224)
  %cast226 = trunc i64 %call225 to i32
  %cast227 = bitcast i32 %cast226 to float
  store float %cast227, ptr %a228
  br label %loop_header229
iter_exit198:
  %ld292 = load ptr, ptr %a62
  %ld293 = load ptr, ptr %a185
  %call294 = call ptr @axm_tuple_new(i64 2)
  %cast295 = ptrtoint ptr %ld292 to i64
  call void @axm_tuple_set(ptr %call294, i64 0, i64 %cast295)
  %cast296 = ptrtoint ptr %ld293 to i64
  call void @axm_tuple_set(ptr %call294, i64 1, i64 %cast296)
  store ptr %call294, ptr %a163
  br label %ifend166
loop_header229:
  %ld230 = load i64, ptr %a219
  %ld231 = load i64, ptr %a155
  %call232 = call i64 @axm_int_eq(i64 %ld230, i64 %ld231)
  %cmp233 = icmp ne i64 %call232, 0
  br i1 %cmp233, label %then235, label %else236
then235:
  %ld238 = load float, ptr %a228
  store float %ld238, ptr %a234
  br label %ifend237
else236:
  %ld239 = load ptr, ptr %a11
  %ld240 = load i64, ptr %a217
  %ld241 = load i64, ptr %a211
  %call242 = call i64 @axm_int_add(i64 %ld240, i64 %ld241)
  %ld243 = load i64, ptr %a219
  %ld244 = load i64, ptr %a122
  %call245 = call i64 @axm_int_mul(i64 %ld243, i64 %ld244)
  %call246 = call i64 @axm_int_add(i64 %call242, i64 %call245)
  %call247 = call i64 @axm_int_to_index(i64 %call246)
  %call248 = call i64 @axm_vec_at(ptr %ld239, i64 %call247)
  %cast249 = trunc i64 %call248 to i32
  %cast250 = bitcast i32 %cast249 to float
  store float %cast250, ptr %a251
  %ld252 = load i64, ptr %a219
  %call253 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call254 = call i64 @axm_int_add(i64 %ld252, i64 %call253)
  %ld255 = load i1, ptr %a3
  br i1 %ld255, label %then257, label %else258
ifend237:
  %ld281 = load float, ptr %a234
  store float %ld281, ptr %a282
  br label %loop_exit283
then257:
  %ld260 = load float, ptr %a251
  %ld261 = load float, ptr %a228
  %cmp262 = fcmp ogt float %ld260, %ld261
  br i1 %cmp262, label %then264, label %else265
else258:
  %ld270 = load float, ptr %a251
  %ld271 = load float, ptr %a228
  %cmp272 = fcmp olt float %ld270, %ld271
  br i1 %cmp272, label %then274, label %else275
ifend259:
  %ld280 = load float, ptr %a256
  store i64 %call254, ptr %a219
  store float %ld280, ptr %a228
  br label %loop_header229
then264:
  %ld267 = load float, ptr %a251
  store float %ld267, ptr %a263
  br label %ifend266
else265:
  %ld268 = load float, ptr %a228
  store float %ld268, ptr %a263
  br label %ifend266
ifend266:
  %ld269 = load float, ptr %a263
  store float %ld269, ptr %a256
  br label %ifend259
then274:
  %ld277 = load float, ptr %a251
  store float %ld277, ptr %a273
  br label %ifend276
else275:
  %ld278 = load float, ptr %a228
  store float %ld278, ptr %a273
  br label %ifend276
ifend276:
  %ld279 = load float, ptr %a273
  store float %ld279, ptr %a256
  br label %ifend259
loop_exit283:
  %ld284 = load float, ptr %a282
  store float %ld284, ptr %a285
  %ld286 = load ptr, ptr %a185
  %ld287 = load float, ptr %a285
  %cast288 = bitcast float %ld287 to i32
  %cast289 = zext i32 %cast288 to i64
  call void @axm_vec_push(ptr %ld286, i64 %cast289)
  %ld290 = load i64, ptr %a195
  %bin291 = add i64 %ld290, 1
  store i64 %bin291, ptr %a195
  br label %iter_hdr196
}


define internal ptr @axm_fn_tensor_f32_softmax(ptr %p0) {
entry:
  %a201 = alloca i64
  %a193 = alloca i64
  %a191 = alloca ptr
  %a185 = alloca float
  %a182 = alloca float
  %a166 = alloca float
  %a148 = alloca float
  %a142 = alloca float
  %a141 = alloca i64
  %a139 = alloca float
  %a136 = alloca float
  %a128 = alloca float
  %a121 = alloca float
  %a108 = alloca float
  %a102 = alloca float
  %a95 = alloca i64
  %a93 = alloca i64
  %a89 = alloca i64
  %a81 = alloca i64
  %a79 = alloca ptr
  %a73 = alloca ptr
  %a55 = alloca ptr
  %a47 = alloca i64
  %a38 = alloca i64
  %a19 = alloca i64
  %a13 = alloca i64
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
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load ptr, ptr %a1
  %call15 = call i64 @axm_tuple_get(ptr %ld14, i64 1)
  %cast16 = inttoptr i64 %call15 to ptr
  %call17 = call i64 @axm_vec_len(ptr %cast16)
  %call18 = call i64 @axm_int_from_i64(i64 %call17)
  store i64 %call18, ptr %a19
  %ld20 = load i64, ptr %a13
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i64 @axm_int_eq(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i64 %call22, 0
  br i1 %cmp23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_112)
  unreachable
when_end25:
  %ld26 = load i64, ptr %a19
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_eq(i64 %ld26, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  br i1 %cmp29, label %when_then30, label %when_end31
when_then30:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_113)
  unreachable
when_end31:
  %ld32 = load ptr, ptr %a5
  %ld33 = load i64, ptr %a13
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call35 = call i64 @axm_int_sub(i64 %ld33, i64 %call34)
  %call36 = call i64 @axm_int_to_index(i64 %call35)
  %call37 = call i64 @axm_vec_at(ptr %ld32, i64 %call36)
  store i64 %call37, ptr %a38
  %ld39 = load i64, ptr %a19
  %ld40 = load ptr, ptr %a5
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call43 = call i64 @axm_int_sub(i64 %ld41, i64 %call42)
  %call44 = call i64 @axm_int_to_index(i64 %call43)
  %call45 = call i64 @axm_vec_at(ptr %ld40, i64 %call44)
  %call46 = call i64 @axm_int_div(i64 %ld39, i64 %call45)
  store i64 %call46, ptr %a47
  %ld48 = load i64, ptr %a38
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call50 = call i64 @axm_int_eq(i64 %ld48, i64 %call49)
  %cmp51 = icmp ne i64 %call50, 0
  br i1 %cmp51, label %when_then52, label %when_end53
when_then52:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_114)
  unreachable
when_end53:
  %call54 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call54, label %then56, label %else57
then56:
  %ld59 = load ptr, ptr %a5
  %call60 = call ptr @axm_fn_tensor_shape_copy(ptr %ld59)
  %ld61 = load ptr, ptr %a9
  %ld62 = load i64, ptr %a47
  %ld63 = load i64, ptr %a38
  %call64 = call ptr @axm_fn_cuda_f32_softmax(ptr %ld61, i64 %ld62, i64 %ld63)
  %call65 = call ptr @axm_tuple_new(i64 2)
  %cast66 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call65, i64 0, i64 %cast66)
  %cast67 = ptrtoint ptr %call64 to i64
  call void @axm_tuple_set(ptr %call65, i64 1, i64 %cast67)
  store ptr %call65, ptr %a55
  br label %ifend58
else57:
  %ld68 = load i64, ptr %a19
  %cast69 = bitcast float 0.0 to i32
  %cast70 = zext i32 %cast69 to i64
  %call71 = call i64 @axm_int_to_i64(i64 %ld68)
  %call72 = call ptr @axm_vec_fill(i64 %call71, i64 %cast70)
  store ptr %call72, ptr %a73
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld75 = load i64, ptr %a47
  %call76 = call i64 @axm_int_from_i64(i64 0)
  %call77 = call i64 @axm_int_from_i64(i64 1)
  %call78 = call ptr @axm_range(i64 %call74, i64 %ld75, i64 %call77)
  store ptr %call78, ptr %a79
  %call80 = call i64 @axm_vec_len(ptr %call78)
  store i64 0, ptr %a81
  br label %iter_hdr82
ifend58:
  %ld229 = load ptr, ptr %a55
  ret ptr %ld229
iter_hdr82:
  %ld85 = load i64, ptr %a81
  %cmp86 = icmp slt i64 %ld85, %call80
  br i1 %cmp86, label %iter_body83, label %iter_exit84
iter_body83:
  %ld87 = load ptr, ptr %a79
  %call88 = call i64 @axm_vec_at(ptr %ld87, i64 %ld85)
  store i64 %call88, ptr %a89
  %ld90 = load i64, ptr %a89
  %ld91 = load i64, ptr %a38
  %call92 = call i64 @axm_int_mul(i64 %ld90, i64 %ld91)
  store i64 %call92, ptr %a93
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call94, ptr %a95
  %ld96 = load ptr, ptr %a9
  %ld97 = load i64, ptr %a93
  %call98 = call i64 @axm_int_to_index(i64 %ld97)
  %call99 = call i64 @axm_vec_at(ptr %ld96, i64 %call98)
  %cast100 = trunc i64 %call99 to i32
  %cast101 = bitcast i32 %cast100 to float
  store float %cast101, ptr %a102
  br label %loop_header103
iter_exit84:
  %ld223 = load ptr, ptr %a5
  %call224 = call ptr @axm_fn_tensor_shape_copy(ptr %ld223)
  %ld225 = load ptr, ptr %a73
  %call226 = call ptr @axm_tuple_new(i64 2)
  %cast227 = ptrtoint ptr %call224 to i64
  call void @axm_tuple_set(ptr %call226, i64 0, i64 %cast227)
  %cast228 = ptrtoint ptr %ld225 to i64
  call void @axm_tuple_set(ptr %call226, i64 1, i64 %cast228)
  store ptr %call226, ptr %a55
  br label %ifend58
loop_header103:
  %ld104 = load i64, ptr %a95
  %ld105 = load i64, ptr %a38
  %call106 = call i64 @axm_int_eq(i64 %ld104, i64 %ld105)
  %cmp107 = icmp ne i64 %call106, 0
  br i1 %cmp107, label %then109, label %else110
then109:
  %ld112 = load float, ptr %a102
  store float %ld112, ptr %a108
  br label %ifend111
else110:
  %ld113 = load ptr, ptr %a9
  %ld114 = load i64, ptr %a93
  %ld115 = load i64, ptr %a95
  %call116 = call i64 @axm_int_add(i64 %ld114, i64 %ld115)
  %call117 = call i64 @axm_int_to_index(i64 %call116)
  %call118 = call i64 @axm_vec_at(ptr %ld113, i64 %call117)
  %cast119 = trunc i64 %call118 to i32
  %cast120 = bitcast i32 %cast119 to float
  store float %cast120, ptr %a121
  %ld122 = load i64, ptr %a95
  %call123 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call124 = call i64 @axm_int_add(i64 %ld122, i64 %call123)
  %ld125 = load float, ptr %a121
  %ld126 = load float, ptr %a102
  %cmp127 = fcmp ogt float %ld125, %ld126
  br i1 %cmp127, label %then129, label %else130
ifend111:
  %ld135 = load float, ptr %a108
  store float %ld135, ptr %a136
  br label %loop_exit137
then129:
  %ld132 = load float, ptr %a121
  store float %ld132, ptr %a128
  br label %ifend131
else130:
  %ld133 = load float, ptr %a102
  store float %ld133, ptr %a128
  br label %ifend131
ifend131:
  %ld134 = load float, ptr %a128
  store i64 %call124, ptr %a95
  store float %ld134, ptr %a102
  br label %loop_header103
loop_exit137:
  %ld138 = load float, ptr %a136
  store float %ld138, ptr %a139
  %call140 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call140, ptr %a141
  store float 0.0, ptr %a142
  br label %loop_header143
loop_header143:
  %ld144 = load i64, ptr %a141
  %ld145 = load i64, ptr %a38
  %call146 = call i64 @axm_int_eq(i64 %ld144, i64 %ld145)
  %cmp147 = icmp ne i64 %call146, 0
  br i1 %cmp147, label %then149, label %else150
then149:
  %ld152 = load float, ptr %a142
  store float %ld152, ptr %a148
  br label %ifend151
else150:
  %ld153 = load ptr, ptr %a9
  %ld154 = load i64, ptr %a93
  %ld155 = load i64, ptr %a141
  %call156 = call i64 @axm_int_add(i64 %ld154, i64 %ld155)
  %call157 = call i64 @axm_int_to_index(i64 %call156)
  %call158 = call i64 @axm_vec_at(ptr %ld153, i64 %call157)
  %cast159 = trunc i64 %call158 to i32
  %cast160 = bitcast i32 %cast159 to float
  %ld161 = load float, ptr %a139
  %bin162 = fsub float %cast160, %ld161
  %cast163 = fpext float %bin162 to double
  %call164 = call double @axm_exp_f64(double %cast163)
  %cast165 = fptrunc double %call164 to float
  store float %cast165, ptr %a166
  %ld167 = load ptr, ptr %a73
  %ld168 = load i64, ptr %a93
  %ld169 = load i64, ptr %a141
  %call170 = call i64 @axm_int_add(i64 %ld168, i64 %ld169)
  %call171 = call i64 @axm_int_to_index(i64 %call170)
  %ld172 = load float, ptr %a166
  %cast173 = bitcast float %ld172 to i32
  %cast174 = zext i32 %cast173 to i64
  call void @axm_vec_set(ptr %ld167, i64 %call171, i64 %cast174)
  %ld175 = load i64, ptr %a141
  %call176 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call177 = call i64 @axm_int_add(i64 %ld175, i64 %call176)
  %ld178 = load float, ptr %a142
  %ld179 = load float, ptr %a166
  %bin180 = fadd float %ld178, %ld179
  store i64 %call177, ptr %a141
  store float %bin180, ptr %a142
  br label %loop_header143
ifend151:
  %ld181 = load float, ptr %a148
  store float %ld181, ptr %a182
  br label %loop_exit183
loop_exit183:
  %ld184 = load float, ptr %a182
  store float %ld184, ptr %a185
  %call186 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld187 = load i64, ptr %a38
  %call188 = call i64 @axm_int_from_i64(i64 0)
  %call189 = call i64 @axm_int_from_i64(i64 1)
  %call190 = call ptr @axm_range(i64 %call186, i64 %ld187, i64 %call189)
  store ptr %call190, ptr %a191
  %call192 = call i64 @axm_vec_len(ptr %call190)
  store i64 0, ptr %a193
  br label %iter_hdr194
iter_hdr194:
  %ld197 = load i64, ptr %a193
  %cmp198 = icmp slt i64 %ld197, %call192
  br i1 %cmp198, label %iter_body195, label %iter_exit196
iter_body195:
  %ld199 = load ptr, ptr %a191
  %call200 = call i64 @axm_vec_at(ptr %ld199, i64 %ld197)
  store i64 %call200, ptr %a201
  %ld202 = load ptr, ptr %a73
  %ld203 = load i64, ptr %a93
  %ld204 = load i64, ptr %a201
  %call205 = call i64 @axm_int_add(i64 %ld203, i64 %ld204)
  %call206 = call i64 @axm_int_to_index(i64 %call205)
  %ld207 = load ptr, ptr %a73
  %ld208 = load i64, ptr %a93
  %ld209 = load i64, ptr %a201
  %call210 = call i64 @axm_int_add(i64 %ld208, i64 %ld209)
  %call211 = call i64 @axm_int_to_index(i64 %call210)
  %call212 = call i64 @axm_vec_at(ptr %ld207, i64 %call211)
  %cast213 = trunc i64 %call212 to i32
  %cast214 = bitcast i32 %cast213 to float
  %ld215 = load float, ptr %a185
  %bin216 = fdiv float %cast214, %ld215
  %cast217 = bitcast float %bin216 to i32
  %cast218 = zext i32 %cast217 to i64
  call void @axm_vec_set(ptr %ld202, i64 %call206, i64 %cast218)
  %ld219 = load i64, ptr %a193
  %bin220 = add i64 %ld219, 1
  store i64 %bin220, ptr %a193
  br label %iter_hdr194
iter_exit196:
  %ld221 = load i64, ptr %a81
  %bin222 = add i64 %ld221, 1
  store i64 %bin222, ptr %a81
  br label %iter_hdr82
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
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i64 @axm_int_eq(i64 %ld6, i64 %call7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %cond_then10, label %cond_next11
cond_end5:
  %ld80 = load double, ptr %a4
  ret double %ld80
cond_then10:
  %ld12 = load double, ptr %a2
  %ld13 = load double, ptr %a3
  %bin14 = fadd double %ld12, %ld13
  store double %bin14, ptr %a4
  br label %cond_end5
cond_next11:
  %ld15 = load i64, ptr %a1
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %call16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %cond_then19, label %cond_next20
cond_then19:
  %ld21 = load double, ptr %a2
  %ld22 = load double, ptr %a3
  %bin23 = fsub double %ld21, %ld22
  store double %bin23, ptr %a4
  br label %cond_end5
cond_next20:
  %ld24 = load i64, ptr %a1
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call26 = call i64 @axm_int_eq(i64 %ld24, i64 %call25)
  %cmp27 = icmp ne i64 %call26, 0
  br i1 %cmp27, label %cond_then28, label %cond_next29
cond_then28:
  %ld30 = load double, ptr %a2
  %ld31 = load double, ptr %a3
  %bin32 = fmul double %ld30, %ld31
  store double %bin32, ptr %a4
  br label %cond_end5
cond_next29:
  %ld33 = load i64, ptr %a1
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call35 = call i64 @axm_int_eq(i64 %ld33, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %cond_then37, label %cond_next38
cond_then37:
  %ld39 = load double, ptr %a2
  %ld40 = load double, ptr %a3
  %bin41 = fdiv double %ld39, %ld40
  store double %bin41, ptr %a4
  br label %cond_end5
cond_next38:
  %ld42 = load i64, ptr %a1
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call44 = call i64 @axm_int_eq(i64 %ld42, i64 %call43)
  %cmp45 = icmp ne i64 %call44, 0
  br i1 %cmp45, label %cond_then46, label %cond_next47
cond_then46:
  %ld48 = load double, ptr %a2
  %ld49 = load double, ptr %a3
  %cast50 = bitcast double %ld48 to i64
  %cast51 = bitcast double %ld49 to i64
  %call52 = call i32 @axm_cmp_f64_bits(i64 %cast50, i64 %cast51)
  %cmp53 = icmp eq i32 %call52, 2
  %sel54 = select i1 %cmp53, double %ld48, double %ld49
  store double %sel54, ptr %a4
  br label %cond_end5
cond_next47:
  %ld55 = load i64, ptr %a1
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call57 = call i64 @axm_int_eq(i64 %ld55, i64 %call56)
  %cmp58 = icmp ne i64 %call57, 0
  br i1 %cmp58, label %cond_then59, label %cond_next60
cond_then59:
  %ld61 = load double, ptr %a2
  %ld62 = load double, ptr %a3
  %cast63 = bitcast double %ld61 to i64
  %cast64 = bitcast double %ld62 to i64
  %call65 = call i32 @axm_cmp_f64_bits(i64 %cast63, i64 %cast64)
  %cmp66 = icmp eq i32 %call65, 0
  %sel67 = select i1 %cmp66, double %ld61, double %ld62
  store double %sel67, ptr %a4
  br label %cond_end5
cond_next60:
  %ld68 = load i64, ptr %a1
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call70 = call i64 @axm_int_eq(i64 %ld68, i64 %call69)
  %cmp71 = icmp ne i64 %call70, 0
  br i1 %cmp71, label %cond_then72, label %cond_next73
cond_then72:
  %ld74 = load double, ptr %a2
  %ld75 = load double, ptr %a3
  %call76 = call double @axm_fn_tensor_pow_real(double %ld74, double %ld75)
  store double %call76, ptr %a4
  br label %cond_end5
cond_next73:
  %ld77 = load double, ptr %a2
  %ld78 = load double, ptr %a3
  %bin79 = fadd double %ld77, %ld78
  store double %bin79, ptr %a4
  br label %cond_end5
}


define internal double @axm_fn_tensor_f64_un_apply(i64 %p0, double %p1) {
entry:
  %a126 = alloca double
  %a123 = alloca double
  %a117 = alloca double
  %a88 = alloca double
  %a3 = alloca double
  %a2 = alloca double
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store double %p1, ptr %a2
  %ld5 = load i64, ptr %a1
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call7 = call i64 @axm_int_eq(i64 %ld5, i64 %call6)
  %cmp8 = icmp ne i64 %call7, 0
  br i1 %cmp8, label %cond_then9, label %cond_next10
cond_end4:
  %ld135 = load double, ptr %a3
  ret double %ld135
cond_then9:
  %ld11 = load double, ptr %a2
  %bin12 = fsub double 0.0, %ld11
  store double %bin12, ptr %a3
  br label %cond_end4
cond_next10:
  %ld13 = load i64, ptr %a1
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call15 = call i64 @axm_int_eq(i64 %ld13, i64 %call14)
  %cmp16 = icmp ne i64 %call15, 0
  br i1 %cmp16, label %cond_then17, label %cond_next18
cond_then17:
  %ld19 = load double, ptr %a2
  %cmp20 = fcmp olt double %ld19, 0.0
  %bin21 = fsub double 0.0, %ld19
  %sel22 = select i1 %cmp20, double %bin21, double %ld19
  store double %sel22, ptr %a3
  br label %cond_end4
cond_next18:
  %ld23 = load i64, ptr %a1
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call25 = call i64 @axm_int_eq(i64 %ld23, i64 %call24)
  %cmp26 = icmp ne i64 %call25, 0
  br i1 %cmp26, label %cond_then27, label %cond_next28
cond_then27:
  %ld29 = load double, ptr %a2
  %call30 = call double @llvm.sqrt.f64(double %ld29)
  store double %call30, ptr %a3
  br label %cond_end4
cond_next28:
  %ld31 = load i64, ptr %a1
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call33 = call i64 @axm_int_eq(i64 %ld31, i64 %call32)
  %cmp34 = icmp ne i64 %call33, 0
  br i1 %cmp34, label %cond_then35, label %cond_next36
cond_then35:
  %ld37 = load double, ptr %a2
  %call38 = call double @axm_exp_f64(double %ld37)
  store double %call38, ptr %a3
  br label %cond_end4
cond_next36:
  %ld39 = load i64, ptr %a1
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call41 = call i64 @axm_int_eq(i64 %ld39, i64 %call40)
  %cmp42 = icmp ne i64 %call41, 0
  br i1 %cmp42, label %cond_then43, label %cond_next44
cond_then43:
  %ld45 = load double, ptr %a2
  %call46 = call double @axm_log_f64(double %ld45)
  store double %call46, ptr %a3
  br label %cond_end4
cond_next44:
  %ld47 = load i64, ptr %a1
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call49 = call i64 @axm_int_eq(i64 %ld47, i64 %call48)
  %cmp50 = icmp ne i64 %call49, 0
  br i1 %cmp50, label %cond_then51, label %cond_next52
cond_then51:
  %ld53 = load double, ptr %a2
  %call54 = call double @axm_sin_f64(double %ld53)
  store double %call54, ptr %a3
  br label %cond_end4
cond_next52:
  %ld55 = load i64, ptr %a1
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call57 = call i64 @axm_int_eq(i64 %ld55, i64 %call56)
  %cmp58 = icmp ne i64 %call57, 0
  br i1 %cmp58, label %cond_then59, label %cond_next60
cond_then59:
  %ld61 = load double, ptr %a2
  %call62 = call double @axm_cos_f64(double %ld61)
  store double %call62, ptr %a3
  br label %cond_end4
cond_next60:
  %ld63 = load i64, ptr %a1
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_62)
  %call65 = call i64 @axm_int_eq(i64 %ld63, i64 %call64)
  %cmp66 = icmp ne i64 %call65, 0
  br i1 %cmp66, label %cond_then67, label %cond_next68
cond_then67:
  %ld69 = load double, ptr %a2
  %ld70 = load double, ptr %a2
  %bin71 = fmul double %ld69, %ld70
  store double %bin71, ptr %a3
  br label %cond_end4
cond_next68:
  %ld72 = load i64, ptr %a1
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call74 = call i64 @axm_int_eq(i64 %ld72, i64 %call73)
  %cmp75 = icmp ne i64 %call74, 0
  br i1 %cmp75, label %cond_then76, label %cond_next77
cond_then76:
  %ld78 = load double, ptr %a2
  %bin79 = fdiv double 1.0, %ld78
  store double %bin79, ptr %a3
  br label %cond_end4
cond_next77:
  %ld80 = load i64, ptr %a1
  %call81 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call82 = call i64 @axm_int_eq(i64 %ld80, i64 %call81)
  %cmp83 = icmp ne i64 %call82, 0
  br i1 %cmp83, label %cond_then84, label %cond_next85
cond_then84:
  %ld86 = load double, ptr %a2
  %cmp87 = fcmp ogt double %ld86, 0.0
  br i1 %cmp87, label %then89, label %else90
cond_next85:
  %ld94 = load i64, ptr %a1
  %call95 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call96 = call i64 @axm_int_eq(i64 %ld94, i64 %call95)
  %cmp97 = icmp ne i64 %call96, 0
  br i1 %cmp97, label %cond_then98, label %cond_next99
then89:
  %ld92 = load double, ptr %a2
  store double %ld92, ptr %a88
  br label %ifend91
else90:
  store double 0.0, ptr %a88
  br label %ifend91
ifend91:
  %ld93 = load double, ptr %a88
  store double %ld93, ptr %a3
  br label %cond_end4
cond_then98:
  %ld100 = load double, ptr %a2
  %bin101 = fsub double 0.0, %ld100
  %call102 = call double @axm_exp_f64(double %bin101)
  %bin103 = fadd double 1.0, %call102
  %bin104 = fdiv double 1.0, %bin103
  store double %bin104, ptr %a3
  br label %cond_end4
cond_next99:
  %ld105 = load i64, ptr %a1
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call107 = call i64 @axm_int_eq(i64 %ld105, i64 %call106)
  %cmp108 = icmp ne i64 %call107, 0
  br i1 %cmp108, label %cond_then109, label %cond_next110
cond_then109:
  %ld111 = load double, ptr %a2
  %cmp112 = fcmp olt double %ld111, 0.0
  %bin113 = fsub double 0.0, %ld111
  %sel114 = select i1 %cmp112, double %bin113, double %ld111
  %bin115 = fmul double -2.0, %sel114
  %call116 = call double @axm_exp_f64(double %bin115)
  store double %call116, ptr %a117
  %ld118 = load double, ptr %a117
  %bin119 = fsub double 1.0, %ld118
  %ld120 = load double, ptr %a117
  %bin121 = fadd double 1.0, %ld120
  %bin122 = fdiv double %bin119, %bin121
  store double %bin122, ptr %a123
  %ld124 = load double, ptr %a2
  %cmp125 = fcmp olt double %ld124, 0.0
  br i1 %cmp125, label %then127, label %else128
cond_next110:
  %ld134 = load double, ptr %a2
  store double %ld134, ptr %a3
  br label %cond_end4
then127:
  %ld130 = load double, ptr %a123
  %bin131 = fsub double 0.0, %ld130
  store double %bin131, ptr %a126
  br label %ifend129
else128:
  %ld132 = load double, ptr %a123
  store double %ld132, ptr %a126
  br label %ifend129
ifend129:
  %ld133 = load double, ptr %a126
  store double %ld133, ptr %a3
  br label %cond_end4
}


define internal ptr @axm_fn_tensor_f64_binary(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a114 = alloca ptr
  %a95 = alloca i64
  %a89 = alloca i64
  %a75 = alloca ptr
  %a69 = alloca i64
  %a67 = alloca ptr
  %a51 = alloca ptr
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
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call42 = call i32 @axm_int_cmp(i64 %ld40, i64 %call41)
  %cmp43 = icmp eq i32 %call42, 2
  br i1 %cmp43, label %logic_next44, label %logic_short45
logic_end39:
  %ld50 = load i1, ptr %a38
  br i1 %ld50, label %then52, label %else53
logic_next44:
  %ld46 = load ptr, ptr %a23
  %call47 = call i64 @axm_vec_len(ptr %ld46)
  %call48 = call i64 @axm_int_from_i64(i64 %call47)
  %call49 = call i1 @axm_fn_tensor_cuda_binary_selected(i64 %call48)
  store i1 %call49, ptr %a38
  br label %logic_end39
logic_short45:
  store i1 false, ptr %a38
  br label %logic_end39
then52:
  %ld55 = load ptr, ptr %a23
  %ld56 = load i64, ptr %a3
  %ld57 = load ptr, ptr %a15
  %ld58 = load ptr, ptr %a19
  %ld59 = load ptr, ptr %a23
  %ld60 = load ptr, ptr %a27
  %ld61 = load ptr, ptr %a31
  %call62 = call ptr @axm_fn_cuda_f64_binary(i64 %ld56, ptr %ld57, ptr %ld58, ptr %ld59, ptr %ld60, ptr %ld61)
  %call63 = call ptr @axm_tuple_new(i64 2)
  %cast64 = ptrtoint ptr %ld55 to i64
  call void @axm_tuple_set(ptr %call63, i64 0, i64 %cast64)
  %cast65 = ptrtoint ptr %call62 to i64
  call void @axm_tuple_set(ptr %call63, i64 1, i64 %cast65)
  store ptr %call63, ptr %a51
  br label %ifend54
else53:
  %call66 = call ptr @axm_vec_new(i64 0)
  store ptr %call66, ptr %a67
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call68, ptr %a69
  br label %loop_header70
ifend54:
  %ld117 = load ptr, ptr %a51
  ret ptr %ld117
loop_header70:
  %ld71 = load i64, ptr %a69
  %ld72 = load i64, ptr %a37
  %call73 = call i64 @axm_int_eq(i64 %ld71, i64 %ld72)
  %cmp74 = icmp ne i64 %call73, 0
  br i1 %cmp74, label %then76, label %else77
then76:
  %ld79 = load ptr, ptr %a23
  %ld80 = load ptr, ptr %a67
  %call81 = call ptr @axm_tuple_new(i64 2)
  %cast82 = ptrtoint ptr %ld79 to i64
  call void @axm_tuple_set(ptr %call81, i64 0, i64 %cast82)
  %cast83 = ptrtoint ptr %ld80 to i64
  call void @axm_tuple_set(ptr %call81, i64 1, i64 %cast83)
  store ptr %call81, ptr %a75
  br label %ifend78
else77:
  %ld84 = load ptr, ptr %a27
  %ld85 = load ptr, ptr %a23
  %ld86 = load ptr, ptr %a34
  %ld87 = load i64, ptr %a69
  %call88 = call i64 @axm_fn_tensor_flat_offset(ptr %ld84, ptr %ld85, ptr %ld86, i64 %ld87)
  store i64 %call88, ptr %a89
  %ld90 = load ptr, ptr %a31
  %ld91 = load ptr, ptr %a23
  %ld92 = load ptr, ptr %a34
  %ld93 = load i64, ptr %a69
  %call94 = call i64 @axm_fn_tensor_flat_offset(ptr %ld90, ptr %ld91, ptr %ld92, i64 %ld93)
  store i64 %call94, ptr %a95
  %ld96 = load ptr, ptr %a67
  %ld97 = load i64, ptr %a3
  %ld98 = load ptr, ptr %a15
  %ld99 = load i64, ptr %a89
  %call100 = call i64 @axm_int_to_index(i64 %ld99)
  %call101 = call i64 @axm_vec_at(ptr %ld98, i64 %call100)
  %cast102 = bitcast i64 %call101 to double
  %ld103 = load ptr, ptr %a19
  %ld104 = load i64, ptr %a95
  %call105 = call i64 @axm_int_to_index(i64 %ld104)
  %call106 = call i64 @axm_vec_at(ptr %ld103, i64 %call105)
  %cast107 = bitcast i64 %call106 to double
  %call108 = call double @axm_fn_tensor_f64_bin_apply(i64 %ld97, double %cast102, double %cast107)
  %cast109 = bitcast double %call108 to i64
  call void @axm_vec_push(ptr %ld96, i64 %cast109)
  %ld110 = load i64, ptr %a69
  %call111 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call112 = call i64 @axm_int_add(i64 %ld110, i64 %call111)
  store i64 %call112, ptr %a69
  br label %loop_header70
ifend78:
  %ld113 = load ptr, ptr %a75
  store ptr %ld113, ptr %a114
  br label %loop_exit115
loop_exit115:
  %ld116 = load ptr, ptr %a114
  store ptr %ld116, ptr %a51
  br label %ifend54
}


define internal ptr @axm_fn_tensor_f64_unary(ptr %p0, i64 %p1) {
entry:
  %a71 = alloca ptr
  %a61 = alloca double
  %a44 = alloca ptr
  %a38 = alloca i64
  %a36 = alloca ptr
  %a21 = alloca ptr
  %a11 = alloca i1
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld13 = load i64, ptr %a10
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call15 = call i32 @axm_int_cmp(i64 %ld13, i64 %call14)
  %cmp16 = icmp eq i32 %call15, 2
  br i1 %cmp16, label %logic_next17, label %logic_short18
logic_end12:
  %ld20 = load i1, ptr %a11
  br i1 %ld20, label %then22, label %else23
logic_next17:
  %call19 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call19, ptr %a11
  br label %logic_end12
logic_short18:
  store i1 false, ptr %a11
  br label %logic_end12
then22:
  %ld25 = load ptr, ptr %a1
  %call26 = call i64 @axm_tuple_get(ptr %ld25, i64 0)
  %cast27 = inttoptr i64 %call26 to ptr
  %call28 = call ptr @axm_fn_tensor_shape_copy(ptr %cast27)
  %ld29 = load i64, ptr %a2
  %ld30 = load ptr, ptr %a6
  %call31 = call ptr @axm_fn_cuda_f64_unary(i64 %ld29, ptr %ld30)
  %call32 = call ptr @axm_tuple_new(i64 2)
  %cast33 = ptrtoint ptr %call28 to i64
  call void @axm_tuple_set(ptr %call32, i64 0, i64 %cast33)
  %cast34 = ptrtoint ptr %call31 to i64
  call void @axm_tuple_set(ptr %call32, i64 1, i64 %cast34)
  store ptr %call32, ptr %a21
  br label %ifend24
else23:
  %call35 = call ptr @axm_vec_new(i64 0)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call37, ptr %a38
  br label %loop_header39
ifend24:
  %ld74 = load ptr, ptr %a21
  ret ptr %ld74
loop_header39:
  %ld40 = load i64, ptr %a38
  %ld41 = load i64, ptr %a10
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %ld41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
then45:
  %ld48 = load ptr, ptr %a1
  %call49 = call i64 @axm_tuple_get(ptr %ld48, i64 0)
  %cast50 = inttoptr i64 %call49 to ptr
  %call51 = call ptr @axm_fn_tensor_shape_copy(ptr %cast50)
  %ld52 = load ptr, ptr %a36
  %call53 = call ptr @axm_tuple_new(i64 2)
  %cast54 = ptrtoint ptr %call51 to i64
  call void @axm_tuple_set(ptr %call53, i64 0, i64 %cast54)
  %cast55 = ptrtoint ptr %ld52 to i64
  call void @axm_tuple_set(ptr %call53, i64 1, i64 %cast55)
  store ptr %call53, ptr %a44
  br label %ifend47
else46:
  %ld56 = load ptr, ptr %a6
  %ld57 = load i64, ptr %a38
  %call58 = call i64 @axm_int_to_index(i64 %ld57)
  %call59 = call i64 @axm_vec_at(ptr %ld56, i64 %call58)
  %cast60 = bitcast i64 %call59 to double
  store double %cast60, ptr %a61
  %ld62 = load ptr, ptr %a36
  %ld63 = load i64, ptr %a2
  %ld64 = load double, ptr %a61
  %call65 = call double @axm_fn_tensor_f64_un_apply(i64 %ld63, double %ld64)
  %cast66 = bitcast double %call65 to i64
  call void @axm_vec_push(ptr %ld62, i64 %cast66)
  %ld67 = load i64, ptr %a38
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call69 = call i64 @axm_int_add(i64 %ld67, i64 %call68)
  store i64 %call69, ptr %a38
  br label %loop_header39
ifend47:
  %ld70 = load ptr, ptr %a44
  store ptr %ld70, ptr %a71
  br label %loop_exit72
loop_exit72:
  %ld73 = load ptr, ptr %a71
  store ptr %ld73, ptr %a21
  br label %ifend24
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  %call10 = call i64 @axm_int_eq(i64 %ld6, i64 %call9)
  %cmp11 = icmp ne i64 %call10, 0
  %bin12 = xor i1 %cmp11, true
  br i1 %bin12, label %when_then13, label %when_end14
when_then13:
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %ld18 = load i64, ptr %a5
  %call19 = call ptr @axm_vec_new(i64 0)
  %call20 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call20, i64 %call17)
  %call21 = call ptr @axm_sb_finish(ptr %call20)
  %cast22 = ptrtoint ptr %call21 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast22)
  %call23 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call23, i64 %ld18)
  %call24 = call ptr @axm_sb_finish(ptr %call23)
  %cast25 = ptrtoint ptr %call24 to i64
  call void @axm_vec_push(ptr %call19, i64 %cast25)
  %call26 = call ptr @axm_fmt(ptr @axm_str_115, ptr %call19)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call26)
  unreachable
when_end14:
  %ld27 = load ptr, ptr %a1
  %call28 = call ptr @axm_fn_tensor_shape_copy(ptr %ld27)
  %ld29 = load ptr, ptr %a2
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld31 = load ptr, ptr %a2
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %call34 = call i64 @axm_int_to_index(i64 %call30)
  %call35 = call i64 @axm_int_to_index(i64 %call33)
  %call36 = call ptr @axm_vec_slice(ptr %ld29, i64 %call34, i64 %call35)
  %call37 = call ptr @axm_tuple_new(i64 2)
  %cast38 = ptrtoint ptr %call28 to i64
  call void @axm_tuple_set(ptr %call37, i64 0, i64 %cast38)
  %cast39 = ptrtoint ptr %call36 to i64
  call void @axm_tuple_set(ptr %call37, i64 1, i64 %cast39)
  ret ptr %call37
}


define internal ptr @axm_fn_tensor_f64_zeros(ptr %p0) {
entry:
  %a9 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast double 0.0 to i64
  %call7 = call i64 @axm_int_to_i64(i64 %ld5)
  %call8 = call ptr @axm_vec_fill(i64 %call7, i64 %cast6)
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


define internal ptr @axm_fn_tensor_f64_ones(ptr %p0) {
entry:
  %a9 = alloca ptr
  %a4 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_fn_tensor_shape_size(ptr %ld2)
  store i64 %call3, ptr %a4
  %ld5 = load i64, ptr %a4
  %cast6 = bitcast double 1.0 to i64
  %call7 = call i64 @axm_int_to_i64(i64 %ld5)
  %call8 = call ptr @axm_vec_fill(i64 %call7, i64 %cast6)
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


define internal ptr @axm_fn_tensor_f64_full(ptr %p0, double %p1) {
entry:
  %a11 = alloca ptr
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
  %call9 = call i64 @axm_int_to_i64(i64 %ld6)
  %call10 = call ptr @axm_vec_fill(i64 %call9, i64 %cast8)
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
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  call void @axm_vec_push(ptr %call2, i64 %call5)
  %ld6 = load ptr, ptr %a1
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_to_index(i64 %call7)
  %call12 = call i64 @axm_int_to_index(i64 %call10)
  %call13 = call ptr @axm_vec_slice(ptr %ld6, i64 %call11, i64 %call12)
  %call14 = call ptr @axm_tuple_new(i64 2)
  %cast15 = ptrtoint ptr %call2 to i64
  call void @axm_tuple_set(ptr %call14, i64 0, i64 %cast15)
  %cast16 = ptrtoint ptr %call13 to i64
  call void @axm_tuple_set(ptr %call14, i64 1, i64 %cast16)
  ret ptr %call14
}


define internal ptr @axm_fn_tensor_f64_eye(i64 %p0) {
entry:
  %a30 = alloca i64
  %a22 = alloca i64
  %a20 = alloca ptr
  %a14 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call i32 @axm_int_cmp(i64 %ld2, i64 %call3)
  %cmp5 = icmp eq i32 %call4, 0
  br i1 %cmp5, label %when_then6, label %when_end7
when_then6:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_116)
  unreachable
when_end7:
  %ld8 = load i64, ptr %a1
  %ld9 = load i64, ptr %a1
  %call10 = call i64 @axm_int_mul(i64 %ld8, i64 %ld9)
  %cast11 = bitcast double 0.0 to i64
  %call12 = call i64 @axm_int_to_i64(i64 %call10)
  %call13 = call ptr @axm_vec_fill(i64 %call12, i64 %cast11)
  store ptr %call13, ptr %a14
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld16 = load i64, ptr %a1
  %call17 = call i64 @axm_int_from_i64(i64 0)
  %call18 = call i64 @axm_int_from_i64(i64 1)
  %call19 = call ptr @axm_range(i64 %call15, i64 %ld16, i64 %call18)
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
  %ld31 = load ptr, ptr %a14
  %ld32 = load i64, ptr %a30
  %ld33 = load i64, ptr %a1
  %call34 = call i64 @axm_int_mul(i64 %ld32, i64 %ld33)
  %ld35 = load i64, ptr %a30
  %call36 = call i64 @axm_int_add(i64 %call34, i64 %ld35)
  %call37 = call i64 @axm_int_to_index(i64 %call36)
  %cast38 = bitcast double 1.0 to i64
  call void @axm_vec_set(ptr %ld31, i64 %call37, i64 %cast38)
  %ld39 = load i64, ptr %a22
  %bin40 = add i64 %ld39, 1
  store i64 %bin40, ptr %a22
  br label %iter_hdr23
iter_exit25:
  %call41 = call ptr @axm_vec_new(i64 0)
  %ld42 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call41, i64 %ld42)
  %ld43 = load i64, ptr %a1
  call void @axm_vec_push(ptr %call41, i64 %ld43)
  %ld44 = load ptr, ptr %a14
  %call45 = call ptr @axm_tuple_new(i64 2)
  %cast46 = ptrtoint ptr %call41 to i64
  call void @axm_tuple_set(ptr %call45, i64 0, i64 %cast46)
  %cast47 = ptrtoint ptr %ld44 to i64
  call void @axm_tuple_set(ptr %call45, i64 1, i64 %cast47)
  ret ptr %call45
}


define internal ptr @axm_fn_tensor_f64_arange(double %p0, double %p1, double %p2) {
entry:
  %a68 = alloca ptr
  %a53 = alloca double
  %a46 = alloca ptr
  %a44 = alloca i1
  %a33 = alloca i1
  %a21 = alloca i1
  %a19 = alloca i1
  %a17 = alloca i64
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
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_117)
  unreachable
when_end11:
  %call12 = call ptr @axm_vec_new(i64 0)
  store ptr %call12, ptr %a13
  %ld14 = load double, ptr %a1
  store double %ld14, ptr %a15
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call16, ptr %a17
  br label %loop_header18
loop_header18:
  %ld23 = load double, ptr %a3
  %cmp24 = fcmp ogt double %ld23, 0.0
  br i1 %cmp24, label %logic_next25, label %logic_short26
logic_end20:
  %ld43 = load i1, ptr %a19
  store i1 %ld43, ptr %a44
  %ld45 = load i1, ptr %a44
  br i1 %ld45, label %then47, label %else48
logic_end22:
  %ld30 = load i1, ptr %a21
  br i1 %ld30, label %logic_short32, label %logic_next31
logic_next25:
  %ld27 = load double, ptr %a15
  %ld28 = load double, ptr %a2
  %cmp29 = fcmp olt double %ld27, %ld28
  store i1 %cmp29, ptr %a21
  br label %logic_end22
logic_short26:
  store i1 false, ptr %a21
  br label %logic_end22
logic_next31:
  %ld35 = load double, ptr %a3
  %cmp36 = fcmp olt double %ld35, 0.0
  br i1 %cmp36, label %logic_next37, label %logic_short38
logic_short32:
  store i1 true, ptr %a19
  br label %logic_end20
logic_end34:
  %ld42 = load i1, ptr %a33
  store i1 %ld42, ptr %a19
  br label %logic_end20
logic_next37:
  %ld39 = load double, ptr %a15
  %ld40 = load double, ptr %a2
  %cmp41 = fcmp ogt double %ld39, %ld40
  store i1 %cmp41, ptr %a33
  br label %logic_end34
logic_short38:
  store i1 false, ptr %a33
  br label %logic_end34
then47:
  %ld50 = load double, ptr %a15
  %ld51 = load double, ptr %a3
  %bin52 = fadd double %ld50, %ld51
  store double %bin52, ptr %a53
  %ld54 = load ptr, ptr %a13
  %ld55 = load double, ptr %a15
  %cast56 = bitcast double %ld55 to i64
  call void @axm_vec_push(ptr %ld54, i64 %cast56)
  %ld57 = load double, ptr %a53
  %ld58 = load i64, ptr %a17
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call60 = call i64 @axm_int_add(i64 %ld58, i64 %call59)
  store double %ld57, ptr %a15
  store i64 %call60, ptr %a17
  br label %loop_header18
else48:
  %call61 = call ptr @axm_vec_new(i64 0)
  %ld62 = load i64, ptr %a17
  call void @axm_vec_push(ptr %call61, i64 %ld62)
  %ld63 = load ptr, ptr %a13
  %call64 = call ptr @axm_tuple_new(i64 2)
  %cast65 = ptrtoint ptr %call61 to i64
  call void @axm_tuple_set(ptr %call64, i64 0, i64 %cast65)
  %cast66 = ptrtoint ptr %ld63 to i64
  call void @axm_tuple_set(ptr %call64, i64 1, i64 %cast66)
  store ptr %call64, ptr %a46
  br label %ifend49
ifend49:
  %ld67 = load ptr, ptr %a46
  store ptr %ld67, ptr %a68
  br label %loop_exit69
loop_exit69:
  %ld70 = load ptr, ptr %a68
  ret ptr %ld70
}


define internal ptr @axm_fn_tensor_f64_from_rows(ptr %p0) {
entry:
  %a70 = alloca i64
  %a62 = alloca i64
  %a60 = alloca ptr
  %a45 = alloca ptr
  %a39 = alloca i64
  %a31 = alloca i64
  %a29 = alloca ptr
  %a23 = alloca ptr
  %a21 = alloca i64
  %a13 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %call4 = call i64 @axm_int_from_i64(i64 %call3)
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call i64 @axm_int_eq(i64 %call4, i64 %call5)
  %cmp7 = icmp ne i64 %call6, 0
  br i1 %cmp7, label %when_then8, label %when_end9
when_then8:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_118)
  unreachable
when_end9:
  %ld10 = load ptr, ptr %a1
  %call11 = call i64 @axm_vec_len(ptr %ld10)
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load ptr, ptr %a1
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i64 @axm_int_to_index(i64 %call15)
  %call17 = call i64 @axm_vec_at(ptr %ld14, i64 %call16)
  %cast18 = inttoptr i64 %call17 to ptr
  %call19 = call i64 @axm_vec_len(ptr %cast18)
  %call20 = call i64 @axm_int_from_i64(i64 %call19)
  store i64 %call20, ptr %a21
  %call22 = call ptr @axm_vec_new(i64 0)
  store ptr %call22, ptr %a23
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld25 = load i64, ptr %a13
  %call26 = call i64 @axm_int_from_i64(i64 0)
  %call27 = call i64 @axm_int_from_i64(i64 1)
  %call28 = call ptr @axm_range(i64 %call24, i64 %ld25, i64 %call27)
  store ptr %call28, ptr %a29
  %call30 = call i64 @axm_vec_len(ptr %call28)
  store i64 0, ptr %a31
  br label %iter_hdr32
iter_hdr32:
  %ld35 = load i64, ptr %a31
  %cmp36 = icmp slt i64 %ld35, %call30
  br i1 %cmp36, label %iter_body33, label %iter_exit34
iter_body33:
  %ld37 = load ptr, ptr %a29
  %call38 = call i64 @axm_vec_at(ptr %ld37, i64 %ld35)
  store i64 %call38, ptr %a39
  %ld40 = load ptr, ptr %a1
  %ld41 = load i64, ptr %a39
  %call42 = call i64 @axm_int_to_index(i64 %ld41)
  %call43 = call i64 @axm_vec_at(ptr %ld40, i64 %call42)
  %cast44 = inttoptr i64 %call43 to ptr
  store ptr %cast44, ptr %a45
  %ld46 = load ptr, ptr %a45
  %call47 = call i64 @axm_vec_len(ptr %ld46)
  %call48 = call i64 @axm_int_from_i64(i64 %call47)
  %ld49 = load i64, ptr %a21
  %call50 = call i64 @axm_int_eq(i64 %call48, i64 %ld49)
  %cmp51 = icmp ne i64 %call50, 0
  %bin52 = xor i1 %cmp51, true
  br i1 %bin52, label %when_then53, label %when_end54
iter_exit34:
  %call82 = call ptr @axm_vec_new(i64 0)
  %ld83 = load i64, ptr %a13
  call void @axm_vec_push(ptr %call82, i64 %ld83)
  %ld84 = load i64, ptr %a21
  call void @axm_vec_push(ptr %call82, i64 %ld84)
  %ld85 = load ptr, ptr %a23
  %call86 = call ptr @axm_tuple_new(i64 2)
  %cast87 = ptrtoint ptr %call82 to i64
  call void @axm_tuple_set(ptr %call86, i64 0, i64 %cast87)
  %cast88 = ptrtoint ptr %ld85 to i64
  call void @axm_tuple_set(ptr %call86, i64 1, i64 %cast88)
  ret ptr %call86
when_then53:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_119)
  unreachable
when_end54:
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld56 = load i64, ptr %a21
  %call57 = call i64 @axm_int_from_i64(i64 0)
  %call58 = call i64 @axm_int_from_i64(i64 1)
  %call59 = call ptr @axm_range(i64 %call55, i64 %ld56, i64 %call58)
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
  %ld71 = load ptr, ptr %a23
  %ld72 = load ptr, ptr %a45
  %ld73 = load i64, ptr %a70
  %call74 = call i64 @axm_int_to_index(i64 %ld73)
  %call75 = call i64 @axm_vec_at(ptr %ld72, i64 %call74)
  %cast76 = bitcast i64 %call75 to double
  %cast77 = bitcast double %cast76 to i64
  call void @axm_vec_push(ptr %ld71, i64 %cast77)
  %ld78 = load i64, ptr %a62
  %bin79 = add i64 %ld78, 1
  store i64 %bin79, ptr %a62
  br label %iter_hdr63
iter_exit65:
  %ld80 = load i64, ptr %a31
  %bin81 = add i64 %ld80, 1
  store i64 %bin81, ptr %a31
  br label %iter_hdr32
}


define internal ptr @axm_fn_tensor_f64_matmul(ptr %p0, ptr %p1) {
entry:
  %a166 = alloca double
  %a163 = alloca double
  %a133 = alloca double
  %a127 = alloca double
  %a126 = alloca i64
  %a124 = alloca i64
  %a116 = alloca i64
  %a114 = alloca ptr
  %a108 = alloca i64
  %a100 = alloca i64
  %a98 = alloca ptr
  %a92 = alloca ptr
  %a75 = alloca ptr
  %a73 = alloca ptr
  %a69 = alloca ptr
  %a48 = alloca i64
  %a43 = alloca i64
  %a38 = alloca i64
  %a33 = alloca i64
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
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %call14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_120)
  unreachable
when_end19:
  %ld20 = load ptr, ptr %a10
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  %call22 = call i64 @axm_int_from_i64(i64 %call21)
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call24 = call i64 @axm_int_eq(i64 %call22, i64 %call23)
  %cmp25 = icmp ne i64 %call24, 0
  %bin26 = xor i1 %cmp25, true
  br i1 %bin26, label %when_then27, label %when_end28
when_then27:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_121)
  unreachable
when_end28:
  %ld29 = load ptr, ptr %a6
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call31 = call i64 @axm_int_to_index(i64 %call30)
  %call32 = call i64 @axm_vec_at(ptr %ld29, i64 %call31)
  store i64 %call32, ptr %a33
  %ld34 = load ptr, ptr %a6
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call36 = call i64 @axm_int_to_index(i64 %call35)
  %call37 = call i64 @axm_vec_at(ptr %ld34, i64 %call36)
  store i64 %call37, ptr %a38
  %ld39 = load ptr, ptr %a10
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i64 @axm_int_to_index(i64 %call40)
  %call42 = call i64 @axm_vec_at(ptr %ld39, i64 %call41)
  store i64 %call42, ptr %a43
  %ld44 = load ptr, ptr %a10
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call46 = call i64 @axm_int_to_index(i64 %call45)
  %call47 = call i64 @axm_vec_at(ptr %ld44, i64 %call46)
  store i64 %call47, ptr %a48
  %ld49 = load i64, ptr %a38
  %ld50 = load i64, ptr %a43
  %call51 = call i64 @axm_int_eq(i64 %ld49, i64 %ld50)
  %cmp52 = icmp ne i64 %call51, 0
  %bin53 = xor i1 %cmp52, true
  br i1 %bin53, label %when_then54, label %when_end55
when_then54:
  %ld56 = load i64, ptr %a38
  %ld57 = load i64, ptr %a43
  %call58 = call ptr @axm_vec_new(i64 0)
  %call59 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call59, i64 %ld56)
  %call60 = call ptr @axm_sb_finish(ptr %call59)
  %cast61 = ptrtoint ptr %call60 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast61)
  %call62 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call62, i64 %ld57)
  %call63 = call ptr @axm_sb_finish(ptr %call62)
  %cast64 = ptrtoint ptr %call63 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast64)
  %call65 = call ptr @axm_fmt(ptr @axm_str_122, ptr %call58)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call65)
  unreachable
when_end55:
  %ld66 = load ptr, ptr %a1
  %call67 = call i64 @axm_tuple_get(ptr %ld66, i64 1)
  %cast68 = inttoptr i64 %call67 to ptr
  store ptr %cast68, ptr %a69
  %ld70 = load ptr, ptr %a2
  %call71 = call i64 @axm_tuple_get(ptr %ld70, i64 1)
  %cast72 = inttoptr i64 %call71 to ptr
  store ptr %cast72, ptr %a73
  %call74 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call74, label %then76, label %else77
then76:
  %call79 = call ptr @axm_vec_new(i64 0)
  %ld80 = load i64, ptr %a33
  call void @axm_vec_push(ptr %call79, i64 %ld80)
  %ld81 = load i64, ptr %a48
  call void @axm_vec_push(ptr %call79, i64 %ld81)
  %ld82 = load ptr, ptr %a69
  %ld83 = load ptr, ptr %a73
  %ld84 = load i64, ptr %a33
  %ld85 = load i64, ptr %a48
  %ld86 = load i64, ptr %a38
  %call87 = call ptr @axm_fn_cuda_f64_matmul(ptr %ld82, ptr %ld83, i64 %ld84, i64 %ld85, i64 %ld86)
  %call88 = call ptr @axm_tuple_new(i64 2)
  %cast89 = ptrtoint ptr %call79 to i64
  call void @axm_tuple_set(ptr %call88, i64 0, i64 %cast89)
  %cast90 = ptrtoint ptr %call87 to i64
  call void @axm_tuple_set(ptr %call88, i64 1, i64 %cast90)
  store ptr %call88, ptr %a75
  br label %ifend78
else77:
  %call91 = call ptr @axm_vec_new(i64 0)
  store ptr %call91, ptr %a92
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld94 = load i64, ptr %a33
  %call95 = call i64 @axm_int_from_i64(i64 0)
  %call96 = call i64 @axm_int_from_i64(i64 1)
  %call97 = call ptr @axm_range(i64 %call93, i64 %ld94, i64 %call96)
  store ptr %call97, ptr %a98
  %call99 = call i64 @axm_vec_len(ptr %call97)
  store i64 0, ptr %a100
  br label %iter_hdr101
ifend78:
  %ld181 = load ptr, ptr %a75
  ret ptr %ld181
iter_hdr101:
  %ld104 = load i64, ptr %a100
  %cmp105 = icmp slt i64 %ld104, %call99
  br i1 %cmp105, label %iter_body102, label %iter_exit103
iter_body102:
  %ld106 = load ptr, ptr %a98
  %call107 = call i64 @axm_vec_at(ptr %ld106, i64 %ld104)
  store i64 %call107, ptr %a108
  %call109 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld110 = load i64, ptr %a48
  %call111 = call i64 @axm_int_from_i64(i64 0)
  %call112 = call i64 @axm_int_from_i64(i64 1)
  %call113 = call ptr @axm_range(i64 %call109, i64 %ld110, i64 %call112)
  store ptr %call113, ptr %a114
  %call115 = call i64 @axm_vec_len(ptr %call113)
  store i64 0, ptr %a116
  br label %iter_hdr117
iter_exit103:
  %call174 = call ptr @axm_vec_new(i64 0)
  %ld175 = load i64, ptr %a33
  call void @axm_vec_push(ptr %call174, i64 %ld175)
  %ld176 = load i64, ptr %a48
  call void @axm_vec_push(ptr %call174, i64 %ld176)
  %ld177 = load ptr, ptr %a92
  %call178 = call ptr @axm_tuple_new(i64 2)
  %cast179 = ptrtoint ptr %call174 to i64
  call void @axm_tuple_set(ptr %call178, i64 0, i64 %cast179)
  %cast180 = ptrtoint ptr %ld177 to i64
  call void @axm_tuple_set(ptr %call178, i64 1, i64 %cast180)
  store ptr %call178, ptr %a75
  br label %ifend78
iter_hdr117:
  %ld120 = load i64, ptr %a116
  %cmp121 = icmp slt i64 %ld120, %call115
  br i1 %cmp121, label %iter_body118, label %iter_exit119
iter_body118:
  %ld122 = load ptr, ptr %a114
  %call123 = call i64 @axm_vec_at(ptr %ld122, i64 %ld120)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call125, ptr %a126
  store double 0.0, ptr %a127
  br label %loop_header128
iter_exit119:
  %ld172 = load i64, ptr %a100
  %bin173 = add i64 %ld172, 1
  store i64 %bin173, ptr %a100
  br label %iter_hdr101
loop_header128:
  %ld129 = load i64, ptr %a126
  %ld130 = load i64, ptr %a38
  %call131 = call i64 @axm_int_eq(i64 %ld129, i64 %ld130)
  %cmp132 = icmp ne i64 %call131, 0
  br i1 %cmp132, label %then134, label %else135
then134:
  %ld137 = load double, ptr %a127
  store double %ld137, ptr %a133
  br label %ifend136
else135:
  %ld138 = load i64, ptr %a126
  %call139 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call140 = call i64 @axm_int_add(i64 %ld138, i64 %call139)
  %ld141 = load double, ptr %a127
  %ld142 = load ptr, ptr %a69
  %ld143 = load i64, ptr %a108
  %ld144 = load i64, ptr %a38
  %call145 = call i64 @axm_int_mul(i64 %ld143, i64 %ld144)
  %ld146 = load i64, ptr %a126
  %call147 = call i64 @axm_int_add(i64 %call145, i64 %ld146)
  %call148 = call i64 @axm_int_to_index(i64 %call147)
  %call149 = call i64 @axm_vec_at(ptr %ld142, i64 %call148)
  %cast150 = bitcast i64 %call149 to double
  %ld151 = load ptr, ptr %a73
  %ld152 = load i64, ptr %a126
  %ld153 = load i64, ptr %a48
  %call154 = call i64 @axm_int_mul(i64 %ld152, i64 %ld153)
  %ld155 = load i64, ptr %a124
  %call156 = call i64 @axm_int_add(i64 %call154, i64 %ld155)
  %call157 = call i64 @axm_int_to_index(i64 %call156)
  %call158 = call i64 @axm_vec_at(ptr %ld151, i64 %call157)
  %cast159 = bitcast i64 %call158 to double
  %bin160 = fmul double %cast150, %cast159
  %bin161 = fadd double %ld141, %bin160
  store i64 %call140, ptr %a126
  store double %bin161, ptr %a127
  br label %loop_header128
ifend136:
  %ld162 = load double, ptr %a133
  store double %ld162, ptr %a163
  br label %loop_exit164
loop_exit164:
  %ld165 = load double, ptr %a163
  store double %ld165, ptr %a166
  %ld167 = load ptr, ptr %a92
  %ld168 = load double, ptr %a166
  %cast169 = bitcast double %ld168 to i64
  call void @axm_vec_push(ptr %ld167, i64 %cast169)
  %ld170 = load i64, ptr %a116
  %bin171 = add i64 %ld170, 1
  store i64 %bin171, ptr %a116
  br label %iter_hdr117
}


define internal ptr @axm_fn_tensor_f64_dot(ptr %p0, ptr %p1) {
entry:
  %a122 = alloca double
  %a119 = alloca double
  %a97 = alloca double
  %a91 = alloca double
  %a90 = alloca i64
  %a77 = alloca ptr
  %a67 = alloca i1
  %a66 = alloca ptr
  %a62 = alloca ptr
  %a41 = alloca i64
  %a36 = alloca i64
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
  %call15 = call i64 @axm_int_from_i64(i64 %call14)
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call17 = call i64 @axm_int_eq(i64 %call15, i64 %call16)
  %cmp18 = icmp ne i64 %call17, 0
  %bin19 = xor i1 %cmp18, true
  br i1 %bin19, label %logic_short21, label %logic_next20
logic_end12:
  %ld29 = load i1, ptr %a11
  br i1 %ld29, label %when_then30, label %when_end31
logic_next20:
  %ld22 = load ptr, ptr %a10
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %call24 = call i64 @axm_int_from_i64(i64 %call23)
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call26 = call i64 @axm_int_eq(i64 %call24, i64 %call25)
  %cmp27 = icmp ne i64 %call26, 0
  %bin28 = xor i1 %cmp27, true
  store i1 %bin28, ptr %a11
  br label %logic_end12
logic_short21:
  store i1 true, ptr %a11
  br label %logic_end12
when_then30:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_123)
  unreachable
when_end31:
  %ld32 = load ptr, ptr %a6
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call34 = call i64 @axm_int_to_index(i64 %call33)
  %call35 = call i64 @axm_vec_at(ptr %ld32, i64 %call34)
  store i64 %call35, ptr %a36
  %ld37 = load ptr, ptr %a10
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call39 = call i64 @axm_int_to_index(i64 %call38)
  %call40 = call i64 @axm_vec_at(ptr %ld37, i64 %call39)
  store i64 %call40, ptr %a41
  %ld42 = load i64, ptr %a36
  %ld43 = load i64, ptr %a41
  %call44 = call i64 @axm_int_eq(i64 %ld42, i64 %ld43)
  %cmp45 = icmp ne i64 %call44, 0
  %bin46 = xor i1 %cmp45, true
  br i1 %bin46, label %when_then47, label %when_end48
when_then47:
  %ld49 = load i64, ptr %a36
  %ld50 = load i64, ptr %a41
  %call51 = call ptr @axm_vec_new(i64 0)
  %call52 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call52, i64 %ld49)
  %call53 = call ptr @axm_sb_finish(ptr %call52)
  %cast54 = ptrtoint ptr %call53 to i64
  call void @axm_vec_push(ptr %call51, i64 %cast54)
  %call55 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call55, i64 %ld50)
  %call56 = call ptr @axm_sb_finish(ptr %call55)
  %cast57 = ptrtoint ptr %call56 to i64
  call void @axm_vec_push(ptr %call51, i64 %cast57)
  %call58 = call ptr @axm_fmt(ptr @axm_str_124, ptr %call51)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call58)
  unreachable
when_end48:
  %ld59 = load ptr, ptr %a1
  %call60 = call i64 @axm_tuple_get(ptr %ld59, i64 1)
  %cast61 = inttoptr i64 %call60 to ptr
  store ptr %cast61, ptr %a62
  %ld63 = load ptr, ptr %a2
  %call64 = call i64 @axm_tuple_get(ptr %ld63, i64 1)
  %cast65 = inttoptr i64 %call64 to ptr
  store ptr %cast65, ptr %a66
  %ld69 = load i64, ptr %a36
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call71 = call i32 @axm_int_cmp(i64 %ld69, i64 %call70)
  %cmp72 = icmp eq i32 %call71, 2
  br i1 %cmp72, label %logic_next73, label %logic_short74
logic_end68:
  %ld76 = load i1, ptr %a67
  br i1 %ld76, label %then78, label %else79
logic_next73:
  %call75 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call75, ptr %a67
  br label %logic_end68
logic_short74:
  store i1 false, ptr %a67
  br label %logic_end68
then78:
  %ld81 = load ptr, ptr %a62
  %ld82 = load ptr, ptr %a66
  %call83 = call ptr @axm_fn_cuda_f64_dot(ptr %ld81, ptr %ld82)
  %call84 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call85 = call i64 @axm_int_to_index(i64 %call84)
  %call86 = call i64 @axm_vec_at(ptr %call83, i64 %call85)
  %cast87 = bitcast i64 %call86 to double
  %call88 = call ptr @axm_fn_tensor_f64_scalar(double %cast87)
  store ptr %call88, ptr %a77
  br label %ifend80
else79:
  %call89 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call89, ptr %a90
  store double 0.0, ptr %a91
  br label %loop_header92
ifend80:
  %ld125 = load ptr, ptr %a77
  ret ptr %ld125
loop_header92:
  %ld93 = load i64, ptr %a90
  %ld94 = load i64, ptr %a36
  %call95 = call i64 @axm_int_eq(i64 %ld93, i64 %ld94)
  %cmp96 = icmp ne i64 %call95, 0
  br i1 %cmp96, label %then98, label %else99
then98:
  %ld101 = load double, ptr %a91
  store double %ld101, ptr %a97
  br label %ifend100
else99:
  %ld102 = load i64, ptr %a90
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call104 = call i64 @axm_int_add(i64 %ld102, i64 %call103)
  %ld105 = load double, ptr %a91
  %ld106 = load ptr, ptr %a62
  %ld107 = load i64, ptr %a90
  %call108 = call i64 @axm_int_to_index(i64 %ld107)
  %call109 = call i64 @axm_vec_at(ptr %ld106, i64 %call108)
  %cast110 = bitcast i64 %call109 to double
  %ld111 = load ptr, ptr %a66
  %ld112 = load i64, ptr %a90
  %call113 = call i64 @axm_int_to_index(i64 %ld112)
  %call114 = call i64 @axm_vec_at(ptr %ld111, i64 %call113)
  %cast115 = bitcast i64 %call114 to double
  %bin116 = fmul double %cast110, %cast115
  %bin117 = fadd double %ld105, %bin116
  store i64 %call104, ptr %a90
  store double %bin117, ptr %a91
  br label %loop_header92
ifend100:
  %ld118 = load double, ptr %a97
  store double %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load double, ptr %a119
  store double %ld121, ptr %a122
  %ld123 = load double, ptr %a122
  %call124 = call ptr @axm_fn_tensor_f64_scalar(double %ld123)
  store ptr %call124, ptr %a77
  br label %ifend80
}


define internal ptr @axm_fn_tensor_f64_transpose(ptr %p0) {
entry:
  %a137 = alloca ptr
  %a125 = alloca i64
  %a111 = alloca ptr
  %a105 = alloca i64
  %a103 = alloca ptr
  %a101 = alloca i64
  %a98 = alloca ptr
  %a84 = alloca i64
  %a76 = alloca i64
  %a74 = alloca ptr
  %a68 = alloca ptr
  %a66 = alloca ptr
  %a52 = alloca i64
  %a44 = alloca i64
  %a42 = alloca ptr
  %a36 = alloca ptr
  %a18 = alloca ptr
  %a13 = alloca i64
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
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load i64, ptr %a13
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_tensor_shape_copy(ptr %ld22)
  %ld24 = load ptr, ptr %a9
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld26 = load ptr, ptr %a9
  %call27 = call i64 @axm_vec_len(ptr %ld26)
  %call28 = call i64 @axm_int_from_i64(i64 %call27)
  %call29 = call i64 @axm_int_to_index(i64 %call25)
  %call30 = call i64 @axm_int_to_index(i64 %call28)
  %call31 = call ptr @axm_vec_slice(ptr %ld24, i64 %call29, i64 %call30)
  %call32 = call ptr @axm_tuple_new(i64 2)
  %cast33 = ptrtoint ptr %call23 to i64
  call void @axm_tuple_set(ptr %call32, i64 0, i64 %cast33)
  %cast34 = ptrtoint ptr %call31 to i64
  call void @axm_tuple_set(ptr %call32, i64 1, i64 %cast34)
  store ptr %call32, ptr %a18
  br label %ifend21
else20:
  %call35 = call ptr @axm_vec_new(i64 0)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld38 = load i64, ptr %a13
  %call39 = call i64 @axm_int_from_i64(i64 0)
  %call40 = call i64 @axm_int_from_i64(i64 1)
  %call41 = call ptr @axm_range(i64 %call37, i64 %ld38, i64 %call40)
  store ptr %call41, ptr %a42
  %call43 = call i64 @axm_vec_len(ptr %call41)
  store i64 0, ptr %a44
  br label %iter_hdr45
ifend21:
  %ld140 = load ptr, ptr %a18
  ret ptr %ld140
iter_hdr45:
  %ld48 = load i64, ptr %a44
  %cmp49 = icmp slt i64 %ld48, %call43
  br i1 %cmp49, label %iter_body46, label %iter_exit47
iter_body46:
  %ld50 = load ptr, ptr %a42
  %call51 = call i64 @axm_vec_at(ptr %ld50, i64 %ld48)
  store i64 %call51, ptr %a52
  %ld53 = load ptr, ptr %a36
  %ld54 = load ptr, ptr %a5
  %ld55 = load i64, ptr %a13
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call57 = call i64 @axm_int_sub(i64 %ld55, i64 %call56)
  %ld58 = load i64, ptr %a52
  %call59 = call i64 @axm_int_sub(i64 %call57, i64 %ld58)
  %call60 = call i64 @axm_int_to_index(i64 %call59)
  %call61 = call i64 @axm_vec_at(ptr %ld54, i64 %call60)
  call void @axm_vec_push(ptr %ld53, i64 %call61)
  %ld62 = load i64, ptr %a44
  %bin63 = add i64 %ld62, 1
  store i64 %bin63, ptr %a44
  br label %iter_hdr45
iter_exit47:
  %ld64 = load ptr, ptr %a5
  %call65 = call ptr @axm_fn_tensor_shape_strides(ptr %ld64)
  store ptr %call65, ptr %a66
  %call67 = call ptr @axm_vec_new(i64 0)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld70 = load i64, ptr %a13
  %call71 = call i64 @axm_int_from_i64(i64 0)
  %call72 = call i64 @axm_int_from_i64(i64 1)
  %call73 = call ptr @axm_range(i64 %call69, i64 %ld70, i64 %call72)
  store ptr %call73, ptr %a74
  %call75 = call i64 @axm_vec_len(ptr %call73)
  store i64 0, ptr %a76
  br label %iter_hdr77
iter_hdr77:
  %ld80 = load i64, ptr %a76
  %cmp81 = icmp slt i64 %ld80, %call75
  br i1 %cmp81, label %iter_body78, label %iter_exit79
iter_body78:
  %ld82 = load ptr, ptr %a74
  %call83 = call i64 @axm_vec_at(ptr %ld82, i64 %ld80)
  store i64 %call83, ptr %a84
  %ld85 = load ptr, ptr %a68
  %ld86 = load ptr, ptr %a66
  %ld87 = load i64, ptr %a13
  %call88 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call89 = call i64 @axm_int_sub(i64 %ld87, i64 %call88)
  %ld90 = load i64, ptr %a84
  %call91 = call i64 @axm_int_sub(i64 %call89, i64 %ld90)
  %call92 = call i64 @axm_int_to_index(i64 %call91)
  %call93 = call i64 @axm_vec_at(ptr %ld86, i64 %call92)
  call void @axm_vec_push(ptr %ld85, i64 %call93)
  %ld94 = load i64, ptr %a76
  %bin95 = add i64 %ld94, 1
  store i64 %bin95, ptr %a76
  br label %iter_hdr77
iter_exit79:
  %ld96 = load ptr, ptr %a36
  %call97 = call ptr @axm_fn_tensor_shape_strides(ptr %ld96)
  store ptr %call97, ptr %a98
  %ld99 = load ptr, ptr %a36
  %call100 = call i64 @axm_fn_tensor_shape_size(ptr %ld99)
  store i64 %call100, ptr %a101
  %call102 = call ptr @axm_vec_new(i64 0)
  store ptr %call102, ptr %a103
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call104, ptr %a105
  br label %loop_header106
loop_header106:
  %ld107 = load i64, ptr %a105
  %ld108 = load i64, ptr %a101
  %call109 = call i64 @axm_int_eq(i64 %ld107, i64 %ld108)
  %cmp110 = icmp ne i64 %call109, 0
  br i1 %cmp110, label %then112, label %else113
then112:
  %ld115 = load ptr, ptr %a36
  %ld116 = load ptr, ptr %a103
  %call117 = call ptr @axm_tuple_new(i64 2)
  %cast118 = ptrtoint ptr %ld115 to i64
  call void @axm_tuple_set(ptr %call117, i64 0, i64 %cast118)
  %cast119 = ptrtoint ptr %ld116 to i64
  call void @axm_tuple_set(ptr %call117, i64 1, i64 %cast119)
  store ptr %call117, ptr %a111
  br label %ifend114
else113:
  %ld120 = load ptr, ptr %a68
  %ld121 = load ptr, ptr %a36
  %ld122 = load ptr, ptr %a98
  %ld123 = load i64, ptr %a105
  %call124 = call i64 @axm_fn_tensor_flat_offset(ptr %ld120, ptr %ld121, ptr %ld122, i64 %ld123)
  store i64 %call124, ptr %a125
  %ld126 = load ptr, ptr %a103
  %ld127 = load ptr, ptr %a9
  %ld128 = load i64, ptr %a125
  %call129 = call i64 @axm_int_to_index(i64 %ld128)
  %call130 = call i64 @axm_vec_at(ptr %ld127, i64 %call129)
  %cast131 = bitcast i64 %call130 to double
  %cast132 = bitcast double %cast131 to i64
  call void @axm_vec_push(ptr %ld126, i64 %cast132)
  %ld133 = load i64, ptr %a105
  %call134 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call135 = call i64 @axm_int_add(i64 %ld133, i64 %call134)
  store i64 %call135, ptr %a105
  br label %loop_header106
ifend114:
  %ld136 = load ptr, ptr %a111
  store ptr %ld136, ptr %a137
  br label %loop_exit138
loop_exit138:
  %ld139 = load ptr, ptr %a137
  store ptr %ld139, ptr %a18
  br label %ifend21
}


define internal ptr @axm_fn_tensor_f64_reshape(ptr %p0, ptr %p1) {
entry:
  %a195 = alloca ptr
  %a174 = alloca i64
  %a158 = alloca i64
  %a153 = alloca i64
  %a145 = alloca i64
  %a143 = alloca ptr
  %a135 = alloca ptr
  %a119 = alloca i1
  %a118 = alloca i64
  %a106 = alloca i64
  %a95 = alloca i64
  %a87 = alloca i64
  %a76 = alloca i64
  %a71 = alloca i64
  %a66 = alloca ptr
  %a63 = alloca ptr
  %a34 = alloca i64
  %a23 = alloca ptr
  %a15 = alloca i64
  %a13 = alloca i64
  %a11 = alloca i64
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call14, ptr %a15
  br label %loop_header16
loop_header16:
  %ld17 = load i64, ptr %a11
  %ld18 = load ptr, ptr %a2
  %call19 = call i64 @axm_vec_len(ptr %ld18)
  %call20 = call i64 @axm_int_from_i64(i64 %call19)
  %call21 = call i64 @axm_int_eq(i64 %ld17, i64 %call20)
  %cmp22 = icmp ne i64 %call21, 0
  br i1 %cmp22, label %then24, label %else25
then24:
  %ld27 = load i64, ptr %a13
  %ld28 = load i64, ptr %a15
  %call29 = call ptr @axm_tuple_new(i64 2)
  call void @axm_tuple_set(ptr %call29, i64 0, i64 %ld27)
  call void @axm_tuple_set(ptr %call29, i64 1, i64 %ld28)
  store ptr %call29, ptr %a23
  br label %ifend26
else25:
  %ld30 = load ptr, ptr %a2
  %ld31 = load i64, ptr %a11
  %call32 = call i64 @axm_int_to_index(i64 %ld31)
  %call33 = call i64 @axm_vec_at(ptr %ld30, i64 %call32)
  store i64 %call33, ptr %a34
  %ld35 = load i64, ptr %a34
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call37 = call i32 @axm_int_cmp(i64 %ld35, i64 %call36)
  %cmp38 = icmp eq i32 %call37, 0
  br i1 %cmp38, label %when_then39, label %when_end40
ifend26:
  %ld62 = load ptr, ptr %a23
  store ptr %ld62, ptr %a63
  br label %loop_exit64
when_then39:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_125)
  unreachable
when_end40:
  %ld41 = load i64, ptr %a34
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call43 = call i64 @axm_int_eq(i64 %ld41, i64 %call42)
  %cmp44 = icmp ne i64 %call43, 0
  br i1 %cmp44, label %then45, label %else46
then45:
  %ld48 = load i64, ptr %a11
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call50 = call i64 @axm_int_add(i64 %ld48, i64 %call49)
  %ld51 = load i64, ptr %a13
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call53 = call i64 @axm_int_add(i64 %ld51, i64 %call52)
  %ld54 = load i64, ptr %a15
  store i64 %call50, ptr %a11
  store i64 %call53, ptr %a13
  store i64 %ld54, ptr %a15
  br label %loop_header16
else46:
  %ld55 = load i64, ptr %a11
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call57 = call i64 @axm_int_add(i64 %ld55, i64 %call56)
  %ld58 = load i64, ptr %a13
  %ld59 = load i64, ptr %a15
  %ld60 = load i64, ptr %a34
  %call61 = call i64 @axm_int_mul(i64 %ld59, i64 %ld60)
  store i64 %call57, ptr %a11
  store i64 %ld58, ptr %a13
  store i64 %call61, ptr %a15
  br label %loop_header16
ifend47:
  unreachable
loop_exit64:
  %ld65 = load ptr, ptr %a63
  store ptr %ld65, ptr %a66
  %ld67 = load ptr, ptr %a66
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call69 = call i64 @axm_int_to_index(i64 %call68)
  %call70 = call i64 @axm_tuple_get(ptr %ld67, i64 0)
  store i64 %call70, ptr %a71
  %ld72 = load ptr, ptr %a66
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call74 = call i64 @axm_int_to_index(i64 %call73)
  %call75 = call i64 @axm_tuple_get(ptr %ld72, i64 1)
  store i64 %call75, ptr %a76
  %ld77 = load i64, ptr %a71
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call79 = call i32 @axm_int_cmp(i64 %ld77, i64 %call78)
  %cmp80 = icmp eq i32 %call79, 2
  br i1 %cmp80, label %when_then81, label %when_end82
when_then81:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_126)
  unreachable
when_end82:
  %ld83 = load i64, ptr %a71
  %call84 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call85 = call i64 @axm_int_eq(i64 %ld83, i64 %call84)
  %cmp86 = icmp ne i64 %call85, 0
  br i1 %cmp86, label %then88, label %else89
then88:
  %ld91 = load i64, ptr %a76
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call93 = call i64 @axm_int_eq(i64 %ld91, i64 %call92)
  %cmp94 = icmp ne i64 %call93, 0
  br i1 %cmp94, label %then96, label %else97
else89:
  %call116 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call116, ptr %a87
  br label %ifend90
ifend90:
  %ld117 = load i64, ptr %a87
  store i64 %ld117, ptr %a118
  %ld121 = load i64, ptr %a71
  %call122 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call123 = call i64 @axm_int_eq(i64 %ld121, i64 %call122)
  %cmp124 = icmp ne i64 %call123, 0
  br i1 %cmp124, label %logic_next125, label %logic_short126
then96:
  %call99 = call i64 @axm_int_from_str(ptr @axm_str_39)
  store i64 %call99, ptr %a95
  br label %ifend98
else97:
  %ld100 = load i64, ptr %a9
  %ld101 = load i64, ptr %a76
  %call102 = call i64 @axm_int_mod(i64 %ld100, i64 %ld101)
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call104 = call i64 @axm_int_eq(i64 %call102, i64 %call103)
  %cmp105 = icmp ne i64 %call104, 0
  br i1 %cmp105, label %then107, label %else108
ifend98:
  %ld115 = load i64, ptr %a95
  store i64 %ld115, ptr %a87
  br label %ifend90
then107:
  %ld110 = load i64, ptr %a9
  %ld111 = load i64, ptr %a76
  %call112 = call i64 @axm_int_div(i64 %ld110, i64 %ld111)
  store i64 %call112, ptr %a106
  br label %ifend109
else108:
  %call113 = call i64 @axm_int_from_str(ptr @axm_str_39)
  store i64 %call113, ptr %a106
  br label %ifend109
ifend109:
  %ld114 = load i64, ptr %a106
  store i64 %ld114, ptr %a95
  br label %ifend98
logic_end120:
  %ld131 = load i1, ptr %a119
  br i1 %ld131, label %when_then132, label %when_end133
logic_next125:
  %ld127 = load i64, ptr %a118
  %call128 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call129 = call i32 @axm_int_cmp(i64 %ld127, i64 %call128)
  %cmp130 = icmp eq i32 %call129, 0
  store i1 %cmp130, ptr %a119
  br label %logic_end120
logic_short126:
  store i1 false, ptr %a119
  br label %logic_end120
when_then132:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_127)
  unreachable
when_end133:
  %call134 = call ptr @axm_vec_new(i64 0)
  store ptr %call134, ptr %a135
  %call136 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld137 = load ptr, ptr %a2
  %call138 = call i64 @axm_vec_len(ptr %ld137)
  %call139 = call i64 @axm_int_from_i64(i64 %call138)
  %call140 = call i64 @axm_int_from_i64(i64 0)
  %call141 = call i64 @axm_int_from_i64(i64 1)
  %call142 = call ptr @axm_range(i64 %call136, i64 %call139, i64 %call141)
  store ptr %call142, ptr %a143
  %call144 = call i64 @axm_vec_len(ptr %call142)
  store i64 0, ptr %a145
  br label %iter_hdr146
iter_hdr146:
  %ld149 = load i64, ptr %a145
  %cmp150 = icmp slt i64 %ld149, %call144
  br i1 %cmp150, label %iter_body147, label %iter_exit148
iter_body147:
  %ld151 = load ptr, ptr %a143
  %call152 = call i64 @axm_vec_at(ptr %ld151, i64 %ld149)
  store i64 %call152, ptr %a153
  %ld154 = load ptr, ptr %a2
  %ld155 = load i64, ptr %a153
  %call156 = call i64 @axm_int_to_index(i64 %ld155)
  %call157 = call i64 @axm_vec_at(ptr %ld154, i64 %call156)
  store i64 %call157, ptr %a158
  %ld159 = load i64, ptr %a158
  %call160 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call161 = call i64 @axm_int_eq(i64 %ld159, i64 %call160)
  %cmp162 = icmp ne i64 %call161, 0
  br i1 %cmp162, label %then163, label %else164
iter_exit148:
  %ld172 = load ptr, ptr %a135
  %call173 = call i64 @axm_fn_tensor_shape_size(ptr %ld172)
  store i64 %call173, ptr %a174
  %ld175 = load i64, ptr %a174
  %ld176 = load i64, ptr %a9
  %call177 = call i64 @axm_int_eq(i64 %ld175, i64 %ld176)
  %cmp178 = icmp ne i64 %call177, 0
  %bin179 = xor i1 %cmp178, true
  br i1 %bin179, label %when_then180, label %when_end181
then163:
  %ld166 = load ptr, ptr %a135
  %ld167 = load i64, ptr %a118
  call void @axm_vec_push(ptr %ld166, i64 %ld167)
  br label %ifend165
else164:
  %ld168 = load ptr, ptr %a135
  %ld169 = load i64, ptr %a158
  call void @axm_vec_push(ptr %ld168, i64 %ld169)
  br label %ifend165
ifend165:
  %ld170 = load i64, ptr %a145
  %bin171 = add i64 %ld170, 1
  store i64 %bin171, ptr %a145
  br label %iter_hdr146
when_then180:
  %ld182 = load i64, ptr %a9
  %ld183 = load i64, ptr %a174
  %call184 = call ptr @axm_vec_new(i64 0)
  %call185 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call185, i64 %ld182)
  %call186 = call ptr @axm_sb_finish(ptr %call185)
  %cast187 = ptrtoint ptr %call186 to i64
  call void @axm_vec_push(ptr %call184, i64 %cast187)
  %call188 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call188, i64 %ld183)
  %call189 = call ptr @axm_sb_finish(ptr %call188)
  %cast190 = ptrtoint ptr %call189 to i64
  call void @axm_vec_push(ptr %call184, i64 %cast190)
  %call191 = call ptr @axm_fmt(ptr @axm_str_128, ptr %call184)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call191)
  unreachable
when_end181:
  %ld192 = load ptr, ptr %a1
  %call193 = call i64 @axm_tuple_get(ptr %ld192, i64 1)
  %cast194 = inttoptr i64 %call193 to ptr
  store ptr %cast194, ptr %a195
  %ld196 = load ptr, ptr %a135
  %ld197 = load ptr, ptr %a195
  %call198 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld199 = load ptr, ptr %a195
  %call200 = call i64 @axm_vec_len(ptr %ld199)
  %call201 = call i64 @axm_int_from_i64(i64 %call200)
  %call202 = call i64 @axm_int_to_index(i64 %call198)
  %call203 = call i64 @axm_int_to_index(i64 %call201)
  %call204 = call ptr @axm_vec_slice(ptr %ld197, i64 %call202, i64 %call203)
  %call205 = call ptr @axm_tuple_new(i64 2)
  %cast206 = ptrtoint ptr %ld196 to i64
  call void @axm_tuple_set(ptr %call205, i64 0, i64 %cast206)
  %cast207 = ptrtoint ptr %call204 to i64
  call void @axm_tuple_set(ptr %call205, i64 1, i64 %cast207)
  ret ptr %call205
}


define internal ptr @axm_fn_tensor_f64_slice(ptr %p0, ptr %p1, ptr %p2) {
entry:
  %a180 = alloca ptr
  %a168 = alloca i64
  %a152 = alloca ptr
  %a146 = alloca i64
  %a144 = alloca ptr
  %a142 = alloca i64
  %a139 = alloca ptr
  %a136 = alloca i64
  %a133 = alloca i64
  %a113 = alloca i64
  %a107 = alloca i64
  %a105 = alloca i64
  %a72 = alloca i1
  %a71 = alloca i64
  %a66 = alloca i64
  %a61 = alloca i64
  %a56 = alloca i64
  %a48 = alloca i64
  %a46 = alloca ptr
  %a40 = alloca ptr
  %a38 = alloca ptr
  %a36 = alloca ptr
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load ptr, ptr %a2
  %call17 = call i64 @axm_vec_len(ptr %ld16)
  %call18 = call i64 @axm_int_from_i64(i64 %call17)
  %ld19 = load i64, ptr %a15
  %call20 = call i64 @axm_int_eq(i64 %call18, i64 %ld19)
  %cmp21 = icmp ne i64 %call20, 0
  %bin22 = xor i1 %cmp21, true
  br i1 %bin22, label %when_then23, label %when_end24
when_then23:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_129)
  unreachable
when_end24:
  %ld25 = load ptr, ptr %a3
  %call26 = call i64 @axm_vec_len(ptr %ld25)
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  %ld28 = load i64, ptr %a15
  %call29 = call i64 @axm_int_eq(i64 %call27, i64 %ld28)
  %cmp30 = icmp ne i64 %call29, 0
  %bin31 = xor i1 %cmp30, true
  br i1 %bin31, label %when_then32, label %when_end33
when_then32:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_130)
  unreachable
when_end33:
  %ld34 = load ptr, ptr %a7
  %call35 = call ptr @axm_fn_tensor_shape_strides(ptr %ld34)
  store ptr %call35, ptr %a36
  %call37 = call ptr @axm_vec_new(i64 0)
  store ptr %call37, ptr %a38
  %call39 = call ptr @axm_vec_new(i64 0)
  store ptr %call39, ptr %a40
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld42 = load i64, ptr %a15
  %call43 = call i64 @axm_int_from_i64(i64 0)
  %call44 = call i64 @axm_int_from_i64(i64 1)
  %call45 = call ptr @axm_range(i64 %call41, i64 %ld42, i64 %call44)
  store ptr %call45, ptr %a46
  %call47 = call i64 @axm_vec_len(ptr %call45)
  store i64 0, ptr %a48
  br label %iter_hdr49
iter_hdr49:
  %ld52 = load i64, ptr %a48
  %cmp53 = icmp slt i64 %ld52, %call47
  br i1 %cmp53, label %iter_body50, label %iter_exit51
iter_body50:
  %ld54 = load ptr, ptr %a46
  %call55 = call i64 @axm_vec_at(ptr %ld54, i64 %ld52)
  store i64 %call55, ptr %a56
  %ld57 = load ptr, ptr %a2
  %ld58 = load i64, ptr %a56
  %call59 = call i64 @axm_int_to_index(i64 %ld58)
  %call60 = call i64 @axm_vec_at(ptr %ld57, i64 %call59)
  store i64 %call60, ptr %a61
  %ld62 = load ptr, ptr %a3
  %ld63 = load i64, ptr %a56
  %call64 = call i64 @axm_int_to_index(i64 %ld63)
  %call65 = call i64 @axm_vec_at(ptr %ld62, i64 %call64)
  store i64 %call65, ptr %a66
  %ld67 = load ptr, ptr %a7
  %ld68 = load i64, ptr %a56
  %call69 = call i64 @axm_int_to_index(i64 %ld68)
  %call70 = call i64 @axm_vec_at(ptr %ld67, i64 %call69)
  store i64 %call70, ptr %a71
  %ld74 = load i64, ptr %a61
  %call75 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call76 = call i32 @axm_int_cmp(i64 %ld74, i64 %call75)
  %cmp77 = icmp eq i32 %call76, 0
  br i1 %cmp77, label %logic_short79, label %logic_next78
iter_exit51:
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call104, ptr %a105
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call106, ptr %a107
  br label %loop_header108
logic_end73:
  %ld92 = load i1, ptr %a72
  br i1 %ld92, label %when_then93, label %when_end94
logic_next78:
  %ld80 = load i64, ptr %a66
  %call81 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call82 = call i32 @axm_int_cmp(i64 %ld80, i64 %call81)
  %cmp83 = icmp eq i32 %call82, 0
  br i1 %cmp83, label %logic_short85, label %logic_next84
logic_short79:
  store i1 true, ptr %a72
  br label %logic_end73
logic_next84:
  %ld86 = load i64, ptr %a61
  %ld87 = load i64, ptr %a66
  %call88 = call i64 @axm_int_add(i64 %ld86, i64 %ld87)
  %ld89 = load i64, ptr %a71
  %call90 = call i32 @axm_int_cmp(i64 %call88, i64 %ld89)
  %cmp91 = icmp eq i32 %call90, 2
  store i1 %cmp91, ptr %a72
  br label %logic_end73
logic_short85:
  store i1 true, ptr %a72
  br label %logic_end73
when_then93:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_131)
  unreachable
when_end94:
  %ld95 = load ptr, ptr %a38
  %ld96 = load i64, ptr %a66
  call void @axm_vec_push(ptr %ld95, i64 %ld96)
  %ld97 = load ptr, ptr %a40
  %ld98 = load ptr, ptr %a36
  %ld99 = load i64, ptr %a56
  %call100 = call i64 @axm_int_to_index(i64 %ld99)
  %call101 = call i64 @axm_vec_at(ptr %ld98, i64 %call100)
  call void @axm_vec_push(ptr %ld97, i64 %call101)
  %ld102 = load i64, ptr %a48
  %bin103 = add i64 %ld102, 1
  store i64 %bin103, ptr %a48
  br label %iter_hdr49
loop_header108:
  %ld109 = load i64, ptr %a105
  %ld110 = load i64, ptr %a15
  %call111 = call i64 @axm_int_eq(i64 %ld109, i64 %ld110)
  %cmp112 = icmp ne i64 %call111, 0
  br i1 %cmp112, label %then114, label %else115
then114:
  %ld117 = load i64, ptr %a107
  store i64 %ld117, ptr %a113
  br label %ifend116
else115:
  %ld118 = load i64, ptr %a105
  %call119 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call120 = call i64 @axm_int_add(i64 %ld118, i64 %call119)
  %ld121 = load i64, ptr %a107
  %ld122 = load ptr, ptr %a2
  %ld123 = load i64, ptr %a105
  %call124 = call i64 @axm_int_to_index(i64 %ld123)
  %call125 = call i64 @axm_vec_at(ptr %ld122, i64 %call124)
  %ld126 = load ptr, ptr %a36
  %ld127 = load i64, ptr %a105
  %call128 = call i64 @axm_int_to_index(i64 %ld127)
  %call129 = call i64 @axm_vec_at(ptr %ld126, i64 %call128)
  %call130 = call i64 @axm_int_mul(i64 %call125, i64 %call129)
  %call131 = call i64 @axm_int_add(i64 %ld121, i64 %call130)
  store i64 %call120, ptr %a105
  store i64 %call131, ptr %a107
  br label %loop_header108
ifend116:
  %ld132 = load i64, ptr %a113
  store i64 %ld132, ptr %a133
  br label %loop_exit134
loop_exit134:
  %ld135 = load i64, ptr %a133
  store i64 %ld135, ptr %a136
  %ld137 = load ptr, ptr %a38
  %call138 = call ptr @axm_fn_tensor_shape_strides(ptr %ld137)
  store ptr %call138, ptr %a139
  %ld140 = load ptr, ptr %a38
  %call141 = call i64 @axm_fn_tensor_shape_size(ptr %ld140)
  store i64 %call141, ptr %a142
  %call143 = call ptr @axm_vec_new(i64 0)
  store ptr %call143, ptr %a144
  %call145 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call145, ptr %a146
  br label %loop_header147
loop_header147:
  %ld148 = load i64, ptr %a146
  %ld149 = load i64, ptr %a142
  %call150 = call i64 @axm_int_eq(i64 %ld148, i64 %ld149)
  %cmp151 = icmp ne i64 %call150, 0
  br i1 %cmp151, label %then153, label %else154
then153:
  %ld156 = load ptr, ptr %a38
  %ld157 = load ptr, ptr %a144
  %call158 = call ptr @axm_tuple_new(i64 2)
  %cast159 = ptrtoint ptr %ld156 to i64
  call void @axm_tuple_set(ptr %call158, i64 0, i64 %cast159)
  %cast160 = ptrtoint ptr %ld157 to i64
  call void @axm_tuple_set(ptr %call158, i64 1, i64 %cast160)
  store ptr %call158, ptr %a152
  br label %ifend155
else154:
  %ld161 = load i64, ptr %a136
  %ld162 = load ptr, ptr %a40
  %ld163 = load ptr, ptr %a38
  %ld164 = load ptr, ptr %a139
  %ld165 = load i64, ptr %a146
  %call166 = call i64 @axm_fn_tensor_flat_offset(ptr %ld162, ptr %ld163, ptr %ld164, i64 %ld165)
  %call167 = call i64 @axm_int_add(i64 %ld161, i64 %call166)
  store i64 %call167, ptr %a168
  %ld169 = load ptr, ptr %a144
  %ld170 = load ptr, ptr %a11
  %ld171 = load i64, ptr %a168
  %call172 = call i64 @axm_int_to_index(i64 %ld171)
  %call173 = call i64 @axm_vec_at(ptr %ld170, i64 %call172)
  %cast174 = bitcast i64 %call173 to double
  %cast175 = bitcast double %cast174 to i64
  call void @axm_vec_push(ptr %ld169, i64 %cast175)
  %ld176 = load i64, ptr %a146
  %call177 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call178 = call i64 @axm_int_add(i64 %ld176, i64 %call177)
  store i64 %call178, ptr %a146
  br label %loop_header147
ifend155:
  %ld179 = load ptr, ptr %a152
  store ptr %ld179, ptr %a180
  br label %loop_exit181
loop_exit181:
  %ld182 = load ptr, ptr %a180
  ret ptr %ld182
}


define internal ptr @axm_fn_tensor_f64_row(ptr %p0, i64 %p1) {
entry:
  %a76 = alloca i64
  %a68 = alloca i64
  %a66 = alloca ptr
  %a56 = alloca ptr
  %a54 = alloca ptr
  %a52 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a21 = alloca i64
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load i64, ptr %a10
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call13 = call i64 @axm_int_eq(i64 %ld11, i64 %call12)
  %cmp14 = icmp ne i64 %call13, 0
  br i1 %cmp14, label %when_then15, label %when_end16
when_then15:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_132)
  unreachable
when_end16:
  %ld17 = load ptr, ptr %a6
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call19 = call i64 @axm_int_to_index(i64 %call18)
  %call20 = call i64 @axm_vec_at(ptr %ld17, i64 %call19)
  store i64 %call20, ptr %a21
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a21
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a21
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_133)
  unreachable
when_end50:
  %call51 = call ptr @axm_vec_new(i64 0)
  store ptr %call51, ptr %a52
  %call53 = call ptr @axm_vec_new(i64 0)
  store ptr %call53, ptr %a54
  %call55 = call ptr @axm_vec_new(i64 0)
  store ptr %call55, ptr %a56
  %ld57 = load ptr, ptr %a52
  %ld58 = load i64, ptr %a35
  call void @axm_vec_push(ptr %ld57, i64 %ld58)
  %ld59 = load ptr, ptr %a54
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_8)
  call void @axm_vec_push(ptr %ld59, i64 %call60)
  %call61 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld62 = load i64, ptr %a10
  %call63 = call i64 @axm_int_from_i64(i64 0)
  %call64 = call i64 @axm_int_from_i64(i64 1)
  %call65 = call ptr @axm_range(i64 %call61, i64 %ld62, i64 %call64)
  store ptr %call65, ptr %a66
  %call67 = call i64 @axm_vec_len(ptr %call65)
  store i64 0, ptr %a68
  br label %iter_hdr69
iter_hdr69:
  %ld72 = load i64, ptr %a68
  %cmp73 = icmp slt i64 %ld72, %call67
  br i1 %cmp73, label %iter_body70, label %iter_exit71
iter_body70:
  %ld74 = load ptr, ptr %a66
  %call75 = call i64 @axm_vec_at(ptr %ld74, i64 %ld72)
  store i64 %call75, ptr %a76
  %ld77 = load ptr, ptr %a52
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %ld77, i64 %call78)
  %ld79 = load ptr, ptr %a54
  %ld80 = load ptr, ptr %a6
  %ld81 = load i64, ptr %a76
  %call82 = call i64 @axm_int_to_index(i64 %ld81)
  %call83 = call i64 @axm_vec_at(ptr %ld80, i64 %call82)
  call void @axm_vec_push(ptr %ld79, i64 %call83)
  %ld84 = load ptr, ptr %a56
  %ld85 = load ptr, ptr %a6
  %ld86 = load i64, ptr %a76
  %call87 = call i64 @axm_int_to_index(i64 %ld86)
  %call88 = call i64 @axm_vec_at(ptr %ld85, i64 %call87)
  call void @axm_vec_push(ptr %ld84, i64 %call88)
  %ld89 = load i64, ptr %a68
  %bin90 = add i64 %ld89, 1
  store i64 %bin90, ptr %a68
  br label %iter_hdr69
iter_exit71:
  %ld91 = load ptr, ptr %a1
  %ld92 = load ptr, ptr %a52
  %ld93 = load ptr, ptr %a54
  %call94 = call ptr @axm_fn_tensor_f64_slice(ptr %ld91, ptr %ld92, ptr %ld93)
  %ld95 = load ptr, ptr %a56
  %call96 = call ptr @axm_fn_tensor_f64_reshape(ptr %call94, ptr %ld95)
  ret ptr %call96
}


define internal double @axm_fn_tensor_f64_at(ptr %p0, ptr %p1) {
entry:
  %a91 = alloca i64
  %a88 = alloca i64
  %a61 = alloca i1
  %a60 = alloca i64
  %a51 = alloca i64
  %a46 = alloca i64
  %a41 = alloca i64
  %a32 = alloca i64
  %a26 = alloca i64
  %a24 = alloca i64
  %a22 = alloca ptr
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a2
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_134)
  unreachable
when_end19:
  %ld20 = load ptr, ptr %a6
  %call21 = call ptr @axm_fn_tensor_shape_strides(ptr %ld20)
  store ptr %call21, ptr %a22
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call23, ptr %a24
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call25, ptr %a26
  br label %loop_header27
loop_header27:
  %ld28 = load i64, ptr %a24
  %ld29 = load i64, ptr %a10
  %call30 = call i64 @axm_int_eq(i64 %ld28, i64 %ld29)
  %cmp31 = icmp ne i64 %call30, 0
  br i1 %cmp31, label %then33, label %else34
then33:
  %ld36 = load i64, ptr %a26
  store i64 %ld36, ptr %a32
  br label %ifend35
else34:
  %ld37 = load ptr, ptr %a6
  %ld38 = load i64, ptr %a24
  %call39 = call i64 @axm_int_to_index(i64 %ld38)
  %call40 = call i64 @axm_vec_at(ptr %ld37, i64 %call39)
  store i64 %call40, ptr %a41
  %ld42 = load ptr, ptr %a2
  %ld43 = load i64, ptr %a24
  %call44 = call i64 @axm_int_to_index(i64 %ld43)
  %call45 = call i64 @axm_vec_at(ptr %ld42, i64 %call44)
  store i64 %call45, ptr %a46
  %ld47 = load i64, ptr %a46
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call49 = call i32 @axm_int_cmp(i64 %ld47, i64 %call48)
  %cmp50 = icmp eq i32 %call49, 0
  br i1 %cmp50, label %then52, label %else53
ifend35:
  %ld87 = load i64, ptr %a32
  store i64 %ld87, ptr %a88
  br label %loop_exit89
then52:
  %ld55 = load i64, ptr %a46
  %ld56 = load i64, ptr %a41
  %call57 = call i64 @axm_int_add(i64 %ld55, i64 %ld56)
  store i64 %call57, ptr %a51
  br label %ifend54
else53:
  %ld58 = load i64, ptr %a46
  store i64 %ld58, ptr %a51
  br label %ifend54
ifend54:
  %ld59 = load i64, ptr %a51
  store i64 %ld59, ptr %a60
  %ld63 = load i64, ptr %a60
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call65 = call i32 @axm_int_cmp(i64 %ld63, i64 %call64)
  %cmp66 = icmp eq i32 %call65, 0
  br i1 %cmp66, label %logic_short68, label %logic_next67
logic_end62:
  %ld73 = load i1, ptr %a61
  br i1 %ld73, label %when_then74, label %when_end75
logic_next67:
  %ld69 = load i64, ptr %a60
  %ld70 = load i64, ptr %a41
  %call71 = call i32 @axm_int_cmp(i64 %ld69, i64 %ld70)
  %cmp72 = icmp ne i32 %call71, 0
  store i1 %cmp72, ptr %a61
  br label %logic_end62
logic_short68:
  store i1 true, ptr %a61
  br label %logic_end62
when_then74:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_135)
  unreachable
when_end75:
  %ld76 = load i64, ptr %a24
  %call77 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call78 = call i64 @axm_int_add(i64 %ld76, i64 %call77)
  %ld79 = load i64, ptr %a26
  %ld80 = load i64, ptr %a60
  %ld81 = load ptr, ptr %a22
  %ld82 = load i64, ptr %a24
  %call83 = call i64 @axm_int_to_index(i64 %ld82)
  %call84 = call i64 @axm_vec_at(ptr %ld81, i64 %call83)
  %call85 = call i64 @axm_int_mul(i64 %ld80, i64 %call84)
  %call86 = call i64 @axm_int_add(i64 %ld79, i64 %call85)
  store i64 %call78, ptr %a24
  store i64 %call86, ptr %a26
  br label %loop_header27
loop_exit89:
  %ld90 = load i64, ptr %a88
  store i64 %ld90, ptr %a91
  %ld92 = load ptr, ptr %a1
  %call93 = call i64 @axm_tuple_get(ptr %ld92, i64 1)
  %cast94 = inttoptr i64 %call93 to ptr
  %ld95 = load i64, ptr %a91
  %call96 = call i64 @axm_int_to_index(i64 %ld95)
  %call97 = call i64 @axm_vec_at(ptr %cast94, i64 %call96)
  %cast98 = bitcast i64 %call97 to double
  ret double %cast98
}


define internal i64 @axm_fn_tensor_f64_flat_offset(ptr %p0, ptr %p1) {
entry:
  %a106 = alloca i64
  %a71 = alloca i1
  %a70 = alloca i64
  %a61 = alloca i64
  %a56 = alloca i64
  %a51 = alloca i64
  %a42 = alloca i64
  %a36 = alloca i64
  %a34 = alloca i64
  %a32 = alloca ptr
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a2
  %call12 = call i64 @axm_vec_len(ptr %ld11)
  %call13 = call i64 @axm_int_from_i64(i64 %call12)
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_eq(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  %bin17 = xor i1 %cmp16, true
  br i1 %bin17, label %when_then18, label %when_end19
when_then18:
  %call20 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_136)
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_5)
  %ld21 = load i64, ptr %a10
  %call22 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call22, i64 %ld21)
  %call23 = call ptr @axm_sb_finish(ptr %call22)
  call void @axm_sb_add_str(ptr %call20, ptr %call23)
  call void @axm_sb_add_str(ptr %call20, ptr @axm_str_5)
  %ld24 = load ptr, ptr %a2
  %call25 = call i64 @axm_vec_len(ptr %ld24)
  %call26 = call i64 @axm_int_from_i64(i64 %call25)
  %call27 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call27, i64 %call26)
  %call28 = call ptr @axm_sb_finish(ptr %call27)
  call void @axm_sb_add_str(ptr %call20, ptr %call28)
  %call29 = call ptr @axm_sb_finish(ptr %call20)
  call void @axm_trap_code(ptr @axm_str_6, ptr %call29)
  unreachable
when_end19:
  %ld30 = load ptr, ptr %a6
  %call31 = call ptr @axm_fn_tensor_shape_strides(ptr %ld30)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call33, ptr %a34
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call35, ptr %a36
  br label %loop_header37
loop_header37:
  %ld38 = load i64, ptr %a34
  %ld39 = load i64, ptr %a10
  %call40 = call i64 @axm_int_eq(i64 %ld38, i64 %ld39)
  %cmp41 = icmp ne i64 %call40, 0
  br i1 %cmp41, label %then43, label %else44
then43:
  %ld46 = load i64, ptr %a36
  store i64 %ld46, ptr %a42
  br label %ifend45
else44:
  %ld47 = load ptr, ptr %a6
  %ld48 = load i64, ptr %a34
  %call49 = call i64 @axm_int_to_index(i64 %ld48)
  %call50 = call i64 @axm_vec_at(ptr %ld47, i64 %call49)
  store i64 %call50, ptr %a51
  %ld52 = load ptr, ptr %a2
  %ld53 = load i64, ptr %a34
  %call54 = call i64 @axm_int_to_index(i64 %ld53)
  %call55 = call i64 @axm_vec_at(ptr %ld52, i64 %call54)
  store i64 %call55, ptr %a56
  %ld57 = load i64, ptr %a56
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call59 = call i32 @axm_int_cmp(i64 %ld57, i64 %call58)
  %cmp60 = icmp eq i32 %call59, 0
  br i1 %cmp60, label %then62, label %else63
ifend45:
  %ld105 = load i64, ptr %a42
  store i64 %ld105, ptr %a106
  br label %loop_exit107
then62:
  %ld65 = load i64, ptr %a56
  %ld66 = load i64, ptr %a51
  %call67 = call i64 @axm_int_add(i64 %ld65, i64 %ld66)
  store i64 %call67, ptr %a61
  br label %ifend64
else63:
  %ld68 = load i64, ptr %a56
  store i64 %ld68, ptr %a61
  br label %ifend64
ifend64:
  %ld69 = load i64, ptr %a61
  store i64 %ld69, ptr %a70
  %ld73 = load i64, ptr %a70
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call75 = call i32 @axm_int_cmp(i64 %ld73, i64 %call74)
  %cmp76 = icmp eq i32 %call75, 0
  br i1 %cmp76, label %logic_short78, label %logic_next77
logic_end72:
  %ld83 = load i1, ptr %a71
  br i1 %ld83, label %when_then84, label %when_end85
logic_next77:
  %ld79 = load i64, ptr %a70
  %ld80 = load i64, ptr %a51
  %call81 = call i32 @axm_int_cmp(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i32 %call81, 0
  store i1 %cmp82, ptr %a71
  br label %logic_end72
logic_short78:
  store i1 true, ptr %a71
  br label %logic_end72
when_then84:
  %call86 = call ptr @axm_sb_new()
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_137)
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_5)
  %ld87 = load i64, ptr %a56
  %call88 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call88, i64 %ld87)
  %call89 = call ptr @axm_sb_finish(ptr %call88)
  call void @axm_sb_add_str(ptr %call86, ptr %call89)
  call void @axm_sb_add_str(ptr %call86, ptr @axm_str_5)
  %ld90 = load i64, ptr %a51
  %call91 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call91, i64 %ld90)
  %call92 = call ptr @axm_sb_finish(ptr %call91)
  call void @axm_sb_add_str(ptr %call86, ptr %call92)
  %call93 = call ptr @axm_sb_finish(ptr %call86)
  call void @axm_trap_code(ptr @axm_str_53, ptr %call93)
  unreachable
when_end85:
  %ld94 = load i64, ptr %a34
  %call95 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call96 = call i64 @axm_int_add(i64 %ld94, i64 %call95)
  %ld97 = load i64, ptr %a36
  %ld98 = load i64, ptr %a70
  %ld99 = load ptr, ptr %a32
  %ld100 = load i64, ptr %a34
  %call101 = call i64 @axm_int_to_index(i64 %ld100)
  %call102 = call i64 @axm_vec_at(ptr %ld99, i64 %call101)
  %call103 = call i64 @axm_int_mul(i64 %ld98, i64 %call102)
  %call104 = call i64 @axm_int_add(i64 %ld97, i64 %call103)
  store i64 %call96, ptr %a34
  store i64 %call104, ptr %a36
  br label %loop_header37
loop_exit107:
  %ld108 = load i64, ptr %a106
  ret i64 %ld108
}


define internal void @axm_fn_tensor_f64_set_x0021(ptr %p0, ptr %p1, double %p2) {
entry:
  %a3 = alloca double
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store double %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_tuple_get(ptr %ld4, i64 1)
  %cast6 = inttoptr i64 %call5 to ptr
  %ld7 = load ptr, ptr %a1
  %ld8 = load ptr, ptr %a2
  %call9 = call i64 @axm_fn_tensor_f64_flat_offset(ptr %ld7, ptr %ld8)
  %call10 = call i64 @axm_int_to_index(i64 %call9)
  %ld11 = load double, ptr %a3
  %cast12 = bitcast double %ld11 to i64
  call void @axm_vec_set(ptr %cast6, i64 %call10, i64 %cast12)
  ret void
}


define internal void @axm_fn_tensor_f64_acc_x0021(ptr %p0, ptr %p1, double %p2) {
entry:
  %a7 = alloca i64
  %a3 = alloca double
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  store double %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load ptr, ptr %a2
  %call6 = call i64 @axm_fn_tensor_f64_flat_offset(ptr %ld4, ptr %ld5)
  store i64 %call6, ptr %a7
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_tuple_get(ptr %ld8, i64 1)
  %cast10 = inttoptr i64 %call9 to ptr
  %ld11 = load i64, ptr %a7
  %call12 = call i64 @axm_int_to_index(i64 %ld11)
  %ld13 = load ptr, ptr %a1
  %call14 = call i64 @axm_tuple_get(ptr %ld13, i64 1)
  %cast15 = inttoptr i64 %call14 to ptr
  %ld16 = load i64, ptr %a7
  %call17 = call i64 @axm_int_to_index(i64 %ld16)
  %call18 = call i64 @axm_vec_at(ptr %cast15, i64 %call17)
  %cast19 = bitcast i64 %call18 to double
  %ld20 = load double, ptr %a3
  %bin21 = fadd double %cast19, %ld20
  %cast22 = bitcast double %bin21 to i64
  call void @axm_vec_set(ptr %cast10, i64 %call12, i64 %cast22)
  ret void
}


define internal ptr @axm_fn_tensor_f64_concat(ptr %p0, ptr %p1, i64 %p2) {
entry:
  %a246 = alloca ptr
  %a210 = alloca double
  %a204 = alloca i64
  %a197 = alloca i64
  %a190 = alloca i64
  %a170 = alloca ptr
  %a164 = alloca i64
  %a162 = alloca ptr
  %a160 = alloca i64
  %a155 = alloca i64
  %a152 = alloca ptr
  %a149 = alloca ptr
  %a146 = alloca ptr
  %a124 = alloca i64
  %a96 = alloca i1
  %a95 = alloca i64
  %a87 = alloca i64
  %a85 = alloca ptr
  %a79 = alloca ptr
  %a53 = alloca i1
  %a52 = alloca i64
  %a43 = alloca i64
  %a23 = alloca i64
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
  %call22 = call i64 @axm_int_from_i64(i64 %call21)
  store i64 %call22, ptr %a23
  %ld24 = load i64, ptr %a23
  %ld25 = load ptr, ptr %a11
  %call26 = call i64 @axm_vec_len(ptr %ld25)
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  %call28 = call i64 @axm_int_eq(i64 %ld24, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  %bin30 = xor i1 %cmp29, true
  br i1 %bin30, label %when_then31, label %when_end32
when_then31:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_138)
  unreachable
when_end32:
  %ld33 = load i64, ptr %a23
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call35 = call i64 @axm_int_eq(i64 %ld33, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %when_then37, label %when_end38
when_then37:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_139)
  unreachable
when_end38:
  %ld39 = load i64, ptr %a3
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i32 @axm_int_cmp(i64 %ld39, i64 %call40)
  %cmp42 = icmp eq i32 %call41, 0
  br i1 %cmp42, label %then44, label %else45
then44:
  %ld47 = load i64, ptr %a3
  %ld48 = load i64, ptr %a23
  %call49 = call i64 @axm_int_add(i64 %ld47, i64 %ld48)
  store i64 %call49, ptr %a43
  br label %ifend46
else45:
  %ld50 = load i64, ptr %a3
  store i64 %ld50, ptr %a43
  br label %ifend46
ifend46:
  %ld51 = load i64, ptr %a43
  store i64 %ld51, ptr %a52
  %ld55 = load i64, ptr %a52
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call57 = call i32 @axm_int_cmp(i64 %ld55, i64 %call56)
  %cmp58 = icmp eq i32 %call57, 0
  br i1 %cmp58, label %logic_short60, label %logic_next59
logic_end54:
  %ld65 = load i1, ptr %a53
  br i1 %ld65, label %when_then66, label %when_end67
logic_next59:
  %ld61 = load i64, ptr %a52
  %ld62 = load i64, ptr %a23
  %call63 = call i32 @axm_int_cmp(i64 %ld61, i64 %ld62)
  %cmp64 = icmp ne i32 %call63, 0
  store i1 %cmp64, ptr %a53
  br label %logic_end54
logic_short60:
  store i1 true, ptr %a53
  br label %logic_end54
when_then66:
  %ld68 = load i64, ptr %a3
  %ld69 = load i64, ptr %a23
  %call70 = call ptr @axm_vec_new(i64 0)
  %call71 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call71, i64 %ld68)
  %call72 = call ptr @axm_sb_finish(ptr %call71)
  %cast73 = ptrtoint ptr %call72 to i64
  call void @axm_vec_push(ptr %call70, i64 %cast73)
  %call74 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call74, i64 %ld69)
  %call75 = call ptr @axm_sb_finish(ptr %call74)
  %cast76 = ptrtoint ptr %call75 to i64
  call void @axm_vec_push(ptr %call70, i64 %cast76)
  %call77 = call ptr @axm_fmt(ptr @axm_str_140, ptr %call70)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call77)
  unreachable
when_end67:
  %call78 = call ptr @axm_vec_new(i64 0)
  store ptr %call78, ptr %a79
  %call80 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld81 = load i64, ptr %a23
  %call82 = call i64 @axm_int_from_i64(i64 0)
  %call83 = call i64 @axm_int_from_i64(i64 1)
  %call84 = call ptr @axm_range(i64 %call80, i64 %ld81, i64 %call83)
  store ptr %call84, ptr %a85
  %call86 = call i64 @axm_vec_len(ptr %call84)
  store i64 0, ptr %a87
  br label %iter_hdr88
iter_hdr88:
  %ld91 = load i64, ptr %a87
  %cmp92 = icmp slt i64 %ld91, %call86
  br i1 %cmp92, label %iter_body89, label %iter_exit90
iter_body89:
  %ld93 = load ptr, ptr %a85
  %call94 = call i64 @axm_vec_at(ptr %ld93, i64 %ld91)
  store i64 %call94, ptr %a95
  %ld98 = load i64, ptr %a95
  %ld99 = load i64, ptr %a52
  %call100 = call i64 @axm_int_eq(i64 %ld98, i64 %ld99)
  %cmp101 = icmp ne i64 %call100, 0
  %bin102 = xor i1 %cmp101, true
  br i1 %bin102, label %logic_next103, label %logic_short104
iter_exit90:
  %ld144 = load ptr, ptr %a7
  %call145 = call ptr @axm_fn_tensor_shape_strides(ptr %ld144)
  store ptr %call145, ptr %a146
  %ld147 = load ptr, ptr %a11
  %call148 = call ptr @axm_fn_tensor_shape_strides(ptr %ld147)
  store ptr %call148, ptr %a149
  %ld150 = load ptr, ptr %a79
  %call151 = call ptr @axm_fn_tensor_shape_strides(ptr %ld150)
  store ptr %call151, ptr %a152
  %ld153 = load ptr, ptr %a79
  %call154 = call i64 @axm_fn_tensor_shape_size(ptr %ld153)
  store i64 %call154, ptr %a155
  %ld156 = load ptr, ptr %a7
  %ld157 = load i64, ptr %a52
  %call158 = call i64 @axm_int_to_index(i64 %ld157)
  %call159 = call i64 @axm_vec_at(ptr %ld156, i64 %call158)
  store i64 %call159, ptr %a160
  %call161 = call ptr @axm_vec_new(i64 0)
  store ptr %call161, ptr %a162
  %call163 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call163, ptr %a164
  br label %loop_header165
logic_end97:
  %ld116 = load i1, ptr %a96
  br i1 %ld116, label %when_then117, label %when_end118
logic_next103:
  %ld105 = load ptr, ptr %a7
  %ld106 = load i64, ptr %a95
  %call107 = call i64 @axm_int_to_index(i64 %ld106)
  %call108 = call i64 @axm_vec_at(ptr %ld105, i64 %call107)
  %ld109 = load ptr, ptr %a11
  %ld110 = load i64, ptr %a95
  %call111 = call i64 @axm_int_to_index(i64 %ld110)
  %call112 = call i64 @axm_vec_at(ptr %ld109, i64 %call111)
  %call113 = call i64 @axm_int_eq(i64 %call108, i64 %call112)
  %cmp114 = icmp ne i64 %call113, 0
  %bin115 = xor i1 %cmp114, true
  store i1 %bin115, ptr %a96
  br label %logic_end97
logic_short104:
  store i1 false, ptr %a96
  br label %logic_end97
when_then117:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_141)
  unreachable
when_end118:
  %ld119 = load ptr, ptr %a79
  %ld120 = load i64, ptr %a95
  %ld121 = load i64, ptr %a52
  %call122 = call i64 @axm_int_eq(i64 %ld120, i64 %ld121)
  %cmp123 = icmp ne i64 %call122, 0
  br i1 %cmp123, label %then125, label %else126
then125:
  %ld128 = load ptr, ptr %a7
  %ld129 = load i64, ptr %a95
  %call130 = call i64 @axm_int_to_index(i64 %ld129)
  %call131 = call i64 @axm_vec_at(ptr %ld128, i64 %call130)
  %ld132 = load ptr, ptr %a11
  %ld133 = load i64, ptr %a95
  %call134 = call i64 @axm_int_to_index(i64 %ld133)
  %call135 = call i64 @axm_vec_at(ptr %ld132, i64 %call134)
  %call136 = call i64 @axm_int_add(i64 %call131, i64 %call135)
  store i64 %call136, ptr %a124
  br label %ifend127
else126:
  %ld137 = load ptr, ptr %a7
  %ld138 = load i64, ptr %a95
  %call139 = call i64 @axm_int_to_index(i64 %ld138)
  %call140 = call i64 @axm_vec_at(ptr %ld137, i64 %call139)
  store i64 %call140, ptr %a124
  br label %ifend127
ifend127:
  %ld141 = load i64, ptr %a124
  call void @axm_vec_push(ptr %ld119, i64 %ld141)
  %ld142 = load i64, ptr %a87
  %bin143 = add i64 %ld142, 1
  store i64 %bin143, ptr %a87
  br label %iter_hdr88
loop_header165:
  %ld166 = load i64, ptr %a164
  %ld167 = load i64, ptr %a155
  %call168 = call i64 @axm_int_eq(i64 %ld166, i64 %ld167)
  %cmp169 = icmp ne i64 %call168, 0
  br i1 %cmp169, label %then171, label %else172
then171:
  %ld174 = load ptr, ptr %a79
  %ld175 = load ptr, ptr %a162
  %call176 = call ptr @axm_tuple_new(i64 2)
  %cast177 = ptrtoint ptr %ld174 to i64
  call void @axm_tuple_set(ptr %call176, i64 0, i64 %cast177)
  %cast178 = ptrtoint ptr %ld175 to i64
  call void @axm_tuple_set(ptr %call176, i64 1, i64 %cast178)
  store ptr %call176, ptr %a170
  br label %ifend173
else172:
  %ld179 = load i64, ptr %a164
  %ld180 = load ptr, ptr %a152
  %ld181 = load i64, ptr %a52
  %call182 = call i64 @axm_int_to_index(i64 %ld181)
  %call183 = call i64 @axm_vec_at(ptr %ld180, i64 %call182)
  %call184 = call i64 @axm_int_div(i64 %ld179, i64 %call183)
  %ld185 = load ptr, ptr %a79
  %ld186 = load i64, ptr %a52
  %call187 = call i64 @axm_int_to_index(i64 %ld186)
  %call188 = call i64 @axm_vec_at(ptr %ld185, i64 %call187)
  %call189 = call i64 @axm_int_mod(i64 %call184, i64 %call188)
  store i64 %call189, ptr %a190
  %ld191 = load ptr, ptr %a146
  %ld192 = load ptr, ptr %a79
  %ld193 = load ptr, ptr %a152
  %ld194 = load i64, ptr %a164
  %ld195 = load i64, ptr %a52
  %call196 = call i64 @axm_fn_tensor_concat_base(ptr %ld191, ptr %ld192, ptr %ld193, i64 %ld194, i64 %ld195)
  store i64 %call196, ptr %a197
  %ld198 = load ptr, ptr %a149
  %ld199 = load ptr, ptr %a79
  %ld200 = load ptr, ptr %a152
  %ld201 = load i64, ptr %a164
  %ld202 = load i64, ptr %a52
  %call203 = call i64 @axm_fn_tensor_concat_base(ptr %ld198, ptr %ld199, ptr %ld200, i64 %ld201, i64 %ld202)
  store i64 %call203, ptr %a204
  %ld205 = load ptr, ptr %a162
  %ld206 = load i64, ptr %a190
  %ld207 = load i64, ptr %a160
  %call208 = call i32 @axm_int_cmp(i64 %ld206, i64 %ld207)
  %cmp209 = icmp eq i32 %call208, 0
  br i1 %cmp209, label %then211, label %else212
ifend173:
  %ld245 = load ptr, ptr %a170
  store ptr %ld245, ptr %a246
  br label %loop_exit247
then211:
  %ld214 = load ptr, ptr %a15
  %ld215 = load i64, ptr %a197
  %ld216 = load i64, ptr %a190
  %ld217 = load ptr, ptr %a146
  %ld218 = load i64, ptr %a52
  %call219 = call i64 @axm_int_to_index(i64 %ld218)
  %call220 = call i64 @axm_vec_at(ptr %ld217, i64 %call219)
  %call221 = call i64 @axm_int_mul(i64 %ld216, i64 %call220)
  %call222 = call i64 @axm_int_add(i64 %ld215, i64 %call221)
  %call223 = call i64 @axm_int_to_index(i64 %call222)
  %call224 = call i64 @axm_vec_at(ptr %ld214, i64 %call223)
  %cast225 = bitcast i64 %call224 to double
  store double %cast225, ptr %a210
  br label %ifend213
else212:
  %ld226 = load ptr, ptr %a19
  %ld227 = load i64, ptr %a204
  %ld228 = load i64, ptr %a190
  %ld229 = load i64, ptr %a160
  %call230 = call i64 @axm_int_sub(i64 %ld228, i64 %ld229)
  %ld231 = load ptr, ptr %a149
  %ld232 = load i64, ptr %a52
  %call233 = call i64 @axm_int_to_index(i64 %ld232)
  %call234 = call i64 @axm_vec_at(ptr %ld231, i64 %call233)
  %call235 = call i64 @axm_int_mul(i64 %call230, i64 %call234)
  %call236 = call i64 @axm_int_add(i64 %ld227, i64 %call235)
  %call237 = call i64 @axm_int_to_index(i64 %call236)
  %call238 = call i64 @axm_vec_at(ptr %ld226, i64 %call237)
  %cast239 = bitcast i64 %call238 to double
  store double %cast239, ptr %a210
  br label %ifend213
ifend213:
  %ld240 = load double, ptr %a210
  %cast241 = bitcast double %ld240 to i64
  call void @axm_vec_push(ptr %ld205, i64 %cast241)
  %ld242 = load i64, ptr %a164
  %call243 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call244 = call i64 @axm_int_add(i64 %ld242, i64 %call243)
  store i64 %call244, ptr %a164
  br label %loop_header165
loop_exit247:
  %ld248 = load ptr, ptr %a246
  ret ptr %ld248
}


define internal i1 @axm_fn_tensor_f64_all_equal(ptr %p0, ptr %p1) {
entry:
  %a75 = alloca i1
  %a66 = alloca i1
  %a47 = alloca i1
  %a41 = alloca i64
  %a36 = alloca i1
  %a28 = alloca i64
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
  %call27 = call i64 @axm_int_from_i64(i64 %call26)
  store i64 %call27, ptr %a28
  %ld29 = load i64, ptr %a28
  %ld30 = load ptr, ptr %a22
  %call31 = call i64 @axm_vec_len(ptr %ld30)
  %call32 = call i64 @axm_int_from_i64(i64 %call31)
  %call33 = call i64 @axm_int_eq(i64 %ld29, i64 %call32)
  %cmp34 = icmp ne i64 %call33, 0
  %bin35 = xor i1 %cmp34, true
  br i1 %bin35, label %then37, label %else38
ifend14:
  %ld79 = load i1, ptr %a11
  ret i1 %ld79
then37:
  store i1 false, ptr %a36
  br label %ifend39
else38:
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call40, ptr %a41
  br label %loop_header42
ifend39:
  %ld78 = load i1, ptr %a36
  store i1 %ld78, ptr %a11
  br label %ifend14
loop_header42:
  %ld43 = load i64, ptr %a41
  %ld44 = load i64, ptr %a28
  %call45 = call i64 @axm_int_eq(i64 %ld43, i64 %ld44)
  %cmp46 = icmp ne i64 %call45, 0
  br i1 %cmp46, label %then48, label %else49
then48:
  store i1 true, ptr %a47
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a18
  %ld52 = load i64, ptr %a41
  %call53 = call i64 @axm_int_to_index(i64 %ld52)
  %call54 = call i64 @axm_vec_at(ptr %ld51, i64 %call53)
  %cast55 = bitcast i64 %call54 to double
  %ld56 = load ptr, ptr %a22
  %ld57 = load i64, ptr %a41
  %call58 = call i64 @axm_int_to_index(i64 %ld57)
  %call59 = call i64 @axm_vec_at(ptr %ld56, i64 %call58)
  %cast60 = bitcast i64 %call59 to double
  %cast61 = bitcast double %cast55 to i64
  %cast62 = bitcast double %cast60 to i64
  %cast63 = bitcast i64 %cast61 to double
  %cast64 = bitcast i64 %cast62 to double
  %cmp65 = fcmp oeq double %cast63, %cast64
  br i1 %cmp65, label %then67, label %else68
ifend50:
  %ld74 = load i1, ptr %a47
  store i1 %ld74, ptr %a75
  br label %loop_exit76
then67:
  %ld70 = load i64, ptr %a41
  %call71 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call72 = call i64 @axm_int_add(i64 %ld70, i64 %call71)
  store i64 %call72, ptr %a41
  br label %loop_header42
else68:
  store i1 false, ptr %a66
  br label %ifend69
ifend69:
  %ld73 = load i1, ptr %a66
  store i1 %ld73, ptr %a47
  br label %ifend50
loop_exit76:
  %ld77 = load i1, ptr %a75
  store i1 %ld77, ptr %a36
  br label %ifend39
}


define internal i1 @axm_fn_tensor_f64_all_close(ptr %p0, ptr %p1, double %p2, double %p3) {
entry:
  %a89 = alloca i1
  %a80 = alloca i1
  %a64 = alloca double
  %a58 = alloca double
  %a49 = alloca i1
  %a43 = alloca i64
  %a38 = alloca i1
  %a30 = alloca i64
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
  %call29 = call i64 @axm_int_from_i64(i64 %call28)
  store i64 %call29, ptr %a30
  %ld31 = load i64, ptr %a30
  %ld32 = load ptr, ptr %a24
  %call33 = call i64 @axm_vec_len(ptr %ld32)
  %call34 = call i64 @axm_int_from_i64(i64 %call33)
  %call35 = call i64 @axm_int_eq(i64 %ld31, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  br i1 %bin37, label %then39, label %else40
ifend16:
  %ld93 = load i1, ptr %a13
  ret i1 %ld93
then39:
  store i1 false, ptr %a38
  br label %ifend41
else40:
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call42, ptr %a43
  br label %loop_header44
ifend41:
  %ld92 = load i1, ptr %a38
  store i1 %ld92, ptr %a13
  br label %ifend16
loop_header44:
  %ld45 = load i64, ptr %a43
  %ld46 = load i64, ptr %a30
  %call47 = call i64 @axm_int_eq(i64 %ld45, i64 %ld46)
  %cmp48 = icmp ne i64 %call47, 0
  br i1 %cmp48, label %then50, label %else51
then50:
  store i1 true, ptr %a49
  br label %ifend52
else51:
  %ld53 = load ptr, ptr %a20
  %ld54 = load i64, ptr %a43
  %call55 = call i64 @axm_int_to_index(i64 %ld54)
  %call56 = call i64 @axm_vec_at(ptr %ld53, i64 %call55)
  %cast57 = bitcast i64 %call56 to double
  store double %cast57, ptr %a58
  %ld59 = load ptr, ptr %a24
  %ld60 = load i64, ptr %a43
  %call61 = call i64 @axm_int_to_index(i64 %ld60)
  %call62 = call i64 @axm_vec_at(ptr %ld59, i64 %call61)
  %cast63 = bitcast i64 %call62 to double
  store double %cast63, ptr %a64
  %ld65 = load double, ptr %a58
  %ld66 = load double, ptr %a64
  %bin67 = fsub double %ld65, %ld66
  %cmp68 = fcmp olt double %bin67, 0.0
  %bin69 = fsub double 0.0, %bin67
  %sel70 = select i1 %cmp68, double %bin69, double %bin67
  %ld71 = load double, ptr %a4
  %ld72 = load double, ptr %a3
  %ld73 = load double, ptr %a64
  %cmp74 = fcmp olt double %ld73, 0.0
  %bin75 = fsub double 0.0, %ld73
  %sel76 = select i1 %cmp74, double %bin75, double %ld73
  %bin77 = fmul double %ld72, %sel76
  %bin78 = fadd double %ld71, %bin77
  %cmp79 = fcmp ole double %sel70, %bin78
  br i1 %cmp79, label %then81, label %else82
ifend52:
  %ld88 = load i1, ptr %a49
  store i1 %ld88, ptr %a89
  br label %loop_exit90
then81:
  %ld84 = load i64, ptr %a43
  %call85 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call86 = call i64 @axm_int_add(i64 %ld84, i64 %call85)
  store i64 %call86, ptr %a43
  br label %loop_header44
else82:
  store i1 false, ptr %a80
  br label %ifend83
ifend83:
  %ld87 = load i1, ptr %a80
  store i1 %ld87, ptr %a49
  br label %ifend52
loop_exit90:
  %ld91 = load i1, ptr %a89
  store i1 %ld91, ptr %a38
  br label %ifend41
}


define internal ptr @axm_fn_tensor_f64_to_f32(ptr %p0) {
entry:
  %a46 = alloca ptr
  %a36 = alloca double
  %a19 = alloca ptr
  %a13 = alloca i64
  %a11 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call ptr @axm_vec_new(i64 0)
  store ptr %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  br label %loop_header14
loop_header14:
  %ld15 = load i64, ptr %a13
  %ld16 = load i64, ptr %a9
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %ld16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  %ld23 = load ptr, ptr %a1
  %call24 = call i64 @axm_tuple_get(ptr %ld23, i64 0)
  %cast25 = inttoptr i64 %call24 to ptr
  %call26 = call ptr @axm_fn_tensor_shape_copy(ptr %cast25)
  %ld27 = load ptr, ptr %a11
  %call28 = call ptr @axm_tuple_new(i64 2)
  %cast29 = ptrtoint ptr %call26 to i64
  call void @axm_tuple_set(ptr %call28, i64 0, i64 %cast29)
  %cast30 = ptrtoint ptr %ld27 to i64
  call void @axm_tuple_set(ptr %call28, i64 1, i64 %cast30)
  store ptr %call28, ptr %a19
  br label %ifend22
else21:
  %ld31 = load ptr, ptr %a5
  %ld32 = load i64, ptr %a13
  %call33 = call i64 @axm_int_to_index(i64 %ld32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = bitcast i64 %call34 to double
  store double %cast35, ptr %a36
  %ld37 = load ptr, ptr %a11
  %ld38 = load double, ptr %a36
  %cast39 = fptrunc double %ld38 to float
  %cast40 = bitcast float %cast39 to i32
  %cast41 = zext i32 %cast40 to i64
  call void @axm_vec_push(ptr %ld37, i64 %cast41)
  %ld42 = load i64, ptr %a13
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_add(i64 %ld42, i64 %call43)
  store i64 %call44, ptr %a13
  br label %loop_header14
ifend22:
  %ld45 = load ptr, ptr %a19
  store ptr %ld45, ptr %a46
  br label %loop_exit47
loop_exit47:
  %ld48 = load ptr, ptr %a46
  ret ptr %ld48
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
  %call6 = call i64 @axm_int_from_i64(i64 %call5)
  ret i64 %call6
}


define internal i64 @axm_fn_tensor_f64_size(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  %call5 = call i64 @axm_vec_len(ptr %cast4)
  %call6 = call i64 @axm_int_from_i64(i64 %call5)
  ret i64 %call6
}


define internal ptr @axm_fn_tensor_f64_dtype(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  ret ptr @axm_str_142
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
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld8 = load ptr, ptr %a5
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_to_index(i64 %call7)
  %call12 = call i64 @axm_int_to_index(i64 %call10)
  %call13 = call ptr @axm_vec_slice(ptr %ld6, i64 %call11, i64 %call12)
  ret ptr %call13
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
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call10 = call i64 @axm_int_eq(i64 %call8, i64 %call9)
  %cmp11 = icmp ne i64 %call10, 0
  %bin12 = xor i1 %cmp11, true
  br i1 %bin12, label %when_then13, label %when_end14
when_then13:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_143)
  unreachable
when_end14:
  %ld15 = load ptr, ptr %a5
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call17 = call i64 @axm_int_to_index(i64 %call16)
  %call18 = call i64 @axm_vec_at(ptr %ld15, i64 %call17)
  %cast19 = bitcast i64 %call18 to double
  ret double %cast19
}


define internal ptr @axm_fn_tensor_f64_add(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f64_sub(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call6 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f64_mul(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call6 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f64_div(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call6 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f64_maximum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call6 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f64_minimum(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call6 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f64_pow(ptr %p0, ptr %p1) {
entry:
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load ptr, ptr %a2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call6 = call ptr @axm_fn_tensor_f64_binary(ptr %ld3, ptr %ld4, i64 %call5)
  ret ptr %call6
}


define internal ptr @axm_fn_tensor_f64_neg(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_abs(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_sqrt(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_exp(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_log(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_sin(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_cos(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_61)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_square(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_62)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_reciprocal(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_relu(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_sigmoid(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
}


define internal ptr @axm_fn_tensor_f64_tanh(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call4 = call ptr @axm_fn_tensor_f64_unary(ptr %ld2, i64 %call3)
  ret ptr %call4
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


define internal ptr @axm_fn_tensor_f64_reduce_sum(ptr %p0) {
entry:
  %a56 = alloca double
  %a40 = alloca double
  %a34 = alloca double
  %a33 = alloca i64
  %a20 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %logic_next16, label %logic_short17
logic_end11:
  %ld19 = load i1, ptr %a10
  br i1 %ld19, label %then21, label %else22
logic_next16:
  %call18 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call18, ptr %a10
  br label %logic_end11
logic_short17:
  store i1 false, ptr %a10
  br label %logic_end11
then21:
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld25 = load ptr, ptr %a5
  %call26 = call ptr @axm_fn_cuda_f64_reduce(i64 %call24, ptr %ld25)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_to_index(i64 %call27)
  %call29 = call i64 @axm_vec_at(ptr %call26, i64 %call28)
  %cast30 = bitcast i64 %call29 to double
  %call31 = call ptr @axm_fn_tensor_f64_scalar(double %cast30)
  store ptr %call31, ptr %a20
  br label %ifend23
else22:
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call32, ptr %a33
  store double 0.0, ptr %a34
  br label %loop_header35
ifend23:
  %ld60 = load ptr, ptr %a20
  ret ptr %ld60
loop_header35:
  %ld36 = load i64, ptr %a33
  %ld37 = load i64, ptr %a9
  %call38 = call i64 @axm_int_eq(i64 %ld36, i64 %ld37)
  %cmp39 = icmp ne i64 %call38, 0
  br i1 %cmp39, label %then41, label %else42
then41:
  %ld44 = load double, ptr %a34
  store double %ld44, ptr %a40
  br label %ifend43
else42:
  %ld45 = load i64, ptr %a33
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call47 = call i64 @axm_int_add(i64 %ld45, i64 %call46)
  %ld48 = load double, ptr %a34
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a33
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = bitcast i64 %call52 to double
  %bin54 = fadd double %ld48, %cast53
  store i64 %call47, ptr %a33
  store double %bin54, ptr %a34
  br label %loop_header35
ifend43:
  %ld55 = load double, ptr %a40
  store double %ld55, ptr %a56
  br label %loop_exit57
loop_exit57:
  %ld58 = load double, ptr %a56
  %call59 = call ptr @axm_fn_tensor_f64_scalar(double %ld58)
  store ptr %call59, ptr %a20
  br label %ifend23
}


define internal ptr @axm_fn_tensor_f64_reduce_prod(ptr %p0) {
entry:
  %a56 = alloca double
  %a40 = alloca double
  %a34 = alloca double
  %a33 = alloca i64
  %a20 = alloca ptr
  %a10 = alloca i1
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld12 = load i64, ptr %a9
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %logic_next16, label %logic_short17
logic_end11:
  %ld19 = load i1, ptr %a10
  br i1 %ld19, label %then21, label %else22
logic_next16:
  %call18 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call18, ptr %a10
  br label %logic_end11
logic_short17:
  store i1 false, ptr %a10
  br label %logic_end11
then21:
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld25 = load ptr, ptr %a5
  %call26 = call ptr @axm_fn_cuda_f64_reduce(i64 %call24, ptr %ld25)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_to_index(i64 %call27)
  %call29 = call i64 @axm_vec_at(ptr %call26, i64 %call28)
  %cast30 = bitcast i64 %call29 to double
  %call31 = call ptr @axm_fn_tensor_f64_scalar(double %cast30)
  store ptr %call31, ptr %a20
  br label %ifend23
else22:
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call32, ptr %a33
  store double 1.0, ptr %a34
  br label %loop_header35
ifend23:
  %ld60 = load ptr, ptr %a20
  ret ptr %ld60
loop_header35:
  %ld36 = load i64, ptr %a33
  %ld37 = load i64, ptr %a9
  %call38 = call i64 @axm_int_eq(i64 %ld36, i64 %ld37)
  %cmp39 = icmp ne i64 %call38, 0
  br i1 %cmp39, label %then41, label %else42
then41:
  %ld44 = load double, ptr %a34
  store double %ld44, ptr %a40
  br label %ifend43
else42:
  %ld45 = load i64, ptr %a33
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call47 = call i64 @axm_int_add(i64 %ld45, i64 %call46)
  %ld48 = load double, ptr %a34
  %ld49 = load ptr, ptr %a5
  %ld50 = load i64, ptr %a33
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  %cast53 = bitcast i64 %call52 to double
  %bin54 = fmul double %ld48, %cast53
  store i64 %call47, ptr %a33
  store double %bin54, ptr %a34
  br label %loop_header35
ifend43:
  %ld55 = load double, ptr %a40
  store double %ld55, ptr %a56
  br label %loop_exit57
loop_exit57:
  %ld58 = load double, ptr %a56
  %call59 = call ptr @axm_fn_tensor_f64_scalar(double %ld58)
  store ptr %call59, ptr %a20
  br label %ifend23
}


define internal ptr @axm_fn_tensor_f64_reduce_mean(ptr %p0) {
entry:
  %a56 = alloca double
  %a53 = alloca double
  %a37 = alloca double
  %a31 = alloca double
  %a30 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_144)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f64_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = bitcast i64 %call26 to double
  %call28 = call ptr @axm_fn_tensor_f64_scalar(double %cast27)
  store ptr %call28, ptr %a17
  br label %ifend20
else19:
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call29, ptr %a30
  store double 0.0, ptr %a31
  br label %loop_header32
ifend20:
  %ld62 = load ptr, ptr %a17
  ret ptr %ld62
loop_header32:
  %ld33 = load i64, ptr %a30
  %ld34 = load i64, ptr %a9
  %call35 = call i64 @axm_int_eq(i64 %ld33, i64 %ld34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %then38, label %else39
then38:
  %ld41 = load double, ptr %a31
  store double %ld41, ptr %a37
  br label %ifend40
else39:
  %ld42 = load i64, ptr %a30
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_add(i64 %ld42, i64 %call43)
  %ld45 = load double, ptr %a31
  %ld46 = load ptr, ptr %a5
  %ld47 = load i64, ptr %a30
  %call48 = call i64 @axm_int_to_index(i64 %ld47)
  %call49 = call i64 @axm_vec_at(ptr %ld46, i64 %call48)
  %cast50 = bitcast i64 %call49 to double
  %bin51 = fadd double %ld45, %cast50
  store i64 %call44, ptr %a30
  store double %bin51, ptr %a31
  br label %loop_header32
ifend40:
  %ld52 = load double, ptr %a37
  store double %ld52, ptr %a53
  br label %loop_exit54
loop_exit54:
  %ld55 = load double, ptr %a53
  store double %ld55, ptr %a56
  %ld57 = load double, ptr %a56
  %ld58 = load i64, ptr %a9
  %call59 = call double @axm_int_to_f64(i64 %ld58)
  %bin60 = fdiv double %ld57, %call59
  %call61 = call ptr @axm_fn_tensor_f64_scalar(double %bin60)
  store ptr %call61, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f64_reduce_max(ptr %p0) {
entry:
  %a67 = alloca double
  %a59 = alloca double
  %a52 = alloca double
  %a42 = alloca double
  %a36 = alloca double
  %a30 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_145)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f64_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = bitcast i64 %call26 to double
  %call28 = call ptr @axm_fn_tensor_f64_scalar(double %cast27)
  store ptr %call28, ptr %a17
  br label %ifend20
else19:
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a5
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call33 = call i64 @axm_int_to_index(i64 %call32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = bitcast i64 %call34 to double
  store double %cast35, ptr %a36
  br label %loop_header37
ifend20:
  %ld71 = load ptr, ptr %a17
  ret ptr %ld71
loop_header37:
  %ld38 = load i64, ptr %a30
  %ld39 = load i64, ptr %a9
  %call40 = call i64 @axm_int_eq(i64 %ld38, i64 %ld39)
  %cmp41 = icmp ne i64 %call40, 0
  br i1 %cmp41, label %then43, label %else44
then43:
  %ld46 = load double, ptr %a36
  store double %ld46, ptr %a42
  br label %ifend45
else44:
  %ld47 = load ptr, ptr %a5
  %ld48 = load i64, ptr %a30
  %call49 = call i64 @axm_int_to_index(i64 %ld48)
  %call50 = call i64 @axm_vec_at(ptr %ld47, i64 %call49)
  %cast51 = bitcast i64 %call50 to double
  store double %cast51, ptr %a52
  %ld53 = load i64, ptr %a30
  %call54 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call55 = call i64 @axm_int_add(i64 %ld53, i64 %call54)
  %ld56 = load double, ptr %a52
  %ld57 = load double, ptr %a36
  %cmp58 = fcmp ogt double %ld56, %ld57
  br i1 %cmp58, label %then60, label %else61
ifend45:
  %ld66 = load double, ptr %a42
  store double %ld66, ptr %a67
  br label %loop_exit68
then60:
  %ld63 = load double, ptr %a52
  store double %ld63, ptr %a59
  br label %ifend62
else61:
  %ld64 = load double, ptr %a36
  store double %ld64, ptr %a59
  br label %ifend62
ifend62:
  %ld65 = load double, ptr %a59
  store i64 %call55, ptr %a30
  store double %ld65, ptr %a36
  br label %loop_header37
loop_exit68:
  %ld69 = load double, ptr %a67
  %call70 = call ptr @axm_fn_tensor_f64_scalar(double %ld69)
  store ptr %call70, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f64_reduce_min(ptr %p0) {
entry:
  %a67 = alloca double
  %a59 = alloca double
  %a52 = alloca double
  %a42 = alloca double
  %a36 = alloca double
  %a30 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
  %a5 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_tuple_get(ptr %ld2, i64 1)
  %cast4 = inttoptr i64 %call3 to ptr
  store ptr %cast4, ptr %a5
  %ld6 = load ptr, ptr %a5
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %ld10 = load i64, ptr %a9
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %when_then14, label %when_end15
when_then14:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_146)
  unreachable
when_end15:
  %call16 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call16, label %then18, label %else19
then18:
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %ld22 = load ptr, ptr %a5
  %call23 = call ptr @axm_fn_cuda_f64_reduce(i64 %call21, ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_to_index(i64 %call24)
  %call26 = call i64 @axm_vec_at(ptr %call23, i64 %call25)
  %cast27 = bitcast i64 %call26 to double
  %call28 = call ptr @axm_fn_tensor_f64_scalar(double %cast27)
  store ptr %call28, ptr %a17
  br label %ifend20
else19:
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a5
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call33 = call i64 @axm_int_to_index(i64 %call32)
  %call34 = call i64 @axm_vec_at(ptr %ld31, i64 %call33)
  %cast35 = bitcast i64 %call34 to double
  store double %cast35, ptr %a36
  br label %loop_header37
ifend20:
  %ld71 = load ptr, ptr %a17
  ret ptr %ld71
loop_header37:
  %ld38 = load i64, ptr %a30
  %ld39 = load i64, ptr %a9
  %call40 = call i64 @axm_int_eq(i64 %ld38, i64 %ld39)
  %cmp41 = icmp ne i64 %call40, 0
  br i1 %cmp41, label %then43, label %else44
then43:
  %ld46 = load double, ptr %a36
  store double %ld46, ptr %a42
  br label %ifend45
else44:
  %ld47 = load ptr, ptr %a5
  %ld48 = load i64, ptr %a30
  %call49 = call i64 @axm_int_to_index(i64 %ld48)
  %call50 = call i64 @axm_vec_at(ptr %ld47, i64 %call49)
  %cast51 = bitcast i64 %call50 to double
  store double %cast51, ptr %a52
  %ld53 = load i64, ptr %a30
  %call54 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call55 = call i64 @axm_int_add(i64 %ld53, i64 %call54)
  %ld56 = load double, ptr %a52
  %ld57 = load double, ptr %a36
  %cmp58 = fcmp olt double %ld56, %ld57
  br i1 %cmp58, label %then60, label %else61
ifend45:
  %ld66 = load double, ptr %a42
  store double %ld66, ptr %a67
  br label %loop_exit68
then60:
  %ld63 = load double, ptr %a52
  store double %ld63, ptr %a59
  br label %ifend62
else61:
  %ld64 = load double, ptr %a36
  store double %ld64, ptr %a59
  br label %ifend62
ifend62:
  %ld65 = load double, ptr %a59
  store i64 %call55, ptr %a30
  store double %ld65, ptr %a36
  br label %loop_header37
loop_exit68:
  %ld69 = load double, ptr %a67
  %call70 = call ptr @axm_fn_tensor_f64_scalar(double %ld69)
  store ptr %call70, ptr %a17
  br label %ifend20
}


define internal ptr @axm_fn_tensor_f64_axis_sum(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a269 = alloca double
  %a266 = alloca double
  %a263 = alloca double
  %a241 = alloca double
  %a235 = alloca double
  %a234 = alloca i64
  %a232 = alloca i64
  %a226 = alloca i64
  %a222 = alloca i64
  %a218 = alloca i64
  %a210 = alloca i64
  %a208 = alloca ptr
  %a200 = alloca ptr
  %a184 = alloca i64
  %a178 = alloca ptr
  %a168 = alloca i1
  %a156 = alloca i1
  %a155 = alloca i64
  %a150 = alloca i64
  %a147 = alloca i64
  %a132 = alloca i64
  %a126 = alloca i64
  %a124 = alloca i64
  %a122 = alloca i64
  %a119 = alloca i64
  %a104 = alloca i64
  %a98 = alloca i64
  %a96 = alloca i64
  %a78 = alloca i64
  %a70 = alloca i64
  %a68 = alloca ptr
  %a62 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load i64, ptr %a15
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_147)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a15
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a15
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  %ld51 = load i64, ptr %a2
  %ld52 = load i64, ptr %a15
  %call53 = call ptr @axm_vec_new(i64 0)
  %call54 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call54, i64 %ld51)
  %call55 = call ptr @axm_sb_finish(ptr %call54)
  %cast56 = ptrtoint ptr %call55 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast56)
  %call57 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call57, i64 %ld52)
  %call58 = call ptr @axm_sb_finish(ptr %call57)
  %cast59 = ptrtoint ptr %call58 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast59)
  %call60 = call ptr @axm_fmt(ptr @axm_str_148, ptr %call53)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call60)
  unreachable
when_end50:
  %call61 = call ptr @axm_vec_new(i64 0)
  store ptr %call61, ptr %a62
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld64 = load i64, ptr %a15
  %call65 = call i64 @axm_int_from_i64(i64 0)
  %call66 = call i64 @axm_int_from_i64(i64 1)
  %call67 = call ptr @axm_range(i64 %call63, i64 %ld64, i64 %call66)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_vec_len(ptr %call67)
  store i64 0, ptr %a70
  br label %iter_hdr71
iter_hdr71:
  %ld74 = load i64, ptr %a70
  %cmp75 = icmp slt i64 %ld74, %call69
  br i1 %cmp75, label %iter_body72, label %iter_exit73
iter_body72:
  %ld76 = load ptr, ptr %a68
  %call77 = call i64 @axm_vec_at(ptr %ld76, i64 %ld74)
  store i64 %call77, ptr %a78
  %ld79 = load i64, ptr %a78
  %ld80 = load i64, ptr %a35
  %call81 = call i64 @axm_int_eq(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i64 %call81, 0
  %bin83 = xor i1 %cmp82, true
  br i1 %bin83, label %when_then84, label %when_end85
iter_exit73:
  %ld93 = load i64, ptr %a35
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call95 = call i64 @axm_int_add(i64 %ld93, i64 %call94)
  store i64 %call95, ptr %a96
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call97, ptr %a98
  br label %loop_header99
when_then84:
  %ld86 = load ptr, ptr %a62
  %ld87 = load ptr, ptr %a7
  %ld88 = load i64, ptr %a78
  %call89 = call i64 @axm_int_to_index(i64 %ld88)
  %call90 = call i64 @axm_vec_at(ptr %ld87, i64 %call89)
  call void @axm_vec_push(ptr %ld86, i64 %call90)
  br label %when_end85
when_end85:
  %ld91 = load i64, ptr %a70
  %bin92 = add i64 %ld91, 1
  store i64 %bin92, ptr %a70
  br label %iter_hdr71
loop_header99:
  %ld100 = load i64, ptr %a96
  %ld101 = load i64, ptr %a15
  %call102 = call i64 @axm_int_eq(i64 %ld100, i64 %ld101)
  %cmp103 = icmp ne i64 %call102, 0
  br i1 %cmp103, label %then105, label %else106
then105:
  %ld108 = load i64, ptr %a98
  store i64 %ld108, ptr %a104
  br label %ifend107
else106:
  %ld109 = load i64, ptr %a96
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call111 = call i64 @axm_int_add(i64 %ld109, i64 %call110)
  %ld112 = load i64, ptr %a98
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a96
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %call117 = call i64 @axm_int_mul(i64 %ld112, i64 %call116)
  store i64 %call111, ptr %a96
  store i64 %call117, ptr %a98
  br label %loop_header99
ifend107:
  %ld118 = load i64, ptr %a104
  store i64 %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load i64, ptr %a119
  store i64 %ld121, ptr %a122
  %call123 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call125, ptr %a126
  br label %loop_header127
loop_header127:
  %ld128 = load i64, ptr %a124
  %ld129 = load i64, ptr %a35
  %call130 = call i64 @axm_int_eq(i64 %ld128, i64 %ld129)
  %cmp131 = icmp ne i64 %call130, 0
  br i1 %cmp131, label %then133, label %else134
then133:
  %ld136 = load i64, ptr %a126
  store i64 %ld136, ptr %a132
  br label %ifend135
else134:
  %ld137 = load i64, ptr %a124
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call139 = call i64 @axm_int_add(i64 %ld137, i64 %call138)
  %ld140 = load i64, ptr %a126
  %ld141 = load ptr, ptr %a7
  %ld142 = load i64, ptr %a124
  %call143 = call i64 @axm_int_to_index(i64 %ld142)
  %call144 = call i64 @axm_vec_at(ptr %ld141, i64 %call143)
  %call145 = call i64 @axm_int_mul(i64 %ld140, i64 %call144)
  store i64 %call139, ptr %a124
  store i64 %call145, ptr %a126
  br label %loop_header127
ifend135:
  %ld146 = load i64, ptr %a132
  store i64 %ld146, ptr %a147
  br label %loop_exit148
loop_exit148:
  %ld149 = load i64, ptr %a147
  store i64 %ld149, ptr %a150
  %ld151 = load ptr, ptr %a7
  %ld152 = load i64, ptr %a35
  %call153 = call i64 @axm_int_to_index(i64 %ld152)
  %call154 = call i64 @axm_vec_at(ptr %ld151, i64 %call153)
  store i64 %call154, ptr %a155
  %ld158 = load i1, ptr %a3
  br i1 %ld158, label %logic_next159, label %logic_short160
logic_end157:
  %ld165 = load i1, ptr %a156
  br i1 %ld165, label %when_then166, label %when_end167
logic_next159:
  %ld161 = load i64, ptr %a155
  %call162 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call163 = call i64 @axm_int_eq(i64 %ld161, i64 %call162)
  %cmp164 = icmp ne i64 %call163, 0
  store i1 %cmp164, ptr %a156
  br label %logic_end157
logic_short160:
  store i1 false, ptr %a156
  br label %logic_end157
when_then166:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_149)
  unreachable
when_end167:
  %ld170 = load i64, ptr %a155
  %call171 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call172 = call i32 @axm_int_cmp(i64 %ld170, i64 %call171)
  %cmp173 = icmp eq i32 %call172, 2
  br i1 %cmp173, label %logic_next174, label %logic_short175
logic_end169:
  %ld177 = load i1, ptr %a168
  br i1 %ld177, label %then179, label %else180
logic_next174:
  %call176 = call i1 @axm_fn_tensor_cuda_selected()
  store i1 %call176, ptr %a168
  br label %logic_end169
logic_short175:
  store i1 false, ptr %a168
  br label %logic_end169
then179:
  %ld182 = load ptr, ptr %a62
  %ld183 = load i1, ptr %a3
  br i1 %ld183, label %then185, label %else186
else180:
  %call199 = call ptr @axm_vec_new(i64 0)
  store ptr %call199, ptr %a200
  %call201 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld202 = load i64, ptr %a150
  %ld203 = load i64, ptr %a122
  %call204 = call i64 @axm_int_mul(i64 %ld202, i64 %ld203)
  %call205 = call i64 @axm_int_from_i64(i64 0)
  %call206 = call i64 @axm_int_from_i64(i64 1)
  %call207 = call ptr @axm_range(i64 %call201, i64 %call204, i64 %call206)
  store ptr %call207, ptr %a208
  %call209 = call i64 @axm_vec_len(ptr %call207)
  store i64 0, ptr %a210
  br label %iter_hdr211
ifend181:
  %ld287 = load ptr, ptr %a178
  ret ptr %ld287
then185:
  %call188 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call188, ptr %a184
  br label %ifend187
else186:
  %call189 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call189, ptr %a184
  br label %ifend187
ifend187:
  %ld190 = load i64, ptr %a184
  %ld191 = load ptr, ptr %a11
  %ld192 = load i64, ptr %a150
  %ld193 = load i64, ptr %a122
  %ld194 = load i64, ptr %a155
  %call195 = call ptr @axm_fn_cuda_f64_axis(i64 %ld190, ptr %ld191, i64 %ld192, i64 %ld193, i64 %ld194)
  %call196 = call ptr @axm_tuple_new(i64 2)
  %cast197 = ptrtoint ptr %ld182 to i64
  call void @axm_tuple_set(ptr %call196, i64 0, i64 %cast197)
  %cast198 = ptrtoint ptr %call195 to i64
  call void @axm_tuple_set(ptr %call196, i64 1, i64 %cast198)
  store ptr %call196, ptr %a178
  br label %ifend181
iter_hdr211:
  %ld214 = load i64, ptr %a210
  %cmp215 = icmp slt i64 %ld214, %call209
  br i1 %cmp215, label %iter_body212, label %iter_exit213
iter_body212:
  %ld216 = load ptr, ptr %a208
  %call217 = call i64 @axm_vec_at(ptr %ld216, i64 %ld214)
  store i64 %call217, ptr %a218
  %ld219 = load i64, ptr %a218
  %ld220 = load i64, ptr %a122
  %call221 = call i64 @axm_int_div(i64 %ld219, i64 %ld220)
  store i64 %call221, ptr %a222
  %ld223 = load i64, ptr %a218
  %ld224 = load i64, ptr %a122
  %call225 = call i64 @axm_int_mod(i64 %ld223, i64 %ld224)
  store i64 %call225, ptr %a226
  %ld227 = load i64, ptr %a222
  %ld228 = load i64, ptr %a155
  %call229 = call i64 @axm_int_mul(i64 %ld227, i64 %ld228)
  %ld230 = load i64, ptr %a122
  %call231 = call i64 @axm_int_mul(i64 %call229, i64 %ld230)
  store i64 %call231, ptr %a232
  %call233 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call233, ptr %a234
  store double 0.0, ptr %a235
  br label %loop_header236
iter_exit213:
  %ld282 = load ptr, ptr %a62
  %ld283 = load ptr, ptr %a200
  %call284 = call ptr @axm_tuple_new(i64 2)
  %cast285 = ptrtoint ptr %ld282 to i64
  call void @axm_tuple_set(ptr %call284, i64 0, i64 %cast285)
  %cast286 = ptrtoint ptr %ld283 to i64
  call void @axm_tuple_set(ptr %call284, i64 1, i64 %cast286)
  store ptr %call284, ptr %a178
  br label %ifend181
loop_header236:
  %ld237 = load i64, ptr %a234
  %ld238 = load i64, ptr %a155
  %call239 = call i64 @axm_int_eq(i64 %ld237, i64 %ld238)
  %cmp240 = icmp ne i64 %call239, 0
  br i1 %cmp240, label %then242, label %else243
then242:
  %ld245 = load double, ptr %a235
  store double %ld245, ptr %a241
  br label %ifend244
else243:
  %ld246 = load i64, ptr %a234
  %call247 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call248 = call i64 @axm_int_add(i64 %ld246, i64 %call247)
  %ld249 = load double, ptr %a235
  %ld250 = load ptr, ptr %a11
  %ld251 = load i64, ptr %a232
  %ld252 = load i64, ptr %a226
  %call253 = call i64 @axm_int_add(i64 %ld251, i64 %ld252)
  %ld254 = load i64, ptr %a234
  %ld255 = load i64, ptr %a122
  %call256 = call i64 @axm_int_mul(i64 %ld254, i64 %ld255)
  %call257 = call i64 @axm_int_add(i64 %call253, i64 %call256)
  %call258 = call i64 @axm_int_to_index(i64 %call257)
  %call259 = call i64 @axm_vec_at(ptr %ld250, i64 %call258)
  %cast260 = bitcast i64 %call259 to double
  %bin261 = fadd double %ld249, %cast260
  store i64 %call248, ptr %a234
  store double %bin261, ptr %a235
  br label %loop_header236
ifend244:
  %ld262 = load double, ptr %a241
  store double %ld262, ptr %a263
  br label %loop_exit264
loop_exit264:
  %ld265 = load double, ptr %a263
  store double %ld265, ptr %a266
  %ld267 = load ptr, ptr %a200
  %ld268 = load i1, ptr %a3
  br i1 %ld268, label %then270, label %else271
then270:
  %ld273 = load double, ptr %a266
  %ld274 = load i64, ptr %a155
  %call275 = call double @axm_int_to_f64(i64 %ld274)
  %bin276 = fdiv double %ld273, %call275
  store double %bin276, ptr %a269
  br label %ifend272
else271:
  %ld277 = load double, ptr %a266
  store double %ld277, ptr %a269
  br label %ifend272
ifend272:
  %ld278 = load double, ptr %a269
  %cast279 = bitcast double %ld278 to i64
  call void @axm_vec_push(ptr %ld267, i64 %cast279)
  %ld280 = load i64, ptr %a210
  %bin281 = add i64 %ld280, 1
  store i64 %bin281, ptr %a210
  br label %iter_hdr211
}


define internal ptr @axm_fn_tensor_f64_axis_extreme(ptr %p0, i64 %p1, i1 %p2) {
entry:
  %a283 = alloca double
  %a280 = alloca double
  %a271 = alloca double
  %a261 = alloca double
  %a254 = alloca double
  %a249 = alloca double
  %a233 = alloca double
  %a227 = alloca double
  %a219 = alloca i64
  %a217 = alloca i64
  %a211 = alloca i64
  %a207 = alloca i64
  %a203 = alloca i64
  %a195 = alloca i64
  %a193 = alloca ptr
  %a185 = alloca ptr
  %a169 = alloca i64
  %a163 = alloca ptr
  %a155 = alloca i64
  %a150 = alloca i64
  %a147 = alloca i64
  %a132 = alloca i64
  %a126 = alloca i64
  %a124 = alloca i64
  %a122 = alloca i64
  %a119 = alloca i64
  %a104 = alloca i64
  %a98 = alloca i64
  %a96 = alloca i64
  %a78 = alloca i64
  %a70 = alloca i64
  %a68 = alloca ptr
  %a62 = alloca ptr
  %a36 = alloca i1
  %a35 = alloca i64
  %a26 = alloca i64
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %ld16 = load i64, ptr %a15
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %when_then20, label %when_end21
when_then20:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_147)
  unreachable
when_end21:
  %ld22 = load i64, ptr %a2
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call24 = call i32 @axm_int_cmp(i64 %ld22, i64 %call23)
  %cmp25 = icmp eq i32 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load i64, ptr %a2
  %ld31 = load i64, ptr %a15
  %call32 = call i64 @axm_int_add(i64 %ld30, i64 %ld31)
  store i64 %call32, ptr %a26
  br label %ifend29
else28:
  %ld33 = load i64, ptr %a2
  store i64 %ld33, ptr %a26
  br label %ifend29
ifend29:
  %ld34 = load i64, ptr %a26
  store i64 %ld34, ptr %a35
  %ld38 = load i64, ptr %a35
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i32 @axm_int_cmp(i64 %ld38, i64 %call39)
  %cmp41 = icmp eq i32 %call40, 0
  br i1 %cmp41, label %logic_short43, label %logic_next42
logic_end37:
  %ld48 = load i1, ptr %a36
  br i1 %ld48, label %when_then49, label %when_end50
logic_next42:
  %ld44 = load i64, ptr %a35
  %ld45 = load i64, ptr %a15
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  store i1 %cmp47, ptr %a36
  br label %logic_end37
logic_short43:
  store i1 true, ptr %a36
  br label %logic_end37
when_then49:
  %ld51 = load i64, ptr %a2
  %ld52 = load i64, ptr %a15
  %call53 = call ptr @axm_vec_new(i64 0)
  %call54 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call54, i64 %ld51)
  %call55 = call ptr @axm_sb_finish(ptr %call54)
  %cast56 = ptrtoint ptr %call55 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast56)
  %call57 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call57, i64 %ld52)
  %call58 = call ptr @axm_sb_finish(ptr %call57)
  %cast59 = ptrtoint ptr %call58 to i64
  call void @axm_vec_push(ptr %call53, i64 %cast59)
  %call60 = call ptr @axm_fmt(ptr @axm_str_148, ptr %call53)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call60)
  unreachable
when_end50:
  %call61 = call ptr @axm_vec_new(i64 0)
  store ptr %call61, ptr %a62
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld64 = load i64, ptr %a15
  %call65 = call i64 @axm_int_from_i64(i64 0)
  %call66 = call i64 @axm_int_from_i64(i64 1)
  %call67 = call ptr @axm_range(i64 %call63, i64 %ld64, i64 %call66)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_vec_len(ptr %call67)
  store i64 0, ptr %a70
  br label %iter_hdr71
iter_hdr71:
  %ld74 = load i64, ptr %a70
  %cmp75 = icmp slt i64 %ld74, %call69
  br i1 %cmp75, label %iter_body72, label %iter_exit73
iter_body72:
  %ld76 = load ptr, ptr %a68
  %call77 = call i64 @axm_vec_at(ptr %ld76, i64 %ld74)
  store i64 %call77, ptr %a78
  %ld79 = load i64, ptr %a78
  %ld80 = load i64, ptr %a35
  %call81 = call i64 @axm_int_eq(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i64 %call81, 0
  %bin83 = xor i1 %cmp82, true
  br i1 %bin83, label %when_then84, label %when_end85
iter_exit73:
  %ld93 = load i64, ptr %a35
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call95 = call i64 @axm_int_add(i64 %ld93, i64 %call94)
  store i64 %call95, ptr %a96
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call97, ptr %a98
  br label %loop_header99
when_then84:
  %ld86 = load ptr, ptr %a62
  %ld87 = load ptr, ptr %a7
  %ld88 = load i64, ptr %a78
  %call89 = call i64 @axm_int_to_index(i64 %ld88)
  %call90 = call i64 @axm_vec_at(ptr %ld87, i64 %call89)
  call void @axm_vec_push(ptr %ld86, i64 %call90)
  br label %when_end85
when_end85:
  %ld91 = load i64, ptr %a70
  %bin92 = add i64 %ld91, 1
  store i64 %bin92, ptr %a70
  br label %iter_hdr71
loop_header99:
  %ld100 = load i64, ptr %a96
  %ld101 = load i64, ptr %a15
  %call102 = call i64 @axm_int_eq(i64 %ld100, i64 %ld101)
  %cmp103 = icmp ne i64 %call102, 0
  br i1 %cmp103, label %then105, label %else106
then105:
  %ld108 = load i64, ptr %a98
  store i64 %ld108, ptr %a104
  br label %ifend107
else106:
  %ld109 = load i64, ptr %a96
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call111 = call i64 @axm_int_add(i64 %ld109, i64 %call110)
  %ld112 = load i64, ptr %a98
  %ld113 = load ptr, ptr %a7
  %ld114 = load i64, ptr %a96
  %call115 = call i64 @axm_int_to_index(i64 %ld114)
  %call116 = call i64 @axm_vec_at(ptr %ld113, i64 %call115)
  %call117 = call i64 @axm_int_mul(i64 %ld112, i64 %call116)
  store i64 %call111, ptr %a96
  store i64 %call117, ptr %a98
  br label %loop_header99
ifend107:
  %ld118 = load i64, ptr %a104
  store i64 %ld118, ptr %a119
  br label %loop_exit120
loop_exit120:
  %ld121 = load i64, ptr %a119
  store i64 %ld121, ptr %a122
  %call123 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call123, ptr %a124
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call125, ptr %a126
  br label %loop_header127
loop_header127:
  %ld128 = load i64, ptr %a124
  %ld129 = load i64, ptr %a35
  %call130 = call i64 @axm_int_eq(i64 %ld128, i64 %ld129)
  %cmp131 = icmp ne i64 %call130, 0
  br i1 %cmp131, label %then133, label %else134
then133:
  %ld136 = load i64, ptr %a126
  store i64 %ld136, ptr %a132
  br label %ifend135
else134:
  %ld137 = load i64, ptr %a124
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call139 = call i64 @axm_int_add(i64 %ld137, i64 %call138)
  %ld140 = load i64, ptr %a126
  %ld141 = load ptr, ptr %a7
  %ld142 = load i64, ptr %a124
  %call143 = call i64 @axm_int_to_index(i64 %ld142)
  %call144 = call i64 @axm_vec_at(ptr %ld141, i64 %call143)
  %call145 = call i64 @axm_int_mul(i64 %ld140, i64 %call144)
  store i64 %call139, ptr %a124
  store i64 %call145, ptr %a126
  br label %loop_header127
ifend135:
  %ld146 = load i64, ptr %a132
  store i64 %ld146, ptr %a147
  br label %loop_exit148
loop_exit148:
  %ld149 = load i64, ptr %a147
  store i64 %ld149, ptr %a150
  %ld151 = load ptr, ptr %a7
  %ld152 = load i64, ptr %a35
  %call153 = call i64 @axm_int_to_index(i64 %ld152)
  %call154 = call i64 @axm_vec_at(ptr %ld151, i64 %call153)
  store i64 %call154, ptr %a155
  %ld156 = load i64, ptr %a155
  %call157 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call158 = call i64 @axm_int_eq(i64 %ld156, i64 %call157)
  %cmp159 = icmp ne i64 %call158, 0
  br i1 %cmp159, label %when_then160, label %when_end161
when_then160:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_150)
  unreachable
when_end161:
  %call162 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call162, label %then164, label %else165
then164:
  %ld167 = load ptr, ptr %a62
  %ld168 = load i1, ptr %a3
  br i1 %ld168, label %then170, label %else171
else165:
  %call184 = call ptr @axm_vec_new(i64 0)
  store ptr %call184, ptr %a185
  %call186 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld187 = load i64, ptr %a150
  %ld188 = load i64, ptr %a122
  %call189 = call i64 @axm_int_mul(i64 %ld187, i64 %ld188)
  %call190 = call i64 @axm_int_from_i64(i64 0)
  %call191 = call i64 @axm_int_from_i64(i64 1)
  %call192 = call ptr @axm_range(i64 %call186, i64 %call189, i64 %call191)
  store ptr %call192, ptr %a193
  %call194 = call i64 @axm_vec_len(ptr %call192)
  store i64 0, ptr %a195
  br label %iter_hdr196
ifend166:
  %ld294 = load ptr, ptr %a163
  ret ptr %ld294
then170:
  %call173 = call i64 @axm_int_from_str(ptr @axm_str_3)
  store i64 %call173, ptr %a169
  br label %ifend172
else171:
  %call174 = call i64 @axm_int_from_str(ptr @axm_str_9)
  store i64 %call174, ptr %a169
  br label %ifend172
ifend172:
  %ld175 = load i64, ptr %a169
  %ld176 = load ptr, ptr %a11
  %ld177 = load i64, ptr %a150
  %ld178 = load i64, ptr %a122
  %ld179 = load i64, ptr %a155
  %call180 = call ptr @axm_fn_cuda_f64_axis(i64 %ld175, ptr %ld176, i64 %ld177, i64 %ld178, i64 %ld179)
  %call181 = call ptr @axm_tuple_new(i64 2)
  %cast182 = ptrtoint ptr %ld167 to i64
  call void @axm_tuple_set(ptr %call181, i64 0, i64 %cast182)
  %cast183 = ptrtoint ptr %call180 to i64
  call void @axm_tuple_set(ptr %call181, i64 1, i64 %cast183)
  store ptr %call181, ptr %a163
  br label %ifend166
iter_hdr196:
  %ld199 = load i64, ptr %a195
  %cmp200 = icmp slt i64 %ld199, %call194
  br i1 %cmp200, label %iter_body197, label %iter_exit198
iter_body197:
  %ld201 = load ptr, ptr %a193
  %call202 = call i64 @axm_vec_at(ptr %ld201, i64 %ld199)
  store i64 %call202, ptr %a203
  %ld204 = load i64, ptr %a203
  %ld205 = load i64, ptr %a122
  %call206 = call i64 @axm_int_div(i64 %ld204, i64 %ld205)
  store i64 %call206, ptr %a207
  %ld208 = load i64, ptr %a203
  %ld209 = load i64, ptr %a122
  %call210 = call i64 @axm_int_mod(i64 %ld208, i64 %ld209)
  store i64 %call210, ptr %a211
  %ld212 = load i64, ptr %a207
  %ld213 = load i64, ptr %a155
  %call214 = call i64 @axm_int_mul(i64 %ld212, i64 %ld213)
  %ld215 = load i64, ptr %a122
  %call216 = call i64 @axm_int_mul(i64 %call214, i64 %ld215)
  store i64 %call216, ptr %a217
  %call218 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call218, ptr %a219
  %ld220 = load ptr, ptr %a11
  %ld221 = load i64, ptr %a217
  %ld222 = load i64, ptr %a211
  %call223 = call i64 @axm_int_add(i64 %ld221, i64 %ld222)
  %call224 = call i64 @axm_int_to_index(i64 %call223)
  %call225 = call i64 @axm_vec_at(ptr %ld220, i64 %call224)
  %cast226 = bitcast i64 %call225 to double
  store double %cast226, ptr %a227
  br label %loop_header228
iter_exit198:
  %ld289 = load ptr, ptr %a62
  %ld290 = load ptr, ptr %a185
  %call291 = call ptr @axm_tuple_new(i64 2)
  %cast292 = ptrtoint ptr %ld289 to i64
  call void @axm_tuple_set(ptr %call291, i64 0, i64 %cast292)
  %cast293 = ptrtoint ptr %ld290 to i64
  call void @axm_tuple_set(ptr %call291, i64 1, i64 %cast293)
  store ptr %call291, ptr %a163
  br label %ifend166
loop_header228:
  %ld229 = load i64, ptr %a219
  %ld230 = load i64, ptr %a155
  %call231 = call i64 @axm_int_eq(i64 %ld229, i64 %ld230)
  %cmp232 = icmp ne i64 %call231, 0
  br i1 %cmp232, label %then234, label %else235
then234:
  %ld237 = load double, ptr %a227
  store double %ld237, ptr %a233
  br label %ifend236
else235:
  %ld238 = load ptr, ptr %a11
  %ld239 = load i64, ptr %a217
  %ld240 = load i64, ptr %a211
  %call241 = call i64 @axm_int_add(i64 %ld239, i64 %ld240)
  %ld242 = load i64, ptr %a219
  %ld243 = load i64, ptr %a122
  %call244 = call i64 @axm_int_mul(i64 %ld242, i64 %ld243)
  %call245 = call i64 @axm_int_add(i64 %call241, i64 %call244)
  %call246 = call i64 @axm_int_to_index(i64 %call245)
  %call247 = call i64 @axm_vec_at(ptr %ld238, i64 %call246)
  %cast248 = bitcast i64 %call247 to double
  store double %cast248, ptr %a249
  %ld250 = load i64, ptr %a219
  %call251 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call252 = call i64 @axm_int_add(i64 %ld250, i64 %call251)
  %ld253 = load i1, ptr %a3
  br i1 %ld253, label %then255, label %else256
ifend236:
  %ld279 = load double, ptr %a233
  store double %ld279, ptr %a280
  br label %loop_exit281
then255:
  %ld258 = load double, ptr %a249
  %ld259 = load double, ptr %a227
  %cmp260 = fcmp ogt double %ld258, %ld259
  br i1 %cmp260, label %then262, label %else263
else256:
  %ld268 = load double, ptr %a249
  %ld269 = load double, ptr %a227
  %cmp270 = fcmp olt double %ld268, %ld269
  br i1 %cmp270, label %then272, label %else273
ifend257:
  %ld278 = load double, ptr %a254
  store i64 %call252, ptr %a219
  store double %ld278, ptr %a227
  br label %loop_header228
then262:
  %ld265 = load double, ptr %a249
  store double %ld265, ptr %a261
  br label %ifend264
else263:
  %ld266 = load double, ptr %a227
  store double %ld266, ptr %a261
  br label %ifend264
ifend264:
  %ld267 = load double, ptr %a261
  store double %ld267, ptr %a254
  br label %ifend257
then272:
  %ld275 = load double, ptr %a249
  store double %ld275, ptr %a271
  br label %ifend274
else273:
  %ld276 = load double, ptr %a227
  store double %ld276, ptr %a271
  br label %ifend274
ifend274:
  %ld277 = load double, ptr %a271
  store double %ld277, ptr %a254
  br label %ifend257
loop_exit281:
  %ld282 = load double, ptr %a280
  store double %ld282, ptr %a283
  %ld284 = load ptr, ptr %a185
  %ld285 = load double, ptr %a283
  %cast286 = bitcast double %ld285 to i64
  call void @axm_vec_push(ptr %ld284, i64 %cast286)
  %ld287 = load i64, ptr %a195
  %bin288 = add i64 %ld287, 1
  store i64 %bin288, ptr %a195
  br label %iter_hdr196
}


define internal ptr @axm_fn_tensor_f64_softmax(ptr %p0) {
entry:
  %a194 = alloca i64
  %a186 = alloca i64
  %a184 = alloca ptr
  %a178 = alloca double
  %a175 = alloca double
  %a160 = alloca double
  %a145 = alloca double
  %a139 = alloca double
  %a138 = alloca i64
  %a136 = alloca double
  %a133 = alloca double
  %a125 = alloca double
  %a118 = alloca double
  %a106 = alloca double
  %a100 = alloca double
  %a94 = alloca i64
  %a92 = alloca i64
  %a88 = alloca i64
  %a80 = alloca i64
  %a78 = alloca ptr
  %a72 = alloca ptr
  %a55 = alloca ptr
  %a47 = alloca i64
  %a38 = alloca i64
  %a19 = alloca i64
  %a13 = alloca i64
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
  %call12 = call i64 @axm_int_from_i64(i64 %call11)
  store i64 %call12, ptr %a13
  %ld14 = load ptr, ptr %a1
  %call15 = call i64 @axm_tuple_get(ptr %ld14, i64 1)
  %cast16 = inttoptr i64 %call15 to ptr
  %call17 = call i64 @axm_vec_len(ptr %cast16)
  %call18 = call i64 @axm_int_from_i64(i64 %call17)
  store i64 %call18, ptr %a19
  %ld20 = load i64, ptr %a13
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i64 @axm_int_eq(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i64 %call22, 0
  br i1 %cmp23, label %when_then24, label %when_end25
when_then24:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_151)
  unreachable
when_end25:
  %ld26 = load i64, ptr %a19
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call28 = call i64 @axm_int_eq(i64 %ld26, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  br i1 %cmp29, label %when_then30, label %when_end31
when_then30:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_152)
  unreachable
when_end31:
  %ld32 = load ptr, ptr %a5
  %ld33 = load i64, ptr %a13
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call35 = call i64 @axm_int_sub(i64 %ld33, i64 %call34)
  %call36 = call i64 @axm_int_to_index(i64 %call35)
  %call37 = call i64 @axm_vec_at(ptr %ld32, i64 %call36)
  store i64 %call37, ptr %a38
  %ld39 = load i64, ptr %a19
  %ld40 = load ptr, ptr %a5
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call43 = call i64 @axm_int_sub(i64 %ld41, i64 %call42)
  %call44 = call i64 @axm_int_to_index(i64 %call43)
  %call45 = call i64 @axm_vec_at(ptr %ld40, i64 %call44)
  %call46 = call i64 @axm_int_div(i64 %ld39, i64 %call45)
  store i64 %call46, ptr %a47
  %ld48 = load i64, ptr %a38
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call50 = call i64 @axm_int_eq(i64 %ld48, i64 %call49)
  %cmp51 = icmp ne i64 %call50, 0
  br i1 %cmp51, label %when_then52, label %when_end53
when_then52:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_153)
  unreachable
when_end53:
  %call54 = call i1 @axm_fn_tensor_cuda_selected()
  br i1 %call54, label %then56, label %else57
then56:
  %ld59 = load ptr, ptr %a5
  %call60 = call ptr @axm_fn_tensor_shape_copy(ptr %ld59)
  %ld61 = load ptr, ptr %a9
  %ld62 = load i64, ptr %a47
  %ld63 = load i64, ptr %a38
  %call64 = call ptr @axm_fn_cuda_f64_softmax(ptr %ld61, i64 %ld62, i64 %ld63)
  %call65 = call ptr @axm_tuple_new(i64 2)
  %cast66 = ptrtoint ptr %call60 to i64
  call void @axm_tuple_set(ptr %call65, i64 0, i64 %cast66)
  %cast67 = ptrtoint ptr %call64 to i64
  call void @axm_tuple_set(ptr %call65, i64 1, i64 %cast67)
  store ptr %call65, ptr %a55
  br label %ifend58
else57:
  %ld68 = load i64, ptr %a19
  %cast69 = bitcast double 0.0 to i64
  %call70 = call i64 @axm_int_to_i64(i64 %ld68)
  %call71 = call ptr @axm_vec_fill(i64 %call70, i64 %cast69)
  store ptr %call71, ptr %a72
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld74 = load i64, ptr %a47
  %call75 = call i64 @axm_int_from_i64(i64 0)
  %call76 = call i64 @axm_int_from_i64(i64 1)
  %call77 = call ptr @axm_range(i64 %call73, i64 %ld74, i64 %call76)
  store ptr %call77, ptr %a78
  %call79 = call i64 @axm_vec_len(ptr %call77)
  store i64 0, ptr %a80
  br label %iter_hdr81
ifend58:
  %ld220 = load ptr, ptr %a55
  ret ptr %ld220
iter_hdr81:
  %ld84 = load i64, ptr %a80
  %cmp85 = icmp slt i64 %ld84, %call79
  br i1 %cmp85, label %iter_body82, label %iter_exit83
iter_body82:
  %ld86 = load ptr, ptr %a78
  %call87 = call i64 @axm_vec_at(ptr %ld86, i64 %ld84)
  store i64 %call87, ptr %a88
  %ld89 = load i64, ptr %a88
  %ld90 = load i64, ptr %a38
  %call91 = call i64 @axm_int_mul(i64 %ld89, i64 %ld90)
  store i64 %call91, ptr %a92
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call93, ptr %a94
  %ld95 = load ptr, ptr %a9
  %ld96 = load i64, ptr %a92
  %call97 = call i64 @axm_int_to_index(i64 %ld96)
  %call98 = call i64 @axm_vec_at(ptr %ld95, i64 %call97)
  %cast99 = bitcast i64 %call98 to double
  store double %cast99, ptr %a100
  br label %loop_header101
iter_exit83:
  %ld214 = load ptr, ptr %a5
  %call215 = call ptr @axm_fn_tensor_shape_copy(ptr %ld214)
  %ld216 = load ptr, ptr %a72
  %call217 = call ptr @axm_tuple_new(i64 2)
  %cast218 = ptrtoint ptr %call215 to i64
  call void @axm_tuple_set(ptr %call217, i64 0, i64 %cast218)
  %cast219 = ptrtoint ptr %ld216 to i64
  call void @axm_tuple_set(ptr %call217, i64 1, i64 %cast219)
  store ptr %call217, ptr %a55
  br label %ifend58
loop_header101:
  %ld102 = load i64, ptr %a94
  %ld103 = load i64, ptr %a38
  %call104 = call i64 @axm_int_eq(i64 %ld102, i64 %ld103)
  %cmp105 = icmp ne i64 %call104, 0
  br i1 %cmp105, label %then107, label %else108
then107:
  %ld110 = load double, ptr %a100
  store double %ld110, ptr %a106
  br label %ifend109
else108:
  %ld111 = load ptr, ptr %a9
  %ld112 = load i64, ptr %a92
  %ld113 = load i64, ptr %a94
  %call114 = call i64 @axm_int_add(i64 %ld112, i64 %ld113)
  %call115 = call i64 @axm_int_to_index(i64 %call114)
  %call116 = call i64 @axm_vec_at(ptr %ld111, i64 %call115)
  %cast117 = bitcast i64 %call116 to double
  store double %cast117, ptr %a118
  %ld119 = load i64, ptr %a94
  %call120 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call121 = call i64 @axm_int_add(i64 %ld119, i64 %call120)
  %ld122 = load double, ptr %a118
  %ld123 = load double, ptr %a100
  %cmp124 = fcmp ogt double %ld122, %ld123
  br i1 %cmp124, label %then126, label %else127
ifend109:
  %ld132 = load double, ptr %a106
  store double %ld132, ptr %a133
  br label %loop_exit134
then126:
  %ld129 = load double, ptr %a118
  store double %ld129, ptr %a125
  br label %ifend128
else127:
  %ld130 = load double, ptr %a100
  store double %ld130, ptr %a125
  br label %ifend128
ifend128:
  %ld131 = load double, ptr %a125
  store i64 %call121, ptr %a94
  store double %ld131, ptr %a100
  br label %loop_header101
loop_exit134:
  %ld135 = load double, ptr %a133
  store double %ld135, ptr %a136
  %call137 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call137, ptr %a138
  store double 0.0, ptr %a139
  br label %loop_header140
loop_header140:
  %ld141 = load i64, ptr %a138
  %ld142 = load i64, ptr %a38
  %call143 = call i64 @axm_int_eq(i64 %ld141, i64 %ld142)
  %cmp144 = icmp ne i64 %call143, 0
  br i1 %cmp144, label %then146, label %else147
then146:
  %ld149 = load double, ptr %a139
  store double %ld149, ptr %a145
  br label %ifend148
else147:
  %ld150 = load ptr, ptr %a9
  %ld151 = load i64, ptr %a92
  %ld152 = load i64, ptr %a138
  %call153 = call i64 @axm_int_add(i64 %ld151, i64 %ld152)
  %call154 = call i64 @axm_int_to_index(i64 %call153)
  %call155 = call i64 @axm_vec_at(ptr %ld150, i64 %call154)
  %cast156 = bitcast i64 %call155 to double
  %ld157 = load double, ptr %a136
  %bin158 = fsub double %cast156, %ld157
  %call159 = call double @axm_exp_f64(double %bin158)
  store double %call159, ptr %a160
  %ld161 = load ptr, ptr %a72
  %ld162 = load i64, ptr %a92
  %ld163 = load i64, ptr %a138
  %call164 = call i64 @axm_int_add(i64 %ld162, i64 %ld163)
  %call165 = call i64 @axm_int_to_index(i64 %call164)
  %ld166 = load double, ptr %a160
  %cast167 = bitcast double %ld166 to i64
  call void @axm_vec_set(ptr %ld161, i64 %call165, i64 %cast167)
  %ld168 = load i64, ptr %a138
  %call169 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call170 = call i64 @axm_int_add(i64 %ld168, i64 %call169)
  %ld171 = load double, ptr %a139
  %ld172 = load double, ptr %a160
  %bin173 = fadd double %ld171, %ld172
  store i64 %call170, ptr %a138
  store double %bin173, ptr %a139
  br label %loop_header140
ifend148:
  %ld174 = load double, ptr %a145
  store double %ld174, ptr %a175
  br label %loop_exit176
loop_exit176:
  %ld177 = load double, ptr %a175
  store double %ld177, ptr %a178
  %call179 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld180 = load i64, ptr %a38
  %call181 = call i64 @axm_int_from_i64(i64 0)
  %call182 = call i64 @axm_int_from_i64(i64 1)
  %call183 = call ptr @axm_range(i64 %call179, i64 %ld180, i64 %call182)
  store ptr %call183, ptr %a184
  %call185 = call i64 @axm_vec_len(ptr %call183)
  store i64 0, ptr %a186
  br label %iter_hdr187
iter_hdr187:
  %ld190 = load i64, ptr %a186
  %cmp191 = icmp slt i64 %ld190, %call185
  br i1 %cmp191, label %iter_body188, label %iter_exit189
iter_body188:
  %ld192 = load ptr, ptr %a184
  %call193 = call i64 @axm_vec_at(ptr %ld192, i64 %ld190)
  store i64 %call193, ptr %a194
  %ld195 = load ptr, ptr %a72
  %ld196 = load i64, ptr %a92
  %ld197 = load i64, ptr %a194
  %call198 = call i64 @axm_int_add(i64 %ld196, i64 %ld197)
  %call199 = call i64 @axm_int_to_index(i64 %call198)
  %ld200 = load ptr, ptr %a72
  %ld201 = load i64, ptr %a92
  %ld202 = load i64, ptr %a194
  %call203 = call i64 @axm_int_add(i64 %ld201, i64 %ld202)
  %call204 = call i64 @axm_int_to_index(i64 %call203)
  %call205 = call i64 @axm_vec_at(ptr %ld200, i64 %call204)
  %cast206 = bitcast i64 %call205 to double
  %ld207 = load double, ptr %a178
  %bin208 = fdiv double %cast206, %ld207
  %cast209 = bitcast double %bin208 to i64
  call void @axm_vec_set(ptr %ld195, i64 %call199, i64 %cast209)
  %ld210 = load i64, ptr %a186
  %bin211 = add i64 %ld210, 1
  store i64 %bin211, ptr %a186
  br label %iter_hdr187
iter_exit189:
  %ld212 = load i64, ptr %a80
  %bin213 = add i64 %ld212, 1
  store i64 %bin213, ptr %a80
  br label %iter_hdr81
}


define internal i64 @axm_fn_tensor_shape_size(ptr %p0) {
entry:
  %a36 = alloca i64
  %a22 = alloca i64
  %a13 = alloca i64
  %a5 = alloca i64
  %a3 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call2, ptr %a3
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call4, ptr %a5
  br label %loop_header6
loop_header6:
  %ld7 = load i64, ptr %a3
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_eq(i64 %ld7, i64 %call10)
  %cmp12 = icmp ne i64 %call11, 0
  br i1 %cmp12, label %then14, label %else15
then14:
  %ld17 = load i64, ptr %a5
  store i64 %ld17, ptr %a13
  br label %ifend16
else15:
  %ld18 = load ptr, ptr %a1
  %ld19 = load i64, ptr %a3
  %call20 = call i64 @axm_int_to_index(i64 %ld19)
  %call21 = call i64 @axm_vec_at(ptr %ld18, i64 %call20)
  store i64 %call21, ptr %a22
  %ld23 = load i64, ptr %a22
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i32 @axm_int_cmp(i64 %ld23, i64 %call24)
  %cmp26 = icmp eq i32 %call25, 0
  br i1 %cmp26, label %when_then27, label %when_end28
ifend16:
  %ld35 = load i64, ptr %a13
  store i64 %ld35, ptr %a36
  br label %loop_exit37
when_then27:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_154)
  unreachable
when_end28:
  %ld29 = load i64, ptr %a3
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call31 = call i64 @axm_int_add(i64 %ld29, i64 %call30)
  %ld32 = load i64, ptr %a5
  %ld33 = load i64, ptr %a22
  %call34 = call i64 @axm_int_mul(i64 %ld32, i64 %ld33)
  store i64 %call31, ptr %a3
  store i64 %call34, ptr %a5
  br label %loop_header6
loop_exit37:
  %ld38 = load i64, ptr %a36
  ret i64 %ld38
}


define internal ptr @axm_fn_tensor_shape_copy(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld4 = load ptr, ptr %a1
  %call5 = call i64 @axm_vec_len(ptr %ld4)
  %call6 = call i64 @axm_int_from_i64(i64 %call5)
  %call7 = call i64 @axm_int_to_index(i64 %call3)
  %call8 = call i64 @axm_int_to_index(i64 %call6)
  %call9 = call ptr @axm_vec_slice(ptr %ld2, i64 %call7, i64 %call8)
  ret ptr %call9
}


define internal i1 @axm_fn_tensor_shape_equal(ptr %p0, ptr %p1) {
entry:
  %a48 = alloca i1
  %a39 = alloca i1
  %a25 = alloca i1
  %a17 = alloca i64
  %a12 = alloca i1
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  %call9 = call i64 @axm_int_eq(i64 %call5, i64 %call8)
  %cmp10 = icmp ne i64 %call9, 0
  %bin11 = xor i1 %cmp10, true
  br i1 %bin11, label %then13, label %else14
then13:
  store i1 false, ptr %a12
  br label %ifend15
else14:
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call16, ptr %a17
  br label %loop_header18
ifend15:
  %ld51 = load i1, ptr %a12
  ret i1 %ld51
loop_header18:
  %ld19 = load i64, ptr %a17
  %ld20 = load ptr, ptr %a1
  %call21 = call i64 @axm_vec_len(ptr %ld20)
  %call22 = call i64 @axm_int_from_i64(i64 %call21)
  %call23 = call i64 @axm_int_eq(i64 %ld19, i64 %call22)
  %cmp24 = icmp ne i64 %call23, 0
  br i1 %cmp24, label %then26, label %else27
then26:
  store i1 true, ptr %a25
  br label %ifend28
else27:
  %ld29 = load ptr, ptr %a1
  %ld30 = load i64, ptr %a17
  %call31 = call i64 @axm_int_to_index(i64 %ld30)
  %call32 = call i64 @axm_vec_at(ptr %ld29, i64 %call31)
  %ld33 = load ptr, ptr %a2
  %ld34 = load i64, ptr %a17
  %call35 = call i64 @axm_int_to_index(i64 %ld34)
  %call36 = call i64 @axm_vec_at(ptr %ld33, i64 %call35)
  %call37 = call i64 @axm_int_eq(i64 %call32, i64 %call36)
  %cmp38 = icmp ne i64 %call37, 0
  br i1 %cmp38, label %then40, label %else41
ifend28:
  %ld47 = load i1, ptr %a25
  store i1 %ld47, ptr %a48
  br label %loop_exit49
then40:
  %ld43 = load i64, ptr %a17
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call45 = call i64 @axm_int_add(i64 %ld43, i64 %call44)
  store i64 %call45, ptr %a17
  br label %loop_header18
else41:
  store i1 false, ptr %a39
  br label %ifend42
ifend42:
  %ld46 = load i1, ptr %a39
  store i1 %ld46, ptr %a25
  br label %ifend28
loop_exit49:
  %ld50 = load i1, ptr %a48
  store i1 %ld50, ptr %a12
  br label %ifend15
}


define internal ptr @axm_fn_tensor_shape_strides(ptr %p0) {
entry:
  %a45 = alloca ptr
  %a30 = alloca i64
  %a20 = alloca ptr
  %a14 = alloca i64
  %a12 = alloca i64
  %a10 = alloca ptr
  %a5 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %call4 = call i64 @axm_int_from_i64(i64 %call3)
  store i64 %call4, ptr %a5
  %ld6 = load i64, ptr %a5
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i64 @axm_int_to_i64(i64 %ld6)
  %call9 = call ptr @axm_vec_fill(i64 %call8, i64 %call7)
  store ptr %call9, ptr %a10
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call11, ptr %a12
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call13, ptr %a14
  br label %loop_header15
loop_header15:
  %ld16 = load i64, ptr %a12
  %ld17 = load i64, ptr %a5
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %ld17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %then21, label %else22
then21:
  %ld24 = load ptr, ptr %a10
  store ptr %ld24, ptr %a20
  br label %ifend23
else22:
  %ld25 = load i64, ptr %a5
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call27 = call i64 @axm_int_sub(i64 %ld25, i64 %call26)
  %ld28 = load i64, ptr %a12
  %call29 = call i64 @axm_int_sub(i64 %call27, i64 %ld28)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a10
  %ld32 = load i64, ptr %a30
  %call33 = call i64 @axm_int_to_index(i64 %ld32)
  %ld34 = load i64, ptr %a14
  call void @axm_vec_set(ptr %ld31, i64 %call33, i64 %ld34)
  %ld35 = load i64, ptr %a12
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call37 = call i64 @axm_int_add(i64 %ld35, i64 %call36)
  %ld38 = load i64, ptr %a14
  %ld39 = load ptr, ptr %a1
  %ld40 = load i64, ptr %a30
  %call41 = call i64 @axm_int_to_index(i64 %ld40)
  %call42 = call i64 @axm_vec_at(ptr %ld39, i64 %call41)
  %call43 = call i64 @axm_int_mul(i64 %ld38, i64 %call42)
  store i64 %call37, ptr %a12
  store i64 %call43, ptr %a14
  br label %loop_header15
ifend23:
  %ld44 = load ptr, ptr %a20
  store ptr %ld44, ptr %a45
  br label %loop_exit46
loop_exit46:
  %ld47 = load ptr, ptr %a45
  ret ptr %ld47
}


define internal ptr @axm_fn_tensor_broadcast_shape(ptr %p0, ptr %p1) {
entry:
  %a86 = alloca i64
  %a76 = alloca i64
  %a71 = alloca i64
  %a61 = alloca i64
  %a56 = alloca i64
  %a52 = alloca i64
  %a48 = alloca i64
  %a40 = alloca i64
  %a38 = alloca ptr
  %a32 = alloca ptr
  %a30 = alloca i64
  %a26 = alloca i64
  %a22 = alloca i64
  %a15 = alloca i64
  %a10 = alloca i64
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load i64, ptr %a6
  %ld12 = load i64, ptr %a10
  %call13 = call i32 @axm_int_cmp(i64 %ld11, i64 %ld12)
  %cmp14 = icmp eq i32 %call13, 2
  br i1 %cmp14, label %then16, label %else17
then16:
  %ld19 = load i64, ptr %a6
  store i64 %ld19, ptr %a15
  br label %ifend18
else17:
  %ld20 = load i64, ptr %a10
  store i64 %ld20, ptr %a15
  br label %ifend18
ifend18:
  %ld21 = load i64, ptr %a15
  store i64 %ld21, ptr %a22
  %ld23 = load i64, ptr %a22
  %ld24 = load i64, ptr %a6
  %call25 = call i64 @axm_int_sub(i64 %ld23, i64 %ld24)
  store i64 %call25, ptr %a26
  %ld27 = load i64, ptr %a22
  %ld28 = load i64, ptr %a10
  %call29 = call i64 @axm_int_sub(i64 %ld27, i64 %ld28)
  store i64 %call29, ptr %a30
  %call31 = call ptr @axm_vec_new(i64 0)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld34 = load i64, ptr %a22
  %call35 = call i64 @axm_int_from_i64(i64 0)
  %call36 = call i64 @axm_int_from_i64(i64 1)
  %call37 = call ptr @axm_range(i64 %call33, i64 %ld34, i64 %call36)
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
  %ld49 = load i64, ptr %a48
  %ld50 = load i64, ptr %a26
  %call51 = call i64 @axm_int_sub(i64 %ld49, i64 %ld50)
  store i64 %call51, ptr %a52
  %ld53 = load i64, ptr %a48
  %ld54 = load i64, ptr %a30
  %call55 = call i64 @axm_int_sub(i64 %ld53, i64 %ld54)
  store i64 %call55, ptr %a56
  %ld57 = load i64, ptr %a52
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call59 = call i32 @axm_int_cmp(i64 %ld57, i64 %call58)
  %cmp60 = icmp eq i32 %call59, 0
  br i1 %cmp60, label %then62, label %else63
iter_exit43:
  %ld116 = load ptr, ptr %a32
  ret ptr %ld116
then62:
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call65, ptr %a61
  br label %ifend64
else63:
  %ld66 = load ptr, ptr %a1
  %ld67 = load i64, ptr %a52
  %call68 = call i64 @axm_int_to_index(i64 %ld67)
  %call69 = call i64 @axm_vec_at(ptr %ld66, i64 %call68)
  store i64 %call69, ptr %a61
  br label %ifend64
ifend64:
  %ld70 = load i64, ptr %a61
  store i64 %ld70, ptr %a71
  %ld72 = load i64, ptr %a56
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call74 = call i32 @axm_int_cmp(i64 %ld72, i64 %call73)
  %cmp75 = icmp eq i32 %call74, 0
  br i1 %cmp75, label %then77, label %else78
then77:
  %call80 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call80, ptr %a76
  br label %ifend79
else78:
  %ld81 = load ptr, ptr %a2
  %ld82 = load i64, ptr %a56
  %call83 = call i64 @axm_int_to_index(i64 %ld82)
  %call84 = call i64 @axm_vec_at(ptr %ld81, i64 %call83)
  store i64 %call84, ptr %a76
  br label %ifend79
ifend79:
  %ld85 = load i64, ptr %a76
  store i64 %ld85, ptr %a86
  %ld87 = load i64, ptr %a71
  %ld88 = load i64, ptr %a86
  %call89 = call i64 @axm_int_eq(i64 %ld87, i64 %ld88)
  %cmp90 = icmp ne i64 %call89, 0
  br i1 %cmp90, label %then91, label %else92
then91:
  %ld94 = load ptr, ptr %a32
  %ld95 = load i64, ptr %a71
  call void @axm_vec_push(ptr %ld94, i64 %ld95)
  br label %ifend93
else92:
  %ld96 = load i64, ptr %a71
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call98 = call i64 @axm_int_eq(i64 %ld96, i64 %call97)
  %cmp99 = icmp ne i64 %call98, 0
  br i1 %cmp99, label %then100, label %else101
ifend93:
  %ld114 = load i64, ptr %a40
  %bin115 = add i64 %ld114, 1
  store i64 %bin115, ptr %a40
  br label %iter_hdr41
then100:
  %ld103 = load ptr, ptr %a32
  %ld104 = load i64, ptr %a86
  call void @axm_vec_push(ptr %ld103, i64 %ld104)
  br label %ifend102
else101:
  %ld105 = load i64, ptr %a86
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call107 = call i64 @axm_int_eq(i64 %ld105, i64 %call106)
  %cmp108 = icmp ne i64 %call107, 0
  br i1 %cmp108, label %then109, label %else110
ifend102:
  br label %ifend93
then109:
  %ld112 = load ptr, ptr %a32
  %ld113 = load i64, ptr %a71
  call void @axm_vec_push(ptr %ld112, i64 %ld113)
  br label %ifend111
else110:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_155)
  unreachable
ifend111:
  br label %ifend102
}


define internal ptr @axm_fn_tensor_bcast_strides(ptr %p0, ptr %p1) {
entry:
  %a58 = alloca i64
  %a53 = alloca i64
  %a48 = alloca i64
  %a35 = alloca i64
  %a27 = alloca i64
  %a25 = alloca ptr
  %a19 = alloca ptr
  %a17 = alloca ptr
  %a14 = alloca i64
  %a10 = alloca i64
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load ptr, ptr %a2
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load i64, ptr %a10
  %ld12 = load i64, ptr %a6
  %call13 = call i64 @axm_int_sub(i64 %ld11, i64 %ld12)
  store i64 %call13, ptr %a14
  %ld15 = load ptr, ptr %a1
  %call16 = call ptr @axm_fn_tensor_shape_strides(ptr %ld15)
  store ptr %call16, ptr %a17
  %call18 = call ptr @axm_vec_new(i64 0)
  store ptr %call18, ptr %a19
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld21 = load i64, ptr %a10
  %call22 = call i64 @axm_int_from_i64(i64 0)
  %call23 = call i64 @axm_int_from_i64(i64 1)
  %call24 = call ptr @axm_range(i64 %call20, i64 %ld21, i64 %call23)
  store ptr %call24, ptr %a25
  %call26 = call i64 @axm_vec_len(ptr %call24)
  store i64 0, ptr %a27
  br label %iter_hdr28
iter_hdr28:
  %ld31 = load i64, ptr %a27
  %cmp32 = icmp slt i64 %ld31, %call26
  br i1 %cmp32, label %iter_body29, label %iter_exit30
iter_body29:
  %ld33 = load ptr, ptr %a25
  %call34 = call i64 @axm_vec_at(ptr %ld33, i64 %ld31)
  store i64 %call34, ptr %a35
  %ld36 = load i64, ptr %a35
  %ld37 = load i64, ptr %a14
  %call38 = call i32 @axm_int_cmp(i64 %ld36, i64 %ld37)
  %cmp39 = icmp eq i32 %call38, 0
  br i1 %cmp39, label %then40, label %else41
iter_exit30:
  %ld82 = load ptr, ptr %a19
  ret ptr %ld82
then40:
  %ld43 = load ptr, ptr %a19
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %ld43, i64 %call44)
  br label %ifend42
else41:
  %ld45 = load i64, ptr %a35
  %ld46 = load i64, ptr %a14
  %call47 = call i64 @axm_int_sub(i64 %ld45, i64 %ld46)
  store i64 %call47, ptr %a48
  %ld49 = load ptr, ptr %a1
  %ld50 = load i64, ptr %a48
  %call51 = call i64 @axm_int_to_index(i64 %ld50)
  %call52 = call i64 @axm_vec_at(ptr %ld49, i64 %call51)
  store i64 %call52, ptr %a53
  %ld54 = load ptr, ptr %a2
  %ld55 = load i64, ptr %a35
  %call56 = call i64 @axm_int_to_index(i64 %ld55)
  %call57 = call i64 @axm_vec_at(ptr %ld54, i64 %call56)
  store i64 %call57, ptr %a58
  %ld59 = load i64, ptr %a53
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call61 = call i64 @axm_int_eq(i64 %ld59, i64 %call60)
  %cmp62 = icmp ne i64 %call61, 0
  br i1 %cmp62, label %then63, label %else64
ifend42:
  %ld80 = load i64, ptr %a27
  %bin81 = add i64 %ld80, 1
  store i64 %bin81, ptr %a27
  br label %iter_hdr28
then63:
  %ld66 = load ptr, ptr %a19
  %call67 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_vec_push(ptr %ld66, i64 %call67)
  br label %ifend65
else64:
  %ld68 = load i64, ptr %a53
  %ld69 = load i64, ptr %a58
  %call70 = call i64 @axm_int_eq(i64 %ld68, i64 %ld69)
  %cmp71 = icmp ne i64 %call70, 0
  br i1 %cmp71, label %then72, label %else73
ifend65:
  br label %ifend42
then72:
  %ld75 = load ptr, ptr %a19
  %ld76 = load ptr, ptr %a17
  %ld77 = load i64, ptr %a48
  %call78 = call i64 @axm_int_to_index(i64 %ld77)
  %call79 = call i64 @axm_vec_at(ptr %ld76, i64 %call78)
  call void @axm_vec_push(ptr %ld75, i64 %call79)
  br label %ifend74
else73:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_155)
  unreachable
ifend74:
  br label %ifend65
}


define internal i64 @axm_fn_tensor_flat_offset(ptr %p0, ptr %p1, ptr %p2, i64 %p3) {
entry:
  %a60 = alloca i64
  %a50 = alloca i64
  %a27 = alloca i64
  %a18 = alloca i64
  %a12 = alloca i64
  %a10 = alloca i64
  %a8 = alloca i64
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
  %call7 = call i64 @axm_int_from_i64(i64 %call6)
  store i64 %call7, ptr %a8
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call9, ptr %a10
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call11, ptr %a12
  br label %loop_header13
loop_header13:
  %ld14 = load i64, ptr %a10
  %ld15 = load i64, ptr %a8
  %call16 = call i64 @axm_int_eq(i64 %ld14, i64 %ld15)
  %cmp17 = icmp ne i64 %call16, 0
  br i1 %cmp17, label %then19, label %else20
then19:
  %ld22 = load i64, ptr %a12
  store i64 %ld22, ptr %a18
  br label %ifend21
else20:
  %ld23 = load ptr, ptr %a1
  %ld24 = load i64, ptr %a10
  %call25 = call i64 @axm_int_to_index(i64 %ld24)
  %call26 = call i64 @axm_vec_at(ptr %ld23, i64 %call25)
  store i64 %call26, ptr %a27
  %ld28 = load i64, ptr %a27
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call30 = call i64 @axm_int_eq(i64 %ld28, i64 %call29)
  %cmp31 = icmp ne i64 %call30, 0
  br i1 %cmp31, label %then32, label %else33
ifend21:
  %ld59 = load i64, ptr %a18
  store i64 %ld59, ptr %a60
  br label %loop_exit61
then32:
  %ld35 = load i64, ptr %a10
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call37 = call i64 @axm_int_add(i64 %ld35, i64 %call36)
  %ld38 = load i64, ptr %a12
  store i64 %call37, ptr %a10
  store i64 %ld38, ptr %a12
  br label %loop_header13
else33:
  %ld39 = load i64, ptr %a4
  %ld40 = load ptr, ptr %a3
  %ld41 = load i64, ptr %a10
  %call42 = call i64 @axm_int_to_index(i64 %ld41)
  %call43 = call i64 @axm_vec_at(ptr %ld40, i64 %call42)
  %call44 = call i64 @axm_int_div(i64 %ld39, i64 %call43)
  %ld45 = load ptr, ptr %a2
  %ld46 = load i64, ptr %a10
  %call47 = call i64 @axm_int_to_index(i64 %ld46)
  %call48 = call i64 @axm_vec_at(ptr %ld45, i64 %call47)
  %call49 = call i64 @axm_int_mod(i64 %call44, i64 %call48)
  store i64 %call49, ptr %a50
  %ld51 = load i64, ptr %a10
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call53 = call i64 @axm_int_add(i64 %ld51, i64 %call52)
  %ld54 = load i64, ptr %a12
  %ld55 = load i64, ptr %a50
  %ld56 = load i64, ptr %a27
  %call57 = call i64 @axm_int_mul(i64 %ld55, i64 %ld56)
  %call58 = call i64 @axm_int_add(i64 %ld54, i64 %call57)
  store i64 %call53, ptr %a10
  store i64 %call58, ptr %a12
  br label %loop_header13
ifend34:
  unreachable
loop_exit61:
  %ld62 = load i64, ptr %a60
  ret i64 %ld62
}


define internal i64 @axm_fn_tensor_concat_base(ptr %p0, ptr %p1, ptr %p2, i64 %p3, i64 %p4) {
entry:
  %a59 = alloca i64
  %a46 = alloca i64
  %a19 = alloca i64
  %a13 = alloca i64
  %a11 = alloca i64
  %a9 = alloca i64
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
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  br label %loop_header14
loop_header14:
  %ld15 = load i64, ptr %a11
  %ld16 = load i64, ptr %a9
  %call17 = call i64 @axm_int_eq(i64 %ld15, i64 %ld16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  %ld23 = load i64, ptr %a13
  store i64 %ld23, ptr %a19
  br label %ifend22
else21:
  %ld24 = load i64, ptr %a11
  %ld25 = load i64, ptr %a5
  %call26 = call i64 @axm_int_eq(i64 %ld24, i64 %ld25)
  %cmp27 = icmp ne i64 %call26, 0
  br i1 %cmp27, label %then28, label %else29
ifend22:
  %ld58 = load i64, ptr %a19
  store i64 %ld58, ptr %a59
  br label %loop_exit60
then28:
  %ld31 = load i64, ptr %a11
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call33 = call i64 @axm_int_add(i64 %ld31, i64 %call32)
  %ld34 = load i64, ptr %a13
  store i64 %call33, ptr %a11
  store i64 %ld34, ptr %a13
  br label %loop_header14
else29:
  %ld35 = load i64, ptr %a4
  %ld36 = load ptr, ptr %a3
  %ld37 = load i64, ptr %a11
  %call38 = call i64 @axm_int_to_index(i64 %ld37)
  %call39 = call i64 @axm_vec_at(ptr %ld36, i64 %call38)
  %call40 = call i64 @axm_int_div(i64 %ld35, i64 %call39)
  %ld41 = load ptr, ptr %a2
  %ld42 = load i64, ptr %a11
  %call43 = call i64 @axm_int_to_index(i64 %ld42)
  %call44 = call i64 @axm_vec_at(ptr %ld41, i64 %call43)
  %call45 = call i64 @axm_int_mod(i64 %call40, i64 %call44)
  store i64 %call45, ptr %a46
  %ld47 = load i64, ptr %a11
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call49 = call i64 @axm_int_add(i64 %ld47, i64 %call48)
  %ld50 = load i64, ptr %a13
  %ld51 = load i64, ptr %a46
  %ld52 = load ptr, ptr %a1
  %ld53 = load i64, ptr %a11
  %call54 = call i64 @axm_int_to_index(i64 %ld53)
  %call55 = call i64 @axm_vec_at(ptr %ld52, i64 %call54)
  %call56 = call i64 @axm_int_mul(i64 %ld51, i64 %call55)
  %call57 = call i64 @axm_int_add(i64 %ld50, i64 %call56)
  store i64 %call49, ptr %a11
  store i64 %call57, ptr %a13
  br label %loop_header14
ifend30:
  unreachable
loop_exit60:
  %ld61 = load i64, ptr %a59
  ret i64 %ld61
}


define internal double @axm_fn_tensor_pow_real(double %p0, double %p1) {
entry:
  %a81 = alloca double
  %a74 = alloca i64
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
  %ld91 = load double, ptr %a5
  ret double %ld91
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
  %ld90 = load double, ptr %a20
  store double %ld90, ptr %a5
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
  %call73 = call i64 @axm_int_from_i64(i64 %call72)
  store i64 %call73, ptr %a74
  %ld75 = load i64, ptr %a74
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call77 = call i64 @axm_int_mod(i64 %ld75, i64 %call76)
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call79 = call i64 @axm_int_eq(i64 %call77, i64 %call78)
  %cmp80 = icmp ne i64 %call79, 0
  br i1 %cmp80, label %then82, label %else83
else62:
  store double 0x7FF8000000000000, ptr %a60
  br label %ifend63
ifend63:
  %ld89 = load double, ptr %a60
  store double %ld89, ptr %a20
  br label %ifend23
then82:
  %ld85 = load double, ptr %a70
  store double %ld85, ptr %a81
  br label %ifend84
else83:
  %ld86 = load double, ptr %a70
  %bin87 = fsub double 0.0, %ld86
  store double %bin87, ptr %a81
  br label %ifend84
ifend84:
  %ld88 = load double, ptr %a81
  store double %ld88, ptr %a60
  br label %ifend63
}


define internal i64 @axm_fn_cuda_shape_size(ptr %p0) {
entry:
  %a28 = alloca i64
  %a13 = alloca i64
  %a5 = alloca i64
  %a3 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call2, ptr %a3
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call4, ptr %a5
  br label %loop_header6
loop_header6:
  %ld7 = load i64, ptr %a3
  %ld8 = load ptr, ptr %a1
  %call9 = call i64 @axm_vec_len(ptr %ld8)
  %call10 = call i64 @axm_int_from_i64(i64 %call9)
  %call11 = call i64 @axm_int_eq(i64 %ld7, i64 %call10)
  %cmp12 = icmp ne i64 %call11, 0
  br i1 %cmp12, label %then14, label %else15
then14:
  %ld17 = load i64, ptr %a5
  store i64 %ld17, ptr %a13
  br label %ifend16
else15:
  %ld18 = load i64, ptr %a3
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call20 = call i64 @axm_int_add(i64 %ld18, i64 %call19)
  %ld21 = load i64, ptr %a5
  %ld22 = load ptr, ptr %a1
  %ld23 = load i64, ptr %a3
  %call24 = call i64 @axm_int_to_index(i64 %ld23)
  %call25 = call i64 @axm_vec_at(ptr %ld22, i64 %call24)
  %call26 = call i64 @axm_int_mul(i64 %ld21, i64 %call25)
  store i64 %call20, ptr %a3
  store i64 %call26, ptr %a5
  br label %loop_header6
ifend16:
  %ld27 = load i64, ptr %a13
  store i64 %ld27, ptr %a28
  br label %loop_exit29
loop_exit29:
  %ld30 = load i64, ptr %a28
  ret i64 %ld30
}


define internal i64 @axm_fn_cuda_grid(i64 %p0) {
entry:
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_156)
  %call4 = call i64 @axm_int_add(i64 %ld2, i64 %call3)
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_157)
  %call6 = call i64 @axm_int_div(i64 %call4, i64 %call5)
  ret i64 %call6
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
  %a77 = alloca i1
  %a39 = alloca i1
  %a38 = alloca i64
  %a33 = alloca i64
  %a28 = alloca i64
  %a15 = alloca i64
  %a13 = alloca i64
  %a11 = alloca i64
  %a9 = alloca i64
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
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  store i64 %call8, ptr %a9
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call10, ptr %a11
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call12, ptr %a13
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call14, ptr %a15
  br label %loop_header16
loop_header16:
  %ld17 = load i64, ptr %a11
  %ld18 = load i64, ptr %a9
  %call19 = call i32 @axm_int_cmp(i64 %ld17, i64 %ld18)
  %cmp20 = icmp eq i32 %call19, 0
  br i1 %cmp20, label %then21, label %else22
then21:
  %ld24 = load ptr, ptr %a1
  %ld25 = load i64, ptr %a11
  %call26 = call i64 @axm_int_to_index(i64 %ld25)
  %call27 = call i64 @axm_vec_at(ptr %ld24, i64 %call26)
  store i64 %call27, ptr %a28
  %ld29 = load ptr, ptr %a2
  %ld30 = load i64, ptr %a11
  %call31 = call i64 @axm_int_to_index(i64 %ld30)
  %call32 = call i64 @axm_vec_at(ptr %ld29, i64 %call31)
  store i64 %call32, ptr %a33
  %ld34 = load ptr, ptr %a3
  %ld35 = load i64, ptr %a11
  %call36 = call i64 @axm_int_to_index(i64 %ld35)
  %call37 = call i64 @axm_vec_at(ptr %ld34, i64 %call36)
  store i64 %call37, ptr %a38
  %ld41 = load i64, ptr %a28
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call43 = call i32 @axm_int_cmp(i64 %ld41, i64 %call42)
  %cmp44 = icmp ne i32 %call43, 2
  br i1 %cmp44, label %logic_short46, label %logic_next45
else22:
  %ld79 = load i64, ptr %a13
  %ld80 = load i64, ptr %a4
  %call81 = call i32 @axm_int_cmp(i64 %ld79, i64 %ld80)
  %cmp82 = icmp ne i32 %call81, 0
  br i1 %cmp82, label %logic_short84, label %logic_next83
ifend23:
  br label %loop_exit92
logic_end40:
  %ld57 = load i1, ptr %a39
  br i1 %ld57, label %when_then58, label %when_end59
logic_next45:
  %ld47 = load i64, ptr %a33
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call49 = call i32 @axm_int_cmp(i64 %ld47, i64 %call48)
  %cmp50 = icmp eq i32 %call49, 0
  br i1 %cmp50, label %logic_short52, label %logic_next51
logic_short46:
  store i1 true, ptr %a39
  br label %logic_end40
logic_next51:
  %ld53 = load i64, ptr %a38
  %call54 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call55 = call i32 @axm_int_cmp(i64 %ld53, i64 %call54)
  %cmp56 = icmp eq i32 %call55, 0
  store i1 %cmp56, ptr %a39
  br label %logic_end40
logic_short52:
  store i1 true, ptr %a39
  br label %logic_end40
when_then58:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_158)
  unreachable
when_end59:
  %ld60 = load i64, ptr %a11
  %call61 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call62 = call i64 @axm_int_add(i64 %ld60, i64 %call61)
  %ld63 = load i64, ptr %a13
  %ld64 = load i64, ptr %a28
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call66 = call i64 @axm_int_sub(i64 %ld64, i64 %call65)
  %ld67 = load i64, ptr %a33
  %call68 = call i64 @axm_int_mul(i64 %call66, i64 %ld67)
  %call69 = call i64 @axm_int_add(i64 %ld63, i64 %call68)
  %ld70 = load i64, ptr %a15
  %ld71 = load i64, ptr %a28
  %call72 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call73 = call i64 @axm_int_sub(i64 %ld71, i64 %call72)
  %ld74 = load i64, ptr %a38
  %call75 = call i64 @axm_int_mul(i64 %call73, i64 %ld74)
  %call76 = call i64 @axm_int_add(i64 %ld70, i64 %call75)
  store i64 %call62, ptr %a11
  store i64 %call69, ptr %a13
  store i64 %call76, ptr %a15
  br label %loop_header16
logic_end78:
  %ld89 = load i1, ptr %a77
  br i1 %ld89, label %when_then90, label %when_end91
logic_next83:
  %ld85 = load i64, ptr %a15
  %ld86 = load i64, ptr %a5
  %call87 = call i32 @axm_int_cmp(i64 %ld85, i64 %ld86)
  %cmp88 = icmp ne i32 %call87, 0
  store i1 %cmp88, ptr %a77
  br label %logic_end78
logic_short84:
  store i1 true, ptr %a77
  br label %logic_end78
when_then90:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_159)
  unreachable
when_end91:
  br label %ifend23
loop_exit92:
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call11 = call i32 @axm_int_cmp(i64 %ld9, i64 %call10)
  %cmp12 = icmp eq i32 %call11, 2
  br i1 %cmp12, label %when_then13, label %when_end14
when_then13:
  %call15 = call i64 @axm_fn_cuda_module()
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %call18 = call i64 @axm_fn_cuda_grid(i64 %ld17)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_157)
  %call22 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld26 = load ptr, ptr %a3
  %ld27 = load ptr, ptr %a4
  %ld28 = load ptr, ptr %a5
  %ld29 = load ptr, ptr %a6
  %ld30 = load ptr, ptr %a7
  %ld31 = load ptr, ptr %a8
  %call32 = call i64 @axm_cuda_launch(i64 %call15, ptr %ld16, i64 %call18, i64 %call19, i64 %call20, i64 %call21, i64 %call22, i64 %call23, i64 %call24, i64 0, ptr %ld26, ptr %ld27, ptr %ld28, ptr %ld29, ptr %ld30, ptr %ld31)
  call void @axm_fn_cuda_check(i64 %call32)
  br label %when_end14
when_end14:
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call11 = call i32 @axm_int_cmp(i64 %ld9, i64 %call10)
  %cmp12 = icmp eq i32 %call11, 2
  br i1 %cmp12, label %when_then13, label %when_end14
when_then13:
  %call15 = call i64 @axm_fn_cuda_module()
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %call18 = call i64 @axm_fn_cuda_grid(i64 %ld17)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_157)
  %call22 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld26 = load ptr, ptr %a3
  %ld27 = load ptr, ptr %a4
  %ld28 = load ptr, ptr %a5
  %ld29 = load ptr, ptr %a6
  %ld30 = load ptr, ptr %a7
  %ld31 = load ptr, ptr %a8
  %call32 = call i64 @axm_cuda_launch(i64 %call15, ptr %ld16, i64 %call18, i64 %call19, i64 %call20, i64 %call21, i64 %call22, i64 %call23, i64 %call24, i64 1, ptr %ld26, ptr %ld27, ptr %ld28, ptr %ld29, ptr %ld30, ptr %ld31)
  call void @axm_fn_cuda_check(i64 %call32)
  br label %when_end14
when_end14:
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld18 = load ptr, ptr %a2
  %ld19 = load ptr, ptr %a3
  %ld20 = load ptr, ptr %a4
  %ld21 = load ptr, ptr %a5
  %ld22 = load ptr, ptr %a6
  %ld23 = load ptr, ptr %a7
  %call24 = call i64 @axm_cuda_launch(i64 %call8, ptr %ld9, i64 %call10, i64 %call11, i64 %call12, i64 %call13, i64 %call14, i64 %call15, i64 %call16, i64 0, ptr %ld18, ptr %ld19, ptr %ld20, ptr %ld21, ptr %ld22, ptr %ld23)
  call void @axm_fn_cuda_check(i64 %call24)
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld18 = load ptr, ptr %a2
  %ld19 = load ptr, ptr %a3
  %ld20 = load ptr, ptr %a4
  %ld21 = load ptr, ptr %a5
  %ld22 = load ptr, ptr %a6
  %ld23 = load ptr, ptr %a7
  %call24 = call i64 @axm_cuda_launch(i64 %call8, ptr %ld9, i64 %call10, i64 %call11, i64 %call12, i64 %call13, i64 %call14, i64 %call15, i64 %call16, i64 1, ptr %ld18, ptr %ld19, ptr %ld20, ptr %ld21, ptr %ld22, ptr %ld23)
  call void @axm_fn_cuda_check(i64 %call24)
  ret void
}


define internal ptr @axm_fn_cuda_status() {
entry:
  %call1 = call ptr @axm_cuda_probe()
  ret ptr %call1
}


define internal i1 @axm_fn_cuda_available_x003F() {
entry:
  %call1 = call ptr @axm_cuda_probe()
  %call2 = call i64 @axm_str_starts_with(ptr %call1, ptr @axm_str_160)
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
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call i64 @axm_int_eq(i64 %ld2, i64 %call3)
  %cmp5 = icmp ne i64 %call4, 0
  %bin6 = xor i1 %cmp5, true
  br i1 %bin6, label %when_then7, label %when_end8
when_then7:
  %call9 = call ptr @axm_cuda_error()
  %call10 = call ptr @axm_vec_new(i64 0)
  %cast11 = ptrtoint ptr %call9 to i64
  call void @axm_vec_push(ptr %call10, i64 %cast11)
  %call12 = call ptr @axm_fmt(ptr @axm_str_161, ptr %call10)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call12)
  unreachable
when_end8:
  ret void
}


define internal i64 @axm_fn_cuda_module() {
entry:
  %a16 = alloca i64
  %a9 = alloca i64
  %a3 = alloca i64
  %ld1 = load ptr, ptr @axm_g_cuda_module_handle
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  store i64 %call2, ptr %a3
  %ld4 = load i64, ptr %a3
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call6 = call i64 @axm_int_eq(i64 %ld4, i64 %call5)
  %cmp7 = icmp ne i64 %call6, 0
  %bin8 = xor i1 %cmp7, true
  br i1 %bin8, label %then10, label %else11
then10:
  %ld13 = load i64, ptr %a3
  store i64 %ld13, ptr %a9
  br label %ifend12
else11:
  %call14 = call ptr @axm_resource_text(ptr @axm_res_1, i64 20333)
  %call15 = call i64 @axm_cuda_compile(ptr @axm_str_162, ptr %call14)
  store i64 %call15, ptr %a16
  %ld17 = load i64, ptr %a16
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call19 = call i64 @axm_int_eq(i64 %ld17, i64 %call18)
  %cmp20 = icmp ne i64 %call19, 0
  br i1 %cmp20, label %when_then21, label %when_end22
ifend12:
  %ld30 = load i64, ptr %a9
  ret i64 %ld30
when_then21:
  %call23 = call ptr @axm_cuda_error()
  %call24 = call ptr @axm_vec_new(i64 0)
  %cast25 = ptrtoint ptr %call23 to i64
  call void @axm_vec_push(ptr %call24, i64 %cast25)
  %call26 = call ptr @axm_fmt(ptr @axm_str_161, ptr %call24)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call26)
  unreachable
when_end22:
  %ld27 = load ptr, ptr @axm_g_cuda_module_handle
  %ld28 = load i64, ptr %a16
  call void @axm_ref_set(ptr %ld27, i64 %ld28)
  %ld29 = load i64, ptr %a16
  store i64 %ld29, ptr %a9
  br label %ifend12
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call11 = call i32 @axm_int_cmp(i64 %ld9, i64 %call10)
  %cmp12 = icmp eq i32 %call11, 2
  br i1 %cmp12, label %when_then13, label %when_end14
when_then13:
  %call15 = call i64 @axm_fn_cuda_module()
  %ld16 = load ptr, ptr %a1
  %ld17 = load i64, ptr %a2
  %call18 = call i64 @axm_fn_cuda_grid(i64 %ld17)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_157)
  %call22 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld26 = load ptr, ptr %a3
  %ld27 = load ptr, ptr %a4
  %ld28 = load ptr, ptr %a5
  %ld29 = load ptr, ptr %a6
  %ld30 = load ptr, ptr %a7
  %ld31 = load ptr, ptr %a8
  %call32 = call i64 @axm_cuda_launch(i64 %call15, ptr %ld16, i64 %call18, i64 %call19, i64 %call20, i64 %call21, i64 %call22, i64 %call23, i64 %call24, i64 2, ptr %ld26, ptr %ld27, ptr %ld28, ptr %ld29, ptr %ld30, ptr %ld31)
  call void @axm_fn_cuda_check(i64 %call32)
  br label %when_end14
when_end14:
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call12 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld18 = load ptr, ptr %a2
  %ld19 = load ptr, ptr %a3
  %ld20 = load ptr, ptr %a4
  %ld21 = load ptr, ptr %a5
  %ld22 = load ptr, ptr %a6
  %ld23 = load ptr, ptr %a7
  %call24 = call i64 @axm_cuda_launch(i64 %call8, ptr %ld9, i64 %call10, i64 %call11, i64 %call12, i64 %call13, i64 %call14, i64 %call15, i64 %call16, i64 2, ptr %ld18, ptr %ld19, ptr %ld20, ptr %ld21, ptr %ld22, ptr %ld23)
  call void @axm_fn_cuda_check(i64 %call24)
  ret void
}


define internal ptr @axm_fn_cuda_f16_unary(i64 %p0, ptr %p1) {
entry:
  %a37 = alloca ptr
  %a32 = alloca ptr
  %a27 = alloca ptr
  %a22 = alloca ptr
  %a11 = alloca ptr
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load i64, ptr %a6
  %cast8 = sext i16 0 to i64
  %call9 = call i64 @axm_int_to_i64(i64 %ld7)
  %call10 = call ptr @axm_vec_fill(i64 %call9, i64 %cast8)
  store ptr %call10, ptr %a11
  %ld12 = load i64, ptr %a6
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %when_then16, label %when_end17
when_then16:
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call20 = call i64 @axm_int_to_i64(i64 %call18)
  %call21 = call ptr @axm_vec_fill(i64 %call20, i64 %call19)
  store ptr %call21, ptr %a22
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld24 = load i64, ptr %a6
  %call25 = call i64 @axm_int_to_i64(i64 %call23)
  %call26 = call ptr @axm_vec_fill(i64 %call25, i64 %ld24)
  store ptr %call26, ptr %a27
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld29 = load i64, ptr %a6
  %call30 = call i64 @axm_int_to_i64(i64 %call28)
  %call31 = call ptr @axm_vec_fill(i64 %call30, i64 %ld29)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast34 = bitcast double 0.0 to i64
  %call35 = call i64 @axm_int_to_i64(i64 %call33)
  %call36 = call ptr @axm_vec_fill(i64 %call35, i64 %cast34)
  store ptr %call36, ptr %a37
  %ld38 = load ptr, ptr %a22
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i64 @axm_int_to_index(i64 %call39)
  %ld41 = load i64, ptr %a6
  call void @axm_vec_set(ptr %ld38, i64 %call40, i64 %ld41)
  %ld42 = load ptr, ptr %a22
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_to_index(i64 %call43)
  %ld45 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld42, i64 %call44, i64 %ld45)
  %ld46 = load i64, ptr %a6
  %ld47 = load ptr, ptr %a2
  %ld48 = load ptr, ptr %a27
  %ld49 = load ptr, ptr %a11
  %ld50 = load ptr, ptr %a32
  %ld51 = load ptr, ptr %a22
  %ld52 = load ptr, ptr %a37
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_163, i64 %ld46, ptr %ld47, ptr %ld48, ptr %ld49, ptr %ld50, ptr %ld51, ptr %ld52)
  br label %when_end17
when_end17:
  %ld53 = load ptr, ptr %a11
  ret ptr %ld53
}


define internal ptr @axm_fn_cuda_f16_binary(i64 %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5) {
entry:
  %a118 = alloca i64
  %a110 = alloca i64
  %a108 = alloca ptr
  %a90 = alloca ptr
  %a86 = alloca ptr
  %a81 = alloca ptr
  %a76 = alloca ptr
  %a71 = alloca ptr
  %a60 = alloca ptr
  %a20 = alloca i1
  %a13 = alloca i64
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a4
  %call12 = call i64 @axm_fn_cuda_shape_size(ptr %ld11)
  store i64 %call12, ptr %a13
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp eq i32 %call16, 2
  br i1 %cmp17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_164)
  unreachable
when_end19:
  %ld22 = load ptr, ptr %a5
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %call24 = call i64 @axm_int_from_i64(i64 %call23)
  %ld25 = load i64, ptr %a10
  %call26 = call i64 @axm_int_eq(i64 %call24, i64 %ld25)
  %cmp27 = icmp ne i64 %call26, 0
  %bin28 = xor i1 %cmp27, true
  br i1 %bin28, label %logic_short30, label %logic_next29
logic_end21:
  %ld38 = load i1, ptr %a20
  br i1 %ld38, label %when_then39, label %when_end40
logic_next29:
  %ld31 = load ptr, ptr %a6
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %ld34 = load i64, ptr %a10
  %call35 = call i64 @axm_int_eq(i64 %call33, i64 %ld34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  store i1 %bin37, ptr %a20
  br label %logic_end21
logic_short30:
  store i1 true, ptr %a20
  br label %logic_end21
when_then39:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_165)
  unreachable
when_end40:
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call43 = call i32 @axm_int_cmp(i64 %ld41, i64 %call42)
  %cmp44 = icmp eq i32 %call43, 2
  br i1 %cmp44, label %when_then45, label %when_end46
when_then45:
  %ld47 = load ptr, ptr %a4
  %ld48 = load ptr, ptr %a5
  %ld49 = load ptr, ptr %a6
  %ld50 = load ptr, ptr %a2
  %call51 = call i64 @axm_vec_len(ptr %ld50)
  %call52 = call i64 @axm_int_from_i64(i64 %call51)
  %ld53 = load ptr, ptr %a3
  %call54 = call i64 @axm_vec_len(ptr %ld53)
  %call55 = call i64 @axm_int_from_i64(i64 %call54)
  call void @axm_fn_cuda_validate_binary(ptr %ld47, ptr %ld48, ptr %ld49, i64 %call52, i64 %call55)
  br label %when_end46
when_end46:
  %ld56 = load i64, ptr %a13
  %cast57 = sext i16 0 to i64
  %call58 = call i64 @axm_int_to_i64(i64 %ld56)
  %call59 = call ptr @axm_vec_fill(i64 %call58, i64 %cast57)
  store ptr %call59, ptr %a60
  %ld61 = load i64, ptr %a13
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call63 = call i32 @axm_int_cmp(i64 %ld61, i64 %call62)
  %cmp64 = icmp eq i32 %call63, 2
  br i1 %cmp64, label %when_then65, label %when_end66
when_then65:
  %call67 = call i64 @axm_int_from_str(ptr @axm_str_166)
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call69 = call i64 @axm_int_to_i64(i64 %call67)
  %call70 = call ptr @axm_vec_fill(i64 %call69, i64 %call68)
  store ptr %call70, ptr %a71
  %call72 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call74 = call i64 @axm_int_to_i64(i64 %call72)
  %call75 = call ptr @axm_vec_fill(i64 %call74, i64 %call73)
  store ptr %call75, ptr %a76
  %call77 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld78 = load i64, ptr %a13
  %call79 = call i64 @axm_int_to_i64(i64 %call77)
  %call80 = call ptr @axm_vec_fill(i64 %call79, i64 %ld78)
  store ptr %call80, ptr %a81
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast83 = bitcast double 0.0 to i64
  %call84 = call i64 @axm_int_to_i64(i64 %call82)
  %call85 = call ptr @axm_vec_fill(i64 %call84, i64 %cast83)
  store ptr %call85, ptr %a86
  %ld87 = load ptr, ptr %a2
  %ld88 = load ptr, ptr %a3
  %call89 = call ptr @axm_fn_cuda_flat_f16_2(ptr %ld87, ptr %ld88)
  store ptr %call89, ptr %a90
  %ld91 = load ptr, ptr %a71
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call93 = call i64 @axm_int_to_index(i64 %call92)
  %ld94 = load i64, ptr %a13
  call void @axm_vec_set(ptr %ld91, i64 %call93, i64 %ld94)
  %ld95 = load ptr, ptr %a71
  %call96 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call97 = call i64 @axm_int_to_index(i64 %call96)
  %ld98 = load i64, ptr %a10
  call void @axm_vec_set(ptr %ld95, i64 %call97, i64 %ld98)
  %ld99 = load ptr, ptr %a71
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call101 = call i64 @axm_int_to_index(i64 %call100)
  %ld102 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld99, i64 %call101, i64 %ld102)
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld104 = load i64, ptr %a10
  %call105 = call i64 @axm_int_from_i64(i64 0)
  %call106 = call i64 @axm_int_from_i64(i64 1)
  %call107 = call ptr @axm_range(i64 %call103, i64 %ld104, i64 %call106)
  store ptr %call107, ptr %a108
  %call109 = call i64 @axm_vec_len(ptr %call107)
  store i64 0, ptr %a110
  br label %iter_hdr111
when_end66:
  %ld167 = load ptr, ptr %a60
  ret ptr %ld167
iter_hdr111:
  %ld114 = load i64, ptr %a110
  %cmp115 = icmp slt i64 %ld114, %call109
  br i1 %cmp115, label %iter_body112, label %iter_exit113
iter_body112:
  %ld116 = load ptr, ptr %a108
  %call117 = call i64 @axm_vec_at(ptr %ld116, i64 %ld114)
  store i64 %call117, ptr %a118
  %ld119 = load ptr, ptr %a71
  %call120 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %ld121 = load i64, ptr %a118
  %call122 = call i64 @axm_int_add(i64 %call120, i64 %ld121)
  %call123 = call i64 @axm_int_to_index(i64 %call122)
  %ld124 = load ptr, ptr %a4
  %ld125 = load i64, ptr %a118
  %call126 = call i64 @axm_int_to_index(i64 %ld125)
  %call127 = call i64 @axm_vec_at(ptr %ld124, i64 %call126)
  call void @axm_vec_set(ptr %ld119, i64 %call123, i64 %call127)
  %ld128 = load ptr, ptr %a71
  %call129 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %ld130 = load i64, ptr %a118
  %call131 = call i64 @axm_int_add(i64 %call129, i64 %ld130)
  %call132 = call i64 @axm_int_to_index(i64 %call131)
  %ld133 = load ptr, ptr %a5
  %ld134 = load i64, ptr %a118
  %call135 = call i64 @axm_int_to_index(i64 %ld134)
  %call136 = call i64 @axm_vec_at(ptr %ld133, i64 %call135)
  call void @axm_vec_set(ptr %ld128, i64 %call132, i64 %call136)
  %ld137 = load ptr, ptr %a71
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_167)
  %ld139 = load i64, ptr %a118
  %call140 = call i64 @axm_int_add(i64 %call138, i64 %ld139)
  %call141 = call i64 @axm_int_to_index(i64 %call140)
  %ld142 = load ptr, ptr %a6
  %ld143 = load i64, ptr %a118
  %call144 = call i64 @axm_int_to_index(i64 %ld143)
  %call145 = call i64 @axm_vec_at(ptr %ld142, i64 %call144)
  call void @axm_vec_set(ptr %ld137, i64 %call141, i64 %call145)
  %ld146 = load i64, ptr %a110
  %bin147 = add i64 %ld146, 1
  store i64 %bin147, ptr %a110
  br label %iter_hdr111
iter_exit113:
  %ld148 = load ptr, ptr %a76
  %call149 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call150 = call i64 @axm_int_to_index(i64 %call149)
  %ld151 = load ptr, ptr %a2
  %call152 = call i64 @axm_vec_len(ptr %ld151)
  %call153 = call i64 @axm_int_from_i64(i64 %call152)
  call void @axm_vec_set(ptr %ld148, i64 %call150, i64 %call153)
  %ld154 = load ptr, ptr %a76
  %call155 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call156 = call i64 @axm_int_to_index(i64 %call155)
  %ld157 = load ptr, ptr %a3
  %call158 = call i64 @axm_vec_len(ptr %ld157)
  %call159 = call i64 @axm_int_from_i64(i64 %call158)
  call void @axm_vec_set(ptr %ld154, i64 %call156, i64 %call159)
  %ld160 = load i64, ptr %a13
  %ld161 = load ptr, ptr %a90
  %ld162 = load ptr, ptr %a76
  %ld163 = load ptr, ptr %a60
  %ld164 = load ptr, ptr %a81
  %ld165 = load ptr, ptr %a71
  %ld166 = load ptr, ptr %a86
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_168, i64 %ld160, ptr %ld161, ptr %ld162, ptr %ld163, ptr %ld164, ptr %ld165, ptr %ld166)
  br label %when_end66
}


define internal ptr @axm_fn_cuda_f16_matmul(ptr %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a84 = alloca ptr
  %a80 = alloca ptr
  %a75 = alloca ptr
  %a68 = alloca ptr
  %a63 = alloca ptr
  %a58 = alloca ptr
  %a27 = alloca i1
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call10 = call i32 @axm_int_cmp(i64 %ld8, i64 %call9)
  %cmp11 = icmp ne i32 %call10, 2
  br i1 %cmp11, label %logic_short13, label %logic_next12
logic_end7:
  %ld24 = load i1, ptr %a6
  br i1 %ld24, label %when_then25, label %when_end26
logic_next12:
  %ld14 = load i64, ptr %a4
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %logic_short19, label %logic_next18
logic_short13:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next18:
  %ld20 = load i64, ptr %a5
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i32 @axm_int_cmp(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i32 %call22, 2
  store i1 %cmp23, ptr %a6
  br label %logic_end7
logic_short19:
  store i1 true, ptr %a6
  br label %logic_end7
when_then25:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_169)
  unreachable
when_end26:
  %ld29 = load ptr, ptr %a1
  %call30 = call i64 @axm_vec_len(ptr %ld29)
  %call31 = call i64 @axm_int_from_i64(i64 %call30)
  %ld32 = load i64, ptr %a3
  %ld33 = load i64, ptr %a5
  %call34 = call i64 @axm_int_mul(i64 %ld32, i64 %ld33)
  %call35 = call i64 @axm_int_eq(i64 %call31, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  br i1 %bin37, label %logic_short39, label %logic_next38
logic_end28:
  %ld49 = load i1, ptr %a27
  br i1 %ld49, label %when_then50, label %when_end51
logic_next38:
  %ld40 = load ptr, ptr %a2
  %call41 = call i64 @axm_vec_len(ptr %ld40)
  %call42 = call i64 @axm_int_from_i64(i64 %call41)
  %ld43 = load i64, ptr %a5
  %ld44 = load i64, ptr %a4
  %call45 = call i64 @axm_int_mul(i64 %ld43, i64 %ld44)
  %call46 = call i64 @axm_int_eq(i64 %call42, i64 %call45)
  %cmp47 = icmp ne i64 %call46, 0
  %bin48 = xor i1 %cmp47, true
  store i1 %bin48, ptr %a27
  br label %logic_end28
logic_short39:
  store i1 true, ptr %a27
  br label %logic_end28
when_then50:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_170)
  unreachable
when_end51:
  %ld52 = load i64, ptr %a3
  %ld53 = load i64, ptr %a4
  %call54 = call i64 @axm_int_mul(i64 %ld52, i64 %ld53)
  %cast55 = sext i16 0 to i64
  %call56 = call i64 @axm_int_to_i64(i64 %call54)
  %call57 = call ptr @axm_vec_fill(i64 %call56, i64 %cast55)
  store ptr %call57, ptr %a58
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call61 = call i64 @axm_int_to_i64(i64 %call59)
  %call62 = call ptr @axm_vec_fill(i64 %call61, i64 %call60)
  store ptr %call62, ptr %a63
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call66 = call i64 @axm_int_to_i64(i64 %call64)
  %call67 = call ptr @axm_vec_fill(i64 %call66, i64 %call65)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld70 = load i64, ptr %a3
  %ld71 = load i64, ptr %a4
  %call72 = call i64 @axm_int_mul(i64 %ld70, i64 %ld71)
  %call73 = call i64 @axm_int_to_i64(i64 %call69)
  %call74 = call ptr @axm_vec_fill(i64 %call73, i64 %call72)
  store ptr %call74, ptr %a75
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast77 = bitcast double 0.0 to i64
  %call78 = call i64 @axm_int_to_i64(i64 %call76)
  %call79 = call ptr @axm_vec_fill(i64 %call78, i64 %cast77)
  store ptr %call79, ptr %a80
  %ld81 = load ptr, ptr %a1
  %ld82 = load ptr, ptr %a2
  %call83 = call ptr @axm_fn_cuda_flat_f16_2(ptr %ld81, ptr %ld82)
  store ptr %call83, ptr %a84
  %ld85 = load ptr, ptr %a63
  %call86 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call87 = call i64 @axm_int_to_index(i64 %call86)
  %ld88 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld85, i64 %call87, i64 %ld88)
  %ld89 = load ptr, ptr %a63
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call91 = call i64 @axm_int_to_index(i64 %call90)
  %ld92 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld89, i64 %call91, i64 %ld92)
  %ld93 = load ptr, ptr %a63
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call95 = call i64 @axm_int_to_index(i64 %call94)
  %ld96 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld93, i64 %call95, i64 %ld96)
  %ld97 = load ptr, ptr %a68
  %call98 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call99 = call i64 @axm_int_to_index(i64 %call98)
  %ld100 = load ptr, ptr %a1
  %call101 = call i64 @axm_vec_len(ptr %ld100)
  %call102 = call i64 @axm_int_from_i64(i64 %call101)
  call void @axm_vec_set(ptr %ld97, i64 %call99, i64 %call102)
  %ld103 = load ptr, ptr %a68
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call105 = call i64 @axm_int_to_index(i64 %call104)
  %ld106 = load ptr, ptr %a2
  %call107 = call i64 @axm_vec_len(ptr %ld106)
  %call108 = call i64 @axm_int_from_i64(i64 %call107)
  call void @axm_vec_set(ptr %ld103, i64 %call105, i64 %call108)
  %ld109 = load i64, ptr %a3
  %ld110 = load i64, ptr %a4
  %call111 = call i64 @axm_int_mul(i64 %ld109, i64 %ld110)
  %ld112 = load ptr, ptr %a84
  %ld113 = load ptr, ptr %a68
  %ld114 = load ptr, ptr %a58
  %ld115 = load ptr, ptr %a75
  %ld116 = load ptr, ptr %a63
  %ld117 = load ptr, ptr %a80
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_171, i64 %call111, ptr %ld112, ptr %ld113, ptr %ld114, ptr %ld115, ptr %ld116, ptr %ld117)
  %ld118 = load ptr, ptr %a58
  ret ptr %ld118
}


define internal ptr @axm_fn_cuda_f16_dot(ptr %p0, ptr %p1) {
entry:
  %a53 = alloca ptr
  %a49 = alloca ptr
  %a44 = alloca ptr
  %a39 = alloca ptr
  %a34 = alloca ptr
  %a29 = alloca ptr
  %a7 = alloca i1
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld9 = load i64, ptr %a6
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call11 = call i32 @axm_int_cmp(i64 %ld9, i64 %call10)
  %cmp12 = icmp ne i32 %call11, 2
  br i1 %cmp12, label %logic_short14, label %logic_next13
logic_end8:
  %ld22 = load i1, ptr %a7
  br i1 %ld22, label %when_then23, label %when_end24
logic_next13:
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %ld18 = load i64, ptr %a6
  %call19 = call i64 @axm_int_eq(i64 %call17, i64 %ld18)
  %cmp20 = icmp ne i64 %call19, 0
  %bin21 = xor i1 %cmp20, true
  store i1 %bin21, ptr %a7
  br label %logic_end8
logic_short14:
  store i1 true, ptr %a7
  br label %logic_end8
when_then23:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_172)
  unreachable
when_end24:
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %cast26 = sext i16 0 to i64
  %call27 = call i64 @axm_int_to_i64(i64 %call25)
  %call28 = call ptr @axm_vec_fill(i64 %call27, i64 %cast26)
  store ptr %call28, ptr %a29
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld31 = load i64, ptr %a6
  %call32 = call i64 @axm_int_to_i64(i64 %call30)
  %call33 = call ptr @axm_vec_fill(i64 %call32, i64 %ld31)
  store ptr %call33, ptr %a34
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %ld36 = load i64, ptr %a6
  %call37 = call i64 @axm_int_to_i64(i64 %call35)
  %call38 = call ptr @axm_vec_fill(i64 %call37, i64 %ld36)
  store ptr %call38, ptr %a39
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call42 = call i64 @axm_int_to_i64(i64 %call40)
  %call43 = call ptr @axm_vec_fill(i64 %call42, i64 %call41)
  store ptr %call43, ptr %a44
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast46 = bitcast double 0.0 to i64
  %call47 = call i64 @axm_int_to_i64(i64 %call45)
  %call48 = call ptr @axm_vec_fill(i64 %call47, i64 %cast46)
  store ptr %call48, ptr %a49
  %ld50 = load ptr, ptr %a1
  %ld51 = load ptr, ptr %a2
  %call52 = call ptr @axm_fn_cuda_flat_f16_2(ptr %ld50, ptr %ld51)
  store ptr %call52, ptr %a53
  %ld54 = load ptr, ptr %a53
  %ld55 = load ptr, ptr %a39
  %ld56 = load ptr, ptr %a29
  %ld57 = load ptr, ptr %a44
  %ld58 = load ptr, ptr %a34
  %ld59 = load ptr, ptr %a49
  call void @axm_fn_cuda_f16_launch1(ptr @axm_str_173, ptr %ld54, ptr %ld55, ptr %ld56, ptr %ld57, ptr %ld58, ptr %ld59)
  %ld60 = load ptr, ptr %a29
  ret ptr %ld60
}


define internal ptr @axm_fn_cuda_f16_reduce(i64 %p0, ptr %p1) {
entry:
  %a37 = alloca ptr
  %a32 = alloca ptr
  %a27 = alloca ptr
  %a22 = alloca ptr
  %a17 = alloca ptr
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load i64, ptr %a6
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call9 = call i32 @axm_int_cmp(i64 %ld7, i64 %call8)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_174)
  unreachable
when_end12:
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %cast14 = sext i16 0 to i64
  %call15 = call i64 @axm_int_to_i64(i64 %call13)
  %call16 = call ptr @axm_vec_fill(i64 %call15, i64 %cast14)
  store ptr %call16, ptr %a17
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call20 = call i64 @axm_int_to_i64(i64 %call18)
  %call21 = call ptr @axm_vec_fill(i64 %call20, i64 %call19)
  store ptr %call21, ptr %a22
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld24 = load i64, ptr %a6
  %call25 = call i64 @axm_int_to_i64(i64 %call23)
  %call26 = call ptr @axm_vec_fill(i64 %call25, i64 %ld24)
  store ptr %call26, ptr %a27
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call30 = call i64 @axm_int_to_i64(i64 %call28)
  %call31 = call ptr @axm_vec_fill(i64 %call30, i64 %call29)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast34 = bitcast double 0.0 to i64
  %call35 = call i64 @axm_int_to_i64(i64 %call33)
  %call36 = call ptr @axm_vec_fill(i64 %call35, i64 %cast34)
  store ptr %call36, ptr %a37
  %ld38 = load ptr, ptr %a22
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i64 @axm_int_to_index(i64 %call39)
  %ld41 = load i64, ptr %a6
  call void @axm_vec_set(ptr %ld38, i64 %call40, i64 %ld41)
  %ld42 = load ptr, ptr %a22
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_to_index(i64 %call43)
  %ld45 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld42, i64 %call44, i64 %ld45)
  %ld46 = load ptr, ptr %a2
  %ld47 = load ptr, ptr %a27
  %ld48 = load ptr, ptr %a17
  %ld49 = load ptr, ptr %a32
  %ld50 = load ptr, ptr %a22
  %ld51 = load ptr, ptr %a37
  call void @axm_fn_cuda_f16_launch1(ptr @axm_str_175, ptr %ld46, ptr %ld47, ptr %ld48, ptr %ld49, ptr %ld50, ptr %ld51)
  %ld52 = load ptr, ptr %a17
  ret ptr %ld52
}


define internal ptr @axm_fn_cuda_f16_axis(i64 %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a68 = alloca ptr
  %a63 = alloca ptr
  %a58 = alloca ptr
  %a51 = alloca ptr
  %a46 = alloca ptr
  %a30 = alloca i64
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call10 = call i32 @axm_int_cmp(i64 %ld8, i64 %call9)
  %cmp11 = icmp ne i32 %call10, 2
  br i1 %cmp11, label %logic_short13, label %logic_next12
logic_end7:
  %ld24 = load i1, ptr %a6
  br i1 %ld24, label %when_then25, label %when_end26
logic_next12:
  %ld14 = load i64, ptr %a4
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %logic_short19, label %logic_next18
logic_short13:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next18:
  %ld20 = load i64, ptr %a5
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i32 @axm_int_cmp(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i32 %call22, 2
  store i1 %cmp23, ptr %a6
  br label %logic_end7
logic_short19:
  store i1 true, ptr %a6
  br label %logic_end7
when_then25:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_176)
  unreachable
when_end26:
  %ld27 = load i64, ptr %a3
  %ld28 = load i64, ptr %a4
  %call29 = call i64 @axm_int_mul(i64 %ld27, i64 %ld28)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a2
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %ld34 = load i64, ptr %a30
  %ld35 = load i64, ptr %a5
  %call36 = call i64 @axm_int_mul(i64 %ld34, i64 %ld35)
  %call37 = call i64 @axm_int_eq(i64 %call33, i64 %call36)
  %cmp38 = icmp ne i64 %call37, 0
  %bin39 = xor i1 %cmp38, true
  br i1 %bin39, label %when_then40, label %when_end41
when_then40:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_177)
  unreachable
when_end41:
  %ld42 = load i64, ptr %a30
  %cast43 = sext i16 0 to i64
  %call44 = call i64 @axm_int_to_i64(i64 %ld42)
  %call45 = call ptr @axm_vec_fill(i64 %call44, i64 %cast43)
  store ptr %call45, ptr %a46
  %call47 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call49 = call i64 @axm_int_to_i64(i64 %call47)
  %call50 = call ptr @axm_vec_fill(i64 %call49, i64 %call48)
  store ptr %call50, ptr %a51
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld53 = load ptr, ptr %a2
  %call54 = call i64 @axm_vec_len(ptr %ld53)
  %call55 = call i64 @axm_int_from_i64(i64 %call54)
  %call56 = call i64 @axm_int_to_i64(i64 %call52)
  %call57 = call ptr @axm_vec_fill(i64 %call56, i64 %call55)
  store ptr %call57, ptr %a58
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld60 = load i64, ptr %a30
  %call61 = call i64 @axm_int_to_i64(i64 %call59)
  %call62 = call ptr @axm_vec_fill(i64 %call61, i64 %ld60)
  store ptr %call62, ptr %a63
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast65 = bitcast double 0.0 to i64
  %call66 = call i64 @axm_int_to_i64(i64 %call64)
  %call67 = call ptr @axm_vec_fill(i64 %call66, i64 %cast65)
  store ptr %call67, ptr %a68
  %ld69 = load ptr, ptr %a51
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call71 = call i64 @axm_int_to_index(i64 %call70)
  %ld72 = load i64, ptr %a30
  call void @axm_vec_set(ptr %ld69, i64 %call71, i64 %ld72)
  %ld73 = load ptr, ptr %a51
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call75 = call i64 @axm_int_to_index(i64 %call74)
  %ld76 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld73, i64 %call75, i64 %ld76)
  %ld77 = load ptr, ptr %a51
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call79 = call i64 @axm_int_to_index(i64 %call78)
  %ld80 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld77, i64 %call79, i64 %ld80)
  %ld81 = load ptr, ptr %a51
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call83 = call i64 @axm_int_to_index(i64 %call82)
  %ld84 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld81, i64 %call83, i64 %ld84)
  %ld85 = load ptr, ptr %a51
  %call86 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call87 = call i64 @axm_int_to_index(i64 %call86)
  %ld88 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld85, i64 %call87, i64 %ld88)
  %ld89 = load i64, ptr %a30
  %ld90 = load ptr, ptr %a2
  %ld91 = load ptr, ptr %a58
  %ld92 = load ptr, ptr %a46
  %ld93 = load ptr, ptr %a63
  %ld94 = load ptr, ptr %a51
  %ld95 = load ptr, ptr %a68
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_178, i64 %ld89, ptr %ld90, ptr %ld91, ptr %ld92, ptr %ld93, ptr %ld94, ptr %ld95)
  %ld96 = load ptr, ptr %a46
  ret ptr %ld96
}


define internal ptr @axm_fn_cuda_f16_softmax(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a60 = alloca ptr
  %a55 = alloca ptr
  %a48 = alloca ptr
  %a41 = alloca ptr
  %a36 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld6 = load i64, ptr %a2
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i32 @axm_int_cmp(i64 %ld6, i64 %call7)
  %cmp9 = icmp ne i32 %call8, 2
  br i1 %cmp9, label %logic_short11, label %logic_next10
logic_end5:
  %ld16 = load i1, ptr %a4
  br i1 %ld16, label %when_then17, label %when_end18
logic_next10:
  %ld12 = load i64, ptr %a3
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp ne i32 %call14, 2
  store i1 %cmp15, ptr %a4
  br label %logic_end5
logic_short11:
  store i1 true, ptr %a4
  br label %logic_end5
when_then17:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_179)
  unreachable
when_end18:
  %ld19 = load ptr, ptr %a1
  %call20 = call i64 @axm_vec_len(ptr %ld19)
  %call21 = call i64 @axm_int_from_i64(i64 %call20)
  %ld22 = load i64, ptr %a2
  %ld23 = load i64, ptr %a3
  %call24 = call i64 @axm_int_mul(i64 %ld22, i64 %ld23)
  %call25 = call i64 @axm_int_eq(i64 %call21, i64 %call24)
  %cmp26 = icmp ne i64 %call25, 0
  %bin27 = xor i1 %cmp26, true
  br i1 %bin27, label %when_then28, label %when_end29
when_then28:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_180)
  unreachable
when_end29:
  %ld30 = load ptr, ptr %a1
  %call31 = call i64 @axm_vec_len(ptr %ld30)
  %call32 = call i64 @axm_int_from_i64(i64 %call31)
  %cast33 = sext i16 0 to i64
  %call34 = call i64 @axm_int_to_i64(i64 %call32)
  %call35 = call ptr @axm_vec_fill(i64 %call34, i64 %cast33)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call39 = call i64 @axm_int_to_i64(i64 %call37)
  %call40 = call ptr @axm_vec_fill(i64 %call39, i64 %call38)
  store ptr %call40, ptr %a41
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld43 = load ptr, ptr %a1
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %call45 = call i64 @axm_int_from_i64(i64 %call44)
  %call46 = call i64 @axm_int_to_i64(i64 %call42)
  %call47 = call ptr @axm_vec_fill(i64 %call46, i64 %call45)
  store ptr %call47, ptr %a48
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld50 = load ptr, ptr %a1
  %call51 = call i64 @axm_vec_len(ptr %ld50)
  %call52 = call i64 @axm_int_from_i64(i64 %call51)
  %call53 = call i64 @axm_int_to_i64(i64 %call49)
  %call54 = call ptr @axm_vec_fill(i64 %call53, i64 %call52)
  store ptr %call54, ptr %a55
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast57 = bitcast double 0.0 to i64
  %call58 = call i64 @axm_int_to_i64(i64 %call56)
  %call59 = call ptr @axm_vec_fill(i64 %call58, i64 %cast57)
  store ptr %call59, ptr %a60
  %ld61 = load ptr, ptr %a41
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call63 = call i64 @axm_int_to_index(i64 %call62)
  %ld64 = load i64, ptr %a2
  call void @axm_vec_set(ptr %ld61, i64 %call63, i64 %ld64)
  %ld65 = load ptr, ptr %a41
  %call66 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call67 = call i64 @axm_int_to_index(i64 %call66)
  %ld68 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld65, i64 %call67, i64 %ld68)
  %ld69 = load i64, ptr %a2
  %ld70 = load ptr, ptr %a1
  %ld71 = load ptr, ptr %a48
  %ld72 = load ptr, ptr %a36
  %ld73 = load ptr, ptr %a55
  %ld74 = load ptr, ptr %a41
  %ld75 = load ptr, ptr %a60
  call void @axm_fn_cuda_f16_launch(ptr @axm_str_181, i64 %ld69, ptr %ld70, ptr %ld71, ptr %ld72, ptr %ld73, ptr %ld74, ptr %ld75)
  %ld76 = load ptr, ptr %a36
  ret ptr %ld76
}


define internal ptr @axm_fn_cuda_f32_unary(i64 %p0, ptr %p1) {
entry:
  %a38 = alloca ptr
  %a33 = alloca ptr
  %a28 = alloca ptr
  %a23 = alloca ptr
  %a12 = alloca ptr
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load i64, ptr %a6
  %cast8 = bitcast float 0.0 to i32
  %cast9 = zext i32 %cast8 to i64
  %call10 = call i64 @axm_int_to_i64(i64 %ld7)
  %call11 = call ptr @axm_vec_fill(i64 %call10, i64 %cast9)
  store ptr %call11, ptr %a12
  %ld13 = load i64, ptr %a6
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call15 = call i32 @axm_int_cmp(i64 %ld13, i64 %call14)
  %cmp16 = icmp eq i32 %call15, 2
  br i1 %cmp16, label %when_then17, label %when_end18
when_then17:
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call21 = call i64 @axm_int_to_i64(i64 %call19)
  %call22 = call ptr @axm_vec_fill(i64 %call21, i64 %call20)
  store ptr %call22, ptr %a23
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld25 = load i64, ptr %a6
  %call26 = call i64 @axm_int_to_i64(i64 %call24)
  %call27 = call ptr @axm_vec_fill(i64 %call26, i64 %ld25)
  store ptr %call27, ptr %a28
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld30 = load i64, ptr %a6
  %call31 = call i64 @axm_int_to_i64(i64 %call29)
  %call32 = call ptr @axm_vec_fill(i64 %call31, i64 %ld30)
  store ptr %call32, ptr %a33
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast35 = bitcast double 0.0 to i64
  %call36 = call i64 @axm_int_to_i64(i64 %call34)
  %call37 = call ptr @axm_vec_fill(i64 %call36, i64 %cast35)
  store ptr %call37, ptr %a38
  %ld39 = load ptr, ptr %a23
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i64 @axm_int_to_index(i64 %call40)
  %ld42 = load i64, ptr %a6
  call void @axm_vec_set(ptr %ld39, i64 %call41, i64 %ld42)
  %ld43 = load ptr, ptr %a23
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call45 = call i64 @axm_int_to_index(i64 %call44)
  %ld46 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld43, i64 %call45, i64 %ld46)
  %ld47 = load i64, ptr %a6
  %ld48 = load ptr, ptr %a2
  %ld49 = load ptr, ptr %a28
  %ld50 = load ptr, ptr %a12
  %ld51 = load ptr, ptr %a33
  %ld52 = load ptr, ptr %a23
  %ld53 = load ptr, ptr %a38
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_182, i64 %ld47, ptr %ld48, ptr %ld49, ptr %ld50, ptr %ld51, ptr %ld52, ptr %ld53)
  br label %when_end18
when_end18:
  %ld54 = load ptr, ptr %a12
  ret ptr %ld54
}


define internal ptr @axm_fn_cuda_f32_binary(i64 %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5) {
entry:
  %a119 = alloca i64
  %a111 = alloca i64
  %a109 = alloca ptr
  %a91 = alloca ptr
  %a87 = alloca ptr
  %a82 = alloca ptr
  %a77 = alloca ptr
  %a72 = alloca ptr
  %a61 = alloca ptr
  %a20 = alloca i1
  %a13 = alloca i64
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a4
  %call12 = call i64 @axm_fn_cuda_shape_size(ptr %ld11)
  store i64 %call12, ptr %a13
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp eq i32 %call16, 2
  br i1 %cmp17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_164)
  unreachable
when_end19:
  %ld22 = load ptr, ptr %a5
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %call24 = call i64 @axm_int_from_i64(i64 %call23)
  %ld25 = load i64, ptr %a10
  %call26 = call i64 @axm_int_eq(i64 %call24, i64 %ld25)
  %cmp27 = icmp ne i64 %call26, 0
  %bin28 = xor i1 %cmp27, true
  br i1 %bin28, label %logic_short30, label %logic_next29
logic_end21:
  %ld38 = load i1, ptr %a20
  br i1 %ld38, label %when_then39, label %when_end40
logic_next29:
  %ld31 = load ptr, ptr %a6
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %ld34 = load i64, ptr %a10
  %call35 = call i64 @axm_int_eq(i64 %call33, i64 %ld34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  store i1 %bin37, ptr %a20
  br label %logic_end21
logic_short30:
  store i1 true, ptr %a20
  br label %logic_end21
when_then39:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_165)
  unreachable
when_end40:
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call43 = call i32 @axm_int_cmp(i64 %ld41, i64 %call42)
  %cmp44 = icmp eq i32 %call43, 2
  br i1 %cmp44, label %when_then45, label %when_end46
when_then45:
  %ld47 = load ptr, ptr %a4
  %ld48 = load ptr, ptr %a5
  %ld49 = load ptr, ptr %a6
  %ld50 = load ptr, ptr %a2
  %call51 = call i64 @axm_vec_len(ptr %ld50)
  %call52 = call i64 @axm_int_from_i64(i64 %call51)
  %ld53 = load ptr, ptr %a3
  %call54 = call i64 @axm_vec_len(ptr %ld53)
  %call55 = call i64 @axm_int_from_i64(i64 %call54)
  call void @axm_fn_cuda_validate_binary(ptr %ld47, ptr %ld48, ptr %ld49, i64 %call52, i64 %call55)
  br label %when_end46
when_end46:
  %ld56 = load i64, ptr %a13
  %cast57 = bitcast float 0.0 to i32
  %cast58 = zext i32 %cast57 to i64
  %call59 = call i64 @axm_int_to_i64(i64 %ld56)
  %call60 = call ptr @axm_vec_fill(i64 %call59, i64 %cast58)
  store ptr %call60, ptr %a61
  %ld62 = load i64, ptr %a13
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call64 = call i32 @axm_int_cmp(i64 %ld62, i64 %call63)
  %cmp65 = icmp eq i32 %call64, 2
  br i1 %cmp65, label %when_then66, label %when_end67
when_then66:
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_166)
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call70 = call i64 @axm_int_to_i64(i64 %call68)
  %call71 = call ptr @axm_vec_fill(i64 %call70, i64 %call69)
  store ptr %call71, ptr %a72
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call75 = call i64 @axm_int_to_i64(i64 %call73)
  %call76 = call ptr @axm_vec_fill(i64 %call75, i64 %call74)
  store ptr %call76, ptr %a77
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld79 = load i64, ptr %a13
  %call80 = call i64 @axm_int_to_i64(i64 %call78)
  %call81 = call ptr @axm_vec_fill(i64 %call80, i64 %ld79)
  store ptr %call81, ptr %a82
  %call83 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast84 = bitcast double 0.0 to i64
  %call85 = call i64 @axm_int_to_i64(i64 %call83)
  %call86 = call ptr @axm_vec_fill(i64 %call85, i64 %cast84)
  store ptr %call86, ptr %a87
  %ld88 = load ptr, ptr %a2
  %ld89 = load ptr, ptr %a3
  %call90 = call ptr @axm_fn_cuda_flat_f32_2(ptr %ld88, ptr %ld89)
  store ptr %call90, ptr %a91
  %ld92 = load ptr, ptr %a72
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call94 = call i64 @axm_int_to_index(i64 %call93)
  %ld95 = load i64, ptr %a13
  call void @axm_vec_set(ptr %ld92, i64 %call94, i64 %ld95)
  %ld96 = load ptr, ptr %a72
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call98 = call i64 @axm_int_to_index(i64 %call97)
  %ld99 = load i64, ptr %a10
  call void @axm_vec_set(ptr %ld96, i64 %call98, i64 %ld99)
  %ld100 = load ptr, ptr %a72
  %call101 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call102 = call i64 @axm_int_to_index(i64 %call101)
  %ld103 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld100, i64 %call102, i64 %ld103)
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld105 = load i64, ptr %a10
  %call106 = call i64 @axm_int_from_i64(i64 0)
  %call107 = call i64 @axm_int_from_i64(i64 1)
  %call108 = call ptr @axm_range(i64 %call104, i64 %ld105, i64 %call107)
  store ptr %call108, ptr %a109
  %call110 = call i64 @axm_vec_len(ptr %call108)
  store i64 0, ptr %a111
  br label %iter_hdr112
when_end67:
  %ld168 = load ptr, ptr %a61
  ret ptr %ld168
iter_hdr112:
  %ld115 = load i64, ptr %a111
  %cmp116 = icmp slt i64 %ld115, %call110
  br i1 %cmp116, label %iter_body113, label %iter_exit114
iter_body113:
  %ld117 = load ptr, ptr %a109
  %call118 = call i64 @axm_vec_at(ptr %ld117, i64 %ld115)
  store i64 %call118, ptr %a119
  %ld120 = load ptr, ptr %a72
  %call121 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %ld122 = load i64, ptr %a119
  %call123 = call i64 @axm_int_add(i64 %call121, i64 %ld122)
  %call124 = call i64 @axm_int_to_index(i64 %call123)
  %ld125 = load ptr, ptr %a4
  %ld126 = load i64, ptr %a119
  %call127 = call i64 @axm_int_to_index(i64 %ld126)
  %call128 = call i64 @axm_vec_at(ptr %ld125, i64 %call127)
  call void @axm_vec_set(ptr %ld120, i64 %call124, i64 %call128)
  %ld129 = load ptr, ptr %a72
  %call130 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %ld131 = load i64, ptr %a119
  %call132 = call i64 @axm_int_add(i64 %call130, i64 %ld131)
  %call133 = call i64 @axm_int_to_index(i64 %call132)
  %ld134 = load ptr, ptr %a5
  %ld135 = load i64, ptr %a119
  %call136 = call i64 @axm_int_to_index(i64 %ld135)
  %call137 = call i64 @axm_vec_at(ptr %ld134, i64 %call136)
  call void @axm_vec_set(ptr %ld129, i64 %call133, i64 %call137)
  %ld138 = load ptr, ptr %a72
  %call139 = call i64 @axm_int_from_str(ptr @axm_str_167)
  %ld140 = load i64, ptr %a119
  %call141 = call i64 @axm_int_add(i64 %call139, i64 %ld140)
  %call142 = call i64 @axm_int_to_index(i64 %call141)
  %ld143 = load ptr, ptr %a6
  %ld144 = load i64, ptr %a119
  %call145 = call i64 @axm_int_to_index(i64 %ld144)
  %call146 = call i64 @axm_vec_at(ptr %ld143, i64 %call145)
  call void @axm_vec_set(ptr %ld138, i64 %call142, i64 %call146)
  %ld147 = load i64, ptr %a111
  %bin148 = add i64 %ld147, 1
  store i64 %bin148, ptr %a111
  br label %iter_hdr112
iter_exit114:
  %ld149 = load ptr, ptr %a77
  %call150 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call151 = call i64 @axm_int_to_index(i64 %call150)
  %ld152 = load ptr, ptr %a2
  %call153 = call i64 @axm_vec_len(ptr %ld152)
  %call154 = call i64 @axm_int_from_i64(i64 %call153)
  call void @axm_vec_set(ptr %ld149, i64 %call151, i64 %call154)
  %ld155 = load ptr, ptr %a77
  %call156 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call157 = call i64 @axm_int_to_index(i64 %call156)
  %ld158 = load ptr, ptr %a3
  %call159 = call i64 @axm_vec_len(ptr %ld158)
  %call160 = call i64 @axm_int_from_i64(i64 %call159)
  call void @axm_vec_set(ptr %ld155, i64 %call157, i64 %call160)
  %ld161 = load i64, ptr %a13
  %ld162 = load ptr, ptr %a91
  %ld163 = load ptr, ptr %a77
  %ld164 = load ptr, ptr %a61
  %ld165 = load ptr, ptr %a82
  %ld166 = load ptr, ptr %a72
  %ld167 = load ptr, ptr %a87
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_183, i64 %ld161, ptr %ld162, ptr %ld163, ptr %ld164, ptr %ld165, ptr %ld166, ptr %ld167)
  br label %when_end67
}


define internal ptr @axm_fn_cuda_f32_matmul(ptr %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a85 = alloca ptr
  %a81 = alloca ptr
  %a76 = alloca ptr
  %a69 = alloca ptr
  %a64 = alloca ptr
  %a59 = alloca ptr
  %a27 = alloca i1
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call10 = call i32 @axm_int_cmp(i64 %ld8, i64 %call9)
  %cmp11 = icmp ne i32 %call10, 2
  br i1 %cmp11, label %logic_short13, label %logic_next12
logic_end7:
  %ld24 = load i1, ptr %a6
  br i1 %ld24, label %when_then25, label %when_end26
logic_next12:
  %ld14 = load i64, ptr %a4
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %logic_short19, label %logic_next18
logic_short13:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next18:
  %ld20 = load i64, ptr %a5
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i32 @axm_int_cmp(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i32 %call22, 2
  store i1 %cmp23, ptr %a6
  br label %logic_end7
logic_short19:
  store i1 true, ptr %a6
  br label %logic_end7
when_then25:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_169)
  unreachable
when_end26:
  %ld29 = load ptr, ptr %a1
  %call30 = call i64 @axm_vec_len(ptr %ld29)
  %call31 = call i64 @axm_int_from_i64(i64 %call30)
  %ld32 = load i64, ptr %a3
  %ld33 = load i64, ptr %a5
  %call34 = call i64 @axm_int_mul(i64 %ld32, i64 %ld33)
  %call35 = call i64 @axm_int_eq(i64 %call31, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  br i1 %bin37, label %logic_short39, label %logic_next38
logic_end28:
  %ld49 = load i1, ptr %a27
  br i1 %ld49, label %when_then50, label %when_end51
logic_next38:
  %ld40 = load ptr, ptr %a2
  %call41 = call i64 @axm_vec_len(ptr %ld40)
  %call42 = call i64 @axm_int_from_i64(i64 %call41)
  %ld43 = load i64, ptr %a5
  %ld44 = load i64, ptr %a4
  %call45 = call i64 @axm_int_mul(i64 %ld43, i64 %ld44)
  %call46 = call i64 @axm_int_eq(i64 %call42, i64 %call45)
  %cmp47 = icmp ne i64 %call46, 0
  %bin48 = xor i1 %cmp47, true
  store i1 %bin48, ptr %a27
  br label %logic_end28
logic_short39:
  store i1 true, ptr %a27
  br label %logic_end28
when_then50:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_170)
  unreachable
when_end51:
  %ld52 = load i64, ptr %a3
  %ld53 = load i64, ptr %a4
  %call54 = call i64 @axm_int_mul(i64 %ld52, i64 %ld53)
  %cast55 = bitcast float 0.0 to i32
  %cast56 = zext i32 %cast55 to i64
  %call57 = call i64 @axm_int_to_i64(i64 %call54)
  %call58 = call ptr @axm_vec_fill(i64 %call57, i64 %cast56)
  store ptr %call58, ptr %a59
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call61 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call62 = call i64 @axm_int_to_i64(i64 %call60)
  %call63 = call ptr @axm_vec_fill(i64 %call62, i64 %call61)
  store ptr %call63, ptr %a64
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call66 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call67 = call i64 @axm_int_to_i64(i64 %call65)
  %call68 = call ptr @axm_vec_fill(i64 %call67, i64 %call66)
  store ptr %call68, ptr %a69
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld71 = load i64, ptr %a3
  %ld72 = load i64, ptr %a4
  %call73 = call i64 @axm_int_mul(i64 %ld71, i64 %ld72)
  %call74 = call i64 @axm_int_to_i64(i64 %call70)
  %call75 = call ptr @axm_vec_fill(i64 %call74, i64 %call73)
  store ptr %call75, ptr %a76
  %call77 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast78 = bitcast double 0.0 to i64
  %call79 = call i64 @axm_int_to_i64(i64 %call77)
  %call80 = call ptr @axm_vec_fill(i64 %call79, i64 %cast78)
  store ptr %call80, ptr %a81
  %ld82 = load ptr, ptr %a1
  %ld83 = load ptr, ptr %a2
  %call84 = call ptr @axm_fn_cuda_flat_f32_2(ptr %ld82, ptr %ld83)
  store ptr %call84, ptr %a85
  %ld86 = load ptr, ptr %a64
  %call87 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call88 = call i64 @axm_int_to_index(i64 %call87)
  %ld89 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld86, i64 %call88, i64 %ld89)
  %ld90 = load ptr, ptr %a64
  %call91 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call92 = call i64 @axm_int_to_index(i64 %call91)
  %ld93 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld90, i64 %call92, i64 %ld93)
  %ld94 = load ptr, ptr %a64
  %call95 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call96 = call i64 @axm_int_to_index(i64 %call95)
  %ld97 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld94, i64 %call96, i64 %ld97)
  %ld98 = load ptr, ptr %a69
  %call99 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call100 = call i64 @axm_int_to_index(i64 %call99)
  %ld101 = load ptr, ptr %a1
  %call102 = call i64 @axm_vec_len(ptr %ld101)
  %call103 = call i64 @axm_int_from_i64(i64 %call102)
  call void @axm_vec_set(ptr %ld98, i64 %call100, i64 %call103)
  %ld104 = load ptr, ptr %a69
  %call105 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call106 = call i64 @axm_int_to_index(i64 %call105)
  %ld107 = load ptr, ptr %a2
  %call108 = call i64 @axm_vec_len(ptr %ld107)
  %call109 = call i64 @axm_int_from_i64(i64 %call108)
  call void @axm_vec_set(ptr %ld104, i64 %call106, i64 %call109)
  %ld110 = load i64, ptr %a3
  %ld111 = load i64, ptr %a4
  %call112 = call i64 @axm_int_mul(i64 %ld110, i64 %ld111)
  %ld113 = load ptr, ptr %a85
  %ld114 = load ptr, ptr %a69
  %ld115 = load ptr, ptr %a59
  %ld116 = load ptr, ptr %a76
  %ld117 = load ptr, ptr %a64
  %ld118 = load ptr, ptr %a81
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_184, i64 %call112, ptr %ld113, ptr %ld114, ptr %ld115, ptr %ld116, ptr %ld117, ptr %ld118)
  %ld119 = load ptr, ptr %a59
  ret ptr %ld119
}


define internal ptr @axm_fn_cuda_f32_dot(ptr %p0, ptr %p1) {
entry:
  %a54 = alloca ptr
  %a50 = alloca ptr
  %a45 = alloca ptr
  %a40 = alloca ptr
  %a35 = alloca ptr
  %a30 = alloca ptr
  %a7 = alloca i1
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld9 = load i64, ptr %a6
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call11 = call i32 @axm_int_cmp(i64 %ld9, i64 %call10)
  %cmp12 = icmp ne i32 %call11, 2
  br i1 %cmp12, label %logic_short14, label %logic_next13
logic_end8:
  %ld22 = load i1, ptr %a7
  br i1 %ld22, label %when_then23, label %when_end24
logic_next13:
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %ld18 = load i64, ptr %a6
  %call19 = call i64 @axm_int_eq(i64 %call17, i64 %ld18)
  %cmp20 = icmp ne i64 %call19, 0
  %bin21 = xor i1 %cmp20, true
  store i1 %bin21, ptr %a7
  br label %logic_end8
logic_short14:
  store i1 true, ptr %a7
  br label %logic_end8
when_then23:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_172)
  unreachable
when_end24:
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %cast26 = bitcast float 0.0 to i32
  %cast27 = zext i32 %cast26 to i64
  %call28 = call i64 @axm_int_to_i64(i64 %call25)
  %call29 = call ptr @axm_vec_fill(i64 %call28, i64 %cast27)
  store ptr %call29, ptr %a30
  %call31 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld32 = load i64, ptr %a6
  %call33 = call i64 @axm_int_to_i64(i64 %call31)
  %call34 = call ptr @axm_vec_fill(i64 %call33, i64 %ld32)
  store ptr %call34, ptr %a35
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %ld37 = load i64, ptr %a6
  %call38 = call i64 @axm_int_to_i64(i64 %call36)
  %call39 = call ptr @axm_vec_fill(i64 %call38, i64 %ld37)
  store ptr %call39, ptr %a40
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call43 = call i64 @axm_int_to_i64(i64 %call41)
  %call44 = call ptr @axm_vec_fill(i64 %call43, i64 %call42)
  store ptr %call44, ptr %a45
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast47 = bitcast double 0.0 to i64
  %call48 = call i64 @axm_int_to_i64(i64 %call46)
  %call49 = call ptr @axm_vec_fill(i64 %call48, i64 %cast47)
  store ptr %call49, ptr %a50
  %ld51 = load ptr, ptr %a1
  %ld52 = load ptr, ptr %a2
  %call53 = call ptr @axm_fn_cuda_flat_f32_2(ptr %ld51, ptr %ld52)
  store ptr %call53, ptr %a54
  %ld55 = load ptr, ptr %a54
  %ld56 = load ptr, ptr %a40
  %ld57 = load ptr, ptr %a30
  %ld58 = load ptr, ptr %a45
  %ld59 = load ptr, ptr %a35
  %ld60 = load ptr, ptr %a50
  call void @axm_fn_cuda_f32_launch1(ptr @axm_str_185, ptr %ld55, ptr %ld56, ptr %ld57, ptr %ld58, ptr %ld59, ptr %ld60)
  %ld61 = load ptr, ptr %a30
  ret ptr %ld61
}


define internal ptr @axm_fn_cuda_f32_reduce(i64 %p0, ptr %p1) {
entry:
  %a38 = alloca ptr
  %a33 = alloca ptr
  %a28 = alloca ptr
  %a23 = alloca ptr
  %a18 = alloca ptr
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load i64, ptr %a6
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call9 = call i32 @axm_int_cmp(i64 %ld7, i64 %call8)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_174)
  unreachable
when_end12:
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %cast14 = bitcast float 0.0 to i32
  %cast15 = zext i32 %cast14 to i64
  %call16 = call i64 @axm_int_to_i64(i64 %call13)
  %call17 = call ptr @axm_vec_fill(i64 %call16, i64 %cast15)
  store ptr %call17, ptr %a18
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call21 = call i64 @axm_int_to_i64(i64 %call19)
  %call22 = call ptr @axm_vec_fill(i64 %call21, i64 %call20)
  store ptr %call22, ptr %a23
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld25 = load i64, ptr %a6
  %call26 = call i64 @axm_int_to_i64(i64 %call24)
  %call27 = call ptr @axm_vec_fill(i64 %call26, i64 %ld25)
  store ptr %call27, ptr %a28
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call31 = call i64 @axm_int_to_i64(i64 %call29)
  %call32 = call ptr @axm_vec_fill(i64 %call31, i64 %call30)
  store ptr %call32, ptr %a33
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast35 = bitcast double 0.0 to i64
  %call36 = call i64 @axm_int_to_i64(i64 %call34)
  %call37 = call ptr @axm_vec_fill(i64 %call36, i64 %cast35)
  store ptr %call37, ptr %a38
  %ld39 = load ptr, ptr %a23
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call41 = call i64 @axm_int_to_index(i64 %call40)
  %ld42 = load i64, ptr %a6
  call void @axm_vec_set(ptr %ld39, i64 %call41, i64 %ld42)
  %ld43 = load ptr, ptr %a23
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call45 = call i64 @axm_int_to_index(i64 %call44)
  %ld46 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld43, i64 %call45, i64 %ld46)
  %ld47 = load ptr, ptr %a2
  %ld48 = load ptr, ptr %a28
  %ld49 = load ptr, ptr %a18
  %ld50 = load ptr, ptr %a33
  %ld51 = load ptr, ptr %a23
  %ld52 = load ptr, ptr %a38
  call void @axm_fn_cuda_f32_launch1(ptr @axm_str_186, ptr %ld47, ptr %ld48, ptr %ld49, ptr %ld50, ptr %ld51, ptr %ld52)
  %ld53 = load ptr, ptr %a18
  ret ptr %ld53
}


define internal ptr @axm_fn_cuda_f32_axis(i64 %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a69 = alloca ptr
  %a64 = alloca ptr
  %a59 = alloca ptr
  %a52 = alloca ptr
  %a47 = alloca ptr
  %a30 = alloca i64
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call10 = call i32 @axm_int_cmp(i64 %ld8, i64 %call9)
  %cmp11 = icmp ne i32 %call10, 2
  br i1 %cmp11, label %logic_short13, label %logic_next12
logic_end7:
  %ld24 = load i1, ptr %a6
  br i1 %ld24, label %when_then25, label %when_end26
logic_next12:
  %ld14 = load i64, ptr %a4
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %logic_short19, label %logic_next18
logic_short13:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next18:
  %ld20 = load i64, ptr %a5
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i32 @axm_int_cmp(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i32 %call22, 2
  store i1 %cmp23, ptr %a6
  br label %logic_end7
logic_short19:
  store i1 true, ptr %a6
  br label %logic_end7
when_then25:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_176)
  unreachable
when_end26:
  %ld27 = load i64, ptr %a3
  %ld28 = load i64, ptr %a4
  %call29 = call i64 @axm_int_mul(i64 %ld27, i64 %ld28)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a2
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %ld34 = load i64, ptr %a30
  %ld35 = load i64, ptr %a5
  %call36 = call i64 @axm_int_mul(i64 %ld34, i64 %ld35)
  %call37 = call i64 @axm_int_eq(i64 %call33, i64 %call36)
  %cmp38 = icmp ne i64 %call37, 0
  %bin39 = xor i1 %cmp38, true
  br i1 %bin39, label %when_then40, label %when_end41
when_then40:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_177)
  unreachable
when_end41:
  %ld42 = load i64, ptr %a30
  %cast43 = bitcast float 0.0 to i32
  %cast44 = zext i32 %cast43 to i64
  %call45 = call i64 @axm_int_to_i64(i64 %ld42)
  %call46 = call ptr @axm_vec_fill(i64 %call45, i64 %cast44)
  store ptr %call46, ptr %a47
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call50 = call i64 @axm_int_to_i64(i64 %call48)
  %call51 = call ptr @axm_vec_fill(i64 %call50, i64 %call49)
  store ptr %call51, ptr %a52
  %call53 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld54 = load ptr, ptr %a2
  %call55 = call i64 @axm_vec_len(ptr %ld54)
  %call56 = call i64 @axm_int_from_i64(i64 %call55)
  %call57 = call i64 @axm_int_to_i64(i64 %call53)
  %call58 = call ptr @axm_vec_fill(i64 %call57, i64 %call56)
  store ptr %call58, ptr %a59
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld61 = load i64, ptr %a30
  %call62 = call i64 @axm_int_to_i64(i64 %call60)
  %call63 = call ptr @axm_vec_fill(i64 %call62, i64 %ld61)
  store ptr %call63, ptr %a64
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast66 = bitcast double 0.0 to i64
  %call67 = call i64 @axm_int_to_i64(i64 %call65)
  %call68 = call ptr @axm_vec_fill(i64 %call67, i64 %cast66)
  store ptr %call68, ptr %a69
  %ld70 = load ptr, ptr %a52
  %call71 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call72 = call i64 @axm_int_to_index(i64 %call71)
  %ld73 = load i64, ptr %a30
  call void @axm_vec_set(ptr %ld70, i64 %call72, i64 %ld73)
  %ld74 = load ptr, ptr %a52
  %call75 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call76 = call i64 @axm_int_to_index(i64 %call75)
  %ld77 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld74, i64 %call76, i64 %ld77)
  %ld78 = load ptr, ptr %a52
  %call79 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call80 = call i64 @axm_int_to_index(i64 %call79)
  %ld81 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld78, i64 %call80, i64 %ld81)
  %ld82 = load ptr, ptr %a52
  %call83 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call84 = call i64 @axm_int_to_index(i64 %call83)
  %ld85 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld82, i64 %call84, i64 %ld85)
  %ld86 = load ptr, ptr %a52
  %call87 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call88 = call i64 @axm_int_to_index(i64 %call87)
  %ld89 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld86, i64 %call88, i64 %ld89)
  %ld90 = load i64, ptr %a30
  %ld91 = load ptr, ptr %a2
  %ld92 = load ptr, ptr %a59
  %ld93 = load ptr, ptr %a47
  %ld94 = load ptr, ptr %a64
  %ld95 = load ptr, ptr %a52
  %ld96 = load ptr, ptr %a69
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_187, i64 %ld90, ptr %ld91, ptr %ld92, ptr %ld93, ptr %ld94, ptr %ld95, ptr %ld96)
  %ld97 = load ptr, ptr %a47
  ret ptr %ld97
}


define internal ptr @axm_fn_cuda_f32_softmax(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a61 = alloca ptr
  %a56 = alloca ptr
  %a49 = alloca ptr
  %a42 = alloca ptr
  %a37 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld6 = load i64, ptr %a2
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i32 @axm_int_cmp(i64 %ld6, i64 %call7)
  %cmp9 = icmp ne i32 %call8, 2
  br i1 %cmp9, label %logic_short11, label %logic_next10
logic_end5:
  %ld16 = load i1, ptr %a4
  br i1 %ld16, label %when_then17, label %when_end18
logic_next10:
  %ld12 = load i64, ptr %a3
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp ne i32 %call14, 2
  store i1 %cmp15, ptr %a4
  br label %logic_end5
logic_short11:
  store i1 true, ptr %a4
  br label %logic_end5
when_then17:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_179)
  unreachable
when_end18:
  %ld19 = load ptr, ptr %a1
  %call20 = call i64 @axm_vec_len(ptr %ld19)
  %call21 = call i64 @axm_int_from_i64(i64 %call20)
  %ld22 = load i64, ptr %a2
  %ld23 = load i64, ptr %a3
  %call24 = call i64 @axm_int_mul(i64 %ld22, i64 %ld23)
  %call25 = call i64 @axm_int_eq(i64 %call21, i64 %call24)
  %cmp26 = icmp ne i64 %call25, 0
  %bin27 = xor i1 %cmp26, true
  br i1 %bin27, label %when_then28, label %when_end29
when_then28:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_180)
  unreachable
when_end29:
  %ld30 = load ptr, ptr %a1
  %call31 = call i64 @axm_vec_len(ptr %ld30)
  %call32 = call i64 @axm_int_from_i64(i64 %call31)
  %cast33 = bitcast float 0.0 to i32
  %cast34 = zext i32 %cast33 to i64
  %call35 = call i64 @axm_int_to_i64(i64 %call32)
  %call36 = call ptr @axm_vec_fill(i64 %call35, i64 %cast34)
  store ptr %call36, ptr %a37
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i64 @axm_int_to_i64(i64 %call38)
  %call41 = call ptr @axm_vec_fill(i64 %call40, i64 %call39)
  store ptr %call41, ptr %a42
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld44 = load ptr, ptr %a1
  %call45 = call i64 @axm_vec_len(ptr %ld44)
  %call46 = call i64 @axm_int_from_i64(i64 %call45)
  %call47 = call i64 @axm_int_to_i64(i64 %call43)
  %call48 = call ptr @axm_vec_fill(i64 %call47, i64 %call46)
  store ptr %call48, ptr %a49
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld51 = load ptr, ptr %a1
  %call52 = call i64 @axm_vec_len(ptr %ld51)
  %call53 = call i64 @axm_int_from_i64(i64 %call52)
  %call54 = call i64 @axm_int_to_i64(i64 %call50)
  %call55 = call ptr @axm_vec_fill(i64 %call54, i64 %call53)
  store ptr %call55, ptr %a56
  %call57 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast58 = bitcast double 0.0 to i64
  %call59 = call i64 @axm_int_to_i64(i64 %call57)
  %call60 = call ptr @axm_vec_fill(i64 %call59, i64 %cast58)
  store ptr %call60, ptr %a61
  %ld62 = load ptr, ptr %a42
  %call63 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call64 = call i64 @axm_int_to_index(i64 %call63)
  %ld65 = load i64, ptr %a2
  call void @axm_vec_set(ptr %ld62, i64 %call64, i64 %ld65)
  %ld66 = load ptr, ptr %a42
  %call67 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call68 = call i64 @axm_int_to_index(i64 %call67)
  %ld69 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld66, i64 %call68, i64 %ld69)
  %ld70 = load i64, ptr %a2
  %ld71 = load ptr, ptr %a1
  %ld72 = load ptr, ptr %a49
  %ld73 = load ptr, ptr %a37
  %ld74 = load ptr, ptr %a56
  %ld75 = load ptr, ptr %a42
  %ld76 = load ptr, ptr %a61
  call void @axm_fn_cuda_f32_launch(ptr @axm_str_188, i64 %ld70, ptr %ld71, ptr %ld72, ptr %ld73, ptr %ld74, ptr %ld75, ptr %ld76)
  %ld77 = load ptr, ptr %a37
  ret ptr %ld77
}


define internal ptr @axm_fn_cuda_f64_unary(i64 %p0, ptr %p1) {
entry:
  %a37 = alloca ptr
  %a32 = alloca ptr
  %a27 = alloca ptr
  %a22 = alloca ptr
  %a11 = alloca ptr
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load i64, ptr %a6
  %cast8 = bitcast double 0.0 to i64
  %call9 = call i64 @axm_int_to_i64(i64 %ld7)
  %call10 = call ptr @axm_vec_fill(i64 %call9, i64 %cast8)
  store ptr %call10, ptr %a11
  %ld12 = load i64, ptr %a6
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp eq i32 %call14, 2
  br i1 %cmp15, label %when_then16, label %when_end17
when_then16:
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call20 = call i64 @axm_int_to_i64(i64 %call18)
  %call21 = call ptr @axm_vec_fill(i64 %call20, i64 %call19)
  store ptr %call21, ptr %a22
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld24 = load i64, ptr %a6
  %call25 = call i64 @axm_int_to_i64(i64 %call23)
  %call26 = call ptr @axm_vec_fill(i64 %call25, i64 %ld24)
  store ptr %call26, ptr %a27
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld29 = load i64, ptr %a6
  %call30 = call i64 @axm_int_to_i64(i64 %call28)
  %call31 = call ptr @axm_vec_fill(i64 %call30, i64 %ld29)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast34 = bitcast double 0.0 to i64
  %call35 = call i64 @axm_int_to_i64(i64 %call33)
  %call36 = call ptr @axm_vec_fill(i64 %call35, i64 %cast34)
  store ptr %call36, ptr %a37
  %ld38 = load ptr, ptr %a22
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i64 @axm_int_to_index(i64 %call39)
  %ld41 = load i64, ptr %a6
  call void @axm_vec_set(ptr %ld38, i64 %call40, i64 %ld41)
  %ld42 = load ptr, ptr %a22
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_to_index(i64 %call43)
  %ld45 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld42, i64 %call44, i64 %ld45)
  %ld46 = load i64, ptr %a6
  %ld47 = load ptr, ptr %a2
  %ld48 = load ptr, ptr %a27
  %ld49 = load ptr, ptr %a11
  %ld50 = load ptr, ptr %a32
  %ld51 = load ptr, ptr %a22
  %ld52 = load ptr, ptr %a37
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_189, i64 %ld46, ptr %ld47, ptr %ld48, ptr %ld49, ptr %ld50, ptr %ld51, ptr %ld52)
  br label %when_end17
when_end17:
  %ld53 = load ptr, ptr %a11
  ret ptr %ld53
}


define internal ptr @axm_fn_cuda_f64_binary(i64 %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, ptr %p5) {
entry:
  %a118 = alloca i64
  %a110 = alloca i64
  %a108 = alloca ptr
  %a90 = alloca ptr
  %a86 = alloca ptr
  %a81 = alloca ptr
  %a76 = alloca ptr
  %a71 = alloca ptr
  %a60 = alloca ptr
  %a20 = alloca i1
  %a13 = alloca i64
  %a10 = alloca i64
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
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  store i64 %call9, ptr %a10
  %ld11 = load ptr, ptr %a4
  %call12 = call i64 @axm_fn_cuda_shape_size(ptr %ld11)
  store i64 %call12, ptr %a13
  %ld14 = load i64, ptr %a10
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp eq i32 %call16, 2
  br i1 %cmp17, label %when_then18, label %when_end19
when_then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_164)
  unreachable
when_end19:
  %ld22 = load ptr, ptr %a5
  %call23 = call i64 @axm_vec_len(ptr %ld22)
  %call24 = call i64 @axm_int_from_i64(i64 %call23)
  %ld25 = load i64, ptr %a10
  %call26 = call i64 @axm_int_eq(i64 %call24, i64 %ld25)
  %cmp27 = icmp ne i64 %call26, 0
  %bin28 = xor i1 %cmp27, true
  br i1 %bin28, label %logic_short30, label %logic_next29
logic_end21:
  %ld38 = load i1, ptr %a20
  br i1 %ld38, label %when_then39, label %when_end40
logic_next29:
  %ld31 = load ptr, ptr %a6
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %ld34 = load i64, ptr %a10
  %call35 = call i64 @axm_int_eq(i64 %call33, i64 %ld34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  store i1 %bin37, ptr %a20
  br label %logic_end21
logic_short30:
  store i1 true, ptr %a20
  br label %logic_end21
when_then39:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_165)
  unreachable
when_end40:
  %ld41 = load i64, ptr %a13
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call43 = call i32 @axm_int_cmp(i64 %ld41, i64 %call42)
  %cmp44 = icmp eq i32 %call43, 2
  br i1 %cmp44, label %when_then45, label %when_end46
when_then45:
  %ld47 = load ptr, ptr %a4
  %ld48 = load ptr, ptr %a5
  %ld49 = load ptr, ptr %a6
  %ld50 = load ptr, ptr %a2
  %call51 = call i64 @axm_vec_len(ptr %ld50)
  %call52 = call i64 @axm_int_from_i64(i64 %call51)
  %ld53 = load ptr, ptr %a3
  %call54 = call i64 @axm_vec_len(ptr %ld53)
  %call55 = call i64 @axm_int_from_i64(i64 %call54)
  call void @axm_fn_cuda_validate_binary(ptr %ld47, ptr %ld48, ptr %ld49, i64 %call52, i64 %call55)
  br label %when_end46
when_end46:
  %ld56 = load i64, ptr %a13
  %cast57 = bitcast double 0.0 to i64
  %call58 = call i64 @axm_int_to_i64(i64 %ld56)
  %call59 = call ptr @axm_vec_fill(i64 %call58, i64 %cast57)
  store ptr %call59, ptr %a60
  %ld61 = load i64, ptr %a13
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call63 = call i32 @axm_int_cmp(i64 %ld61, i64 %call62)
  %cmp64 = icmp eq i32 %call63, 2
  br i1 %cmp64, label %when_then65, label %when_end66
when_then65:
  %call67 = call i64 @axm_int_from_str(ptr @axm_str_166)
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call69 = call i64 @axm_int_to_i64(i64 %call67)
  %call70 = call ptr @axm_vec_fill(i64 %call69, i64 %call68)
  store ptr %call70, ptr %a71
  %call72 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call73 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call74 = call i64 @axm_int_to_i64(i64 %call72)
  %call75 = call ptr @axm_vec_fill(i64 %call74, i64 %call73)
  store ptr %call75, ptr %a76
  %call77 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld78 = load i64, ptr %a13
  %call79 = call i64 @axm_int_to_i64(i64 %call77)
  %call80 = call ptr @axm_vec_fill(i64 %call79, i64 %ld78)
  store ptr %call80, ptr %a81
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast83 = bitcast double 0.0 to i64
  %call84 = call i64 @axm_int_to_i64(i64 %call82)
  %call85 = call ptr @axm_vec_fill(i64 %call84, i64 %cast83)
  store ptr %call85, ptr %a86
  %ld87 = load ptr, ptr %a2
  %ld88 = load ptr, ptr %a3
  %call89 = call ptr @axm_fn_cuda_flat_f64_2(ptr %ld87, ptr %ld88)
  store ptr %call89, ptr %a90
  %ld91 = load ptr, ptr %a71
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call93 = call i64 @axm_int_to_index(i64 %call92)
  %ld94 = load i64, ptr %a13
  call void @axm_vec_set(ptr %ld91, i64 %call93, i64 %ld94)
  %ld95 = load ptr, ptr %a71
  %call96 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call97 = call i64 @axm_int_to_index(i64 %call96)
  %ld98 = load i64, ptr %a10
  call void @axm_vec_set(ptr %ld95, i64 %call97, i64 %ld98)
  %ld99 = load ptr, ptr %a71
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call101 = call i64 @axm_int_to_index(i64 %call100)
  %ld102 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld99, i64 %call101, i64 %ld102)
  %call103 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld104 = load i64, ptr %a10
  %call105 = call i64 @axm_int_from_i64(i64 0)
  %call106 = call i64 @axm_int_from_i64(i64 1)
  %call107 = call ptr @axm_range(i64 %call103, i64 %ld104, i64 %call106)
  store ptr %call107, ptr %a108
  %call109 = call i64 @axm_vec_len(ptr %call107)
  store i64 0, ptr %a110
  br label %iter_hdr111
when_end66:
  %ld167 = load ptr, ptr %a60
  ret ptr %ld167
iter_hdr111:
  %ld114 = load i64, ptr %a110
  %cmp115 = icmp slt i64 %ld114, %call109
  br i1 %cmp115, label %iter_body112, label %iter_exit113
iter_body112:
  %ld116 = load ptr, ptr %a108
  %call117 = call i64 @axm_vec_at(ptr %ld116, i64 %ld114)
  store i64 %call117, ptr %a118
  %ld119 = load ptr, ptr %a71
  %call120 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %ld121 = load i64, ptr %a118
  %call122 = call i64 @axm_int_add(i64 %call120, i64 %ld121)
  %call123 = call i64 @axm_int_to_index(i64 %call122)
  %ld124 = load ptr, ptr %a4
  %ld125 = load i64, ptr %a118
  %call126 = call i64 @axm_int_to_index(i64 %ld125)
  %call127 = call i64 @axm_vec_at(ptr %ld124, i64 %call126)
  call void @axm_vec_set(ptr %ld119, i64 %call123, i64 %call127)
  %ld128 = load ptr, ptr %a71
  %call129 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %ld130 = load i64, ptr %a118
  %call131 = call i64 @axm_int_add(i64 %call129, i64 %ld130)
  %call132 = call i64 @axm_int_to_index(i64 %call131)
  %ld133 = load ptr, ptr %a5
  %ld134 = load i64, ptr %a118
  %call135 = call i64 @axm_int_to_index(i64 %ld134)
  %call136 = call i64 @axm_vec_at(ptr %ld133, i64 %call135)
  call void @axm_vec_set(ptr %ld128, i64 %call132, i64 %call136)
  %ld137 = load ptr, ptr %a71
  %call138 = call i64 @axm_int_from_str(ptr @axm_str_167)
  %ld139 = load i64, ptr %a118
  %call140 = call i64 @axm_int_add(i64 %call138, i64 %ld139)
  %call141 = call i64 @axm_int_to_index(i64 %call140)
  %ld142 = load ptr, ptr %a6
  %ld143 = load i64, ptr %a118
  %call144 = call i64 @axm_int_to_index(i64 %ld143)
  %call145 = call i64 @axm_vec_at(ptr %ld142, i64 %call144)
  call void @axm_vec_set(ptr %ld137, i64 %call141, i64 %call145)
  %ld146 = load i64, ptr %a110
  %bin147 = add i64 %ld146, 1
  store i64 %bin147, ptr %a110
  br label %iter_hdr111
iter_exit113:
  %ld148 = load ptr, ptr %a76
  %call149 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call150 = call i64 @axm_int_to_index(i64 %call149)
  %ld151 = load ptr, ptr %a2
  %call152 = call i64 @axm_vec_len(ptr %ld151)
  %call153 = call i64 @axm_int_from_i64(i64 %call152)
  call void @axm_vec_set(ptr %ld148, i64 %call150, i64 %call153)
  %ld154 = load ptr, ptr %a76
  %call155 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call156 = call i64 @axm_int_to_index(i64 %call155)
  %ld157 = load ptr, ptr %a3
  %call158 = call i64 @axm_vec_len(ptr %ld157)
  %call159 = call i64 @axm_int_from_i64(i64 %call158)
  call void @axm_vec_set(ptr %ld154, i64 %call156, i64 %call159)
  %ld160 = load i64, ptr %a13
  %ld161 = load ptr, ptr %a90
  %ld162 = load ptr, ptr %a76
  %ld163 = load ptr, ptr %a60
  %ld164 = load ptr, ptr %a81
  %ld165 = load ptr, ptr %a71
  %ld166 = load ptr, ptr %a86
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_190, i64 %ld160, ptr %ld161, ptr %ld162, ptr %ld163, ptr %ld164, ptr %ld165, ptr %ld166)
  br label %when_end66
}


define internal ptr @axm_fn_cuda_f64_matmul(ptr %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a84 = alloca ptr
  %a80 = alloca ptr
  %a75 = alloca ptr
  %a68 = alloca ptr
  %a63 = alloca ptr
  %a58 = alloca ptr
  %a27 = alloca i1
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call10 = call i32 @axm_int_cmp(i64 %ld8, i64 %call9)
  %cmp11 = icmp ne i32 %call10, 2
  br i1 %cmp11, label %logic_short13, label %logic_next12
logic_end7:
  %ld24 = load i1, ptr %a6
  br i1 %ld24, label %when_then25, label %when_end26
logic_next12:
  %ld14 = load i64, ptr %a4
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %logic_short19, label %logic_next18
logic_short13:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next18:
  %ld20 = load i64, ptr %a5
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i32 @axm_int_cmp(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i32 %call22, 2
  store i1 %cmp23, ptr %a6
  br label %logic_end7
logic_short19:
  store i1 true, ptr %a6
  br label %logic_end7
when_then25:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_169)
  unreachable
when_end26:
  %ld29 = load ptr, ptr %a1
  %call30 = call i64 @axm_vec_len(ptr %ld29)
  %call31 = call i64 @axm_int_from_i64(i64 %call30)
  %ld32 = load i64, ptr %a3
  %ld33 = load i64, ptr %a5
  %call34 = call i64 @axm_int_mul(i64 %ld32, i64 %ld33)
  %call35 = call i64 @axm_int_eq(i64 %call31, i64 %call34)
  %cmp36 = icmp ne i64 %call35, 0
  %bin37 = xor i1 %cmp36, true
  br i1 %bin37, label %logic_short39, label %logic_next38
logic_end28:
  %ld49 = load i1, ptr %a27
  br i1 %ld49, label %when_then50, label %when_end51
logic_next38:
  %ld40 = load ptr, ptr %a2
  %call41 = call i64 @axm_vec_len(ptr %ld40)
  %call42 = call i64 @axm_int_from_i64(i64 %call41)
  %ld43 = load i64, ptr %a5
  %ld44 = load i64, ptr %a4
  %call45 = call i64 @axm_int_mul(i64 %ld43, i64 %ld44)
  %call46 = call i64 @axm_int_eq(i64 %call42, i64 %call45)
  %cmp47 = icmp ne i64 %call46, 0
  %bin48 = xor i1 %cmp47, true
  store i1 %bin48, ptr %a27
  br label %logic_end28
logic_short39:
  store i1 true, ptr %a27
  br label %logic_end28
when_then50:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_170)
  unreachable
when_end51:
  %ld52 = load i64, ptr %a3
  %ld53 = load i64, ptr %a4
  %call54 = call i64 @axm_int_mul(i64 %ld52, i64 %ld53)
  %cast55 = bitcast double 0.0 to i64
  %call56 = call i64 @axm_int_to_i64(i64 %call54)
  %call57 = call ptr @axm_vec_fill(i64 %call56, i64 %cast55)
  store ptr %call57, ptr %a58
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call61 = call i64 @axm_int_to_i64(i64 %call59)
  %call62 = call ptr @axm_vec_fill(i64 %call61, i64 %call60)
  store ptr %call62, ptr %a63
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call66 = call i64 @axm_int_to_i64(i64 %call64)
  %call67 = call ptr @axm_vec_fill(i64 %call66, i64 %call65)
  store ptr %call67, ptr %a68
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld70 = load i64, ptr %a3
  %ld71 = load i64, ptr %a4
  %call72 = call i64 @axm_int_mul(i64 %ld70, i64 %ld71)
  %call73 = call i64 @axm_int_to_i64(i64 %call69)
  %call74 = call ptr @axm_vec_fill(i64 %call73, i64 %call72)
  store ptr %call74, ptr %a75
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast77 = bitcast double 0.0 to i64
  %call78 = call i64 @axm_int_to_i64(i64 %call76)
  %call79 = call ptr @axm_vec_fill(i64 %call78, i64 %cast77)
  store ptr %call79, ptr %a80
  %ld81 = load ptr, ptr %a1
  %ld82 = load ptr, ptr %a2
  %call83 = call ptr @axm_fn_cuda_flat_f64_2(ptr %ld81, ptr %ld82)
  store ptr %call83, ptr %a84
  %ld85 = load ptr, ptr %a63
  %call86 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call87 = call i64 @axm_int_to_index(i64 %call86)
  %ld88 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld85, i64 %call87, i64 %ld88)
  %ld89 = load ptr, ptr %a63
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call91 = call i64 @axm_int_to_index(i64 %call90)
  %ld92 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld89, i64 %call91, i64 %ld92)
  %ld93 = load ptr, ptr %a63
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call95 = call i64 @axm_int_to_index(i64 %call94)
  %ld96 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld93, i64 %call95, i64 %ld96)
  %ld97 = load ptr, ptr %a68
  %call98 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call99 = call i64 @axm_int_to_index(i64 %call98)
  %ld100 = load ptr, ptr %a1
  %call101 = call i64 @axm_vec_len(ptr %ld100)
  %call102 = call i64 @axm_int_from_i64(i64 %call101)
  call void @axm_vec_set(ptr %ld97, i64 %call99, i64 %call102)
  %ld103 = load ptr, ptr %a68
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call105 = call i64 @axm_int_to_index(i64 %call104)
  %ld106 = load ptr, ptr %a2
  %call107 = call i64 @axm_vec_len(ptr %ld106)
  %call108 = call i64 @axm_int_from_i64(i64 %call107)
  call void @axm_vec_set(ptr %ld103, i64 %call105, i64 %call108)
  %ld109 = load i64, ptr %a3
  %ld110 = load i64, ptr %a4
  %call111 = call i64 @axm_int_mul(i64 %ld109, i64 %ld110)
  %ld112 = load ptr, ptr %a84
  %ld113 = load ptr, ptr %a68
  %ld114 = load ptr, ptr %a58
  %ld115 = load ptr, ptr %a75
  %ld116 = load ptr, ptr %a63
  %ld117 = load ptr, ptr %a80
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_191, i64 %call111, ptr %ld112, ptr %ld113, ptr %ld114, ptr %ld115, ptr %ld116, ptr %ld117)
  %ld118 = load ptr, ptr %a58
  ret ptr %ld118
}


define internal ptr @axm_fn_cuda_f64_dot(ptr %p0, ptr %p1) {
entry:
  %a53 = alloca ptr
  %a49 = alloca ptr
  %a44 = alloca ptr
  %a39 = alloca ptr
  %a34 = alloca ptr
  %a29 = alloca ptr
  %a7 = alloca i1
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld9 = load i64, ptr %a6
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call11 = call i32 @axm_int_cmp(i64 %ld9, i64 %call10)
  %cmp12 = icmp ne i32 %call11, 2
  br i1 %cmp12, label %logic_short14, label %logic_next13
logic_end8:
  %ld22 = load i1, ptr %a7
  br i1 %ld22, label %when_then23, label %when_end24
logic_next13:
  %ld15 = load ptr, ptr %a2
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %ld18 = load i64, ptr %a6
  %call19 = call i64 @axm_int_eq(i64 %call17, i64 %ld18)
  %cmp20 = icmp ne i64 %call19, 0
  %bin21 = xor i1 %cmp20, true
  store i1 %bin21, ptr %a7
  br label %logic_end8
logic_short14:
  store i1 true, ptr %a7
  br label %logic_end8
when_then23:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_172)
  unreachable
when_end24:
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %cast26 = bitcast double 0.0 to i64
  %call27 = call i64 @axm_int_to_i64(i64 %call25)
  %call28 = call ptr @axm_vec_fill(i64 %call27, i64 %cast26)
  store ptr %call28, ptr %a29
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld31 = load i64, ptr %a6
  %call32 = call i64 @axm_int_to_i64(i64 %call30)
  %call33 = call ptr @axm_vec_fill(i64 %call32, i64 %ld31)
  store ptr %call33, ptr %a34
  %call35 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %ld36 = load i64, ptr %a6
  %call37 = call i64 @axm_int_to_i64(i64 %call35)
  %call38 = call ptr @axm_vec_fill(i64 %call37, i64 %ld36)
  store ptr %call38, ptr %a39
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call42 = call i64 @axm_int_to_i64(i64 %call40)
  %call43 = call ptr @axm_vec_fill(i64 %call42, i64 %call41)
  store ptr %call43, ptr %a44
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast46 = bitcast double 0.0 to i64
  %call47 = call i64 @axm_int_to_i64(i64 %call45)
  %call48 = call ptr @axm_vec_fill(i64 %call47, i64 %cast46)
  store ptr %call48, ptr %a49
  %ld50 = load ptr, ptr %a1
  %ld51 = load ptr, ptr %a2
  %call52 = call ptr @axm_fn_cuda_flat_f64_2(ptr %ld50, ptr %ld51)
  store ptr %call52, ptr %a53
  %ld54 = load ptr, ptr %a53
  %ld55 = load ptr, ptr %a39
  %ld56 = load ptr, ptr %a29
  %ld57 = load ptr, ptr %a44
  %ld58 = load ptr, ptr %a34
  %ld59 = load ptr, ptr %a49
  call void @axm_fn_cuda_f64_launch1(ptr @axm_str_192, ptr %ld54, ptr %ld55, ptr %ld56, ptr %ld57, ptr %ld58, ptr %ld59)
  %ld60 = load ptr, ptr %a29
  ret ptr %ld60
}


define internal ptr @axm_fn_cuda_f64_reduce(i64 %p0, ptr %p1) {
entry:
  %a37 = alloca ptr
  %a32 = alloca ptr
  %a27 = alloca ptr
  %a22 = alloca ptr
  %a17 = alloca ptr
  %a6 = alloca i64
  %a2 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a2
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  store i64 %call5, ptr %a6
  %ld7 = load i64, ptr %a6
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call9 = call i32 @axm_int_cmp(i64 %ld7, i64 %call8)
  %cmp10 = icmp ne i32 %call9, 2
  br i1 %cmp10, label %when_then11, label %when_end12
when_then11:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_174)
  unreachable
when_end12:
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %cast14 = bitcast double 0.0 to i64
  %call15 = call i64 @axm_int_to_i64(i64 %call13)
  %call16 = call ptr @axm_vec_fill(i64 %call15, i64 %cast14)
  store ptr %call16, ptr %a17
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call20 = call i64 @axm_int_to_i64(i64 %call18)
  %call21 = call ptr @axm_vec_fill(i64 %call20, i64 %call19)
  store ptr %call21, ptr %a22
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld24 = load i64, ptr %a6
  %call25 = call i64 @axm_int_to_i64(i64 %call23)
  %call26 = call ptr @axm_vec_fill(i64 %call25, i64 %ld24)
  store ptr %call26, ptr %a27
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call30 = call i64 @axm_int_to_i64(i64 %call28)
  %call31 = call ptr @axm_vec_fill(i64 %call30, i64 %call29)
  store ptr %call31, ptr %a32
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast34 = bitcast double 0.0 to i64
  %call35 = call i64 @axm_int_to_i64(i64 %call33)
  %call36 = call ptr @axm_vec_fill(i64 %call35, i64 %cast34)
  store ptr %call36, ptr %a37
  %ld38 = load ptr, ptr %a22
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call40 = call i64 @axm_int_to_index(i64 %call39)
  %ld41 = load i64, ptr %a6
  call void @axm_vec_set(ptr %ld38, i64 %call40, i64 %ld41)
  %ld42 = load ptr, ptr %a22
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call44 = call i64 @axm_int_to_index(i64 %call43)
  %ld45 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld42, i64 %call44, i64 %ld45)
  %ld46 = load ptr, ptr %a2
  %ld47 = load ptr, ptr %a27
  %ld48 = load ptr, ptr %a17
  %ld49 = load ptr, ptr %a32
  %ld50 = load ptr, ptr %a22
  %ld51 = load ptr, ptr %a37
  call void @axm_fn_cuda_f64_launch1(ptr @axm_str_193, ptr %ld46, ptr %ld47, ptr %ld48, ptr %ld49, ptr %ld50, ptr %ld51)
  %ld52 = load ptr, ptr %a17
  ret ptr %ld52
}


define internal ptr @axm_fn_cuda_f64_axis(i64 %p0, ptr %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %a68 = alloca ptr
  %a63 = alloca ptr
  %a58 = alloca ptr
  %a51 = alloca ptr
  %a46 = alloca ptr
  %a30 = alloca i64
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call10 = call i32 @axm_int_cmp(i64 %ld8, i64 %call9)
  %cmp11 = icmp ne i32 %call10, 2
  br i1 %cmp11, label %logic_short13, label %logic_next12
logic_end7:
  %ld24 = load i1, ptr %a6
  br i1 %ld24, label %when_then25, label %when_end26
logic_next12:
  %ld14 = load i64, ptr %a4
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call16 = call i32 @axm_int_cmp(i64 %ld14, i64 %call15)
  %cmp17 = icmp ne i32 %call16, 2
  br i1 %cmp17, label %logic_short19, label %logic_next18
logic_short13:
  store i1 true, ptr %a6
  br label %logic_end7
logic_next18:
  %ld20 = load i64, ptr %a5
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i32 @axm_int_cmp(i64 %ld20, i64 %call21)
  %cmp23 = icmp ne i32 %call22, 2
  store i1 %cmp23, ptr %a6
  br label %logic_end7
logic_short19:
  store i1 true, ptr %a6
  br label %logic_end7
when_then25:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_176)
  unreachable
when_end26:
  %ld27 = load i64, ptr %a3
  %ld28 = load i64, ptr %a4
  %call29 = call i64 @axm_int_mul(i64 %ld27, i64 %ld28)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a2
  %call32 = call i64 @axm_vec_len(ptr %ld31)
  %call33 = call i64 @axm_int_from_i64(i64 %call32)
  %ld34 = load i64, ptr %a30
  %ld35 = load i64, ptr %a5
  %call36 = call i64 @axm_int_mul(i64 %ld34, i64 %ld35)
  %call37 = call i64 @axm_int_eq(i64 %call33, i64 %call36)
  %cmp38 = icmp ne i64 %call37, 0
  %bin39 = xor i1 %cmp38, true
  br i1 %bin39, label %when_then40, label %when_end41
when_then40:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_177)
  unreachable
when_end41:
  %ld42 = load i64, ptr %a30
  %cast43 = bitcast double 0.0 to i64
  %call44 = call i64 @axm_int_to_i64(i64 %ld42)
  %call45 = call ptr @axm_vec_fill(i64 %call44, i64 %cast43)
  store ptr %call45, ptr %a46
  %call47 = call i64 @axm_int_from_str(ptr @axm_str_60)
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call49 = call i64 @axm_int_to_i64(i64 %call47)
  %call50 = call ptr @axm_vec_fill(i64 %call49, i64 %call48)
  store ptr %call50, ptr %a51
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld53 = load ptr, ptr %a2
  %call54 = call i64 @axm_vec_len(ptr %ld53)
  %call55 = call i64 @axm_int_from_i64(i64 %call54)
  %call56 = call i64 @axm_int_to_i64(i64 %call52)
  %call57 = call ptr @axm_vec_fill(i64 %call56, i64 %call55)
  store ptr %call57, ptr %a58
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld60 = load i64, ptr %a30
  %call61 = call i64 @axm_int_to_i64(i64 %call59)
  %call62 = call ptr @axm_vec_fill(i64 %call61, i64 %ld60)
  store ptr %call62, ptr %a63
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast65 = bitcast double 0.0 to i64
  %call66 = call i64 @axm_int_to_i64(i64 %call64)
  %call67 = call ptr @axm_vec_fill(i64 %call66, i64 %cast65)
  store ptr %call67, ptr %a68
  %ld69 = load ptr, ptr %a51
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call71 = call i64 @axm_int_to_index(i64 %call70)
  %ld72 = load i64, ptr %a30
  call void @axm_vec_set(ptr %ld69, i64 %call71, i64 %ld72)
  %ld73 = load ptr, ptr %a51
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call75 = call i64 @axm_int_to_index(i64 %call74)
  %ld76 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld73, i64 %call75, i64 %ld76)
  %ld77 = load ptr, ptr %a51
  %call78 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call79 = call i64 @axm_int_to_index(i64 %call78)
  %ld80 = load i64, ptr %a4
  call void @axm_vec_set(ptr %ld77, i64 %call79, i64 %ld80)
  %ld81 = load ptr, ptr %a51
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call83 = call i64 @axm_int_to_index(i64 %call82)
  %ld84 = load i64, ptr %a5
  call void @axm_vec_set(ptr %ld81, i64 %call83, i64 %ld84)
  %ld85 = load ptr, ptr %a51
  %call86 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call87 = call i64 @axm_int_to_index(i64 %call86)
  %ld88 = load i64, ptr %a1
  call void @axm_vec_set(ptr %ld85, i64 %call87, i64 %ld88)
  %ld89 = load i64, ptr %a30
  %ld90 = load ptr, ptr %a2
  %ld91 = load ptr, ptr %a58
  %ld92 = load ptr, ptr %a46
  %ld93 = load ptr, ptr %a63
  %ld94 = load ptr, ptr %a51
  %ld95 = load ptr, ptr %a68
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_194, i64 %ld89, ptr %ld90, ptr %ld91, ptr %ld92, ptr %ld93, ptr %ld94, ptr %ld95)
  %ld96 = load ptr, ptr %a46
  ret ptr %ld96
}


define internal ptr @axm_fn_cuda_f64_softmax(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a60 = alloca ptr
  %a55 = alloca ptr
  %a48 = alloca ptr
  %a41 = alloca ptr
  %a36 = alloca ptr
  %a4 = alloca i1
  %a3 = alloca i64
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store i64 %p2, ptr %a3
  %ld6 = load i64, ptr %a2
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call8 = call i32 @axm_int_cmp(i64 %ld6, i64 %call7)
  %cmp9 = icmp ne i32 %call8, 2
  br i1 %cmp9, label %logic_short11, label %logic_next10
logic_end5:
  %ld16 = load i1, ptr %a4
  br i1 %ld16, label %when_then17, label %when_end18
logic_next10:
  %ld12 = load i64, ptr %a3
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call14 = call i32 @axm_int_cmp(i64 %ld12, i64 %call13)
  %cmp15 = icmp ne i32 %call14, 2
  store i1 %cmp15, ptr %a4
  br label %logic_end5
logic_short11:
  store i1 true, ptr %a4
  br label %logic_end5
when_then17:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_179)
  unreachable
when_end18:
  %ld19 = load ptr, ptr %a1
  %call20 = call i64 @axm_vec_len(ptr %ld19)
  %call21 = call i64 @axm_int_from_i64(i64 %call20)
  %ld22 = load i64, ptr %a2
  %ld23 = load i64, ptr %a3
  %call24 = call i64 @axm_int_mul(i64 %ld22, i64 %ld23)
  %call25 = call i64 @axm_int_eq(i64 %call21, i64 %call24)
  %cmp26 = icmp ne i64 %call25, 0
  %bin27 = xor i1 %cmp26, true
  br i1 %bin27, label %when_then28, label %when_end29
when_then28:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_180)
  unreachable
when_end29:
  %ld30 = load ptr, ptr %a1
  %call31 = call i64 @axm_vec_len(ptr %ld30)
  %call32 = call i64 @axm_int_from_i64(i64 %call31)
  %cast33 = bitcast double 0.0 to i64
  %call34 = call i64 @axm_int_to_i64(i64 %call32)
  %call35 = call ptr @axm_vec_fill(i64 %call34, i64 %cast33)
  store ptr %call35, ptr %a36
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_3)
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call39 = call i64 @axm_int_to_i64(i64 %call37)
  %call40 = call ptr @axm_vec_fill(i64 %call39, i64 %call38)
  store ptr %call40, ptr %a41
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld43 = load ptr, ptr %a1
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %call45 = call i64 @axm_int_from_i64(i64 %call44)
  %call46 = call i64 @axm_int_to_i64(i64 %call42)
  %call47 = call ptr @axm_vec_fill(i64 %call46, i64 %call45)
  store ptr %call47, ptr %a48
  %call49 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %ld50 = load ptr, ptr %a1
  %call51 = call i64 @axm_vec_len(ptr %ld50)
  %call52 = call i64 @axm_int_from_i64(i64 %call51)
  %call53 = call i64 @axm_int_to_i64(i64 %call49)
  %call54 = call ptr @axm_vec_fill(i64 %call53, i64 %call52)
  store ptr %call54, ptr %a55
  %call56 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %cast57 = bitcast double 0.0 to i64
  %call58 = call i64 @axm_int_to_i64(i64 %call56)
  %call59 = call ptr @axm_vec_fill(i64 %call58, i64 %cast57)
  store ptr %call59, ptr %a60
  %ld61 = load ptr, ptr %a41
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call63 = call i64 @axm_int_to_index(i64 %call62)
  %ld64 = load i64, ptr %a2
  call void @axm_vec_set(ptr %ld61, i64 %call63, i64 %ld64)
  %ld65 = load ptr, ptr %a41
  %call66 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call67 = call i64 @axm_int_to_index(i64 %call66)
  %ld68 = load i64, ptr %a3
  call void @axm_vec_set(ptr %ld65, i64 %call67, i64 %ld68)
  %ld69 = load i64, ptr %a2
  %ld70 = load ptr, ptr %a1
  %ld71 = load ptr, ptr %a48
  %ld72 = load ptr, ptr %a36
  %ld73 = load ptr, ptr %a55
  %ld74 = load ptr, ptr %a41
  %ld75 = load ptr, ptr %a60
  call void @axm_fn_cuda_f64_launch(ptr @axm_str_195, i64 %ld69, ptr %ld70, ptr %ld71, ptr %ld72, ptr %ld73, ptr %ld74, ptr %ld75)
  %ld76 = load ptr, ptr %a36
  ret ptr %ld76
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
  call void @axm_tf_2(ptr %call3, i64 %cast4)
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
  ret ptr @axm_str_196
}


define internal ptr @axm_fn_json_array(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_str_join(ptr @axm_str_198, ptr %ld2)
  %call4 = call ptr @axm_str_concat(ptr @axm_str_197, ptr %call3)
  %call5 = call ptr @axm_str_concat(ptr %call4, ptr @axm_str_199)
  ret ptr %call5
}


define internal ptr @axm_fn_json_object(ptr %p0, ptr %p1) {
entry:
  %a53 = alloca ptr
  %a26 = alloca ptr
  %a18 = alloca i64
  %a16 = alloca ptr
  %a11 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  %call9 = call i64 @axm_int_eq(i64 %call5, i64 %call8)
  %cmp10 = icmp ne i64 %call9, 0
  br i1 %cmp10, label %then12, label %else13
then12:
  %call15 = call ptr @axm_vec_new(i64 0)
  store ptr %call15, ptr %a16
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call17, ptr %a18
  br label %loop_header19
else13:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_203)
  unreachable
ifend14:
  %ld56 = load ptr, ptr %a11
  ret ptr %ld56
loop_header19:
  %ld20 = load i64, ptr %a18
  %ld21 = load ptr, ptr %a1
  %call22 = call i64 @axm_vec_len(ptr %ld21)
  %call23 = call i64 @axm_int_from_i64(i64 %call22)
  %call24 = call i64 @axm_int_eq(i64 %ld20, i64 %call23)
  %cmp25 = icmp ne i64 %call24, 0
  br i1 %cmp25, label %then27, label %else28
then27:
  %ld30 = load ptr, ptr %a16
  %call31 = call ptr @axm_str_join(ptr @axm_str_198, ptr %ld30)
  %call32 = call ptr @axm_str_concat(ptr @axm_str_200, ptr %call31)
  %call33 = call ptr @axm_str_concat(ptr %call32, ptr @axm_str_201)
  store ptr %call33, ptr %a26
  br label %ifend29
else28:
  %ld34 = load ptr, ptr %a16
  %ld35 = load ptr, ptr %a1
  %ld36 = load i64, ptr %a18
  %call37 = call i64 @axm_int_to_index(i64 %ld36)
  %call38 = call i64 @axm_vec_at(ptr %ld35, i64 %call37)
  %cast39 = inttoptr i64 %call38 to ptr
  %call40 = call ptr @axm_fn_json_quote(ptr %cast39)
  %ld41 = load ptr, ptr %a2
  %ld42 = load i64, ptr %a18
  %call43 = call i64 @axm_int_to_index(i64 %ld42)
  %call44 = call i64 @axm_vec_at(ptr %ld41, i64 %call43)
  %cast45 = inttoptr i64 %call44 to ptr
  %call46 = call ptr @axm_str_concat(ptr @axm_str_202, ptr %cast45)
  %call47 = call ptr @axm_str_concat(ptr %call40, ptr %call46)
  %cast48 = ptrtoint ptr %call47 to i64
  call void @axm_vec_push(ptr %ld34, i64 %cast48)
  %ld49 = load i64, ptr %a18
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call51 = call i64 @axm_int_add(i64 %ld49, i64 %call50)
  store i64 %call51, ptr %a18
  br label %loop_header19
ifend29:
  %ld52 = load ptr, ptr %a26
  store ptr %ld52, ptr %a53
  br label %loop_exit54
loop_exit54:
  %ld55 = load ptr, ptr %a53
  store ptr %ld55, ptr %a11
  br label %ifend14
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
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call22 = call i64 @axm_int_to_index(i64 %call21)
  %call23 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast24 = inttoptr i64 %call23 to ptr
  %cast25 = ptrtoint ptr %cast24 to i64
  call void @axm_vec_push(ptr %ld19, i64 %cast25)
  %ld26 = load ptr, ptr %a5
  %ld27 = load ptr, ptr %a18
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call29 = call i64 @axm_int_to_index(i64 %call28)
  %call30 = call i64 @axm_tuple_get(ptr %ld27, i64 1)
  %cast31 = inttoptr i64 %call30 to ptr
  %cast32 = ptrtoint ptr %cast31 to i64
  call void @axm_vec_push(ptr %ld26, i64 %cast32)
  %ld33 = load i64, ptr %a9
  %bin34 = add i64 %ld33, 1
  store i64 %bin34, ptr %a9
  br label %iter_hdr10
iter_exit12:
  %ld35 = load ptr, ptr %a3
  %ld36 = load ptr, ptr %a5
  %call37 = call ptr @axm_fn_json_object(ptr %ld35, ptr %ld36)
  ret ptr %call37
}


define internal i64 @axm_fn_json_node_count(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_vec_len(ptr %ld2)
  %call4 = call i64 @axm_int_from_i64(i64 %call3)
  ret i64 %call4
}


define internal ptr @axm_fn_json_kind(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_int_to_index(i64 %ld4)
  %call6 = call i64 @axm_vec_at(ptr %ld3, i64 %call5)
  %cast7 = inttoptr i64 %call6 to ptr
  %call8 = call i64 @axm_tuple_get(ptr %cast7, i64 0)
  %cast9 = inttoptr i64 %call8 to ptr
  ret ptr %cast9
}


define internal ptr @axm_fn_json_text(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_int_to_index(i64 %ld4)
  %call6 = call i64 @axm_vec_at(ptr %ld3, i64 %call5)
  %cast7 = inttoptr i64 %call6 to ptr
  %call8 = call i64 @axm_tuple_get(ptr %cast7, i64 1)
  %cast9 = inttoptr i64 %call8 to ptr
  ret ptr %cast9
}


define internal ptr @axm_fn_json_key(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_int_to_index(i64 %ld4)
  %call6 = call i64 @axm_vec_at(ptr %ld3, i64 %call5)
  %cast7 = inttoptr i64 %call6 to ptr
  %call8 = call i64 @axm_tuple_get(ptr %cast7, i64 2)
  %cast9 = inttoptr i64 %call8 to ptr
  ret ptr %cast9
}


define internal i64 @axm_fn_json_parent(ptr %p0, i64 %p1) {
entry:
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %ld4 = load i64, ptr %a2
  %call5 = call i64 @axm_int_to_index(i64 %ld4)
  %call6 = call i64 @axm_vec_at(ptr %ld3, i64 %call5)
  %cast7 = inttoptr i64 %call6 to ptr
  %call8 = call i64 @axm_tuple_get(ptr %cast7, i64 3)
  ret i64 %call8
}


define internal ptr @axm_fn_json_child_indices(ptr %p0, i64 %p1) {
entry:
  %a22 = alloca i64
  %a14 = alloca i64
  %a12 = alloca ptr
  %a4 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  %call3 = call ptr @axm_vec_new(i64 0)
  store ptr %call3, ptr %a4
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_8)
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
  %call25 = call i64 @axm_fn_json_parent(ptr %ld23, i64 %ld24)
  %ld26 = load i64, ptr %a2
  %call27 = call i64 @axm_int_eq(i64 %call25, i64 %ld26)
  %cmp28 = icmp ne i64 %call27, 0
  br i1 %cmp28, label %then29, label %else30
iter_exit17:
  %ld36 = load ptr, ptr %a4
  ret ptr %ld36
then29:
  %ld32 = load ptr, ptr %a4
  %ld33 = load i64, ptr %a22
  call void @axm_vec_push(ptr %ld32, i64 %ld33)
  br label %ifend31
else30:
  br label %ifend31
ifend31:
  %ld34 = load i64, ptr %a14
  %bin35 = add i64 %ld34, 1
  store i64 %bin35, ptr %a14
  br label %iter_hdr15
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
  %call7 = call i64 @axm_int_from_i64(i64 %call6)
  ret i64 %call7
}


define internal ptr @axm_fn_json_child_at(ptr %p0, i64 %p1, i64 %p2) {
entry:
  %a23 = alloca ptr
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
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call12 = call i32 @axm_int_cmp(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i32 %call12, 0
  br i1 %cmp13, label %logic_next14, label %logic_short15
logic_end9:
  %ld22 = load i1, ptr %a8
  br i1 %ld22, label %then24, label %else25
logic_next14:
  %ld16 = load i64, ptr %a3
  %ld17 = load ptr, ptr %a7
  %call18 = call i64 @axm_vec_len(ptr %ld17)
  %call19 = call i64 @axm_int_from_i64(i64 %call18)
  %call20 = call i32 @axm_int_cmp(i64 %ld16, i64 %call19)
  %cmp21 = icmp eq i32 %call20, 0
  store i1 %cmp21, ptr %a8
  br label %logic_end9
logic_short15:
  store i1 false, ptr %a8
  br label %logic_end9
then24:
  %ld27 = load ptr, ptr %a7
  %ld28 = load i64, ptr %a3
  %call29 = call i64 @axm_int_to_index(i64 %ld28)
  %call30 = call i64 @axm_vec_at(ptr %ld27, i64 %call29)
  %call31 = call ptr @axm_opt_some(i64 %call30)
  store ptr %call31, ptr %a23
  br label %ifend26
else25:
  %ld32 = load ptr, ptr @axm_g_json_none_int
  store ptr %ld32, ptr %a23
  br label %ifend26
ifend26:
  %ld33 = load ptr, ptr %a23
  ret ptr %ld33
}


define internal ptr @axm_fn_json_get(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a48 = alloca ptr
  %a37 = alloca ptr
  %a26 = alloca i64
  %a17 = alloca ptr
  %a9 = alloca i64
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
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call8, ptr %a9
  br label %loop_header10
loop_header10:
  %ld11 = load i64, ptr %a9
  %ld12 = load ptr, ptr %a7
  %call13 = call i64 @axm_vec_len(ptr %ld12)
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  %call15 = call i32 @axm_int_cmp(i64 %ld11, i64 %call14)
  %cmp16 = icmp ne i32 %call15, 0
  br i1 %cmp16, label %then18, label %else19
then18:
  %ld21 = load ptr, ptr @axm_g_json_none_int
  store ptr %ld21, ptr %a17
  br label %ifend20
else19:
  %ld22 = load ptr, ptr %a7
  %ld23 = load i64, ptr %a9
  %call24 = call i64 @axm_int_to_index(i64 %ld23)
  %call25 = call i64 @axm_vec_at(ptr %ld22, i64 %call24)
  store i64 %call25, ptr %a26
  %ld27 = load ptr, ptr %a1
  %ld28 = load i64, ptr %a26
  %call29 = call ptr @axm_fn_json_key(ptr %ld27, i64 %ld28)
  %ld30 = load ptr, ptr %a3
  %cast31 = ptrtoint ptr %call29 to i64
  %cast32 = ptrtoint ptr %ld30 to i64
  %cast33 = inttoptr i64 %cast31 to ptr
  %cast34 = inttoptr i64 %cast32 to ptr
  %call35 = call i64 @axm_str_eq(ptr %cast33, ptr %cast34)
  %cmp36 = icmp ne i64 %call35, 0
  br i1 %cmp36, label %then38, label %else39
ifend20:
  %ld47 = load ptr, ptr %a17
  store ptr %ld47, ptr %a48
  br label %loop_exit49
then38:
  %ld41 = load i64, ptr %a26
  %call42 = call ptr @axm_opt_some(i64 %ld41)
  store ptr %call42, ptr %a37
  br label %ifend40
else39:
  %ld43 = load i64, ptr %a9
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call45 = call i64 @axm_int_add(i64 %ld43, i64 %call44)
  store i64 %call45, ptr %a9
  br label %loop_header10
ifend40:
  %ld46 = load ptr, ptr %a37
  store ptr %ld46, ptr %a17
  br label %ifend20
loop_exit49:
  %ld50 = load ptr, ptr %a48
  ret ptr %ld50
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
  %cast7 = ptrtoint ptr @axm_str_204 to i64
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
  %cast7 = ptrtoint ptr @axm_str_205 to i64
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
  %cast7 = ptrtoint ptr @axm_str_205 to i64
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
  %cast7 = ptrtoint ptr @axm_str_206 to i64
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


define internal i64 @axm_fn_json_parse_number(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a272 = alloca double
  %a263 = alloca i64
  %a262 = alloca ptr
  %a256 = alloca i64
  %a223 = alloca i1
  %a212 = alloca i1
  %a189 = alloca i1
  %a188 = alloca ptr
  %a179 = alloca ptr
  %a132 = alloca i1
  %a123 = alloca i1
  %a97 = alloca i1
  %a95 = alloca i1
  %a71 = alloca i1
  %a58 = alloca i64
  %a41 = alloca i1
  %a40 = alloca i1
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
  %call15 = call i32 @axm_int_cmp(i64 %call13, i64 %ld14)
  %cmp16 = icmp eq i32 %call15, 0
  br i1 %cmp16, label %logic_next17, label %logic_short18
logic_end11:
  %ld31 = load i1, ptr %a10
  br i1 %ld31, label %then32, label %else33
logic_next17:
  %ld19 = load ptr, ptr %a1
  %ld20 = load ptr, ptr %a3
  %call21 = call i64 @axm_ref_get(ptr %ld20)
  %call22 = call i64 @axm_int_to_index(i64 %call21)
  %call23 = call i64 @axm_vec_at(ptr %ld19, i64 %call22)
  %cast24 = trunc i64 %call23 to i32
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_207)
  %call26 = call i64 @axm_int_to_index(i64 %call25)
  %call27 = call i32 @axm_chr(i64 %call26)
  %cast28 = zext i32 %cast24 to i64
  %cast29 = zext i32 %call27 to i64
  %cmp30 = icmp eq i64 %cast28, %cast29
  store i1 %cmp30, ptr %a10
  br label %logic_end11
logic_short18:
  store i1 false, ptr %a10
  br label %logic_end11
then32:
  %ld35 = load ptr, ptr %a3
  %ld36 = load ptr, ptr %a3
  %call37 = call i64 @axm_ref_get(ptr %ld36)
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call39 = call i64 @axm_int_add(i64 %call37, i64 %call38)
  call void @axm_ref_set(ptr %ld35, i64 %call39)
  br label %ifend34
else33:
  br label %ifend34
ifend34:
  store i1 false, ptr %a40
  store i1 false, ptr %a41
  br label %loop_header42
loop_header42:
  %ld43 = load ptr, ptr %a3
  %call44 = call i64 @axm_ref_get(ptr %ld43)
  %ld45 = load i64, ptr %a2
  %call46 = call i32 @axm_int_cmp(i64 %call44, i64 %ld45)
  %cmp47 = icmp ne i32 %call46, 0
  br i1 %cmp47, label %then48, label %else49
then48:
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a1
  %ld52 = load ptr, ptr %a3
  %call53 = call i64 @axm_ref_get(ptr %ld52)
  %call54 = call i64 @axm_int_to_index(i64 %call53)
  %call55 = call i64 @axm_vec_at(ptr %ld51, i64 %call54)
  %cast56 = trunc i64 %call55 to i32
  %call57 = call i64 @axm_ord(i32 %cast56)
  store i64 %call57, ptr %a58
  %ld59 = load i64, ptr %a58
  %call60 = call i1 @axm_fn_json_is_digit(i64 %ld59)
  br i1 %call60, label %then61, label %else62
ifend50:
  br label %loop_exit171
then61:
  %ld64 = load ptr, ptr %a3
  %ld65 = load ptr, ptr %a3
  %call66 = call i64 @axm_ref_get(ptr %ld65)
  %call67 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call68 = call i64 @axm_int_add(i64 %call66, i64 %call67)
  call void @axm_ref_set(ptr %ld64, i64 %call68)
  %ld69 = load i1, ptr %a40
  %ld70 = load i1, ptr %a41
  store i1 %ld69, ptr %a40
  store i1 %ld70, ptr %a41
  br label %loop_header42
else62:
  %ld73 = load i64, ptr %a58
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_208)
  %call75 = call i64 @axm_int_eq(i64 %ld73, i64 %call74)
  %cmp76 = icmp ne i64 %call75, 0
  br i1 %cmp76, label %logic_next77, label %logic_short78
ifend63:
  br label %ifend50
logic_end72:
  %ld85 = load i1, ptr %a71
  br i1 %ld85, label %then86, label %else87
logic_next77:
  %ld79 = load i1, ptr %a40
  %bin80 = xor i1 %ld79, true
  br i1 %bin80, label %logic_next81, label %logic_short82
logic_short78:
  store i1 false, ptr %a71
  br label %logic_end72
logic_next81:
  %ld83 = load i1, ptr %a41
  %bin84 = xor i1 %ld83, true
  store i1 %bin84, ptr %a71
  br label %logic_end72
logic_short82:
  store i1 false, ptr %a71
  br label %logic_end72
then86:
  %ld89 = load ptr, ptr %a3
  %ld90 = load ptr, ptr %a3
  %call91 = call i64 @axm_ref_get(ptr %ld90)
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call93 = call i64 @axm_int_add(i64 %call91, i64 %call92)
  call void @axm_ref_set(ptr %ld89, i64 %call93)
  %ld94 = load i1, ptr %a41
  store i1 true, ptr %a40
  store i1 %ld94, ptr %a41
  br label %loop_header42
else87:
  %ld99 = load i64, ptr %a58
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_209)
  %call101 = call i64 @axm_int_eq(i64 %ld99, i64 %call100)
  %cmp102 = icmp ne i64 %call101, 0
  br i1 %cmp102, label %logic_short104, label %logic_next103
ifend88:
  br label %ifend63
logic_end96:
  %ld114 = load i1, ptr %a95
  br i1 %ld114, label %then115, label %else116
logic_end98:
  %ld109 = load i1, ptr %a97
  br i1 %ld109, label %logic_next110, label %logic_short111
logic_next103:
  %ld105 = load i64, ptr %a58
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_210)
  %call107 = call i64 @axm_int_eq(i64 %ld105, i64 %call106)
  %cmp108 = icmp ne i64 %call107, 0
  store i1 %cmp108, ptr %a97
  br label %logic_end98
logic_short104:
  store i1 true, ptr %a97
  br label %logic_end98
logic_next110:
  %ld112 = load i1, ptr %a41
  %bin113 = xor i1 %ld112, true
  store i1 %bin113, ptr %a95
  br label %logic_end96
logic_short111:
  store i1 false, ptr %a95
  br label %logic_end96
then115:
  %ld118 = load ptr, ptr %a3
  %ld119 = load ptr, ptr %a3
  %call120 = call i64 @axm_ref_get(ptr %ld119)
  %call121 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call122 = call i64 @axm_int_add(i64 %call120, i64 %call121)
  call void @axm_ref_set(ptr %ld118, i64 %call122)
  %ld125 = load ptr, ptr %a3
  %call126 = call i64 @axm_ref_get(ptr %ld125)
  %ld127 = load i64, ptr %a2
  %call128 = call i32 @axm_int_cmp(i64 %call126, i64 %ld127)
  %cmp129 = icmp eq i32 %call128, 0
  br i1 %cmp129, label %logic_next130, label %logic_short131
else116:
  br label %ifend117
ifend117:
  br label %ifend88
logic_end124:
  %ld161 = load i1, ptr %a123
  br i1 %ld161, label %then162, label %else163
logic_next130:
  %ld134 = load ptr, ptr %a1
  %ld135 = load ptr, ptr %a3
  %call136 = call i64 @axm_ref_get(ptr %ld135)
  %call137 = call i64 @axm_int_to_index(i64 %call136)
  %call138 = call i64 @axm_vec_at(ptr %ld134, i64 %call137)
  %cast139 = trunc i64 %call138 to i32
  %call140 = call i64 @axm_int_from_str(ptr @axm_str_211)
  %call141 = call i64 @axm_int_to_index(i64 %call140)
  %call142 = call i32 @axm_chr(i64 %call141)
  %cast143 = zext i32 %cast139 to i64
  %cast144 = zext i32 %call142 to i64
  %cmp145 = icmp eq i64 %cast143, %cast144
  br i1 %cmp145, label %logic_short147, label %logic_next146
logic_short131:
  store i1 false, ptr %a123
  br label %logic_end124
logic_end133:
  %ld160 = load i1, ptr %a132
  store i1 %ld160, ptr %a123
  br label %logic_end124
logic_next146:
  %ld148 = load ptr, ptr %a1
  %ld149 = load ptr, ptr %a3
  %call150 = call i64 @axm_ref_get(ptr %ld149)
  %call151 = call i64 @axm_int_to_index(i64 %call150)
  %call152 = call i64 @axm_vec_at(ptr %ld148, i64 %call151)
  %cast153 = trunc i64 %call152 to i32
  %call154 = call i64 @axm_int_from_str(ptr @axm_str_207)
  %call155 = call i64 @axm_int_to_index(i64 %call154)
  %call156 = call i32 @axm_chr(i64 %call155)
  %cast157 = zext i32 %cast153 to i64
  %cast158 = zext i32 %call156 to i64
  %cmp159 = icmp eq i64 %cast157, %cast158
  store i1 %cmp159, ptr %a132
  br label %logic_end133
logic_short147:
  store i1 true, ptr %a132
  br label %logic_end133
then162:
  %ld165 = load ptr, ptr %a3
  %ld166 = load ptr, ptr %a3
  %call167 = call i64 @axm_ref_get(ptr %ld166)
  %call168 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call169 = call i64 @axm_int_add(i64 %call167, i64 %call168)
  call void @axm_ref_set(ptr %ld165, i64 %call169)
  br label %ifend164
else163:
  br label %ifend164
ifend164:
  %ld170 = load i1, ptr %a40
  store i1 %ld170, ptr %a40
  store i1 true, ptr %a41
  br label %loop_header42
loop_exit171:
  %ld172 = load ptr, ptr %a1
  %ld173 = load i64, ptr %a9
  %ld174 = load ptr, ptr %a3
  %call175 = call i64 @axm_ref_get(ptr %ld174)
  %call176 = call i64 @axm_int_to_index(i64 %ld173)
  %call177 = call i64 @axm_int_to_index(i64 %call175)
  %call178 = call ptr @axm_vec_slice(ptr %ld172, i64 %call176, i64 %call177)
  store ptr %call178, ptr %a179
  %ld180 = load ptr, ptr %a1
  %ld181 = load i64, ptr %a9
  %ld182 = load ptr, ptr %a3
  %call183 = call i64 @axm_ref_get(ptr %ld182)
  %call184 = call i64 @axm_int_to_index(i64 %ld181)
  %call185 = call i64 @axm_int_to_index(i64 %call183)
  %call186 = call ptr @axm_vec_slice(ptr %ld180, i64 %call184, i64 %call185)
  %call187 = call ptr @axm_fn_json_chars_to_str(ptr %call186)
  store ptr %call187, ptr %a188
  %ld191 = load ptr, ptr %a179
  %call192 = call i64 @axm_vec_len(ptr %ld191)
  %call193 = call i64 @axm_int_from_i64(i64 %call192)
  %call194 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call195 = call i32 @axm_int_cmp(i64 %call193, i64 %call194)
  %cmp196 = icmp eq i32 %call195, 2
  br i1 %cmp196, label %logic_next197, label %logic_short198
logic_end190:
  %ld255 = load i1, ptr %a189
  br i1 %ld255, label %then257, label %else258
logic_next197:
  %ld199 = load ptr, ptr %a179
  %ld200 = load ptr, ptr %a179
  %call201 = call i64 @axm_vec_len(ptr %ld200)
  %call202 = call i64 @axm_int_from_i64(i64 %call201)
  %call203 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call204 = call i64 @axm_int_sub(i64 %call202, i64 %call203)
  %call205 = call i64 @axm_int_to_index(i64 %call204)
  %call206 = call i64 @axm_vec_at(ptr %ld199, i64 %call205)
  %cast207 = trunc i64 %call206 to i32
  %call208 = call i64 @axm_ord(i32 %cast207)
  %call209 = call i1 @axm_fn_json_is_digit(i64 %call208)
  br i1 %call209, label %logic_next210, label %logic_short211
logic_short198:
  store i1 false, ptr %a189
  br label %logic_end190
logic_next210:
  %ld214 = load ptr, ptr %a179
  %call215 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call216 = call i64 @axm_int_to_index(i64 %call215)
  %call217 = call i64 @axm_vec_at(ptr %ld214, i64 %call216)
  %cast218 = trunc i64 %call217 to i32
  %call219 = call i64 @axm_ord(i32 %cast218)
  %call220 = call i1 @axm_fn_json_is_digit(i64 %call219)
  br i1 %call220, label %logic_short222, label %logic_next221
logic_short211:
  store i1 false, ptr %a189
  br label %logic_end190
logic_end213:
  %ld254 = load i1, ptr %a212
  store i1 %ld254, ptr %a189
  br label %logic_end190
logic_next221:
  %ld225 = load ptr, ptr %a179
  %call226 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call227 = call i64 @axm_int_to_index(i64 %call226)
  %call228 = call i64 @axm_vec_at(ptr %ld225, i64 %call227)
  %cast229 = trunc i64 %call228 to i32
  %call230 = call i64 @axm_int_from_str(ptr @axm_str_207)
  %call231 = call i64 @axm_int_to_index(i64 %call230)
  %call232 = call i32 @axm_chr(i64 %call231)
  %cast233 = zext i32 %cast229 to i64
  %cast234 = zext i32 %call232 to i64
  %cmp235 = icmp eq i64 %cast233, %cast234
  br i1 %cmp235, label %logic_next236, label %logic_short237
logic_short222:
  store i1 true, ptr %a212
  br label %logic_end213
logic_end224:
  %ld253 = load i1, ptr %a223
  store i1 %ld253, ptr %a212
  br label %logic_end213
logic_next236:
  %ld238 = load ptr, ptr %a179
  %call239 = call i64 @axm_vec_len(ptr %ld238)
  %call240 = call i64 @axm_int_from_i64(i64 %call239)
  %call241 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call242 = call i32 @axm_int_cmp(i64 %call240, i64 %call241)
  %cmp243 = icmp eq i32 %call242, 2
  br i1 %cmp243, label %logic_next244, label %logic_short245
logic_short237:
  store i1 false, ptr %a223
  br label %logic_end224
logic_next244:
  %ld246 = load ptr, ptr %a179
  %call247 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call248 = call i64 @axm_int_to_index(i64 %call247)
  %call249 = call i64 @axm_vec_at(ptr %ld246, i64 %call248)
  %cast250 = trunc i64 %call249 to i32
  %call251 = call i64 @axm_ord(i32 %cast250)
  %call252 = call i1 @axm_fn_json_is_digit(i64 %call251)
  store i1 %call252, ptr %a223
  br label %logic_end224
logic_short245:
  store i1 false, ptr %a223
  br label %logic_end224
then257:
  %ld260 = load ptr, ptr %a188
  %call261 = call ptr @axm_parse_f64_opt(ptr %ld260)
  store ptr %call261, ptr %a262
  %ld265 = load ptr, ptr %a262
  %call266 = call i64 @axm_opt_is_some(ptr %ld265)
  %cmp267 = icmp ne i64 %call266, 0
  br i1 %cmp267, label %match_case268, label %match_next269
else258:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_212)
  unreachable
ifend259:
  %ld284 = load i64, ptr %a256
  ret i64 %ld284
match_end264:
  %ld283 = load i64, ptr %a263
  store i64 %ld283, ptr %a256
  br label %ifend259
match_case268:
  %call270 = call i64 @axm_opt_get(ptr %ld265)
  %cast271 = bitcast i64 %call270 to double
  store double %cast271, ptr %a272
  %ld273 = load ptr, ptr %a4
  %ld274 = load ptr, ptr %a188
  %ld275 = load ptr, ptr %a6
  %ld276 = load i64, ptr %a5
  %call277 = call i64 @axm_fn_json_append(ptr %ld273, ptr @axm_str_205, ptr %ld274, ptr %ld275, i64 %ld276)
  store i64 %call277, ptr %a263
  br label %match_end264
match_next269:
  %ld278 = load ptr, ptr %a262
  %call279 = call i64 @axm_opt_is_some(ptr %ld278)
  %cmp280 = icmp eq i64 %call279, 0
  br i1 %cmp280, label %match_case281, label %match_next282
match_case281:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_212)
  unreachable
match_next282:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_213)
  unreachable
}


define internal i64 @axm_fn_json_parse_array(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a119 = alloca i64
  %a106 = alloca i64
  %a85 = alloca i64
  %a69 = alloca i64
  %a60 = alloca i64
  %a43 = alloca i64
  %a21 = alloca i1
  %a17 = alloca i64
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_214)
  %call11 = call i64 @axm_int_to_index(i64 %call10)
  %call12 = call i32 @axm_chr(i64 %call11)
  call void @axm_fn_json_expect(ptr %ld7, i64 %ld8, ptr %ld9, i32 %call12)
  %ld13 = load ptr, ptr %a4
  %ld14 = load ptr, ptr %a6
  %ld15 = load i64, ptr %a5
  %call16 = call i64 @axm_fn_json_append(ptr %ld13, ptr @axm_str_215, ptr @axm_str_216, ptr %ld14, i64 %ld15)
  store i64 %call16, ptr %a17
  %ld18 = load ptr, ptr %a1
  %ld19 = load i64, ptr %a2
  %ld20 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld18, i64 %ld19, ptr %ld20)
  %ld23 = load ptr, ptr %a3
  %call24 = call i64 @axm_ref_get(ptr %ld23)
  %ld25 = load i64, ptr %a2
  %call26 = call i32 @axm_int_cmp(i64 %call24, i64 %ld25)
  %cmp27 = icmp eq i32 %call26, 0
  br i1 %cmp27, label %logic_next28, label %logic_short29
logic_end22:
  %ld42 = load i1, ptr %a21
  br i1 %ld42, label %then44, label %else45
logic_next28:
  %ld30 = load ptr, ptr %a1
  %ld31 = load ptr, ptr %a3
  %call32 = call i64 @axm_ref_get(ptr %ld31)
  %call33 = call i64 @axm_int_to_index(i64 %call32)
  %call34 = call i64 @axm_vec_at(ptr %ld30, i64 %call33)
  %cast35 = trunc i64 %call34 to i32
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_217)
  %call37 = call i64 @axm_int_to_index(i64 %call36)
  %call38 = call i32 @axm_chr(i64 %call37)
  %cast39 = zext i32 %cast35 to i64
  %cast40 = zext i32 %call38 to i64
  %cmp41 = icmp eq i64 %cast39, %cast40
  store i1 %cmp41, ptr %a21
  br label %logic_end22
logic_short29:
  store i1 false, ptr %a21
  br label %logic_end22
then44:
  %ld47 = load ptr, ptr %a3
  %ld48 = load ptr, ptr %a3
  %call49 = call i64 @axm_ref_get(ptr %ld48)
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call51 = call i64 @axm_int_add(i64 %call49, i64 %call50)
  call void @axm_ref_set(ptr %ld47, i64 %call51)
  %ld52 = load i64, ptr %a17
  store i64 %ld52, ptr %a43
  br label %ifend46
else45:
  br label %loop_header53
ifend46:
  %ld122 = load i64, ptr %a43
  ret i64 %ld122
loop_header53:
  %ld54 = load ptr, ptr %a1
  %ld55 = load i64, ptr %a2
  %ld56 = load ptr, ptr %a3
  %ld57 = load ptr, ptr %a4
  %ld58 = load i64, ptr %a17
  %call59 = call i64 @axm_fn_json_parse_value(ptr %ld54, i64 %ld55, ptr %ld56, ptr %ld57, i64 %ld58, ptr @axm_str_216)
  store i64 %call59, ptr %a60
  %ld61 = load ptr, ptr %a1
  %ld62 = load i64, ptr %a2
  %ld63 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld61, i64 %ld62, ptr %ld63)
  %ld64 = load ptr, ptr %a3
  %call65 = call i64 @axm_ref_get(ptr %ld64)
  %ld66 = load i64, ptr %a2
  %call67 = call i32 @axm_int_cmp(i64 %call65, i64 %ld66)
  %cmp68 = icmp ne i32 %call67, 0
  br i1 %cmp68, label %then70, label %else71
then70:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_218)
  unreachable
else71:
  %ld73 = load ptr, ptr %a1
  %ld74 = load ptr, ptr %a3
  %call75 = call i64 @axm_ref_get(ptr %ld74)
  %call76 = call i64 @axm_int_to_index(i64 %call75)
  %call77 = call i64 @axm_vec_at(ptr %ld73, i64 %call76)
  %cast78 = trunc i64 %call77 to i32
  %call79 = call i64 @axm_int_from_str(ptr @axm_str_219)
  %call80 = call i64 @axm_int_to_index(i64 %call79)
  %call81 = call i32 @axm_chr(i64 %call80)
  %cast82 = zext i32 %cast78 to i64
  %cast83 = zext i32 %call81 to i64
  %cmp84 = icmp eq i64 %cast82, %cast83
  br i1 %cmp84, label %then86, label %else87
ifend72:
  %ld118 = load i64, ptr %a69
  store i64 %ld118, ptr %a119
  br label %loop_exit120
then86:
  %ld89 = load ptr, ptr %a3
  %ld90 = load ptr, ptr %a3
  %call91 = call i64 @axm_ref_get(ptr %ld90)
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call93 = call i64 @axm_int_add(i64 %call91, i64 %call92)
  call void @axm_ref_set(ptr %ld89, i64 %call93)
  br label %loop_header53
else87:
  %ld94 = load ptr, ptr %a1
  %ld95 = load ptr, ptr %a3
  %call96 = call i64 @axm_ref_get(ptr %ld95)
  %call97 = call i64 @axm_int_to_index(i64 %call96)
  %call98 = call i64 @axm_vec_at(ptr %ld94, i64 %call97)
  %cast99 = trunc i64 %call98 to i32
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_217)
  %call101 = call i64 @axm_int_to_index(i64 %call100)
  %call102 = call i32 @axm_chr(i64 %call101)
  %cast103 = zext i32 %cast99 to i64
  %cast104 = zext i32 %call102 to i64
  %cmp105 = icmp eq i64 %cast103, %cast104
  br i1 %cmp105, label %then107, label %else108
ifend88:
  %ld117 = load i64, ptr %a85
  store i64 %ld117, ptr %a69
  br label %ifend72
then107:
  %ld110 = load ptr, ptr %a3
  %ld111 = load ptr, ptr %a3
  %call112 = call i64 @axm_ref_get(ptr %ld111)
  %call113 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call114 = call i64 @axm_int_add(i64 %call112, i64 %call113)
  call void @axm_ref_set(ptr %ld110, i64 %call114)
  %ld115 = load i64, ptr %a17
  store i64 %ld115, ptr %a106
  br label %ifend109
else108:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_220)
  unreachable
ifend109:
  %ld116 = load i64, ptr %a106
  store i64 %ld116, ptr %a85
  br label %ifend88
loop_exit120:
  %ld121 = load i64, ptr %a119
  store i64 %ld121, ptr %a43
  br label %ifend46
}


define internal i64 @axm_fn_json_parse_object(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a131 = alloca i64
  %a118 = alloca i64
  %a97 = alloca i64
  %a81 = alloca i64
  %a72 = alloca i64
  %a58 = alloca ptr
  %a43 = alloca i64
  %a21 = alloca i1
  %a17 = alloca i64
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_221)
  %call11 = call i64 @axm_int_to_index(i64 %call10)
  %call12 = call i32 @axm_chr(i64 %call11)
  call void @axm_fn_json_expect(ptr %ld7, i64 %ld8, ptr %ld9, i32 %call12)
  %ld13 = load ptr, ptr %a4
  %ld14 = load ptr, ptr %a6
  %ld15 = load i64, ptr %a5
  %call16 = call i64 @axm_fn_json_append(ptr %ld13, ptr @axm_str_222, ptr @axm_str_216, ptr %ld14, i64 %ld15)
  store i64 %call16, ptr %a17
  %ld18 = load ptr, ptr %a1
  %ld19 = load i64, ptr %a2
  %ld20 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld18, i64 %ld19, ptr %ld20)
  %ld23 = load ptr, ptr %a3
  %call24 = call i64 @axm_ref_get(ptr %ld23)
  %ld25 = load i64, ptr %a2
  %call26 = call i32 @axm_int_cmp(i64 %call24, i64 %ld25)
  %cmp27 = icmp eq i32 %call26, 0
  br i1 %cmp27, label %logic_next28, label %logic_short29
logic_end22:
  %ld42 = load i1, ptr %a21
  br i1 %ld42, label %then44, label %else45
logic_next28:
  %ld30 = load ptr, ptr %a1
  %ld31 = load ptr, ptr %a3
  %call32 = call i64 @axm_ref_get(ptr %ld31)
  %call33 = call i64 @axm_int_to_index(i64 %call32)
  %call34 = call i64 @axm_vec_at(ptr %ld30, i64 %call33)
  %cast35 = trunc i64 %call34 to i32
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_223)
  %call37 = call i64 @axm_int_to_index(i64 %call36)
  %call38 = call i32 @axm_chr(i64 %call37)
  %cast39 = zext i32 %cast35 to i64
  %cast40 = zext i32 %call38 to i64
  %cmp41 = icmp eq i64 %cast39, %cast40
  store i1 %cmp41, ptr %a21
  br label %logic_end22
logic_short29:
  store i1 false, ptr %a21
  br label %logic_end22
then44:
  %ld47 = load ptr, ptr %a3
  %ld48 = load ptr, ptr %a3
  %call49 = call i64 @axm_ref_get(ptr %ld48)
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call51 = call i64 @axm_int_add(i64 %call49, i64 %call50)
  call void @axm_ref_set(ptr %ld47, i64 %call51)
  %ld52 = load i64, ptr %a17
  store i64 %ld52, ptr %a43
  br label %ifend46
else45:
  br label %loop_header53
ifend46:
  %ld134 = load i64, ptr %a43
  ret i64 %ld134
loop_header53:
  %ld54 = load ptr, ptr %a1
  %ld55 = load i64, ptr %a2
  %ld56 = load ptr, ptr %a3
  %call57 = call ptr @axm_fn_json_parse_string(ptr %ld54, i64 %ld55, ptr %ld56)
  store ptr %call57, ptr %a58
  %ld59 = load ptr, ptr %a1
  %ld60 = load i64, ptr %a2
  %ld61 = load ptr, ptr %a3
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_224)
  %call63 = call i64 @axm_int_to_index(i64 %call62)
  %call64 = call i32 @axm_chr(i64 %call63)
  call void @axm_fn_json_expect(ptr %ld59, i64 %ld60, ptr %ld61, i32 %call64)
  %ld65 = load ptr, ptr %a1
  %ld66 = load i64, ptr %a2
  %ld67 = load ptr, ptr %a3
  %ld68 = load ptr, ptr %a4
  %ld69 = load i64, ptr %a17
  %ld70 = load ptr, ptr %a58
  %call71 = call i64 @axm_fn_json_parse_value(ptr %ld65, i64 %ld66, ptr %ld67, ptr %ld68, i64 %ld69, ptr %ld70)
  store i64 %call71, ptr %a72
  %ld73 = load ptr, ptr %a1
  %ld74 = load i64, ptr %a2
  %ld75 = load ptr, ptr %a3
  call void @axm_fn_json_skip_ws(ptr %ld73, i64 %ld74, ptr %ld75)
  %ld76 = load ptr, ptr %a3
  %call77 = call i64 @axm_ref_get(ptr %ld76)
  %ld78 = load i64, ptr %a2
  %call79 = call i32 @axm_int_cmp(i64 %call77, i64 %ld78)
  %cmp80 = icmp ne i32 %call79, 0
  br i1 %cmp80, label %then82, label %else83
then82:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_225)
  unreachable
else83:
  %ld85 = load ptr, ptr %a1
  %ld86 = load ptr, ptr %a3
  %call87 = call i64 @axm_ref_get(ptr %ld86)
  %call88 = call i64 @axm_int_to_index(i64 %call87)
  %call89 = call i64 @axm_vec_at(ptr %ld85, i64 %call88)
  %cast90 = trunc i64 %call89 to i32
  %call91 = call i64 @axm_int_from_str(ptr @axm_str_219)
  %call92 = call i64 @axm_int_to_index(i64 %call91)
  %call93 = call i32 @axm_chr(i64 %call92)
  %cast94 = zext i32 %cast90 to i64
  %cast95 = zext i32 %call93 to i64
  %cmp96 = icmp eq i64 %cast94, %cast95
  br i1 %cmp96, label %then98, label %else99
ifend84:
  %ld130 = load i64, ptr %a81
  store i64 %ld130, ptr %a131
  br label %loop_exit132
then98:
  %ld101 = load ptr, ptr %a3
  %ld102 = load ptr, ptr %a3
  %call103 = call i64 @axm_ref_get(ptr %ld102)
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call105 = call i64 @axm_int_add(i64 %call103, i64 %call104)
  call void @axm_ref_set(ptr %ld101, i64 %call105)
  br label %loop_header53
else99:
  %ld106 = load ptr, ptr %a1
  %ld107 = load ptr, ptr %a3
  %call108 = call i64 @axm_ref_get(ptr %ld107)
  %call109 = call i64 @axm_int_to_index(i64 %call108)
  %call110 = call i64 @axm_vec_at(ptr %ld106, i64 %call109)
  %cast111 = trunc i64 %call110 to i32
  %call112 = call i64 @axm_int_from_str(ptr @axm_str_223)
  %call113 = call i64 @axm_int_to_index(i64 %call112)
  %call114 = call i32 @axm_chr(i64 %call113)
  %cast115 = zext i32 %cast111 to i64
  %cast116 = zext i32 %call114 to i64
  %cmp117 = icmp eq i64 %cast115, %cast116
  br i1 %cmp117, label %then119, label %else120
ifend100:
  %ld129 = load i64, ptr %a97
  store i64 %ld129, ptr %a81
  br label %ifend84
then119:
  %ld122 = load ptr, ptr %a3
  %ld123 = load ptr, ptr %a3
  %call124 = call i64 @axm_ref_get(ptr %ld123)
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call126 = call i64 @axm_int_add(i64 %call124, i64 %call125)
  call void @axm_ref_set(ptr %ld122, i64 %call126)
  %ld127 = load i64, ptr %a17
  store i64 %ld127, ptr %a118
  br label %ifend121
else120:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_226)
  unreachable
ifend121:
  %ld128 = load i64, ptr %a118
  store i64 %ld128, ptr %a97
  br label %ifend100
loop_exit132:
  %ld133 = load i64, ptr %a131
  store i64 %ld133, ptr %a43
  br label %ifend46
}


define internal i64 @axm_fn_json_parse_literal(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5, ptr %p6, ptr %p7) {
entry:
  %a77 = alloca i64
  %a38 = alloca i1
  %a23 = alloca i64
  %a17 = alloca i64
  %a15 = alloca i64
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
  %call14 = call i64 @axm_int_from_i64(i64 %call13)
  store i64 %call14, ptr %a15
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call16, ptr %a17
  br label %loop_header18
loop_header18:
  %ld19 = load i64, ptr %a17
  %ld20 = load i64, ptr %a15
  %call21 = call i64 @axm_int_eq(i64 %ld19, i64 %ld20)
  %cmp22 = icmp ne i64 %call21, 0
  br i1 %cmp22, label %then24, label %else25
then24:
  %ld27 = load ptr, ptr %a3
  %ld28 = load ptr, ptr %a3
  %call29 = call i64 @axm_ref_get(ptr %ld28)
  %ld30 = load i64, ptr %a15
  %call31 = call i64 @axm_int_add(i64 %call29, i64 %ld30)
  call void @axm_ref_set(ptr %ld27, i64 %call31)
  %ld32 = load ptr, ptr %a4
  %ld33 = load ptr, ptr %a8
  %ld34 = load ptr, ptr %a7
  %ld35 = load ptr, ptr %a6
  %ld36 = load i64, ptr %a5
  %call37 = call i64 @axm_fn_json_append(ptr %ld32, ptr %ld33, ptr %ld34, ptr %ld35, i64 %ld36)
  store i64 %call37, ptr %a23
  br label %ifend26
else25:
  %ld40 = load ptr, ptr %a3
  %call41 = call i64 @axm_ref_get(ptr %ld40)
  %ld42 = load i64, ptr %a17
  %call43 = call i64 @axm_int_add(i64 %call41, i64 %ld42)
  %ld44 = load i64, ptr %a2
  %call45 = call i32 @axm_int_cmp(i64 %call43, i64 %ld44)
  %cmp46 = icmp eq i32 %call45, 0
  br i1 %cmp46, label %logic_next47, label %logic_short48
ifend26:
  %ld76 = load i64, ptr %a23
  store i64 %ld76, ptr %a77
  br label %loop_exit78
logic_end39:
  %ld65 = load i1, ptr %a38
  br i1 %ld65, label %then66, label %else67
logic_next47:
  %ld49 = load ptr, ptr %a1
  %ld50 = load ptr, ptr %a3
  %call51 = call i64 @axm_ref_get(ptr %ld50)
  %ld52 = load i64, ptr %a17
  %call53 = call i64 @axm_int_add(i64 %call51, i64 %ld52)
  %call54 = call i64 @axm_int_to_index(i64 %call53)
  %call55 = call i64 @axm_vec_at(ptr %ld49, i64 %call54)
  %cast56 = trunc i64 %call55 to i32
  %ld57 = load ptr, ptr %a11
  %ld58 = load i64, ptr %a17
  %call59 = call i64 @axm_int_to_index(i64 %ld58)
  %call60 = call i64 @axm_vec_at(ptr %ld57, i64 %call59)
  %cast61 = trunc i64 %call60 to i32
  %cast62 = zext i32 %cast56 to i64
  %cast63 = zext i32 %cast61 to i64
  %cmp64 = icmp eq i64 %cast62, %cast63
  store i1 %cmp64, ptr %a38
  br label %logic_end39
logic_short48:
  store i1 false, ptr %a38
  br label %logic_end39
then66:
  %ld69 = load i64, ptr %a17
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call71 = call i64 @axm_int_add(i64 %ld69, i64 %call70)
  store i64 %call71, ptr %a17
  br label %loop_header18
else67:
  %ld72 = load ptr, ptr %a7
  %call73 = call ptr @axm_vec_new(i64 0)
  %cast74 = ptrtoint ptr %ld72 to i64
  call void @axm_vec_push(ptr %call73, i64 %cast74)
  %call75 = call ptr @axm_fmt(ptr @axm_str_227, ptr %call73)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call75)
  unreachable
ifend68:
  unreachable
loop_exit78:
  %ld79 = load i64, ptr %a77
  ret i64 %ld79
}


define internal i64 @axm_fn_json_parse_value(ptr %p0, i64 %p1, ptr %p2, ptr %p3, i64 %p4, ptr %p5) {
entry:
  %a129 = alloca i64
  %a118 = alloca i1
  %a107 = alloca i64
  %a92 = alloca i64
  %a77 = alloca i64
  %a61 = alloca i64
  %a46 = alloca i64
  %a31 = alloca i64
  %a26 = alloca i64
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
  %call13 = call i32 @axm_int_cmp(i64 %call11, i64 %ld12)
  %cmp14 = icmp ne i32 %call13, 0
  br i1 %cmp14, label %then16, label %else17
then16:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_228)
  unreachable
else17:
  %ld19 = load ptr, ptr %a1
  %ld20 = load ptr, ptr %a3
  %call21 = call i64 @axm_ref_get(ptr %ld20)
  %call22 = call i64 @axm_int_to_index(i64 %call21)
  %call23 = call i64 @axm_vec_at(ptr %ld19, i64 %call22)
  %cast24 = trunc i64 %call23 to i32
  %call25 = call i64 @axm_ord(i32 %cast24)
  store i64 %call25, ptr %a26
  %ld27 = load i64, ptr %a26
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_221)
  %call29 = call i64 @axm_int_eq(i64 %ld27, i64 %call28)
  %cmp30 = icmp ne i64 %call29, 0
  br i1 %cmp30, label %then32, label %else33
ifend18:
  %ld147 = load i64, ptr %a15
  ret i64 %ld147
then32:
  %ld35 = load ptr, ptr %a1
  %ld36 = load i64, ptr %a2
  %ld37 = load ptr, ptr %a3
  %ld38 = load ptr, ptr %a4
  %ld39 = load i64, ptr %a5
  %ld40 = load ptr, ptr %a6
  %call41 = call i64 @axm_fn_json_parse_object(ptr %ld35, i64 %ld36, ptr %ld37, ptr %ld38, i64 %ld39, ptr %ld40)
  store i64 %call41, ptr %a31
  br label %ifend34
else33:
  %ld42 = load i64, ptr %a26
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_214)
  %call44 = call i64 @axm_int_eq(i64 %ld42, i64 %call43)
  %cmp45 = icmp ne i64 %call44, 0
  br i1 %cmp45, label %then47, label %else48
ifend34:
  %ld146 = load i64, ptr %a31
  store i64 %ld146, ptr %a15
  br label %ifend18
then47:
  %ld50 = load ptr, ptr %a1
  %ld51 = load i64, ptr %a2
  %ld52 = load ptr, ptr %a3
  %ld53 = load ptr, ptr %a4
  %ld54 = load i64, ptr %a5
  %ld55 = load ptr, ptr %a6
  %call56 = call i64 @axm_fn_json_parse_array(ptr %ld50, i64 %ld51, ptr %ld52, ptr %ld53, i64 %ld54, ptr %ld55)
  store i64 %call56, ptr %a46
  br label %ifend49
else48:
  %ld57 = load i64, ptr %a26
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_229)
  %call59 = call i64 @axm_int_eq(i64 %ld57, i64 %call58)
  %cmp60 = icmp ne i64 %call59, 0
  br i1 %cmp60, label %then62, label %else63
ifend49:
  %ld145 = load i64, ptr %a46
  store i64 %ld145, ptr %a31
  br label %ifend34
then62:
  %ld65 = load ptr, ptr %a4
  %ld66 = load ptr, ptr %a1
  %ld67 = load i64, ptr %a2
  %ld68 = load ptr, ptr %a3
  %call69 = call ptr @axm_fn_json_parse_string(ptr %ld66, i64 %ld67, ptr %ld68)
  %ld70 = load ptr, ptr %a6
  %ld71 = load i64, ptr %a5
  %call72 = call i64 @axm_fn_json_append(ptr %ld65, ptr @axm_str_204, ptr %call69, ptr %ld70, i64 %ld71)
  store i64 %call72, ptr %a61
  br label %ifend64
else63:
  %ld73 = load i64, ptr %a26
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_230)
  %call75 = call i64 @axm_int_eq(i64 %ld73, i64 %call74)
  %cmp76 = icmp ne i64 %call75, 0
  br i1 %cmp76, label %then78, label %else79
ifend64:
  %ld144 = load i64, ptr %a61
  store i64 %ld144, ptr %a46
  br label %ifend49
then78:
  %ld81 = load ptr, ptr %a1
  %ld82 = load i64, ptr %a2
  %ld83 = load ptr, ptr %a3
  %ld84 = load ptr, ptr %a4
  %ld85 = load i64, ptr %a5
  %ld86 = load ptr, ptr %a6
  %call87 = call i64 @axm_fn_json_parse_literal(ptr %ld81, i64 %ld82, ptr %ld83, ptr %ld84, i64 %ld85, ptr %ld86, ptr @axm_str_1, ptr @axm_str_206)
  store i64 %call87, ptr %a77
  br label %ifend80
else79:
  %ld88 = load i64, ptr %a26
  %call89 = call i64 @axm_int_from_str(ptr @axm_str_231)
  %call90 = call i64 @axm_int_eq(i64 %ld88, i64 %call89)
  %cmp91 = icmp ne i64 %call90, 0
  br i1 %cmp91, label %then93, label %else94
ifend80:
  %ld143 = load i64, ptr %a77
  store i64 %ld143, ptr %a61
  br label %ifend64
then93:
  %ld96 = load ptr, ptr %a1
  %ld97 = load i64, ptr %a2
  %ld98 = load ptr, ptr %a3
  %ld99 = load ptr, ptr %a4
  %ld100 = load i64, ptr %a5
  %ld101 = load ptr, ptr %a6
  %call102 = call i64 @axm_fn_json_parse_literal(ptr %ld96, i64 %ld97, ptr %ld98, ptr %ld99, i64 %ld100, ptr %ld101, ptr @axm_str_2, ptr @axm_str_206)
  store i64 %call102, ptr %a92
  br label %ifend95
else94:
  %ld103 = load i64, ptr %a26
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_232)
  %call105 = call i64 @axm_int_eq(i64 %ld103, i64 %call104)
  %cmp106 = icmp ne i64 %call105, 0
  br i1 %cmp106, label %then108, label %else109
ifend95:
  %ld142 = load i64, ptr %a92
  store i64 %ld142, ptr %a77
  br label %ifend80
then108:
  %ld111 = load ptr, ptr %a1
  %ld112 = load i64, ptr %a2
  %ld113 = load ptr, ptr %a3
  %ld114 = load ptr, ptr %a4
  %ld115 = load i64, ptr %a5
  %ld116 = load ptr, ptr %a6
  %call117 = call i64 @axm_fn_json_parse_literal(ptr %ld111, i64 %ld112, ptr %ld113, ptr %ld114, i64 %ld115, ptr %ld116, ptr @axm_str_196, ptr @axm_str_196)
  store i64 %call117, ptr %a107
  br label %ifend110
else109:
  %ld120 = load i64, ptr %a26
  %call121 = call i64 @axm_int_from_str(ptr @axm_str_207)
  %call122 = call i64 @axm_int_eq(i64 %ld120, i64 %call121)
  %cmp123 = icmp ne i64 %call122, 0
  br i1 %cmp123, label %logic_short125, label %logic_next124
ifend110:
  %ld141 = load i64, ptr %a107
  store i64 %ld141, ptr %a92
  br label %ifend95
logic_end119:
  %ld128 = load i1, ptr %a118
  br i1 %ld128, label %then130, label %else131
logic_next124:
  %ld126 = load i64, ptr %a26
  %call127 = call i1 @axm_fn_json_is_digit(i64 %ld126)
  store i1 %call127, ptr %a118
  br label %logic_end119
logic_short125:
  store i1 true, ptr %a118
  br label %logic_end119
then130:
  %ld133 = load ptr, ptr %a1
  %ld134 = load i64, ptr %a2
  %ld135 = load ptr, ptr %a3
  %ld136 = load ptr, ptr %a4
  %ld137 = load i64, ptr %a5
  %ld138 = load ptr, ptr %a6
  %call139 = call i64 @axm_fn_json_parse_number(ptr %ld133, i64 %ld134, ptr %ld135, ptr %ld136, i64 %ld137, ptr %ld138)
  store i64 %call139, ptr %a129
  br label %ifend132
else131:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_233)
  unreachable
ifend132:
  %ld140 = load i64, ptr %a129
  store i64 %ld140, ptr %a107
  br label %ifend110
}


define internal ptr @axm_fn_json_parse(ptr %p0) {
entry:
  %a29 = alloca ptr
  %a20 = alloca i64
  %a13 = alloca ptr
  %a11 = alloca ptr
  %a8 = alloca i64
  %a4 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_str_chars(ptr %ld2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %call7 = call i64 @axm_int_from_i64(i64 %call6)
  store i64 %call7, ptr %a8
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call10 = call ptr @axm_ref_new(i64 %call9)
  store ptr %call10, ptr %a11
  %call12 = call ptr @axm_vec_new(i64 0)
  store ptr %call12, ptr %a13
  %ld14 = load ptr, ptr %a4
  %ld15 = load i64, ptr %a8
  %ld16 = load ptr, ptr %a11
  %ld17 = load ptr, ptr %a13
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %call19 = call i64 @axm_fn_json_parse_value(ptr %ld14, i64 %ld15, ptr %ld16, ptr %ld17, i64 %call18, ptr @axm_str_216)
  store i64 %call19, ptr %a20
  %ld21 = load ptr, ptr %a4
  %ld22 = load i64, ptr %a8
  %ld23 = load ptr, ptr %a11
  call void @axm_fn_json_skip_ws(ptr %ld21, i64 %ld22, ptr %ld23)
  %ld24 = load ptr, ptr %a11
  %call25 = call i64 @axm_ref_get(ptr %ld24)
  %ld26 = load i64, ptr %a8
  %call27 = call i64 @axm_int_eq(i64 %call25, i64 %ld26)
  %cmp28 = icmp ne i64 %call27, 0
  br i1 %cmp28, label %then30, label %else31
then30:
  %ld33 = load ptr, ptr %a13
  store ptr %ld33, ptr %a29
  br label %ifend32
else31:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_234)
  unreachable
ifend32:
  %ld34 = load ptr, ptr %a29
  ret ptr %ld34
}


define internal i1 @axm_fn_json_is_ws(i64 %p0) {
entry:
  %a2 = alloca i1
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld4 = load i64, ptr %a1
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_235)
  %call6 = call i64 @axm_int_eq(i64 %ld4, i64 %call5)
  %cmp7 = icmp ne i64 %call6, 0
  br i1 %cmp7, label %logic_short9, label %logic_next8
logic_end3:
  %ld26 = load i1, ptr %a2
  ret i1 %ld26
logic_next8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %logic_short15, label %logic_next14
logic_short9:
  store i1 true, ptr %a2
  br label %logic_end3
logic_next14:
  %ld16 = load i64, ptr %a1
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %logic_short21, label %logic_next20
logic_short15:
  store i1 true, ptr %a2
  br label %logic_end3
logic_next20:
  %ld22 = load i64, ptr %a1
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_236)
  %call24 = call i64 @axm_int_eq(i64 %ld22, i64 %call23)
  %cmp25 = icmp ne i64 %call24, 0
  store i1 %cmp25, ptr %a2
  br label %logic_end3
logic_short21:
  store i1 true, ptr %a2
  br label %logic_end3
}


define internal i1 @axm_fn_json_is_digit(i64 %p0) {
entry:
  %a2 = alloca i1
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld4 = load i64, ptr %a1
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_237)
  %call6 = call i32 @axm_int_cmp(i64 %ld4, i64 %call5)
  %cmp7 = icmp ne i32 %call6, 0
  br i1 %cmp7, label %logic_next8, label %logic_short9
logic_end3:
  %ld14 = load i1, ptr %a2
  ret i1 %ld14
logic_next8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_238)
  %call12 = call i32 @axm_int_cmp(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i32 %call12, 2
  store i1 %cmp13, ptr %a2
  br label %logic_end3
logic_short9:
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
  %call8 = call i32 @axm_int_cmp(i64 %call6, i64 %ld7)
  %cmp9 = icmp ne i32 %call8, 0
  br i1 %cmp9, label %then10, label %else11
then10:
  br label %ifend12
else11:
  %ld13 = load ptr, ptr %a1
  %ld14 = load ptr, ptr %a3
  %call15 = call i64 @axm_ref_get(ptr %ld14)
  %call16 = call i64 @axm_int_to_index(i64 %call15)
  %call17 = call i64 @axm_vec_at(ptr %ld13, i64 %call16)
  %cast18 = trunc i64 %call17 to i32
  %call19 = call i64 @axm_ord(i32 %cast18)
  %call20 = call i1 @axm_fn_json_is_ws(i64 %call19)
  br i1 %call20, label %then21, label %else22
ifend12:
  br label %loop_exit29
then21:
  %ld24 = load ptr, ptr %a3
  %ld25 = load ptr, ptr %a3
  %call26 = call i64 @axm_ref_get(ptr %ld25)
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call28 = call i64 @axm_int_add(i64 %call26, i64 %call27)
  call void @axm_ref_set(ptr %ld24, i64 %call28)
  br label %loop_header4
else22:
  br label %ifend23
ifend23:
  br label %ifend12
loop_exit29:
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
  %call11 = call i32 @axm_int_cmp(i64 %call9, i64 %ld10)
  %cmp12 = icmp ne i32 %call11, 0
  br i1 %cmp12, label %then13, label %else14
then13:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_228)
  unreachable
else14:
  %ld16 = load ptr, ptr %a1
  %ld17 = load ptr, ptr %a3
  %call18 = call i64 @axm_ref_get(ptr %ld17)
  %call19 = call i64 @axm_int_to_index(i64 %call18)
  %call20 = call i64 @axm_vec_at(ptr %ld16, i64 %call19)
  %cast21 = trunc i64 %call20 to i32
  %ld22 = load i32, ptr %a4
  %cast23 = zext i32 %cast21 to i64
  %cast24 = zext i32 %ld22 to i64
  %cmp25 = icmp eq i64 %cast23, %cast24
  br i1 %cmp25, label %then26, label %else27
ifend15:
  ret void
then26:
  %ld29 = load ptr, ptr %a3
  %ld30 = load ptr, ptr %a3
  %call31 = call i64 @axm_ref_get(ptr %ld30)
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call33 = call i64 @axm_int_add(i64 %call31, i64 %call32)
  call void @axm_ref_set(ptr %ld29, i64 %call33)
  br label %ifend28
else27:
  %ld34 = load i32, ptr %a4
  %call35 = call ptr @axm_sb_new()
  %cast36 = zext i32 %ld34 to i64
  call void @axm_tf_3(ptr %call35, i64 %cast36)
  %call37 = call ptr @axm_sb_finish(ptr %call35)
  %call38 = call ptr @axm_vec_new(i64 0)
  %cast39 = ptrtoint ptr %call37 to i64
  call void @axm_vec_push(ptr %call38, i64 %cast39)
  %call40 = call ptr @axm_fmt(ptr @axm_str_239, ptr %call38)
  call void @axm_trap_code(ptr @axm_str_17, ptr %call40)
  unreachable
ifend28:
  br label %ifend15
}


define internal i64 @axm_fn_json_hex_digit(i64 %p0) {
entry:
  %a55 = alloca i64
  %a42 = alloca i1
  %a35 = alloca i64
  %a22 = alloca i1
  %a15 = alloca i64
  %a2 = alloca i1
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld4 = load i64, ptr %a1
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_237)
  %call6 = call i32 @axm_int_cmp(i64 %ld4, i64 %call5)
  %cmp7 = icmp ne i32 %call6, 0
  br i1 %cmp7, label %logic_next8, label %logic_short9
logic_end3:
  %ld14 = load i1, ptr %a2
  br i1 %ld14, label %then16, label %else17
logic_next8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_238)
  %call12 = call i32 @axm_int_cmp(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i32 %call12, 2
  store i1 %cmp13, ptr %a2
  br label %logic_end3
logic_short9:
  store i1 false, ptr %a2
  br label %logic_end3
then16:
  %ld19 = load i64, ptr %a1
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_237)
  %call21 = call i64 @axm_int_sub(i64 %ld19, i64 %call20)
  store i64 %call21, ptr %a15
  br label %ifend18
else17:
  %ld24 = load i64, ptr %a1
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_240)
  %call26 = call i32 @axm_int_cmp(i64 %ld24, i64 %call25)
  %cmp27 = icmp ne i32 %call26, 0
  br i1 %cmp27, label %logic_next28, label %logic_short29
ifend18:
  %ld64 = load i64, ptr %a15
  ret i64 %ld64
logic_end23:
  %ld34 = load i1, ptr %a22
  br i1 %ld34, label %then36, label %else37
logic_next28:
  %ld30 = load i64, ptr %a1
  %call31 = call i64 @axm_int_from_str(ptr @axm_str_241)
  %call32 = call i32 @axm_int_cmp(i64 %ld30, i64 %call31)
  %cmp33 = icmp ne i32 %call32, 2
  store i1 %cmp33, ptr %a22
  br label %logic_end23
logic_short29:
  store i1 false, ptr %a22
  br label %logic_end23
then36:
  %ld39 = load i64, ptr %a1
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_242)
  %call41 = call i64 @axm_int_sub(i64 %ld39, i64 %call40)
  store i64 %call41, ptr %a35
  br label %ifend38
else37:
  %ld44 = load i64, ptr %a1
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_243)
  %call46 = call i32 @axm_int_cmp(i64 %ld44, i64 %call45)
  %cmp47 = icmp ne i32 %call46, 0
  br i1 %cmp47, label %logic_next48, label %logic_short49
ifend38:
  %ld63 = load i64, ptr %a35
  store i64 %ld63, ptr %a15
  br label %ifend18
logic_end43:
  %ld54 = load i1, ptr %a42
  br i1 %ld54, label %then56, label %else57
logic_next48:
  %ld50 = load i64, ptr %a1
  %call51 = call i64 @axm_int_from_str(ptr @axm_str_231)
  %call52 = call i32 @axm_int_cmp(i64 %ld50, i64 %call51)
  %cmp53 = icmp ne i32 %call52, 2
  store i1 %cmp53, ptr %a42
  br label %logic_end43
logic_short49:
  store i1 false, ptr %a42
  br label %logic_end43
then56:
  %ld59 = load i64, ptr %a1
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_244)
  %call61 = call i64 @axm_int_sub(i64 %ld59, i64 %call60)
  store i64 %call61, ptr %a55
  br label %ifend58
else57:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_245)
  unreachable
ifend58:
  %ld62 = load i64, ptr %a55
  store i64 %ld62, ptr %a35
  br label %ifend38
}


define internal i64 @axm_fn_json_hex4(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a49 = alloca i64
  %a33 = alloca i64
  %a13 = alloca i64
  %a7 = alloca i64
  %a5 = alloca i64
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call4, ptr %a5
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call6, ptr %a7
  br label %loop_header8
loop_header8:
  %ld9 = load i64, ptr %a7
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call11 = call i64 @axm_int_eq(i64 %ld9, i64 %call10)
  %cmp12 = icmp ne i64 %call11, 0
  br i1 %cmp12, label %then14, label %else15
then14:
  %ld17 = load i64, ptr %a5
  store i64 %ld17, ptr %a13
  br label %ifend16
else15:
  %ld18 = load ptr, ptr %a3
  %call19 = call i64 @axm_ref_get(ptr %ld18)
  %ld20 = load i64, ptr %a2
  %call21 = call i32 @axm_int_cmp(i64 %call19, i64 %ld20)
  %cmp22 = icmp ne i32 %call21, 0
  br i1 %cmp22, label %then23, label %else24
ifend16:
  %ld48 = load i64, ptr %a13
  store i64 %ld48, ptr %a49
  br label %loop_exit50
then23:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_246)
  unreachable
else24:
  %ld26 = load ptr, ptr %a1
  %ld27 = load ptr, ptr %a3
  %call28 = call i64 @axm_ref_get(ptr %ld27)
  %call29 = call i64 @axm_int_to_index(i64 %call28)
  %call30 = call i64 @axm_vec_at(ptr %ld26, i64 %call29)
  %cast31 = trunc i64 %call30 to i32
  %call32 = call i64 @axm_ord(i32 %cast31)
  store i64 %call32, ptr %a33
  %ld34 = load ptr, ptr %a3
  %ld35 = load ptr, ptr %a3
  %call36 = call i64 @axm_ref_get(ptr %ld35)
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call38 = call i64 @axm_int_add(i64 %call36, i64 %call37)
  call void @axm_ref_set(ptr %ld34, i64 %call38)
  %ld39 = load i64, ptr %a5
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_247)
  %call41 = call i64 @axm_int_mul(i64 %ld39, i64 %call40)
  %ld42 = load i64, ptr %a33
  %call43 = call i64 @axm_fn_json_hex_digit(i64 %ld42)
  %call44 = call i64 @axm_int_add(i64 %call41, i64 %call43)
  %ld45 = load i64, ptr %a7
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call47 = call i64 @axm_int_add(i64 %ld45, i64 %call46)
  store i64 %call44, ptr %a5
  store i64 %call47, ptr %a7
  br label %loop_header8
ifend25:
  unreachable
loop_exit50:
  %ld51 = load i64, ptr %a49
  ret i64 %ld51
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
  %call18 = call i64 @axm_int_from_i64(i64 %call17)
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call20 = call i64 @axm_int_sub(i64 %call18, i64 %call19)
  ret i64 %call20
}


define internal ptr @axm_fn_json_escape_decoded(i64 %p0) {
entry:
  %a86 = alloca ptr
  %a72 = alloca ptr
  %a58 = alloca ptr
  %a44 = alloca ptr
  %a30 = alloca ptr
  %a22 = alloca ptr
  %a14 = alloca ptr
  %a6 = alloca ptr
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load i64, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_229)
  %call4 = call i64 @axm_int_eq(i64 %ld2, i64 %call3)
  %cmp5 = icmp ne i64 %call4, 0
  br i1 %cmp5, label %then7, label %else8
then7:
  store ptr @axm_str_248, ptr %a6
  br label %ifend9
else8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_249)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %then15, label %else16
ifend9:
  %ld103 = load ptr, ptr %a6
  ret ptr %ld103
then15:
  store ptr @axm_str_250, ptr %a14
  br label %ifend17
else16:
  %ld18 = load i64, ptr %a1
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_251)
  %call20 = call i64 @axm_int_eq(i64 %ld18, i64 %call19)
  %cmp21 = icmp ne i64 %call20, 0
  br i1 %cmp21, label %then23, label %else24
ifend17:
  %ld102 = load ptr, ptr %a14
  store ptr %ld102, ptr %a6
  br label %ifend9
then23:
  store ptr @axm_str_252, ptr %a22
  br label %ifend25
else24:
  %ld26 = load i64, ptr %a1
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_253)
  %call28 = call i64 @axm_int_eq(i64 %ld26, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  br i1 %cmp29, label %then31, label %else32
ifend25:
  %ld101 = load ptr, ptr %a22
  store ptr %ld101, ptr %a14
  br label %ifend17
then31:
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call35 = call i64 @axm_int_to_index(i64 %call34)
  %call36 = call i32 @axm_chr(i64 %call35)
  %call37 = call ptr @axm_sb_new()
  %cast38 = zext i32 %call36 to i64
  call void @axm_tf_3(ptr %call37, i64 %cast38)
  %call39 = call ptr @axm_sb_finish(ptr %call37)
  store ptr %call39, ptr %a30
  br label %ifend33
else32:
  %ld40 = load i64, ptr %a1
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_231)
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %call41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
ifend33:
  %ld100 = load ptr, ptr %a30
  store ptr %ld100, ptr %a22
  br label %ifend25
then45:
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_254)
  %call49 = call i64 @axm_int_to_index(i64 %call48)
  %call50 = call i32 @axm_chr(i64 %call49)
  %call51 = call ptr @axm_sb_new()
  %cast52 = zext i32 %call50 to i64
  call void @axm_tf_3(ptr %call51, i64 %cast52)
  %call53 = call ptr @axm_sb_finish(ptr %call51)
  store ptr %call53, ptr %a44
  br label %ifend47
else46:
  %ld54 = load i64, ptr %a1
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_232)
  %call56 = call i64 @axm_int_eq(i64 %ld54, i64 %call55)
  %cmp57 = icmp ne i64 %call56, 0
  br i1 %cmp57, label %then59, label %else60
ifend47:
  %ld99 = load ptr, ptr %a44
  store ptr %ld99, ptr %a30
  br label %ifend33
then59:
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call63 = call i64 @axm_int_to_index(i64 %call62)
  %call64 = call i32 @axm_chr(i64 %call63)
  %call65 = call ptr @axm_sb_new()
  %cast66 = zext i32 %call64 to i64
  call void @axm_tf_3(ptr %call65, i64 %cast66)
  %call67 = call ptr @axm_sb_finish(ptr %call65)
  store ptr %call67, ptr %a58
  br label %ifend61
else60:
  %ld68 = load i64, ptr %a1
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_255)
  %call70 = call i64 @axm_int_eq(i64 %ld68, i64 %call69)
  %cmp71 = icmp ne i64 %call70, 0
  br i1 %cmp71, label %then73, label %else74
ifend61:
  %ld98 = load ptr, ptr %a58
  store ptr %ld98, ptr %a44
  br label %ifend47
then73:
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_236)
  %call77 = call i64 @axm_int_to_index(i64 %call76)
  %call78 = call i32 @axm_chr(i64 %call77)
  %call79 = call ptr @axm_sb_new()
  %cast80 = zext i32 %call78 to i64
  call void @axm_tf_3(ptr %call79, i64 %cast80)
  %call81 = call ptr @axm_sb_finish(ptr %call79)
  store ptr %call81, ptr %a72
  br label %ifend75
else74:
  %ld82 = load i64, ptr %a1
  %call83 = call i64 @axm_int_from_str(ptr @axm_str_230)
  %call84 = call i64 @axm_int_eq(i64 %ld82, i64 %call83)
  %cmp85 = icmp ne i64 %call84, 0
  br i1 %cmp85, label %then87, label %else88
ifend75:
  %ld97 = load ptr, ptr %a72
  store ptr %ld97, ptr %a58
  br label %ifend61
then87:
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call91 = call i64 @axm_int_to_index(i64 %call90)
  %call92 = call i32 @axm_chr(i64 %call91)
  %call93 = call ptr @axm_sb_new()
  %cast94 = zext i32 %call92 to i64
  call void @axm_tf_3(ptr %call93, i64 %cast94)
  %call95 = call ptr @axm_sb_finish(ptr %call93)
  store ptr %call95, ptr %a86
  br label %ifend89
else88:
  store ptr @axm_str_216, ptr %a86
  br label %ifend89
ifend89:
  %ld96 = load ptr, ptr %a86
  store ptr %ld96, ptr %a72
  br label %ifend75
}


define internal ptr @axm_fn_json_parse_escape(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a142 = alloca ptr
  %a134 = alloca ptr
  %a120 = alloca ptr
  %a107 = alloca i1
  %a86 = alloca ptr
  %a73 = alloca i1
  %a72 = alloca i64
  %a52 = alloca ptr
  %a39 = alloca i1
  %a38 = alloca i64
  %a30 = alloca ptr
  %a20 = alloca i64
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
  %call7 = call i32 @axm_int_cmp(i64 %call5, i64 %ld6)
  %cmp8 = icmp ne i32 %call7, 0
  br i1 %cmp8, label %then10, label %else11
then10:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_256)
  unreachable
else11:
  %ld13 = load ptr, ptr %a1
  %ld14 = load ptr, ptr %a3
  %call15 = call i64 @axm_ref_get(ptr %ld14)
  %call16 = call i64 @axm_int_to_index(i64 %call15)
  %call17 = call i64 @axm_vec_at(ptr %ld13, i64 %call16)
  %cast18 = trunc i64 %call17 to i32
  %call19 = call i64 @axm_ord(i32 %cast18)
  store i64 %call19, ptr %a20
  %ld21 = load ptr, ptr %a3
  %ld22 = load ptr, ptr %a3
  %call23 = call i64 @axm_ref_get(ptr %ld22)
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call25 = call i64 @axm_int_add(i64 %call23, i64 %call24)
  call void @axm_ref_set(ptr %ld21, i64 %call25)
  %ld26 = load i64, ptr %a20
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_257)
  %call28 = call i64 @axm_int_eq(i64 %ld26, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  br i1 %cmp29, label %then31, label %else32
ifend12:
  %ld149 = load ptr, ptr %a9
  ret ptr %ld149
then31:
  %ld34 = load ptr, ptr %a1
  %ld35 = load i64, ptr %a2
  %ld36 = load ptr, ptr %a3
  %call37 = call i64 @axm_fn_json_hex4(ptr %ld34, i64 %ld35, ptr %ld36)
  store i64 %call37, ptr %a38
  %ld41 = load i64, ptr %a38
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_258)
  %call43 = call i32 @axm_int_cmp(i64 %ld41, i64 %call42)
  %cmp44 = icmp ne i32 %call43, 0
  br i1 %cmp44, label %logic_next45, label %logic_short46
else32:
  %ld132 = load i64, ptr %a20
  %call133 = call ptr @axm_fn_json_escape_decoded(i64 %ld132)
  store ptr %call133, ptr %a134
  %ld135 = load ptr, ptr %a134
  %cast136 = ptrtoint ptr %ld135 to i64
  %cast137 = ptrtoint ptr @axm_str_216 to i64
  %cast138 = inttoptr i64 %cast136 to ptr
  %cast139 = inttoptr i64 %cast137 to ptr
  %call140 = call i64 @axm_str_eq(ptr %cast138, ptr %cast139)
  %cmp141 = icmp ne i64 %call140, 0
  br i1 %cmp141, label %then143, label %else144
ifend33:
  %ld148 = load ptr, ptr %a30
  store ptr %ld148, ptr %a9
  br label %ifend12
logic_end40:
  %ld51 = load i1, ptr %a39
  br i1 %ld51, label %then53, label %else54
logic_next45:
  %ld47 = load i64, ptr %a38
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_259)
  %call49 = call i32 @axm_int_cmp(i64 %ld47, i64 %call48)
  %cmp50 = icmp ne i32 %call49, 2
  store i1 %cmp50, ptr %a39
  br label %logic_end40
logic_short46:
  store i1 false, ptr %a39
  br label %logic_end40
then53:
  %ld56 = load ptr, ptr %a1
  %ld57 = load i64, ptr %a2
  %ld58 = load ptr, ptr %a3
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_249)
  %call60 = call i64 @axm_int_to_index(i64 %call59)
  %call61 = call i32 @axm_chr(i64 %call60)
  call void @axm_fn_json_expect(ptr %ld56, i64 %ld57, ptr %ld58, i32 %call61)
  %ld62 = load ptr, ptr %a1
  %ld63 = load i64, ptr %a2
  %ld64 = load ptr, ptr %a3
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_257)
  %call66 = call i64 @axm_int_to_index(i64 %call65)
  %call67 = call i32 @axm_chr(i64 %call66)
  call void @axm_fn_json_expect(ptr %ld62, i64 %ld63, ptr %ld64, i32 %call67)
  %ld68 = load ptr, ptr %a1
  %ld69 = load i64, ptr %a2
  %ld70 = load ptr, ptr %a3
  %call71 = call i64 @axm_fn_json_hex4(ptr %ld68, i64 %ld69, ptr %ld70)
  store i64 %call71, ptr %a72
  %ld75 = load i64, ptr %a72
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_260)
  %call77 = call i32 @axm_int_cmp(i64 %ld75, i64 %call76)
  %cmp78 = icmp ne i32 %call77, 0
  br i1 %cmp78, label %logic_next79, label %logic_short80
else54:
  %ld109 = load i64, ptr %a38
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_260)
  %call111 = call i32 @axm_int_cmp(i64 %ld109, i64 %call110)
  %cmp112 = icmp ne i32 %call111, 0
  br i1 %cmp112, label %logic_next113, label %logic_short114
ifend55:
  %ld131 = load ptr, ptr %a52
  store ptr %ld131, ptr %a30
  br label %ifend33
logic_end74:
  %ld85 = load i1, ptr %a73
  br i1 %ld85, label %then87, label %else88
logic_next79:
  %ld81 = load i64, ptr %a72
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_261)
  %call83 = call i32 @axm_int_cmp(i64 %ld81, i64 %call82)
  %cmp84 = icmp ne i32 %call83, 2
  store i1 %cmp84, ptr %a73
  br label %logic_end74
logic_short80:
  store i1 false, ptr %a73
  br label %logic_end74
then87:
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_22)
  %ld91 = load i64, ptr %a38
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_258)
  %call93 = call i64 @axm_int_sub(i64 %ld91, i64 %call92)
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_24)
  %call95 = call i64 @axm_int_mul(i64 %call93, i64 %call94)
  %ld96 = load i64, ptr %a72
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_260)
  %call98 = call i64 @axm_int_sub(i64 %ld96, i64 %call97)
  %call99 = call i64 @axm_int_add(i64 %call90, i64 %call95)
  %call100 = call i64 @axm_int_add(i64 %call99, i64 %call98)
  %call101 = call i64 @axm_int_to_index(i64 %call100)
  %call102 = call i32 @axm_chr(i64 %call101)
  %call103 = call ptr @axm_sb_new()
  %cast104 = zext i32 %call102 to i64
  call void @axm_tf_3(ptr %call103, i64 %cast104)
  %call105 = call ptr @axm_sb_finish(ptr %call103)
  store ptr %call105, ptr %a86
  br label %ifend89
else88:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_262)
  unreachable
ifend89:
  %ld106 = load ptr, ptr %a86
  store ptr %ld106, ptr %a52
  br label %ifend55
logic_end108:
  %ld119 = load i1, ptr %a107
  br i1 %ld119, label %then121, label %else122
logic_next113:
  %ld115 = load i64, ptr %a38
  %call116 = call i64 @axm_int_from_str(ptr @axm_str_261)
  %call117 = call i32 @axm_int_cmp(i64 %ld115, i64 %call116)
  %cmp118 = icmp ne i32 %call117, 2
  store i1 %cmp118, ptr %a107
  br label %logic_end108
logic_short114:
  store i1 false, ptr %a107
  br label %logic_end108
then121:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_263)
  unreachable
else122:
  %ld124 = load i64, ptr %a38
  %call125 = call i64 @axm_int_to_index(i64 %ld124)
  %call126 = call i32 @axm_chr(i64 %call125)
  %call127 = call ptr @axm_sb_new()
  %cast128 = zext i32 %call126 to i64
  call void @axm_tf_3(ptr %call127, i64 %cast128)
  %call129 = call ptr @axm_sb_finish(ptr %call127)
  store ptr %call129, ptr %a120
  br label %ifend123
ifend123:
  %ld130 = load ptr, ptr %a120
  store ptr %ld130, ptr %a52
  br label %ifend55
then143:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_264)
  unreachable
else144:
  %ld146 = load ptr, ptr %a134
  store ptr %ld146, ptr %a142
  br label %ifend145
ifend145:
  %ld147 = load ptr, ptr %a142
  store ptr %ld147, ptr %a30
  br label %ifend33
}


define internal ptr @axm_fn_json_parse_string(ptr %p0, i64 %p1, ptr %p2) {
entry:
  %a73 = alloca ptr
  %a40 = alloca ptr
  %a30 = alloca i64
  %a27 = alloca i32
  %a17 = alloca ptr
  %a10 = alloca ptr
  %a3 = alloca ptr
  %a2 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store i64 %p1, ptr %a2
  store ptr %p2, ptr %a3
  %ld4 = load ptr, ptr %a1
  %ld5 = load i64, ptr %a2
  %ld6 = load ptr, ptr %a3
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_229)
  %call8 = call i64 @axm_int_to_index(i64 %call7)
  %call9 = call i32 @axm_chr(i64 %call8)
  call void @axm_fn_json_expect(ptr %ld4, i64 %ld5, ptr %ld6, i32 %call9)
  store ptr @axm_str_216, ptr %a10
  br label %loop_header11
loop_header11:
  %ld12 = load ptr, ptr %a3
  %call13 = call i64 @axm_ref_get(ptr %ld12)
  %ld14 = load i64, ptr %a2
  %call15 = call i32 @axm_int_cmp(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i32 %call15, 0
  br i1 %cmp16, label %then18, label %else19
then18:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_265)
  unreachable
else19:
  %ld21 = load ptr, ptr %a1
  %ld22 = load ptr, ptr %a3
  %call23 = call i64 @axm_ref_get(ptr %ld22)
  %call24 = call i64 @axm_int_to_index(i64 %call23)
  %call25 = call i64 @axm_vec_at(ptr %ld21, i64 %call24)
  %cast26 = trunc i64 %call25 to i32
  store i32 %cast26, ptr %a27
  %ld28 = load i32, ptr %a27
  %call29 = call i64 @axm_ord(i32 %ld28)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr %a3
  %ld32 = load ptr, ptr %a3
  %call33 = call i64 @axm_ref_get(ptr %ld32)
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call35 = call i64 @axm_int_add(i64 %call33, i64 %call34)
  call void @axm_ref_set(ptr %ld31, i64 %call35)
  %ld36 = load i64, ptr %a30
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_229)
  %call38 = call i64 @axm_int_eq(i64 %ld36, i64 %call37)
  %cmp39 = icmp ne i64 %call38, 0
  br i1 %cmp39, label %then41, label %else42
ifend20:
  %ld72 = load ptr, ptr %a17
  store ptr %ld72, ptr %a73
  br label %loop_exit74
then41:
  %ld44 = load ptr, ptr %a10
  store ptr %ld44, ptr %a40
  br label %ifend43
else42:
  %ld45 = load i64, ptr %a30
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_235)
  %call47 = call i32 @axm_int_cmp(i64 %ld45, i64 %call46)
  %cmp48 = icmp eq i32 %call47, 0
  br i1 %cmp48, label %then49, label %else50
ifend43:
  %ld71 = load ptr, ptr %a40
  store ptr %ld71, ptr %a17
  br label %ifend20
then49:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_266)
  unreachable
else50:
  %ld52 = load i64, ptr %a30
  %call53 = call i64 @axm_int_from_str(ptr @axm_str_249)
  %call54 = call i64 @axm_int_eq(i64 %ld52, i64 %call53)
  %cmp55 = icmp ne i64 %call54, 0
  br i1 %cmp55, label %then56, label %else57
ifend51:
  unreachable
then56:
  %ld59 = load ptr, ptr %a10
  %ld60 = load ptr, ptr %a1
  %ld61 = load i64, ptr %a2
  %ld62 = load ptr, ptr %a3
  %call63 = call ptr @axm_fn_json_parse_escape(ptr %ld60, i64 %ld61, ptr %ld62)
  %call64 = call ptr @axm_str_concat(ptr %ld59, ptr %call63)
  store ptr %call64, ptr %a10
  br label %loop_header11
else57:
  %ld65 = load ptr, ptr %a10
  %ld66 = load i32, ptr %a27
  %call67 = call ptr @axm_sb_new()
  %cast68 = zext i32 %ld66 to i64
  call void @axm_tf_3(ptr %call67, i64 %cast68)
  %call69 = call ptr @axm_sb_finish(ptr %call67)
  %call70 = call ptr @axm_str_concat(ptr %ld65, ptr %call69)
  store ptr %call70, ptr %a10
  br label %loop_header11
ifend58:
  unreachable
loop_exit74:
  %ld75 = load ptr, ptr %a73
  ret ptr %ld75
}


define internal ptr @axm_fn_json_hex_byte(i64 %p0) {
entry:
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load ptr, ptr @axm_g_json_hex_digits
  %ld3 = load i64, ptr %a1
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_247)
  %call5 = call i64 @axm_int_div(i64 %ld3, i64 %call4)
  %call6 = call i64 @axm_int_to_index(i64 %call5)
  %call7 = call i32 @axm_str_at(ptr %ld2, i64 %call6)
  %call8 = call ptr @axm_sb_new()
  %cast9 = zext i32 %call7 to i64
  call void @axm_tf_3(ptr %call8, i64 %cast9)
  %call10 = call ptr @axm_sb_finish(ptr %call8)
  %ld11 = load ptr, ptr @axm_g_json_hex_digits
  %ld12 = load i64, ptr %a1
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_247)
  %call14 = call i64 @axm_int_mod(i64 %ld12, i64 %call13)
  %call15 = call i64 @axm_int_to_index(i64 %call14)
  %call16 = call i32 @axm_str_at(ptr %ld11, i64 %call15)
  %call17 = call ptr @axm_sb_new()
  %cast18 = zext i32 %call16 to i64
  call void @axm_tf_3(ptr %call17, i64 %cast18)
  %call19 = call ptr @axm_sb_finish(ptr %call17)
  %call20 = call ptr @axm_str_concat(ptr %call10, ptr %call19)
  ret ptr %call20
}


define internal ptr @axm_fn_json_quote(ptr %p0) {
entry:
  %a141 = alloca ptr
  %a31 = alloca i64
  %a28 = alloca i32
  %a17 = alloca ptr
  %a11 = alloca ptr
  %a10 = alloca i64
  %a8 = alloca i64
  %a4 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_str_chars(ptr %ld2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %call7 = call i64 @axm_int_from_i64(i64 %call6)
  store i64 %call7, ptr %a8
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call9, ptr %a10
  store ptr @axm_str_248, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a10
  %ld14 = load i64, ptr %a8
  %call15 = call i64 @axm_int_eq(i64 %ld13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  br i1 %cmp16, label %then18, label %else19
then18:
  %ld21 = load ptr, ptr %a11
  %call22 = call ptr @axm_str_concat(ptr %ld21, ptr @axm_str_248)
  store ptr %call22, ptr %a17
  br label %ifend20
else19:
  %ld23 = load ptr, ptr %a4
  %ld24 = load i64, ptr %a10
  %call25 = call i64 @axm_int_to_index(i64 %ld24)
  %call26 = call i64 @axm_vec_at(ptr %ld23, i64 %call25)
  %cast27 = trunc i64 %call26 to i32
  store i32 %cast27, ptr %a28
  %ld29 = load i32, ptr %a28
  %call30 = call i64 @axm_ord(i32 %ld29)
  store i64 %call30, ptr %a31
  %ld32 = load i64, ptr %a31
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_229)
  %call34 = call i64 @axm_int_eq(i64 %ld32, i64 %call33)
  %cmp35 = icmp ne i64 %call34, 0
  br i1 %cmp35, label %then36, label %else37
ifend20:
  %ld140 = load ptr, ptr %a17
  store ptr %ld140, ptr %a141
  br label %loop_exit142
then36:
  %ld39 = load i64, ptr %a10
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call41 = call i64 @axm_int_add(i64 %ld39, i64 %call40)
  %ld42 = load ptr, ptr %a11
  %call43 = call ptr @axm_str_concat(ptr %ld42, ptr @axm_str_267)
  store i64 %call41, ptr %a10
  store ptr %call43, ptr %a11
  br label %loop_header12
else37:
  %ld44 = load i64, ptr %a31
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_249)
  %call46 = call i64 @axm_int_eq(i64 %ld44, i64 %call45)
  %cmp47 = icmp ne i64 %call46, 0
  br i1 %cmp47, label %then48, label %else49
ifend38:
  unreachable
then48:
  %ld51 = load i64, ptr %a10
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call53 = call i64 @axm_int_add(i64 %ld51, i64 %call52)
  %ld54 = load ptr, ptr %a11
  %call55 = call ptr @axm_str_concat(ptr %ld54, ptr @axm_str_268)
  store i64 %call53, ptr %a10
  store ptr %call55, ptr %a11
  br label %loop_header12
else49:
  %ld56 = load i64, ptr %a31
  %call57 = call i64 @axm_int_from_str(ptr @axm_str_14)
  %call58 = call i64 @axm_int_eq(i64 %ld56, i64 %call57)
  %cmp59 = icmp ne i64 %call58, 0
  br i1 %cmp59, label %then60, label %else61
ifend50:
  unreachable
then60:
  %ld63 = load i64, ptr %a10
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call65 = call i64 @axm_int_add(i64 %ld63, i64 %call64)
  %ld66 = load ptr, ptr %a11
  %call67 = call ptr @axm_str_concat(ptr %ld66, ptr @axm_str_269)
  store i64 %call65, ptr %a10
  store ptr %call67, ptr %a11
  br label %loop_header12
else61:
  %ld68 = load i64, ptr %a31
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_254)
  %call70 = call i64 @axm_int_eq(i64 %ld68, i64 %call69)
  %cmp71 = icmp ne i64 %call70, 0
  br i1 %cmp71, label %then72, label %else73
ifend62:
  unreachable
then72:
  %ld75 = load i64, ptr %a10
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call77 = call i64 @axm_int_add(i64 %ld75, i64 %call76)
  %ld78 = load ptr, ptr %a11
  %call79 = call ptr @axm_str_concat(ptr %ld78, ptr @axm_str_270)
  store i64 %call77, ptr %a10
  store ptr %call79, ptr %a11
  br label %loop_header12
else73:
  %ld80 = load i64, ptr %a31
  %call81 = call i64 @axm_int_from_str(ptr @axm_str_64)
  %call82 = call i64 @axm_int_eq(i64 %ld80, i64 %call81)
  %cmp83 = icmp ne i64 %call82, 0
  br i1 %cmp83, label %then84, label %else85
ifend74:
  unreachable
then84:
  %ld87 = load i64, ptr %a10
  %call88 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call89 = call i64 @axm_int_add(i64 %ld87, i64 %call88)
  %ld90 = load ptr, ptr %a11
  %call91 = call ptr @axm_str_concat(ptr %ld90, ptr @axm_str_271)
  store i64 %call89, ptr %a10
  store ptr %call91, ptr %a11
  br label %loop_header12
else85:
  %ld92 = load i64, ptr %a31
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_236)
  %call94 = call i64 @axm_int_eq(i64 %ld92, i64 %call93)
  %cmp95 = icmp ne i64 %call94, 0
  br i1 %cmp95, label %then96, label %else97
ifend86:
  unreachable
then96:
  %ld99 = load i64, ptr %a10
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call101 = call i64 @axm_int_add(i64 %ld99, i64 %call100)
  %ld102 = load ptr, ptr %a11
  %call103 = call ptr @axm_str_concat(ptr %ld102, ptr @axm_str_272)
  store i64 %call101, ptr %a10
  store ptr %call103, ptr %a11
  br label %loop_header12
else97:
  %ld104 = load i64, ptr %a31
  %call105 = call i64 @axm_int_from_str(ptr @axm_str_63)
  %call106 = call i64 @axm_int_eq(i64 %ld104, i64 %call105)
  %cmp107 = icmp ne i64 %call106, 0
  br i1 %cmp107, label %then108, label %else109
ifend98:
  unreachable
then108:
  %ld111 = load i64, ptr %a10
  %call112 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call113 = call i64 @axm_int_add(i64 %ld111, i64 %call112)
  %ld114 = load ptr, ptr %a11
  %call115 = call ptr @axm_str_concat(ptr %ld114, ptr @axm_str_273)
  store i64 %call113, ptr %a10
  store ptr %call115, ptr %a11
  br label %loop_header12
else109:
  %ld116 = load i64, ptr %a31
  %call117 = call i64 @axm_int_from_str(ptr @axm_str_235)
  %call118 = call i32 @axm_int_cmp(i64 %ld116, i64 %call117)
  %cmp119 = icmp eq i32 %call118, 0
  br i1 %cmp119, label %then120, label %else121
ifend110:
  unreachable
then120:
  %ld123 = load i64, ptr %a10
  %call124 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call125 = call i64 @axm_int_add(i64 %ld123, i64 %call124)
  %ld126 = load ptr, ptr %a11
  %ld127 = load i64, ptr %a31
  %call128 = call ptr @axm_fn_json_hex_byte(i64 %ld127)
  %call129 = call ptr @axm_str_concat(ptr @axm_str_274, ptr %call128)
  %call130 = call ptr @axm_str_concat(ptr %ld126, ptr %call129)
  store i64 %call125, ptr %a10
  store ptr %call130, ptr %a11
  br label %loop_header12
else121:
  %ld131 = load i64, ptr %a10
  %call132 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call133 = call i64 @axm_int_add(i64 %ld131, i64 %call132)
  %ld134 = load ptr, ptr %a11
  %ld135 = load i32, ptr %a28
  %call136 = call ptr @axm_sb_new()
  %cast137 = zext i32 %ld135 to i64
  call void @axm_tf_3(ptr %call136, i64 %cast137)
  %call138 = call ptr @axm_sb_finish(ptr %call136)
  %call139 = call ptr @axm_str_concat(ptr %ld134, ptr %call138)
  store i64 %call133, ptr %a10
  store ptr %call139, ptr %a11
  br label %loop_header12
ifend122:
  unreachable
loop_exit142:
  %ld143 = load ptr, ptr %a141
  ret ptr %ld143
}


define internal ptr @axm_fn_json_chars_to_str(ptr %p0) {
entry:
  %a31 = alloca ptr
  %a12 = alloca ptr
  %a4 = alloca ptr
  %a3 = alloca i64
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call2, ptr %a3
  store ptr @axm_str_216, ptr %a4
  br label %loop_header5
loop_header5:
  %ld6 = load i64, ptr %a3
  %ld7 = load ptr, ptr %a1
  %call8 = call i64 @axm_vec_len(ptr %ld7)
  %call9 = call i64 @axm_int_from_i64(i64 %call8)
  %call10 = call i64 @axm_int_eq(i64 %ld6, i64 %call9)
  %cmp11 = icmp ne i64 %call10, 0
  br i1 %cmp11, label %then13, label %else14
then13:
  %ld16 = load ptr, ptr %a4
  store ptr %ld16, ptr %a12
  br label %ifend15
else14:
  %ld17 = load i64, ptr %a3
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call19 = call i64 @axm_int_add(i64 %ld17, i64 %call18)
  %ld20 = load ptr, ptr %a4
  %ld21 = load ptr, ptr %a1
  %ld22 = load i64, ptr %a3
  %call23 = call i64 @axm_int_to_index(i64 %ld22)
  %call24 = call i64 @axm_vec_at(ptr %ld21, i64 %call23)
  %cast25 = trunc i64 %call24 to i32
  %call26 = call ptr @axm_sb_new()
  %cast27 = zext i32 %cast25 to i64
  call void @axm_tf_3(ptr %call26, i64 %cast27)
  %call28 = call ptr @axm_sb_finish(ptr %call26)
  %call29 = call ptr @axm_str_concat(ptr %ld20, ptr %call28)
  store i64 %call19, ptr %a3
  store ptr %call29, ptr %a4
  br label %loop_header5
ifend15:
  %ld30 = load ptr, ptr %a12
  store ptr %ld30, ptr %a31
  br label %loop_exit32
loop_exit32:
  %ld33 = load ptr, ptr %a31
  ret ptr %ld33
}


define internal ptr @axm_fn_json_join_children(ptr %p0, i64 %p1, i64 %p2, i1 %p3) {
entry:
  %a193 = alloca ptr
  %a165 = alloca ptr
  %a156 = alloca ptr
  %a152 = alloca i64
  %a140 = alloca ptr
  %a131 = alloca ptr
  %a122 = alloca ptr
  %a114 = alloca i64
  %a106 = alloca i64
  %a104 = alloca ptr
  %a98 = alloca ptr
  %a89 = alloca ptr
  %a84 = alloca ptr
  %a78 = alloca ptr
  %a73 = alloca ptr
  %a63 = alloca ptr
  %a55 = alloca i64
  %a53 = alloca ptr
  %a45 = alloca i64
  %a37 = alloca i64
  %a35 = alloca ptr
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
  %cast15 = ptrtoint ptr @axm_str_222 to i64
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
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld29 = load i64, ptr %a3
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call31 = call i64 @axm_int_add(i64 %ld29, i64 %call30)
  %call32 = call i64 @axm_int_from_i64(i64 0)
  %call33 = call i64 @axm_int_from_i64(i64 1)
  %call34 = call ptr @axm_range(i64 %call28, i64 %call31, i64 %call33)
  store ptr %call34, ptr %a35
  %call36 = call i64 @axm_vec_len(ptr %call34)
  store i64 0, ptr %a37
  br label %iter_hdr38
else24:
  store ptr @axm_str_216, ptr %a22
  br label %ifend25
ifend25:
  %ld52 = load ptr, ptr %a22
  store ptr %ld52, ptr %a53
  %call54 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call54, ptr %a55
  br label %loop_header56
iter_hdr38:
  %ld41 = load i64, ptr %a37
  %cmp42 = icmp slt i64 %ld41, %call36
  br i1 %cmp42, label %iter_body39, label %iter_exit40
iter_body39:
  %ld43 = load ptr, ptr %a35
  %call44 = call i64 @axm_vec_at(ptr %ld43, i64 %ld41)
  store i64 %call44, ptr %a45
  %cast46 = ptrtoint ptr @axm_str_275 to i64
  %ld47 = load ptr, ptr %a27
  call void @axm_vec_push(ptr %ld47, i64 %cast46)
  %ld48 = load i64, ptr %a37
  %bin49 = add i64 %ld48, 1
  store i64 %bin49, ptr %a37
  br label %iter_hdr38
iter_exit40:
  %ld50 = load ptr, ptr %a27
  %call51 = call ptr @axm_str_join(ptr @axm_str_216, ptr %ld50)
  store ptr %call51, ptr %a22
  br label %ifend25
loop_header56:
  %ld57 = load i64, ptr %a55
  %ld58 = load ptr, ptr %a8
  %call59 = call i64 @axm_vec_len(ptr %ld58)
  %call60 = call i64 @axm_int_from_i64(i64 %call59)
  %call61 = call i64 @axm_int_eq(i64 %ld57, i64 %call60)
  %cmp62 = icmp ne i64 %call61, 0
  br i1 %cmp62, label %then64, label %else65
then64:
  %ld67 = load ptr, ptr %a10
  %call68 = call i64 @axm_vec_len(ptr %ld67)
  %call69 = call i64 @axm_int_from_i64(i64 %call68)
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call71 = call i64 @axm_int_eq(i64 %call69, i64 %call70)
  %cmp72 = icmp ne i64 %call71, 0
  br i1 %cmp72, label %then74, label %else75
else65:
  %ld148 = load ptr, ptr %a8
  %ld149 = load i64, ptr %a55
  %call150 = call i64 @axm_int_to_index(i64 %ld149)
  %call151 = call i64 @axm_vec_at(ptr %ld148, i64 %call150)
  store i64 %call151, ptr %a152
  %ld153 = load ptr, ptr %a10
  %ld154 = load ptr, ptr %a53
  %ld155 = load i1, ptr %a20
  br i1 %ld155, label %then157, label %else158
ifend66:
  %ld192 = load ptr, ptr %a63
  store ptr %ld192, ptr %a193
  br label %loop_exit194
then74:
  %ld77 = load i1, ptr %a20
  br i1 %ld77, label %then79, label %else80
else75:
  %ld83 = load i1, ptr %a4
  br i1 %ld83, label %then85, label %else86
ifend76:
  %ld147 = load ptr, ptr %a73
  store ptr %ld147, ptr %a63
  br label %ifend66
then79:
  store ptr @axm_str_276, ptr %a78
  br label %ifend81
else80:
  store ptr @axm_str_277, ptr %a78
  br label %ifend81
ifend81:
  %ld82 = load ptr, ptr %a78
  store ptr %ld82, ptr %a73
  br label %ifend76
then85:
  %ld88 = load i1, ptr %a20
  br i1 %ld88, label %then90, label %else91
else86:
  %ld130 = load i1, ptr %a20
  br i1 %ld130, label %then132, label %else133
ifend87:
  %ld146 = load ptr, ptr %a84
  store ptr %ld146, ptr %a73
  br label %ifend76
then90:
  store ptr @axm_str_278, ptr %a89
  br label %ifend92
else91:
  store ptr @axm_str_279, ptr %a89
  br label %ifend92
ifend92:
  %ld93 = load ptr, ptr %a89
  %ld94 = load ptr, ptr %a10
  %call95 = call ptr @axm_str_join(ptr @axm_str_280, ptr %ld94)
  %call96 = call ptr @axm_str_concat(ptr %ld93, ptr %call95)
  %call97 = call ptr @axm_vec_new(i64 0)
  store ptr %call97, ptr %a98
  %call99 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld100 = load i64, ptr %a3
  %call101 = call i64 @axm_int_from_i64(i64 0)
  %call102 = call i64 @axm_int_from_i64(i64 1)
  %call103 = call ptr @axm_range(i64 %call99, i64 %ld100, i64 %call102)
  store ptr %call103, ptr %a104
  %call105 = call i64 @axm_vec_len(ptr %call103)
  store i64 0, ptr %a106
  br label %iter_hdr107
iter_hdr107:
  %ld110 = load i64, ptr %a106
  %cmp111 = icmp slt i64 %ld110, %call105
  br i1 %cmp111, label %iter_body108, label %iter_exit109
iter_body108:
  %ld112 = load ptr, ptr %a104
  %call113 = call i64 @axm_vec_at(ptr %ld112, i64 %ld110)
  store i64 %call113, ptr %a114
  %cast115 = ptrtoint ptr @axm_str_275 to i64
  %ld116 = load ptr, ptr %a98
  call void @axm_vec_push(ptr %ld116, i64 %cast115)
  %ld117 = load i64, ptr %a106
  %bin118 = add i64 %ld117, 1
  store i64 %bin118, ptr %a106
  br label %iter_hdr107
iter_exit109:
  %ld119 = load ptr, ptr %a98
  %call120 = call ptr @axm_str_join(ptr @axm_str_216, ptr %ld119)
  %ld121 = load i1, ptr %a20
  br i1 %ld121, label %then123, label %else124
then123:
  store ptr @axm_str_201, ptr %a122
  br label %ifend125
else124:
  store ptr @axm_str_199, ptr %a122
  br label %ifend125
ifend125:
  %ld126 = load ptr, ptr %a122
  %call127 = call ptr @axm_str_concat(ptr %call120, ptr %ld126)
  %call128 = call ptr @axm_str_concat(ptr @axm_str_281, ptr %call127)
  %call129 = call ptr @axm_str_concat(ptr %call96, ptr %call128)
  store ptr %call129, ptr %a84
  br label %ifend87
then132:
  store ptr @axm_str_200, ptr %a131
  br label %ifend134
else133:
  store ptr @axm_str_197, ptr %a131
  br label %ifend134
ifend134:
  %ld135 = load ptr, ptr %a131
  %ld136 = load ptr, ptr %a10
  %call137 = call ptr @axm_str_join(ptr @axm_str_198, ptr %ld136)
  %call138 = call ptr @axm_str_concat(ptr %ld135, ptr %call137)
  %ld139 = load i1, ptr %a20
  br i1 %ld139, label %then141, label %else142
then141:
  store ptr @axm_str_201, ptr %a140
  br label %ifend143
else142:
  store ptr @axm_str_199, ptr %a140
  br label %ifend143
ifend143:
  %ld144 = load ptr, ptr %a140
  %call145 = call ptr @axm_str_concat(ptr %call138, ptr %ld144)
  store ptr %call145, ptr %a84
  br label %ifend87
then157:
  %ld160 = load ptr, ptr %a1
  %ld161 = load i64, ptr %a152
  %call162 = call ptr @axm_fn_json_key(ptr %ld160, i64 %ld161)
  %call163 = call ptr @axm_fn_json_quote(ptr %call162)
  %ld164 = load i1, ptr %a4
  br i1 %ld164, label %then166, label %else167
else158:
  %ld179 = load ptr, ptr %a1
  %ld180 = load i64, ptr %a152
  %ld181 = load i64, ptr %a3
  %call182 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call183 = call i64 @axm_int_add(i64 %ld181, i64 %call182)
  %ld184 = load i1, ptr %a4
  %call185 = call ptr @axm_fn_json_write_node(ptr %ld179, i64 %ld180, i64 %call183, i1 %ld184)
  store ptr %call185, ptr %a156
  br label %ifend159
ifend159:
  %ld186 = load ptr, ptr %a156
  %call187 = call ptr @axm_str_concat(ptr %ld154, ptr %ld186)
  %cast188 = ptrtoint ptr %call187 to i64
  call void @axm_vec_push(ptr %ld153, i64 %cast188)
  %ld189 = load i64, ptr %a55
  %call190 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call191 = call i64 @axm_int_add(i64 %ld189, i64 %call190)
  store i64 %call191, ptr %a55
  br label %loop_header56
then166:
  store ptr @axm_str_282, ptr %a165
  br label %ifend168
else167:
  store ptr @axm_str_202, ptr %a165
  br label %ifend168
ifend168:
  %ld169 = load ptr, ptr %a165
  %ld170 = load ptr, ptr %a1
  %ld171 = load i64, ptr %a152
  %ld172 = load i64, ptr %a3
  %call173 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call174 = call i64 @axm_int_add(i64 %ld172, i64 %call173)
  %ld175 = load i1, ptr %a4
  %call176 = call ptr @axm_fn_json_write_node(ptr %ld170, i64 %ld171, i64 %call174, i1 %ld175)
  %call177 = call ptr @axm_str_concat(ptr %ld169, ptr %call176)
  %call178 = call ptr @axm_str_concat(ptr %call163, ptr %call177)
  store ptr %call178, ptr %a156
  br label %ifend159
loop_exit194:
  %ld195 = load ptr, ptr %a193
  ret ptr %ld195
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
  %cast15 = ptrtoint ptr @axm_str_196 to i64
  %cast16 = inttoptr i64 %cast14 to ptr
  %cast17 = inttoptr i64 %cast15 to ptr
  %call18 = call i64 @axm_str_eq(ptr %cast16, ptr %cast17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %then21, label %else22
then21:
  store ptr @axm_str_196, ptr %a20
  br label %ifend23
else22:
  %ld24 = load ptr, ptr %a8
  %cast25 = ptrtoint ptr %ld24 to i64
  %cast26 = ptrtoint ptr @axm_str_206 to i64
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
  %cast38 = ptrtoint ptr @axm_str_205 to i64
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
  %cast50 = ptrtoint ptr @axm_str_204 to i64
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
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call5 = call ptr @axm_fn_json_write_node(ptr %ld2, i64 %call3, i64 %call4, i1 false)
  ret ptr %call5
}


define internal ptr @axm_fn_json_pretty(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call5 = call ptr @axm_fn_json_write_node(ptr %ld2, i64 %call3, i64 %call4, i1 true)
  ret ptr %call5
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
  %a18 = alloca i64
  %a16 = alloca ptr
  %a2 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  store ptr %p1, ptr %a2
  %ld3 = load ptr, ptr %a1
  %call4 = call i64 @axm_vec_len(ptr %ld3)
  %call5 = call i64 @axm_int_from_i64(i64 %call4)
  %ld6 = load ptr, ptr %a2
  %call7 = call i64 @axm_vec_len(ptr %ld6)
  %call8 = call i64 @axm_int_from_i64(i64 %call7)
  %call9 = call i64 @axm_int_eq(i64 %call5, i64 %call8)
  %cmp10 = icmp ne i64 %call9, 0
  br i1 %cmp10, label %then11, label %else12
then11:
  %call14 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_4)
  %call15 = call ptr @axm_map_new(ptr %call14)
  store ptr %call15, ptr %a16
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call17, ptr %a18
  br label %loop_header19
else12:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_287)
  unreachable
ifend13:
  ret void
loop_header19:
  %ld20 = load i64, ptr %a18
  %ld21 = load ptr, ptr %a1
  %call22 = call i64 @axm_vec_len(ptr %ld21)
  %call23 = call i64 @axm_int_from_i64(i64 %call22)
  %call24 = call i64 @axm_int_eq(i64 %ld20, i64 %call23)
  %cmp25 = icmp ne i64 %call24, 0
  br i1 %cmp25, label %then26, label %else27
then26:
  %ld29 = load ptr, ptr @axm_g_audit_captures
  %ld30 = load ptr, ptr %a16
  %cast31 = ptrtoint ptr %ld30 to i64
  call void @axm_ref_set(ptr %ld29, i64 %cast31)
  %ld32 = load ptr, ptr %a1
  %call33 = call i64 @axm_vec_len(ptr %ld32)
  %call34 = call i64 @axm_int_from_i64(i64 %call33)
  %call35 = call ptr @axm_vec_new(i64 0)
  %call36 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call36, i64 %call34)
  %call37 = call ptr @axm_sb_finish(ptr %call36)
  %cast38 = ptrtoint ptr %call37 to i64
  call void @axm_vec_push(ptr %call35, i64 %cast38)
  %call39 = call ptr @axm_fmt(ptr @axm_str_285, ptr %call35)
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_39)
  call void @axm_fn_audit_add_record(ptr @axm_str_283, ptr @axm_str_284, ptr @axm_str_216, ptr %call39, ptr @axm_str_286, i64 %call40, ptr @axm_str_286, double 0.0, i1 true)
  br label %ifend28
else27:
  %ld41 = load ptr, ptr %a16
  %ld42 = load ptr, ptr %a1
  %ld43 = load i64, ptr %a18
  %call44 = call i64 @axm_int_to_index(i64 %ld43)
  %call45 = call i64 @axm_vec_at(ptr %ld42, i64 %call44)
  %cast46 = inttoptr i64 %call45 to ptr
  %cast47 = ptrtoint ptr %cast46 to i64
  %ld48 = load ptr, ptr %a2
  %ld49 = load i64, ptr %a18
  %call50 = call i64 @axm_int_to_index(i64 %ld49)
  %call51 = call i64 @axm_vec_at(ptr %ld48, i64 %call50)
  %cast52 = inttoptr i64 %call51 to ptr
  %cast53 = ptrtoint ptr %cast52 to i64
  call void @axm_map_set(ptr %ld41, i64 %cast47, i64 %cast53)
  %ld54 = load i64, ptr %a18
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call56 = call i64 @axm_int_add(i64 %ld54, i64 %call55)
  store i64 %call56, ptr %a18
  br label %loop_header19
ifend28:
  br label %loop_exit57
loop_exit57:
  br label %ifend13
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
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_216, ptr %ld12, i64 %ld13, ptr %ld14, i1 false)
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
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_216, ptr %ld12, i64 %ld13, ptr %ld14, i1 false)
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
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_216, ptr %ld12, i64 %ld13, ptr %ld14, i1 true)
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
  %call25 = call ptr @axm_fmt(ptr @axm_str_288, ptr %call22)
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
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  ret i64 %call17
}


define internal void @axm_fn_debug_audit_watch_end() {
entry:
  %a87 = alloca ptr
  %a56 = alloca ptr
  %a40 = alloca i64
  %a38 = alloca ptr
  %a34 = alloca ptr
  %a30 = alloca i64
  %a23 = alloca ptr
  %a4 = alloca ptr
  %ld1 = load ptr, ptr @axm_g_audit_watch_stack
  %call2 = call i64 @axm_ref_get(ptr %ld1)
  %cast3 = inttoptr i64 %call2 to ptr
  store ptr %cast3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_vec_len(ptr %ld5)
  %call7 = call i64 @axm_int_from_i64(i64 %call6)
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call9 = call i32 @axm_int_cmp(i64 %call7, i64 %call8)
  %cmp10 = icmp eq i32 %call9, 2
  br i1 %cmp10, label %then11, label %else12
then11:
  %ld14 = load ptr, ptr %a4
  %ld15 = load ptr, ptr %a4
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call19 = call i64 @axm_int_sub(i64 %call17, i64 %call18)
  %call20 = call i64 @axm_int_to_index(i64 %call19)
  %call21 = call i64 @axm_vec_at(ptr %ld14, i64 %call20)
  %cast22 = inttoptr i64 %call21 to ptr
  store ptr %cast22, ptr %a23
  %call24 = call i64 @axm_now_ms()
  %ld25 = load ptr, ptr %a23
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call27 = call i64 @axm_int_to_index(i64 %call26)
  %call28 = call i64 @axm_tuple_get(ptr %ld25, i64 1)
  %call29 = call i64 @axm_int_sub(i64 %call24, i64 %call28)
  store i64 %call29, ptr %a30
  %ld31 = load ptr, ptr @axm_g_audit_scope_captures
  %call32 = call i64 @axm_ref_get(ptr %ld31)
  %cast33 = inttoptr i64 %call32 to ptr
  store ptr %cast33, ptr %a34
  %ld35 = load ptr, ptr @axm_g_audit_captures
  %call36 = call i64 @axm_ref_get(ptr %ld35)
  %cast37 = inttoptr i64 %call36 to ptr
  store ptr %cast37, ptr %a38
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call39, ptr %a40
  br label %loop_header41
else12:
  br label %ifend13
ifend13:
  ret void
loop_header41:
  %ld42 = load i64, ptr %a40
  %ld43 = load ptr, ptr %a34
  %call44 = call i64 @axm_vec_len(ptr %ld43)
  %call45 = call i64 @axm_int_from_i64(i64 %call44)
  %call46 = call i64 @axm_int_eq(i64 %ld42, i64 %call45)
  %cmp47 = icmp ne i64 %call46, 0
  br i1 %cmp47, label %then48, label %else49
then48:
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a34
  %ld52 = load i64, ptr %a40
  %call53 = call i64 @axm_int_to_index(i64 %ld52)
  %call54 = call i64 @axm_vec_at(ptr %ld51, i64 %call53)
  %cast55 = inttoptr i64 %call54 to ptr
  store ptr %cast55, ptr %a56
  %ld57 = load ptr, ptr %a38
  %ld58 = load ptr, ptr %a56
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call60 = call i64 @axm_int_to_index(i64 %call59)
  %call61 = call i64 @axm_tuple_get(ptr %ld58, i64 0)
  %cast62 = inttoptr i64 %call61 to ptr
  %cast63 = ptrtoint ptr %cast62 to i64
  %ld64 = load ptr, ptr %a56
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call66 = call i64 @axm_int_to_index(i64 %call65)
  %call67 = call i64 @axm_tuple_get(ptr %ld64, i64 1)
  %cast68 = inttoptr i64 %call67 to ptr
  %cast69 = ptrtoint ptr %cast68 to i64
  call void @axm_map_set(ptr %ld57, i64 %cast63, i64 %cast69)
  %ld70 = load i64, ptr %a40
  %call71 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call72 = call i64 @axm_int_add(i64 %ld70, i64 %call71)
  store i64 %call72, ptr %a40
  br label %loop_header41
ifend50:
  br label %loop_exit73
loop_exit73:
  %ld74 = load ptr, ptr %a23
  %call75 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call76 = call i64 @axm_int_to_index(i64 %call75)
  %call77 = call i64 @axm_tuple_get(ptr %ld74, i64 0)
  %cast78 = inttoptr i64 %call77 to ptr
  %call79 = call ptr @axm_vec_new(i64 0)
  %cast80 = ptrtoint ptr %cast78 to i64
  call void @axm_vec_push(ptr %call79, i64 %cast80)
  %call81 = call ptr @axm_fmt(ptr @axm_str_290, ptr %call79)
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_39)
  %ld83 = load i64, ptr %a30
  %call84 = call double @axm_int_to_f64(i64 %ld83)
  call void @axm_fn_audit_add_record(ptr @axm_str_289, ptr @axm_str_284, ptr @axm_str_216, ptr %call81, ptr @axm_str_286, i64 %call82, ptr @axm_str_286, double %call84, i1 true)
  %ld85 = load ptr, ptr @axm_g_audit_scope_captures
  %call86 = call ptr @axm_vec_new(i64 0)
  store ptr %call86, ptr %a87
  %ld88 = load ptr, ptr %a87
  %cast89 = ptrtoint ptr %ld88 to i64
  call void @axm_ref_set(ptr %ld85, i64 %cast89)
  %ld90 = load ptr, ptr @axm_g_audit_watch_stack
  %ld91 = load ptr, ptr %a4
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld93 = load ptr, ptr %a4
  %call94 = call i64 @axm_vec_len(ptr %ld93)
  %call95 = call i64 @axm_int_from_i64(i64 %call94)
  %call96 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call97 = call i64 @axm_int_sub(i64 %call95, i64 %call96)
  %call98 = call i64 @axm_int_to_index(i64 %call92)
  %call99 = call i64 @axm_int_to_index(i64 %call97)
  %call100 = call ptr @axm_vec_slice(ptr %ld91, i64 %call98, i64 %call99)
  %cast101 = ptrtoint ptr %call100 to i64
  call void @axm_ref_set(ptr %ld90, i64 %cast101)
  br label %ifend13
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
  %cast8 = ptrtoint ptr @axm_str_216 to i64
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
  %call23 = call ptr @axm_fmt(ptr @axm_str_291, ptr %call20)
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
  call void @axm_fn_audit_add_record(ptr @axm_str_292, ptr @axm_str_293, ptr %ld26, ptr %ld27, ptr %ld28, i64 %ld29, ptr %ld30, double 0.0, i1 true)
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
  %a7 = alloca i64
  %a1 = alloca i64
  store i64 %p0, ptr %a1
  %ld2 = load ptr, ptr @axm_g_audit_max_events
  %ld3 = load i64, ptr %a1
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call5 = call i32 @axm_int_cmp(i64 %ld3, i64 %call4)
  %cmp6 = icmp eq i32 %call5, 0
  br i1 %cmp6, label %then8, label %else9
then8:
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call11, ptr %a7
  br label %ifend10
else9:
  %ld12 = load i64, ptr %a1
  store i64 %ld12, ptr %a7
  br label %ifend10
ifend10:
  %ld13 = load i64, ptr %a7
  call void @axm_ref_set(ptr %ld2, i64 %ld13)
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
  %call2 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_4)
  %call3 = call ptr @axm_map_new(ptr %call2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %cast6 = ptrtoint ptr %ld5 to i64
  call void @axm_ref_set(ptr %ld1, i64 %cast6)
  ret void
}


define internal void @axm_fn_debug_audit_reset() {
entry:
  %a23 = alloca ptr
  %a18 = alloca ptr
  %a9 = alloca ptr
  %a4 = alloca ptr
  %ld1 = load ptr, ptr @axm_g_audit_captures
  %call2 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_4)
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
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  call void @axm_ref_set(ptr %ld12, i64 %call13)
  %ld14 = load ptr, ptr @axm_g_audit_last_failure
  %cast15 = ptrtoint ptr @axm_str_216 to i64
  call void @axm_ref_set(ptr %ld14, i64 %cast15)
  %ld16 = load ptr, ptr @axm_g_audit_watch_stack
  %call17 = call ptr @axm_vec_new(i64 0)
  store ptr %call17, ptr %a18
  %ld19 = load ptr, ptr %a18
  %cast20 = ptrtoint ptr %ld19 to i64
  call void @axm_ref_set(ptr %ld16, i64 %cast20)
  %ld21 = load ptr, ptr @axm_g_audit_scope_captures
  %call22 = call ptr @axm_vec_new(i64 0)
  store ptr %call22, ptr %a23
  %ld24 = load ptr, ptr %a23
  %cast25 = ptrtoint ptr %ld24 to i64
  call void @axm_ref_set(ptr %ld21, i64 %cast25)
  ret void
}


define internal ptr @axm_fn_audit_truncate(ptr %p0) {
entry:
  %a8 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_str_len(ptr %ld2)
  %call4 = call i64 @axm_int_from_i64(i64 %call3)
  %ld5 = load i64, ptr @axm_g_audit_max_value_len
  %call6 = call i32 @axm_int_cmp(i64 %call4, i64 %ld5)
  %cmp7 = icmp eq i32 %call6, 2
  br i1 %cmp7, label %then9, label %else10
then9:
  %ld12 = load ptr, ptr %a1
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %ld14 = load i64, ptr @axm_g_audit_max_value_len
  %call15 = call i64 @axm_int_to_index(i64 %call13)
  %call16 = call i64 @axm_int_to_index(i64 %ld14)
  %call17 = call ptr @axm_str_slice(ptr %ld12, i64 %call15, i64 %call16)
  %call18 = call ptr @axm_str_concat(ptr %call17, ptr @axm_str_294)
  store ptr %call18, ptr %a8
  br label %ifend11
else10:
  %ld19 = load ptr, ptr %a1
  store ptr %ld19, ptr %a8
  br label %ifend11
ifend11:
  %ld20 = load ptr, ptr %a8
  ret ptr %ld20
}


define internal void @axm_fn_audit_add_record(ptr %p0, ptr %p1, ptr %p2, ptr %p3, ptr %p4, i64 %p5, ptr %p6, double %p7, i1 %p8) {
entry:
  %a147 = alloca ptr
  %a65 = alloca i64
  %a58 = alloca i64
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
  %cast14 = ptrtoint ptr @axm_str_216 to i64
  %cast15 = inttoptr i64 %cast13 to ptr
  %cast16 = inttoptr i64 %cast14 to ptr
  %call17 = call i64 @axm_str_eq(ptr %cast15, ptr %cast16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  store ptr @axm_str_286, ptr %a19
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
  %cast28 = ptrtoint ptr @axm_str_216 to i64
  %cast29 = inttoptr i64 %cast27 to ptr
  %cast30 = inttoptr i64 %cast28 to ptr
  %call31 = call i64 @axm_str_eq(ptr %cast29, ptr %cast30)
  %cmp32 = icmp ne i64 %call31, 0
  br i1 %cmp32, label %then34, label %else35
then34:
  store ptr @axm_str_286, ptr %a33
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
  %cast42 = ptrtoint ptr @axm_str_216 to i64
  %cast43 = inttoptr i64 %cast41 to ptr
  %cast44 = inttoptr i64 %cast42 to ptr
  %call45 = call i64 @axm_str_eq(ptr %cast43, ptr %cast44)
  %cmp46 = icmp ne i64 %call45, 0
  br i1 %cmp46, label %then48, label %else49
then48:
  store ptr @axm_str_286, ptr %a47
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a7
  store ptr %ld51, ptr %a47
  br label %ifend50
ifend50:
  %ld52 = load ptr, ptr %a47
  store ptr %ld52, ptr %a53
  %ld54 = load i64, ptr %a6
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call56 = call i32 @axm_int_cmp(i64 %ld54, i64 %call55)
  %cmp57 = icmp eq i32 %call56, 0
  br i1 %cmp57, label %then59, label %else60
then59:
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_39)
  store i64 %call62, ptr %a58
  br label %ifend61
else60:
  %ld63 = load i64, ptr %a6
  store i64 %ld63, ptr %a58
  br label %ifend61
ifend61:
  %ld64 = load i64, ptr %a58
  store i64 %ld64, ptr %a65
  %ld66 = load ptr, ptr %a11
  %call67 = call i64 @axm_now_ms()
  %call68 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call68, i64 %call67)
  %call69 = call ptr @axm_sb_finish(ptr %call68)
  %call70 = call ptr @axm_fn_json_string(ptr %call69)
  %call71 = call ptr @axm_tuple_new(i64 2)
  %cast72 = ptrtoint ptr @axm_str_295 to i64
  call void @axm_tuple_set(ptr %call71, i64 0, i64 %cast72)
  %cast73 = ptrtoint ptr %call70 to i64
  call void @axm_tuple_set(ptr %call71, i64 1, i64 %cast73)
  %cast74 = ptrtoint ptr %call71 to i64
  call void @axm_vec_push(ptr %ld66, i64 %cast74)
  %ld75 = load ptr, ptr %a11
  %ld76 = load ptr, ptr %a1
  %call77 = call ptr @axm_fn_json_string(ptr %ld76)
  %call78 = call ptr @axm_tuple_new(i64 2)
  %cast79 = ptrtoint ptr @axm_str_296 to i64
  call void @axm_tuple_set(ptr %call78, i64 0, i64 %cast79)
  %cast80 = ptrtoint ptr %call77 to i64
  call void @axm_tuple_set(ptr %call78, i64 1, i64 %cast80)
  %cast81 = ptrtoint ptr %call78 to i64
  call void @axm_vec_push(ptr %ld75, i64 %cast81)
  %ld82 = load ptr, ptr %a11
  %ld83 = load ptr, ptr %a2
  %call84 = call ptr @axm_fn_json_string(ptr %ld83)
  %call85 = call ptr @axm_tuple_new(i64 2)
  %cast86 = ptrtoint ptr @axm_str_297 to i64
  call void @axm_tuple_set(ptr %call85, i64 0, i64 %cast86)
  %cast87 = ptrtoint ptr %call84 to i64
  call void @axm_tuple_set(ptr %call85, i64 1, i64 %cast87)
  %cast88 = ptrtoint ptr %call85 to i64
  call void @axm_vec_push(ptr %ld82, i64 %cast88)
  %ld89 = load ptr, ptr %a11
  %ld90 = load ptr, ptr %a25
  %call91 = call ptr @axm_fn_json_string(ptr %ld90)
  %call92 = call ptr @axm_tuple_new(i64 2)
  %cast93 = ptrtoint ptr @axm_str_298 to i64
  call void @axm_tuple_set(ptr %call92, i64 0, i64 %cast93)
  %cast94 = ptrtoint ptr %call91 to i64
  call void @axm_tuple_set(ptr %call92, i64 1, i64 %cast94)
  %cast95 = ptrtoint ptr %call92 to i64
  call void @axm_vec_push(ptr %ld89, i64 %cast95)
  %ld96 = load ptr, ptr %a11
  %ld97 = load ptr, ptr %a4
  %call98 = call ptr @axm_fn_json_string(ptr %ld97)
  %call99 = call ptr @axm_tuple_new(i64 2)
  %cast100 = ptrtoint ptr @axm_str_299 to i64
  call void @axm_tuple_set(ptr %call99, i64 0, i64 %cast100)
  %cast101 = ptrtoint ptr %call98 to i64
  call void @axm_tuple_set(ptr %call99, i64 1, i64 %cast101)
  %cast102 = ptrtoint ptr %call99 to i64
  call void @axm_vec_push(ptr %ld96, i64 %cast102)
  %ld103 = load ptr, ptr %a11
  %ld104 = load ptr, ptr %a39
  %call105 = call ptr @axm_fn_json_string(ptr %ld104)
  %call106 = call ptr @axm_tuple_new(i64 2)
  %cast107 = ptrtoint ptr @axm_str_300 to i64
  call void @axm_tuple_set(ptr %call106, i64 0, i64 %cast107)
  %cast108 = ptrtoint ptr %call105 to i64
  call void @axm_tuple_set(ptr %call106, i64 1, i64 %cast108)
  %cast109 = ptrtoint ptr %call106 to i64
  call void @axm_vec_push(ptr %ld103, i64 %cast109)
  %ld110 = load ptr, ptr %a11
  %ld111 = load i64, ptr %a65
  %call112 = call ptr @axm_fn_json_int(i64 %ld111)
  %call113 = call ptr @axm_tuple_new(i64 2)
  %cast114 = ptrtoint ptr @axm_str_301 to i64
  call void @axm_tuple_set(ptr %call113, i64 0, i64 %cast114)
  %cast115 = ptrtoint ptr %call112 to i64
  call void @axm_tuple_set(ptr %call113, i64 1, i64 %cast115)
  %cast116 = ptrtoint ptr %call113 to i64
  call void @axm_vec_push(ptr %ld110, i64 %cast116)
  %ld117 = load ptr, ptr %a11
  %ld118 = load ptr, ptr %a53
  %call119 = call ptr @axm_fn_json_string(ptr %ld118)
  %call120 = call ptr @axm_tuple_new(i64 2)
  %cast121 = ptrtoint ptr @axm_str_302 to i64
  call void @axm_tuple_set(ptr %call120, i64 0, i64 %cast121)
  %cast122 = ptrtoint ptr %call119 to i64
  call void @axm_tuple_set(ptr %call120, i64 1, i64 %cast122)
  %cast123 = ptrtoint ptr %call120 to i64
  call void @axm_vec_push(ptr %ld117, i64 %cast123)
  %ld124 = load ptr, ptr %a11
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call126 = call ptr @axm_fn_json_int(i64 %call125)
  %call127 = call ptr @axm_tuple_new(i64 2)
  %cast128 = ptrtoint ptr @axm_str_303 to i64
  call void @axm_tuple_set(ptr %call127, i64 0, i64 %cast128)
  %cast129 = ptrtoint ptr %call126 to i64
  call void @axm_tuple_set(ptr %call127, i64 1, i64 %cast129)
  %cast130 = ptrtoint ptr %call127 to i64
  call void @axm_vec_push(ptr %ld124, i64 %cast130)
  %ld131 = load ptr, ptr %a11
  %ld132 = load double, ptr %a8
  %call133 = call ptr @axm_fn_json_f64(double %ld132)
  %call134 = call ptr @axm_tuple_new(i64 2)
  %cast135 = ptrtoint ptr @axm_str_304 to i64
  call void @axm_tuple_set(ptr %call134, i64 0, i64 %cast135)
  %cast136 = ptrtoint ptr %call133 to i64
  call void @axm_tuple_set(ptr %call134, i64 1, i64 %cast136)
  %cast137 = ptrtoint ptr %call134 to i64
  call void @axm_vec_push(ptr %ld131, i64 %cast137)
  %ld138 = load ptr, ptr %a11
  %ld139 = load i1, ptr %a9
  %call140 = call ptr @axm_fn_json_bool(i1 %ld139)
  %call141 = call ptr @axm_tuple_new(i64 2)
  %cast142 = ptrtoint ptr @axm_str_305 to i64
  call void @axm_tuple_set(ptr %call141, i64 0, i64 %cast142)
  %cast143 = ptrtoint ptr %call140 to i64
  call void @axm_tuple_set(ptr %call141, i64 1, i64 %cast143)
  %cast144 = ptrtoint ptr %call141 to i64
  call void @axm_vec_push(ptr %ld138, i64 %cast144)
  %ld145 = load ptr, ptr %a11
  %call146 = call ptr @axm_fn_json_object_from_pairs(ptr %ld145)
  store ptr %call146, ptr %a147
  %ld148 = load ptr, ptr @axm_g_audit_records
  %call149 = call i64 @axm_ref_get(ptr %ld148)
  %cast150 = inttoptr i64 %call149 to ptr
  %ld151 = load ptr, ptr %a147
  %cast152 = ptrtoint ptr %ld151 to i64
  call void @axm_vec_push(ptr %cast150, i64 %cast152)
  %ld153 = load ptr, ptr @axm_g_audit_records
  %call154 = call i64 @axm_ref_get(ptr %ld153)
  %cast155 = inttoptr i64 %call154 to ptr
  %call156 = call i64 @axm_vec_len(ptr %cast155)
  %call157 = call i64 @axm_int_from_i64(i64 %call156)
  %ld158 = load ptr, ptr @axm_g_audit_max_events
  %call159 = call i64 @axm_ref_get(ptr %ld158)
  %call160 = call i32 @axm_int_cmp(i64 %call157, i64 %call159)
  %cmp161 = icmp eq i32 %call160, 2
  br i1 %cmp161, label %then162, label %else163
then162:
  %ld165 = load ptr, ptr @axm_g_audit_records
  %ld166 = load ptr, ptr @axm_g_audit_records
  %call167 = call i64 @axm_ref_get(ptr %ld166)
  %cast168 = inttoptr i64 %call167 to ptr
  %ld169 = load ptr, ptr @axm_g_audit_records
  %call170 = call i64 @axm_ref_get(ptr %ld169)
  %cast171 = inttoptr i64 %call170 to ptr
  %call172 = call i64 @axm_vec_len(ptr %cast171)
  %call173 = call i64 @axm_int_from_i64(i64 %call172)
  %ld174 = load ptr, ptr @axm_g_audit_max_events
  %call175 = call i64 @axm_ref_get(ptr %ld174)
  %call176 = call i64 @axm_int_sub(i64 %call173, i64 %call175)
  %ld177 = load ptr, ptr @axm_g_audit_records
  %call178 = call i64 @axm_ref_get(ptr %ld177)
  %cast179 = inttoptr i64 %call178 to ptr
  %call180 = call i64 @axm_vec_len(ptr %cast179)
  %call181 = call i64 @axm_int_from_i64(i64 %call180)
  %call182 = call i64 @axm_int_to_index(i64 %call176)
  %call183 = call i64 @axm_int_to_index(i64 %call181)
  %call184 = call ptr @axm_vec_slice(ptr %cast168, i64 %call182, i64 %call183)
  %cast185 = ptrtoint ptr %call184 to i64
  call void @axm_ref_set(ptr %ld165, i64 %cast185)
  br label %ifend164
else163:
  br label %ifend164
ifend164:
  %ld186 = load ptr, ptr %a1
  %cast187 = ptrtoint ptr %ld186 to i64
  %cast188 = ptrtoint ptr @axm_str_306 to i64
  %cast189 = inttoptr i64 %cast187 to ptr
  %cast190 = inttoptr i64 %cast188 to ptr
  %call191 = call i64 @axm_str_eq(ptr %cast189, ptr %cast190)
  %cmp192 = icmp ne i64 %call191, 0
  br i1 %cmp192, label %then193, label %else194
then193:
  %ld196 = load ptr, ptr @axm_g_audit_failure_count
  %ld197 = load ptr, ptr @axm_g_audit_failure_count
  %call198 = call i64 @axm_ref_get(ptr %ld197)
  %call199 = call i64 @axm_int_from_str(ptr @axm_str_8)
  %call200 = call i64 @axm_int_add(i64 %call198, i64 %call199)
  call void @axm_ref_set(ptr %ld196, i64 %call200)
  %ld201 = load ptr, ptr @axm_g_audit_last_failure
  %ld202 = load ptr, ptr %a147
  %cast203 = ptrtoint ptr %ld202 to i64
  call void @axm_ref_set(ptr %ld201, i64 %cast203)
  %ld204 = load ptr, ptr %a4
  %call205 = call ptr @axm_vec_new(i64 0)
  %cast206 = ptrtoint ptr %ld204 to i64
  call void @axm_vec_push(ptr %call205, i64 %cast206)
  %call207 = call ptr @axm_fmt(ptr @axm_str_307, ptr %call205)
  call void @axm_eprint_str(ptr %call207)
  call void @axm_eprint_str(ptr @axm_str_281)
  br label %ifend195
else194:
  br label %ifend195
ifend195:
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
  %cast5 = ptrtoint ptr @axm_str_216 to i64
  %cast6 = inttoptr i64 %cast4 to ptr
  %cast7 = inttoptr i64 %cast5 to ptr
  %call8 = call i64 @axm_str_eq(ptr %cast6, ptr %cast7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %then11, label %else12
then11:
  store ptr @axm_str_286, ptr %a10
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
  %cast19 = ptrtoint ptr @axm_str_216 to i64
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
  %call31 = call ptr @axm_fmt(ptr @axm_str_308, ptr %call29)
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
  %call37 = call ptr @axm_fmt(ptr @axm_str_309, ptr %call34)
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
  call void @axm_fn_audit_add_record(ptr @axm_str_306, ptr @axm_str_310, ptr %ld11, ptr %ld12, ptr %ld13, i64 %ld14, ptr %ld15, double 0.0, i1 false)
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
  call void @axm_trap_code(ptr @axm_str_17, ptr %ld29)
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
  %cast5 = ptrtoint ptr @axm_str_216 to i64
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
  store ptr @axm_str_216, ptr %a9
  br label %match_end10
match_next25:
  call void @axm_trap_code(ptr @axm_str_17, ptr @axm_str_213)
  unreachable
}


define internal ptr @axm_fn_audit_record_line(ptr %p0) {
entry:
  %a36 = alloca ptr
  %a32 = alloca ptr
  %a28 = alloca ptr
  %a24 = alloca ptr
  %a20 = alloca ptr
  %a16 = alloca ptr
  %a12 = alloca ptr
  %a8 = alloca ptr
  %a4 = alloca ptr
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_fn_json_parse(ptr %ld2)
  store ptr %call3, ptr %a4
  %ld5 = load ptr, ptr %a4
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call7 = call ptr @axm_fn_audit_field(ptr %ld5, i64 %call6, ptr @axm_str_296)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a4
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call11 = call ptr @axm_fn_audit_field(ptr %ld9, i64 %call10, ptr @axm_str_297)
  store ptr %call11, ptr %a12
  %ld13 = load ptr, ptr %a4
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call15 = call ptr @axm_fn_audit_field(ptr %ld13, i64 %call14, ptr @axm_str_299)
  store ptr %call15, ptr %a16
  %ld17 = load ptr, ptr %a4
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call19 = call ptr @axm_fn_audit_field(ptr %ld17, i64 %call18, ptr @axm_str_300)
  store ptr %call19, ptr %a20
  %ld21 = load ptr, ptr %a4
  %call22 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call23 = call ptr @axm_fn_audit_field(ptr %ld21, i64 %call22, ptr @axm_str_301)
  store ptr %call23, ptr %a24
  %ld25 = load ptr, ptr %a4
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call27 = call ptr @axm_fn_audit_field(ptr %ld25, i64 %call26, ptr @axm_str_302)
  store ptr %call27, ptr %a28
  %ld29 = load ptr, ptr %a4
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call31 = call ptr @axm_fn_audit_field(ptr %ld29, i64 %call30, ptr @axm_str_304)
  store ptr %call31, ptr %a32
  %ld33 = load ptr, ptr %a4
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call35 = call ptr @axm_fn_audit_field(ptr %ld33, i64 %call34, ptr @axm_str_305)
  store ptr %call35, ptr %a36
  %ld37 = load ptr, ptr %a8
  %ld38 = load ptr, ptr %a12
  %ld39 = load ptr, ptr %a16
  %ld40 = load ptr, ptr %a28
  %ld41 = load ptr, ptr %a20
  %ld42 = load ptr, ptr %a24
  %ld43 = load ptr, ptr %a32
  %ld44 = load ptr, ptr %a36
  %call45 = call ptr @axm_vec_new(i64 0)
  %cast46 = ptrtoint ptr %ld37 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast46)
  %cast47 = ptrtoint ptr %ld38 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast47)
  %cast48 = ptrtoint ptr %ld39 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast48)
  %cast49 = ptrtoint ptr %ld40 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast49)
  %cast50 = ptrtoint ptr %ld41 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast50)
  %cast51 = ptrtoint ptr %ld42 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast51)
  %cast52 = ptrtoint ptr %ld43 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast52)
  %cast53 = ptrtoint ptr %ld44 to i64
  call void @axm_vec_push(ptr %call45, i64 %cast53)
  %call54 = call ptr @axm_fmt(ptr @axm_str_311, ptr %call45)
  ret ptr %call54
}


define internal ptr @axm_fn_debug_audit_dump(i1 %p0) {
entry:
  %a96 = alloca ptr
  %a87 = alloca i64
  %a85 = alloca ptr
  %a50 = alloca ptr
  %a41 = alloca i64
  %a39 = alloca ptr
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
  %call16 = call i64 @axm_int_from_i64(i64 %call15)
  %ld17 = load ptr, ptr @axm_g_audit_failure_count
  %call18 = call i64 @axm_ref_get(ptr %ld17)
  %ld19 = load ptr, ptr @axm_g_audit_records
  %call20 = call i64 @axm_ref_get(ptr %ld19)
  %cast21 = inttoptr i64 %call20 to ptr
  %call22 = call i64 @axm_vec_len(ptr %cast21)
  %call23 = call i64 @axm_int_from_i64(i64 %call22)
  %call24 = call ptr @axm_vec_new(i64 0)
  %call25 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call25, i64 %call16)
  %call26 = call ptr @axm_sb_finish(ptr %call25)
  %cast27 = ptrtoint ptr %call26 to i64
  call void @axm_vec_push(ptr %call24, i64 %cast27)
  %call28 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call28, i64 %call18)
  %call29 = call ptr @axm_sb_finish(ptr %call28)
  %cast30 = ptrtoint ptr %call29 to i64
  call void @axm_vec_push(ptr %call24, i64 %cast30)
  %call31 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call31, i64 %call23)
  %call32 = call ptr @axm_sb_finish(ptr %call31)
  %cast33 = ptrtoint ptr %call32 to i64
  call void @axm_vec_push(ptr %call24, i64 %cast33)
  %call34 = call ptr @axm_fmt(ptr @axm_str_312, ptr %call24)
  %cast35 = ptrtoint ptr %call34 to i64
  call void @axm_vec_push(ptr %ld13, i64 %cast35)
  %ld36 = load ptr, ptr %a12
  %cast37 = ptrtoint ptr @axm_str_313 to i64
  call void @axm_vec_push(ptr %ld36, i64 %cast37)
  %ld38 = load ptr, ptr %a10
  store ptr %ld38, ptr %a39
  %call40 = call i64 @axm_vec_len(ptr %ld38)
  store i64 0, ptr %a41
  br label %iter_hdr42
iter_hdr42:
  %ld45 = load i64, ptr %a41
  %cmp46 = icmp slt i64 %ld45, %call40
  br i1 %cmp46, label %iter_body43, label %iter_exit44
iter_body43:
  %ld47 = load ptr, ptr %a39
  %call48 = call i64 @axm_vec_at(ptr %ld47, i64 %ld45)
  %cast49 = inttoptr i64 %call48 to ptr
  store ptr %cast49, ptr %a50
  %ld51 = load ptr, ptr %a12
  %ld52 = load ptr, ptr %a50
  %ld53 = load ptr, ptr %a5
  %ld54 = load ptr, ptr %a50
  %cast55 = ptrtoint ptr %ld54 to i64
  %call56 = call i64 @axm_map_at(ptr %ld53, i64 %cast55)
  %cast57 = inttoptr i64 %call56 to ptr
  %call58 = call ptr @axm_vec_new(i64 0)
  %cast59 = ptrtoint ptr %ld52 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast59)
  %cast60 = ptrtoint ptr %cast57 to i64
  call void @axm_vec_push(ptr %call58, i64 %cast60)
  %call61 = call ptr @axm_fmt(ptr @axm_str_314, ptr %call58)
  %cast62 = ptrtoint ptr %call61 to i64
  call void @axm_vec_push(ptr %ld51, i64 %cast62)
  %ld63 = load i64, ptr %a41
  %bin64 = add i64 %ld63, 1
  store i64 %bin64, ptr %a41
  br label %iter_hdr42
iter_exit44:
  %ld65 = load ptr, ptr %a10
  %call66 = call i64 @axm_vec_len(ptr %ld65)
  %call67 = call i64 @axm_int_from_i64(i64 %call66)
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call69 = call i64 @axm_int_eq(i64 %call67, i64 %call68)
  %cmp70 = icmp ne i64 %call69, 0
  br i1 %cmp70, label %then71, label %else72
then71:
  %ld74 = load ptr, ptr %a12
  %cast75 = ptrtoint ptr @axm_str_315 to i64
  call void @axm_vec_push(ptr %ld74, i64 %cast75)
  br label %ifend73
else72:
  br label %ifend73
ifend73:
  %ld76 = load i1, ptr %a1
  br i1 %ld76, label %then77, label %else78
then77:
  %ld80 = load ptr, ptr %a12
  %cast81 = ptrtoint ptr @axm_str_316 to i64
  call void @axm_vec_push(ptr %ld80, i64 %cast81)
  %ld82 = load ptr, ptr @axm_g_audit_records
  %call83 = call i64 @axm_ref_get(ptr %ld82)
  %cast84 = inttoptr i64 %call83 to ptr
  store ptr %cast84, ptr %a85
  %call86 = call i64 @axm_vec_len(ptr %cast84)
  store i64 0, ptr %a87
  br label %iter_hdr88
else78:
  br label %ifend79
ifend79:
  %ld119 = load ptr, ptr %a12
  %call120 = call ptr @axm_str_join(ptr @axm_str_281, ptr %ld119)
  ret ptr %call120
iter_hdr88:
  %ld91 = load i64, ptr %a87
  %cmp92 = icmp slt i64 %ld91, %call86
  br i1 %cmp92, label %iter_body89, label %iter_exit90
iter_body89:
  %ld93 = load ptr, ptr %a85
  %call94 = call i64 @axm_vec_at(ptr %ld93, i64 %ld91)
  %cast95 = inttoptr i64 %call94 to ptr
  store ptr %cast95, ptr %a96
  %ld97 = load ptr, ptr %a12
  %ld98 = load ptr, ptr %a96
  %call99 = call ptr @axm_fn_audit_record_line(ptr %ld98)
  %call100 = call ptr @axm_vec_new(i64 0)
  %cast101 = ptrtoint ptr %call99 to i64
  call void @axm_vec_push(ptr %call100, i64 %cast101)
  %call102 = call ptr @axm_fmt(ptr @axm_str_317, ptr %call100)
  %cast103 = ptrtoint ptr %call102 to i64
  call void @axm_vec_push(ptr %ld97, i64 %cast103)
  %ld104 = load i64, ptr %a87
  %bin105 = add i64 %ld104, 1
  store i64 %bin105, ptr %a87
  br label %iter_hdr88
iter_exit90:
  %ld106 = load ptr, ptr @axm_g_audit_records
  %call107 = call i64 @axm_ref_get(ptr %ld106)
  %cast108 = inttoptr i64 %call107 to ptr
  %call109 = call i64 @axm_vec_len(ptr %cast108)
  %call110 = call i64 @axm_int_from_i64(i64 %call109)
  %call111 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call112 = call i64 @axm_int_eq(i64 %call110, i64 %call111)
  %cmp113 = icmp ne i64 %call112, 0
  br i1 %cmp113, label %then114, label %else115
then114:
  %ld117 = load ptr, ptr %a12
  %cast118 = ptrtoint ptr @axm_str_318 to i64
  call void @axm_vec_push(ptr %ld117, i64 %cast118)
  br label %ifend116
else115:
  br label %ifend116
ifend116:
  br label %ifend79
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
  %cast6 = ptrtoint ptr @axm_str_319 to i64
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
  %cast14 = ptrtoint ptr @axm_str_320 to i64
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
  %cast23 = ptrtoint ptr @axm_str_321 to i64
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
  %cast4 = ptrtoint ptr @axm_str_216 to i64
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


define internal i64 @axm_fn_main() {
entry:
  %a11 = alloca i64
  call void @axm_fn_debug_audit_reset()
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call2 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_322, ptr @axm_str_323, i64 %call1, ptr @axm_str_324)
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_60)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_325, ptr @axm_str_322, ptr @axm_str_323, i64 %call3, ptr @axm_str_324)
  %call4 = call i1 @axm_fn_test_shape()
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_61)
  call void @axm_fn_debug_audit_check_always(i1 %call4, ptr @axm_str_322, ptr @axm_str_326, ptr @axm_str_323, i64 %call5, ptr @axm_str_324)
  call void @axm_fn_debug_audit_watch_end()
  %call6 = call ptr @axm_fn_debug_audit_dump(i1 true)
  call void @axm_print_str(ptr %call6)
  call void @axm_print_str(ptr @axm_str_281)
  call void @axm_fn_debug_audit_save_report(ptr @axm_str_216)
  %call7 = call i64 @axm_fn_debug_audit_failure_count()
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call9 = call i64 @axm_int_eq(i64 %call7, i64 %call8)
  %cmp10 = icmp ne i64 %call9, 0
  br i1 %cmp10, label %then12, label %else13
then12:
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_7)
  store i64 %call15, ptr %a11
  br label %ifend14
else13:
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_8)
  store i64 %call16, ptr %a11
  br label %ifend14
ifend14:
  %ld17 = load i64, ptr %a11
  ret i64 %ld17
}


declare i64 @axm_vec_len(ptr)

declare i64 @axm_int_from_str(ptr)

declare i64 @axm_int_eq(i64, i64)

declare ptr @axm_sb_new()

declare void @axm_sb_add_str(ptr, ptr)

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare void @axm_trap_code(ptr, ptr)

declare i64 @axm_int_to_index(i64)

declare i64 @axm_vec_at(ptr, i64)

declare ptr @axm_vec_new(i64)

declare void @axm_vec_push(ptr, i64)

declare i64 @axm_ref_get(ptr)

declare ptr @axm_fmt(ptr, ptr)

declare void @axm_ref_set(ptr, i64)

declare i64 @axm_str_eq(ptr, ptr)

declare i32 @axm_int_cmp(i64, i64)

declare double @axm_floor_f64(double)

declare i64 @axm_f64_to_i64(double)

declare i64 @axm_int_add(i64, i64)

declare i64 @axm_int_mod(i64, i64)

declare i64 @axm_int_sub(i64, i64)

declare ptr @axm_tuple_new(i64)

declare void @axm_tuple_set(ptr, i64, i64)

declare i64 @axm_int_div(i64, i64)

declare i64 @axm_int_mul(i64, i64)

declare double @axm_int_to_f64(i64)

declare i64 @axm_int_to_fixed(i64, i64, i64)

declare i64 @axm_tuple_get(ptr, i64)

declare ptr @axm_vec_slice(ptr, i64, i64)

declare i64 @axm_int_to_i64(i64)

declare ptr @axm_vec_fill(i64, i64)

declare ptr @axm_range(i64, i64, i64)

declare void @axm_vec_set(ptr, i64, i64)

declare double @axm_exp_f64(double)

declare i32 @axm_cmp_f32_bits(i64, i64)

declare float @llvm.sqrt.f32(float)

declare double @axm_log_f64(double)

declare double @axm_sin_f64(double)

declare double @axm_cos_f64(double)

declare i32 @axm_cmp_f64_bits(i64, i64)

declare double @llvm.sqrt.f64(double)

declare i64 @axm_cuda_launch(i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr)

declare ptr @axm_cuda_probe()

declare i64 @axm_str_starts_with(ptr, ptr)

declare ptr @axm_cuda_error()

declare ptr @axm_resource_text(ptr, i64)

declare i64 @axm_cuda_compile(ptr, ptr)

define internal void @axm_tf_2(ptr %sb, i64 %w) {
entry:
  %cast1 = bitcast i64 %w to double
  %call2 = call ptr @axm_str_f64(double %cast1)
  call void @axm_sb_add_str(ptr %sb, ptr %call2)
  ret void
}


declare ptr @axm_str_f64(double)

declare ptr @axm_str_join(ptr, ptr)

declare ptr @axm_str_concat(ptr, ptr)

declare ptr @axm_opt_some(i64)

declare ptr @axm_parse_int_opt(ptr)

declare ptr @axm_parse_f64_opt(ptr)

declare i32 @axm_chr(i64)

declare i64 @axm_ord(i32)

declare i64 @axm_opt_is_some(ptr)

declare i64 @axm_opt_get(ptr)

declare ptr @axm_str_chars(ptr)

declare ptr @axm_ref_new(i64)

define internal void @axm_tf_3(ptr %sb, i64 %w) {
entry:
  %cast1 = trunc i64 %w to i32
  call void @axm_sb_add_char(ptr %sb, i32 %cast1)
  ret void
}


declare void @axm_sb_add_char(ptr, i32)

declare i32 @axm_str_at(ptr, i64)

define internal i64 @axm_tc_4(ptr %clos, i64 %a, i64 %b) {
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

declare void @axm_map_set(ptr, i64, i64)

declare i64 @axm_now_ms()

declare i64 @axm_str_len(ptr)

declare ptr @axm_str_slice(ptr, i64, i64)

declare void @axm_eprint_str(ptr)

declare ptr @axm_map_keys(ptr)

declare i64 @axm_map_at(ptr, i64)

declare void @axm_write_file(ptr, ptr)

declare void @axm_print_str(ptr)

define dso_local i32 @main() {
entry:
  %a39 = alloca ptr
  %a34 = alloca ptr
  %a21 = alloca ptr
  %a16 = alloca ptr
  %a11 = alloca ptr
  %a9 = alloca ptr
  %a7 = alloca ptr
  %a5 = alloca ptr
  %cast1 = ptrtoint ptr @axm_str_19 to i64
  %call2 = call ptr @axm_ref_new(i64 %cast1)
  store ptr %call2, ptr @axm_g_tensor_backend_mode
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call4 = call ptr @axm_ref_new(i64 %call3)
  store ptr %call4, ptr @axm_g_cuda_module_handle
  store ptr null, ptr %a5
  %ld6 = load ptr, ptr %a5
  store ptr %ld6, ptr @axm_g_json_none_int
  store ptr null, ptr %a7
  %ld8 = load ptr, ptr %a7
  store ptr %ld8, ptr @axm_g_json_none_str
  store ptr null, ptr %a9
  %ld10 = load ptr, ptr %a9
  store ptr %ld10, ptr @axm_g_json_none_f64
  store ptr null, ptr %a11
  %ld12 = load ptr, ptr %a11
  store ptr %ld12, ptr @axm_g_json_none_bool
  store ptr @axm_str_327, ptr @axm_g_json_hex_digits
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_328)
  store i64 %call13, ptr @axm_g_audit_max_value_len
  %call14 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_4)
  %call15 = call ptr @axm_map_new(ptr %call14)
  store ptr %call15, ptr %a16
  %ld17 = load ptr, ptr %a16
  %cast18 = ptrtoint ptr %ld17 to i64
  %call19 = call ptr @axm_ref_new(i64 %cast18)
  store ptr %call19, ptr @axm_g_audit_captures
  %call20 = call ptr @axm_vec_new(i64 0)
  store ptr %call20, ptr %a21
  %ld22 = load ptr, ptr %a21
  %cast23 = ptrtoint ptr %ld22 to i64
  %call24 = call ptr @axm_ref_new(i64 %cast23)
  store ptr %call24, ptr @axm_g_audit_records
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_7)
  %call26 = call ptr @axm_ref_new(i64 %call25)
  store ptr %call26, ptr @axm_g_audit_failure_count
  %cast27 = ptrtoint ptr @axm_str_216 to i64
  %call28 = call ptr @axm_ref_new(i64 %cast27)
  store ptr %call28, ptr @axm_g_audit_last_failure
  %call29 = call i64 @axm_int_from_str(ptr @axm_str_157)
  %call30 = call ptr @axm_ref_new(i64 %call29)
  store ptr %call30, ptr @axm_g_audit_max_events
  %cast31 = zext i1 false to i64
  %call32 = call ptr @axm_ref_new(i64 %cast31)
  store ptr %call32, ptr @axm_g_audit_throw_on_failure
  %call33 = call ptr @axm_vec_new(i64 0)
  store ptr %call33, ptr %a34
  %ld35 = load ptr, ptr %a34
  %cast36 = ptrtoint ptr %ld35 to i64
  %call37 = call ptr @axm_ref_new(i64 %cast36)
  store ptr %call37, ptr @axm_g_audit_watch_stack
  %call38 = call ptr @axm_vec_new(i64 0)
  store ptr %call38, ptr %a39
  %ld40 = load ptr, ptr %a39
  %cast41 = ptrtoint ptr %ld40 to i64
  %call42 = call ptr @axm_ref_new(i64 %cast41)
  store ptr %call42, ptr @axm_g_audit_scope_captures
  %call43 = call i64 @axm_fn_main()
  %call44 = call i64 @axm_int_to_i64(i64 %call43)
  %cast45 = trunc i64 %call44 to i32
  ret i32 %cast45
}

