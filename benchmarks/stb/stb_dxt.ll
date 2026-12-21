; ModuleID = 'stb_dxt.h'
source_filename = "stb_dxt.h"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux4.19.0-musl"

@stb__OMatch5 = internal constant [256 x [2 x i8]] [[2 x i8] zeroinitializer, [2 x i8] zeroinitializer, [2 x i8] c"\00\01", [2 x i8] c"\00\01", [2 x i8] c"\01\00", [2 x i8] c"\01\00", [2 x i8] c"\01\00", [2 x i8] c"\01\01", [2 x i8] c"\01\01", [2 x i8] c"\01\01", [2 x i8] c"\01\02", [2 x i8] c"\00\04", [2 x i8] c"\02\01", [2 x i8] c"\02\01", [2 x i8] c"\02\01", [2 x i8] c"\02\02", [2 x i8] c"\02\02", [2 x i8] c"\02\02", [2 x i8] c"\02\03", [2 x i8] c"\01\05", [2 x i8] c"\03\02", [2 x i8] c"\03\02", [2 x i8] c"\04\00", [2 x i8] c"\03\03", [2 x i8] c"\03\03", [2 x i8] c"\03\03", [2 x i8] c"\03\04", [2 x i8] c"\03\04", [2 x i8] c"\03\04", [2 x i8] c"\03\05", [2 x i8] c"\04\03", [2 x i8] c"\04\03", [2 x i8] c"\05\02", [2 x i8] c"\04\04", [2 x i8] c"\04\04", [2 x i8] c"\04\05", [2 x i8] c"\04\05", [2 x i8] c"\05\04", [2 x i8] c"\05\04", [2 x i8] c"\05\04", [2 x i8] c"\06\03", [2 x i8] c"\05\05", [2 x i8] c"\05\05", [2 x i8] c"\05\06", [2 x i8] c"\04\08", [2 x i8] c"\06\05", [2 x i8] c"\06\05", [2 x i8] c"\06\05", [2 x i8] c"\06\06", [2 x i8] c"\06\06", [2 x i8] c"\06\06", [2 x i8] c"\06\07", [2 x i8] c"\05\09", [2 x i8] c"\07\06", [2 x i8] c"\07\06", [2 x i8] c"\08\04", [2 x i8] c"\07\07", [2 x i8] c"\07\07", [2 x i8] c"\07\07", [2 x i8] c"\07\08", [2 x i8] c"\07\08", [2 x i8] c"\07\08", [2 x i8] c"\07\09", [2 x i8] c"\08\07", [2 x i8] c"\08\07", [2 x i8] c"\09\06", [2 x i8] c"\08\08", [2 x i8] c"\08\08", [2 x i8] c"\08\09", [2 x i8] c"\08\09", [2 x i8] c"\09\08", [2 x i8] c"\09\08", [2 x i8] c"\09\08", [2 x i8] c"\0A\07", [2 x i8] c"\09\09", [2 x i8] c"\09\09", [2 x i8] c"\09\0A", [2 x i8] c"\08\0C", [2 x i8] c"\0A\09", [2 x i8] c"\0A\09", [2 x i8] c"\0A\09", [2 x i8] c"\0A\0A", [2 x i8] c"\0A\0A", [2 x i8] c"\0A\0A", [2 x i8] c"\0A\0B", [2 x i8] c"\09\0D", [2 x i8] c"\0B\0A", [2 x i8] c"\0B\0A", [2 x i8] c"\0C\08", [2 x i8] c"\0B\0B", [2 x i8] c"\0B\0B", [2 x i8] c"\0B\0B", [2 x i8] c"\0B\0C", [2 x i8] c"\0B\0C", [2 x i8] c"\0B\0C", [2 x i8] c"\0B\0D", [2 x i8] c"\0C\0B", [2 x i8] c"\0C\0B", [2 x i8] c"\0D\0A", [2 x i8] c"\0C\0C", [2 x i8] c"\0C\0C", [2 x i8] c"\0C\0D", [2 x i8] c"\0C\0D", [2 x i8] c"\0D\0C", [2 x i8] c"\0D\0C", [2 x i8] c"\0D\0C", [2 x i8] c"\0E\0B", [2 x i8] c"\0D\0D", [2 x i8] c"\0D\0D", [2 x i8] c"\0D\0E", [2 x i8] c"\0C\10", [2 x i8] c"\0E\0D", [2 x i8] c"\0E\0D", [2 x i8] c"\0E\0D", [2 x i8] c"\0E\0E", [2 x i8] c"\0E\0E", [2 x i8] c"\0E\0E", [2 x i8] c"\0E\0F", [2 x i8] c"\0D\11", [2 x i8] c"\0F\0E", [2 x i8] c"\0F\0E", [2 x i8] c"\10\0C", [2 x i8] c"\0F\0F", [2 x i8] c"\0F\0F", [2 x i8] c"\0F\0F", [2 x i8] c"\0F\10", [2 x i8] c"\0F\10", [2 x i8] c"\0F\10", [2 x i8] c"\0F\11", [2 x i8] c"\10\0F", [2 x i8] c"\10\0F", [2 x i8] c"\11\0E", [2 x i8] c"\10\10", [2 x i8] c"\10\10", [2 x i8] c"\10\11", [2 x i8] c"\10\11", [2 x i8] c"\11\10", [2 x i8] c"\11\10", [2 x i8] c"\11\10", [2 x i8] c"\12\0F", [2 x i8] c"\11\11", [2 x i8] c"\11\11", [2 x i8] c"\11\12", [2 x i8] c"\10\14", [2 x i8] c"\12\11", [2 x i8] c"\12\11", [2 x i8] c"\12\11", [2 x i8] c"\12\12", [2 x i8] c"\12\12", [2 x i8] c"\12\12", [2 x i8] c"\12\13", [2 x i8] c"\11\15", [2 x i8] c"\13\12", [2 x i8] c"\13\12", [2 x i8] c"\14\10", [2 x i8] c"\13\13", [2 x i8] c"\13\13", [2 x i8] c"\13\13", [2 x i8] c"\13\14", [2 x i8] c"\13\14", [2 x i8] c"\13\14", [2 x i8] c"\13\15", [2 x i8] c"\14\13", [2 x i8] c"\14\13", [2 x i8] c"\15\12", [2 x i8] c"\14\14", [2 x i8] c"\14\14", [2 x i8] c"\14\15", [2 x i8] c"\14\15", [2 x i8] c"\15\14", [2 x i8] c"\15\14", [2 x i8] c"\15\14", [2 x i8] c"\16\13", [2 x i8] c"\15\15", [2 x i8] c"\15\15", [2 x i8] c"\15\16", [2 x i8] c"\14\18", [2 x i8] c"\16\15", [2 x i8] c"\16\15", [2 x i8] c"\16\15", [2 x i8] c"\16\16", [2 x i8] c"\16\16", [2 x i8] c"\16\16", [2 x i8] c"\16\17", [2 x i8] c"\15\19", [2 x i8] c"\17\16", [2 x i8] c"\17\16", [2 x i8] c"\18\14", [2 x i8] c"\17\17", [2 x i8] c"\17\17", [2 x i8] c"\17\17", [2 x i8] c"\17\18", [2 x i8] c"\17\18", [2 x i8] c"\17\18", [2 x i8] c"\17\19", [2 x i8] c"\18\17", [2 x i8] c"\18\17", [2 x i8] c"\19\16", [2 x i8] c"\18\18", [2 x i8] c"\18\18", [2 x i8] c"\18\19", [2 x i8] c"\18\19", [2 x i8] c"\19\18", [2 x i8] c"\19\18", [2 x i8] c"\19\18", [2 x i8] c"\1A\17", [2 x i8] c"\19\19", [2 x i8] c"\19\19", [2 x i8] c"\19\1A", [2 x i8] c"\18\1C", [2 x i8] c"\1A\19", [2 x i8] c"\1A\19", [2 x i8] c"\1A\19", [2 x i8] c"\1A\1A", [2 x i8] c"\1A\1A", [2 x i8] c"\1A\1A", [2 x i8] c"\1A\1B", [2 x i8] c"\19\1D", [2 x i8] c"\1B\1A", [2 x i8] c"\1B\1A", [2 x i8] c"\1C\18", [2 x i8] c"\1B\1B", [2 x i8] c"\1B\1B", [2 x i8] c"\1B\1B", [2 x i8] c"\1B\1C", [2 x i8] c"\1B\1C", [2 x i8] c"\1B\1C", [2 x i8] c"\1B\1D", [2 x i8] c"\1C\1B", [2 x i8] c"\1C\1B", [2 x i8] c"\1D\1A", [2 x i8] c"\1C\1C", [2 x i8] c"\1C\1C", [2 x i8] c"\1C\1D", [2 x i8] c"\1C\1D", [2 x i8] c"\1D\1C", [2 x i8] c"\1D\1C", [2 x i8] c"\1D\1C", [2 x i8] c"\1E\1B", [2 x i8] c"\1D\1D", [2 x i8] c"\1D\1D", [2 x i8] c"\1D\1E", [2 x i8] c"\1D\1E", [2 x i8] c"\1E\1D", [2 x i8] c"\1E\1D", [2 x i8] c"\1E\1D", [2 x i8] c"\1E\1E", [2 x i8] c"\1E\1E", [2 x i8] c"\1E\1E", [2 x i8] c"\1E\1F", [2 x i8] c"\1E\1F", [2 x i8] c"\1F\1E", [2 x i8] c"\1F\1E", [2 x i8] c"\1F\1E", [2 x i8] c"\1F\1F", [2 x i8] c"\1F\1F"], align 16
@stb__OMatch6 = internal constant [256 x [2 x i8]] [[2 x i8] zeroinitializer, [2 x i8] c"\00\01", [2 x i8] c"\01\00", [2 x i8] c"\01\01", [2 x i8] c"\01\01", [2 x i8] c"\01\02", [2 x i8] c"\02\01", [2 x i8] c"\02\02", [2 x i8] c"\02\02", [2 x i8] c"\02\03", [2 x i8] c"\03\02", [2 x i8] c"\03\03", [2 x i8] c"\03\03", [2 x i8] c"\03\04", [2 x i8] c"\04\03", [2 x i8] c"\04\04", [2 x i8] c"\04\04", [2 x i8] c"\04\05", [2 x i8] c"\05\04", [2 x i8] c"\05\05", [2 x i8] c"\05\05", [2 x i8] c"\05\06", [2 x i8] c"\06\05", [2 x i8] c"\06\06", [2 x i8] c"\06\06", [2 x i8] c"\06\07", [2 x i8] c"\07\06", [2 x i8] c"\07\07", [2 x i8] c"\07\07", [2 x i8] c"\07\08", [2 x i8] c"\08\07", [2 x i8] c"\08\08", [2 x i8] c"\08\08", [2 x i8] c"\08\09", [2 x i8] c"\09\08", [2 x i8] c"\09\09", [2 x i8] c"\09\09", [2 x i8] c"\09\0A", [2 x i8] c"\0A\09", [2 x i8] c"\0A\0A", [2 x i8] c"\0A\0A", [2 x i8] c"\0A\0B", [2 x i8] c"\0B\0A", [2 x i8] c"\08\10", [2 x i8] c"\0B\0B", [2 x i8] c"\0B\0C", [2 x i8] c"\0C\0B", [2 x i8] c"\09\11", [2 x i8] c"\0C\0C", [2 x i8] c"\0C\0D", [2 x i8] c"\0D\0C", [2 x i8] c"\0B\10", [2 x i8] c"\0D\0D", [2 x i8] c"\0D\0E", [2 x i8] c"\0E\0D", [2 x i8] c"\0C\11", [2 x i8] c"\0E\0E", [2 x i8] c"\0E\0F", [2 x i8] c"\0F\0E", [2 x i8] c"\0E\10", [2 x i8] c"\0F\0F", [2 x i8] c"\0F\10", [2 x i8] c"\10\0E", [2 x i8] c"\10\0F", [2 x i8] c"\11\0E", [2 x i8] c"\10\10", [2 x i8] c"\10\11", [2 x i8] c"\11\10", [2 x i8] c"\12\0F", [2 x i8] c"\11\11", [2 x i8] c"\11\12", [2 x i8] c"\12\11", [2 x i8] c"\14\0E", [2 x i8] c"\12\12", [2 x i8] c"\12\13", [2 x i8] c"\13\12", [2 x i8] c"\15\0F", [2 x i8] c"\13\13", [2 x i8] c"\13\14", [2 x i8] c"\14\13", [2 x i8] c"\14\14", [2 x i8] c"\14\14", [2 x i8] c"\14\15", [2 x i8] c"\15\14", [2 x i8] c"\15\15", [2 x i8] c"\15\15", [2 x i8] c"\15\16", [2 x i8] c"\16\15", [2 x i8] c"\16\16", [2 x i8] c"\16\16", [2 x i8] c"\16\17", [2 x i8] c"\17\16", [2 x i8] c"\17\17", [2 x i8] c"\17\17", [2 x i8] c"\17\18", [2 x i8] c"\18\17", [2 x i8] c"\18\18", [2 x i8] c"\18\18", [2 x i8] c"\18\19", [2 x i8] c"\19\18", [2 x i8] c"\19\19", [2 x i8] c"\19\19", [2 x i8] c"\19\1A", [2 x i8] c"\1A\19", [2 x i8] c"\1A\1A", [2 x i8] c"\1A\1A", [2 x i8] c"\1A\1B", [2 x i8] c"\1B\1A", [2 x i8] c"\18 ", [2 x i8] c"\1B\1B", [2 x i8] c"\1B\1C", [2 x i8] c"\1C\1B", [2 x i8] c"\19!", [2 x i8] c"\1C\1C", [2 x i8] c"\1C\1D", [2 x i8] c"\1D\1C", [2 x i8] c"\1B ", [2 x i8] c"\1D\1D", [2 x i8] c"\1D\1E", [2 x i8] c"\1E\1D", [2 x i8] c"\1C!", [2 x i8] c"\1E\1E", [2 x i8] c"\1E\1F", [2 x i8] c"\1F\1E", [2 x i8] c"\1E ", [2 x i8] c"\1F\1F", [2 x i8] c"\1F ", [2 x i8] c" \1E", [2 x i8] c" \1F", [2 x i8] c"!\1E", [2 x i8] c"  ", [2 x i8] c" !", [2 x i8] c"! ", [2 x i8] c"\22\1F", [2 x i8] c"!!", [2 x i8] c"!\22", [2 x i8] c"\22!", [2 x i8] c"$\1E", [2 x i8] c"\22\22", [2 x i8] c"\22#", [2 x i8] c"#\22", [2 x i8] c"%\1F", [2 x i8] c"##", [2 x i8] c"#$", [2 x i8] c"$#", [2 x i8] c"$$", [2 x i8] c"$$", [2 x i8] c"$%", [2 x i8] c"%$", [2 x i8] c"%%", [2 x i8] c"%%", [2 x i8] c"%&", [2 x i8] c"&%", [2 x i8] c"&&", [2 x i8] c"&&", [2 x i8] c"&'", [2 x i8] c"'&", [2 x i8] c"''", [2 x i8] c"''", [2 x i8] c"'(", [2 x i8] c"('", [2 x i8] c"((", [2 x i8] c"((", [2 x i8] c"()", [2 x i8] c")(", [2 x i8] c"))", [2 x i8] c"))", [2 x i8] c")*", [2 x i8] c"*)", [2 x i8] c"**", [2 x i8] c"**", [2 x i8] c"*+", [2 x i8] c"+*", [2 x i8] c"(0", [2 x i8] c"++", [2 x i8] c"+,", [2 x i8] c",+", [2 x i8] c")1", [2 x i8] c",,", [2 x i8] c",-", [2 x i8] c"-,", [2 x i8] c"+0", [2 x i8] c"--", [2 x i8] c"-.", [2 x i8] c".-", [2 x i8] c",1", [2 x i8] c"..", [2 x i8] c"./", [2 x i8] c"/.", [2 x i8] c".0", [2 x i8] c"//", [2 x i8] c"/0", [2 x i8] c"0.", [2 x i8] c"0/", [2 x i8] c"1.", [2 x i8] c"00", [2 x i8] c"01", [2 x i8] c"10", [2 x i8] c"2/", [2 x i8] c"11", [2 x i8] c"12", [2 x i8] c"21", [2 x i8] c"4.", [2 x i8] c"22", [2 x i8] c"23", [2 x i8] c"32", [2 x i8] c"5/", [2 x i8] c"33", [2 x i8] c"34", [2 x i8] c"43", [2 x i8] c"44", [2 x i8] c"44", [2 x i8] c"45", [2 x i8] c"54", [2 x i8] c"55", [2 x i8] c"55", [2 x i8] c"56", [2 x i8] c"65", [2 x i8] c"66", [2 x i8] c"66", [2 x i8] c"67", [2 x i8] c"76", [2 x i8] c"77", [2 x i8] c"77", [2 x i8] c"78", [2 x i8] c"87", [2 x i8] c"88", [2 x i8] c"88", [2 x i8] c"89", [2 x i8] c"98", [2 x i8] c"99", [2 x i8] c"99", [2 x i8] c"9:", [2 x i8] c":9", [2 x i8] c"::", [2 x i8] c"::", [2 x i8] c":;", [2 x i8] c";:", [2 x i8] c";;", [2 x i8] c";;", [2 x i8] c";<", [2 x i8] c"<;", [2 x i8] c"<<", [2 x i8] c"<<", [2 x i8] c"<=", [2 x i8] c"=<", [2 x i8] c"==", [2 x i8] c"==", [2 x i8] c"=>", [2 x i8] c">=", [2 x i8] c">>", [2 x i8] c">>", [2 x i8] c">?", [2 x i8] c"?>", [2 x i8] c"??", [2 x i8] c"??"], align 16
@stb__OptimizeColorsBlock.nIterPower = internal constant i32 4, align 4
@stb__RefineBlock.w1Tab = internal constant [4 x i32] [i32 3, i32 0, i32 2, i32 1], align 16
@stb__RefineBlock.prods = internal constant [4 x i32] [i32 589824, i32 2304, i32 262402, i32 66562], align 16
@stb__midpoints5 = internal constant [32 x float] [float 0x3F900FFDA0000000, float 0x3FA8181E00000000, float 0x3FB4140DE0000000, float 0x3FBC9CA180000000, float 0x3FC2929240000000, float 0x3FC6969A00000000, float 0x3FCA9A9980000000, float 0x3FCEDEDAE0000000, float 0x3FD1919260000000, float 0x3FD3939220000000, float 0x3FD5959600000000, float 0x3FD7B7B6C0000000, float 0x3FD9D9DBA0000000, float 0x3FDBDBDB60000000, float 0x3FDDDDDF40000000, float 5.000000e-01, float 0x3FE1111060000000, float 0x3FE2121260000000, float 0x3FE3131220000000, float 0x3FE42424A0000000, float 0x3FE5353500000000, float 0x3FE6363700000000, float 0x3FE73736C0000000, float 0x3FE8484940000000, float 0x3FE95959A0000000, float 0x3FEA5A5980000000, float 0x3FEB5B5B80000000, float 0x3FEC6C6BC0000000, float 0x3FED7D7E40000000, float 0x3FEE7E7E20000000, float 0x3FEF7F8020000000, float 1.000000e+00], align 16
@stb__midpoints6 = internal constant [64 x float] [float 0x3F800FFDA0000000, float 0x3F9817FC80000000, float 0x3FA4141EA0000000, float 0x3FAC1C1D60000000, float 0x3FB2120E20000000, float 0x3FB6161E40000000, float 0x3FBA1A1DC0000000, float 0x3FBE1E1D20000000, float 0x3FC1110E40000000, float 0x3FC3131660000000, float 0x3FC5151620000000, float 0x3FC71715C0000000, float 0x3FC9191580000000, float 0x3FCB1B1DA0000000, float 0x3FCD1D1D40000000, float 0x3FCF5F5F00000000, float 0x3FD0D0D060000000, float 0x3FD1D1D040000000, float 0x3FD2D2D440000000, float 0x3FD3D3D420000000, float 0x3FD4D4D400000000, float 0x3FD5D5D3E0000000, float 0x3FD6D6D7E0000000, float 0x3FD7D7D7C0000000, float 0x3FD8D8D7A0000000, float 0x3FD9D9DBA0000000, float 0x3FDADADB80000000, float 0x3FDBDBDB60000000, float 0x3FDCDCDB40000000, float 0x3FDDDDDF40000000, float 0x3FDEDEDF20000000, float 5.000000e-01, float 0x3FE0909080000000, float 0x3FE1111060000000, float 0x3FE1919260000000, float 0x3FE2121260000000, float 0x3FE2929240000000, float 0x3FE3131220000000, float 0x3FE3939440000000, float 0x3FE4141420000000, float 0x3FE4949400000000, float 0x3FE5151620000000, float 0x3FE5959600000000, float 0x3FE61615E0000000, float 0x3FE69695E0000000, float 0x3FE71717E0000000, float 0x3FE79797C0000000, float 0x3FE8282840000000, float 0x3FE8B8B8A0000000, float 0x3FE93938A0000000, float 0x3FE9B9BAA0000000, float 0x3FEA3A3A80000000, float 0x3FEABABA80000000, float 0x3FEB3B3A60000000, float 0x3FEBBBBC60000000, float 0x3FEC3C3C60000000, float 0x3FECBCBC40000000, float 0x3FED3D3C40000000, float 0x3FEDBDBE40000000, float 0x3FEE3E3E20000000, float 0x3FEEBEBE20000000, float 0x3FEF3F4020000000, float 0x3FEFBFC000000000, float 1.000000e+00], align 16

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stb_compress_dxt_block(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca [16 x [4 x i8]], align 16
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  store i32 %3, ptr %8, align 4
  %11 = load i32, ptr %7, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %36

13:                                               ; preds = %4
  %14 = load ptr, ptr %5, align 8
  %15 = load ptr, ptr %6, align 8
  %16 = getelementptr inbounds i8, ptr %15, i64 3
  call void @stb__CompressAlphaBlock(ptr noundef %14, ptr noundef %16, i32 noundef 4) #3
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds i8, ptr %17, i64 8
  store ptr %18, ptr %5, align 8
  %19 = getelementptr inbounds [16 x [4 x i8]], ptr %9, i64 0, i64 0
  %20 = load ptr, ptr %6, align 8
  %21 = call ptr @memcpy(ptr noundef %19, ptr noundef %20, i64 noundef 64) #3
  store i32 0, ptr %10, align 4
  br label %22

22:                                               ; preds = %30, %13
  %23 = load i32, ptr %10, align 4
  %24 = icmp slt i32 %23, 16
  br i1 %24, label %25, label %33

25:                                               ; preds = %22
  %26 = load i32, ptr %10, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [16 x [4 x i8]], ptr %9, i64 0, i64 %27
  %29 = getelementptr inbounds [4 x i8], ptr %28, i64 0, i64 3
  store i8 -1, ptr %29, align 1
  br label %30

30:                                               ; preds = %25
  %31 = load i32, ptr %10, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %10, align 4
  br label %22, !llvm.loop !5

33:                                               ; preds = %22
  %34 = getelementptr inbounds [16 x [4 x i8]], ptr %9, i64 0, i64 0
  %35 = getelementptr inbounds [4 x i8], ptr %34, i64 0, i64 0
  store ptr %35, ptr %6, align 8
  br label %36

36:                                               ; preds = %33, %4
  %37 = load ptr, ptr %5, align 8
  %38 = load ptr, ptr %6, align 8
  %39 = load i32, ptr %8, align 4
  call void @stb__CompressColorBlock(ptr noundef %37, ptr noundef %38, i32 noundef %39) #3
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stb__CompressAlphaBlock(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds i8, ptr %19, i64 0
  %21 = load i8, ptr %20, align 1
  %22 = zext i8 %21 to i32
  store i32 %22, ptr %15, align 4
  store i32 %22, ptr %14, align 4
  store i32 1, ptr %7, align 4
  br label %23

23:                                               ; preds = %68, %3
  %24 = load i32, ptr %7, align 4
  %25 = icmp slt i32 %24, 16
  br i1 %25, label %26, label %71

26:                                               ; preds = %23
  %27 = load ptr, ptr %5, align 8
  %28 = load i32, ptr %7, align 4
  %29 = load i32, ptr %6, align 4
  %30 = mul nsw i32 %28, %29
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds i8, ptr %27, i64 %31
  %33 = load i8, ptr %32, align 1
  %34 = zext i8 %33 to i32
  %35 = load i32, ptr %14, align 4
  %36 = icmp slt i32 %34, %35
  br i1 %36, label %37, label %46

37:                                               ; preds = %26
  %38 = load ptr, ptr %5, align 8
  %39 = load i32, ptr %7, align 4
  %40 = load i32, ptr %6, align 4
  %41 = mul nsw i32 %39, %40
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds i8, ptr %38, i64 %42
  %44 = load i8, ptr %43, align 1
  %45 = zext i8 %44 to i32
  store i32 %45, ptr %14, align 4
  br label %67

46:                                               ; preds = %26
  %47 = load ptr, ptr %5, align 8
  %48 = load i32, ptr %7, align 4
  %49 = load i32, ptr %6, align 4
  %50 = mul nsw i32 %48, %49
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i8, ptr %47, i64 %51
  %53 = load i8, ptr %52, align 1
  %54 = zext i8 %53 to i32
  %55 = load i32, ptr %15, align 4
  %56 = icmp sgt i32 %54, %55
  br i1 %56, label %57, label %66

57:                                               ; preds = %46
  %58 = load ptr, ptr %5, align 8
  %59 = load i32, ptr %7, align 4
  %60 = load i32, ptr %6, align 4
  %61 = mul nsw i32 %59, %60
  %62 = sext i32 %61 to i64
  %63 = getelementptr inbounds i8, ptr %58, i64 %62
  %64 = load i8, ptr %63, align 1
  %65 = zext i8 %64 to i32
  store i32 %65, ptr %15, align 4
  br label %66

66:                                               ; preds = %57, %46
  br label %67

67:                                               ; preds = %66, %37
  br label %68

68:                                               ; preds = %67
  %69 = load i32, ptr %7, align 4
  %70 = add nsw i32 %69, 1
  store i32 %70, ptr %7, align 4
  br label %23, !llvm.loop !7

71:                                               ; preds = %23
  %72 = load i32, ptr %15, align 4
  %73 = trunc i32 %72 to i8
  %74 = load ptr, ptr %4, align 8
  %75 = getelementptr inbounds i8, ptr %74, i64 0
  store i8 %73, ptr %75, align 1
  %76 = load i32, ptr %14, align 4
  %77 = trunc i32 %76 to i8
  %78 = load ptr, ptr %4, align 8
  %79 = getelementptr inbounds i8, ptr %78, i64 1
  store i8 %77, ptr %79, align 1
  %80 = load ptr, ptr %4, align 8
  %81 = getelementptr inbounds i8, ptr %80, i64 2
  store ptr %81, ptr %4, align 8
  %82 = load i32, ptr %15, align 4
  %83 = load i32, ptr %14, align 4
  %84 = sub nsw i32 %82, %83
  store i32 %84, ptr %8, align 4
  %85 = load i32, ptr %8, align 4
  %86 = mul nsw i32 %85, 4
  store i32 %86, ptr %10, align 4
  %87 = load i32, ptr %8, align 4
  %88 = mul nsw i32 %87, 2
  store i32 %88, ptr %11, align 4
  %89 = load i32, ptr %8, align 4
  %90 = icmp slt i32 %89, 8
  br i1 %90, label %91, label %94

91:                                               ; preds = %71
  %92 = load i32, ptr %8, align 4
  %93 = sub nsw i32 %92, 1
  br label %98

94:                                               ; preds = %71
  %95 = load i32, ptr %8, align 4
  %96 = sdiv i32 %95, 2
  %97 = add nsw i32 %96, 2
  br label %98

98:                                               ; preds = %94, %91
  %99 = phi i32 [ %93, %91 ], [ %97, %94 ]
  store i32 %99, ptr %9, align 4
  %100 = load i32, ptr %14, align 4
  %101 = mul nsw i32 %100, 7
  %102 = load i32, ptr %9, align 4
  %103 = sub nsw i32 %102, %101
  store i32 %103, ptr %9, align 4
  store i32 0, ptr %12, align 4
  store i32 0, ptr %13, align 4
  store i32 0, ptr %7, align 4
  br label %104

104:                                              ; preds = %177, %98
  %105 = load i32, ptr %7, align 4
  %106 = icmp slt i32 %105, 16
  br i1 %106, label %107, label %180

107:                                              ; preds = %104
  %108 = load ptr, ptr %5, align 8
  %109 = load i32, ptr %7, align 4
  %110 = load i32, ptr %6, align 4
  %111 = mul nsw i32 %109, %110
  %112 = sext i32 %111 to i64
  %113 = getelementptr inbounds i8, ptr %108, i64 %112
  %114 = load i8, ptr %113, align 1
  %115 = zext i8 %114 to i32
  %116 = mul nsw i32 %115, 7
  %117 = load i32, ptr %9, align 4
  %118 = add nsw i32 %116, %117
  store i32 %118, ptr %16, align 4
  %119 = load i32, ptr %16, align 4
  %120 = load i32, ptr %10, align 4
  %121 = icmp sge i32 %119, %120
  %122 = zext i1 %121 to i64
  %123 = select i1 %121, i32 -1, i32 0
  store i32 %123, ptr %18, align 4
  %124 = load i32, ptr %18, align 4
  %125 = and i32 %124, 4
  store i32 %125, ptr %17, align 4
  %126 = load i32, ptr %10, align 4
  %127 = load i32, ptr %18, align 4
  %128 = and i32 %126, %127
  %129 = load i32, ptr %16, align 4
  %130 = sub nsw i32 %129, %128
  store i32 %130, ptr %16, align 4
  %131 = load i32, ptr %16, align 4
  %132 = load i32, ptr %11, align 4
  %133 = icmp sge i32 %131, %132
  %134 = zext i1 %133 to i64
  %135 = select i1 %133, i32 -1, i32 0
  store i32 %135, ptr %18, align 4
  %136 = load i32, ptr %18, align 4
  %137 = and i32 %136, 2
  %138 = load i32, ptr %17, align 4
  %139 = add nsw i32 %138, %137
  store i32 %139, ptr %17, align 4
  %140 = load i32, ptr %11, align 4
  %141 = load i32, ptr %18, align 4
  %142 = and i32 %140, %141
  %143 = load i32, ptr %16, align 4
  %144 = sub nsw i32 %143, %142
  store i32 %144, ptr %16, align 4
  %145 = load i32, ptr %16, align 4
  %146 = load i32, ptr %8, align 4
  %147 = icmp sge i32 %145, %146
  %148 = zext i1 %147 to i32
  %149 = load i32, ptr %17, align 4
  %150 = add nsw i32 %149, %148
  store i32 %150, ptr %17, align 4
  %151 = load i32, ptr %17, align 4
  %152 = sub nsw i32 0, %151
  %153 = and i32 %152, 7
  store i32 %153, ptr %17, align 4
  %154 = load i32, ptr %17, align 4
  %155 = icmp sgt i32 2, %154
  %156 = zext i1 %155 to i32
  %157 = load i32, ptr %17, align 4
  %158 = xor i32 %157, %156
  store i32 %158, ptr %17, align 4
  %159 = load i32, ptr %17, align 4
  %160 = load i32, ptr %12, align 4
  %161 = shl i32 %159, %160
  %162 = load i32, ptr %13, align 4
  %163 = or i32 %162, %161
  store i32 %163, ptr %13, align 4
  %164 = load i32, ptr %12, align 4
  %165 = add nsw i32 %164, 3
  store i32 %165, ptr %12, align 4
  %166 = icmp sge i32 %165, 8
  br i1 %166, label %167, label %176

167:                                              ; preds = %107
  %168 = load i32, ptr %13, align 4
  %169 = trunc i32 %168 to i8
  %170 = load ptr, ptr %4, align 8
  %171 = getelementptr inbounds i8, ptr %170, i32 1
  store ptr %171, ptr %4, align 8
  store i8 %169, ptr %170, align 1
  %172 = load i32, ptr %13, align 4
  %173 = ashr i32 %172, 8
  store i32 %173, ptr %13, align 4
  %174 = load i32, ptr %12, align 4
  %175 = sub nsw i32 %174, 8
  store i32 %175, ptr %12, align 4
  br label %176

176:                                              ; preds = %167, %107
  br label %177

177:                                              ; preds = %176
  %178 = load i32, ptr %7, align 4
  %179 = add nsw i32 %178, 1
  store i32 %179, ptr %7, align 4
  br label %104, !llvm.loop !8

180:                                              ; preds = %104
  ret void
}

declare dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stb__CompressColorBlock(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i16, align 2
  %11 = alloca i16, align 2
  %12 = alloca [16 x i8], align 16
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i16, align 2
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %18 = load i32, ptr %6, align 4
  %19 = and i32 %18, 2
  %20 = icmp ne i32 %19, 0
  %21 = zext i1 %20 to i64
  %22 = select i1 %20, i32 2, i32 1
  store i32 %22, ptr %9, align 4
  store i32 1, ptr %8, align 4
  br label %23

23:                                               ; preds = %38, %3
  %24 = load i32, ptr %8, align 4
  %25 = icmp slt i32 %24, 16
  br i1 %25, label %26, label %41

26:                                               ; preds = %23
  %27 = load ptr, ptr %5, align 8
  %28 = load i32, ptr %8, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds i32, ptr %27, i64 %29
  %31 = load i32, ptr %30, align 4
  %32 = load ptr, ptr %5, align 8
  %33 = getelementptr inbounds i32, ptr %32, i64 0
  %34 = load i32, ptr %33, align 4
  %35 = icmp ne i32 %31, %34
  br i1 %35, label %36, label %37

36:                                               ; preds = %26
  br label %41

37:                                               ; preds = %26
  br label %38

38:                                               ; preds = %37
  %39 = load i32, ptr %8, align 4
  %40 = add nsw i32 %39, 1
  store i32 %40, ptr %8, align 4
  br label %23, !llvm.loop !9

41:                                               ; preds = %36, %23
  %42 = load i32, ptr %8, align 4
  %43 = icmp eq i32 %42, 16
  br i1 %43, label %44, label %103

44:                                               ; preds = %41
  %45 = load ptr, ptr %5, align 8
  %46 = getelementptr inbounds i8, ptr %45, i64 0
  %47 = load i8, ptr %46, align 1
  %48 = zext i8 %47 to i32
  store i32 %48, ptr %13, align 4
  %49 = load ptr, ptr %5, align 8
  %50 = getelementptr inbounds i8, ptr %49, i64 1
  %51 = load i8, ptr %50, align 1
  %52 = zext i8 %51 to i32
  store i32 %52, ptr %14, align 4
  %53 = load ptr, ptr %5, align 8
  %54 = getelementptr inbounds i8, ptr %53, i64 2
  %55 = load i8, ptr %54, align 1
  %56 = zext i8 %55 to i32
  store i32 %56, ptr %15, align 4
  store i32 -1431655766, ptr %7, align 4
  %57 = load i32, ptr %13, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %58
  %60 = getelementptr inbounds [2 x i8], ptr %59, i64 0, i64 0
  %61 = load i8, ptr %60, align 2
  %62 = zext i8 %61 to i32
  %63 = shl i32 %62, 11
  %64 = load i32, ptr %14, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch6, i64 0, i64 %65
  %67 = getelementptr inbounds [2 x i8], ptr %66, i64 0, i64 0
  %68 = load i8, ptr %67, align 2
  %69 = zext i8 %68 to i32
  %70 = shl i32 %69, 5
  %71 = or i32 %63, %70
  %72 = load i32, ptr %15, align 4
  %73 = sext i32 %72 to i64
  %74 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %73
  %75 = getelementptr inbounds [2 x i8], ptr %74, i64 0, i64 0
  %76 = load i8, ptr %75, align 2
  %77 = zext i8 %76 to i32
  %78 = or i32 %71, %77
  %79 = trunc i32 %78 to i16
  store i16 %79, ptr %10, align 2
  %80 = load i32, ptr %13, align 4
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %81
  %83 = getelementptr inbounds [2 x i8], ptr %82, i64 0, i64 1
  %84 = load i8, ptr %83, align 1
  %85 = zext i8 %84 to i32
  %86 = shl i32 %85, 11
  %87 = load i32, ptr %14, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch6, i64 0, i64 %88
  %90 = getelementptr inbounds [2 x i8], ptr %89, i64 0, i64 1
  %91 = load i8, ptr %90, align 1
  %92 = zext i8 %91 to i32
  %93 = shl i32 %92, 5
  %94 = or i32 %86, %93
  %95 = load i32, ptr %15, align 4
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %96
  %98 = getelementptr inbounds [2 x i8], ptr %97, i64 0, i64 1
  %99 = load i8, ptr %98, align 1
  %100 = zext i8 %99 to i32
  %101 = or i32 %94, %100
  %102 = trunc i32 %101 to i16
  store i16 %102, ptr %11, align 2
  br label %154

103:                                              ; preds = %41
  %104 = load ptr, ptr %5, align 8
  call void @stb__OptimizeColorsBlock(ptr noundef %104, ptr noundef %10, ptr noundef %11) #3
  %105 = load i16, ptr %10, align 2
  %106 = zext i16 %105 to i32
  %107 = load i16, ptr %11, align 2
  %108 = zext i16 %107 to i32
  %109 = icmp ne i32 %106, %108
  br i1 %109, label %110, label %117

110:                                              ; preds = %103
  %111 = getelementptr inbounds [16 x i8], ptr %12, i64 0, i64 0
  %112 = load i16, ptr %10, align 2
  %113 = load i16, ptr %11, align 2
  call void @stb__EvalColors(ptr noundef %111, i16 noundef zeroext %112, i16 noundef zeroext %113) #3
  %114 = load ptr, ptr %5, align 8
  %115 = getelementptr inbounds [16 x i8], ptr %12, i64 0, i64 0
  %116 = call i32 @stb__MatchColorsBlock(ptr noundef %114, ptr noundef %115) #3
  store i32 %116, ptr %7, align 4
  br label %118

117:                                              ; preds = %103
  store i32 0, ptr %7, align 4
  br label %118

118:                                              ; preds = %117, %110
  store i32 0, ptr %8, align 4
  br label %119

119:                                              ; preds = %150, %118
  %120 = load i32, ptr %8, align 4
  %121 = load i32, ptr %9, align 4
  %122 = icmp slt i32 %120, %121
  br i1 %122, label %123, label %153

123:                                              ; preds = %119
  %124 = load i32, ptr %7, align 4
  store i32 %124, ptr %16, align 4
  %125 = load ptr, ptr %5, align 8
  %126 = load i32, ptr %7, align 4
  %127 = call i32 @stb__RefineBlock(ptr noundef %125, ptr noundef %10, ptr noundef %11, i32 noundef %126) #3
  %128 = icmp ne i32 %127, 0
  br i1 %128, label %129, label %144

129:                                              ; preds = %123
  %130 = load i16, ptr %10, align 2
  %131 = zext i16 %130 to i32
  %132 = load i16, ptr %11, align 2
  %133 = zext i16 %132 to i32
  %134 = icmp ne i32 %131, %133
  br i1 %134, label %135, label %142

135:                                              ; preds = %129
  %136 = getelementptr inbounds [16 x i8], ptr %12, i64 0, i64 0
  %137 = load i16, ptr %10, align 2
  %138 = load i16, ptr %11, align 2
  call void @stb__EvalColors(ptr noundef %136, i16 noundef zeroext %137, i16 noundef zeroext %138) #3
  %139 = load ptr, ptr %5, align 8
  %140 = getelementptr inbounds [16 x i8], ptr %12, i64 0, i64 0
  %141 = call i32 @stb__MatchColorsBlock(ptr noundef %139, ptr noundef %140) #3
  store i32 %141, ptr %7, align 4
  br label %143

142:                                              ; preds = %129
  store i32 0, ptr %7, align 4
  br label %153

143:                                              ; preds = %135
  br label %144

144:                                              ; preds = %143, %123
  %145 = load i32, ptr %7, align 4
  %146 = load i32, ptr %16, align 4
  %147 = icmp eq i32 %145, %146
  br i1 %147, label %148, label %149

148:                                              ; preds = %144
  br label %153

149:                                              ; preds = %144
  br label %150

150:                                              ; preds = %149
  %151 = load i32, ptr %8, align 4
  %152 = add nsw i32 %151, 1
  store i32 %152, ptr %8, align 4
  br label %119, !llvm.loop !10

153:                                              ; preds = %148, %142, %119
  br label %154

154:                                              ; preds = %153, %44
  %155 = load i16, ptr %10, align 2
  %156 = zext i16 %155 to i32
  %157 = load i16, ptr %11, align 2
  %158 = zext i16 %157 to i32
  %159 = icmp slt i32 %156, %158
  br i1 %159, label %160, label %166

160:                                              ; preds = %154
  %161 = load i16, ptr %11, align 2
  store i16 %161, ptr %17, align 2
  %162 = load i16, ptr %10, align 2
  store i16 %162, ptr %11, align 2
  %163 = load i16, ptr %17, align 2
  store i16 %163, ptr %10, align 2
  %164 = load i32, ptr %7, align 4
  %165 = xor i32 %164, 1431655765
  store i32 %165, ptr %7, align 4
  br label %166

166:                                              ; preds = %160, %154
  %167 = load i16, ptr %10, align 2
  %168 = trunc i16 %167 to i8
  %169 = load ptr, ptr %4, align 8
  %170 = getelementptr inbounds i8, ptr %169, i64 0
  store i8 %168, ptr %170, align 1
  %171 = load i16, ptr %10, align 2
  %172 = zext i16 %171 to i32
  %173 = ashr i32 %172, 8
  %174 = trunc i32 %173 to i8
  %175 = load ptr, ptr %4, align 8
  %176 = getelementptr inbounds i8, ptr %175, i64 1
  store i8 %174, ptr %176, align 1
  %177 = load i16, ptr %11, align 2
  %178 = trunc i16 %177 to i8
  %179 = load ptr, ptr %4, align 8
  %180 = getelementptr inbounds i8, ptr %179, i64 2
  store i8 %178, ptr %180, align 1
  %181 = load i16, ptr %11, align 2
  %182 = zext i16 %181 to i32
  %183 = ashr i32 %182, 8
  %184 = trunc i32 %183 to i8
  %185 = load ptr, ptr %4, align 8
  %186 = getelementptr inbounds i8, ptr %185, i64 3
  store i8 %184, ptr %186, align 1
  %187 = load i32, ptr %7, align 4
  %188 = trunc i32 %187 to i8
  %189 = load ptr, ptr %4, align 8
  %190 = getelementptr inbounds i8, ptr %189, i64 4
  store i8 %188, ptr %190, align 1
  %191 = load i32, ptr %7, align 4
  %192 = lshr i32 %191, 8
  %193 = trunc i32 %192 to i8
  %194 = load ptr, ptr %4, align 8
  %195 = getelementptr inbounds i8, ptr %194, i64 5
  store i8 %193, ptr %195, align 1
  %196 = load i32, ptr %7, align 4
  %197 = lshr i32 %196, 16
  %198 = trunc i32 %197 to i8
  %199 = load ptr, ptr %4, align 8
  %200 = getelementptr inbounds i8, ptr %199, i64 6
  store i8 %198, ptr %200, align 1
  %201 = load i32, ptr %7, align 4
  %202 = lshr i32 %201, 24
  %203 = trunc i32 %202 to i8
  %204 = load ptr, ptr %4, align 8
  %205 = getelementptr inbounds i8, ptr %204, i64 7
  store i8 %203, ptr %205, align 1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stb_compress_bc4_block(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @stb__CompressAlphaBlock(ptr noundef %5, ptr noundef %6, i32 noundef 1) #3
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stb_compress_bc5_block(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @stb__CompressAlphaBlock(ptr noundef %5, ptr noundef %6, i32 noundef 2) #3
  %7 = load ptr, ptr %3, align 8
  %8 = getelementptr inbounds i8, ptr %7, i64 8
  %9 = load ptr, ptr %4, align 8
  %10 = getelementptr inbounds i8, ptr %9, i64 1
  call void @stb__CompressAlphaBlock(ptr noundef %8, ptr noundef %10, i32 noundef 2) #3
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stb__OptimizeColorsBlock(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca double, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca [6 x float], align 16
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca [6 x i32], align 16
  %20 = alloca [3 x i32], align 4
  %21 = alloca [3 x i32], align 4
  %22 = alloca [3 x i32], align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca ptr, align 8
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca float, align 4
  %34 = alloca float, align 4
  %35 = alloca float, align 4
  %36 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i32 0, ptr %23, align 4
  br label %37

37:                                               ; preds = %112, %3
  %38 = load i32, ptr %23, align 4
  %39 = icmp slt i32 %38, 3
  br i1 %39, label %40, label %115

40:                                               ; preds = %37
  %41 = load ptr, ptr %4, align 8
  %42 = load i32, ptr %23, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds i8, ptr %41, i64 %43
  store ptr %44, ptr %26, align 8
  %45 = load ptr, ptr %26, align 8
  %46 = getelementptr inbounds i8, ptr %45, i64 0
  %47 = load i8, ptr %46, align 1
  %48 = zext i8 %47 to i32
  store i32 %48, ptr %29, align 4
  store i32 %48, ptr %28, align 4
  store i32 %48, ptr %27, align 4
  store i32 4, ptr %24, align 4
  br label %49

49:                                               ; preds = %94, %40
  %50 = load i32, ptr %24, align 4
  %51 = icmp slt i32 %50, 64
  br i1 %51, label %52, label %97

52:                                               ; preds = %49
  %53 = load ptr, ptr %26, align 8
  %54 = load i32, ptr %24, align 4
  %55 = sext i32 %54 to i64
  %56 = getelementptr inbounds i8, ptr %53, i64 %55
  %57 = load i8, ptr %56, align 1
  %58 = zext i8 %57 to i32
  %59 = load i32, ptr %27, align 4
  %60 = add nsw i32 %59, %58
  store i32 %60, ptr %27, align 4
  %61 = load ptr, ptr %26, align 8
  %62 = load i32, ptr %24, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds i8, ptr %61, i64 %63
  %65 = load i8, ptr %64, align 1
  %66 = zext i8 %65 to i32
  %67 = load i32, ptr %28, align 4
  %68 = icmp slt i32 %66, %67
  br i1 %68, label %69, label %76

69:                                               ; preds = %52
  %70 = load ptr, ptr %26, align 8
  %71 = load i32, ptr %24, align 4
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds i8, ptr %70, i64 %72
  %74 = load i8, ptr %73, align 1
  %75 = zext i8 %74 to i32
  store i32 %75, ptr %28, align 4
  br label %93

76:                                               ; preds = %52
  %77 = load ptr, ptr %26, align 8
  %78 = load i32, ptr %24, align 4
  %79 = sext i32 %78 to i64
  %80 = getelementptr inbounds i8, ptr %77, i64 %79
  %81 = load i8, ptr %80, align 1
  %82 = zext i8 %81 to i32
  %83 = load i32, ptr %29, align 4
  %84 = icmp sgt i32 %82, %83
  br i1 %84, label %85, label %92

85:                                               ; preds = %76
  %86 = load ptr, ptr %26, align 8
  %87 = load i32, ptr %24, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds i8, ptr %86, i64 %88
  %90 = load i8, ptr %89, align 1
  %91 = zext i8 %90 to i32
  store i32 %91, ptr %29, align 4
  br label %92

92:                                               ; preds = %85, %76
  br label %93

93:                                               ; preds = %92, %69
  br label %94

94:                                               ; preds = %93
  %95 = load i32, ptr %24, align 4
  %96 = add nsw i32 %95, 4
  store i32 %96, ptr %24, align 4
  br label %49, !llvm.loop !11

97:                                               ; preds = %49
  %98 = load i32, ptr %27, align 4
  %99 = add nsw i32 %98, 8
  %100 = ashr i32 %99, 4
  %101 = load i32, ptr %23, align 4
  %102 = sext i32 %101 to i64
  %103 = getelementptr inbounds [3 x i32], ptr %20, i64 0, i64 %102
  store i32 %100, ptr %103, align 4
  %104 = load i32, ptr %28, align 4
  %105 = load i32, ptr %23, align 4
  %106 = sext i32 %105 to i64
  %107 = getelementptr inbounds [3 x i32], ptr %21, i64 0, i64 %106
  store i32 %104, ptr %107, align 4
  %108 = load i32, ptr %29, align 4
  %109 = load i32, ptr %23, align 4
  %110 = sext i32 %109 to i64
  %111 = getelementptr inbounds [3 x i32], ptr %22, i64 0, i64 %110
  store i32 %108, ptr %111, align 4
  br label %112

112:                                              ; preds = %97
  %113 = load i32, ptr %23, align 4
  %114 = add nsw i32 %113, 1
  store i32 %114, ptr %23, align 4
  br label %37, !llvm.loop !12

115:                                              ; preds = %37
  store i32 0, ptr %24, align 4
  br label %116

116:                                              ; preds = %123, %115
  %117 = load i32, ptr %24, align 4
  %118 = icmp slt i32 %117, 6
  br i1 %118, label %119, label %126

119:                                              ; preds = %116
  %120 = load i32, ptr %24, align 4
  %121 = sext i32 %120 to i64
  %122 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 %121
  store i32 0, ptr %122, align 4
  br label %123

123:                                              ; preds = %119
  %124 = load i32, ptr %24, align 4
  %125 = add nsw i32 %124, 1
  store i32 %125, ptr %24, align 4
  br label %116, !llvm.loop !13

126:                                              ; preds = %116
  store i32 0, ptr %24, align 4
  br label %127

127:                                              ; preds = %200, %126
  %128 = load i32, ptr %24, align 4
  %129 = icmp slt i32 %128, 16
  br i1 %129, label %130, label %203

130:                                              ; preds = %127
  %131 = load ptr, ptr %4, align 8
  %132 = load i32, ptr %24, align 4
  %133 = mul nsw i32 %132, 4
  %134 = add nsw i32 %133, 0
  %135 = sext i32 %134 to i64
  %136 = getelementptr inbounds i8, ptr %131, i64 %135
  %137 = load i8, ptr %136, align 1
  %138 = zext i8 %137 to i32
  %139 = getelementptr inbounds [3 x i32], ptr %20, i64 0, i64 0
  %140 = load i32, ptr %139, align 4
  %141 = sub nsw i32 %138, %140
  store i32 %141, ptr %30, align 4
  %142 = load ptr, ptr %4, align 8
  %143 = load i32, ptr %24, align 4
  %144 = mul nsw i32 %143, 4
  %145 = add nsw i32 %144, 1
  %146 = sext i32 %145 to i64
  %147 = getelementptr inbounds i8, ptr %142, i64 %146
  %148 = load i8, ptr %147, align 1
  %149 = zext i8 %148 to i32
  %150 = getelementptr inbounds [3 x i32], ptr %20, i64 0, i64 1
  %151 = load i32, ptr %150, align 4
  %152 = sub nsw i32 %149, %151
  store i32 %152, ptr %31, align 4
  %153 = load ptr, ptr %4, align 8
  %154 = load i32, ptr %24, align 4
  %155 = mul nsw i32 %154, 4
  %156 = add nsw i32 %155, 2
  %157 = sext i32 %156 to i64
  %158 = getelementptr inbounds i8, ptr %153, i64 %157
  %159 = load i8, ptr %158, align 1
  %160 = zext i8 %159 to i32
  %161 = getelementptr inbounds [3 x i32], ptr %20, i64 0, i64 2
  %162 = load i32, ptr %161, align 4
  %163 = sub nsw i32 %160, %162
  store i32 %163, ptr %32, align 4
  %164 = load i32, ptr %30, align 4
  %165 = load i32, ptr %30, align 4
  %166 = mul nsw i32 %164, %165
  %167 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 0
  %168 = load i32, ptr %167, align 16
  %169 = add nsw i32 %168, %166
  store i32 %169, ptr %167, align 16
  %170 = load i32, ptr %30, align 4
  %171 = load i32, ptr %31, align 4
  %172 = mul nsw i32 %170, %171
  %173 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 1
  %174 = load i32, ptr %173, align 4
  %175 = add nsw i32 %174, %172
  store i32 %175, ptr %173, align 4
  %176 = load i32, ptr %30, align 4
  %177 = load i32, ptr %32, align 4
  %178 = mul nsw i32 %176, %177
  %179 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 2
  %180 = load i32, ptr %179, align 8
  %181 = add nsw i32 %180, %178
  store i32 %181, ptr %179, align 8
  %182 = load i32, ptr %31, align 4
  %183 = load i32, ptr %31, align 4
  %184 = mul nsw i32 %182, %183
  %185 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 3
  %186 = load i32, ptr %185, align 4
  %187 = add nsw i32 %186, %184
  store i32 %187, ptr %185, align 4
  %188 = load i32, ptr %31, align 4
  %189 = load i32, ptr %32, align 4
  %190 = mul nsw i32 %188, %189
  %191 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 4
  %192 = load i32, ptr %191, align 16
  %193 = add nsw i32 %192, %190
  store i32 %193, ptr %191, align 16
  %194 = load i32, ptr %32, align 4
  %195 = load i32, ptr %32, align 4
  %196 = mul nsw i32 %194, %195
  %197 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 5
  %198 = load i32, ptr %197, align 4
  %199 = add nsw i32 %198, %196
  store i32 %199, ptr %197, align 4
  br label %200

200:                                              ; preds = %130
  %201 = load i32, ptr %24, align 4
  %202 = add nsw i32 %201, 1
  store i32 %202, ptr %24, align 4
  br label %127, !llvm.loop !14

203:                                              ; preds = %127
  store i32 0, ptr %24, align 4
  br label %204

204:                                              ; preds = %217, %203
  %205 = load i32, ptr %24, align 4
  %206 = icmp slt i32 %205, 6
  br i1 %206, label %207, label %220

207:                                              ; preds = %204
  %208 = load i32, ptr %24, align 4
  %209 = sext i32 %208 to i64
  %210 = getelementptr inbounds [6 x i32], ptr %19, i64 0, i64 %209
  %211 = load i32, ptr %210, align 4
  %212 = sitofp i32 %211 to float
  %213 = fdiv float %212, 2.550000e+02
  %214 = load i32, ptr %24, align 4
  %215 = sext i32 %214 to i64
  %216 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 %215
  store float %213, ptr %216, align 4
  br label %217

217:                                              ; preds = %207
  %218 = load i32, ptr %24, align 4
  %219 = add nsw i32 %218, 1
  store i32 %219, ptr %24, align 4
  br label %204, !llvm.loop !15

220:                                              ; preds = %204
  %221 = getelementptr inbounds [3 x i32], ptr %22, i64 0, i64 0
  %222 = load i32, ptr %221, align 4
  %223 = getelementptr inbounds [3 x i32], ptr %21, i64 0, i64 0
  %224 = load i32, ptr %223, align 4
  %225 = sub nsw i32 %222, %224
  %226 = sitofp i32 %225 to float
  store float %226, ptr %16, align 4
  %227 = getelementptr inbounds [3 x i32], ptr %22, i64 0, i64 1
  %228 = load i32, ptr %227, align 4
  %229 = getelementptr inbounds [3 x i32], ptr %21, i64 0, i64 1
  %230 = load i32, ptr %229, align 4
  %231 = sub nsw i32 %228, %230
  %232 = sitofp i32 %231 to float
  store float %232, ptr %17, align 4
  %233 = getelementptr inbounds [3 x i32], ptr %22, i64 0, i64 2
  %234 = load i32, ptr %233, align 4
  %235 = getelementptr inbounds [3 x i32], ptr %21, i64 0, i64 2
  %236 = load i32, ptr %235, align 4
  %237 = sub nsw i32 %234, %236
  %238 = sitofp i32 %237 to float
  store float %238, ptr %18, align 4
  store i32 0, ptr %25, align 4
  br label %239

239:                                              ; preds = %282, %220
  %240 = load i32, ptr %25, align 4
  %241 = icmp slt i32 %240, 4
  br i1 %241, label %242, label %285

242:                                              ; preds = %239
  %243 = load float, ptr %16, align 4
  %244 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 0
  %245 = load float, ptr %244, align 16
  %246 = load float, ptr %17, align 4
  %247 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 1
  %248 = load float, ptr %247, align 4
  %249 = fmul float %246, %248
  %250 = call float @llvm.fmuladd.f32(float %243, float %245, float %249)
  %251 = load float, ptr %18, align 4
  %252 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 2
  %253 = load float, ptr %252, align 8
  %254 = call float @llvm.fmuladd.f32(float %251, float %253, float %250)
  store float %254, ptr %33, align 4
  %255 = load float, ptr %16, align 4
  %256 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 1
  %257 = load float, ptr %256, align 4
  %258 = load float, ptr %17, align 4
  %259 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 3
  %260 = load float, ptr %259, align 4
  %261 = fmul float %258, %260
  %262 = call float @llvm.fmuladd.f32(float %255, float %257, float %261)
  %263 = load float, ptr %18, align 4
  %264 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 4
  %265 = load float, ptr %264, align 16
  %266 = call float @llvm.fmuladd.f32(float %263, float %265, float %262)
  store float %266, ptr %34, align 4
  %267 = load float, ptr %16, align 4
  %268 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 2
  %269 = load float, ptr %268, align 8
  %270 = load float, ptr %17, align 4
  %271 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 4
  %272 = load float, ptr %271, align 16
  %273 = fmul float %270, %272
  %274 = call float @llvm.fmuladd.f32(float %267, float %269, float %273)
  %275 = load float, ptr %18, align 4
  %276 = getelementptr inbounds [6 x float], ptr %15, i64 0, i64 5
  %277 = load float, ptr %276, align 4
  %278 = call float @llvm.fmuladd.f32(float %275, float %277, float %274)
  store float %278, ptr %35, align 4
  %279 = load float, ptr %33, align 4
  store float %279, ptr %16, align 4
  %280 = load float, ptr %34, align 4
  store float %280, ptr %17, align 4
  %281 = load float, ptr %35, align 4
  store float %281, ptr %18, align 4
  br label %282

282:                                              ; preds = %242
  %283 = load i32, ptr %25, align 4
  %284 = add nsw i32 %283, 1
  store i32 %284, ptr %25, align 4
  br label %239, !llvm.loop !16

285:                                              ; preds = %239
  %286 = load float, ptr %16, align 4
  %287 = fpext float %286 to double
  %288 = call double @fabs(double noundef %287) #3
  store double %288, ptr %11, align 8
  %289 = load float, ptr %17, align 4
  %290 = fpext float %289 to double
  %291 = call double @fabs(double noundef %290) #3
  %292 = load double, ptr %11, align 8
  %293 = fcmp ogt double %291, %292
  br i1 %293, label %294, label %298

294:                                              ; preds = %285
  %295 = load float, ptr %17, align 4
  %296 = fpext float %295 to double
  %297 = call double @fabs(double noundef %296) #3
  store double %297, ptr %11, align 8
  br label %298

298:                                              ; preds = %294, %285
  %299 = load float, ptr %18, align 4
  %300 = fpext float %299 to double
  %301 = call double @fabs(double noundef %300) #3
  %302 = load double, ptr %11, align 8
  %303 = fcmp ogt double %301, %302
  br i1 %303, label %304, label %308

304:                                              ; preds = %298
  %305 = load float, ptr %18, align 4
  %306 = fpext float %305 to double
  %307 = call double @fabs(double noundef %306) #3
  store double %307, ptr %11, align 8
  br label %308

308:                                              ; preds = %304, %298
  %309 = load double, ptr %11, align 8
  %310 = fcmp olt double %309, 4.000000e+00
  br i1 %310, label %311, label %312

311:                                              ; preds = %308
  store i32 299, ptr %12, align 4
  store i32 587, ptr %13, align 4
  store i32 114, ptr %14, align 4
  br label %330

312:                                              ; preds = %308
  %313 = load double, ptr %11, align 8
  %314 = fdiv double 5.120000e+02, %313
  store double %314, ptr %11, align 8
  %315 = load float, ptr %16, align 4
  %316 = fpext float %315 to double
  %317 = load double, ptr %11, align 8
  %318 = fmul double %316, %317
  %319 = fptosi double %318 to i32
  store i32 %319, ptr %12, align 4
  %320 = load float, ptr %17, align 4
  %321 = fpext float %320 to double
  %322 = load double, ptr %11, align 8
  %323 = fmul double %321, %322
  %324 = fptosi double %323 to i32
  store i32 %324, ptr %13, align 4
  %325 = load float, ptr %18, align 4
  %326 = fpext float %325 to double
  %327 = load double, ptr %11, align 8
  %328 = fmul double %326, %327
  %329 = fptosi double %328 to i32
  store i32 %329, ptr %14, align 4
  br label %330

330:                                              ; preds = %312, %311
  %331 = load ptr, ptr %4, align 8
  store ptr %331, ptr %10, align 8
  store ptr %331, ptr %9, align 8
  %332 = load ptr, ptr %4, align 8
  %333 = getelementptr inbounds i8, ptr %332, i64 0
  %334 = load i8, ptr %333, align 1
  %335 = zext i8 %334 to i32
  %336 = load i32, ptr %12, align 4
  %337 = mul nsw i32 %335, %336
  %338 = load ptr, ptr %4, align 8
  %339 = getelementptr inbounds i8, ptr %338, i64 1
  %340 = load i8, ptr %339, align 1
  %341 = zext i8 %340 to i32
  %342 = load i32, ptr %13, align 4
  %343 = mul nsw i32 %341, %342
  %344 = add nsw i32 %337, %343
  %345 = load ptr, ptr %4, align 8
  %346 = getelementptr inbounds i8, ptr %345, i64 2
  %347 = load i8, ptr %346, align 1
  %348 = zext i8 %347 to i32
  %349 = load i32, ptr %14, align 4
  %350 = mul nsw i32 %348, %349
  %351 = add nsw i32 %344, %350
  store i32 %351, ptr %8, align 4
  store i32 %351, ptr %7, align 4
  store i32 1, ptr %24, align 4
  br label %352

352:                                              ; preds = %410, %330
  %353 = load i32, ptr %24, align 4
  %354 = icmp slt i32 %353, 16
  br i1 %354, label %355, label %413

355:                                              ; preds = %352
  %356 = load ptr, ptr %4, align 8
  %357 = load i32, ptr %24, align 4
  %358 = mul nsw i32 %357, 4
  %359 = add nsw i32 %358, 0
  %360 = sext i32 %359 to i64
  %361 = getelementptr inbounds i8, ptr %356, i64 %360
  %362 = load i8, ptr %361, align 1
  %363 = zext i8 %362 to i32
  %364 = load i32, ptr %12, align 4
  %365 = mul nsw i32 %363, %364
  %366 = load ptr, ptr %4, align 8
  %367 = load i32, ptr %24, align 4
  %368 = mul nsw i32 %367, 4
  %369 = add nsw i32 %368, 1
  %370 = sext i32 %369 to i64
  %371 = getelementptr inbounds i8, ptr %366, i64 %370
  %372 = load i8, ptr %371, align 1
  %373 = zext i8 %372 to i32
  %374 = load i32, ptr %13, align 4
  %375 = mul nsw i32 %373, %374
  %376 = add nsw i32 %365, %375
  %377 = load ptr, ptr %4, align 8
  %378 = load i32, ptr %24, align 4
  %379 = mul nsw i32 %378, 4
  %380 = add nsw i32 %379, 2
  %381 = sext i32 %380 to i64
  %382 = getelementptr inbounds i8, ptr %377, i64 %381
  %383 = load i8, ptr %382, align 1
  %384 = zext i8 %383 to i32
  %385 = load i32, ptr %14, align 4
  %386 = mul nsw i32 %384, %385
  %387 = add nsw i32 %376, %386
  store i32 %387, ptr %36, align 4
  %388 = load i32, ptr %36, align 4
  %389 = load i32, ptr %7, align 4
  %390 = icmp slt i32 %388, %389
  br i1 %390, label %391, label %398

391:                                              ; preds = %355
  %392 = load i32, ptr %36, align 4
  store i32 %392, ptr %7, align 4
  %393 = load ptr, ptr %4, align 8
  %394 = load i32, ptr %24, align 4
  %395 = mul nsw i32 %394, 4
  %396 = sext i32 %395 to i64
  %397 = getelementptr inbounds i8, ptr %393, i64 %396
  store ptr %397, ptr %9, align 8
  br label %398

398:                                              ; preds = %391, %355
  %399 = load i32, ptr %36, align 4
  %400 = load i32, ptr %8, align 4
  %401 = icmp sgt i32 %399, %400
  br i1 %401, label %402, label %409

402:                                              ; preds = %398
  %403 = load i32, ptr %36, align 4
  store i32 %403, ptr %8, align 4
  %404 = load ptr, ptr %4, align 8
  %405 = load i32, ptr %24, align 4
  %406 = mul nsw i32 %405, 4
  %407 = sext i32 %406 to i64
  %408 = getelementptr inbounds i8, ptr %404, i64 %407
  store ptr %408, ptr %10, align 8
  br label %409

409:                                              ; preds = %402, %398
  br label %410

410:                                              ; preds = %409
  %411 = load i32, ptr %24, align 4
  %412 = add nsw i32 %411, 1
  store i32 %412, ptr %24, align 4
  br label %352, !llvm.loop !17

413:                                              ; preds = %352
  %414 = load ptr, ptr %10, align 8
  %415 = getelementptr inbounds i8, ptr %414, i64 0
  %416 = load i8, ptr %415, align 1
  %417 = zext i8 %416 to i32
  %418 = load ptr, ptr %10, align 8
  %419 = getelementptr inbounds i8, ptr %418, i64 1
  %420 = load i8, ptr %419, align 1
  %421 = zext i8 %420 to i32
  %422 = load ptr, ptr %10, align 8
  %423 = getelementptr inbounds i8, ptr %422, i64 2
  %424 = load i8, ptr %423, align 1
  %425 = zext i8 %424 to i32
  %426 = call zeroext i16 @stb__As16Bit(i32 noundef %417, i32 noundef %421, i32 noundef %425) #3
  %427 = load ptr, ptr %5, align 8
  store i16 %426, ptr %427, align 2
  %428 = load ptr, ptr %9, align 8
  %429 = getelementptr inbounds i8, ptr %428, i64 0
  %430 = load i8, ptr %429, align 1
  %431 = zext i8 %430 to i32
  %432 = load ptr, ptr %9, align 8
  %433 = getelementptr inbounds i8, ptr %432, i64 1
  %434 = load i8, ptr %433, align 1
  %435 = zext i8 %434 to i32
  %436 = load ptr, ptr %9, align 8
  %437 = getelementptr inbounds i8, ptr %436, i64 2
  %438 = load i8, ptr %437, align 1
  %439 = zext i8 %438 to i32
  %440 = call zeroext i16 @stb__As16Bit(i32 noundef %431, i32 noundef %435, i32 noundef %439) #3
  %441 = load ptr, ptr %6, align 8
  store i16 %440, ptr %441, align 2
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stb__EvalColors(ptr noundef %0, i16 noundef zeroext %1, i16 noundef zeroext %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i16, align 2
  %6 = alloca i16, align 2
  store ptr %0, ptr %4, align 8
  store i16 %1, ptr %5, align 2
  store i16 %2, ptr %6, align 2
  %7 = load ptr, ptr %4, align 8
  %8 = getelementptr inbounds i8, ptr %7, i64 0
  %9 = load i16, ptr %5, align 2
  call void @stb__From16Bit(ptr noundef %8, i16 noundef zeroext %9) #3
  %10 = load ptr, ptr %4, align 8
  %11 = getelementptr inbounds i8, ptr %10, i64 4
  %12 = load i16, ptr %6, align 2
  call void @stb__From16Bit(ptr noundef %11, i16 noundef zeroext %12) #3
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds i8, ptr %13, i64 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds i8, ptr %15, i64 0
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds i8, ptr %17, i64 4
  call void @stb__Lerp13RGB(ptr noundef %14, ptr noundef %16, ptr noundef %18) #3
  %19 = load ptr, ptr %4, align 8
  %20 = getelementptr inbounds i8, ptr %19, i64 12
  %21 = load ptr, ptr %4, align 8
  %22 = getelementptr inbounds i8, ptr %21, i64 4
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds i8, ptr %23, i64 0
  call void @stb__Lerp13RGB(ptr noundef %20, ptr noundef %22, ptr noundef %24) #3
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stb__MatchColorsBlock(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca [16 x i32], align 16
  %10 = alloca [4 x i32], align 16
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  store i32 0, ptr %5, align 4
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds i8, ptr %16, i64 0
  %18 = load i8, ptr %17, align 1
  %19 = zext i8 %18 to i32
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds i8, ptr %20, i64 4
  %22 = load i8, ptr %21, align 1
  %23 = zext i8 %22 to i32
  %24 = sub nsw i32 %19, %23
  store i32 %24, ptr %6, align 4
  %25 = load ptr, ptr %4, align 8
  %26 = getelementptr inbounds i8, ptr %25, i64 1
  %27 = load i8, ptr %26, align 1
  %28 = zext i8 %27 to i32
  %29 = load ptr, ptr %4, align 8
  %30 = getelementptr inbounds i8, ptr %29, i64 5
  %31 = load i8, ptr %30, align 1
  %32 = zext i8 %31 to i32
  %33 = sub nsw i32 %28, %32
  store i32 %33, ptr %7, align 4
  %34 = load ptr, ptr %4, align 8
  %35 = getelementptr inbounds i8, ptr %34, i64 2
  %36 = load i8, ptr %35, align 1
  %37 = zext i8 %36 to i32
  %38 = load ptr, ptr %4, align 8
  %39 = getelementptr inbounds i8, ptr %38, i64 6
  %40 = load i8, ptr %39, align 1
  %41 = zext i8 %40 to i32
  %42 = sub nsw i32 %37, %41
  store i32 %42, ptr %8, align 4
  store i32 0, ptr %11, align 4
  br label %43

43:                                               ; preds = %82, %2
  %44 = load i32, ptr %11, align 4
  %45 = icmp slt i32 %44, 16
  br i1 %45, label %46, label %85

46:                                               ; preds = %43
  %47 = load ptr, ptr %3, align 8
  %48 = load i32, ptr %11, align 4
  %49 = mul nsw i32 %48, 4
  %50 = add nsw i32 %49, 0
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i8, ptr %47, i64 %51
  %53 = load i8, ptr %52, align 1
  %54 = zext i8 %53 to i32
  %55 = load i32, ptr %6, align 4
  %56 = mul nsw i32 %54, %55
  %57 = load ptr, ptr %3, align 8
  %58 = load i32, ptr %11, align 4
  %59 = mul nsw i32 %58, 4
  %60 = add nsw i32 %59, 1
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds i8, ptr %57, i64 %61
  %63 = load i8, ptr %62, align 1
  %64 = zext i8 %63 to i32
  %65 = load i32, ptr %7, align 4
  %66 = mul nsw i32 %64, %65
  %67 = add nsw i32 %56, %66
  %68 = load ptr, ptr %3, align 8
  %69 = load i32, ptr %11, align 4
  %70 = mul nsw i32 %69, 4
  %71 = add nsw i32 %70, 2
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds i8, ptr %68, i64 %72
  %74 = load i8, ptr %73, align 1
  %75 = zext i8 %74 to i32
  %76 = load i32, ptr %8, align 4
  %77 = mul nsw i32 %75, %76
  %78 = add nsw i32 %67, %77
  %79 = load i32, ptr %11, align 4
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds [16 x i32], ptr %9, i64 0, i64 %80
  store i32 %78, ptr %81, align 4
  br label %82

82:                                               ; preds = %46
  %83 = load i32, ptr %11, align 4
  %84 = add nsw i32 %83, 1
  store i32 %84, ptr %11, align 4
  br label %43, !llvm.loop !18

85:                                               ; preds = %43
  store i32 0, ptr %11, align 4
  br label %86

86:                                               ; preds = %125, %85
  %87 = load i32, ptr %11, align 4
  %88 = icmp slt i32 %87, 4
  br i1 %88, label %89, label %128

89:                                               ; preds = %86
  %90 = load ptr, ptr %4, align 8
  %91 = load i32, ptr %11, align 4
  %92 = mul nsw i32 %91, 4
  %93 = add nsw i32 %92, 0
  %94 = sext i32 %93 to i64
  %95 = getelementptr inbounds i8, ptr %90, i64 %94
  %96 = load i8, ptr %95, align 1
  %97 = zext i8 %96 to i32
  %98 = load i32, ptr %6, align 4
  %99 = mul nsw i32 %97, %98
  %100 = load ptr, ptr %4, align 8
  %101 = load i32, ptr %11, align 4
  %102 = mul nsw i32 %101, 4
  %103 = add nsw i32 %102, 1
  %104 = sext i32 %103 to i64
  %105 = getelementptr inbounds i8, ptr %100, i64 %104
  %106 = load i8, ptr %105, align 1
  %107 = zext i8 %106 to i32
  %108 = load i32, ptr %7, align 4
  %109 = mul nsw i32 %107, %108
  %110 = add nsw i32 %99, %109
  %111 = load ptr, ptr %4, align 8
  %112 = load i32, ptr %11, align 4
  %113 = mul nsw i32 %112, 4
  %114 = add nsw i32 %113, 2
  %115 = sext i32 %114 to i64
  %116 = getelementptr inbounds i8, ptr %111, i64 %115
  %117 = load i8, ptr %116, align 1
  %118 = zext i8 %117 to i32
  %119 = load i32, ptr %8, align 4
  %120 = mul nsw i32 %118, %119
  %121 = add nsw i32 %110, %120
  %122 = load i32, ptr %11, align 4
  %123 = sext i32 %122 to i64
  %124 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 %123
  store i32 %121, ptr %124, align 4
  br label %125

125:                                              ; preds = %89
  %126 = load i32, ptr %11, align 4
  %127 = add nsw i32 %126, 1
  store i32 %127, ptr %11, align 4
  br label %86, !llvm.loop !19

128:                                              ; preds = %86
  %129 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 1
  %130 = load i32, ptr %129, align 4
  %131 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 3
  %132 = load i32, ptr %131, align 4
  %133 = add nsw i32 %130, %132
  store i32 %133, ptr %12, align 4
  %134 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 3
  %135 = load i32, ptr %134, align 4
  %136 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 2
  %137 = load i32, ptr %136, align 8
  %138 = add nsw i32 %135, %137
  store i32 %138, ptr %13, align 4
  %139 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 2
  %140 = load i32, ptr %139, align 8
  %141 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 0
  %142 = load i32, ptr %141, align 16
  %143 = add nsw i32 %140, %142
  store i32 %143, ptr %14, align 4
  store i32 15, ptr %11, align 4
  br label %144

144:                                              ; preds = %175, %128
  %145 = load i32, ptr %11, align 4
  %146 = icmp sge i32 %145, 0
  br i1 %146, label %147, label %178

147:                                              ; preds = %144
  %148 = load i32, ptr %11, align 4
  %149 = sext i32 %148 to i64
  %150 = getelementptr inbounds [16 x i32], ptr %9, i64 0, i64 %149
  %151 = load i32, ptr %150, align 4
  %152 = mul nsw i32 %151, 2
  store i32 %152, ptr %15, align 4
  %153 = load i32, ptr %5, align 4
  %154 = shl i32 %153, 2
  store i32 %154, ptr %5, align 4
  %155 = load i32, ptr %15, align 4
  %156 = load i32, ptr %13, align 4
  %157 = icmp slt i32 %155, %156
  br i1 %157, label %158, label %166

158:                                              ; preds = %147
  %159 = load i32, ptr %15, align 4
  %160 = load i32, ptr %12, align 4
  %161 = icmp slt i32 %159, %160
  %162 = zext i1 %161 to i64
  %163 = select i1 %161, i32 1, i32 3
  %164 = load i32, ptr %5, align 4
  %165 = or i32 %164, %163
  store i32 %165, ptr %5, align 4
  br label %174

166:                                              ; preds = %147
  %167 = load i32, ptr %15, align 4
  %168 = load i32, ptr %14, align 4
  %169 = icmp slt i32 %167, %168
  %170 = zext i1 %169 to i64
  %171 = select i1 %169, i32 2, i32 0
  %172 = load i32, ptr %5, align 4
  %173 = or i32 %172, %171
  store i32 %173, ptr %5, align 4
  br label %174

174:                                              ; preds = %166, %158
  br label %175

175:                                              ; preds = %174
  %176 = load i32, ptr %11, align 4
  %177 = add nsw i32 %176, -1
  store i32 %177, ptr %11, align 4
  br label %144, !llvm.loop !20

178:                                              ; preds = %144
  %179 = load i32, ptr %5, align 4
  ret i32 %179
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stb__RefineBlock(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca float, align 4
  %10 = alloca i16, align 2
  %11 = alloca i16, align 2
  %12 = alloca i16, align 2
  %13 = alloca i16, align 2
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  store i32 0, ptr %15, align 4
  %34 = load i32, ptr %8, align 4
  store i32 %34, ptr %25, align 4
  %35 = load ptr, ptr %7, align 8
  %36 = load i16, ptr %35, align 2
  store i16 %36, ptr %10, align 2
  %37 = load ptr, ptr %6, align 8
  %38 = load i16, ptr %37, align 2
  store i16 %38, ptr %11, align 2
  %39 = load i32, ptr %8, align 4
  %40 = load i32, ptr %8, align 4
  %41 = shl i32 %40, 2
  %42 = xor i32 %39, %41
  %43 = icmp ult i32 %42, 4
  br i1 %43, label %44, label %135

44:                                               ; preds = %4
  store i32 8, ptr %26, align 4
  store i32 8, ptr %27, align 4
  store i32 8, ptr %28, align 4
  store i32 0, ptr %14, align 4
  br label %45

45:                                               ; preds = %79, %44
  %46 = load i32, ptr %14, align 4
  %47 = icmp slt i32 %46, 16
  br i1 %47, label %48, label %82

48:                                               ; preds = %45
  %49 = load ptr, ptr %5, align 8
  %50 = load i32, ptr %14, align 4
  %51 = mul nsw i32 %50, 4
  %52 = add nsw i32 %51, 0
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds i8, ptr %49, i64 %53
  %55 = load i8, ptr %54, align 1
  %56 = zext i8 %55 to i32
  %57 = load i32, ptr %26, align 4
  %58 = add nsw i32 %57, %56
  store i32 %58, ptr %26, align 4
  %59 = load ptr, ptr %5, align 8
  %60 = load i32, ptr %14, align 4
  %61 = mul nsw i32 %60, 4
  %62 = add nsw i32 %61, 1
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds i8, ptr %59, i64 %63
  %65 = load i8, ptr %64, align 1
  %66 = zext i8 %65 to i32
  %67 = load i32, ptr %27, align 4
  %68 = add nsw i32 %67, %66
  store i32 %68, ptr %27, align 4
  %69 = load ptr, ptr %5, align 8
  %70 = load i32, ptr %14, align 4
  %71 = mul nsw i32 %70, 4
  %72 = add nsw i32 %71, 2
  %73 = sext i32 %72 to i64
  %74 = getelementptr inbounds i8, ptr %69, i64 %73
  %75 = load i8, ptr %74, align 1
  %76 = zext i8 %75 to i32
  %77 = load i32, ptr %28, align 4
  %78 = add nsw i32 %77, %76
  store i32 %78, ptr %28, align 4
  br label %79

79:                                               ; preds = %48
  %80 = load i32, ptr %14, align 4
  %81 = add nsw i32 %80, 1
  store i32 %81, ptr %14, align 4
  br label %45, !llvm.loop !21

82:                                               ; preds = %45
  %83 = load i32, ptr %26, align 4
  %84 = ashr i32 %83, 4
  store i32 %84, ptr %26, align 4
  %85 = load i32, ptr %27, align 4
  %86 = ashr i32 %85, 4
  store i32 %86, ptr %27, align 4
  %87 = load i32, ptr %28, align 4
  %88 = ashr i32 %87, 4
  store i32 %88, ptr %28, align 4
  %89 = load i32, ptr %26, align 4
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %90
  %92 = getelementptr inbounds [2 x i8], ptr %91, i64 0, i64 0
  %93 = load i8, ptr %92, align 2
  %94 = zext i8 %93 to i32
  %95 = shl i32 %94, 11
  %96 = load i32, ptr %27, align 4
  %97 = sext i32 %96 to i64
  %98 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch6, i64 0, i64 %97
  %99 = getelementptr inbounds [2 x i8], ptr %98, i64 0, i64 0
  %100 = load i8, ptr %99, align 2
  %101 = zext i8 %100 to i32
  %102 = shl i32 %101, 5
  %103 = or i32 %95, %102
  %104 = load i32, ptr %28, align 4
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %105
  %107 = getelementptr inbounds [2 x i8], ptr %106, i64 0, i64 0
  %108 = load i8, ptr %107, align 2
  %109 = zext i8 %108 to i32
  %110 = or i32 %103, %109
  %111 = trunc i32 %110 to i16
  store i16 %111, ptr %13, align 2
  %112 = load i32, ptr %26, align 4
  %113 = sext i32 %112 to i64
  %114 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %113
  %115 = getelementptr inbounds [2 x i8], ptr %114, i64 0, i64 1
  %116 = load i8, ptr %115, align 1
  %117 = zext i8 %116 to i32
  %118 = shl i32 %117, 11
  %119 = load i32, ptr %27, align 4
  %120 = sext i32 %119 to i64
  %121 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch6, i64 0, i64 %120
  %122 = getelementptr inbounds [2 x i8], ptr %121, i64 0, i64 1
  %123 = load i8, ptr %122, align 1
  %124 = zext i8 %123 to i32
  %125 = shl i32 %124, 5
  %126 = or i32 %118, %125
  %127 = load i32, ptr %28, align 4
  %128 = sext i32 %127 to i64
  %129 = getelementptr inbounds [256 x [2 x i8]], ptr @stb__OMatch5, i64 0, i64 %128
  %130 = getelementptr inbounds [2 x i8], ptr %129, i64 0, i64 1
  %131 = load i8, ptr %130, align 1
  %132 = zext i8 %131 to i32
  %133 = or i32 %126, %132
  %134 = trunc i32 %133 to i16
  store i16 %134, ptr %12, align 2
  br label %331

135:                                              ; preds = %4
  store i32 0, ptr %21, align 4
  store i32 0, ptr %20, align 4
  store i32 0, ptr %19, align 4
  store i32 0, ptr %24, align 4
  store i32 0, ptr %23, align 4
  store i32 0, ptr %22, align 4
  store i32 0, ptr %14, align 4
  br label %136

136:                                              ; preds = %200, %135
  %137 = load i32, ptr %14, align 4
  %138 = icmp slt i32 %137, 16
  br i1 %138, label %139, label %205

139:                                              ; preds = %136
  %140 = load i32, ptr %25, align 4
  %141 = and i32 %140, 3
  store i32 %141, ptr %29, align 4
  %142 = load i32, ptr %29, align 4
  %143 = sext i32 %142 to i64
  %144 = getelementptr inbounds [4 x i32], ptr @stb__RefineBlock.w1Tab, i64 0, i64 %143
  %145 = load i32, ptr %144, align 4
  store i32 %145, ptr %30, align 4
  %146 = load ptr, ptr %5, align 8
  %147 = load i32, ptr %14, align 4
  %148 = mul nsw i32 %147, 4
  %149 = add nsw i32 %148, 0
  %150 = sext i32 %149 to i64
  %151 = getelementptr inbounds i8, ptr %146, i64 %150
  %152 = load i8, ptr %151, align 1
  %153 = zext i8 %152 to i32
  store i32 %153, ptr %31, align 4
  %154 = load ptr, ptr %5, align 8
  %155 = load i32, ptr %14, align 4
  %156 = mul nsw i32 %155, 4
  %157 = add nsw i32 %156, 1
  %158 = sext i32 %157 to i64
  %159 = getelementptr inbounds i8, ptr %154, i64 %158
  %160 = load i8, ptr %159, align 1
  %161 = zext i8 %160 to i32
  store i32 %161, ptr %32, align 4
  %162 = load ptr, ptr %5, align 8
  %163 = load i32, ptr %14, align 4
  %164 = mul nsw i32 %163, 4
  %165 = add nsw i32 %164, 2
  %166 = sext i32 %165 to i64
  %167 = getelementptr inbounds i8, ptr %162, i64 %166
  %168 = load i8, ptr %167, align 1
  %169 = zext i8 %168 to i32
  store i32 %169, ptr %33, align 4
  %170 = load i32, ptr %29, align 4
  %171 = sext i32 %170 to i64
  %172 = getelementptr inbounds [4 x i32], ptr @stb__RefineBlock.prods, i64 0, i64 %171
  %173 = load i32, ptr %172, align 4
  %174 = load i32, ptr %15, align 4
  %175 = add nsw i32 %174, %173
  store i32 %175, ptr %15, align 4
  %176 = load i32, ptr %30, align 4
  %177 = load i32, ptr %31, align 4
  %178 = mul nsw i32 %176, %177
  %179 = load i32, ptr %19, align 4
  %180 = add nsw i32 %179, %178
  store i32 %180, ptr %19, align 4
  %181 = load i32, ptr %30, align 4
  %182 = load i32, ptr %32, align 4
  %183 = mul nsw i32 %181, %182
  %184 = load i32, ptr %20, align 4
  %185 = add nsw i32 %184, %183
  store i32 %185, ptr %20, align 4
  %186 = load i32, ptr %30, align 4
  %187 = load i32, ptr %33, align 4
  %188 = mul nsw i32 %186, %187
  %189 = load i32, ptr %21, align 4
  %190 = add nsw i32 %189, %188
  store i32 %190, ptr %21, align 4
  %191 = load i32, ptr %31, align 4
  %192 = load i32, ptr %22, align 4
  %193 = add nsw i32 %192, %191
  store i32 %193, ptr %22, align 4
  %194 = load i32, ptr %32, align 4
  %195 = load i32, ptr %23, align 4
  %196 = add nsw i32 %195, %194
  store i32 %196, ptr %23, align 4
  %197 = load i32, ptr %33, align 4
  %198 = load i32, ptr %24, align 4
  %199 = add nsw i32 %198, %197
  store i32 %199, ptr %24, align 4
  br label %200

200:                                              ; preds = %139
  %201 = load i32, ptr %14, align 4
  %202 = add nsw i32 %201, 1
  store i32 %202, ptr %14, align 4
  %203 = load i32, ptr %25, align 4
  %204 = lshr i32 %203, 2
  store i32 %204, ptr %25, align 4
  br label %136, !llvm.loop !22

205:                                              ; preds = %136
  %206 = load i32, ptr %22, align 4
  %207 = mul nsw i32 3, %206
  %208 = load i32, ptr %19, align 4
  %209 = sub nsw i32 %207, %208
  store i32 %209, ptr %22, align 4
  %210 = load i32, ptr %23, align 4
  %211 = mul nsw i32 3, %210
  %212 = load i32, ptr %20, align 4
  %213 = sub nsw i32 %211, %212
  store i32 %213, ptr %23, align 4
  %214 = load i32, ptr %24, align 4
  %215 = mul nsw i32 3, %214
  %216 = load i32, ptr %21, align 4
  %217 = sub nsw i32 %215, %216
  store i32 %217, ptr %24, align 4
  %218 = load i32, ptr %15, align 4
  %219 = ashr i32 %218, 16
  store i32 %219, ptr %16, align 4
  %220 = load i32, ptr %15, align 4
  %221 = ashr i32 %220, 8
  %222 = and i32 %221, 255
  store i32 %222, ptr %18, align 4
  %223 = load i32, ptr %15, align 4
  %224 = ashr i32 %223, 0
  %225 = and i32 %224, 255
  store i32 %225, ptr %17, align 4
  %226 = load i32, ptr %16, align 4
  %227 = load i32, ptr %18, align 4
  %228 = mul nsw i32 %226, %227
  %229 = load i32, ptr %17, align 4
  %230 = load i32, ptr %17, align 4
  %231 = mul nsw i32 %229, %230
  %232 = sub nsw i32 %228, %231
  %233 = sitofp i32 %232 to float
  %234 = fdiv float 0x3F88181820000000, %233
  store float %234, ptr %9, align 4
  %235 = load i32, ptr %19, align 4
  %236 = load i32, ptr %18, align 4
  %237 = mul nsw i32 %235, %236
  %238 = load i32, ptr %22, align 4
  %239 = load i32, ptr %17, align 4
  %240 = mul nsw i32 %238, %239
  %241 = sub nsw i32 %237, %240
  %242 = sitofp i32 %241 to float
  %243 = load float, ptr %9, align 4
  %244 = fmul float %242, %243
  %245 = call zeroext i16 @stb__Quantize5(float noundef %244) #3
  %246 = zext i16 %245 to i32
  %247 = shl i32 %246, 11
  %248 = trunc i32 %247 to i16
  store i16 %248, ptr %13, align 2
  %249 = load i32, ptr %20, align 4
  %250 = load i32, ptr %18, align 4
  %251 = mul nsw i32 %249, %250
  %252 = load i32, ptr %23, align 4
  %253 = load i32, ptr %17, align 4
  %254 = mul nsw i32 %252, %253
  %255 = sub nsw i32 %251, %254
  %256 = sitofp i32 %255 to float
  %257 = load float, ptr %9, align 4
  %258 = fmul float %256, %257
  %259 = call zeroext i16 @stb__Quantize6(float noundef %258) #3
  %260 = zext i16 %259 to i32
  %261 = shl i32 %260, 5
  %262 = load i16, ptr %13, align 2
  %263 = zext i16 %262 to i32
  %264 = or i32 %263, %261
  %265 = trunc i32 %264 to i16
  store i16 %265, ptr %13, align 2
  %266 = load i32, ptr %21, align 4
  %267 = load i32, ptr %18, align 4
  %268 = mul nsw i32 %266, %267
  %269 = load i32, ptr %24, align 4
  %270 = load i32, ptr %17, align 4
  %271 = mul nsw i32 %269, %270
  %272 = sub nsw i32 %268, %271
  %273 = sitofp i32 %272 to float
  %274 = load float, ptr %9, align 4
  %275 = fmul float %273, %274
  %276 = call zeroext i16 @stb__Quantize5(float noundef %275) #3
  %277 = zext i16 %276 to i32
  %278 = shl i32 %277, 0
  %279 = load i16, ptr %13, align 2
  %280 = zext i16 %279 to i32
  %281 = or i32 %280, %278
  %282 = trunc i32 %281 to i16
  store i16 %282, ptr %13, align 2
  %283 = load i32, ptr %22, align 4
  %284 = load i32, ptr %16, align 4
  %285 = mul nsw i32 %283, %284
  %286 = load i32, ptr %19, align 4
  %287 = load i32, ptr %17, align 4
  %288 = mul nsw i32 %286, %287
  %289 = sub nsw i32 %285, %288
  %290 = sitofp i32 %289 to float
  %291 = load float, ptr %9, align 4
  %292 = fmul float %290, %291
  %293 = call zeroext i16 @stb__Quantize5(float noundef %292) #3
  %294 = zext i16 %293 to i32
  %295 = shl i32 %294, 11
  %296 = trunc i32 %295 to i16
  store i16 %296, ptr %12, align 2
  %297 = load i32, ptr %23, align 4
  %298 = load i32, ptr %16, align 4
  %299 = mul nsw i32 %297, %298
  %300 = load i32, ptr %20, align 4
  %301 = load i32, ptr %17, align 4
  %302 = mul nsw i32 %300, %301
  %303 = sub nsw i32 %299, %302
  %304 = sitofp i32 %303 to float
  %305 = load float, ptr %9, align 4
  %306 = fmul float %304, %305
  %307 = call zeroext i16 @stb__Quantize6(float noundef %306) #3
  %308 = zext i16 %307 to i32
  %309 = shl i32 %308, 5
  %310 = load i16, ptr %12, align 2
  %311 = zext i16 %310 to i32
  %312 = or i32 %311, %309
  %313 = trunc i32 %312 to i16
  store i16 %313, ptr %12, align 2
  %314 = load i32, ptr %24, align 4
  %315 = load i32, ptr %16, align 4
  %316 = mul nsw i32 %314, %315
  %317 = load i32, ptr %21, align 4
  %318 = load i32, ptr %17, align 4
  %319 = mul nsw i32 %317, %318
  %320 = sub nsw i32 %316, %319
  %321 = sitofp i32 %320 to float
  %322 = load float, ptr %9, align 4
  %323 = fmul float %321, %322
  %324 = call zeroext i16 @stb__Quantize5(float noundef %323) #3
  %325 = zext i16 %324 to i32
  %326 = shl i32 %325, 0
  %327 = load i16, ptr %12, align 2
  %328 = zext i16 %327 to i32
  %329 = or i32 %328, %326
  %330 = trunc i32 %329 to i16
  store i16 %330, ptr %12, align 2
  br label %331

331:                                              ; preds = %205, %82
  %332 = load i16, ptr %12, align 2
  %333 = load ptr, ptr %7, align 8
  store i16 %332, ptr %333, align 2
  %334 = load i16, ptr %13, align 2
  %335 = load ptr, ptr %6, align 8
  store i16 %334, ptr %335, align 2
  %336 = load i16, ptr %10, align 2
  %337 = zext i16 %336 to i32
  %338 = load i16, ptr %12, align 2
  %339 = zext i16 %338 to i32
  %340 = icmp ne i32 %337, %339
  br i1 %340, label %347, label %341

341:                                              ; preds = %331
  %342 = load i16, ptr %11, align 2
  %343 = zext i16 %342 to i32
  %344 = load i16, ptr %13, align 2
  %345 = zext i16 %344 to i32
  %346 = icmp ne i32 %343, %345
  br label %347

347:                                              ; preds = %341, %331
  %348 = phi i1 [ true, %331 ], [ %346, %341 ]
  %349 = zext i1 %348 to i32
  ret i32 %349
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #2

declare dso_local double @fabs(double noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @stb__As16Bit(i32 noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %4, align 4
  %8 = call i32 @stb__Mul8Bit(i32 noundef %7, i32 noundef 31) #3
  %9 = shl i32 %8, 11
  %10 = load i32, ptr %5, align 4
  %11 = call i32 @stb__Mul8Bit(i32 noundef %10, i32 noundef 63) #3
  %12 = shl i32 %11, 5
  %13 = add nsw i32 %9, %12
  %14 = load i32, ptr %6, align 4
  %15 = call i32 @stb__Mul8Bit(i32 noundef %14, i32 noundef 31) #3
  %16 = add nsw i32 %13, %15
  %17 = trunc i32 %16 to i16
  ret i16 %17
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stb__Mul8Bit(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %6 = load i32, ptr %3, align 4
  %7 = load i32, ptr %4, align 4
  %8 = mul nsw i32 %6, %7
  %9 = add nsw i32 %8, 128
  store i32 %9, ptr %5, align 4
  %10 = load i32, ptr %5, align 4
  %11 = load i32, ptr %5, align 4
  %12 = ashr i32 %11, 8
  %13 = add nsw i32 %10, %12
  %14 = ashr i32 %13, 8
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stb__From16Bit(ptr noundef %0, i16 noundef zeroext %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i16, align 2
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i16 %1, ptr %4, align 2
  %8 = load i16, ptr %4, align 2
  %9 = zext i16 %8 to i32
  %10 = and i32 %9, 63488
  %11 = ashr i32 %10, 11
  store i32 %11, ptr %5, align 4
  %12 = load i16, ptr %4, align 2
  %13 = zext i16 %12 to i32
  %14 = and i32 %13, 2016
  %15 = ashr i32 %14, 5
  store i32 %15, ptr %6, align 4
  %16 = load i16, ptr %4, align 2
  %17 = zext i16 %16 to i32
  %18 = and i32 %17, 31
  %19 = ashr i32 %18, 0
  store i32 %19, ptr %7, align 4
  %20 = load i32, ptr %5, align 4
  %21 = mul nsw i32 %20, 33
  %22 = ashr i32 %21, 2
  %23 = trunc i32 %22 to i8
  %24 = load ptr, ptr %3, align 8
  %25 = getelementptr inbounds i8, ptr %24, i64 0
  store i8 %23, ptr %25, align 1
  %26 = load i32, ptr %6, align 4
  %27 = mul nsw i32 %26, 65
  %28 = ashr i32 %27, 4
  %29 = trunc i32 %28 to i8
  %30 = load ptr, ptr %3, align 8
  %31 = getelementptr inbounds i8, ptr %30, i64 1
  store i8 %29, ptr %31, align 1
  %32 = load i32, ptr %7, align 4
  %33 = mul nsw i32 %32, 33
  %34 = ashr i32 %33, 2
  %35 = trunc i32 %34 to i8
  %36 = load ptr, ptr %3, align 8
  %37 = getelementptr inbounds i8, ptr %36, i64 2
  store i8 %35, ptr %37, align 1
  %38 = load ptr, ptr %3, align 8
  %39 = getelementptr inbounds i8, ptr %38, i64 3
  store i8 0, ptr %39, align 1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stb__Lerp13RGB(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = getelementptr inbounds i8, ptr %7, i64 0
  %9 = load i8, ptr %8, align 1
  %10 = zext i8 %9 to i32
  %11 = load ptr, ptr %6, align 8
  %12 = getelementptr inbounds i8, ptr %11, i64 0
  %13 = load i8, ptr %12, align 1
  %14 = zext i8 %13 to i32
  %15 = call i32 @stb__Lerp13(i32 noundef %10, i32 noundef %14) #3
  %16 = trunc i32 %15 to i8
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds i8, ptr %17, i64 0
  store i8 %16, ptr %18, align 1
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds i8, ptr %19, i64 1
  %21 = load i8, ptr %20, align 1
  %22 = zext i8 %21 to i32
  %23 = load ptr, ptr %6, align 8
  %24 = getelementptr inbounds i8, ptr %23, i64 1
  %25 = load i8, ptr %24, align 1
  %26 = zext i8 %25 to i32
  %27 = call i32 @stb__Lerp13(i32 noundef %22, i32 noundef %26) #3
  %28 = trunc i32 %27 to i8
  %29 = load ptr, ptr %4, align 8
  %30 = getelementptr inbounds i8, ptr %29, i64 1
  store i8 %28, ptr %30, align 1
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds i8, ptr %31, i64 2
  %33 = load i8, ptr %32, align 1
  %34 = zext i8 %33 to i32
  %35 = load ptr, ptr %6, align 8
  %36 = getelementptr inbounds i8, ptr %35, i64 2
  %37 = load i8, ptr %36, align 1
  %38 = zext i8 %37 to i32
  %39 = call i32 @stb__Lerp13(i32 noundef %34, i32 noundef %38) #3
  %40 = trunc i32 %39 to i8
  %41 = load ptr, ptr %4, align 8
  %42 = getelementptr inbounds i8, ptr %41, i64 2
  store i8 %40, ptr %42, align 1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stb__Lerp13(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = mul nsw i32 2, %5
  %7 = load i32, ptr %4, align 4
  %8 = add nsw i32 %6, %7
  %9 = sdiv i32 %8, 3
  ret i32 %9
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @stb__Quantize5(float noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca i16, align 2
  store float %0, ptr %2, align 4
  %4 = load float, ptr %2, align 4
  %5 = fcmp olt float %4, 0.000000e+00
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  br label %15

7:                                                ; preds = %1
  %8 = load float, ptr %2, align 4
  %9 = fcmp ogt float %8, 1.000000e+00
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  br label %13

11:                                               ; preds = %7
  %12 = load float, ptr %2, align 4
  br label %13

13:                                               ; preds = %11, %10
  %14 = phi float [ 1.000000e+00, %10 ], [ %12, %11 ]
  br label %15

15:                                               ; preds = %13, %6
  %16 = phi float [ 0.000000e+00, %6 ], [ %14, %13 ]
  store float %16, ptr %2, align 4
  %17 = load float, ptr %2, align 4
  %18 = fmul float %17, 3.100000e+01
  %19 = fptoui float %18 to i16
  store i16 %19, ptr %3, align 2
  %20 = load float, ptr %2, align 4
  %21 = load i16, ptr %3, align 2
  %22 = zext i16 %21 to i64
  %23 = getelementptr inbounds [32 x float], ptr @stb__midpoints5, i64 0, i64 %22
  %24 = load float, ptr %23, align 4
  %25 = fcmp ogt float %20, %24
  %26 = zext i1 %25 to i32
  %27 = load i16, ptr %3, align 2
  %28 = zext i16 %27 to i32
  %29 = add nsw i32 %28, %26
  %30 = trunc i32 %29 to i16
  store i16 %30, ptr %3, align 2
  %31 = load i16, ptr %3, align 2
  ret i16 %31
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @stb__Quantize6(float noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca i16, align 2
  store float %0, ptr %2, align 4
  %4 = load float, ptr %2, align 4
  %5 = fcmp olt float %4, 0.000000e+00
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  br label %15

7:                                                ; preds = %1
  %8 = load float, ptr %2, align 4
  %9 = fcmp ogt float %8, 1.000000e+00
  br i1 %9, label %10, label %11

10:                                               ; preds = %7
  br label %13

11:                                               ; preds = %7
  %12 = load float, ptr %2, align 4
  br label %13

13:                                               ; preds = %11, %10
  %14 = phi float [ 1.000000e+00, %10 ], [ %12, %11 ]
  br label %15

15:                                               ; preds = %13, %6
  %16 = phi float [ 0.000000e+00, %6 ], [ %14, %13 ]
  store float %16, ptr %2, align 4
  %17 = load float, ptr %2, align 4
  %18 = fmul float %17, 6.300000e+01
  %19 = fptoui float %18 to i16
  store i16 %19, ptr %3, align 2
  %20 = load float, ptr %2, align 4
  %21 = load i16, ptr %3, align 2
  %22 = zext i16 %21 to i64
  %23 = getelementptr inbounds [64 x float], ptr @stb__midpoints6, i64 0, i64 %22
  %24 = load float, ptr %23, align 4
  %25 = fcmp ogt float %20, %24
  %26 = zext i1 %25 to i32
  %27 = load i16, ptr %3, align 2
  %28 = zext i16 %27 to i32
  %29 = add nsw i32 %28, %26
  %30 = trunc i32 %29 to i16
  store i16 %30, ptr %3, align 2
  %31 = load i16, ptr %3, align 2
  ret i16 %31
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 7, !"Dwarf Version", i32 4}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 7, !"frame-pointer", i32 2}
!4 = !{!"clang version 19.1.7 (https://github.com/ziglang/zig-bootstrap de1b01a8c1dddf75a560123ac1c2ab182b4830da)"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = distinct !{!7, !6}
!8 = distinct !{!8, !6}
!9 = distinct !{!9, !6}
!10 = distinct !{!10, !6}
!11 = distinct !{!11, !6}
!12 = distinct !{!12, !6}
!13 = distinct !{!13, !6}
!14 = distinct !{!14, !6}
!15 = distinct !{!15, !6}
!16 = distinct !{!16, !6}
!17 = distinct !{!17, !6}
!18 = distinct !{!18, !6}
!19 = distinct !{!19, !6}
!20 = distinct !{!20, !6}
!21 = distinct !{!21, !6}
!22 = distinct !{!22, !6}
