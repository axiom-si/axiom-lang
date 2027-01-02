; AXIOM annotations: {"ok":true,"count":38,"annotations":[{"name":"audit_setup","targetKind":"function","targetName":"audit_selfcheck_setup","parentName":"","arguments":[],"sourceFile":"debug_audit_selfcheck.axm","line":4,"column":1,"expression":"[@audit_setup]","paramCount":0,"returnType":"Unit"},{"name":"audit_teardown","targetKind":"function","targetName":"audit_selfcheck_teardown","parentName":"","arguments":[],"sourceFile":"debug_audit_selfcheck.axm","line":8,"column":1,"expression":"[@audit_teardown]","paramCount":0,"returnType":"Unit"},{"name":"test","targetKind":"function","targetName":"audit_test_check_pass","parentName":"","arguments":["check passes in DEBUG build"],"sourceFile":"debug_audit_selfcheck.axm","line":12,"column":1,"expression":"[@test \"check passes in DEBUG build\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"audit_test_equal_pass","parentName":"","arguments":["are_equal succeeds on matching strings"],"sourceFile":"debug_audit_selfcheck.axm","line":17,"column":1,"expression":"[@test \"are_equal succeeds on matching strings\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"audit_test_capture_watch","parentName":"","arguments":["capture stores expression text and watch records scope"],"sourceFile":"debug_audit_selfcheck.axm","line":21,"column":1,"expression":"[@test \"capture stores expression text and watch records scope\"]","paramCount":0,"returnType":"Bool"},{"name":"test","targetKind":"function","targetName":"audit_test_skipped","parentName":"","arguments":["skipped failing test"],"sourceFile":"debug_audit_selfcheck.axm","line":30,"column":1,"expression":"[@test \"skipped failing test\"]","paramCount":0,"returnType":"Bool"},{"name":"audit_skip","targetKind":"function","targetName":"audit_test_skipped","parentName":"","arguments":["demonstration of @audit_skip"],"sourceFile":"debug_audit_selfcheck.axm","line":31,"column":1,"expression":"[@audit_skip \"demonstration of @audit_skip\"]","paramCount":0,"returnType":"Bool"},{"name":"caller_arg","targetKind":"parameter","targetName":"name","parentName":"debug_audit_capture","arguments":["value"],"sourceFile":"audit_capture.axm","line":10,"column":40,"expression":"[@caller_arg \"value\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_capture","arguments":[],"sourceFile":"audit_capture.axm","line":10,"column":73,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_capture","arguments":[],"sourceFile":"audit_capture.axm","line":11,"column":29,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_capture","arguments":[],"sourceFile":"audit_capture.axm","line":11,"column":55,"expression":"[@caller_member]"},{"name":"conditional","targetKind":"function","targetName":"debug_audit_check","parentName":"","arguments":["DEBUG"],"sourceFile":"audit_capture.axm","line":37,"column":1,"expression":"[@conditional \"DEBUG\"]","paramCount":5,"returnType":"Unit"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_check","arguments":["flag"],"sourceFile":"audit_capture.axm","line":38,"column":38,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_check","arguments":[],"sourceFile":"audit_capture.axm","line":38,"column":70,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_check","arguments":[],"sourceFile":"audit_capture.axm","line":39,"column":27,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_check","arguments":[],"sourceFile":"audit_capture.axm","line":39,"column":53,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_check_always","arguments":["flag"],"sourceFile":"audit_capture.axm","line":45,"column":55,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"audit_capture.axm","line":46,"column":34,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"audit_capture.axm","line":46,"column":66,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_check_always","arguments":[],"sourceFile":"audit_capture.axm","line":47,"column":34,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_test","arguments":["flag"],"sourceFile":"audit_capture.axm","line":53,"column":37,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_test","arguments":[],"sourceFile":"audit_capture.axm","line":53,"column":69,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_test","arguments":[],"sourceFile":"audit_capture.axm","line":54,"column":26,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_test","arguments":[],"sourceFile":"audit_capture.axm","line":54,"column":52,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_require","arguments":["flag"],"sourceFile":"audit_capture.axm","line":59,"column":40,"expression":"[@caller_arg \"flag\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_require","arguments":[],"sourceFile":"audit_capture.axm","line":59,"column":72,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_require","arguments":[],"sourceFile":"audit_capture.axm","line":60,"column":29,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_require","arguments":[],"sourceFile":"audit_capture.axm","line":60,"column":55,"expression":"[@caller_member]"},{"name":"caller_arg","targetKind":"parameter","targetName":"expr","parentName":"debug_audit_are_equal","arguments":["actual"],"sourceFile":"audit_capture.axm","line":65,"column":58,"expression":"[@caller_arg \"actual\"]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"audit_capture.axm","line":66,"column":31,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"audit_capture.axm","line":66,"column":63,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_are_equal","arguments":[],"sourceFile":"audit_capture.axm","line":67,"column":31,"expression":"[@caller_member]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"audit_capture.axm","line":75,"column":43,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"audit_capture.axm","line":76,"column":33,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_watch_begin","arguments":[],"sourceFile":"audit_capture.axm","line":76,"column":59,"expression":"[@caller_member]"},{"name":"caller_file","targetKind":"parameter","targetName":"sourceFile","parentName":"debug_audit_mark","arguments":[],"sourceFile":"audit_capture.axm","line":102,"column":48,"expression":"[@caller_file]"},{"name":"caller_line","targetKind":"parameter","targetName":"line","parentName":"debug_audit_mark","arguments":[],"sourceFile":"audit_capture.axm","line":103,"column":26,"expression":"[@caller_line]"},{"name":"caller_member","targetKind":"parameter","targetName":"member","parentName":"debug_audit_mark","arguments":[],"sourceFile":"audit_capture.axm","line":103,"column":52,"expression":"[@caller_member]"}]}
; ModuleID = 'debug_audit_selfcheck'
source_filename = "debug_audit_selfcheck.axm"
target triple = "x86_64-pc-windows-msvc"

@axm_str_1 = internal unnamed_addr constant [5 x i8] c"true\00"
@axm_str_2 = internal unnamed_addr constant [6 x i8] c"false\00"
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
@axm_str_3 = internal unnamed_addr constant [6 x i8] c"suite\00"
@axm_str_4 = internal unnamed_addr constant [22 x i8] c"debug_audit_selfcheck\00"
@axm_str_5 = internal unnamed_addr constant [26 x i8] c"debug_audit_selfcheck.axm\00"
@axm_str_6 = internal unnamed_addr constant [2 x i8] c"6\00"
@axm_str_7 = internal unnamed_addr constant [22 x i8] c"audit_selfcheck_setup\00"
@axm_str_8 = internal unnamed_addr constant [5 x i8] c"done\00"
@axm_str_9 = internal unnamed_addr constant [3 x i8] c"10\00"
@axm_str_10 = internal unnamed_addr constant [25 x i8] c"audit_selfcheck_teardown\00"
@axm_str_11 = internal unnamed_addr constant [2 x i8] c"2\00"
@axm_str_12 = internal unnamed_addr constant [2 x i8] c"1\00"
@axm_str_13 = internal unnamed_addr constant [8 x i8] c"(> 2 1)\00"
@axm_str_14 = internal unnamed_addr constant [3 x i8] c"14\00"
@axm_str_15 = internal unnamed_addr constant [22 x i8] c"audit_test_check_pass\00"
@axm_str_16 = internal unnamed_addr constant [4 x i8] c"abc\00"
@axm_str_17 = internal unnamed_addr constant [6 x i8] c"\22abc\22\00"
@axm_str_18 = internal unnamed_addr constant [3 x i8] c"19\00"
@axm_str_19 = internal unnamed_addr constant [22 x i8] c"audit_test_equal_pass\00"
@axm_str_20 = internal unnamed_addr constant [3 x i8] c"42\00"
@axm_str_21 = internal unnamed_addr constant [12 x i8] c"(str value)\00"
@axm_str_22 = internal unnamed_addr constant [3 x i8] c"24\00"
@axm_str_23 = internal unnamed_addr constant [25 x i8] c"audit_test_capture_watch\00"
@axm_str_24 = internal unnamed_addr constant [14 x i8] c"capture_phase\00"
@axm_str_25 = internal unnamed_addr constant [3 x i8] c"25\00"
@axm_str_26 = internal unnamed_addr constant [5 x i8] c"step\00"
@axm_str_27 = internal unnamed_addr constant [3 x i8] c"26\00"
@axm_str_28 = internal unnamed_addr constant [5 x i8] c"\2242\22\00"
@axm_str_29 = internal unnamed_addr constant [5 x i8] c"null\00"
@axm_str_30 = internal unnamed_addr constant [2 x i8] c"[\00"
@axm_str_31 = internal unnamed_addr constant [2 x i8] c",\00"
@axm_str_32 = internal unnamed_addr constant [2 x i8] c"]\00"
@axm_str_33 = internal unnamed_addr constant [2 x i8] c"0\00"
@axm_str_34 = internal unnamed_addr constant [2 x i8] c"{\00"
@axm_str_35 = internal unnamed_addr constant [2 x i8] c"}\00"
@axm_str_36 = internal unnamed_addr constant [2 x i8] c":\00"
@axm_str_37 = internal unnamed_addr constant [39 x i8] c"json_object: key/value length mismatch\00"
@axm_str_38 = internal unnamed_addr constant [6 x i8] c"E2017\00"
@axm_str_39 = internal unnamed_addr constant [7 x i8] c"string\00"
@axm_str_40 = internal unnamed_addr constant [7 x i8] c"number\00"
@axm_str_41 = internal unnamed_addr constant [5 x i8] c"bool\00"
@axm_str_42 = internal unnamed_addr constant [3 x i8] c"45\00"
@axm_str_43 = internal unnamed_addr constant [3 x i8] c"46\00"
@axm_str_44 = internal unnamed_addr constant [4 x i8] c"101\00"
@axm_str_45 = internal unnamed_addr constant [3 x i8] c"69\00"
@axm_str_46 = internal unnamed_addr constant [3 x i8] c"43\00"
@axm_str_47 = internal unnamed_addr constant [29 x i8] c"json: invalid number literal\00"
@axm_str_48 = internal unnamed_addr constant [25 x i8] c"match: no clause matched\00"
@axm_str_49 = internal unnamed_addr constant [6 x i8] c"E1007\00"
@axm_str_50 = internal unnamed_addr constant [3 x i8] c"91\00"
@axm_str_51 = internal unnamed_addr constant [6 x i8] c"array\00"
@axm_str_52 = internal unnamed_addr constant [1 x i8] c"\00"
@axm_str_53 = internal unnamed_addr constant [3 x i8] c"93\00"
@axm_str_54 = internal unnamed_addr constant [25 x i8] c"json: unterminated array\00"
@axm_str_55 = internal unnamed_addr constant [3 x i8] c"44\00"
@axm_str_56 = internal unnamed_addr constant [35 x i8] c"json: expected ',' or ']' in array\00"
@axm_str_57 = internal unnamed_addr constant [4 x i8] c"123\00"
@axm_str_58 = internal unnamed_addr constant [7 x i8] c"object\00"
@axm_str_59 = internal unnamed_addr constant [4 x i8] c"125\00"
@axm_str_60 = internal unnamed_addr constant [3 x i8] c"58\00"
@axm_str_61 = internal unnamed_addr constant [26 x i8] c"json: unterminated object\00"
@axm_str_62 = internal unnamed_addr constant [36 x i8] c"json: expected ',' or '}' in object\00"
@axm_str_63 = internal unnamed_addr constant [37 x i8] c"json: invalid literal, expected '{}'\00"
@axm_str_64 = internal unnamed_addr constant [30 x i8] c"json: unexpected end of input\00"
@axm_str_65 = internal unnamed_addr constant [3 x i8] c"34\00"
@axm_str_66 = internal unnamed_addr constant [4 x i8] c"116\00"
@axm_str_67 = internal unnamed_addr constant [4 x i8] c"102\00"
@axm_str_68 = internal unnamed_addr constant [4 x i8] c"110\00"
@axm_str_69 = internal unnamed_addr constant [27 x i8] c"json: unexpected character\00"
@axm_str_70 = internal unnamed_addr constant [3 x i8] c"-1\00"
@axm_str_71 = internal unnamed_addr constant [43 x i8] c"json: trailing characters after root value\00"
@axm_str_72 = internal unnamed_addr constant [3 x i8] c"32\00"
@axm_str_73 = internal unnamed_addr constant [2 x i8] c"9\00"
@axm_str_74 = internal unnamed_addr constant [3 x i8] c"13\00"
@axm_str_75 = internal unnamed_addr constant [3 x i8] c"48\00"
@axm_str_76 = internal unnamed_addr constant [3 x i8] c"57\00"
@axm_str_77 = internal unnamed_addr constant [20 x i8] c"json: expected '{}'\00"
@axm_str_78 = internal unnamed_addr constant [3 x i8] c"65\00"
@axm_str_79 = internal unnamed_addr constant [3 x i8] c"70\00"
@axm_str_80 = internal unnamed_addr constant [3 x i8] c"55\00"
@axm_str_81 = internal unnamed_addr constant [3 x i8] c"97\00"
@axm_str_82 = internal unnamed_addr constant [3 x i8] c"87\00"
@axm_str_83 = internal unnamed_addr constant [37 x i8] c"json: invalid hex digit in \5Cu escape\00"
@axm_str_84 = internal unnamed_addr constant [2 x i8] c"4\00"
@axm_str_85 = internal unnamed_addr constant [26 x i8] c"json: truncated \5Cu escape\00"
@axm_str_86 = internal unnamed_addr constant [3 x i8] c"16\00"
@axm_str_87 = internal unnamed_addr constant [2 x i8] c"\22\00"
@axm_str_88 = internal unnamed_addr constant [3 x i8] c"92\00"
@axm_str_89 = internal unnamed_addr constant [2 x i8] c"\5C\00"
@axm_str_90 = internal unnamed_addr constant [3 x i8] c"47\00"
@axm_str_91 = internal unnamed_addr constant [2 x i8] c"/\00"
@axm_str_92 = internal unnamed_addr constant [3 x i8] c"98\00"
@axm_str_93 = internal unnamed_addr constant [2 x i8] c"8\00"
@axm_str_94 = internal unnamed_addr constant [3 x i8] c"12\00"
@axm_str_95 = internal unnamed_addr constant [4 x i8] c"114\00"
@axm_str_96 = internal unnamed_addr constant [26 x i8] c"json: unterminated escape\00"
@axm_str_97 = internal unnamed_addr constant [4 x i8] c"117\00"
@axm_str_98 = internal unnamed_addr constant [6 x i8] c"55296\00"
@axm_str_99 = internal unnamed_addr constant [6 x i8] c"56319\00"
@axm_str_100 = internal unnamed_addr constant [6 x i8] c"56320\00"
@axm_str_101 = internal unnamed_addr constant [6 x i8] c"57343\00"
@axm_str_102 = internal unnamed_addr constant [6 x i8] c"65536\00"
@axm_str_103 = internal unnamed_addr constant [5 x i8] c"1024\00"
@axm_str_104 = internal unnamed_addr constant [28 x i8] c"json: invalid low surrogate\00"
@axm_str_105 = internal unnamed_addr constant [31 x i8] c"json: unexpected low surrogate\00"
@axm_str_106 = internal unnamed_addr constant [31 x i8] c"json: invalid escape character\00"
@axm_str_107 = internal unnamed_addr constant [26 x i8] c"json: unterminated string\00"
@axm_str_108 = internal unnamed_addr constant [44 x i8] c"json: unescaped control character in string\00"
@axm_str_109 = internal unnamed_addr constant [3 x i8] c"\5C\22\00"
@axm_str_110 = internal unnamed_addr constant [3 x i8] c"\5C\5C\00"
@axm_str_111 = internal unnamed_addr constant [3 x i8] c"\5Cb\00"
@axm_str_112 = internal unnamed_addr constant [3 x i8] c"\5Cf\00"
@axm_str_113 = internal unnamed_addr constant [3 x i8] c"\5Cn\00"
@axm_str_114 = internal unnamed_addr constant [3 x i8] c"\5Cr\00"
@axm_str_115 = internal unnamed_addr constant [3 x i8] c"\5Ct\00"
@axm_str_116 = internal unnamed_addr constant [3 x i8] c"\5Cu\00"
@axm_str_117 = internal unnamed_addr constant [3 x i8] c"  \00"
@axm_str_118 = internal unnamed_addr constant [3 x i8] c"{}\00"
@axm_str_119 = internal unnamed_addr constant [3 x i8] c"[]\00"
@axm_str_120 = internal unnamed_addr constant [3 x i8] c"{\0A\00"
@axm_str_121 = internal unnamed_addr constant [3 x i8] c"[\0A\00"
@axm_str_122 = internal unnamed_addr constant [3 x i8] c",\0A\00"
@axm_str_123 = internal unnamed_addr constant [2 x i8] c"\0A\00"
@axm_str_124 = internal unnamed_addr constant [3 x i8] c": \00"
@axm_str_125 = internal unnamed_addr constant [8 x i8] c"Capture\00"
@axm_str_126 = internal unnamed_addr constant [6 x i8] c"debug\00"
@axm_str_127 = internal unnamed_addr constant [24 x i8] c"captured {} variable(s)\00"
@axm_str_128 = internal unnamed_addr constant [10 x i8] c"<unknown>\00"
@axm_str_129 = internal unnamed_addr constant [44 x i8] c"audit_snapshot: keys/values length mismatch\00"
@axm_str_130 = internal unnamed_addr constant [35 x i8] c"expected '{}' but actually is '{}'\00"
@axm_str_131 = internal unnamed_addr constant [6 x i8] c"Scope\00"
@axm_str_132 = internal unnamed_addr constant [18 x i8] c"scope {} finished\00"
@axm_str_133 = internal unnamed_addr constant [8 x i8] c"{} = {}\00"
@axm_str_134 = internal unnamed_addr constant [5 x i8] c"Mark\00"
@axm_str_135 = internal unnamed_addr constant [4 x i8] c"inf\00"
@axm_str_136 = internal unnamed_addr constant [4 x i8] c"...\00"
@axm_str_137 = internal unnamed_addr constant [5 x i8] c"time\00"
@axm_str_138 = internal unnamed_addr constant [5 x i8] c"kind\00"
@axm_str_139 = internal unnamed_addr constant [6 x i8] c"level\00"
@axm_str_140 = internal unnamed_addr constant [11 x i8] c"expression\00"
@axm_str_141 = internal unnamed_addr constant [8 x i8] c"message\00"
@axm_str_142 = internal unnamed_addr constant [11 x i8] c"sourceFile\00"
@axm_str_143 = internal unnamed_addr constant [5 x i8] c"line\00"
@axm_str_144 = internal unnamed_addr constant [7 x i8] c"member\00"
@axm_str_145 = internal unnamed_addr constant [9 x i8] c"threadId\00"
@axm_str_146 = internal unnamed_addr constant [10 x i8] c"elapsedMs\00"
@axm_str_147 = internal unnamed_addr constant [10 x i8] c"succeeded\00"
@axm_str_148 = internal unnamed_addr constant [10 x i8] c"Assertion\00"
@axm_str_149 = internal unnamed_addr constant [11 x i8] c"[audit] {}\00"
@axm_str_150 = internal unnamed_addr constant [21 x i8] c"Assertion failed: {}\00"
@axm_str_151 = internal unnamed_addr constant [8 x i8] c"{} ({})\00"
@axm_str_152 = internal unnamed_addr constant [4 x i8] c"wrn\00"
@axm_str_153 = internal unnamed_addr constant [41 x i8] c"[{}] [{}] {} ({}) @ {}:{} {}ms status={}\00"
@axm_str_154 = internal unnamed_addr constant [55 x i8] c"DebugAudit: {} capture(s), {} failure(s), {} record(s)\00"
@axm_str_155 = internal unnamed_addr constant [32 x i8] c"--- Captures (Name | Value) ---\00"
@axm_str_156 = internal unnamed_addr constant [10 x i8] c"  {} | {}\00"
@axm_str_157 = internal unnamed_addr constant [16 x i8] c"  <no captures>\00"
@axm_str_158 = internal unnamed_addr constant [82 x i8] c"--- Records (Time | Kind | Level | Message | Location | Elapsed(ms) | Status) ---\00"
@axm_str_159 = internal unnamed_addr constant [5 x i8] c"  {}\00"
@axm_str_160 = internal unnamed_addr constant [15 x i8] c"  <no records>\00"
@axm_str_161 = internal unnamed_addr constant [9 x i8] c"captures\00"
@axm_str_162 = internal unnamed_addr constant [13 x i8] c"failureCount\00"
@axm_str_163 = internal unnamed_addr constant [8 x i8] c"records\00"
@axm_str_164 = internal unnamed_addr constant [28 x i8] c"check passes in DEBUG build\00"
@axm_str_165 = internal unnamed_addr constant [23 x i8] c"__axc_audit_runner.axm\00"
@axm_str_166 = internal unnamed_addr constant [2 x i8] c"5\00"
@axm_str_167 = internal unnamed_addr constant [5 x i8] c"main\00"
@axm_str_168 = internal unnamed_addr constant [5 x i8] c"test\00"
@axm_str_169 = internal unnamed_addr constant [24 x i8] c"(audit_test_check_pass)\00"
@axm_str_170 = internal unnamed_addr constant [2 x i8] c"7\00"
@axm_str_171 = internal unnamed_addr constant [39 x i8] c"are_equal succeeds on matching strings\00"
@axm_str_172 = internal unnamed_addr constant [24 x i8] c"(audit_test_equal_pass)\00"
@axm_str_173 = internal unnamed_addr constant [3 x i8] c"11\00"
@axm_str_174 = internal unnamed_addr constant [55 x i8] c"capture stores expression text and watch records scope\00"
@axm_str_175 = internal unnamed_addr constant [27 x i8] c"(audit_test_capture_watch)\00"
@axm_str_176 = internal unnamed_addr constant [3 x i8] c"15\00"
@axm_str_177 = internal unnamed_addr constant [45 x i8] c"G:/axiom-lang/.axc-tmp/audit_min/report.json\00"
@axm_str_178 = internal unnamed_addr constant [17 x i8] c"0123456789abcdef\00"
@axm_str_179 = internal unnamed_addr constant [4 x i8] c"512\00"
@axm_str_180 = internal unnamed_addr constant [4 x i8] c"256\00"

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

define internal void @axm_fn_audit_selfcheck_setup() {
entry:
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_3, ptr @axm_str_4, ptr @axm_str_5, i64 %call1, ptr @axm_str_7)
  ret void
}


define internal void @axm_fn_audit_selfcheck_teardown() {
entry:
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_3, ptr @axm_str_8, ptr @axm_str_5, i64 %call1, ptr @axm_str_10)
  ret void
}


define internal i1 @axm_fn_audit_test_check_pass() {
entry:
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_11)
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call3 = call i32 @axm_int_cmp(i64 %call1, i64 %call2)
  %cmp4 = icmp eq i32 %call3, 2
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_14)
  call void @axm_fn_debug_audit_check(i1 %cmp4, ptr @axm_str_13, ptr @axm_str_5, i64 %call5, ptr @axm_str_15)
  ret i1 true
}


define internal i1 @axm_fn_audit_test_equal_pass() {
entry:
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_18)
  %call2 = call i1 @axm_fn_debug_audit_are_equal(ptr @axm_str_16, ptr @axm_str_16, ptr @axm_str_17, ptr @axm_str_5, i64 %call1, ptr @axm_str_19)
  ret i1 %call2
}


define internal i1 @axm_fn_audit_test_capture_watch() {
entry:
  %a2 = alloca i64
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_20)
  store i64 %call1, ptr %a2
  %ld3 = load i64, ptr %a2
  %call4 = call ptr @axm_sb_new()
  call void @axm_tf_1(ptr %call4, i64 %ld3)
  %call5 = call ptr @axm_sb_finish(ptr %call4)
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_22)
  call void @axm_fn_debug_audit_capture(ptr %call5, ptr @axm_str_21, ptr @axm_str_5, i64 %call6, ptr @axm_str_23)
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_25)
  %call8 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_24, ptr @axm_str_5, i64 %call7, ptr @axm_str_23)
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_27)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_26, ptr @axm_str_8, ptr @axm_str_5, i64 %call9, ptr @axm_str_23)
  call void @axm_fn_debug_audit_watch_end()
  %call10 = call ptr @axm_fn_debug_audit_captures()
  %cast11 = ptrtoint ptr @axm_str_21 to i64
  %call12 = call i64 @axm_map_at(ptr %call10, i64 %cast11)
  %cast13 = inttoptr i64 %call12 to ptr
  %cast14 = ptrtoint ptr %cast13 to i64
  %cast15 = ptrtoint ptr @axm_str_28 to i64
  %cast16 = inttoptr i64 %cast14 to ptr
  %cast17 = inttoptr i64 %cast15 to ptr
  %call18 = call i64 @axm_str_eq(ptr %cast16, ptr %cast17)
  %cmp19 = icmp ne i64 %call18, 0
  ret i1 %cmp19
}


define internal i1 @axm_fn_audit_test_skipped() {
entry:
  ret i1 false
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
  ret ptr @axm_str_29
}


define internal ptr @axm_fn_json_array(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call ptr @axm_str_join(ptr @axm_str_31, ptr %ld2)
  %call4 = call ptr @axm_str_concat(ptr @axm_str_30, ptr %call3)
  %call5 = call ptr @axm_str_concat(ptr %call4, ptr @axm_str_32)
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
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_33)
  store i64 %call17, ptr %a18
  br label %loop_header19
else13:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_37)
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
  %call31 = call ptr @axm_str_join(ptr @axm_str_31, ptr %ld30)
  %call32 = call ptr @axm_str_concat(ptr @axm_str_34, ptr %call31)
  %call33 = call ptr @axm_str_concat(ptr %call32, ptr @axm_str_35)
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
  %call46 = call ptr @axm_str_concat(ptr @axm_str_36, ptr %cast45)
  %call47 = call ptr @axm_str_concat(ptr %call40, ptr %call46)
  %cast48 = ptrtoint ptr %call47 to i64
  call void @axm_vec_push(ptr %ld34, i64 %cast48)
  %ld49 = load i64, ptr %a18
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call22 = call i64 @axm_int_to_index(i64 %call21)
  %call23 = call i64 @axm_tuple_get(ptr %ld20, i64 0)
  %cast24 = inttoptr i64 %call23 to ptr
  %cast25 = ptrtoint ptr %cast24 to i64
  call void @axm_vec_push(ptr %ld19, i64 %cast25)
  %ld26 = load ptr, ptr %a5
  %ld27 = load ptr, ptr %a18
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %call44 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %cast7 = ptrtoint ptr @axm_str_39 to i64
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
  %cast7 = ptrtoint ptr @axm_str_40 to i64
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
  %cast7 = ptrtoint ptr @axm_str_40 to i64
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
  %cast7 = ptrtoint ptr @axm_str_41 to i64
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
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_42)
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
  %call38 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call67 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call68 = call i64 @axm_int_add(i64 %call66, i64 %call67)
  call void @axm_ref_set(ptr %ld64, i64 %call68)
  %ld69 = load i1, ptr %a40
  %ld70 = load i1, ptr %a41
  store i1 %ld69, ptr %a40
  store i1 %ld70, ptr %a41
  br label %loop_header42
else62:
  %ld73 = load i64, ptr %a58
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_43)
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
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call93 = call i64 @axm_int_add(i64 %call91, i64 %call92)
  call void @axm_ref_set(ptr %ld89, i64 %call93)
  %ld94 = load i1, ptr %a41
  store i1 true, ptr %a40
  store i1 %ld94, ptr %a41
  br label %loop_header42
else87:
  %ld99 = load i64, ptr %a58
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_44)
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
  %call106 = call i64 @axm_int_from_str(ptr @axm_str_45)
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
  %call121 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call140 = call i64 @axm_int_from_str(ptr @axm_str_46)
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
  %call154 = call i64 @axm_int_from_str(ptr @axm_str_42)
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
  %call168 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call194 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %call203 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call215 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %call226 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call227 = call i64 @axm_int_to_index(i64 %call226)
  %call228 = call i64 @axm_vec_at(ptr %ld225, i64 %call227)
  %cast229 = trunc i64 %call228 to i32
  %call230 = call i64 @axm_int_from_str(ptr @axm_str_42)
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
  %call241 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call242 = call i32 @axm_int_cmp(i64 %call240, i64 %call241)
  %cmp243 = icmp eq i32 %call242, 2
  br i1 %cmp243, label %logic_next244, label %logic_short245
logic_short237:
  store i1 false, ptr %a223
  br label %logic_end224
logic_next244:
  %ld246 = load ptr, ptr %a179
  %call247 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_47)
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
  %call277 = call i64 @axm_fn_json_append(ptr %ld273, ptr @axm_str_40, ptr %ld274, ptr %ld275, i64 %ld276)
  store i64 %call277, ptr %a263
  br label %match_end264
match_next269:
  %ld278 = load ptr, ptr %a262
  %call279 = call i64 @axm_opt_is_some(ptr %ld278)
  %cmp280 = icmp eq i64 %call279, 0
  br i1 %cmp280, label %match_case281, label %match_next282
match_case281:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_47)
  unreachable
match_next282:
  call void @axm_trap_code(ptr @axm_str_49, ptr @axm_str_48)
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_50)
  %call11 = call i64 @axm_int_to_index(i64 %call10)
  %call12 = call i32 @axm_chr(i64 %call11)
  call void @axm_fn_json_expect(ptr %ld7, i64 %ld8, ptr %ld9, i32 %call12)
  %ld13 = load ptr, ptr %a4
  %ld14 = load ptr, ptr %a6
  %ld15 = load i64, ptr %a5
  %call16 = call i64 @axm_fn_json_append(ptr %ld13, ptr @axm_str_51, ptr @axm_str_52, ptr %ld14, i64 %ld15)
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
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_53)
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
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call59 = call i64 @axm_fn_json_parse_value(ptr %ld54, i64 %ld55, ptr %ld56, ptr %ld57, i64 %ld58, ptr @axm_str_52)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_54)
  unreachable
else71:
  %ld73 = load ptr, ptr %a1
  %ld74 = load ptr, ptr %a3
  %call75 = call i64 @axm_ref_get(ptr %ld74)
  %call76 = call i64 @axm_int_to_index(i64 %call75)
  %call77 = call i64 @axm_vec_at(ptr %ld73, i64 %call76)
  %cast78 = trunc i64 %call77 to i32
  %call79 = call i64 @axm_int_from_str(ptr @axm_str_55)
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
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_53)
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
  %call113 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call114 = call i64 @axm_int_add(i64 %call112, i64 %call113)
  call void @axm_ref_set(ptr %ld110, i64 %call114)
  %ld115 = load i64, ptr %a17
  store i64 %ld115, ptr %a106
  br label %ifend109
else108:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_56)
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
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_57)
  %call11 = call i64 @axm_int_to_index(i64 %call10)
  %call12 = call i32 @axm_chr(i64 %call11)
  call void @axm_fn_json_expect(ptr %ld7, i64 %ld8, ptr %ld9, i32 %call12)
  %ld13 = load ptr, ptr %a4
  %ld14 = load ptr, ptr %a6
  %ld15 = load i64, ptr %a5
  %call16 = call i64 @axm_fn_json_append(ptr %ld13, ptr @axm_str_58, ptr @axm_str_52, ptr %ld14, i64 %ld15)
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
  %call36 = call i64 @axm_int_from_str(ptr @axm_str_59)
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
  %call50 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_60)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_61)
  unreachable
else83:
  %ld85 = load ptr, ptr %a1
  %ld86 = load ptr, ptr %a3
  %call87 = call i64 @axm_ref_get(ptr %ld86)
  %call88 = call i64 @axm_int_to_index(i64 %call87)
  %call89 = call i64 @axm_vec_at(ptr %ld85, i64 %call88)
  %cast90 = trunc i64 %call89 to i32
  %call91 = call i64 @axm_int_from_str(ptr @axm_str_55)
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
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call112 = call i64 @axm_int_from_str(ptr @axm_str_59)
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
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call126 = call i64 @axm_int_add(i64 %call124, i64 %call125)
  call void @axm_ref_set(ptr %ld122, i64 %call126)
  %ld127 = load i64, ptr %a17
  store i64 %ld127, ptr %a118
  br label %ifend121
else120:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_62)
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
  %call16 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call71 = call i64 @axm_int_add(i64 %ld69, i64 %call70)
  store i64 %call71, ptr %a17
  br label %loop_header18
else67:
  %ld72 = load ptr, ptr %a7
  %call73 = call ptr @axm_vec_new(i64 0)
  %cast74 = ptrtoint ptr %ld72 to i64
  call void @axm_vec_push(ptr %call73, i64 %cast74)
  %call75 = call ptr @axm_fmt(ptr @axm_str_63, ptr %call73)
  call void @axm_trap_code(ptr @axm_str_38, ptr %call75)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_64)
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
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_57)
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
  %call43 = call i64 @axm_int_from_str(ptr @axm_str_50)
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
  %call58 = call i64 @axm_int_from_str(ptr @axm_str_65)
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
  %call72 = call i64 @axm_fn_json_append(ptr %ld65, ptr @axm_str_39, ptr %call69, ptr %ld70, i64 %ld71)
  store i64 %call72, ptr %a61
  br label %ifend64
else63:
  %ld73 = load i64, ptr %a26
  %call74 = call i64 @axm_int_from_str(ptr @axm_str_66)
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
  %call87 = call i64 @axm_fn_json_parse_literal(ptr %ld81, i64 %ld82, ptr %ld83, ptr %ld84, i64 %ld85, ptr %ld86, ptr @axm_str_1, ptr @axm_str_41)
  store i64 %call87, ptr %a77
  br label %ifend80
else79:
  %ld88 = load i64, ptr %a26
  %call89 = call i64 @axm_int_from_str(ptr @axm_str_67)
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
  %call102 = call i64 @axm_fn_json_parse_literal(ptr %ld96, i64 %ld97, ptr %ld98, ptr %ld99, i64 %ld100, ptr %ld101, ptr @axm_str_2, ptr @axm_str_41)
  store i64 %call102, ptr %a92
  br label %ifend95
else94:
  %ld103 = load i64, ptr %a26
  %call104 = call i64 @axm_int_from_str(ptr @axm_str_68)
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
  %call117 = call i64 @axm_fn_json_parse_literal(ptr %ld111, i64 %ld112, ptr %ld113, ptr %ld114, i64 %ld115, ptr %ld116, ptr @axm_str_29, ptr @axm_str_29)
  store i64 %call117, ptr %a107
  br label %ifend110
else109:
  %ld120 = load i64, ptr %a26
  %call121 = call i64 @axm_int_from_str(ptr @axm_str_42)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_69)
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call10 = call ptr @axm_ref_new(i64 %call9)
  store ptr %call10, ptr %a11
  %call12 = call ptr @axm_vec_new(i64 0)
  store ptr %call12, ptr %a13
  %ld14 = load ptr, ptr %a4
  %ld15 = load i64, ptr %a8
  %ld16 = load ptr, ptr %a11
  %ld17 = load ptr, ptr %a13
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_70)
  %call19 = call i64 @axm_fn_json_parse_value(ptr %ld14, i64 %ld15, ptr %ld16, ptr %ld17, i64 %call18, ptr @axm_str_52)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_71)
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
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_72)
  %call6 = call i64 @axm_int_eq(i64 %ld4, i64 %call5)
  %cmp7 = icmp ne i64 %call6, 0
  br i1 %cmp7, label %logic_short9, label %logic_next8
logic_end3:
  %ld26 = load i1, ptr %a2
  ret i1 %ld26
logic_next8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_73)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %logic_short15, label %logic_next14
logic_short9:
  store i1 true, ptr %a2
  br label %logic_end3
logic_next14:
  %ld16 = load i64, ptr %a1
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call18 = call i64 @axm_int_eq(i64 %ld16, i64 %call17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %logic_short21, label %logic_next20
logic_short15:
  store i1 true, ptr %a2
  br label %logic_end3
logic_next20:
  %ld22 = load i64, ptr %a1
  %call23 = call i64 @axm_int_from_str(ptr @axm_str_74)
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
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_75)
  %call6 = call i32 @axm_int_cmp(i64 %ld4, i64 %call5)
  %cmp7 = icmp ne i32 %call6, 0
  br i1 %cmp7, label %logic_next8, label %logic_short9
logic_end3:
  %ld14 = load i1, ptr %a2
  ret i1 %ld14
logic_next8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_76)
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
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_64)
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
  %call32 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call40 = call ptr @axm_fmt(ptr @axm_str_77, ptr %call38)
  call void @axm_trap_code(ptr @axm_str_38, ptr %call40)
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
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_75)
  %call6 = call i32 @axm_int_cmp(i64 %ld4, i64 %call5)
  %cmp7 = icmp ne i32 %call6, 0
  br i1 %cmp7, label %logic_next8, label %logic_short9
logic_end3:
  %ld14 = load i1, ptr %a2
  br i1 %ld14, label %then16, label %else17
logic_next8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_76)
  %call12 = call i32 @axm_int_cmp(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i32 %call12, 2
  store i1 %cmp13, ptr %a2
  br label %logic_end3
logic_short9:
  store i1 false, ptr %a2
  br label %logic_end3
then16:
  %ld19 = load i64, ptr %a1
  %call20 = call i64 @axm_int_from_str(ptr @axm_str_75)
  %call21 = call i64 @axm_int_sub(i64 %ld19, i64 %call20)
  store i64 %call21, ptr %a15
  br label %ifend18
else17:
  %ld24 = load i64, ptr %a1
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_78)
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
  %call31 = call i64 @axm_int_from_str(ptr @axm_str_79)
  %call32 = call i32 @axm_int_cmp(i64 %ld30, i64 %call31)
  %cmp33 = icmp ne i32 %call32, 2
  store i1 %cmp33, ptr %a22
  br label %logic_end23
logic_short29:
  store i1 false, ptr %a22
  br label %logic_end23
then36:
  %ld39 = load i64, ptr %a1
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_80)
  %call41 = call i64 @axm_int_sub(i64 %ld39, i64 %call40)
  store i64 %call41, ptr %a35
  br label %ifend38
else37:
  %ld44 = load i64, ptr %a1
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_81)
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
  %call51 = call i64 @axm_int_from_str(ptr @axm_str_67)
  %call52 = call i32 @axm_int_cmp(i64 %ld50, i64 %call51)
  %cmp53 = icmp ne i32 %call52, 2
  store i1 %cmp53, ptr %a42
  br label %logic_end43
logic_short49:
  store i1 false, ptr %a42
  br label %logic_end43
then56:
  %ld59 = load i64, ptr %a1
  %call60 = call i64 @axm_int_from_str(ptr @axm_str_82)
  %call61 = call i64 @axm_int_sub(i64 %ld59, i64 %call60)
  store i64 %call61, ptr %a55
  br label %ifend58
else57:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_83)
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
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_33)
  store i64 %call4, ptr %a5
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_33)
  store i64 %call6, ptr %a7
  br label %loop_header8
loop_header8:
  %ld9 = load i64, ptr %a7
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_84)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_85)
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
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call38 = call i64 @axm_int_add(i64 %call36, i64 %call37)
  call void @axm_ref_set(ptr %ld34, i64 %call38)
  %ld39 = load i64, ptr %a5
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_86)
  %call41 = call i64 @axm_int_mul(i64 %ld39, i64 %call40)
  %ld42 = load i64, ptr %a33
  %call43 = call i64 @axm_fn_json_hex_digit(i64 %ld42)
  %call44 = call i64 @axm_int_add(i64 %call41, i64 %call43)
  %ld45 = load i64, ptr %a7
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call4 = call i64 @axm_int_eq(i64 %ld2, i64 %call3)
  %cmp5 = icmp ne i64 %call4, 0
  br i1 %cmp5, label %then7, label %else8
then7:
  store ptr @axm_str_87, ptr %a6
  br label %ifend9
else8:
  %ld10 = load i64, ptr %a1
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_88)
  %call12 = call i64 @axm_int_eq(i64 %ld10, i64 %call11)
  %cmp13 = icmp ne i64 %call12, 0
  br i1 %cmp13, label %then15, label %else16
ifend9:
  %ld103 = load ptr, ptr %a6
  ret ptr %ld103
then15:
  store ptr @axm_str_89, ptr %a14
  br label %ifend17
else16:
  %ld18 = load i64, ptr %a1
  %call19 = call i64 @axm_int_from_str(ptr @axm_str_90)
  %call20 = call i64 @axm_int_eq(i64 %ld18, i64 %call19)
  %cmp21 = icmp ne i64 %call20, 0
  br i1 %cmp21, label %then23, label %else24
ifend17:
  %ld102 = load ptr, ptr %a14
  store ptr %ld102, ptr %a6
  br label %ifend9
then23:
  store ptr @axm_str_91, ptr %a22
  br label %ifend25
else24:
  %ld26 = load i64, ptr %a1
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_92)
  %call28 = call i64 @axm_int_eq(i64 %ld26, i64 %call27)
  %cmp29 = icmp ne i64 %call28, 0
  br i1 %cmp29, label %then31, label %else32
ifend25:
  %ld101 = load ptr, ptr %a22
  store ptr %ld101, ptr %a14
  br label %ifend17
then31:
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_93)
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
  %call41 = call i64 @axm_int_from_str(ptr @axm_str_67)
  %call42 = call i64 @axm_int_eq(i64 %ld40, i64 %call41)
  %cmp43 = icmp ne i64 %call42, 0
  br i1 %cmp43, label %then45, label %else46
ifend33:
  %ld100 = load ptr, ptr %a30
  store ptr %ld100, ptr %a22
  br label %ifend25
then45:
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_94)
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
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_68)
  %call56 = call i64 @axm_int_eq(i64 %ld54, i64 %call55)
  %cmp57 = icmp ne i64 %call56, 0
  br i1 %cmp57, label %then59, label %else60
ifend47:
  %ld99 = load ptr, ptr %a44
  store ptr %ld99, ptr %a30
  br label %ifend33
then59:
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_9)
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
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_95)
  %call70 = call i64 @axm_int_eq(i64 %ld68, i64 %call69)
  %cmp71 = icmp ne i64 %call70, 0
  br i1 %cmp71, label %then73, label %else74
ifend61:
  %ld98 = load ptr, ptr %a58
  store ptr %ld98, ptr %a44
  br label %ifend47
then73:
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_74)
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
  %call83 = call i64 @axm_int_from_str(ptr @axm_str_66)
  %call84 = call i64 @axm_int_eq(i64 %ld82, i64 %call83)
  %cmp85 = icmp ne i64 %call84, 0
  br i1 %cmp85, label %then87, label %else88
ifend75:
  %ld97 = load ptr, ptr %a72
  store ptr %ld97, ptr %a58
  br label %ifend61
then87:
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_73)
  %call91 = call i64 @axm_int_to_index(i64 %call90)
  %call92 = call i32 @axm_chr(i64 %call91)
  %call93 = call ptr @axm_sb_new()
  %cast94 = zext i32 %call92 to i64
  call void @axm_tf_3(ptr %call93, i64 %cast94)
  %call95 = call ptr @axm_sb_finish(ptr %call93)
  store ptr %call95, ptr %a86
  br label %ifend89
else88:
  store ptr @axm_str_52, ptr %a86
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_96)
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
  %call24 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call25 = call i64 @axm_int_add(i64 %call23, i64 %call24)
  call void @axm_ref_set(ptr %ld21, i64 %call25)
  %ld26 = load i64, ptr %a20
  %call27 = call i64 @axm_int_from_str(ptr @axm_str_97)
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
  %call42 = call i64 @axm_int_from_str(ptr @axm_str_98)
  %call43 = call i32 @axm_int_cmp(i64 %ld41, i64 %call42)
  %cmp44 = icmp ne i32 %call43, 0
  br i1 %cmp44, label %logic_next45, label %logic_short46
else32:
  %ld132 = load i64, ptr %a20
  %call133 = call ptr @axm_fn_json_escape_decoded(i64 %ld132)
  store ptr %call133, ptr %a134
  %ld135 = load ptr, ptr %a134
  %cast136 = ptrtoint ptr %ld135 to i64
  %cast137 = ptrtoint ptr @axm_str_52 to i64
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
  %call48 = call i64 @axm_int_from_str(ptr @axm_str_99)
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
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_88)
  %call60 = call i64 @axm_int_to_index(i64 %call59)
  %call61 = call i32 @axm_chr(i64 %call60)
  call void @axm_fn_json_expect(ptr %ld56, i64 %ld57, ptr %ld58, i32 %call61)
  %ld62 = load ptr, ptr %a1
  %ld63 = load i64, ptr %a2
  %ld64 = load ptr, ptr %a3
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_97)
  %call66 = call i64 @axm_int_to_index(i64 %call65)
  %call67 = call i32 @axm_chr(i64 %call66)
  call void @axm_fn_json_expect(ptr %ld62, i64 %ld63, ptr %ld64, i32 %call67)
  %ld68 = load ptr, ptr %a1
  %ld69 = load i64, ptr %a2
  %ld70 = load ptr, ptr %a3
  %call71 = call i64 @axm_fn_json_hex4(ptr %ld68, i64 %ld69, ptr %ld70)
  store i64 %call71, ptr %a72
  %ld75 = load i64, ptr %a72
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_100)
  %call77 = call i32 @axm_int_cmp(i64 %ld75, i64 %call76)
  %cmp78 = icmp ne i32 %call77, 0
  br i1 %cmp78, label %logic_next79, label %logic_short80
else54:
  %ld109 = load i64, ptr %a38
  %call110 = call i64 @axm_int_from_str(ptr @axm_str_100)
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
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_101)
  %call83 = call i32 @axm_int_cmp(i64 %ld81, i64 %call82)
  %cmp84 = icmp ne i32 %call83, 2
  store i1 %cmp84, ptr %a73
  br label %logic_end74
logic_short80:
  store i1 false, ptr %a73
  br label %logic_end74
then87:
  %call90 = call i64 @axm_int_from_str(ptr @axm_str_102)
  %ld91 = load i64, ptr %a38
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_98)
  %call93 = call i64 @axm_int_sub(i64 %ld91, i64 %call92)
  %call94 = call i64 @axm_int_from_str(ptr @axm_str_103)
  %call95 = call i64 @axm_int_mul(i64 %call93, i64 %call94)
  %ld96 = load i64, ptr %a72
  %call97 = call i64 @axm_int_from_str(ptr @axm_str_100)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_104)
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
  %call116 = call i64 @axm_int_from_str(ptr @axm_str_101)
  %call117 = call i32 @axm_int_cmp(i64 %ld115, i64 %call116)
  %cmp118 = icmp ne i32 %call117, 2
  store i1 %cmp118, ptr %a107
  br label %logic_end108
logic_short114:
  store i1 false, ptr %a107
  br label %logic_end108
then121:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_105)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_106)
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
  %call7 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call8 = call i64 @axm_int_to_index(i64 %call7)
  %call9 = call i32 @axm_chr(i64 %call8)
  call void @axm_fn_json_expect(ptr %ld4, i64 %ld5, ptr %ld6, i32 %call9)
  store ptr @axm_str_52, ptr %a10
  br label %loop_header11
loop_header11:
  %ld12 = load ptr, ptr %a3
  %call13 = call i64 @axm_ref_get(ptr %ld12)
  %ld14 = load i64, ptr %a2
  %call15 = call i32 @axm_int_cmp(i64 %call13, i64 %ld14)
  %cmp16 = icmp ne i32 %call15, 0
  br i1 %cmp16, label %then18, label %else19
then18:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_107)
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
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call35 = call i64 @axm_int_add(i64 %call33, i64 %call34)
  call void @axm_ref_set(ptr %ld31, i64 %call35)
  %ld36 = load i64, ptr %a30
  %call37 = call i64 @axm_int_from_str(ptr @axm_str_65)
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
  %call46 = call i64 @axm_int_from_str(ptr @axm_str_72)
  %call47 = call i32 @axm_int_cmp(i64 %ld45, i64 %call46)
  %cmp48 = icmp eq i32 %call47, 0
  br i1 %cmp48, label %then49, label %else50
ifend43:
  %ld71 = load ptr, ptr %a40
  store ptr %ld71, ptr %a17
  br label %ifend20
then49:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_108)
  unreachable
else50:
  %ld52 = load i64, ptr %a30
  %call53 = call i64 @axm_int_from_str(ptr @axm_str_88)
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
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_86)
  %call5 = call i64 @axm_int_div(i64 %ld3, i64 %call4)
  %call6 = call i64 @axm_int_to_index(i64 %call5)
  %call7 = call i32 @axm_str_at(ptr %ld2, i64 %call6)
  %call8 = call ptr @axm_sb_new()
  %cast9 = zext i32 %call7 to i64
  call void @axm_tf_3(ptr %call8, i64 %cast9)
  %call10 = call ptr @axm_sb_finish(ptr %call8)
  %ld11 = load ptr, ptr @axm_g_json_hex_digits
  %ld12 = load i64, ptr %a1
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_86)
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
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_33)
  store i64 %call9, ptr %a10
  store ptr @axm_str_87, ptr %a11
  br label %loop_header12
loop_header12:
  %ld13 = load i64, ptr %a10
  %ld14 = load i64, ptr %a8
  %call15 = call i64 @axm_int_eq(i64 %ld13, i64 %ld14)
  %cmp16 = icmp ne i64 %call15, 0
  br i1 %cmp16, label %then18, label %else19
then18:
  %ld21 = load ptr, ptr %a11
  %call22 = call ptr @axm_str_concat(ptr %ld21, ptr @axm_str_87)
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
  %call33 = call i64 @axm_int_from_str(ptr @axm_str_65)
  %call34 = call i64 @axm_int_eq(i64 %ld32, i64 %call33)
  %cmp35 = icmp ne i64 %call34, 0
  br i1 %cmp35, label %then36, label %else37
ifend20:
  %ld140 = load ptr, ptr %a17
  store ptr %ld140, ptr %a141
  br label %loop_exit142
then36:
  %ld39 = load i64, ptr %a10
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call41 = call i64 @axm_int_add(i64 %ld39, i64 %call40)
  %ld42 = load ptr, ptr %a11
  %call43 = call ptr @axm_str_concat(ptr %ld42, ptr @axm_str_109)
  store i64 %call41, ptr %a10
  store ptr %call43, ptr %a11
  br label %loop_header12
else37:
  %ld44 = load i64, ptr %a31
  %call45 = call i64 @axm_int_from_str(ptr @axm_str_88)
  %call46 = call i64 @axm_int_eq(i64 %ld44, i64 %call45)
  %cmp47 = icmp ne i64 %call46, 0
  br i1 %cmp47, label %then48, label %else49
ifend38:
  unreachable
then48:
  %ld51 = load i64, ptr %a10
  %call52 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call53 = call i64 @axm_int_add(i64 %ld51, i64 %call52)
  %ld54 = load ptr, ptr %a11
  %call55 = call ptr @axm_str_concat(ptr %ld54, ptr @axm_str_110)
  store i64 %call53, ptr %a10
  store ptr %call55, ptr %a11
  br label %loop_header12
else49:
  %ld56 = load i64, ptr %a31
  %call57 = call i64 @axm_int_from_str(ptr @axm_str_93)
  %call58 = call i64 @axm_int_eq(i64 %ld56, i64 %call57)
  %cmp59 = icmp ne i64 %call58, 0
  br i1 %cmp59, label %then60, label %else61
ifend50:
  unreachable
then60:
  %ld63 = load i64, ptr %a10
  %call64 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call65 = call i64 @axm_int_add(i64 %ld63, i64 %call64)
  %ld66 = load ptr, ptr %a11
  %call67 = call ptr @axm_str_concat(ptr %ld66, ptr @axm_str_111)
  store i64 %call65, ptr %a10
  store ptr %call67, ptr %a11
  br label %loop_header12
else61:
  %ld68 = load i64, ptr %a31
  %call69 = call i64 @axm_int_from_str(ptr @axm_str_94)
  %call70 = call i64 @axm_int_eq(i64 %ld68, i64 %call69)
  %cmp71 = icmp ne i64 %call70, 0
  br i1 %cmp71, label %then72, label %else73
ifend62:
  unreachable
then72:
  %ld75 = load i64, ptr %a10
  %call76 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call77 = call i64 @axm_int_add(i64 %ld75, i64 %call76)
  %ld78 = load ptr, ptr %a11
  %call79 = call ptr @axm_str_concat(ptr %ld78, ptr @axm_str_112)
  store i64 %call77, ptr %a10
  store ptr %call79, ptr %a11
  br label %loop_header12
else73:
  %ld80 = load i64, ptr %a31
  %call81 = call i64 @axm_int_from_str(ptr @axm_str_9)
  %call82 = call i64 @axm_int_eq(i64 %ld80, i64 %call81)
  %cmp83 = icmp ne i64 %call82, 0
  br i1 %cmp83, label %then84, label %else85
ifend74:
  unreachable
then84:
  %ld87 = load i64, ptr %a10
  %call88 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call89 = call i64 @axm_int_add(i64 %ld87, i64 %call88)
  %ld90 = load ptr, ptr %a11
  %call91 = call ptr @axm_str_concat(ptr %ld90, ptr @axm_str_113)
  store i64 %call89, ptr %a10
  store ptr %call91, ptr %a11
  br label %loop_header12
else85:
  %ld92 = load i64, ptr %a31
  %call93 = call i64 @axm_int_from_str(ptr @axm_str_74)
  %call94 = call i64 @axm_int_eq(i64 %ld92, i64 %call93)
  %cmp95 = icmp ne i64 %call94, 0
  br i1 %cmp95, label %then96, label %else97
ifend86:
  unreachable
then96:
  %ld99 = load i64, ptr %a10
  %call100 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call101 = call i64 @axm_int_add(i64 %ld99, i64 %call100)
  %ld102 = load ptr, ptr %a11
  %call103 = call ptr @axm_str_concat(ptr %ld102, ptr @axm_str_114)
  store i64 %call101, ptr %a10
  store ptr %call103, ptr %a11
  br label %loop_header12
else97:
  %ld104 = load i64, ptr %a31
  %call105 = call i64 @axm_int_from_str(ptr @axm_str_73)
  %call106 = call i64 @axm_int_eq(i64 %ld104, i64 %call105)
  %cmp107 = icmp ne i64 %call106, 0
  br i1 %cmp107, label %then108, label %else109
ifend98:
  unreachable
then108:
  %ld111 = load i64, ptr %a10
  %call112 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call113 = call i64 @axm_int_add(i64 %ld111, i64 %call112)
  %ld114 = load ptr, ptr %a11
  %call115 = call ptr @axm_str_concat(ptr %ld114, ptr @axm_str_115)
  store i64 %call113, ptr %a10
  store ptr %call115, ptr %a11
  br label %loop_header12
else109:
  %ld116 = load i64, ptr %a31
  %call117 = call i64 @axm_int_from_str(ptr @axm_str_72)
  %call118 = call i32 @axm_int_cmp(i64 %ld116, i64 %call117)
  %cmp119 = icmp eq i32 %call118, 0
  br i1 %cmp119, label %then120, label %else121
ifend110:
  unreachable
then120:
  %ld123 = load i64, ptr %a10
  %call124 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call125 = call i64 @axm_int_add(i64 %ld123, i64 %call124)
  %ld126 = load ptr, ptr %a11
  %ld127 = load i64, ptr %a31
  %call128 = call ptr @axm_fn_json_hex_byte(i64 %ld127)
  %call129 = call ptr @axm_str_concat(ptr @axm_str_116, ptr %call128)
  %call130 = call ptr @axm_str_concat(ptr %ld126, ptr %call129)
  store i64 %call125, ptr %a10
  store ptr %call130, ptr %a11
  br label %loop_header12
else121:
  %ld131 = load i64, ptr %a10
  %call132 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call2 = call i64 @axm_int_from_str(ptr @axm_str_33)
  store i64 %call2, ptr %a3
  store ptr @axm_str_52, ptr %a4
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
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %cast15 = ptrtoint ptr @axm_str_58 to i64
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
  %call28 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %ld29 = load i64, ptr %a3
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call31 = call i64 @axm_int_add(i64 %ld29, i64 %call30)
  %call32 = call i64 @axm_int_from_i64(i64 0)
  %call33 = call i64 @axm_int_from_i64(i64 1)
  %call34 = call ptr @axm_range(i64 %call28, i64 %call31, i64 %call33)
  store ptr %call34, ptr %a35
  %call36 = call i64 @axm_vec_len(ptr %call34)
  store i64 0, ptr %a37
  br label %iter_hdr38
else24:
  store ptr @axm_str_52, ptr %a22
  br label %ifend25
ifend25:
  %ld52 = load ptr, ptr %a22
  store ptr %ld52, ptr %a53
  %call54 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %cast46 = ptrtoint ptr @axm_str_117 to i64
  %ld47 = load ptr, ptr %a27
  call void @axm_vec_push(ptr %ld47, i64 %cast46)
  %ld48 = load i64, ptr %a37
  %bin49 = add i64 %ld48, 1
  store i64 %bin49, ptr %a37
  br label %iter_hdr38
iter_exit40:
  %ld50 = load ptr, ptr %a27
  %call51 = call ptr @axm_str_join(ptr @axm_str_52, ptr %ld50)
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
  %call70 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  store ptr @axm_str_118, ptr %a78
  br label %ifend81
else80:
  store ptr @axm_str_119, ptr %a78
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
  store ptr @axm_str_120, ptr %a89
  br label %ifend92
else91:
  store ptr @axm_str_121, ptr %a89
  br label %ifend92
ifend92:
  %ld93 = load ptr, ptr %a89
  %ld94 = load ptr, ptr %a10
  %call95 = call ptr @axm_str_join(ptr @axm_str_122, ptr %ld94)
  %call96 = call ptr @axm_str_concat(ptr %ld93, ptr %call95)
  %call97 = call ptr @axm_vec_new(i64 0)
  store ptr %call97, ptr %a98
  %call99 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %cast115 = ptrtoint ptr @axm_str_117 to i64
  %ld116 = load ptr, ptr %a98
  call void @axm_vec_push(ptr %ld116, i64 %cast115)
  %ld117 = load i64, ptr %a106
  %bin118 = add i64 %ld117, 1
  store i64 %bin118, ptr %a106
  br label %iter_hdr107
iter_exit109:
  %ld119 = load ptr, ptr %a98
  %call120 = call ptr @axm_str_join(ptr @axm_str_52, ptr %ld119)
  %ld121 = load i1, ptr %a20
  br i1 %ld121, label %then123, label %else124
then123:
  store ptr @axm_str_35, ptr %a122
  br label %ifend125
else124:
  store ptr @axm_str_32, ptr %a122
  br label %ifend125
ifend125:
  %ld126 = load ptr, ptr %a122
  %call127 = call ptr @axm_str_concat(ptr %call120, ptr %ld126)
  %call128 = call ptr @axm_str_concat(ptr @axm_str_123, ptr %call127)
  %call129 = call ptr @axm_str_concat(ptr %call96, ptr %call128)
  store ptr %call129, ptr %a84
  br label %ifend87
then132:
  store ptr @axm_str_34, ptr %a131
  br label %ifend134
else133:
  store ptr @axm_str_30, ptr %a131
  br label %ifend134
ifend134:
  %ld135 = load ptr, ptr %a131
  %ld136 = load ptr, ptr %a10
  %call137 = call ptr @axm_str_join(ptr @axm_str_31, ptr %ld136)
  %call138 = call ptr @axm_str_concat(ptr %ld135, ptr %call137)
  %ld139 = load i1, ptr %a20
  br i1 %ld139, label %then141, label %else142
then141:
  store ptr @axm_str_35, ptr %a140
  br label %ifend143
else142:
  store ptr @axm_str_32, ptr %a140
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
  %call182 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call190 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call191 = call i64 @axm_int_add(i64 %ld189, i64 %call190)
  store i64 %call191, ptr %a55
  br label %loop_header56
then166:
  store ptr @axm_str_124, ptr %a165
  br label %ifend168
else167:
  store ptr @axm_str_36, ptr %a165
  br label %ifend168
ifend168:
  %ld169 = load ptr, ptr %a165
  %ld170 = load ptr, ptr %a1
  %ld171 = load i64, ptr %a152
  %ld172 = load i64, ptr %a3
  %call173 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %cast15 = ptrtoint ptr @axm_str_29 to i64
  %cast16 = inttoptr i64 %cast14 to ptr
  %cast17 = inttoptr i64 %cast15 to ptr
  %call18 = call i64 @axm_str_eq(ptr %cast16, ptr %cast17)
  %cmp19 = icmp ne i64 %call18, 0
  br i1 %cmp19, label %then21, label %else22
then21:
  store ptr @axm_str_29, ptr %a20
  br label %ifend23
else22:
  %ld24 = load ptr, ptr %a8
  %cast25 = ptrtoint ptr %ld24 to i64
  %cast26 = ptrtoint ptr @axm_str_41 to i64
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
  %cast38 = ptrtoint ptr @axm_str_40 to i64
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
  %cast50 = ptrtoint ptr @axm_str_39 to i64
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
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call5 = call ptr @axm_fn_json_write_node(ptr %ld2, i64 %call3, i64 %call4, i1 false)
  ret ptr %call5
}


define internal ptr @axm_fn_json_pretty(ptr %p0) {
entry:
  %a1 = alloca ptr
  store ptr %p0, ptr %a1
  %ld2 = load ptr, ptr %a1
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %call17 = call i64 @axm_int_from_str(ptr @axm_str_33)
  store i64 %call17, ptr %a18
  br label %loop_header19
else12:
  call void @axm_trap_code(ptr @axm_str_38, ptr @axm_str_129)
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
  %call39 = call ptr @axm_fmt(ptr @axm_str_127, ptr %call35)
  %call40 = call i64 @axm_int_from_str(ptr @axm_str_70)
  call void @axm_fn_audit_add_record(ptr @axm_str_125, ptr @axm_str_126, ptr @axm_str_52, ptr %call39, ptr @axm_str_128, i64 %call40, ptr @axm_str_128, double 0.0, i1 true)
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
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_52, ptr %ld12, i64 %ld13, ptr %ld14, i1 false)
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
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_52, ptr %ld12, i64 %ld13, ptr %ld14, i1 false)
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
  %call15 = call i1 @axm_fn_audit_report_failure(ptr %ld11, ptr @axm_str_52, ptr %ld12, i64 %ld13, ptr %ld14, i1 true)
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
  %call25 = call ptr @axm_fmt(ptr @axm_str_130, ptr %call22)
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
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call9 = call i32 @axm_int_cmp(i64 %call7, i64 %call8)
  %cmp10 = icmp eq i32 %call9, 2
  br i1 %cmp10, label %then11, label %else12
then11:
  %ld14 = load ptr, ptr %a4
  %ld15 = load ptr, ptr %a4
  %call16 = call i64 @axm_vec_len(ptr %ld15)
  %call17 = call i64 @axm_int_from_i64(i64 %call16)
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call19 = call i64 @axm_int_sub(i64 %call17, i64 %call18)
  %call20 = call i64 @axm_int_to_index(i64 %call19)
  %call21 = call i64 @axm_vec_at(ptr %ld14, i64 %call20)
  %cast22 = inttoptr i64 %call21 to ptr
  store ptr %cast22, ptr %a23
  %call24 = call i64 @axm_now_ms()
  %ld25 = load ptr, ptr %a23
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call39 = call i64 @axm_int_from_str(ptr @axm_str_33)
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
  %call59 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call60 = call i64 @axm_int_to_index(i64 %call59)
  %call61 = call i64 @axm_tuple_get(ptr %ld58, i64 0)
  %cast62 = inttoptr i64 %call61 to ptr
  %cast63 = ptrtoint ptr %cast62 to i64
  %ld64 = load ptr, ptr %a56
  %call65 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call66 = call i64 @axm_int_to_index(i64 %call65)
  %call67 = call i64 @axm_tuple_get(ptr %ld64, i64 1)
  %cast68 = inttoptr i64 %call67 to ptr
  %cast69 = ptrtoint ptr %cast68 to i64
  call void @axm_map_set(ptr %ld57, i64 %cast63, i64 %cast69)
  %ld70 = load i64, ptr %a40
  %call71 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call72 = call i64 @axm_int_add(i64 %ld70, i64 %call71)
  store i64 %call72, ptr %a40
  br label %loop_header41
ifend50:
  br label %loop_exit73
loop_exit73:
  %ld74 = load ptr, ptr %a23
  %call75 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call76 = call i64 @axm_int_to_index(i64 %call75)
  %call77 = call i64 @axm_tuple_get(ptr %ld74, i64 0)
  %cast78 = inttoptr i64 %call77 to ptr
  %call79 = call ptr @axm_vec_new(i64 0)
  %cast80 = ptrtoint ptr %cast78 to i64
  call void @axm_vec_push(ptr %call79, i64 %cast80)
  %call81 = call ptr @axm_fmt(ptr @axm_str_132, ptr %call79)
  %call82 = call i64 @axm_int_from_str(ptr @axm_str_70)
  %ld83 = load i64, ptr %a30
  %call84 = call double @axm_int_to_f64(i64 %ld83)
  call void @axm_fn_audit_add_record(ptr @axm_str_131, ptr @axm_str_126, ptr @axm_str_52, ptr %call81, ptr @axm_str_128, i64 %call82, ptr @axm_str_128, double %call84, i1 true)
  %ld85 = load ptr, ptr @axm_g_audit_scope_captures
  %call86 = call ptr @axm_vec_new(i64 0)
  store ptr %call86, ptr %a87
  %ld88 = load ptr, ptr %a87
  %cast89 = ptrtoint ptr %ld88 to i64
  call void @axm_ref_set(ptr %ld85, i64 %cast89)
  %ld90 = load ptr, ptr @axm_g_audit_watch_stack
  %ld91 = load ptr, ptr %a4
  %call92 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %ld93 = load ptr, ptr %a4
  %call94 = call i64 @axm_vec_len(ptr %ld93)
  %call95 = call i64 @axm_int_from_i64(i64 %call94)
  %call96 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %cast8 = ptrtoint ptr @axm_str_52 to i64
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
  %call23 = call ptr @axm_fmt(ptr @axm_str_133, ptr %call20)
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
  call void @axm_fn_audit_add_record(ptr @axm_str_134, ptr @axm_str_135, ptr %ld26, ptr %ld27, ptr %ld28, i64 %ld29, ptr %ld30, double 0.0, i1 true)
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
  %call4 = call i64 @axm_int_from_str(ptr @axm_str_12)
  %call5 = call i32 @axm_int_cmp(i64 %ld3, i64 %call4)
  %cmp6 = icmp eq i32 %call5, 0
  br i1 %cmp6, label %then8, label %else9
then8:
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_33)
  call void @axm_ref_set(ptr %ld12, i64 %call13)
  %ld14 = load ptr, ptr @axm_g_audit_last_failure
  %cast15 = ptrtoint ptr @axm_str_52 to i64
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
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %ld14 = load i64, ptr @axm_g_audit_max_value_len
  %call15 = call i64 @axm_int_to_index(i64 %call13)
  %call16 = call i64 @axm_int_to_index(i64 %ld14)
  %call17 = call ptr @axm_str_slice(ptr %ld12, i64 %call15, i64 %call16)
  %call18 = call ptr @axm_str_concat(ptr %call17, ptr @axm_str_136)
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
  %cast14 = ptrtoint ptr @axm_str_52 to i64
  %cast15 = inttoptr i64 %cast13 to ptr
  %cast16 = inttoptr i64 %cast14 to ptr
  %call17 = call i64 @axm_str_eq(ptr %cast15, ptr %cast16)
  %cmp18 = icmp ne i64 %call17, 0
  br i1 %cmp18, label %then20, label %else21
then20:
  store ptr @axm_str_128, ptr %a19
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
  %cast28 = ptrtoint ptr @axm_str_52 to i64
  %cast29 = inttoptr i64 %cast27 to ptr
  %cast30 = inttoptr i64 %cast28 to ptr
  %call31 = call i64 @axm_str_eq(ptr %cast29, ptr %cast30)
  %cmp32 = icmp ne i64 %call31, 0
  br i1 %cmp32, label %then34, label %else35
then34:
  store ptr @axm_str_128, ptr %a33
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
  %cast42 = ptrtoint ptr @axm_str_52 to i64
  %cast43 = inttoptr i64 %cast41 to ptr
  %cast44 = inttoptr i64 %cast42 to ptr
  %call45 = call i64 @axm_str_eq(ptr %cast43, ptr %cast44)
  %cmp46 = icmp ne i64 %call45, 0
  br i1 %cmp46, label %then48, label %else49
then48:
  store ptr @axm_str_128, ptr %a47
  br label %ifend50
else49:
  %ld51 = load ptr, ptr %a7
  store ptr %ld51, ptr %a47
  br label %ifend50
ifend50:
  %ld52 = load ptr, ptr %a47
  store ptr %ld52, ptr %a53
  %ld54 = load i64, ptr %a6
  %call55 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call56 = call i32 @axm_int_cmp(i64 %ld54, i64 %call55)
  %cmp57 = icmp eq i32 %call56, 0
  br i1 %cmp57, label %then59, label %else60
then59:
  %call62 = call i64 @axm_int_from_str(ptr @axm_str_70)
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
  %cast72 = ptrtoint ptr @axm_str_137 to i64
  call void @axm_tuple_set(ptr %call71, i64 0, i64 %cast72)
  %cast73 = ptrtoint ptr %call70 to i64
  call void @axm_tuple_set(ptr %call71, i64 1, i64 %cast73)
  %cast74 = ptrtoint ptr %call71 to i64
  call void @axm_vec_push(ptr %ld66, i64 %cast74)
  %ld75 = load ptr, ptr %a11
  %ld76 = load ptr, ptr %a1
  %call77 = call ptr @axm_fn_json_string(ptr %ld76)
  %call78 = call ptr @axm_tuple_new(i64 2)
  %cast79 = ptrtoint ptr @axm_str_138 to i64
  call void @axm_tuple_set(ptr %call78, i64 0, i64 %cast79)
  %cast80 = ptrtoint ptr %call77 to i64
  call void @axm_tuple_set(ptr %call78, i64 1, i64 %cast80)
  %cast81 = ptrtoint ptr %call78 to i64
  call void @axm_vec_push(ptr %ld75, i64 %cast81)
  %ld82 = load ptr, ptr %a11
  %ld83 = load ptr, ptr %a2
  %call84 = call ptr @axm_fn_json_string(ptr %ld83)
  %call85 = call ptr @axm_tuple_new(i64 2)
  %cast86 = ptrtoint ptr @axm_str_139 to i64
  call void @axm_tuple_set(ptr %call85, i64 0, i64 %cast86)
  %cast87 = ptrtoint ptr %call84 to i64
  call void @axm_tuple_set(ptr %call85, i64 1, i64 %cast87)
  %cast88 = ptrtoint ptr %call85 to i64
  call void @axm_vec_push(ptr %ld82, i64 %cast88)
  %ld89 = load ptr, ptr %a11
  %ld90 = load ptr, ptr %a25
  %call91 = call ptr @axm_fn_json_string(ptr %ld90)
  %call92 = call ptr @axm_tuple_new(i64 2)
  %cast93 = ptrtoint ptr @axm_str_140 to i64
  call void @axm_tuple_set(ptr %call92, i64 0, i64 %cast93)
  %cast94 = ptrtoint ptr %call91 to i64
  call void @axm_tuple_set(ptr %call92, i64 1, i64 %cast94)
  %cast95 = ptrtoint ptr %call92 to i64
  call void @axm_vec_push(ptr %ld89, i64 %cast95)
  %ld96 = load ptr, ptr %a11
  %ld97 = load ptr, ptr %a4
  %call98 = call ptr @axm_fn_json_string(ptr %ld97)
  %call99 = call ptr @axm_tuple_new(i64 2)
  %cast100 = ptrtoint ptr @axm_str_141 to i64
  call void @axm_tuple_set(ptr %call99, i64 0, i64 %cast100)
  %cast101 = ptrtoint ptr %call98 to i64
  call void @axm_tuple_set(ptr %call99, i64 1, i64 %cast101)
  %cast102 = ptrtoint ptr %call99 to i64
  call void @axm_vec_push(ptr %ld96, i64 %cast102)
  %ld103 = load ptr, ptr %a11
  %ld104 = load ptr, ptr %a39
  %call105 = call ptr @axm_fn_json_string(ptr %ld104)
  %call106 = call ptr @axm_tuple_new(i64 2)
  %cast107 = ptrtoint ptr @axm_str_142 to i64
  call void @axm_tuple_set(ptr %call106, i64 0, i64 %cast107)
  %cast108 = ptrtoint ptr %call105 to i64
  call void @axm_tuple_set(ptr %call106, i64 1, i64 %cast108)
  %cast109 = ptrtoint ptr %call106 to i64
  call void @axm_vec_push(ptr %ld103, i64 %cast109)
  %ld110 = load ptr, ptr %a11
  %ld111 = load i64, ptr %a65
  %call112 = call ptr @axm_fn_json_int(i64 %ld111)
  %call113 = call ptr @axm_tuple_new(i64 2)
  %cast114 = ptrtoint ptr @axm_str_143 to i64
  call void @axm_tuple_set(ptr %call113, i64 0, i64 %cast114)
  %cast115 = ptrtoint ptr %call112 to i64
  call void @axm_tuple_set(ptr %call113, i64 1, i64 %cast115)
  %cast116 = ptrtoint ptr %call113 to i64
  call void @axm_vec_push(ptr %ld110, i64 %cast116)
  %ld117 = load ptr, ptr %a11
  %ld118 = load ptr, ptr %a53
  %call119 = call ptr @axm_fn_json_string(ptr %ld118)
  %call120 = call ptr @axm_tuple_new(i64 2)
  %cast121 = ptrtoint ptr @axm_str_144 to i64
  call void @axm_tuple_set(ptr %call120, i64 0, i64 %cast121)
  %cast122 = ptrtoint ptr %call119 to i64
  call void @axm_tuple_set(ptr %call120, i64 1, i64 %cast122)
  %cast123 = ptrtoint ptr %call120 to i64
  call void @axm_vec_push(ptr %ld117, i64 %cast123)
  %ld124 = load ptr, ptr %a11
  %call125 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call126 = call ptr @axm_fn_json_int(i64 %call125)
  %call127 = call ptr @axm_tuple_new(i64 2)
  %cast128 = ptrtoint ptr @axm_str_145 to i64
  call void @axm_tuple_set(ptr %call127, i64 0, i64 %cast128)
  %cast129 = ptrtoint ptr %call126 to i64
  call void @axm_tuple_set(ptr %call127, i64 1, i64 %cast129)
  %cast130 = ptrtoint ptr %call127 to i64
  call void @axm_vec_push(ptr %ld124, i64 %cast130)
  %ld131 = load ptr, ptr %a11
  %ld132 = load double, ptr %a8
  %call133 = call ptr @axm_fn_json_f64(double %ld132)
  %call134 = call ptr @axm_tuple_new(i64 2)
  %cast135 = ptrtoint ptr @axm_str_146 to i64
  call void @axm_tuple_set(ptr %call134, i64 0, i64 %cast135)
  %cast136 = ptrtoint ptr %call133 to i64
  call void @axm_tuple_set(ptr %call134, i64 1, i64 %cast136)
  %cast137 = ptrtoint ptr %call134 to i64
  call void @axm_vec_push(ptr %ld131, i64 %cast137)
  %ld138 = load ptr, ptr %a11
  %ld139 = load i1, ptr %a9
  %call140 = call ptr @axm_fn_json_bool(i1 %ld139)
  %call141 = call ptr @axm_tuple_new(i64 2)
  %cast142 = ptrtoint ptr @axm_str_147 to i64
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
  %cast188 = ptrtoint ptr @axm_str_148 to i64
  %cast189 = inttoptr i64 %cast187 to ptr
  %cast190 = inttoptr i64 %cast188 to ptr
  %call191 = call i64 @axm_str_eq(ptr %cast189, ptr %cast190)
  %cmp192 = icmp ne i64 %call191, 0
  br i1 %cmp192, label %then193, label %else194
then193:
  %ld196 = load ptr, ptr @axm_g_audit_failure_count
  %ld197 = load ptr, ptr @axm_g_audit_failure_count
  %call198 = call i64 @axm_ref_get(ptr %ld197)
  %call199 = call i64 @axm_int_from_str(ptr @axm_str_12)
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
  %call207 = call ptr @axm_fmt(ptr @axm_str_149, ptr %call205)
  call void @axm_eprint_str(ptr %call207)
  call void @axm_eprint_str(ptr @axm_str_123)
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
  %cast5 = ptrtoint ptr @axm_str_52 to i64
  %cast6 = inttoptr i64 %cast4 to ptr
  %cast7 = inttoptr i64 %cast5 to ptr
  %call8 = call i64 @axm_str_eq(ptr %cast6, ptr %cast7)
  %cmp9 = icmp ne i64 %call8, 0
  br i1 %cmp9, label %then11, label %else12
then11:
  store ptr @axm_str_128, ptr %a10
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
  %cast19 = ptrtoint ptr @axm_str_52 to i64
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
  %call31 = call ptr @axm_fmt(ptr @axm_str_150, ptr %call29)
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
  %call37 = call ptr @axm_fmt(ptr @axm_str_151, ptr %call34)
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
  call void @axm_fn_audit_add_record(ptr @axm_str_148, ptr @axm_str_152, ptr %ld11, ptr %ld12, ptr %ld13, i64 %ld14, ptr %ld15, double 0.0, i1 false)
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
  call void @axm_trap_code(ptr @axm_str_38, ptr %ld29)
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
  %cast5 = ptrtoint ptr @axm_str_52 to i64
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
  store ptr @axm_str_52, ptr %a9
  br label %match_end10
match_next25:
  call void @axm_trap_code(ptr @axm_str_49, ptr @axm_str_48)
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
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call7 = call ptr @axm_fn_audit_field(ptr %ld5, i64 %call6, ptr @axm_str_138)
  store ptr %call7, ptr %a8
  %ld9 = load ptr, ptr %a4
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call11 = call ptr @axm_fn_audit_field(ptr %ld9, i64 %call10, ptr @axm_str_139)
  store ptr %call11, ptr %a12
  %ld13 = load ptr, ptr %a4
  %call14 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call15 = call ptr @axm_fn_audit_field(ptr %ld13, i64 %call14, ptr @axm_str_141)
  store ptr %call15, ptr %a16
  %ld17 = load ptr, ptr %a4
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call19 = call ptr @axm_fn_audit_field(ptr %ld17, i64 %call18, ptr @axm_str_142)
  store ptr %call19, ptr %a20
  %ld21 = load ptr, ptr %a4
  %call22 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call23 = call ptr @axm_fn_audit_field(ptr %ld21, i64 %call22, ptr @axm_str_143)
  store ptr %call23, ptr %a24
  %ld25 = load ptr, ptr %a4
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call27 = call ptr @axm_fn_audit_field(ptr %ld25, i64 %call26, ptr @axm_str_144)
  store ptr %call27, ptr %a28
  %ld29 = load ptr, ptr %a4
  %call30 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call31 = call ptr @axm_fn_audit_field(ptr %ld29, i64 %call30, ptr @axm_str_146)
  store ptr %call31, ptr %a32
  %ld33 = load ptr, ptr %a4
  %call34 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call35 = call ptr @axm_fn_audit_field(ptr %ld33, i64 %call34, ptr @axm_str_147)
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
  %call54 = call ptr @axm_fmt(ptr @axm_str_153, ptr %call45)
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
  %call34 = call ptr @axm_fmt(ptr @axm_str_154, ptr %call24)
  %cast35 = ptrtoint ptr %call34 to i64
  call void @axm_vec_push(ptr %ld13, i64 %cast35)
  %ld36 = load ptr, ptr %a12
  %cast37 = ptrtoint ptr @axm_str_155 to i64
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
  %call61 = call ptr @axm_fmt(ptr @axm_str_156, ptr %call58)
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
  %call68 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call69 = call i64 @axm_int_eq(i64 %call67, i64 %call68)
  %cmp70 = icmp ne i64 %call69, 0
  br i1 %cmp70, label %then71, label %else72
then71:
  %ld74 = load ptr, ptr %a12
  %cast75 = ptrtoint ptr @axm_str_157 to i64
  call void @axm_vec_push(ptr %ld74, i64 %cast75)
  br label %ifend73
else72:
  br label %ifend73
ifend73:
  %ld76 = load i1, ptr %a1
  br i1 %ld76, label %then77, label %else78
then77:
  %ld80 = load ptr, ptr %a12
  %cast81 = ptrtoint ptr @axm_str_158 to i64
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
  %call120 = call ptr @axm_str_join(ptr @axm_str_123, ptr %ld119)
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
  %call102 = call ptr @axm_fmt(ptr @axm_str_159, ptr %call100)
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
  %call111 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call112 = call i64 @axm_int_eq(i64 %call110, i64 %call111)
  %cmp113 = icmp ne i64 %call112, 0
  br i1 %cmp113, label %then114, label %else115
then114:
  %ld117 = load ptr, ptr %a12
  %cast118 = ptrtoint ptr @axm_str_160 to i64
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
  %cast6 = ptrtoint ptr @axm_str_161 to i64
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
  %cast14 = ptrtoint ptr @axm_str_162 to i64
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
  %cast23 = ptrtoint ptr @axm_str_163 to i64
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
  %cast4 = ptrtoint ptr @axm_str_52 to i64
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
  %a21 = alloca i64
  call void @axm_fn_debug_audit_reset()
  call void @axm_fn_audit_selfcheck_setup()
  %call1 = call i64 @axm_int_from_str(ptr @axm_str_166)
  %call2 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_164, ptr @axm_str_165, i64 %call1, ptr @axm_str_167)
  %call3 = call i64 @axm_int_from_str(ptr @axm_str_6)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_168, ptr @axm_str_164, ptr @axm_str_165, i64 %call3, ptr @axm_str_167)
  %call4 = call i1 @axm_fn_audit_test_check_pass()
  %call5 = call i64 @axm_int_from_str(ptr @axm_str_170)
  call void @axm_fn_debug_audit_check_always(i1 %call4, ptr @axm_str_164, ptr @axm_str_169, ptr @axm_str_165, i64 %call5, ptr @axm_str_167)
  call void @axm_fn_debug_audit_watch_end()
  %call6 = call i64 @axm_int_from_str(ptr @axm_str_73)
  %call7 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_171, ptr @axm_str_165, i64 %call6, ptr @axm_str_167)
  %call8 = call i64 @axm_int_from_str(ptr @axm_str_9)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_168, ptr @axm_str_171, ptr @axm_str_165, i64 %call8, ptr @axm_str_167)
  %call9 = call i1 @axm_fn_audit_test_equal_pass()
  %call10 = call i64 @axm_int_from_str(ptr @axm_str_173)
  call void @axm_fn_debug_audit_check_always(i1 %call9, ptr @axm_str_171, ptr @axm_str_172, ptr @axm_str_165, i64 %call10, ptr @axm_str_167)
  call void @axm_fn_debug_audit_watch_end()
  %call11 = call i64 @axm_int_from_str(ptr @axm_str_74)
  %call12 = call i64 @axm_fn_debug_audit_watch_begin(ptr @axm_str_174, ptr @axm_str_165, i64 %call11, ptr @axm_str_167)
  %call13 = call i64 @axm_int_from_str(ptr @axm_str_14)
  call void @axm_fn_debug_audit_mark(ptr @axm_str_168, ptr @axm_str_174, ptr @axm_str_165, i64 %call13, ptr @axm_str_167)
  %call14 = call i1 @axm_fn_audit_test_capture_watch()
  %call15 = call i64 @axm_int_from_str(ptr @axm_str_176)
  call void @axm_fn_debug_audit_check_always(i1 %call14, ptr @axm_str_174, ptr @axm_str_175, ptr @axm_str_165, i64 %call15, ptr @axm_str_167)
  call void @axm_fn_debug_audit_watch_end()
  call void @axm_fn_audit_selfcheck_teardown()
  %call16 = call ptr @axm_fn_debug_audit_dump(i1 true)
  call void @axm_print_str(ptr %call16)
  call void @axm_print_str(ptr @axm_str_123)
  call void @axm_fn_debug_audit_save_report(ptr @axm_str_177)
  %call17 = call i64 @axm_fn_debug_audit_failure_count()
  %call18 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call19 = call i64 @axm_int_eq(i64 %call17, i64 %call18)
  %cmp20 = icmp ne i64 %call19, 0
  br i1 %cmp20, label %then22, label %else23
then22:
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_33)
  store i64 %call25, ptr %a21
  br label %ifend24
else23:
  %call26 = call i64 @axm_int_from_str(ptr @axm_str_12)
  store i64 %call26, ptr %a21
  br label %ifend24
ifend24:
  %ld27 = load i64, ptr %a21
  ret i64 %ld27
}


declare i64 @axm_int_from_str(ptr)

declare i32 @axm_int_cmp(i64, i64)

declare ptr @axm_sb_new()

define internal void @axm_tf_1(ptr %sb, i64 %w) {
entry:
  call void @axm_sb_add_int(ptr %sb, i64 %w)
  ret void
}


declare void @axm_sb_add_int(ptr, i64)

declare ptr @axm_sb_finish(ptr)

declare i64 @axm_map_at(ptr, i64)

declare i64 @axm_str_eq(ptr, ptr)

define internal void @axm_tf_2(ptr %sb, i64 %w) {
entry:
  %cast1 = bitcast i64 %w to double
  %call2 = call ptr @axm_str_f64(double %cast1)
  call void @axm_sb_add_str(ptr %sb, ptr %call2)
  ret void
}


declare ptr @axm_str_f64(double)

declare void @axm_sb_add_str(ptr, ptr)

declare ptr @axm_str_join(ptr, ptr)

declare ptr @axm_str_concat(ptr, ptr)

declare i64 @axm_vec_len(ptr)

declare i64 @axm_int_eq(i64, i64)

declare ptr @axm_vec_new(i64)

declare i64 @axm_int_to_index(i64)

declare i64 @axm_vec_at(ptr, i64)

declare void @axm_vec_push(ptr, i64)

declare i64 @axm_int_add(i64, i64)

declare void @axm_trap_code(ptr, ptr)

declare i64 @axm_tuple_get(ptr, i64)

declare ptr @axm_range(i64, i64, i64)

declare ptr @axm_opt_some(i64)

declare ptr @axm_parse_int_opt(ptr)

declare ptr @axm_parse_f64_opt(ptr)

declare i64 @axm_ref_get(ptr)

declare i32 @axm_chr(i64)

declare void @axm_ref_set(ptr, i64)

declare i64 @axm_ord(i32)

declare ptr @axm_vec_slice(ptr, i64, i64)

declare i64 @axm_int_sub(i64, i64)

declare i64 @axm_opt_is_some(ptr)

declare i64 @axm_opt_get(ptr)

declare ptr @axm_str_chars(ptr)

declare ptr @axm_fmt(ptr, ptr)

declare ptr @axm_ref_new(i64)

define internal void @axm_tf_3(ptr %sb, i64 %w) {
entry:
  %cast1 = trunc i64 %w to i32
  call void @axm_sb_add_char(ptr %sb, i32 %cast1)
  ret void
}


declare void @axm_sb_add_char(ptr, i32)

declare i64 @axm_int_mul(i64, i64)

declare ptr @axm_tuple_new(i64)

declare void @axm_tuple_set(ptr, i64, i64)

declare i64 @axm_int_div(i64, i64)

declare i32 @axm_str_at(ptr, i64)

declare i64 @axm_int_mod(i64, i64)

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

declare double @axm_int_to_f64(i64)

declare i64 @axm_str_len(ptr)

declare ptr @axm_str_slice(ptr, i64, i64)

declare void @axm_eprint_str(ptr)

declare ptr @axm_map_keys(ptr)

declare void @axm_write_file(ptr, ptr)

declare void @axm_print_str(ptr)

define dso_local i32 @main() {
entry:
  %a35 = alloca ptr
  %a30 = alloca ptr
  %a17 = alloca ptr
  %a12 = alloca ptr
  %a7 = alloca ptr
  %a5 = alloca ptr
  %a3 = alloca ptr
  %a1 = alloca ptr
  store ptr null, ptr %a1
  %ld2 = load ptr, ptr %a1
  store ptr %ld2, ptr @axm_g_json_none_int
  store ptr null, ptr %a3
  %ld4 = load ptr, ptr %a3
  store ptr %ld4, ptr @axm_g_json_none_str
  store ptr null, ptr %a5
  %ld6 = load ptr, ptr %a5
  store ptr %ld6, ptr @axm_g_json_none_f64
  store ptr null, ptr %a7
  %ld8 = load ptr, ptr %a7
  store ptr %ld8, ptr @axm_g_json_none_bool
  store ptr @axm_str_178, ptr @axm_g_json_hex_digits
  %call9 = call i64 @axm_int_from_str(ptr @axm_str_179)
  store i64 %call9, ptr @axm_g_audit_max_value_len
  %call10 = call ptr @axm_closure_new(i64 0, ptr @axm_tc_4)
  %call11 = call ptr @axm_map_new(ptr %call10)
  store ptr %call11, ptr %a12
  %ld13 = load ptr, ptr %a12
  %cast14 = ptrtoint ptr %ld13 to i64
  %call15 = call ptr @axm_ref_new(i64 %cast14)
  store ptr %call15, ptr @axm_g_audit_captures
  %call16 = call ptr @axm_vec_new(i64 0)
  store ptr %call16, ptr %a17
  %ld18 = load ptr, ptr %a17
  %cast19 = ptrtoint ptr %ld18 to i64
  %call20 = call ptr @axm_ref_new(i64 %cast19)
  store ptr %call20, ptr @axm_g_audit_records
  %call21 = call i64 @axm_int_from_str(ptr @axm_str_33)
  %call22 = call ptr @axm_ref_new(i64 %call21)
  store ptr %call22, ptr @axm_g_audit_failure_count
  %cast23 = ptrtoint ptr @axm_str_52 to i64
  %call24 = call ptr @axm_ref_new(i64 %cast23)
  store ptr %call24, ptr @axm_g_audit_last_failure
  %call25 = call i64 @axm_int_from_str(ptr @axm_str_180)
  %call26 = call ptr @axm_ref_new(i64 %call25)
  store ptr %call26, ptr @axm_g_audit_max_events
  %cast27 = zext i1 false to i64
  %call28 = call ptr @axm_ref_new(i64 %cast27)
  store ptr %call28, ptr @axm_g_audit_throw_on_failure
  %call29 = call ptr @axm_vec_new(i64 0)
  store ptr %call29, ptr %a30
  %ld31 = load ptr, ptr %a30
  %cast32 = ptrtoint ptr %ld31 to i64
  %call33 = call ptr @axm_ref_new(i64 %cast32)
  store ptr %call33, ptr @axm_g_audit_watch_stack
  %call34 = call ptr @axm_vec_new(i64 0)
  store ptr %call34, ptr %a35
  %ld36 = load ptr, ptr %a35
  %cast37 = ptrtoint ptr %ld36 to i64
  %call38 = call ptr @axm_ref_new(i64 %cast37)
  store ptr %call38, ptr @axm_g_audit_scope_captures
  %call39 = call i64 @axm_fn_main()
  %call40 = call i64 @axm_int_to_i64(i64 %call39)
  %cast41 = trunc i64 %call40 to i32
  ret i32 %cast41
}


declare i64 @axm_int_to_i64(i64)
