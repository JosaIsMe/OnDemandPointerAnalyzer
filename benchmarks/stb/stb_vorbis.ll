; ModuleID = 'stb_vorbis.c'
source_filename = "stb_vorbis.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux4.19.0-musl"

%struct.stb_vorbis = type { i32, i32, i32, i32, i32, ptr, i32, ptr, ptr, i32, i32, ptr, ptr, ptr, i32, i8, i32, %struct.ProbedPage, %struct.ProbedPage, %struct.stb_vorbis_alloc, i32, i32, i32, i32, [2 x i32], i32, i32, i32, ptr, i32, [64 x i16], ptr, i32, [64 x i16], ptr, i32, ptr, i32, [64 x %struct.Mode], i64, [16 x ptr], [16 x ptr], [16 x ptr], i32, [16 x ptr], i64, i32, i64, i32, [2 x ptr], [2 x ptr], [2 x ptr], [2 x ptr], [2 x ptr], i32, i64, i32, [255 x i8], i8, i8, i8, i32, i32, i32, i32, i32, i32, i32, i64, i32, i32, i32, [4 x %struct.CRCscan], i32, i32, ptr, ptr, ptr, ptr }
%struct.ProbedPage = type { i64, i64, i64 }
%struct.stb_vorbis_alloc = type { ptr, i32 }
%struct.Mode = type { i8, i8, i16, i16 }
%struct.CRCscan = type { i32, i32, i32, i32, i64 }
%struct.Residue = type { i32, i32, i32, i8, i8, ptr, ptr }
%struct.Codebook = type { i32, i32, ptr, float, float, i8, i8, i8, i8, i32, ptr, ptr, [1024 x i16], ptr, ptr, i32 }
%struct.Mapping = type { ptr, i16, i8, [16 x i8], [16 x i8] }
%struct.stb_vorbis_info = type { i32, i32, i32, i32, i32, i32 }
%struct.stb_vorbis_comment = type { ptr, i32, ptr }
%struct.stbv__floor_ordering = type { i16, i16 }
%union.Floor = type { %struct.Floor1 }
%struct.Floor1 = type { i8, [32 x i8], [16 x i8], [16 x i8], [16 x i8], [16 x [8 x i16]], [250 x i16], [250 x i8], [250 x [2 x i8]], i8, i8, i32 }
%struct.Floor0 = type { i8, i16, i16, i8, i8, i8, [16 x i8] }
%struct.MappingChannel = type { i8, i8, i8 }

@.str = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@ogg_page_header = internal global [4 x i8] c"OggS", align 1
@crc_table = internal global [256 x i32] zeroinitializer, align 16
@ilog.log2_4 = internal global [16 x i8] c"\00\01\02\02\03\03\03\03\04\04\04\04\04\04\04\04", align 16
@vorbis_decode_packet_rest.range_list = internal global [4 x i32] [i32 256, i32 128, i32 86, i32 64], align 16
@inverse_db_table = internal global [256 x float] [float 0x3E7C9687C0000000, float 0x3E7E722120000000, float 0x3E80365160000000, float 0x3E81440780000000, float 0x3E82634460000000, float 0x3E83952C00000000, float 0x3E84DAF4E0000000, float 0x3E8635E960000000, float 0x3E87A76A00000000, float 0x3E8930EE00000000, float 0x3E8AD40460000000, float 0x3E8C925700000000, float 0x3E8E6DAAA0000000, float 0x3E9033F100000000, float 0x3E91417F80000000, float 0x3E92609260000000, float 0x3E93924D20000000, float 0x3E94D7E640000000, float 0x3E9632A7E0000000, float 0x3E97A3F260000000, float 0x3E992D3C80000000, float 0x3E9AD015A0000000, float 0x3E9C8E26C0000000, float 0x3E9E6934C0000000, float 0x3EA0319100000000, float 0x3EA13EF800000000, float 0x3EA25DE0C0000000, float 0x3EA38F6EC0000000, float 0x3EA4D4D800000000, float 0x3EA62F66E0000000, float 0x3EA7A07B40000000, float 0x3EA9298BC0000000, float 0x3EAACC2760000000, float 0x3EAC89F720000000, float 0x3EAE64BF80000000, float 0x3EB02F3140000000, float 0x3EB13C70C0000000, float 0x3EB25B2F80000000, float 0x3EB38C90A0000000, float 0x3EB4D1CA40000000, float 0x3EB62C2660000000, float 0x3EB79D04A0000000, float 0x3EB925DB80000000, float 0x3EBAC839C0000000, float 0x3EBC85C820000000, float 0x3EBE604AE0000000, float 0x3EC02CD1E0000000, float 0x3EC139E9E0000000, float 0x3EC2587EA0000000, float 0x3EC389B300000000, float 0x3EC4CEBD00000000, float 0x3EC628E640000000, float 0x3EC7998E80000000, float 0x3EC9222BC0000000, float 0x3ECAC44CA0000000, float 0x3ECC8199C0000000, float 0x3ECE5BD700000000, float 0x3ED02A72E0000000, float 0x3ED1376380000000, float 0x3ED255CE40000000, float 0x3ED386D5E0000000, float 0x3ED4CBB020000000, float 0x3ED625A6A0000000, float 0x3ED79618E0000000, float 0x3ED91E7C80000000, float 0x3EDAC06020000000, float 0x3EDC7D6C00000000, float 0x3EDE5763C0000000, float 0x3EE0281440000000, float 0x3EE134DD60000000, float 0x3EE2531E20000000, float 0x3EE383F920000000, float 0x3EE4C8A3C0000000, float 0x3EE62267A0000000, float 0x3EE792A3C0000000, float 0x3EE91ACDE0000000, float 0x3EEABC7440000000, float 0x3EEC793EE0000000, float 0x3EEE52F120000000, float 0x3EF025B5E0000000, float 0x3EF13257C0000000, float 0x3EF2506E80000000, float 0x3EF3811CC0000000, float 0x3EF4C597C0000000, float 0x3EF61F28E0000000, float 0x3EF78F2F20000000, float 0x3EF9171FC0000000, float 0x3EFAB888E0000000, float 0x3EFC751240000000, float 0x3EFE4E7F00000000, float 0x3F00235800000000, float 0x3F012FD260000000, float 0x3F024DBF20000000, float 0x3F037E40C0000000, float 0x3F04C28C40000000, float 0x3F061BEAC0000000, float 0x3F078BBB00000000, float 0x3F09137240000000, float 0x3F0AB49E40000000, float 0x3F0C70E660000000, float 0x3F0E4A0DC0000000, float 0x3F1020FA60000000, float 0x3F112D4D60000000, float 0x3F124B1040000000, float 0x3F137B6540000000, float 0x3F14BF8120000000, float 0x3F1618AD00000000, float 0x3F17884760000000, float 0x3F190FC520000000, float 0x3F1AB0B400000000, float 0x3F1C6CBB20000000, float 0x3F1E459D00000000, float 0x3F201E9D20000000, float 0x3F212AC8C0000000, float 0x3F224861C0000000, float 0x3F23788A20000000, float 0x3F24BC76A0000000, float 0x3F26156FE0000000, float 0x3F2784D440000000, float 0x3F290C18A0000000, float 0x3F2AACCA60000000, float 0x3F2C689060000000, float 0x3F2E412D00000000, float 0x3F301C4020000000, float 0x3F31284480000000, float 0x3F3245B3A0000000, float 0x3F3375AF60000000, float 0x3F34B96C60000000, float 0x3F36123320000000, float 0x3F378161A0000000, float 0x3F39086CC0000000, float 0x3F3AA8E160000000, float 0x3F3C646640000000, float 0x3F3E3CBDA0000000, float 0x3F4019E3A0000000, float 0x3F4125C0A0000000, float 0x3F42430600000000, float 0x3F4372D520000000, float 0x3F44B662A0000000, float 0x3F460EF6E0000000, float 0x3F477DEF80000000, float 0x3F4904C140000000, float 0x3F4AA4F8E0000000, float 0x3F4C603CC0000000, float 0x3F4E384F00000000, float 0x3F50178760000000, float 0x3F51233D20000000, float 0x3F524058C0000000, float 0x3F536FFB60000000, float 0x3F54B35960000000, float 0x3F560BBB00000000, float 0x3F577A7DE0000000, float 0x3F59011660000000, float 0x3F5AA11100000000, float 0x3F5C5C13E0000000, float 0x3F5E33E0E0000000, float 0x3F60152B80000000, float 0x3F6120BA00000000, float 0x3F623DABC0000000, float 0x3F636D21E0000000, float 0x3F64B05080000000, float 0x3F66087FA0000000, float 0x3F67770CE0000000, float 0x3F68FD6C20000000, float 0x3F6A9D29A0000000, float 0x3F6C57EBA0000000, float 0x3F6E2F7380000000, float 0x3F7012CFE0000000, float 0x3F711E3740000000, float 0x3F723AFF20000000, float 0x3F736A48E0000000, float 0x3F74AD4820000000, float 0x3F760544E0000000, float 0x3F77739C40000000, float 0x3F78F9C240000000, float 0x3F7A9942E0000000, float 0x3F7C53C400000000, float 0x3F7E2B06A0000000, float 0x3F801074C0000000, float 0x3F811BB4E0000000, float 0x3F82385300000000, float 0x3F83677040000000, float 0x3F84AA4020000000, float 0x3F86020A80000000, float 0x3F87702C20000000, float 0x3F88F61900000000, float 0x3F8A955CA0000000, float 0x3F8C4F9D00000000, float 0x3F8E269A80000000, float 0x3F900E19E0000000, float 0x3F911932C0000000, float 0x3F9235A740000000, float 0x3F93649800000000, float 0x3F94A738A0000000, float 0x3F95FED0A0000000, float 0x3F976CBCA0000000, float 0x3F98F27040000000, float 0x3F9A917720000000, float 0x3F9C4B7680000000, float 0x3F9E222F20000000, float 0x3FA00BBF60000000, float 0x3FA116B120000000, float 0x3FA232FBE0000000, float 0x3FA361C040000000, float 0x3FA4A431A0000000, float 0x3FA5FB9720000000, float 0x3FA7694DA0000000, float 0x3FA8EEC800000000, float 0x3FAA8D9220000000, float 0x3FAC4750A0000000, float 0x3FAE1DC440000000, float 0x3FB0096540000000, float 0x3FB1142FE0000000, float 0x3FB2305100000000, float 0x3FB35EE900000000, float 0x3FB4A12B00000000, float 0x3FB5F85E40000000, float 0x3FB765DF00000000, float 0x3FB8EB2060000000, float 0x3FBA89ADA0000000, float 0x3FBC432B80000000, float 0x3FBE195A20000000, float 0x3FC0070B60000000, float 0x3FC111AEE0000000, float 0x3FC22DA660000000, float 0x3FC35C1200000000, float 0x3FC49E24E0000000, float 0x3FC5F525C0000000, float 0x3FC76270E0000000, float 0x3FC8E77940000000, float 0x3FCA85C9A0000000, float 0x3FCC3F06E0000000, float 0x3FCE14F080000000, float 0x3FD004B1E0000000, float 0x3FD10F2E60000000, float 0x3FD22AFC40000000, float 0x3FD3593B80000000, float 0x3FD49B1F20000000, float 0x3FD5F1EDA0000000, float 0x3FD75F0360000000, float 0x3FD8E3D2A0000000, float 0x3FDA81E660000000, float 0x3FDC3AE2E0000000, float 0x3FDE1087A0000000, float 0x3FE00258C0000000, float 0x3FE10CAE40000000, float 0x3FE2285260000000, float 0x3FE3566560000000, float 0x3FE49819C0000000, float 0x3FE5EEB620000000, float 0x3FE75B9640000000, float 0x3FE8E02CA0000000, float 0x3FEA7E03A0000000, float 0x3FEC36BF60000000, float 0x3FEE0C1F60000000, float 1.000000e+00], align 16
@vorbis_validate.vorbis = internal global [6 x i8] c"vorbis", align 1
@convert_samples_short.channel_selector = internal global [3 x [2 x i32]] [[2 x i32] zeroinitializer, [2 x i32] [i32 1, i32 0], [2 x i32] [i32 2, i32 4]], align 16
@channel_position = internal global [7 x [6 x i8]] [[6 x i8] zeroinitializer, [6 x i8] c"\07\00\00\00\00\00", [6 x i8] c"\03\05\00\00\00\00", [6 x i8] c"\03\07\05\00\00\00", [6 x i8] c"\03\05\03\05\00\00", [6 x i8] c"\03\07\05\03\05\00", [6 x i8] c"\03\07\05\03\05\07"], align 16

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stb_vorbis_close(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  br label %10

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  call void @vorbis_deinit(ptr noundef %7) #4
  %8 = load ptr, ptr %2, align 8
  %9 = load ptr, ptr %2, align 8
  call void @setup_free(ptr noundef %8, ptr noundef %9) #4
  br label %10

10:                                               ; preds = %6, %5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vorbis_deinit(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %7 = load ptr, ptr %2, align 8
  %8 = load ptr, ptr %2, align 8
  %9 = getelementptr inbounds %struct.stb_vorbis, ptr %8, i32 0, i32 5
  %10 = load ptr, ptr %9, align 8
  call void @setup_free(ptr noundef %7, ptr noundef %10) #4
  %11 = load ptr, ptr %2, align 8
  %12 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 7
  %13 = load ptr, ptr %12, align 8
  %14 = icmp ne ptr %13, null
  br i1 %14, label %15, label %35

15:                                               ; preds = %1
  store i32 0, ptr %3, align 4
  br label %16

16:                                               ; preds = %31, %15
  %17 = load i32, ptr %3, align 4
  %18 = load ptr, ptr %2, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 6
  %20 = load i32, ptr %19, align 8
  %21 = icmp slt i32 %17, %20
  br i1 %21, label %22, label %34

22:                                               ; preds = %16
  %23 = load ptr, ptr %2, align 8
  %24 = load ptr, ptr %2, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 7
  %26 = load ptr, ptr %25, align 8
  %27 = load i32, ptr %3, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds ptr, ptr %26, i64 %28
  %30 = load ptr, ptr %29, align 8
  call void @setup_free(ptr noundef %23, ptr noundef %30) #4
  br label %31

31:                                               ; preds = %22
  %32 = load i32, ptr %3, align 4
  %33 = add nsw i32 %32, 1
  store i32 %33, ptr %3, align 4
  br label %16, !llvm.loop !5

34:                                               ; preds = %16
  br label %35

35:                                               ; preds = %34, %1
  %36 = load ptr, ptr %2, align 8
  %37 = load ptr, ptr %2, align 8
  %38 = getelementptr inbounds %struct.stb_vorbis, ptr %37, i32 0, i32 7
  %39 = load ptr, ptr %38, align 8
  call void @setup_free(ptr noundef %36, ptr noundef %39) #4
  %40 = load ptr, ptr %2, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 34
  %42 = load ptr, ptr %41, align 8
  %43 = icmp ne ptr %42, null
  br i1 %43, label %44, label %102

44:                                               ; preds = %35
  store i32 0, ptr %3, align 4
  br label %45

45:                                               ; preds = %98, %44
  %46 = load i32, ptr %3, align 4
  %47 = load ptr, ptr %2, align 8
  %48 = getelementptr inbounds %struct.stb_vorbis, ptr %47, i32 0, i32 32
  %49 = load i32, ptr %48, align 8
  %50 = icmp slt i32 %46, %49
  br i1 %50, label %51, label %101

51:                                               ; preds = %45
  %52 = load ptr, ptr %2, align 8
  %53 = getelementptr inbounds %struct.stb_vorbis, ptr %52, i32 0, i32 34
  %54 = load ptr, ptr %53, align 8
  %55 = load i32, ptr %3, align 4
  %56 = sext i32 %55 to i64
  %57 = getelementptr inbounds %struct.Residue, ptr %54, i64 %56
  store ptr %57, ptr %5, align 8
  %58 = load ptr, ptr %5, align 8
  %59 = getelementptr inbounds %struct.Residue, ptr %58, i32 0, i32 5
  %60 = load ptr, ptr %59, align 8
  %61 = icmp ne ptr %60, null
  br i1 %61, label %62, label %93

62:                                               ; preds = %51
  store i32 0, ptr %4, align 4
  br label %63

63:                                               ; preds = %85, %62
  %64 = load i32, ptr %4, align 4
  %65 = load ptr, ptr %2, align 8
  %66 = getelementptr inbounds %struct.stb_vorbis, ptr %65, i32 0, i32 28
  %67 = load ptr, ptr %66, align 8
  %68 = load ptr, ptr %5, align 8
  %69 = getelementptr inbounds %struct.Residue, ptr %68, i32 0, i32 4
  %70 = load i8, ptr %69, align 1
  %71 = zext i8 %70 to i64
  %72 = getelementptr inbounds %struct.Codebook, ptr %67, i64 %71
  %73 = getelementptr inbounds %struct.Codebook, ptr %72, i32 0, i32 1
  %74 = load i32, ptr %73, align 4
  %75 = icmp slt i32 %64, %74
  br i1 %75, label %76, label %88

76:                                               ; preds = %63
  %77 = load ptr, ptr %2, align 8
  %78 = load ptr, ptr %5, align 8
  %79 = getelementptr inbounds %struct.Residue, ptr %78, i32 0, i32 5
  %80 = load ptr, ptr %79, align 8
  %81 = load i32, ptr %4, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds ptr, ptr %80, i64 %82
  %84 = load ptr, ptr %83, align 8
  call void @setup_free(ptr noundef %77, ptr noundef %84) #4
  br label %85

85:                                               ; preds = %76
  %86 = load i32, ptr %4, align 4
  %87 = add nsw i32 %86, 1
  store i32 %87, ptr %4, align 4
  br label %63, !llvm.loop !7

88:                                               ; preds = %63
  %89 = load ptr, ptr %2, align 8
  %90 = load ptr, ptr %5, align 8
  %91 = getelementptr inbounds %struct.Residue, ptr %90, i32 0, i32 5
  %92 = load ptr, ptr %91, align 8
  call void @setup_free(ptr noundef %89, ptr noundef %92) #4
  br label %93

93:                                               ; preds = %88, %51
  %94 = load ptr, ptr %2, align 8
  %95 = load ptr, ptr %5, align 8
  %96 = getelementptr inbounds %struct.Residue, ptr %95, i32 0, i32 6
  %97 = load ptr, ptr %96, align 8
  call void @setup_free(ptr noundef %94, ptr noundef %97) #4
  br label %98

98:                                               ; preds = %93
  %99 = load i32, ptr %3, align 4
  %100 = add nsw i32 %99, 1
  store i32 %100, ptr %3, align 4
  br label %45, !llvm.loop !8

101:                                              ; preds = %45
  br label %102

102:                                              ; preds = %101, %35
  %103 = load ptr, ptr %2, align 8
  %104 = getelementptr inbounds %struct.stb_vorbis, ptr %103, i32 0, i32 28
  %105 = load ptr, ptr %104, align 8
  %106 = icmp ne ptr %105, null
  br i1 %106, label %107, label %167

107:                                              ; preds = %102
  store i32 0, ptr %3, align 4
  br label %108

108:                                              ; preds = %159, %107
  %109 = load i32, ptr %3, align 4
  %110 = load ptr, ptr %2, align 8
  %111 = getelementptr inbounds %struct.stb_vorbis, ptr %110, i32 0, i32 27
  %112 = load i32, ptr %111, align 8
  %113 = icmp slt i32 %109, %112
  br i1 %113, label %114, label %162

114:                                              ; preds = %108
  %115 = load ptr, ptr %2, align 8
  %116 = getelementptr inbounds %struct.stb_vorbis, ptr %115, i32 0, i32 28
  %117 = load ptr, ptr %116, align 8
  %118 = load i32, ptr %3, align 4
  %119 = sext i32 %118 to i64
  %120 = getelementptr inbounds %struct.Codebook, ptr %117, i64 %119
  store ptr %120, ptr %6, align 8
  %121 = load ptr, ptr %2, align 8
  %122 = load ptr, ptr %6, align 8
  %123 = getelementptr inbounds %struct.Codebook, ptr %122, i32 0, i32 2
  %124 = load ptr, ptr %123, align 8
  call void @setup_free(ptr noundef %121, ptr noundef %124) #4
  %125 = load ptr, ptr %2, align 8
  %126 = load ptr, ptr %6, align 8
  %127 = getelementptr inbounds %struct.Codebook, ptr %126, i32 0, i32 10
  %128 = load ptr, ptr %127, align 8
  call void @setup_free(ptr noundef %125, ptr noundef %128) #4
  %129 = load ptr, ptr %6, align 8
  %130 = getelementptr inbounds %struct.Codebook, ptr %129, i32 0, i32 11
  %131 = load ptr, ptr %130, align 8
  %132 = load ptr, ptr %2, align 8
  %133 = getelementptr inbounds %struct.stb_vorbis, ptr %132, i32 0, i32 76
  %134 = load ptr, ptr %133, align 8
  %135 = icmp ne ptr %131, %134
  br i1 %135, label %136, label %141

136:                                              ; preds = %114
  %137 = load ptr, ptr %2, align 8
  %138 = load ptr, ptr %6, align 8
  %139 = getelementptr inbounds %struct.Codebook, ptr %138, i32 0, i32 11
  %140 = load ptr, ptr %139, align 8
  call void @setup_free(ptr noundef %137, ptr noundef %140) #4
  br label %141

141:                                              ; preds = %136, %114
  %142 = load ptr, ptr %2, align 8
  %143 = load ptr, ptr %6, align 8
  %144 = getelementptr inbounds %struct.Codebook, ptr %143, i32 0, i32 13
  %145 = load ptr, ptr %144, align 8
  call void @setup_free(ptr noundef %142, ptr noundef %145) #4
  %146 = load ptr, ptr %2, align 8
  %147 = load ptr, ptr %6, align 8
  %148 = getelementptr inbounds %struct.Codebook, ptr %147, i32 0, i32 14
  %149 = load ptr, ptr %148, align 8
  %150 = icmp ne ptr %149, null
  br i1 %150, label %151, label %156

151:                                              ; preds = %141
  %152 = load ptr, ptr %6, align 8
  %153 = getelementptr inbounds %struct.Codebook, ptr %152, i32 0, i32 14
  %154 = load ptr, ptr %153, align 8
  %155 = getelementptr inbounds i32, ptr %154, i64 -1
  br label %157

156:                                              ; preds = %141
  br label %157

157:                                              ; preds = %156, %151
  %158 = phi ptr [ %155, %151 ], [ null, %156 ]
  call void @setup_free(ptr noundef %146, ptr noundef %158) #4
  br label %159

159:                                              ; preds = %157
  %160 = load i32, ptr %3, align 4
  %161 = add nsw i32 %160, 1
  store i32 %161, ptr %3, align 4
  br label %108, !llvm.loop !9

162:                                              ; preds = %108
  %163 = load ptr, ptr %2, align 8
  %164 = load ptr, ptr %2, align 8
  %165 = getelementptr inbounds %struct.stb_vorbis, ptr %164, i32 0, i32 28
  %166 = load ptr, ptr %165, align 8
  call void @setup_free(ptr noundef %163, ptr noundef %166) #4
  br label %167

167:                                              ; preds = %162, %102
  %168 = load ptr, ptr %2, align 8
  %169 = load ptr, ptr %2, align 8
  %170 = getelementptr inbounds %struct.stb_vorbis, ptr %169, i32 0, i32 31
  %171 = load ptr, ptr %170, align 8
  call void @setup_free(ptr noundef %168, ptr noundef %171) #4
  %172 = load ptr, ptr %2, align 8
  %173 = load ptr, ptr %2, align 8
  %174 = getelementptr inbounds %struct.stb_vorbis, ptr %173, i32 0, i32 34
  %175 = load ptr, ptr %174, align 8
  call void @setup_free(ptr noundef %172, ptr noundef %175) #4
  %176 = load ptr, ptr %2, align 8
  %177 = getelementptr inbounds %struct.stb_vorbis, ptr %176, i32 0, i32 36
  %178 = load ptr, ptr %177, align 8
  %179 = icmp ne ptr %178, null
  br i1 %179, label %180, label %205

180:                                              ; preds = %167
  store i32 0, ptr %3, align 4
  br label %181

181:                                              ; preds = %197, %180
  %182 = load i32, ptr %3, align 4
  %183 = load ptr, ptr %2, align 8
  %184 = getelementptr inbounds %struct.stb_vorbis, ptr %183, i32 0, i32 35
  %185 = load i32, ptr %184, align 8
  %186 = icmp slt i32 %182, %185
  br i1 %186, label %187, label %200

187:                                              ; preds = %181
  %188 = load ptr, ptr %2, align 8
  %189 = load ptr, ptr %2, align 8
  %190 = getelementptr inbounds %struct.stb_vorbis, ptr %189, i32 0, i32 36
  %191 = load ptr, ptr %190, align 8
  %192 = load i32, ptr %3, align 4
  %193 = sext i32 %192 to i64
  %194 = getelementptr inbounds %struct.Mapping, ptr %191, i64 %193
  %195 = getelementptr inbounds %struct.Mapping, ptr %194, i32 0, i32 0
  %196 = load ptr, ptr %195, align 8
  call void @setup_free(ptr noundef %188, ptr noundef %196) #4
  br label %197

197:                                              ; preds = %187
  %198 = load i32, ptr %3, align 4
  %199 = add nsw i32 %198, 1
  store i32 %199, ptr %3, align 4
  br label %181, !llvm.loop !10

200:                                              ; preds = %181
  %201 = load ptr, ptr %2, align 8
  %202 = load ptr, ptr %2, align 8
  %203 = getelementptr inbounds %struct.stb_vorbis, ptr %202, i32 0, i32 36
  %204 = load ptr, ptr %203, align 8
  call void @setup_free(ptr noundef %201, ptr noundef %204) #4
  br label %205

205:                                              ; preds = %200, %167
  store i32 0, ptr %3, align 4
  br label %206

206:                                              ; preds = %239, %205
  %207 = load i32, ptr %3, align 4
  %208 = load ptr, ptr %2, align 8
  %209 = getelementptr inbounds %struct.stb_vorbis, ptr %208, i32 0, i32 1
  %210 = load i32, ptr %209, align 4
  %211 = icmp slt i32 %207, %210
  br i1 %211, label %212, label %215

212:                                              ; preds = %206
  %213 = load i32, ptr %3, align 4
  %214 = icmp slt i32 %213, 16
  br label %215

215:                                              ; preds = %212, %206
  %216 = phi i1 [ false, %206 ], [ %214, %212 ]
  br i1 %216, label %217, label %242

217:                                              ; preds = %215
  %218 = load ptr, ptr %2, align 8
  %219 = load ptr, ptr %2, align 8
  %220 = getelementptr inbounds %struct.stb_vorbis, ptr %219, i32 0, i32 40
  %221 = load i32, ptr %3, align 4
  %222 = sext i32 %221 to i64
  %223 = getelementptr inbounds [16 x ptr], ptr %220, i64 0, i64 %222
  %224 = load ptr, ptr %223, align 8
  call void @setup_free(ptr noundef %218, ptr noundef %224) #4
  %225 = load ptr, ptr %2, align 8
  %226 = load ptr, ptr %2, align 8
  %227 = getelementptr inbounds %struct.stb_vorbis, ptr %226, i32 0, i32 42
  %228 = load i32, ptr %3, align 4
  %229 = sext i32 %228 to i64
  %230 = getelementptr inbounds [16 x ptr], ptr %227, i64 0, i64 %229
  %231 = load ptr, ptr %230, align 8
  call void @setup_free(ptr noundef %225, ptr noundef %231) #4
  %232 = load ptr, ptr %2, align 8
  %233 = load ptr, ptr %2, align 8
  %234 = getelementptr inbounds %struct.stb_vorbis, ptr %233, i32 0, i32 44
  %235 = load i32, ptr %3, align 4
  %236 = sext i32 %235 to i64
  %237 = getelementptr inbounds [16 x ptr], ptr %234, i64 0, i64 %236
  %238 = load ptr, ptr %237, align 8
  call void @setup_free(ptr noundef %232, ptr noundef %238) #4
  br label %239

239:                                              ; preds = %217
  %240 = load i32, ptr %3, align 4
  %241 = add nsw i32 %240, 1
  store i32 %241, ptr %3, align 4
  br label %206, !llvm.loop !11

242:                                              ; preds = %215
  store i32 0, ptr %3, align 4
  br label %243

243:                                              ; preds = %282, %242
  %244 = load i32, ptr %3, align 4
  %245 = icmp slt i32 %244, 2
  br i1 %245, label %246, label %285

246:                                              ; preds = %243
  %247 = load ptr, ptr %2, align 8
  %248 = load ptr, ptr %2, align 8
  %249 = getelementptr inbounds %struct.stb_vorbis, ptr %248, i32 0, i32 49
  %250 = load i32, ptr %3, align 4
  %251 = sext i32 %250 to i64
  %252 = getelementptr inbounds [2 x ptr], ptr %249, i64 0, i64 %251
  %253 = load ptr, ptr %252, align 8
  call void @setup_free(ptr noundef %247, ptr noundef %253) #4
  %254 = load ptr, ptr %2, align 8
  %255 = load ptr, ptr %2, align 8
  %256 = getelementptr inbounds %struct.stb_vorbis, ptr %255, i32 0, i32 50
  %257 = load i32, ptr %3, align 4
  %258 = sext i32 %257 to i64
  %259 = getelementptr inbounds [2 x ptr], ptr %256, i64 0, i64 %258
  %260 = load ptr, ptr %259, align 8
  call void @setup_free(ptr noundef %254, ptr noundef %260) #4
  %261 = load ptr, ptr %2, align 8
  %262 = load ptr, ptr %2, align 8
  %263 = getelementptr inbounds %struct.stb_vorbis, ptr %262, i32 0, i32 51
  %264 = load i32, ptr %3, align 4
  %265 = sext i32 %264 to i64
  %266 = getelementptr inbounds [2 x ptr], ptr %263, i64 0, i64 %265
  %267 = load ptr, ptr %266, align 8
  call void @setup_free(ptr noundef %261, ptr noundef %267) #4
  %268 = load ptr, ptr %2, align 8
  %269 = load ptr, ptr %2, align 8
  %270 = getelementptr inbounds %struct.stb_vorbis, ptr %269, i32 0, i32 52
  %271 = load i32, ptr %3, align 4
  %272 = sext i32 %271 to i64
  %273 = getelementptr inbounds [2 x ptr], ptr %270, i64 0, i64 %272
  %274 = load ptr, ptr %273, align 8
  call void @setup_free(ptr noundef %268, ptr noundef %274) #4
  %275 = load ptr, ptr %2, align 8
  %276 = load ptr, ptr %2, align 8
  %277 = getelementptr inbounds %struct.stb_vorbis, ptr %276, i32 0, i32 53
  %278 = load i32, ptr %3, align 4
  %279 = sext i32 %278 to i64
  %280 = getelementptr inbounds [2 x ptr], ptr %277, i64 0, i64 %279
  %281 = load ptr, ptr %280, align 8
  call void @setup_free(ptr noundef %275, ptr noundef %281) #4
  br label %282

282:                                              ; preds = %246
  %283 = load i32, ptr %3, align 4
  %284 = add nsw i32 %283, 1
  store i32 %284, ptr %3, align 4
  br label %243, !llvm.loop !12

285:                                              ; preds = %243
  %286 = load ptr, ptr %2, align 8
  %287 = getelementptr inbounds %struct.stb_vorbis, ptr %286, i32 0, i32 19
  %288 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %287, i32 0, i32 0
  %289 = load ptr, ptr %288, align 8
  %290 = icmp ne ptr %289, null
  br i1 %290, label %304, label %291

291:                                              ; preds = %285
  %292 = load ptr, ptr %2, align 8
  %293 = load ptr, ptr %2, align 8
  %294 = getelementptr inbounds %struct.stb_vorbis, ptr %293, i32 0, i32 75
  call void @setup_temp_free(ptr noundef %292, ptr noundef %294, i32 noundef 0) #4
  %295 = load ptr, ptr %2, align 8
  %296 = load ptr, ptr %2, align 8
  %297 = getelementptr inbounds %struct.stb_vorbis, ptr %296, i32 0, i32 76
  call void @setup_temp_free(ptr noundef %295, ptr noundef %297, i32 noundef 0) #4
  %298 = load ptr, ptr %2, align 8
  %299 = load ptr, ptr %2, align 8
  %300 = getelementptr inbounds %struct.stb_vorbis, ptr %299, i32 0, i32 77
  call void @setup_temp_free(ptr noundef %298, ptr noundef %300, i32 noundef 0) #4
  %301 = load ptr, ptr %2, align 8
  %302 = load ptr, ptr %2, align 8
  %303 = getelementptr inbounds %struct.stb_vorbis, ptr %302, i32 0, i32 78
  call void @setup_temp_free(ptr noundef %301, ptr noundef %303, i32 noundef 0) #4
  br label %304

304:                                              ; preds = %291, %285
  %305 = load ptr, ptr %2, align 8
  %306 = getelementptr inbounds %struct.stb_vorbis, ptr %305, i32 0, i32 10
  %307 = load i32, ptr %306, align 4
  %308 = icmp ne i32 %307, 0
  br i1 %308, label %309, label %314

309:                                              ; preds = %304
  %310 = load ptr, ptr %2, align 8
  %311 = getelementptr inbounds %struct.stb_vorbis, ptr %310, i32 0, i32 8
  %312 = load ptr, ptr %311, align 8
  %313 = call i32 @fclose(ptr noundef %312) #4
  br label %314

314:                                              ; preds = %309, %304
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @setup_free(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stb_vorbis, ptr %5, i32 0, i32 19
  %7 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %6, i32 0, i32 0
  %8 = load ptr, ptr %7, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %11

10:                                               ; preds = %2
  br label %13

11:                                               ; preds = %2
  %12 = load ptr, ptr %4, align 8
  call void @free(ptr noundef %12) #4
  br label %13

13:                                               ; preds = %11, %10
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_sample_offset(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 46
  %6 = load i32, ptr %5, align 8
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %18

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 45
  %11 = load i64, ptr %10, align 8
  %12 = icmp slt i64 %11, 2147483647
  br i1 %12, label %13, label %18

13:                                               ; preds = %8
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis, ptr %14, i32 0, i32 45
  %16 = load i64, ptr %15, align 8
  %17 = trunc i64 %16 to i32
  store i32 %17, ptr %2, align 4
  br label %19

18:                                               ; preds = %8, %1
  store i32 -1, ptr %2, align 4
  br label %19

19:                                               ; preds = %18, %13
  %20 = load i32, ptr %2, align 4
  ret i32 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @stb_vorbis_get_sample_offset64(ptr noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 46
  %6 = load i32, ptr %5, align 8
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 45
  %11 = load i64, ptr %10, align 8
  store i64 %11, ptr %2, align 8
  br label %13

12:                                               ; preds = %1
  store i64 -1, ptr %2, align 8
  br label %13

13:                                               ; preds = %12, %8
  %14 = load i64, ptr %2, align 8
  ret i64 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_playback_sample_offset(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 48
  %6 = load i32, ptr %5, align 8
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %18

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 47
  %11 = load i64, ptr %10, align 8
  %12 = icmp slt i64 %11, 2147483647
  br i1 %12, label %13, label %18

13:                                               ; preds = %8
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis, ptr %14, i32 0, i32 47
  %16 = load i64, ptr %15, align 8
  %17 = trunc i64 %16 to i32
  store i32 %17, ptr %2, align 4
  br label %19

18:                                               ; preds = %8, %1
  store i32 -1, ptr %2, align 4
  br label %19

19:                                               ; preds = %18, %13
  %20 = load i32, ptr %2, align 4
  ret i32 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @stb_vorbis_get_playback_sample_offset64(ptr noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 48
  %6 = load i32, ptr %5, align 8
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 47
  %11 = load i64, ptr %10, align 8
  store i64 %11, ptr %2, align 8
  br label %13

12:                                               ; preds = %1
  store i64 -1, ptr %2, align 8
  br label %13

13:                                               ; preds = %12, %8
  %14 = load i64, ptr %2, align 8
  ret i64 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stb_vorbis_get_info(ptr dead_on_unwind noalias writable sret(%struct.stb_vorbis_info) align 4 %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 1
  %6 = load i32, ptr %5, align 4
  %7 = getelementptr inbounds %struct.stb_vorbis_info, ptr %0, i32 0, i32 1
  store i32 %6, ptr %7, align 4
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds %struct.stb_vorbis, ptr %8, i32 0, i32 0
  %10 = load i32, ptr %9, align 8
  %11 = getelementptr inbounds %struct.stb_vorbis_info, ptr %0, i32 0, i32 0
  store i32 %10, ptr %11, align 4
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds %struct.stb_vorbis, ptr %12, i32 0, i32 2
  %14 = load i32, ptr %13, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis_info, ptr %0, i32 0, i32 2
  store i32 %14, ptr %15, align 4
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds %struct.stb_vorbis, ptr %16, i32 0, i32 4
  %18 = load i32, ptr %17, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis_info, ptr %0, i32 0, i32 3
  store i32 %18, ptr %19, align 4
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 3
  %22 = load i32, ptr %21, align 4
  %23 = getelementptr inbounds %struct.stb_vorbis_info, ptr %0, i32 0, i32 4
  store i32 %22, ptr %23, align 4
  %24 = load ptr, ptr %3, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 26
  %26 = load i32, ptr %25, align 4
  %27 = ashr i32 %26, 1
  %28 = getelementptr inbounds %struct.stb_vorbis_info, ptr %0, i32 0, i32 5
  store i32 %27, ptr %28, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stb_vorbis_get_comment(ptr dead_on_unwind noalias writable sret(%struct.stb_vorbis_comment) align 8 %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  store ptr %1, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 5
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds %struct.stb_vorbis_comment, ptr %0, i32 0, i32 0
  store ptr %6, ptr %7, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds %struct.stb_vorbis, ptr %8, i32 0, i32 6
  %10 = load i32, ptr %9, align 8
  %11 = getelementptr inbounds %struct.stb_vorbis_comment, ptr %0, i32 0, i32 1
  store i32 %10, ptr %11, align 8
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds %struct.stb_vorbis, ptr %12, i32 0, i32 7
  %14 = load ptr, ptr %13, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis_comment, ptr %0, i32 0, i32 2
  store ptr %14, ptr %15, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_error(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 23
  %6 = load i32, ptr %5, align 4
  store i32 %6, ptr %3, align 4
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds %struct.stb_vorbis, ptr %7, i32 0, i32 23
  store i32 0, ptr %8, align 4
  %9 = load i32, ptr %3, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stb_vorbis_flush_pushdata(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds %struct.stb_vorbis, ptr %3, i32 0, i32 43
  store i32 0, ptr %4, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = getelementptr inbounds %struct.stb_vorbis, ptr %5, i32 0, i32 71
  store i32 0, ptr %6, align 8
  %7 = load ptr, ptr %2, align 8
  %8 = getelementptr inbounds %struct.stb_vorbis, ptr %7, i32 0, i32 69
  store i32 0, ptr %8, align 8
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 46
  store i32 0, ptr %10, align 8
  %11 = load ptr, ptr %2, align 8
  %12 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 60
  store i8 0, ptr %12, align 1
  %13 = load ptr, ptr %2, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 70
  store i32 0, ptr %14, align 4
  %15 = load ptr, ptr %2, align 8
  %16 = getelementptr inbounds %struct.stb_vorbis, ptr %15, i32 0, i32 73
  store i32 0, ptr %16, align 8
  %17 = load ptr, ptr %2, align 8
  %18 = getelementptr inbounds %struct.stb_vorbis, ptr %17, i32 0, i32 74
  store i32 0, ptr %18, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_decode_frame_pushdata(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store ptr %3, ptr %11, align 8
  store ptr %4, ptr %12, align 8
  store ptr %5, ptr %13, align 8
  %19 = load ptr, ptr %8, align 8
  %20 = getelementptr inbounds %struct.stb_vorbis, ptr %19, i32 0, i32 15
  %21 = load i8, ptr %20, align 4
  %22 = icmp ne i8 %21, 0
  br i1 %22, label %26, label %23

23:                                               ; preds = %6
  %24 = load ptr, ptr %8, align 8
  %25 = call i32 @error(ptr noundef %24, i32 noundef 2) #4
  store i32 %25, ptr %7, align 4
  br label %180

26:                                               ; preds = %6
  %27 = load ptr, ptr %8, align 8
  %28 = getelementptr inbounds %struct.stb_vorbis, ptr %27, i32 0, i32 71
  %29 = load i32, ptr %28, align 8
  %30 = icmp sge i32 %29, 0
  br i1 %30, label %31, label %37

31:                                               ; preds = %26
  %32 = load ptr, ptr %13, align 8
  store i32 0, ptr %32, align 4
  %33 = load ptr, ptr %8, align 8
  %34 = load ptr, ptr %9, align 8
  %35 = load i32, ptr %10, align 4
  %36 = call i32 @vorbis_search_for_page_pushdata(ptr noundef %33, ptr noundef %34, i32 noundef %35) #4
  store i32 %36, ptr %7, align 4
  br label %180

37:                                               ; preds = %26
  %38 = load ptr, ptr %9, align 8
  %39 = load ptr, ptr %8, align 8
  %40 = getelementptr inbounds %struct.stb_vorbis, ptr %39, i32 0, i32 11
  store ptr %38, ptr %40, align 8
  %41 = load ptr, ptr %9, align 8
  %42 = load i32, ptr %10, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds i8, ptr %41, i64 %43
  %45 = load ptr, ptr %8, align 8
  %46 = getelementptr inbounds %struct.stb_vorbis, ptr %45, i32 0, i32 13
  store ptr %44, ptr %46, align 8
  %47 = load ptr, ptr %8, align 8
  %48 = getelementptr inbounds %struct.stb_vorbis, ptr %47, i32 0, i32 23
  store i32 0, ptr %48, align 4
  %49 = load ptr, ptr %8, align 8
  %50 = call i32 @is_whole_packet_present(ptr noundef %49) #4
  %51 = icmp ne i32 %50, 0
  br i1 %51, label %54, label %52

52:                                               ; preds = %37
  %53 = load ptr, ptr %13, align 8
  store i32 0, ptr %53, align 4
  store i32 0, ptr %7, align 4
  br label %180

54:                                               ; preds = %37
  %55 = load ptr, ptr %8, align 8
  %56 = call i32 @vorbis_decode_packet(ptr noundef %55, ptr noundef %15, ptr noundef %17, ptr noundef %16) #4
  %57 = icmp ne i32 %56, 0
  br i1 %57, label %127, label %58

58:                                               ; preds = %54
  %59 = load ptr, ptr %8, align 8
  %60 = getelementptr inbounds %struct.stb_vorbis, ptr %59, i32 0, i32 23
  %61 = load i32, ptr %60, align 4
  store i32 %61, ptr %18, align 4
  %62 = load i32, ptr %18, align 4
  %63 = icmp eq i32 %62, 35
  br i1 %63, label %64, label %88

64:                                               ; preds = %58
  %65 = load ptr, ptr %8, align 8
  %66 = getelementptr inbounds %struct.stb_vorbis, ptr %65, i32 0, i32 23
  store i32 0, ptr %66, align 4
  br label %67

67:                                               ; preds = %77, %64
  %68 = load ptr, ptr %8, align 8
  %69 = call i32 @get8_packet(ptr noundef %68) #4
  %70 = icmp ne i32 %69, -1
  br i1 %70, label %71, label %78

71:                                               ; preds = %67
  %72 = load ptr, ptr %8, align 8
  %73 = getelementptr inbounds %struct.stb_vorbis, ptr %72, i32 0, i32 22
  %74 = load i32, ptr %73, align 8
  %75 = icmp ne i32 %74, 0
  br i1 %75, label %76, label %77

76:                                               ; preds = %71
  br label %78

77:                                               ; preds = %71
  br label %67, !llvm.loop !13

78:                                               ; preds = %76, %67
  %79 = load ptr, ptr %13, align 8
  store i32 0, ptr %79, align 4
  %80 = load ptr, ptr %8, align 8
  %81 = getelementptr inbounds %struct.stb_vorbis, ptr %80, i32 0, i32 11
  %82 = load ptr, ptr %81, align 8
  %83 = load ptr, ptr %9, align 8
  %84 = ptrtoint ptr %82 to i64
  %85 = ptrtoint ptr %83 to i64
  %86 = sub i64 %84, %85
  %87 = trunc i64 %86 to i32
  store i32 %87, ptr %7, align 4
  br label %180

88:                                               ; preds = %58
  %89 = load i32, ptr %18, align 4
  %90 = icmp eq i32 %89, 32
  br i1 %90, label %91, label %121

91:                                               ; preds = %88
  %92 = load ptr, ptr %8, align 8
  %93 = getelementptr inbounds %struct.stb_vorbis, ptr %92, i32 0, i32 43
  %94 = load i32, ptr %93, align 8
  %95 = icmp eq i32 %94, 0
  br i1 %95, label %96, label %120

96:                                               ; preds = %91
  %97 = load ptr, ptr %8, align 8
  %98 = getelementptr inbounds %struct.stb_vorbis, ptr %97, i32 0, i32 23
  store i32 0, ptr %98, align 4
  br label %99

99:                                               ; preds = %109, %96
  %100 = load ptr, ptr %8, align 8
  %101 = call i32 @get8_packet(ptr noundef %100) #4
  %102 = icmp ne i32 %101, -1
  br i1 %102, label %103, label %110

103:                                              ; preds = %99
  %104 = load ptr, ptr %8, align 8
  %105 = getelementptr inbounds %struct.stb_vorbis, ptr %104, i32 0, i32 22
  %106 = load i32, ptr %105, align 8
  %107 = icmp ne i32 %106, 0
  br i1 %107, label %108, label %109

108:                                              ; preds = %103
  br label %110

109:                                              ; preds = %103
  br label %99, !llvm.loop !14

110:                                              ; preds = %108, %99
  %111 = load ptr, ptr %13, align 8
  store i32 0, ptr %111, align 4
  %112 = load ptr, ptr %8, align 8
  %113 = getelementptr inbounds %struct.stb_vorbis, ptr %112, i32 0, i32 11
  %114 = load ptr, ptr %113, align 8
  %115 = load ptr, ptr %9, align 8
  %116 = ptrtoint ptr %114 to i64
  %117 = ptrtoint ptr %115 to i64
  %118 = sub i64 %116, %117
  %119 = trunc i64 %118 to i32
  store i32 %119, ptr %7, align 4
  br label %180

120:                                              ; preds = %91
  br label %121

121:                                              ; preds = %120, %88
  %122 = load ptr, ptr %8, align 8
  call void @stb_vorbis_flush_pushdata(ptr noundef %122) #4
  %123 = load i32, ptr %18, align 4
  %124 = load ptr, ptr %8, align 8
  %125 = getelementptr inbounds %struct.stb_vorbis, ptr %124, i32 0, i32 23
  store i32 %123, ptr %125, align 4
  %126 = load ptr, ptr %13, align 8
  store i32 0, ptr %126, align 4
  store i32 1, ptr %7, align 4
  br label %180

127:                                              ; preds = %54
  %128 = load ptr, ptr %8, align 8
  %129 = load i32, ptr %15, align 4
  %130 = load i32, ptr %17, align 4
  %131 = load i32, ptr %16, align 4
  %132 = call i32 @vorbis_finish_frame(ptr noundef %128, i32 noundef %129, i32 noundef %130, i32 noundef %131) #4
  store i32 %132, ptr %15, align 4
  store i32 0, ptr %14, align 4
  br label %133

133:                                              ; preds = %154, %127
  %134 = load i32, ptr %14, align 4
  %135 = load ptr, ptr %8, align 8
  %136 = getelementptr inbounds %struct.stb_vorbis, ptr %135, i32 0, i32 1
  %137 = load i32, ptr %136, align 4
  %138 = icmp slt i32 %134, %137
  br i1 %138, label %139, label %157

139:                                              ; preds = %133
  %140 = load ptr, ptr %8, align 8
  %141 = getelementptr inbounds %struct.stb_vorbis, ptr %140, i32 0, i32 40
  %142 = load i32, ptr %14, align 4
  %143 = sext i32 %142 to i64
  %144 = getelementptr inbounds [16 x ptr], ptr %141, i64 0, i64 %143
  %145 = load ptr, ptr %144, align 8
  %146 = load i32, ptr %17, align 4
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds float, ptr %145, i64 %147
  %149 = load ptr, ptr %8, align 8
  %150 = getelementptr inbounds %struct.stb_vorbis, ptr %149, i32 0, i32 41
  %151 = load i32, ptr %14, align 4
  %152 = sext i32 %151 to i64
  %153 = getelementptr inbounds [16 x ptr], ptr %150, i64 0, i64 %152
  store ptr %148, ptr %153, align 8
  br label %154

154:                                              ; preds = %139
  %155 = load i32, ptr %14, align 4
  %156 = add nsw i32 %155, 1
  store i32 %156, ptr %14, align 4
  br label %133, !llvm.loop !15

157:                                              ; preds = %133
  %158 = load ptr, ptr %11, align 8
  %159 = icmp ne ptr %158, null
  br i1 %159, label %160, label %165

160:                                              ; preds = %157
  %161 = load ptr, ptr %8, align 8
  %162 = getelementptr inbounds %struct.stb_vorbis, ptr %161, i32 0, i32 1
  %163 = load i32, ptr %162, align 4
  %164 = load ptr, ptr %11, align 8
  store i32 %163, ptr %164, align 4
  br label %165

165:                                              ; preds = %160, %157
  %166 = load i32, ptr %15, align 4
  %167 = load ptr, ptr %13, align 8
  store i32 %166, ptr %167, align 4
  %168 = load ptr, ptr %8, align 8
  %169 = getelementptr inbounds %struct.stb_vorbis, ptr %168, i32 0, i32 41
  %170 = getelementptr inbounds [16 x ptr], ptr %169, i64 0, i64 0
  %171 = load ptr, ptr %12, align 8
  store ptr %170, ptr %171, align 8
  %172 = load ptr, ptr %8, align 8
  %173 = getelementptr inbounds %struct.stb_vorbis, ptr %172, i32 0, i32 11
  %174 = load ptr, ptr %173, align 8
  %175 = load ptr, ptr %9, align 8
  %176 = ptrtoint ptr %174 to i64
  %177 = ptrtoint ptr %175 to i64
  %178 = sub i64 %176, %177
  %179 = trunc i64 %178 to i32
  store i32 %179, ptr %7, align 4
  br label %180

180:                                              ; preds = %165, %121, %110, %78, %52, %31, %23
  %181 = load i32, ptr %7, align 4
  ret i32 %181
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @error(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stb_vorbis, ptr %6, i32 0, i32 23
  store i32 %5, ptr %7, align 4
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds %struct.stb_vorbis, ptr %8, i32 0, i32 22
  %10 = load i32, ptr %9, align 8
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %19, label %12

12:                                               ; preds = %2
  %13 = load i32, ptr %4, align 4
  %14 = icmp ne i32 %13, 1
  br i1 %14, label %15, label %19

15:                                               ; preds = %12
  %16 = load i32, ptr %4, align 4
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds %struct.stb_vorbis, ptr %17, i32 0, i32 23
  store i32 %16, ptr %18, align 4
  br label %19

19:                                               ; preds = %15, %12, %2
  ret i32 0
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_search_for_page_pushdata(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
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
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  store i32 0, ptr %8, align 4
  br label %17

17:                                               ; preds = %30, %3
  %18 = load i32, ptr %8, align 4
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds %struct.stb_vorbis, ptr %19, i32 0, i32 71
  %21 = load i32, ptr %20, align 8
  %22 = icmp slt i32 %18, %21
  br i1 %22, label %23, label %33

23:                                               ; preds = %17
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 72
  %26 = load i32, ptr %8, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [4 x %struct.CRCscan], ptr %25, i64 0, i64 %27
  %29 = getelementptr inbounds %struct.CRCscan, ptr %28, i32 0, i32 3
  store i32 0, ptr %29, align 4
  br label %30

30:                                               ; preds = %23
  %31 = load i32, ptr %8, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %8, align 4
  br label %17, !llvm.loop !16

33:                                               ; preds = %17
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds %struct.stb_vorbis, ptr %34, i32 0, i32 71
  %36 = load i32, ptr %35, align 8
  %37 = icmp slt i32 %36, 4
  br i1 %37, label %38, label %265

38:                                               ; preds = %33
  %39 = load i32, ptr %7, align 4
  %40 = icmp slt i32 %39, 4
  br i1 %40, label %41, label %42

41:                                               ; preds = %38
  store i32 0, ptr %4, align 4
  br label %409

42:                                               ; preds = %38
  %43 = load i32, ptr %7, align 4
  %44 = sub nsw i32 %43, 3
  store i32 %44, ptr %7, align 4
  store i32 0, ptr %8, align 4
  br label %45

45:                                               ; preds = %261, %42
  %46 = load i32, ptr %8, align 4
  %47 = load i32, ptr %7, align 4
  %48 = icmp slt i32 %46, %47
  br i1 %48, label %49, label %264

49:                                               ; preds = %45
  %50 = load ptr, ptr %6, align 8
  %51 = load i32, ptr %8, align 4
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds i8, ptr %50, i64 %52
  %54 = load i8, ptr %53, align 1
  %55 = zext i8 %54 to i32
  %56 = icmp eq i32 %55, 79
  br i1 %56, label %57, label %260

57:                                               ; preds = %49
  %58 = load ptr, ptr %6, align 8
  %59 = load i32, ptr %8, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds i8, ptr %58, i64 %60
  %62 = call i32 @memcmp(ptr noundef %61, ptr noundef @ogg_page_header, i64 noundef 4) #4
  %63 = icmp eq i32 0, %62
  br i1 %63, label %64, label %259

64:                                               ; preds = %57
  %65 = load i32, ptr %8, align 4
  %66 = add nsw i32 %65, 26
  %67 = load i32, ptr %7, align 4
  %68 = icmp sge i32 %66, %67
  br i1 %68, label %82, label %69

69:                                               ; preds = %64
  %70 = load i32, ptr %8, align 4
  %71 = add nsw i32 %70, 27
  %72 = load ptr, ptr %6, align 8
  %73 = load i32, ptr %8, align 4
  %74 = add nsw i32 %73, 26
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds i8, ptr %72, i64 %75
  %77 = load i8, ptr %76, align 1
  %78 = zext i8 %77 to i32
  %79 = add nsw i32 %71, %78
  %80 = load i32, ptr %7, align 4
  %81 = icmp sge i32 %79, %80
  br i1 %81, label %82, label %84

82:                                               ; preds = %69, %64
  %83 = load i32, ptr %8, align 4
  store i32 %83, ptr %7, align 4
  br label %264

84:                                               ; preds = %69
  %85 = load ptr, ptr %6, align 8
  %86 = load i32, ptr %8, align 4
  %87 = add nsw i32 %86, 26
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds i8, ptr %85, i64 %88
  %90 = load i8, ptr %89, align 1
  %91 = zext i8 %90 to i32
  %92 = add nsw i32 27, %91
  store i32 %92, ptr %11, align 4
  store i32 0, ptr %9, align 4
  br label %93

93:                                               ; preds = %115, %84
  %94 = load i32, ptr %9, align 4
  %95 = load ptr, ptr %6, align 8
  %96 = load i32, ptr %8, align 4
  %97 = add nsw i32 %96, 26
  %98 = sext i32 %97 to i64
  %99 = getelementptr inbounds i8, ptr %95, i64 %98
  %100 = load i8, ptr %99, align 1
  %101 = zext i8 %100 to i32
  %102 = icmp slt i32 %94, %101
  br i1 %102, label %103, label %118

103:                                              ; preds = %93
  %104 = load ptr, ptr %6, align 8
  %105 = load i32, ptr %8, align 4
  %106 = add nsw i32 %105, 27
  %107 = load i32, ptr %9, align 4
  %108 = add nsw i32 %106, %107
  %109 = sext i32 %108 to i64
  %110 = getelementptr inbounds i8, ptr %104, i64 %109
  %111 = load i8, ptr %110, align 1
  %112 = zext i8 %111 to i32
  %113 = load i32, ptr %11, align 4
  %114 = add nsw i32 %113, %112
  store i32 %114, ptr %11, align 4
  br label %115

115:                                              ; preds = %103
  %116 = load i32, ptr %9, align 4
  %117 = add nsw i32 %116, 1
  store i32 %117, ptr %9, align 4
  br label %93, !llvm.loop !17

118:                                              ; preds = %93
  store i32 0, ptr %12, align 4
  store i32 0, ptr %9, align 4
  br label %119

119:                                              ; preds = %132, %118
  %120 = load i32, ptr %9, align 4
  %121 = icmp slt i32 %120, 22
  br i1 %121, label %122, label %135

122:                                              ; preds = %119
  %123 = load i32, ptr %12, align 4
  %124 = load ptr, ptr %6, align 8
  %125 = load i32, ptr %8, align 4
  %126 = load i32, ptr %9, align 4
  %127 = add nsw i32 %125, %126
  %128 = sext i32 %127 to i64
  %129 = getelementptr inbounds i8, ptr %124, i64 %128
  %130 = load i8, ptr %129, align 1
  %131 = call i32 @crc32_update(i32 noundef %123, i8 noundef zeroext %130) #4
  store i32 %131, ptr %12, align 4
  br label %132

132:                                              ; preds = %122
  %133 = load i32, ptr %9, align 4
  %134 = add nsw i32 %133, 1
  store i32 %134, ptr %9, align 4
  br label %119, !llvm.loop !18

135:                                              ; preds = %119
  br label %136

136:                                              ; preds = %142, %135
  %137 = load i32, ptr %9, align 4
  %138 = icmp slt i32 %137, 26
  br i1 %138, label %139, label %145

139:                                              ; preds = %136
  %140 = load i32, ptr %12, align 4
  %141 = call i32 @crc32_update(i32 noundef %140, i8 noundef zeroext 0) #4
  store i32 %141, ptr %12, align 4
  br label %142

142:                                              ; preds = %139
  %143 = load i32, ptr %9, align 4
  %144 = add nsw i32 %143, 1
  store i32 %144, ptr %9, align 4
  br label %136, !llvm.loop !19

145:                                              ; preds = %136
  %146 = load ptr, ptr %5, align 8
  %147 = getelementptr inbounds %struct.stb_vorbis, ptr %146, i32 0, i32 71
  %148 = load i32, ptr %147, align 8
  %149 = add nsw i32 %148, 1
  store i32 %149, ptr %147, align 8
  store i32 %148, ptr %10, align 4
  %150 = load i32, ptr %11, align 4
  %151 = load i32, ptr %9, align 4
  %152 = sub nsw i32 %150, %151
  %153 = load ptr, ptr %5, align 8
  %154 = getelementptr inbounds %struct.stb_vorbis, ptr %153, i32 0, i32 72
  %155 = load i32, ptr %10, align 4
  %156 = sext i32 %155 to i64
  %157 = getelementptr inbounds [4 x %struct.CRCscan], ptr %154, i64 0, i64 %156
  %158 = getelementptr inbounds %struct.CRCscan, ptr %157, i32 0, i32 1
  store i32 %152, ptr %158, align 4
  %159 = load i32, ptr %12, align 4
  %160 = load ptr, ptr %5, align 8
  %161 = getelementptr inbounds %struct.stb_vorbis, ptr %160, i32 0, i32 72
  %162 = load i32, ptr %10, align 4
  %163 = sext i32 %162 to i64
  %164 = getelementptr inbounds [4 x %struct.CRCscan], ptr %161, i64 0, i64 %163
  %165 = getelementptr inbounds %struct.CRCscan, ptr %164, i32 0, i32 2
  store i32 %159, ptr %165, align 8
  %166 = load ptr, ptr %6, align 8
  %167 = load i32, ptr %8, align 4
  %168 = add nsw i32 %167, 22
  %169 = sext i32 %168 to i64
  %170 = getelementptr inbounds i8, ptr %166, i64 %169
  %171 = load i8, ptr %170, align 1
  %172 = zext i8 %171 to i32
  %173 = load ptr, ptr %6, align 8
  %174 = load i32, ptr %8, align 4
  %175 = add nsw i32 %174, 23
  %176 = sext i32 %175 to i64
  %177 = getelementptr inbounds i8, ptr %173, i64 %176
  %178 = load i8, ptr %177, align 1
  %179 = zext i8 %178 to i32
  %180 = shl i32 %179, 8
  %181 = add nsw i32 %172, %180
  %182 = load ptr, ptr %6, align 8
  %183 = load i32, ptr %8, align 4
  %184 = add nsw i32 %183, 24
  %185 = sext i32 %184 to i64
  %186 = getelementptr inbounds i8, ptr %182, i64 %185
  %187 = load i8, ptr %186, align 1
  %188 = zext i8 %187 to i32
  %189 = shl i32 %188, 16
  %190 = add nsw i32 %181, %189
  %191 = load ptr, ptr %6, align 8
  %192 = load i32, ptr %8, align 4
  %193 = add nsw i32 %192, 25
  %194 = sext i32 %193 to i64
  %195 = getelementptr inbounds i8, ptr %191, i64 %194
  %196 = load i8, ptr %195, align 1
  %197 = zext i8 %196 to i32
  %198 = shl i32 %197, 24
  %199 = add nsw i32 %190, %198
  %200 = load ptr, ptr %5, align 8
  %201 = getelementptr inbounds %struct.stb_vorbis, ptr %200, i32 0, i32 72
  %202 = load i32, ptr %10, align 4
  %203 = sext i32 %202 to i64
  %204 = getelementptr inbounds [4 x %struct.CRCscan], ptr %201, i64 0, i64 %203
  %205 = getelementptr inbounds %struct.CRCscan, ptr %204, i32 0, i32 0
  store i32 %199, ptr %205, align 8
  %206 = load ptr, ptr %6, align 8
  %207 = load i32, ptr %8, align 4
  %208 = add nsw i32 %207, 27
  %209 = load ptr, ptr %6, align 8
  %210 = load i32, ptr %8, align 4
  %211 = add nsw i32 %210, 26
  %212 = sext i32 %211 to i64
  %213 = getelementptr inbounds i8, ptr %209, i64 %212
  %214 = load i8, ptr %213, align 1
  %215 = zext i8 %214 to i32
  %216 = add nsw i32 %208, %215
  %217 = sub nsw i32 %216, 1
  %218 = sext i32 %217 to i64
  %219 = getelementptr inbounds i8, ptr %206, i64 %218
  %220 = load i8, ptr %219, align 1
  %221 = zext i8 %220 to i32
  %222 = icmp eq i32 %221, 255
  br i1 %222, label %223, label %230

223:                                              ; preds = %145
  %224 = load ptr, ptr %5, align 8
  %225 = getelementptr inbounds %struct.stb_vorbis, ptr %224, i32 0, i32 72
  %226 = load i32, ptr %10, align 4
  %227 = sext i32 %226 to i64
  %228 = getelementptr inbounds [4 x %struct.CRCscan], ptr %225, i64 0, i64 %227
  %229 = getelementptr inbounds %struct.CRCscan, ptr %228, i32 0, i32 4
  store i64 -1, ptr %229, align 8
  br label %243

230:                                              ; preds = %145
  %231 = load ptr, ptr %6, align 8
  %232 = load i32, ptr %8, align 4
  %233 = sext i32 %232 to i64
  %234 = getelementptr inbounds i8, ptr %231, i64 %233
  %235 = getelementptr inbounds i8, ptr %234, i64 6
  %236 = call i64 @get64raw(ptr noundef %235) #4
  %237 = load ptr, ptr %5, align 8
  %238 = getelementptr inbounds %struct.stb_vorbis, ptr %237, i32 0, i32 72
  %239 = load i32, ptr %10, align 4
  %240 = sext i32 %239 to i64
  %241 = getelementptr inbounds [4 x %struct.CRCscan], ptr %238, i64 0, i64 %240
  %242 = getelementptr inbounds %struct.CRCscan, ptr %241, i32 0, i32 4
  store i64 %236, ptr %242, align 8
  br label %243

243:                                              ; preds = %230, %223
  %244 = load i32, ptr %8, align 4
  %245 = load i32, ptr %9, align 4
  %246 = add nsw i32 %244, %245
  %247 = load ptr, ptr %5, align 8
  %248 = getelementptr inbounds %struct.stb_vorbis, ptr %247, i32 0, i32 72
  %249 = load i32, ptr %10, align 4
  %250 = sext i32 %249 to i64
  %251 = getelementptr inbounds [4 x %struct.CRCscan], ptr %248, i64 0, i64 %250
  %252 = getelementptr inbounds %struct.CRCscan, ptr %251, i32 0, i32 3
  store i32 %246, ptr %252, align 4
  %253 = load ptr, ptr %5, align 8
  %254 = getelementptr inbounds %struct.stb_vorbis, ptr %253, i32 0, i32 71
  %255 = load i32, ptr %254, align 8
  %256 = icmp eq i32 %255, 4
  br i1 %256, label %257, label %258

257:                                              ; preds = %243
  br label %264

258:                                              ; preds = %243
  br label %259

259:                                              ; preds = %258, %57
  br label %260

260:                                              ; preds = %259, %49
  br label %261

261:                                              ; preds = %260
  %262 = load i32, ptr %8, align 4
  %263 = add nsw i32 %262, 1
  store i32 %263, ptr %8, align 4
  br label %45, !llvm.loop !20

264:                                              ; preds = %257, %82, %45
  br label %265

265:                                              ; preds = %264, %33
  store i32 0, ptr %8, align 4
  br label %266

266:                                              ; preds = %406, %265
  %267 = load i32, ptr %8, align 4
  %268 = load ptr, ptr %5, align 8
  %269 = getelementptr inbounds %struct.stb_vorbis, ptr %268, i32 0, i32 71
  %270 = load i32, ptr %269, align 8
  %271 = icmp slt i32 %267, %270
  br i1 %271, label %272, label %407

272:                                              ; preds = %266
  %273 = load ptr, ptr %5, align 8
  %274 = getelementptr inbounds %struct.stb_vorbis, ptr %273, i32 0, i32 72
  %275 = load i32, ptr %8, align 4
  %276 = sext i32 %275 to i64
  %277 = getelementptr inbounds [4 x %struct.CRCscan], ptr %274, i64 0, i64 %276
  %278 = getelementptr inbounds %struct.CRCscan, ptr %277, i32 0, i32 3
  %279 = load i32, ptr %278, align 4
  store i32 %279, ptr %15, align 4
  %280 = load ptr, ptr %5, align 8
  %281 = getelementptr inbounds %struct.stb_vorbis, ptr %280, i32 0, i32 72
  %282 = load i32, ptr %8, align 4
  %283 = sext i32 %282 to i64
  %284 = getelementptr inbounds [4 x %struct.CRCscan], ptr %281, i64 0, i64 %283
  %285 = getelementptr inbounds %struct.CRCscan, ptr %284, i32 0, i32 1
  %286 = load i32, ptr %285, align 4
  store i32 %286, ptr %16, align 4
  %287 = load i32, ptr %16, align 4
  %288 = load i32, ptr %7, align 4
  %289 = load i32, ptr %15, align 4
  %290 = sub nsw i32 %288, %289
  %291 = icmp sgt i32 %287, %290
  br i1 %291, label %292, label %296

292:                                              ; preds = %272
  %293 = load i32, ptr %7, align 4
  %294 = load i32, ptr %15, align 4
  %295 = sub nsw i32 %293, %294
  store i32 %295, ptr %16, align 4
  br label %296

296:                                              ; preds = %292, %272
  %297 = load ptr, ptr %5, align 8
  %298 = getelementptr inbounds %struct.stb_vorbis, ptr %297, i32 0, i32 72
  %299 = load i32, ptr %8, align 4
  %300 = sext i32 %299 to i64
  %301 = getelementptr inbounds [4 x %struct.CRCscan], ptr %298, i64 0, i64 %300
  %302 = getelementptr inbounds %struct.CRCscan, ptr %301, i32 0, i32 2
  %303 = load i32, ptr %302, align 8
  store i32 %303, ptr %13, align 4
  store i32 0, ptr %14, align 4
  br label %304

304:                                              ; preds = %318, %296
  %305 = load i32, ptr %14, align 4
  %306 = load i32, ptr %16, align 4
  %307 = icmp slt i32 %305, %306
  br i1 %307, label %308, label %321

308:                                              ; preds = %304
  %309 = load i32, ptr %13, align 4
  %310 = load ptr, ptr %6, align 8
  %311 = load i32, ptr %15, align 4
  %312 = load i32, ptr %14, align 4
  %313 = add nsw i32 %311, %312
  %314 = sext i32 %313 to i64
  %315 = getelementptr inbounds i8, ptr %310, i64 %314
  %316 = load i8, ptr %315, align 1
  %317 = call i32 @crc32_update(i32 noundef %309, i8 noundef zeroext %316) #4
  store i32 %317, ptr %13, align 4
  br label %318

318:                                              ; preds = %308
  %319 = load i32, ptr %14, align 4
  %320 = add nsw i32 %319, 1
  store i32 %320, ptr %14, align 4
  br label %304, !llvm.loop !21

321:                                              ; preds = %304
  %322 = load i32, ptr %16, align 4
  %323 = load ptr, ptr %5, align 8
  %324 = getelementptr inbounds %struct.stb_vorbis, ptr %323, i32 0, i32 72
  %325 = load i32, ptr %8, align 4
  %326 = sext i32 %325 to i64
  %327 = getelementptr inbounds [4 x %struct.CRCscan], ptr %324, i64 0, i64 %326
  %328 = getelementptr inbounds %struct.CRCscan, ptr %327, i32 0, i32 1
  %329 = load i32, ptr %328, align 4
  %330 = sub nsw i32 %329, %322
  store i32 %330, ptr %328, align 4
  %331 = load i32, ptr %13, align 4
  %332 = load ptr, ptr %5, align 8
  %333 = getelementptr inbounds %struct.stb_vorbis, ptr %332, i32 0, i32 72
  %334 = load i32, ptr %8, align 4
  %335 = sext i32 %334 to i64
  %336 = getelementptr inbounds [4 x %struct.CRCscan], ptr %333, i64 0, i64 %335
  %337 = getelementptr inbounds %struct.CRCscan, ptr %336, i32 0, i32 2
  store i32 %331, ptr %337, align 8
  %338 = load ptr, ptr %5, align 8
  %339 = getelementptr inbounds %struct.stb_vorbis, ptr %338, i32 0, i32 72
  %340 = load i32, ptr %8, align 4
  %341 = sext i32 %340 to i64
  %342 = getelementptr inbounds [4 x %struct.CRCscan], ptr %339, i64 0, i64 %341
  %343 = getelementptr inbounds %struct.CRCscan, ptr %342, i32 0, i32 1
  %344 = load i32, ptr %343, align 4
  %345 = icmp eq i32 %344, 0
  br i1 %345, label %346, label %403

346:                                              ; preds = %321
  %347 = load ptr, ptr %5, align 8
  %348 = getelementptr inbounds %struct.stb_vorbis, ptr %347, i32 0, i32 72
  %349 = load i32, ptr %8, align 4
  %350 = sext i32 %349 to i64
  %351 = getelementptr inbounds [4 x %struct.CRCscan], ptr %348, i64 0, i64 %350
  %352 = getelementptr inbounds %struct.CRCscan, ptr %351, i32 0, i32 2
  %353 = load i32, ptr %352, align 8
  %354 = load ptr, ptr %5, align 8
  %355 = getelementptr inbounds %struct.stb_vorbis, ptr %354, i32 0, i32 72
  %356 = load i32, ptr %8, align 4
  %357 = sext i32 %356 to i64
  %358 = getelementptr inbounds [4 x %struct.CRCscan], ptr %355, i64 0, i64 %357
  %359 = getelementptr inbounds %struct.CRCscan, ptr %358, i32 0, i32 0
  %360 = load i32, ptr %359, align 8
  %361 = icmp eq i32 %353, %360
  br i1 %361, label %362, label %389

362:                                              ; preds = %346
  %363 = load i32, ptr %15, align 4
  %364 = load i32, ptr %16, align 4
  %365 = add nsw i32 %363, %364
  store i32 %365, ptr %7, align 4
  %366 = load ptr, ptr %5, align 8
  %367 = getelementptr inbounds %struct.stb_vorbis, ptr %366, i32 0, i32 71
  store i32 -1, ptr %367, align 8
  %368 = load ptr, ptr %5, align 8
  %369 = getelementptr inbounds %struct.stb_vorbis, ptr %368, i32 0, i32 43
  store i32 0, ptr %369, align 8
  %370 = load ptr, ptr %5, align 8
  %371 = getelementptr inbounds %struct.stb_vorbis, ptr %370, i32 0, i32 61
  store i32 -1, ptr %371, align 8
  %372 = load ptr, ptr %5, align 8
  %373 = getelementptr inbounds %struct.stb_vorbis, ptr %372, i32 0, i32 72
  %374 = load i32, ptr %8, align 4
  %375 = sext i32 %374 to i64
  %376 = getelementptr inbounds [4 x %struct.CRCscan], ptr %373, i64 0, i64 %375
  %377 = getelementptr inbounds %struct.CRCscan, ptr %376, i32 0, i32 4
  %378 = load i64, ptr %377, align 8
  %379 = load ptr, ptr %5, align 8
  %380 = getelementptr inbounds %struct.stb_vorbis, ptr %379, i32 0, i32 45
  store i64 %378, ptr %380, align 8
  %381 = load ptr, ptr %5, align 8
  %382 = getelementptr inbounds %struct.stb_vorbis, ptr %381, i32 0, i32 45
  %383 = load i64, ptr %382, align 8
  %384 = icmp ne i64 %383, -1
  %385 = zext i1 %384 to i32
  %386 = load ptr, ptr %5, align 8
  %387 = getelementptr inbounds %struct.stb_vorbis, ptr %386, i32 0, i32 46
  store i32 %385, ptr %387, align 8
  %388 = load i32, ptr %7, align 4
  store i32 %388, ptr %4, align 4
  br label %409

389:                                              ; preds = %346
  %390 = load ptr, ptr %5, align 8
  %391 = getelementptr inbounds %struct.stb_vorbis, ptr %390, i32 0, i32 72
  %392 = load i32, ptr %8, align 4
  %393 = sext i32 %392 to i64
  %394 = getelementptr inbounds [4 x %struct.CRCscan], ptr %391, i64 0, i64 %393
  %395 = load ptr, ptr %5, align 8
  %396 = getelementptr inbounds %struct.stb_vorbis, ptr %395, i32 0, i32 72
  %397 = load ptr, ptr %5, align 8
  %398 = getelementptr inbounds %struct.stb_vorbis, ptr %397, i32 0, i32 71
  %399 = load i32, ptr %398, align 8
  %400 = add nsw i32 %399, -1
  store i32 %400, ptr %398, align 8
  %401 = sext i32 %400 to i64
  %402 = getelementptr inbounds [4 x %struct.CRCscan], ptr %396, i64 0, i64 %401
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %394, ptr align 8 %402, i64 24, i1 false)
  br label %406

403:                                              ; preds = %321
  %404 = load i32, ptr %8, align 4
  %405 = add nsw i32 %404, 1
  store i32 %405, ptr %8, align 4
  br label %406

406:                                              ; preds = %403, %389
  br label %266, !llvm.loop !22

407:                                              ; preds = %266
  %408 = load i32, ptr %7, align 4
  store i32 %408, ptr %4, align 4
  br label %409

409:                                              ; preds = %407, %362, %41
  %410 = load i32, ptr %4, align 4
  ret i32 %410
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @is_whole_packet_present(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 61
  %11 = load i32, ptr %10, align 8
  store i32 %11, ptr %4, align 4
  store i32 1, ptr %5, align 4
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds %struct.stb_vorbis, ptr %12, i32 0, i32 11
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %6, align 8
  %15 = load i32, ptr %4, align 4
  %16 = icmp ne i32 %15, -1
  br i1 %16, label %17, label %65

17:                                               ; preds = %1
  br label %18

18:                                               ; preds = %45, %17
  %19 = load i32, ptr %4, align 4
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 56
  %22 = load i32, ptr %21, align 8
  %23 = icmp slt i32 %19, %22
  br i1 %23, label %24, label %48

24:                                               ; preds = %18
  %25 = load ptr, ptr %3, align 8
  %26 = getelementptr inbounds %struct.stb_vorbis, ptr %25, i32 0, i32 57
  %27 = load i32, ptr %4, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds [255 x i8], ptr %26, i64 0, i64 %28
  %30 = load i8, ptr %29, align 1
  %31 = zext i8 %30 to i32
  %32 = load ptr, ptr %6, align 8
  %33 = sext i32 %31 to i64
  %34 = getelementptr inbounds i8, ptr %32, i64 %33
  store ptr %34, ptr %6, align 8
  %35 = load ptr, ptr %3, align 8
  %36 = getelementptr inbounds %struct.stb_vorbis, ptr %35, i32 0, i32 57
  %37 = load i32, ptr %4, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds [255 x i8], ptr %36, i64 0, i64 %38
  %40 = load i8, ptr %39, align 1
  %41 = zext i8 %40 to i32
  %42 = icmp slt i32 %41, 255
  br i1 %42, label %43, label %44

43:                                               ; preds = %24
  br label %48

44:                                               ; preds = %24
  br label %45

45:                                               ; preds = %44
  %46 = load i32, ptr %4, align 4
  %47 = add nsw i32 %46, 1
  store i32 %47, ptr %4, align 4
  br label %18, !llvm.loop !23

48:                                               ; preds = %43, %18
  %49 = load i32, ptr %4, align 4
  %50 = load ptr, ptr %3, align 8
  %51 = getelementptr inbounds %struct.stb_vorbis, ptr %50, i32 0, i32 56
  %52 = load i32, ptr %51, align 8
  %53 = icmp eq i32 %49, %52
  br i1 %53, label %54, label %55

54:                                               ; preds = %48
  store i32 -1, ptr %4, align 4
  br label %55

55:                                               ; preds = %54, %48
  %56 = load ptr, ptr %6, align 8
  %57 = load ptr, ptr %3, align 8
  %58 = getelementptr inbounds %struct.stb_vorbis, ptr %57, i32 0, i32 13
  %59 = load ptr, ptr %58, align 8
  %60 = icmp ugt ptr %56, %59
  br i1 %60, label %61, label %64

61:                                               ; preds = %55
  %62 = load ptr, ptr %3, align 8
  %63 = call i32 @error(ptr noundef %62, i32 noundef 1) #4
  store i32 %63, ptr %2, align 4
  br label %188

64:                                               ; preds = %55
  store i32 0, ptr %5, align 4
  br label %65

65:                                               ; preds = %64, %1
  br label %66

66:                                               ; preds = %186, %65
  %67 = load i32, ptr %4, align 4
  %68 = icmp eq i32 %67, -1
  br i1 %68, label %69, label %187

69:                                               ; preds = %66
  %70 = load ptr, ptr %6, align 8
  %71 = getelementptr inbounds i8, ptr %70, i64 26
  %72 = load ptr, ptr %3, align 8
  %73 = getelementptr inbounds %struct.stb_vorbis, ptr %72, i32 0, i32 13
  %74 = load ptr, ptr %73, align 8
  %75 = icmp uge ptr %71, %74
  br i1 %75, label %76, label %79

76:                                               ; preds = %69
  %77 = load ptr, ptr %3, align 8
  %78 = call i32 @error(ptr noundef %77, i32 noundef 1) #4
  store i32 %78, ptr %2, align 4
  br label %188

79:                                               ; preds = %69
  %80 = load ptr, ptr %6, align 8
  %81 = call i32 @memcmp(ptr noundef %80, ptr noundef @ogg_page_header, i64 noundef 4) #4
  %82 = icmp ne i32 %81, 0
  br i1 %82, label %83, label %86

83:                                               ; preds = %79
  %84 = load ptr, ptr %3, align 8
  %85 = call i32 @error(ptr noundef %84, i32 noundef 21) #4
  store i32 %85, ptr %2, align 4
  br label %188

86:                                               ; preds = %79
  %87 = load ptr, ptr %6, align 8
  %88 = getelementptr inbounds i8, ptr %87, i64 4
  %89 = load i8, ptr %88, align 1
  %90 = zext i8 %89 to i32
  %91 = icmp ne i32 %90, 0
  br i1 %91, label %92, label %95

92:                                               ; preds = %86
  %93 = load ptr, ptr %3, align 8
  %94 = call i32 @error(ptr noundef %93, i32 noundef 21) #4
  store i32 %94, ptr %2, align 4
  br label %188

95:                                               ; preds = %86
  %96 = load i32, ptr %5, align 4
  %97 = icmp ne i32 %96, 0
  br i1 %97, label %98, label %115

98:                                               ; preds = %95
  %99 = load ptr, ptr %3, align 8
  %100 = getelementptr inbounds %struct.stb_vorbis, ptr %99, i32 0, i32 43
  %101 = load i32, ptr %100, align 8
  %102 = icmp ne i32 %101, 0
  br i1 %102, label %103, label %114

103:                                              ; preds = %98
  %104 = load ptr, ptr %6, align 8
  %105 = getelementptr inbounds i8, ptr %104, i64 5
  %106 = load i8, ptr %105, align 1
  %107 = zext i8 %106 to i32
  %108 = and i32 %107, 1
  %109 = icmp ne i32 %108, 0
  br i1 %109, label %110, label %113

110:                                              ; preds = %103
  %111 = load ptr, ptr %3, align 8
  %112 = call i32 @error(ptr noundef %111, i32 noundef 21) #4
  store i32 %112, ptr %2, align 4
  br label %188

113:                                              ; preds = %103
  br label %114

114:                                              ; preds = %113, %98
  br label %126

115:                                              ; preds = %95
  %116 = load ptr, ptr %6, align 8
  %117 = getelementptr inbounds i8, ptr %116, i64 5
  %118 = load i8, ptr %117, align 1
  %119 = zext i8 %118 to i32
  %120 = and i32 %119, 1
  %121 = icmp ne i32 %120, 0
  br i1 %121, label %125, label %122

122:                                              ; preds = %115
  %123 = load ptr, ptr %3, align 8
  %124 = call i32 @error(ptr noundef %123, i32 noundef 21) #4
  store i32 %124, ptr %2, align 4
  br label %188

125:                                              ; preds = %115
  br label %126

126:                                              ; preds = %125, %114
  %127 = load ptr, ptr %6, align 8
  %128 = getelementptr inbounds i8, ptr %127, i64 26
  %129 = load i8, ptr %128, align 1
  %130 = zext i8 %129 to i32
  store i32 %130, ptr %8, align 4
  %131 = load ptr, ptr %6, align 8
  %132 = getelementptr inbounds i8, ptr %131, i64 27
  store ptr %132, ptr %7, align 8
  %133 = load ptr, ptr %7, align 8
  %134 = load i32, ptr %8, align 4
  %135 = sext i32 %134 to i64
  %136 = getelementptr inbounds i8, ptr %133, i64 %135
  store ptr %136, ptr %6, align 8
  %137 = load ptr, ptr %6, align 8
  %138 = load ptr, ptr %3, align 8
  %139 = getelementptr inbounds %struct.stb_vorbis, ptr %138, i32 0, i32 13
  %140 = load ptr, ptr %139, align 8
  %141 = icmp ugt ptr %137, %140
  br i1 %141, label %142, label %145

142:                                              ; preds = %126
  %143 = load ptr, ptr %3, align 8
  %144 = call i32 @error(ptr noundef %143, i32 noundef 1) #4
  store i32 %144, ptr %2, align 4
  br label %188

145:                                              ; preds = %126
  store i32 0, ptr %4, align 4
  br label %146

146:                                              ; preds = %169, %145
  %147 = load i32, ptr %4, align 4
  %148 = load i32, ptr %8, align 4
  %149 = icmp slt i32 %147, %148
  br i1 %149, label %150, label %172

150:                                              ; preds = %146
  %151 = load ptr, ptr %7, align 8
  %152 = load i32, ptr %4, align 4
  %153 = sext i32 %152 to i64
  %154 = getelementptr inbounds i8, ptr %151, i64 %153
  %155 = load i8, ptr %154, align 1
  %156 = zext i8 %155 to i32
  %157 = load ptr, ptr %6, align 8
  %158 = sext i32 %156 to i64
  %159 = getelementptr inbounds i8, ptr %157, i64 %158
  store ptr %159, ptr %6, align 8
  %160 = load ptr, ptr %7, align 8
  %161 = load i32, ptr %4, align 4
  %162 = sext i32 %161 to i64
  %163 = getelementptr inbounds i8, ptr %160, i64 %162
  %164 = load i8, ptr %163, align 1
  %165 = zext i8 %164 to i32
  %166 = icmp slt i32 %165, 255
  br i1 %166, label %167, label %168

167:                                              ; preds = %150
  br label %172

168:                                              ; preds = %150
  br label %169

169:                                              ; preds = %168
  %170 = load i32, ptr %4, align 4
  %171 = add nsw i32 %170, 1
  store i32 %171, ptr %4, align 4
  br label %146, !llvm.loop !24

172:                                              ; preds = %167, %146
  %173 = load i32, ptr %4, align 4
  %174 = load i32, ptr %8, align 4
  %175 = icmp eq i32 %173, %174
  br i1 %175, label %176, label %177

176:                                              ; preds = %172
  store i32 -1, ptr %4, align 4
  br label %177

177:                                              ; preds = %176, %172
  %178 = load ptr, ptr %6, align 8
  %179 = load ptr, ptr %3, align 8
  %180 = getelementptr inbounds %struct.stb_vorbis, ptr %179, i32 0, i32 13
  %181 = load ptr, ptr %180, align 8
  %182 = icmp ugt ptr %178, %181
  br i1 %182, label %183, label %186

183:                                              ; preds = %177
  %184 = load ptr, ptr %3, align 8
  %185 = call i32 @error(ptr noundef %184, i32 noundef 1) #4
  store i32 %185, ptr %2, align 4
  br label %188

186:                                              ; preds = %177
  store i32 0, ptr %5, align 4
  br label %66, !llvm.loop !25

187:                                              ; preds = %66
  store i32 1, ptr %2, align 4
  br label %188

188:                                              ; preds = %187, %183, %142, %122, %110, %92, %83, %76, %61
  %189 = load i32, ptr %2, align 4
  ret i32 %189
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_decode_packet(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  %13 = load ptr, ptr %6, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load ptr, ptr %9, align 8
  %16 = call i32 @vorbis_decode_initial(ptr noundef %13, ptr noundef %14, ptr noundef %11, ptr noundef %15, ptr noundef %12, ptr noundef %10) #4
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %19, label %18

18:                                               ; preds = %4
  store i32 0, ptr %5, align 4
  br label %36

19:                                               ; preds = %4
  %20 = load ptr, ptr %6, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = load ptr, ptr %6, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 38
  %24 = getelementptr inbounds [64 x %struct.Mode], ptr %23, i64 0, i64 0
  %25 = load i32, ptr %10, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds %struct.Mode, ptr %24, i64 %26
  %28 = load ptr, ptr %8, align 8
  %29 = load i32, ptr %28, align 4
  %30 = load i32, ptr %11, align 4
  %31 = load ptr, ptr %9, align 8
  %32 = load i32, ptr %31, align 4
  %33 = load i32, ptr %12, align 4
  %34 = load ptr, ptr %8, align 8
  %35 = call i32 @vorbis_decode_packet_rest(ptr noundef %20, ptr noundef %21, ptr noundef %27, i32 noundef %29, i32 noundef %30, i32 noundef %32, i32 noundef %33, ptr noundef %34) #4
  store i32 %35, ptr %5, align 4
  br label %36

36:                                               ; preds = %19, %18
  %37 = load i32, ptr %5, align 4
  ret i32 %37
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @get8_packet(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = call i32 @get8_packet_raw(ptr noundef %4) #4
  store i32 %5, ptr %3, align 4
  %6 = load ptr, ptr %2, align 8
  %7 = getelementptr inbounds %struct.stb_vorbis, ptr %6, i32 0, i32 65
  store i32 0, ptr %7, align 8
  %8 = load i32, ptr %3, align 4
  ret i32 %8
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_finish_frame(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  %15 = load ptr, ptr %6, align 8
  %16 = getelementptr inbounds %struct.stb_vorbis, ptr %15, i32 0, i32 43
  %17 = load i32, ptr %16, align 8
  %18 = icmp slt i32 %17, 0
  br i1 %18, label %19, label %20

19:                                               ; preds = %4
  store i32 0, ptr %5, align 4
  br label %184

20:                                               ; preds = %4
  %21 = load ptr, ptr %6, align 8
  %22 = getelementptr inbounds %struct.stb_vorbis, ptr %21, i32 0, i32 43
  %23 = load i32, ptr %22, align 8
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %25, label %104

25:                                               ; preds = %20
  %26 = load ptr, ptr %6, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 43
  %28 = load i32, ptr %27, align 8
  store i32 %28, ptr %13, align 4
  %29 = load ptr, ptr %6, align 8
  %30 = load i32, ptr %13, align 4
  %31 = call ptr @get_window(ptr noundef %29, i32 noundef %30) #4
  store ptr %31, ptr %14, align 8
  %32 = load ptr, ptr %14, align 8
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %35

34:                                               ; preds = %25
  store i32 0, ptr %5, align 4
  br label %184

35:                                               ; preds = %25
  store i32 0, ptr %11, align 4
  br label %36

36:                                               ; preds = %100, %35
  %37 = load i32, ptr %11, align 4
  %38 = load ptr, ptr %6, align 8
  %39 = getelementptr inbounds %struct.stb_vorbis, ptr %38, i32 0, i32 1
  %40 = load i32, ptr %39, align 4
  %41 = icmp slt i32 %37, %40
  br i1 %41, label %42, label %103

42:                                               ; preds = %36
  store i32 0, ptr %12, align 4
  br label %43

43:                                               ; preds = %96, %42
  %44 = load i32, ptr %12, align 4
  %45 = load i32, ptr %13, align 4
  %46 = icmp slt i32 %44, %45
  br i1 %46, label %47, label %99

47:                                               ; preds = %43
  %48 = load ptr, ptr %6, align 8
  %49 = getelementptr inbounds %struct.stb_vorbis, ptr %48, i32 0, i32 40
  %50 = load i32, ptr %11, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds [16 x ptr], ptr %49, i64 0, i64 %51
  %53 = load ptr, ptr %52, align 8
  %54 = load i32, ptr %8, align 4
  %55 = load i32, ptr %12, align 4
  %56 = add nsw i32 %54, %55
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds float, ptr %53, i64 %57
  %59 = load float, ptr %58, align 4
  %60 = load ptr, ptr %14, align 8
  %61 = load i32, ptr %12, align 4
  %62 = sext i32 %61 to i64
  %63 = getelementptr inbounds float, ptr %60, i64 %62
  %64 = load float, ptr %63, align 4
  %65 = load ptr, ptr %6, align 8
  %66 = getelementptr inbounds %struct.stb_vorbis, ptr %65, i32 0, i32 42
  %67 = load i32, ptr %11, align 4
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds [16 x ptr], ptr %66, i64 0, i64 %68
  %70 = load ptr, ptr %69, align 8
  %71 = load i32, ptr %12, align 4
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds float, ptr %70, i64 %72
  %74 = load float, ptr %73, align 4
  %75 = load ptr, ptr %14, align 8
  %76 = load i32, ptr %13, align 4
  %77 = sub nsw i32 %76, 1
  %78 = load i32, ptr %12, align 4
  %79 = sub nsw i32 %77, %78
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds float, ptr %75, i64 %80
  %82 = load float, ptr %81, align 4
  %83 = fmul float %74, %82
  %84 = call float @llvm.fmuladd.f32(float %59, float %64, float %83)
  %85 = load ptr, ptr %6, align 8
  %86 = getelementptr inbounds %struct.stb_vorbis, ptr %85, i32 0, i32 40
  %87 = load i32, ptr %11, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds [16 x ptr], ptr %86, i64 0, i64 %88
  %90 = load ptr, ptr %89, align 8
  %91 = load i32, ptr %8, align 4
  %92 = load i32, ptr %12, align 4
  %93 = add nsw i32 %91, %92
  %94 = sext i32 %93 to i64
  %95 = getelementptr inbounds float, ptr %90, i64 %94
  store float %84, ptr %95, align 4
  br label %96

96:                                               ; preds = %47
  %97 = load i32, ptr %12, align 4
  %98 = add nsw i32 %97, 1
  store i32 %98, ptr %12, align 4
  br label %43, !llvm.loop !26

99:                                               ; preds = %43
  br label %100

100:                                              ; preds = %99
  %101 = load i32, ptr %11, align 4
  %102 = add nsw i32 %101, 1
  store i32 %102, ptr %11, align 4
  br label %36, !llvm.loop !27

103:                                              ; preds = %36
  br label %104

104:                                              ; preds = %103, %20
  %105 = load ptr, ptr %6, align 8
  %106 = getelementptr inbounds %struct.stb_vorbis, ptr %105, i32 0, i32 43
  %107 = load i32, ptr %106, align 8
  store i32 %107, ptr %10, align 4
  %108 = load i32, ptr %7, align 4
  %109 = load i32, ptr %9, align 4
  %110 = sub nsw i32 %108, %109
  %111 = load ptr, ptr %6, align 8
  %112 = getelementptr inbounds %struct.stb_vorbis, ptr %111, i32 0, i32 43
  store i32 %110, ptr %112, align 8
  %113 = load ptr, ptr %6, align 8
  %114 = getelementptr inbounds %struct.stb_vorbis, ptr %113, i32 0, i32 43
  %115 = load i32, ptr %114, align 8
  %116 = icmp sle i32 %115, 0
  br i1 %116, label %117, label %120

117:                                              ; preds = %104
  %118 = load ptr, ptr %6, align 8
  %119 = getelementptr inbounds %struct.stb_vorbis, ptr %118, i32 0, i32 43
  store i32 -1, ptr %119, align 8
  br label %120

120:                                              ; preds = %117, %104
  store i32 0, ptr %11, align 4
  br label %121

121:                                              ; preds = %160, %120
  %122 = load i32, ptr %11, align 4
  %123 = load ptr, ptr %6, align 8
  %124 = getelementptr inbounds %struct.stb_vorbis, ptr %123, i32 0, i32 1
  %125 = load i32, ptr %124, align 4
  %126 = icmp slt i32 %122, %125
  br i1 %126, label %127, label %163

127:                                              ; preds = %121
  store i32 0, ptr %12, align 4
  br label %128

128:                                              ; preds = %156, %127
  %129 = load i32, ptr %9, align 4
  %130 = load i32, ptr %12, align 4
  %131 = add nsw i32 %129, %130
  %132 = load i32, ptr %7, align 4
  %133 = icmp slt i32 %131, %132
  br i1 %133, label %134, label %159

134:                                              ; preds = %128
  %135 = load ptr, ptr %6, align 8
  %136 = getelementptr inbounds %struct.stb_vorbis, ptr %135, i32 0, i32 40
  %137 = load i32, ptr %11, align 4
  %138 = sext i32 %137 to i64
  %139 = getelementptr inbounds [16 x ptr], ptr %136, i64 0, i64 %138
  %140 = load ptr, ptr %139, align 8
  %141 = load i32, ptr %9, align 4
  %142 = load i32, ptr %12, align 4
  %143 = add nsw i32 %141, %142
  %144 = sext i32 %143 to i64
  %145 = getelementptr inbounds float, ptr %140, i64 %144
  %146 = load float, ptr %145, align 4
  %147 = load ptr, ptr %6, align 8
  %148 = getelementptr inbounds %struct.stb_vorbis, ptr %147, i32 0, i32 42
  %149 = load i32, ptr %11, align 4
  %150 = sext i32 %149 to i64
  %151 = getelementptr inbounds [16 x ptr], ptr %148, i64 0, i64 %150
  %152 = load ptr, ptr %151, align 8
  %153 = load i32, ptr %12, align 4
  %154 = sext i32 %153 to i64
  %155 = getelementptr inbounds float, ptr %152, i64 %154
  store float %146, ptr %155, align 4
  br label %156

156:                                              ; preds = %134
  %157 = load i32, ptr %12, align 4
  %158 = add nsw i32 %157, 1
  store i32 %158, ptr %12, align 4
  br label %128, !llvm.loop !28

159:                                              ; preds = %128
  br label %160

160:                                              ; preds = %159
  %161 = load i32, ptr %11, align 4
  %162 = add nsw i32 %161, 1
  store i32 %162, ptr %11, align 4
  br label %121, !llvm.loop !29

163:                                              ; preds = %121
  %164 = load i32, ptr %10, align 4
  %165 = icmp ne i32 %164, 0
  br i1 %165, label %167, label %166

166:                                              ; preds = %163
  store i32 0, ptr %5, align 4
  br label %184

167:                                              ; preds = %163
  %168 = load i32, ptr %7, align 4
  %169 = load i32, ptr %9, align 4
  %170 = icmp slt i32 %168, %169
  br i1 %170, label %171, label %173

171:                                              ; preds = %167
  %172 = load i32, ptr %7, align 4
  store i32 %172, ptr %9, align 4
  br label %173

173:                                              ; preds = %171, %167
  %174 = load i32, ptr %9, align 4
  %175 = load i32, ptr %8, align 4
  %176 = sub nsw i32 %174, %175
  %177 = load ptr, ptr %6, align 8
  %178 = getelementptr inbounds %struct.stb_vorbis, ptr %177, i32 0, i32 70
  %179 = load i32, ptr %178, align 4
  %180 = add i32 %179, %176
  store i32 %180, ptr %178, align 4
  %181 = load i32, ptr %9, align 4
  %182 = load i32, ptr %8, align 4
  %183 = sub nsw i32 %181, %182
  store i32 %183, ptr %5, align 4
  br label %184

184:                                              ; preds = %173, %166, %34, %19
  %185 = load i32, ptr %5, align 4
  ret i32 %185
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stb_vorbis_open_pushdata(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca %struct.stb_vorbis, align 8
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store ptr %2, ptr %9, align 8
  store ptr %3, ptr %10, align 8
  store ptr %4, ptr %11, align 8
  %14 = load ptr, ptr %11, align 8
  call void @vorbis_init(ptr noundef %13, ptr noundef %14) #4
  %15 = load ptr, ptr %7, align 8
  %16 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 11
  store ptr %15, ptr %16, align 8
  %17 = load ptr, ptr %7, align 8
  %18 = load i32, ptr %8, align 4
  %19 = sext i32 %18 to i64
  %20 = getelementptr inbounds i8, ptr %17, i64 %19
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 13
  store ptr %20, ptr %21, align 8
  %22 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 15
  store i8 1, ptr %22, align 4
  %23 = call i32 @start_decoder(ptr noundef %13) #4
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %36, label %25

25:                                               ; preds = %5
  %26 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 22
  %27 = load i32, ptr %26, align 8
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %29, label %31

29:                                               ; preds = %25
  %30 = load ptr, ptr %10, align 8
  store i32 1, ptr %30, align 4
  br label %35

31:                                               ; preds = %25
  %32 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 23
  %33 = load i32, ptr %32, align 4
  %34 = load ptr, ptr %10, align 8
  store i32 %33, ptr %34, align 4
  br label %35

35:                                               ; preds = %31, %29
  call void @vorbis_deinit(ptr noundef %13) #4
  store ptr null, ptr %6, align 8
  br label %54

36:                                               ; preds = %5
  %37 = call ptr @vorbis_alloc(ptr noundef %13) #4
  store ptr %37, ptr %12, align 8
  %38 = load ptr, ptr %12, align 8
  %39 = icmp ne ptr %38, null
  br i1 %39, label %40, label %53

40:                                               ; preds = %36
  %41 = load ptr, ptr %12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %41, ptr align 8 %13, i64 2024, i1 false)
  %42 = load ptr, ptr %12, align 8
  %43 = getelementptr inbounds %struct.stb_vorbis, ptr %42, i32 0, i32 11
  %44 = load ptr, ptr %43, align 8
  %45 = load ptr, ptr %7, align 8
  %46 = ptrtoint ptr %44 to i64
  %47 = ptrtoint ptr %45 to i64
  %48 = sub i64 %46, %47
  %49 = trunc i64 %48 to i32
  %50 = load ptr, ptr %9, align 8
  store i32 %49, ptr %50, align 4
  %51 = load ptr, ptr %10, align 8
  store i32 0, ptr %51, align 4
  %52 = load ptr, ptr %12, align 8
  store ptr %52, ptr %6, align 8
  br label %54

53:                                               ; preds = %36
  call void @vorbis_deinit(ptr noundef %13) #4
  store ptr null, ptr %6, align 8
  br label %54

54:                                               ; preds = %53, %40, %35
  %55 = load ptr, ptr %6, align 8
  ret ptr %55
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vorbis_init(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = call ptr @memset(ptr noundef %5, i32 noundef 0, i64 noundef 2024) #4
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %24

9:                                                ; preds = %2
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds %struct.stb_vorbis, ptr %10, i32 0, i32 19
  %12 = load ptr, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %11, ptr align 8 %12, i64 16, i1 false)
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 19
  %15 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %14, i32 0, i32 1
  %16 = load i32, ptr %15, align 8
  %17 = and i32 %16, -8
  store i32 %17, ptr %15, align 8
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 19
  %20 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 8
  %22 = load ptr, ptr %3, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 21
  store i32 %21, ptr %23, align 4
  br label %24

24:                                               ; preds = %9, %2
  %25 = load ptr, ptr %3, align 8
  %26 = getelementptr inbounds %struct.stb_vorbis, ptr %25, i32 0, i32 22
  store i32 0, ptr %26, align 8
  %27 = load ptr, ptr %3, align 8
  %28 = getelementptr inbounds %struct.stb_vorbis, ptr %27, i32 0, i32 23
  store i32 0, ptr %28, align 4
  %29 = load ptr, ptr %3, align 8
  %30 = getelementptr inbounds %struct.stb_vorbis, ptr %29, i32 0, i32 11
  store ptr null, ptr %30, align 8
  %31 = load ptr, ptr %3, align 8
  %32 = getelementptr inbounds %struct.stb_vorbis, ptr %31, i32 0, i32 28
  store ptr null, ptr %32, align 8
  %33 = load ptr, ptr %3, align 8
  %34 = getelementptr inbounds %struct.stb_vorbis, ptr %33, i32 0, i32 71
  store i32 -1, ptr %34, align 8
  %35 = load ptr, ptr %3, align 8
  %36 = getelementptr inbounds %struct.stb_vorbis, ptr %35, i32 0, i32 10
  store i32 0, ptr %36, align 4
  %37 = load ptr, ptr %3, align 8
  %38 = getelementptr inbounds %struct.stb_vorbis, ptr %37, i32 0, i32 8
  store ptr null, ptr %38, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @start_decoder(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca [6 x i8], align 1
  %5 = alloca i8, align 1
  %6 = alloca i8, align 1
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
  %17 = alloca ptr, align 8
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca ptr, align 8
  %22 = alloca ptr, align 8
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca ptr, align 8
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca float, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca float, align 4
  %39 = alloca float, align 4
  %40 = alloca float, align 4
  %41 = alloca i32, align 4
  %42 = alloca ptr, align 8
  %43 = alloca [250 x %struct.stbv__floor_ordering], align 16
  %44 = alloca ptr, align 8
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca i32, align 4
  %49 = alloca [64 x i8], align 16
  %50 = alloca ptr, align 8
  %51 = alloca i8, align 1
  %52 = alloca i8, align 1
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca ptr, align 8
  %56 = alloca i32, align 4
  %57 = alloca ptr, align 8
  %58 = alloca i32, align 4
  %59 = alloca i32, align 4
  %60 = alloca i32, align 4
  %61 = alloca ptr, align 8
  %62 = alloca i32, align 4
  %63 = alloca i32, align 4
  %64 = alloca i32, align 4
  %65 = alloca i32, align 4
  %66 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 0, ptr %11, align 4
  store i32 0, ptr %14, align 4
  %67 = load ptr, ptr %3, align 8
  %68 = getelementptr inbounds %struct.stb_vorbis, ptr %67, i32 0, i32 60
  store i8 1, ptr %68, align 1
  %69 = load ptr, ptr %3, align 8
  %70 = call i32 @start_page(ptr noundef %69) #4
  %71 = icmp ne i32 %70, 0
  br i1 %71, label %73, label %72

72:                                               ; preds = %1
  store i32 0, ptr %2, align 4
  br label %3281

73:                                               ; preds = %1
  %74 = load ptr, ptr %3, align 8
  %75 = getelementptr inbounds %struct.stb_vorbis, ptr %74, i32 0, i32 58
  %76 = load i8, ptr %75, align 1
  %77 = zext i8 %76 to i32
  %78 = and i32 %77, 2
  %79 = icmp ne i32 %78, 0
  br i1 %79, label %83, label %80

80:                                               ; preds = %73
  %81 = load ptr, ptr %3, align 8
  %82 = call i32 @error(ptr noundef %81, i32 noundef 34) #4
  store i32 %82, ptr %2, align 4
  br label %3281

83:                                               ; preds = %73
  %84 = load ptr, ptr %3, align 8
  %85 = getelementptr inbounds %struct.stb_vorbis, ptr %84, i32 0, i32 58
  %86 = load i8, ptr %85, align 1
  %87 = zext i8 %86 to i32
  %88 = and i32 %87, 4
  %89 = icmp ne i32 %88, 0
  br i1 %89, label %90, label %93

90:                                               ; preds = %83
  %91 = load ptr, ptr %3, align 8
  %92 = call i32 @error(ptr noundef %91, i32 noundef 34) #4
  store i32 %92, ptr %2, align 4
  br label %3281

93:                                               ; preds = %83
  %94 = load ptr, ptr %3, align 8
  %95 = getelementptr inbounds %struct.stb_vorbis, ptr %94, i32 0, i32 58
  %96 = load i8, ptr %95, align 1
  %97 = zext i8 %96 to i32
  %98 = and i32 %97, 1
  %99 = icmp ne i32 %98, 0
  br i1 %99, label %100, label %103

100:                                              ; preds = %93
  %101 = load ptr, ptr %3, align 8
  %102 = call i32 @error(ptr noundef %101, i32 noundef 34) #4
  store i32 %102, ptr %2, align 4
  br label %3281

103:                                              ; preds = %93
  %104 = load ptr, ptr %3, align 8
  %105 = getelementptr inbounds %struct.stb_vorbis, ptr %104, i32 0, i32 56
  %106 = load i32, ptr %105, align 8
  %107 = icmp ne i32 %106, 1
  br i1 %107, label %108, label %111

108:                                              ; preds = %103
  %109 = load ptr, ptr %3, align 8
  %110 = call i32 @error(ptr noundef %109, i32 noundef 34) #4
  store i32 %110, ptr %2, align 4
  br label %3281

111:                                              ; preds = %103
  %112 = load ptr, ptr %3, align 8
  %113 = getelementptr inbounds %struct.stb_vorbis, ptr %112, i32 0, i32 57
  %114 = getelementptr inbounds [255 x i8], ptr %113, i64 0, i64 0
  %115 = load i8, ptr %114, align 4
  %116 = zext i8 %115 to i32
  %117 = icmp ne i32 %116, 30
  br i1 %117, label %118, label %176

118:                                              ; preds = %111
  %119 = load ptr, ptr %3, align 8
  %120 = getelementptr inbounds %struct.stb_vorbis, ptr %119, i32 0, i32 57
  %121 = getelementptr inbounds [255 x i8], ptr %120, i64 0, i64 0
  %122 = load i8, ptr %121, align 4
  %123 = zext i8 %122 to i32
  %124 = icmp eq i32 %123, 64
  br i1 %124, label %125, label %173

125:                                              ; preds = %118
  %126 = load ptr, ptr %3, align 8
  %127 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 0
  %128 = call i32 @getn(ptr noundef %126, ptr noundef %127, i32 noundef 6) #4
  %129 = icmp ne i32 %128, 0
  br i1 %129, label %130, label %173

130:                                              ; preds = %125
  %131 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 0
  %132 = load i8, ptr %131, align 1
  %133 = zext i8 %132 to i32
  %134 = icmp eq i32 %133, 102
  br i1 %134, label %135, label %173

135:                                              ; preds = %130
  %136 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 1
  %137 = load i8, ptr %136, align 1
  %138 = zext i8 %137 to i32
  %139 = icmp eq i32 %138, 105
  br i1 %139, label %140, label %173

140:                                              ; preds = %135
  %141 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 2
  %142 = load i8, ptr %141, align 1
  %143 = zext i8 %142 to i32
  %144 = icmp eq i32 %143, 115
  br i1 %144, label %145, label %173

145:                                              ; preds = %140
  %146 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 3
  %147 = load i8, ptr %146, align 1
  %148 = zext i8 %147 to i32
  %149 = icmp eq i32 %148, 104
  br i1 %149, label %150, label %173

150:                                              ; preds = %145
  %151 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 4
  %152 = load i8, ptr %151, align 1
  %153 = zext i8 %152 to i32
  %154 = icmp eq i32 %153, 101
  br i1 %154, label %155, label %173

155:                                              ; preds = %150
  %156 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 5
  %157 = load i8, ptr %156, align 1
  %158 = zext i8 %157 to i32
  %159 = icmp eq i32 %158, 97
  br i1 %159, label %160, label %173

160:                                              ; preds = %155
  %161 = load ptr, ptr %3, align 8
  %162 = call zeroext i8 @get8(ptr noundef %161) #4
  %163 = zext i8 %162 to i32
  %164 = icmp eq i32 %163, 100
  br i1 %164, label %165, label %173

165:                                              ; preds = %160
  %166 = load ptr, ptr %3, align 8
  %167 = call zeroext i8 @get8(ptr noundef %166) #4
  %168 = zext i8 %167 to i32
  %169 = icmp eq i32 %168, 0
  br i1 %169, label %170, label %173

170:                                              ; preds = %165
  %171 = load ptr, ptr %3, align 8
  %172 = call i32 @error(ptr noundef %171, i32 noundef 38) #4
  store i32 %172, ptr %2, align 4
  br label %3281

173:                                              ; preds = %165, %160, %155, %150, %145, %140, %135, %130, %125, %118
  %174 = load ptr, ptr %3, align 8
  %175 = call i32 @error(ptr noundef %174, i32 noundef 34) #4
  store i32 %175, ptr %2, align 4
  br label %3281

176:                                              ; preds = %111
  %177 = load ptr, ptr %3, align 8
  %178 = call zeroext i8 @get8(ptr noundef %177) #4
  %179 = zext i8 %178 to i32
  %180 = icmp ne i32 %179, 1
  br i1 %180, label %181, label %184

181:                                              ; preds = %176
  %182 = load ptr, ptr %3, align 8
  %183 = call i32 @error(ptr noundef %182, i32 noundef 34) #4
  store i32 %183, ptr %2, align 4
  br label %3281

184:                                              ; preds = %176
  %185 = load ptr, ptr %3, align 8
  %186 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 0
  %187 = call i32 @getn(ptr noundef %185, ptr noundef %186, i32 noundef 6) #4
  %188 = icmp ne i32 %187, 0
  br i1 %188, label %192, label %189

189:                                              ; preds = %184
  %190 = load ptr, ptr %3, align 8
  %191 = call i32 @error(ptr noundef %190, i32 noundef 10) #4
  store i32 %191, ptr %2, align 4
  br label %3281

192:                                              ; preds = %184
  %193 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 0
  %194 = call i32 @vorbis_validate(ptr noundef %193) #4
  %195 = icmp ne i32 %194, 0
  br i1 %195, label %199, label %196

196:                                              ; preds = %192
  %197 = load ptr, ptr %3, align 8
  %198 = call i32 @error(ptr noundef %197, i32 noundef 34) #4
  store i32 %198, ptr %2, align 4
  br label %3281

199:                                              ; preds = %192
  %200 = load ptr, ptr %3, align 8
  %201 = call i32 @get32(ptr noundef %200) #4
  %202 = icmp ne i32 %201, 0
  br i1 %202, label %203, label %206

203:                                              ; preds = %199
  %204 = load ptr, ptr %3, align 8
  %205 = call i32 @error(ptr noundef %204, i32 noundef 34) #4
  store i32 %205, ptr %2, align 4
  br label %3281

206:                                              ; preds = %199
  %207 = load ptr, ptr %3, align 8
  %208 = call zeroext i8 @get8(ptr noundef %207) #4
  %209 = zext i8 %208 to i32
  %210 = load ptr, ptr %3, align 8
  %211 = getelementptr inbounds %struct.stb_vorbis, ptr %210, i32 0, i32 1
  store i32 %209, ptr %211, align 4
  %212 = load ptr, ptr %3, align 8
  %213 = getelementptr inbounds %struct.stb_vorbis, ptr %212, i32 0, i32 1
  %214 = load i32, ptr %213, align 4
  %215 = icmp ne i32 %214, 0
  br i1 %215, label %219, label %216

216:                                              ; preds = %206
  %217 = load ptr, ptr %3, align 8
  %218 = call i32 @error(ptr noundef %217, i32 noundef 34) #4
  store i32 %218, ptr %2, align 4
  br label %3281

219:                                              ; preds = %206
  %220 = load ptr, ptr %3, align 8
  %221 = getelementptr inbounds %struct.stb_vorbis, ptr %220, i32 0, i32 1
  %222 = load i32, ptr %221, align 4
  %223 = icmp sgt i32 %222, 16
  br i1 %223, label %224, label %227

224:                                              ; preds = %219
  %225 = load ptr, ptr %3, align 8
  %226 = call i32 @error(ptr noundef %225, i32 noundef 5) #4
  store i32 %226, ptr %2, align 4
  br label %3281

227:                                              ; preds = %219
  %228 = load ptr, ptr %3, align 8
  %229 = call i32 @get32(ptr noundef %228) #4
  %230 = load ptr, ptr %3, align 8
  %231 = getelementptr inbounds %struct.stb_vorbis, ptr %230, i32 0, i32 0
  store i32 %229, ptr %231, align 8
  %232 = load ptr, ptr %3, align 8
  %233 = getelementptr inbounds %struct.stb_vorbis, ptr %232, i32 0, i32 0
  %234 = load i32, ptr %233, align 8
  %235 = icmp ne i32 %234, 0
  br i1 %235, label %239, label %236

236:                                              ; preds = %227
  %237 = load ptr, ptr %3, align 8
  %238 = call i32 @error(ptr noundef %237, i32 noundef 34) #4
  store i32 %238, ptr %2, align 4
  br label %3281

239:                                              ; preds = %227
  %240 = load ptr, ptr %3, align 8
  %241 = call i32 @get32(ptr noundef %240) #4
  %242 = load ptr, ptr %3, align 8
  %243 = call i32 @get32(ptr noundef %242) #4
  %244 = load ptr, ptr %3, align 8
  %245 = call i32 @get32(ptr noundef %244) #4
  %246 = load ptr, ptr %3, align 8
  %247 = call zeroext i8 @get8(ptr noundef %246) #4
  store i8 %247, ptr %5, align 1
  %248 = load i8, ptr %5, align 1
  %249 = zext i8 %248 to i32
  %250 = and i32 %249, 15
  store i32 %250, ptr %15, align 4
  %251 = load i8, ptr %5, align 1
  %252 = zext i8 %251 to i32
  %253 = ashr i32 %252, 4
  store i32 %253, ptr %16, align 4
  %254 = load i32, ptr %15, align 4
  %255 = shl i32 1, %254
  %256 = load ptr, ptr %3, align 8
  %257 = getelementptr inbounds %struct.stb_vorbis, ptr %256, i32 0, i32 25
  store i32 %255, ptr %257, align 8
  %258 = load i32, ptr %16, align 4
  %259 = shl i32 1, %258
  %260 = load ptr, ptr %3, align 8
  %261 = getelementptr inbounds %struct.stb_vorbis, ptr %260, i32 0, i32 26
  store i32 %259, ptr %261, align 4
  %262 = load i32, ptr %15, align 4
  %263 = icmp slt i32 %262, 8
  br i1 %263, label %267, label %264

264:                                              ; preds = %239
  %265 = load i32, ptr %15, align 4
  %266 = icmp sgt i32 %265, 13
  br i1 %266, label %267, label %270

267:                                              ; preds = %264, %239
  %268 = load ptr, ptr %3, align 8
  %269 = call i32 @error(ptr noundef %268, i32 noundef 20) #4
  store i32 %269, ptr %2, align 4
  br label %3281

270:                                              ; preds = %264
  %271 = load i32, ptr %16, align 4
  %272 = icmp slt i32 %271, 8
  br i1 %272, label %276, label %273

273:                                              ; preds = %270
  %274 = load i32, ptr %16, align 4
  %275 = icmp sgt i32 %274, 13
  br i1 %275, label %276, label %279

276:                                              ; preds = %273, %270
  %277 = load ptr, ptr %3, align 8
  %278 = call i32 @error(ptr noundef %277, i32 noundef 20) #4
  store i32 %278, ptr %2, align 4
  br label %3281

279:                                              ; preds = %273
  %280 = load i32, ptr %15, align 4
  %281 = load i32, ptr %16, align 4
  %282 = icmp sgt i32 %280, %281
  br i1 %282, label %283, label %286

283:                                              ; preds = %279
  %284 = load ptr, ptr %3, align 8
  %285 = call i32 @error(ptr noundef %284, i32 noundef 20) #4
  store i32 %285, ptr %2, align 4
  br label %3281

286:                                              ; preds = %279
  %287 = load ptr, ptr %3, align 8
  %288 = getelementptr inbounds %struct.stb_vorbis, ptr %287, i32 0, i32 25
  %289 = load i32, ptr %288, align 8
  %290 = load ptr, ptr %3, align 8
  %291 = getelementptr inbounds %struct.stb_vorbis, ptr %290, i32 0, i32 26
  %292 = load i32, ptr %291, align 4
  %293 = icmp sgt i32 %289, %292
  br i1 %293, label %294, label %298

294:                                              ; preds = %286
  %295 = load ptr, ptr %3, align 8
  %296 = getelementptr inbounds %struct.stb_vorbis, ptr %295, i32 0, i32 25
  %297 = load i32, ptr %296, align 8
  br label %302

298:                                              ; preds = %286
  %299 = load ptr, ptr %3, align 8
  %300 = getelementptr inbounds %struct.stb_vorbis, ptr %299, i32 0, i32 26
  %301 = load i32, ptr %300, align 4
  br label %302

302:                                              ; preds = %298, %294
  %303 = phi i32 [ %297, %294 ], [ %301, %298 ]
  store i32 %303, ptr %12, align 4
  %304 = load ptr, ptr %3, align 8
  %305 = call zeroext i8 @get8(ptr noundef %304) #4
  store i8 %305, ptr %5, align 1
  %306 = load i8, ptr %5, align 1
  %307 = zext i8 %306 to i32
  %308 = and i32 %307, 1
  %309 = icmp ne i32 %308, 0
  br i1 %309, label %313, label %310

310:                                              ; preds = %302
  %311 = load ptr, ptr %3, align 8
  %312 = call i32 @error(ptr noundef %311, i32 noundef 34) #4
  store i32 %312, ptr %2, align 4
  br label %3281

313:                                              ; preds = %302
  %314 = load ptr, ptr %3, align 8
  %315 = call i32 @start_page(ptr noundef %314) #4
  %316 = icmp ne i32 %315, 0
  br i1 %316, label %318, label %317

317:                                              ; preds = %313
  store i32 0, ptr %2, align 4
  br label %3281

318:                                              ; preds = %313
  %319 = load ptr, ptr %3, align 8
  %320 = call i32 @start_packet(ptr noundef %319) #4
  %321 = icmp ne i32 %320, 0
  br i1 %321, label %323, label %322

322:                                              ; preds = %318
  store i32 0, ptr %2, align 4
  br label %3281

323:                                              ; preds = %318
  %324 = load ptr, ptr %3, align 8
  %325 = call i32 @next_segment(ptr noundef %324) #4
  %326 = icmp ne i32 %325, 0
  br i1 %326, label %328, label %327

327:                                              ; preds = %323
  store i32 0, ptr %2, align 4
  br label %3281

328:                                              ; preds = %323
  %329 = load ptr, ptr %3, align 8
  %330 = call i32 @get8_packet(ptr noundef %329) #4
  %331 = icmp ne i32 %330, 3
  br i1 %331, label %332, label %335

332:                                              ; preds = %328
  %333 = load ptr, ptr %3, align 8
  %334 = call i32 @error(ptr noundef %333, i32 noundef 20) #4
  store i32 %334, ptr %2, align 4
  br label %3281

335:                                              ; preds = %328
  store i32 0, ptr %8, align 4
  br label %336

336:                                              ; preds = %346, %335
  %337 = load i32, ptr %8, align 4
  %338 = icmp slt i32 %337, 6
  br i1 %338, label %339, label %349

339:                                              ; preds = %336
  %340 = load ptr, ptr %3, align 8
  %341 = call i32 @get8_packet(ptr noundef %340) #4
  %342 = trunc i32 %341 to i8
  %343 = load i32, ptr %8, align 4
  %344 = sext i32 %343 to i64
  %345 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 %344
  store i8 %342, ptr %345, align 1
  br label %346

346:                                              ; preds = %339
  %347 = load i32, ptr %8, align 4
  %348 = add nsw i32 %347, 1
  store i32 %348, ptr %8, align 4
  br label %336, !llvm.loop !30

349:                                              ; preds = %336
  %350 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 0
  %351 = call i32 @vorbis_validate(ptr noundef %350) #4
  %352 = icmp ne i32 %351, 0
  br i1 %352, label %356, label %353

353:                                              ; preds = %349
  %354 = load ptr, ptr %3, align 8
  %355 = call i32 @error(ptr noundef %354, i32 noundef 20) #4
  store i32 %355, ptr %2, align 4
  br label %3281

356:                                              ; preds = %349
  %357 = load ptr, ptr %3, align 8
  %358 = call i32 @get32_packet(ptr noundef %357) #4
  store i32 %358, ptr %7, align 4
  %359 = load i32, ptr %7, align 4
  %360 = icmp slt i32 %359, 0
  br i1 %360, label %364, label %361

361:                                              ; preds = %356
  %362 = load i32, ptr %7, align 4
  %363 = icmp eq i32 %362, 2147483647
  br i1 %363, label %364, label %367

364:                                              ; preds = %361, %356
  %365 = load ptr, ptr %3, align 8
  %366 = call i32 @error(ptr noundef %365, i32 noundef 20) #4
  store i32 %366, ptr %2, align 4
  br label %3281

367:                                              ; preds = %361
  %368 = load ptr, ptr %3, align 8
  %369 = load i32, ptr %7, align 4
  %370 = add nsw i32 %369, 1
  %371 = sext i32 %370 to i64
  %372 = mul i64 1, %371
  %373 = trunc i64 %372 to i32
  %374 = call ptr @setup_malloc(ptr noundef %368, i32 noundef %373) #4
  %375 = load ptr, ptr %3, align 8
  %376 = getelementptr inbounds %struct.stb_vorbis, ptr %375, i32 0, i32 5
  store ptr %374, ptr %376, align 8
  %377 = load ptr, ptr %3, align 8
  %378 = getelementptr inbounds %struct.stb_vorbis, ptr %377, i32 0, i32 5
  %379 = load ptr, ptr %378, align 8
  %380 = icmp eq ptr %379, null
  br i1 %380, label %381, label %384

381:                                              ; preds = %367
  %382 = load ptr, ptr %3, align 8
  %383 = call i32 @error(ptr noundef %382, i32 noundef 3) #4
  store i32 %383, ptr %2, align 4
  br label %3281

384:                                              ; preds = %367
  store i32 0, ptr %8, align 4
  br label %385

385:                                              ; preds = %399, %384
  %386 = load i32, ptr %8, align 4
  %387 = load i32, ptr %7, align 4
  %388 = icmp slt i32 %386, %387
  br i1 %388, label %389, label %402

389:                                              ; preds = %385
  %390 = load ptr, ptr %3, align 8
  %391 = call i32 @get8_packet(ptr noundef %390) #4
  %392 = trunc i32 %391 to i8
  %393 = load ptr, ptr %3, align 8
  %394 = getelementptr inbounds %struct.stb_vorbis, ptr %393, i32 0, i32 5
  %395 = load ptr, ptr %394, align 8
  %396 = load i32, ptr %8, align 4
  %397 = sext i32 %396 to i64
  %398 = getelementptr inbounds i8, ptr %395, i64 %397
  store i8 %392, ptr %398, align 1
  br label %399

399:                                              ; preds = %389
  %400 = load i32, ptr %8, align 4
  %401 = add nsw i32 %400, 1
  store i32 %401, ptr %8, align 4
  br label %385, !llvm.loop !31

402:                                              ; preds = %385
  %403 = load ptr, ptr %3, align 8
  %404 = getelementptr inbounds %struct.stb_vorbis, ptr %403, i32 0, i32 5
  %405 = load ptr, ptr %404, align 8
  %406 = load i32, ptr %7, align 4
  %407 = sext i32 %406 to i64
  %408 = getelementptr inbounds i8, ptr %405, i64 %407
  store i8 0, ptr %408, align 1
  %409 = load ptr, ptr %3, align 8
  %410 = call i32 @get32_packet(ptr noundef %409) #4
  %411 = load ptr, ptr %3, align 8
  %412 = getelementptr inbounds %struct.stb_vorbis, ptr %411, i32 0, i32 6
  store i32 %410, ptr %412, align 8
  %413 = load ptr, ptr %3, align 8
  %414 = getelementptr inbounds %struct.stb_vorbis, ptr %413, i32 0, i32 7
  store ptr null, ptr %414, align 8
  %415 = load ptr, ptr %3, align 8
  %416 = getelementptr inbounds %struct.stb_vorbis, ptr %415, i32 0, i32 6
  %417 = load i32, ptr %416, align 8
  %418 = icmp sgt i32 %417, 0
  br i1 %418, label %419, label %455

419:                                              ; preds = %402
  %420 = load ptr, ptr %3, align 8
  %421 = getelementptr inbounds %struct.stb_vorbis, ptr %420, i32 0, i32 6
  %422 = load i32, ptr %421, align 8
  %423 = icmp sgt i32 %422, 268435455
  br i1 %423, label %424, label %427

424:                                              ; preds = %419
  %425 = load ptr, ptr %3, align 8
  %426 = call i32 @error(ptr noundef %425, i32 noundef 20) #4
  store i32 %426, ptr %2, align 4
  br label %3281

427:                                              ; preds = %419
  %428 = load ptr, ptr %3, align 8
  %429 = load ptr, ptr %3, align 8
  %430 = getelementptr inbounds %struct.stb_vorbis, ptr %429, i32 0, i32 6
  %431 = load i32, ptr %430, align 8
  %432 = sext i32 %431 to i64
  %433 = mul i64 8, %432
  %434 = trunc i64 %433 to i32
  %435 = call ptr @setup_malloc(ptr noundef %428, i32 noundef %434) #4
  %436 = load ptr, ptr %3, align 8
  %437 = getelementptr inbounds %struct.stb_vorbis, ptr %436, i32 0, i32 7
  store ptr %435, ptr %437, align 8
  %438 = load ptr, ptr %3, align 8
  %439 = getelementptr inbounds %struct.stb_vorbis, ptr %438, i32 0, i32 7
  %440 = load ptr, ptr %439, align 8
  %441 = icmp eq ptr %440, null
  br i1 %441, label %442, label %445

442:                                              ; preds = %427
  %443 = load ptr, ptr %3, align 8
  %444 = call i32 @error(ptr noundef %443, i32 noundef 3) #4
  store i32 %444, ptr %2, align 4
  br label %3281

445:                                              ; preds = %427
  %446 = load ptr, ptr %3, align 8
  %447 = getelementptr inbounds %struct.stb_vorbis, ptr %446, i32 0, i32 7
  %448 = load ptr, ptr %447, align 8
  %449 = load ptr, ptr %3, align 8
  %450 = getelementptr inbounds %struct.stb_vorbis, ptr %449, i32 0, i32 6
  %451 = load i32, ptr %450, align 8
  %452 = sext i32 %451 to i64
  %453 = mul i64 8, %452
  %454 = call ptr @memset(ptr noundef %448, i32 noundef 0, i64 noundef %453) #4
  br label %455

455:                                              ; preds = %445, %402
  store i32 0, ptr %8, align 4
  br label %456

456:                                              ; preds = %531, %455
  %457 = load i32, ptr %8, align 4
  %458 = load ptr, ptr %3, align 8
  %459 = getelementptr inbounds %struct.stb_vorbis, ptr %458, i32 0, i32 6
  %460 = load i32, ptr %459, align 8
  %461 = icmp slt i32 %457, %460
  br i1 %461, label %462, label %534

462:                                              ; preds = %456
  %463 = load ptr, ptr %3, align 8
  %464 = call i32 @get32_packet(ptr noundef %463) #4
  store i32 %464, ptr %7, align 4
  %465 = load i32, ptr %7, align 4
  %466 = icmp slt i32 %465, 0
  br i1 %466, label %470, label %467

467:                                              ; preds = %462
  %468 = load i32, ptr %7, align 4
  %469 = icmp eq i32 %468, 2147483647
  br i1 %469, label %470, label %473

470:                                              ; preds = %467, %462
  %471 = load ptr, ptr %3, align 8
  %472 = call i32 @error(ptr noundef %471, i32 noundef 20) #4
  store i32 %472, ptr %2, align 4
  br label %3281

473:                                              ; preds = %467
  %474 = load ptr, ptr %3, align 8
  %475 = load i32, ptr %7, align 4
  %476 = add nsw i32 %475, 1
  %477 = sext i32 %476 to i64
  %478 = mul i64 1, %477
  %479 = trunc i64 %478 to i32
  %480 = call ptr @setup_malloc(ptr noundef %474, i32 noundef %479) #4
  %481 = load ptr, ptr %3, align 8
  %482 = getelementptr inbounds %struct.stb_vorbis, ptr %481, i32 0, i32 7
  %483 = load ptr, ptr %482, align 8
  %484 = load i32, ptr %8, align 4
  %485 = sext i32 %484 to i64
  %486 = getelementptr inbounds ptr, ptr %483, i64 %485
  store ptr %480, ptr %486, align 8
  %487 = load ptr, ptr %3, align 8
  %488 = getelementptr inbounds %struct.stb_vorbis, ptr %487, i32 0, i32 7
  %489 = load ptr, ptr %488, align 8
  %490 = load i32, ptr %8, align 4
  %491 = sext i32 %490 to i64
  %492 = getelementptr inbounds ptr, ptr %489, i64 %491
  %493 = load ptr, ptr %492, align 8
  %494 = icmp eq ptr %493, null
  br i1 %494, label %495, label %498

495:                                              ; preds = %473
  %496 = load ptr, ptr %3, align 8
  %497 = call i32 @error(ptr noundef %496, i32 noundef 3) #4
  store i32 %497, ptr %2, align 4
  br label %3281

498:                                              ; preds = %473
  store i32 0, ptr %9, align 4
  br label %499

499:                                              ; preds = %517, %498
  %500 = load i32, ptr %9, align 4
  %501 = load i32, ptr %7, align 4
  %502 = icmp slt i32 %500, %501
  br i1 %502, label %503, label %520

503:                                              ; preds = %499
  %504 = load ptr, ptr %3, align 8
  %505 = call i32 @get8_packet(ptr noundef %504) #4
  %506 = trunc i32 %505 to i8
  %507 = load ptr, ptr %3, align 8
  %508 = getelementptr inbounds %struct.stb_vorbis, ptr %507, i32 0, i32 7
  %509 = load ptr, ptr %508, align 8
  %510 = load i32, ptr %8, align 4
  %511 = sext i32 %510 to i64
  %512 = getelementptr inbounds ptr, ptr %509, i64 %511
  %513 = load ptr, ptr %512, align 8
  %514 = load i32, ptr %9, align 4
  %515 = sext i32 %514 to i64
  %516 = getelementptr inbounds i8, ptr %513, i64 %515
  store i8 %506, ptr %516, align 1
  br label %517

517:                                              ; preds = %503
  %518 = load i32, ptr %9, align 4
  %519 = add nsw i32 %518, 1
  store i32 %519, ptr %9, align 4
  br label %499, !llvm.loop !32

520:                                              ; preds = %499
  %521 = load ptr, ptr %3, align 8
  %522 = getelementptr inbounds %struct.stb_vorbis, ptr %521, i32 0, i32 7
  %523 = load ptr, ptr %522, align 8
  %524 = load i32, ptr %8, align 4
  %525 = sext i32 %524 to i64
  %526 = getelementptr inbounds ptr, ptr %523, i64 %525
  %527 = load ptr, ptr %526, align 8
  %528 = load i32, ptr %7, align 4
  %529 = sext i32 %528 to i64
  %530 = getelementptr inbounds i8, ptr %527, i64 %529
  store i8 0, ptr %530, align 1
  br label %531

531:                                              ; preds = %520
  %532 = load i32, ptr %8, align 4
  %533 = add nsw i32 %532, 1
  store i32 %533, ptr %8, align 4
  br label %456, !llvm.loop !33

534:                                              ; preds = %456
  %535 = load ptr, ptr %3, align 8
  %536 = call i32 @get8_packet(ptr noundef %535) #4
  %537 = trunc i32 %536 to i8
  store i8 %537, ptr %5, align 1
  %538 = load i8, ptr %5, align 1
  %539 = zext i8 %538 to i32
  %540 = and i32 %539, 1
  %541 = icmp ne i32 %540, 0
  br i1 %541, label %545, label %542

542:                                              ; preds = %534
  %543 = load ptr, ptr %3, align 8
  %544 = call i32 @error(ptr noundef %543, i32 noundef 20) #4
  store i32 %544, ptr %2, align 4
  br label %3281

545:                                              ; preds = %534
  %546 = load ptr, ptr %3, align 8
  %547 = load ptr, ptr %3, align 8
  %548 = getelementptr inbounds %struct.stb_vorbis, ptr %547, i32 0, i32 59
  %549 = load i8, ptr %548, align 4
  %550 = zext i8 %549 to i32
  call void @skip(ptr noundef %546, i32 noundef %550) #4
  %551 = load ptr, ptr %3, align 8
  %552 = getelementptr inbounds %struct.stb_vorbis, ptr %551, i32 0, i32 59
  store i8 0, ptr %552, align 4
  br label %553

553:                                              ; preds = %560, %545
  %554 = load ptr, ptr %3, align 8
  %555 = call i32 @next_segment(ptr noundef %554) #4
  store i32 %555, ptr %7, align 4
  %556 = load ptr, ptr %3, align 8
  %557 = load i32, ptr %7, align 4
  call void @skip(ptr noundef %556, i32 noundef %557) #4
  %558 = load ptr, ptr %3, align 8
  %559 = getelementptr inbounds %struct.stb_vorbis, ptr %558, i32 0, i32 59
  store i8 0, ptr %559, align 4
  br label %560

560:                                              ; preds = %553
  %561 = load i32, ptr %7, align 4
  %562 = icmp ne i32 %561, 0
  br i1 %562, label %553, label %563, !llvm.loop !34

563:                                              ; preds = %560
  %564 = load ptr, ptr %3, align 8
  %565 = call i32 @start_packet(ptr noundef %564) #4
  %566 = icmp ne i32 %565, 0
  br i1 %566, label %568, label %567

567:                                              ; preds = %563
  store i32 0, ptr %2, align 4
  br label %3281

568:                                              ; preds = %563
  %569 = load ptr, ptr %3, align 8
  %570 = getelementptr inbounds %struct.stb_vorbis, ptr %569, i32 0, i32 15
  %571 = load i8, ptr %570, align 4
  %572 = icmp ne i8 %571, 0
  br i1 %572, label %573, label %587

573:                                              ; preds = %568
  %574 = load ptr, ptr %3, align 8
  %575 = call i32 @is_whole_packet_present(ptr noundef %574) #4
  %576 = icmp ne i32 %575, 0
  br i1 %576, label %586, label %577

577:                                              ; preds = %573
  %578 = load ptr, ptr %3, align 8
  %579 = getelementptr inbounds %struct.stb_vorbis, ptr %578, i32 0, i32 23
  %580 = load i32, ptr %579, align 4
  %581 = icmp eq i32 %580, 21
  br i1 %581, label %582, label %585

582:                                              ; preds = %577
  %583 = load ptr, ptr %3, align 8
  %584 = getelementptr inbounds %struct.stb_vorbis, ptr %583, i32 0, i32 23
  store i32 20, ptr %584, align 4
  br label %585

585:                                              ; preds = %582, %577
  store i32 0, ptr %2, align 4
  br label %3281

586:                                              ; preds = %573
  br label %587

587:                                              ; preds = %586, %568
  call void @crc32_init() #4
  %588 = load ptr, ptr %3, align 8
  %589 = call i32 @get8_packet(ptr noundef %588) #4
  %590 = icmp ne i32 %589, 5
  br i1 %590, label %591, label %594

591:                                              ; preds = %587
  %592 = load ptr, ptr %3, align 8
  %593 = call i32 @error(ptr noundef %592, i32 noundef 20) #4
  store i32 %593, ptr %2, align 4
  br label %3281

594:                                              ; preds = %587
  store i32 0, ptr %8, align 4
  br label %595

595:                                              ; preds = %605, %594
  %596 = load i32, ptr %8, align 4
  %597 = icmp slt i32 %596, 6
  br i1 %597, label %598, label %608

598:                                              ; preds = %595
  %599 = load ptr, ptr %3, align 8
  %600 = call i32 @get8_packet(ptr noundef %599) #4
  %601 = trunc i32 %600 to i8
  %602 = load i32, ptr %8, align 4
  %603 = sext i32 %602 to i64
  %604 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 %603
  store i8 %601, ptr %604, align 1
  br label %605

605:                                              ; preds = %598
  %606 = load i32, ptr %8, align 4
  %607 = add nsw i32 %606, 1
  store i32 %607, ptr %8, align 4
  br label %595, !llvm.loop !35

608:                                              ; preds = %595
  %609 = getelementptr inbounds [6 x i8], ptr %4, i64 0, i64 0
  %610 = call i32 @vorbis_validate(ptr noundef %609) #4
  %611 = icmp ne i32 %610, 0
  br i1 %611, label %615, label %612

612:                                              ; preds = %608
  %613 = load ptr, ptr %3, align 8
  %614 = call i32 @error(ptr noundef %613, i32 noundef 20) #4
  store i32 %614, ptr %2, align 4
  br label %3281

615:                                              ; preds = %608
  %616 = load ptr, ptr %3, align 8
  %617 = call i32 @get_bits(ptr noundef %616, i32 noundef 8) #4
  %618 = add i32 %617, 1
  %619 = load ptr, ptr %3, align 8
  %620 = getelementptr inbounds %struct.stb_vorbis, ptr %619, i32 0, i32 27
  store i32 %618, ptr %620, align 8
  %621 = load ptr, ptr %3, align 8
  %622 = getelementptr inbounds %struct.stb_vorbis, ptr %621, i32 0, i32 65
  %623 = load i32, ptr %622, align 8
  %624 = icmp slt i32 %623, 0
  br i1 %624, label %625, label %628

625:                                              ; preds = %615
  %626 = load ptr, ptr %3, align 8
  %627 = call i32 @error(ptr noundef %626, i32 noundef 10) #4
  store i32 %627, ptr %2, align 4
  br label %3281

628:                                              ; preds = %615
  %629 = load ptr, ptr %3, align 8
  %630 = load ptr, ptr %3, align 8
  %631 = getelementptr inbounds %struct.stb_vorbis, ptr %630, i32 0, i32 27
  %632 = load i32, ptr %631, align 8
  %633 = sext i32 %632 to i64
  %634 = mul i64 2120, %633
  %635 = trunc i64 %634 to i32
  %636 = call ptr @setup_malloc(ptr noundef %629, i32 noundef %635) #4
  %637 = load ptr, ptr %3, align 8
  %638 = getelementptr inbounds %struct.stb_vorbis, ptr %637, i32 0, i32 28
  store ptr %636, ptr %638, align 8
  %639 = load ptr, ptr %3, align 8
  %640 = getelementptr inbounds %struct.stb_vorbis, ptr %639, i32 0, i32 28
  %641 = load ptr, ptr %640, align 8
  %642 = icmp eq ptr %641, null
  br i1 %642, label %643, label %646

643:                                              ; preds = %628
  %644 = load ptr, ptr %3, align 8
  %645 = call i32 @error(ptr noundef %644, i32 noundef 3) #4
  store i32 %645, ptr %2, align 4
  br label %3281

646:                                              ; preds = %628
  %647 = load ptr, ptr %3, align 8
  %648 = getelementptr inbounds %struct.stb_vorbis, ptr %647, i32 0, i32 28
  %649 = load ptr, ptr %648, align 8
  %650 = load ptr, ptr %3, align 8
  %651 = getelementptr inbounds %struct.stb_vorbis, ptr %650, i32 0, i32 27
  %652 = load i32, ptr %651, align 8
  %653 = sext i32 %652 to i64
  %654 = mul i64 2120, %653
  %655 = call ptr @memset(ptr noundef %649, i32 noundef 0, i64 noundef %654) #4
  store i32 0, ptr %8, align 4
  br label %656

656:                                              ; preds = %1618, %646
  %657 = load i32, ptr %8, align 4
  %658 = load ptr, ptr %3, align 8
  %659 = getelementptr inbounds %struct.stb_vorbis, ptr %658, i32 0, i32 27
  %660 = load i32, ptr %659, align 8
  %661 = icmp slt i32 %657, %660
  br i1 %661, label %662, label %1621

662:                                              ; preds = %656
  store i32 0, ptr %20, align 4
  %663 = load ptr, ptr %3, align 8
  %664 = getelementptr inbounds %struct.stb_vorbis, ptr %663, i32 0, i32 28
  %665 = load ptr, ptr %664, align 8
  %666 = load i32, ptr %8, align 4
  %667 = sext i32 %666 to i64
  %668 = getelementptr inbounds %struct.Codebook, ptr %665, i64 %667
  store ptr %668, ptr %22, align 8
  %669 = load ptr, ptr %3, align 8
  %670 = call i32 @get_bits(ptr noundef %669, i32 noundef 8) #4
  %671 = trunc i32 %670 to i8
  store i8 %671, ptr %5, align 1
  %672 = load i8, ptr %5, align 1
  %673 = zext i8 %672 to i32
  %674 = icmp ne i32 %673, 66
  br i1 %674, label %675, label %678

675:                                              ; preds = %662
  %676 = load ptr, ptr %3, align 8
  %677 = call i32 @error(ptr noundef %676, i32 noundef 20) #4
  store i32 %677, ptr %2, align 4
  br label %3281

678:                                              ; preds = %662
  %679 = load ptr, ptr %3, align 8
  %680 = call i32 @get_bits(ptr noundef %679, i32 noundef 8) #4
  %681 = trunc i32 %680 to i8
  store i8 %681, ptr %5, align 1
  %682 = load i8, ptr %5, align 1
  %683 = zext i8 %682 to i32
  %684 = icmp ne i32 %683, 67
  br i1 %684, label %685, label %688

685:                                              ; preds = %678
  %686 = load ptr, ptr %3, align 8
  %687 = call i32 @error(ptr noundef %686, i32 noundef 20) #4
  store i32 %687, ptr %2, align 4
  br label %3281

688:                                              ; preds = %678
  %689 = load ptr, ptr %3, align 8
  %690 = call i32 @get_bits(ptr noundef %689, i32 noundef 8) #4
  %691 = trunc i32 %690 to i8
  store i8 %691, ptr %5, align 1
  %692 = load i8, ptr %5, align 1
  %693 = zext i8 %692 to i32
  %694 = icmp ne i32 %693, 86
  br i1 %694, label %695, label %698

695:                                              ; preds = %688
  %696 = load ptr, ptr %3, align 8
  %697 = call i32 @error(ptr noundef %696, i32 noundef 20) #4
  store i32 %697, ptr %2, align 4
  br label %3281

698:                                              ; preds = %688
  %699 = load ptr, ptr %3, align 8
  %700 = call i32 @get_bits(ptr noundef %699, i32 noundef 8) #4
  %701 = trunc i32 %700 to i8
  store i8 %701, ptr %5, align 1
  %702 = load ptr, ptr %3, align 8
  %703 = call i32 @get_bits(ptr noundef %702, i32 noundef 8) #4
  %704 = shl i32 %703, 8
  %705 = load i8, ptr %5, align 1
  %706 = zext i8 %705 to i32
  %707 = add i32 %704, %706
  %708 = load ptr, ptr %22, align 8
  %709 = getelementptr inbounds %struct.Codebook, ptr %708, i32 0, i32 0
  store i32 %707, ptr %709, align 8
  %710 = load ptr, ptr %3, align 8
  %711 = call i32 @get_bits(ptr noundef %710, i32 noundef 8) #4
  %712 = trunc i32 %711 to i8
  store i8 %712, ptr %5, align 1
  %713 = load ptr, ptr %3, align 8
  %714 = call i32 @get_bits(ptr noundef %713, i32 noundef 8) #4
  %715 = trunc i32 %714 to i8
  store i8 %715, ptr %6, align 1
  %716 = load ptr, ptr %3, align 8
  %717 = call i32 @get_bits(ptr noundef %716, i32 noundef 8) #4
  %718 = shl i32 %717, 16
  %719 = load i8, ptr %6, align 1
  %720 = zext i8 %719 to i32
  %721 = shl i32 %720, 8
  %722 = add i32 %718, %721
  %723 = load i8, ptr %5, align 1
  %724 = zext i8 %723 to i32
  %725 = add i32 %722, %724
  %726 = load ptr, ptr %22, align 8
  %727 = getelementptr inbounds %struct.Codebook, ptr %726, i32 0, i32 1
  store i32 %725, ptr %727, align 4
  %728 = load ptr, ptr %3, align 8
  %729 = call i32 @get_bits(ptr noundef %728, i32 noundef 1) #4
  store i32 %729, ptr %18, align 4
  %730 = load i32, ptr %18, align 4
  %731 = icmp ne i32 %730, 0
  br i1 %731, label %732, label %733

732:                                              ; preds = %698
  br label %738

733:                                              ; preds = %698
  %734 = load ptr, ptr %3, align 8
  %735 = call i32 @get_bits(ptr noundef %734, i32 noundef 1) #4
  %736 = trunc i32 %735 to i8
  %737 = zext i8 %736 to i32
  br label %738

738:                                              ; preds = %733, %732
  %739 = phi i32 [ 0, %732 ], [ %737, %733 ]
  %740 = trunc i32 %739 to i8
  %741 = load ptr, ptr %22, align 8
  %742 = getelementptr inbounds %struct.Codebook, ptr %741, i32 0, i32 8
  store i8 %740, ptr %742, align 1
  %743 = load ptr, ptr %22, align 8
  %744 = getelementptr inbounds %struct.Codebook, ptr %743, i32 0, i32 0
  %745 = load i32, ptr %744, align 8
  %746 = icmp eq i32 %745, 0
  br i1 %746, label %747, label %755

747:                                              ; preds = %738
  %748 = load ptr, ptr %22, align 8
  %749 = getelementptr inbounds %struct.Codebook, ptr %748, i32 0, i32 1
  %750 = load i32, ptr %749, align 4
  %751 = icmp ne i32 %750, 0
  br i1 %751, label %752, label %755

752:                                              ; preds = %747
  %753 = load ptr, ptr %3, align 8
  %754 = call i32 @error(ptr noundef %753, i32 noundef 20) #4
  store i32 %754, ptr %2, align 4
  br label %3281

755:                                              ; preds = %747, %738
  %756 = load ptr, ptr %22, align 8
  %757 = getelementptr inbounds %struct.Codebook, ptr %756, i32 0, i32 1
  %758 = load i32, ptr %757, align 4
  %759 = icmp ne i32 %758, 0
  br i1 %759, label %760, label %772

760:                                              ; preds = %755
  %761 = load ptr, ptr %22, align 8
  %762 = getelementptr inbounds %struct.Codebook, ptr %761, i32 0, i32 1
  %763 = load i32, ptr %762, align 4
  %764 = sdiv i32 262144, %763
  %765 = load ptr, ptr %22, align 8
  %766 = getelementptr inbounds %struct.Codebook, ptr %765, i32 0, i32 0
  %767 = load i32, ptr %766, align 8
  %768 = icmp slt i32 %764, %767
  br i1 %768, label %769, label %772

769:                                              ; preds = %760
  %770 = load ptr, ptr %3, align 8
  %771 = call i32 @error(ptr noundef %770, i32 noundef 20) #4
  store i32 %771, ptr %2, align 4
  br label %3281

772:                                              ; preds = %760, %755
  %773 = load ptr, ptr %3, align 8
  %774 = getelementptr inbounds %struct.stb_vorbis, ptr %773, i32 0, i32 65
  %775 = load i32, ptr %774, align 8
  %776 = icmp slt i32 %775, 0
  br i1 %776, label %777, label %780

777:                                              ; preds = %772
  %778 = load ptr, ptr %3, align 8
  %779 = call i32 @error(ptr noundef %778, i32 noundef 10) #4
  store i32 %779, ptr %2, align 4
  br label %3281

780:                                              ; preds = %772
  %781 = load ptr, ptr %22, align 8
  %782 = getelementptr inbounds %struct.Codebook, ptr %781, i32 0, i32 8
  %783 = load i8, ptr %782, align 1
  %784 = icmp ne i8 %783, 0
  br i1 %784, label %785, label %794

785:                                              ; preds = %780
  %786 = load ptr, ptr %3, align 8
  %787 = load ptr, ptr %22, align 8
  %788 = getelementptr inbounds %struct.Codebook, ptr %787, i32 0, i32 1
  %789 = load i32, ptr %788, align 4
  %790 = call ptr @setup_temp_malloc(ptr noundef %786, i32 noundef %789) #4
  store ptr %790, ptr %21, align 8
  %791 = load ptr, ptr %21, align 8
  %792 = load ptr, ptr %3, align 8
  %793 = getelementptr inbounds %struct.stb_vorbis, ptr %792, i32 0, i32 75
  store ptr %791, ptr %793, align 8
  br label %802

794:                                              ; preds = %780
  %795 = load ptr, ptr %3, align 8
  %796 = load ptr, ptr %22, align 8
  %797 = getelementptr inbounds %struct.Codebook, ptr %796, i32 0, i32 1
  %798 = load i32, ptr %797, align 4
  %799 = call ptr @setup_malloc(ptr noundef %795, i32 noundef %798) #4
  %800 = load ptr, ptr %22, align 8
  %801 = getelementptr inbounds %struct.Codebook, ptr %800, i32 0, i32 2
  store ptr %799, ptr %801, align 8
  store ptr %799, ptr %21, align 8
  br label %802

802:                                              ; preds = %794, %785
  %803 = load ptr, ptr %21, align 8
  %804 = icmp ne ptr %803, null
  br i1 %804, label %808, label %805

805:                                              ; preds = %802
  %806 = load ptr, ptr %3, align 8
  %807 = call i32 @error(ptr noundef %806, i32 noundef 3) #4
  store i32 %807, ptr %2, align 4
  br label %3281

808:                                              ; preds = %802
  %809 = load i32, ptr %18, align 4
  %810 = icmp ne i32 %809, 0
  br i1 %810, label %811, label %870

811:                                              ; preds = %808
  store i32 0, ptr %23, align 4
  %812 = load ptr, ptr %3, align 8
  %813 = call i32 @get_bits(ptr noundef %812, i32 noundef 5) #4
  %814 = add i32 %813, 1
  store i32 %814, ptr %24, align 4
  br label %815

815:                                              ; preds = %855, %811
  %816 = load i32, ptr %23, align 4
  %817 = load ptr, ptr %22, align 8
  %818 = getelementptr inbounds %struct.Codebook, ptr %817, i32 0, i32 1
  %819 = load i32, ptr %818, align 4
  %820 = icmp slt i32 %816, %819
  br i1 %820, label %821, label %869

821:                                              ; preds = %815
  %822 = load ptr, ptr %22, align 8
  %823 = getelementptr inbounds %struct.Codebook, ptr %822, i32 0, i32 1
  %824 = load i32, ptr %823, align 4
  %825 = load i32, ptr %23, align 4
  %826 = sub nsw i32 %824, %825
  store i32 %826, ptr %25, align 4
  %827 = load ptr, ptr %3, align 8
  %828 = load i32, ptr %25, align 4
  %829 = call i32 @ilog(i32 noundef %828) #4
  %830 = call i32 @get_bits(ptr noundef %827, i32 noundef %829) #4
  store i32 %830, ptr %26, align 4
  %831 = load ptr, ptr %3, align 8
  %832 = getelementptr inbounds %struct.stb_vorbis, ptr %831, i32 0, i32 65
  %833 = load i32, ptr %832, align 8
  %834 = icmp slt i32 %833, 0
  br i1 %834, label %835, label %838

835:                                              ; preds = %821
  %836 = load ptr, ptr %3, align 8
  %837 = call i32 @error(ptr noundef %836, i32 noundef 10) #4
  store i32 %837, ptr %2, align 4
  br label %3281

838:                                              ; preds = %821
  %839 = load i32, ptr %24, align 4
  %840 = icmp sge i32 %839, 32
  br i1 %840, label %841, label %844

841:                                              ; preds = %838
  %842 = load ptr, ptr %3, align 8
  %843 = call i32 @error(ptr noundef %842, i32 noundef 20) #4
  store i32 %843, ptr %2, align 4
  br label %3281

844:                                              ; preds = %838
  %845 = load i32, ptr %23, align 4
  %846 = load i32, ptr %26, align 4
  %847 = add nsw i32 %845, %846
  %848 = load ptr, ptr %22, align 8
  %849 = getelementptr inbounds %struct.Codebook, ptr %848, i32 0, i32 1
  %850 = load i32, ptr %849, align 4
  %851 = icmp sgt i32 %847, %850
  br i1 %851, label %852, label %855

852:                                              ; preds = %844
  %853 = load ptr, ptr %3, align 8
  %854 = call i32 @error(ptr noundef %853, i32 noundef 20) #4
  store i32 %854, ptr %2, align 4
  br label %3281

855:                                              ; preds = %844
  %856 = load ptr, ptr %21, align 8
  %857 = load i32, ptr %23, align 4
  %858 = sext i32 %857 to i64
  %859 = getelementptr inbounds i8, ptr %856, i64 %858
  %860 = load i32, ptr %24, align 4
  %861 = load i32, ptr %26, align 4
  %862 = sext i32 %861 to i64
  %863 = call ptr @memset(ptr noundef %859, i32 noundef %860, i64 noundef %862) #4
  %864 = load i32, ptr %26, align 4
  %865 = load i32, ptr %23, align 4
  %866 = add nsw i32 %865, %864
  store i32 %866, ptr %23, align 4
  %867 = load i32, ptr %24, align 4
  %868 = add nsw i32 %867, 1
  store i32 %868, ptr %24, align 4
  br label %815, !llvm.loop !36

869:                                              ; preds = %815
  br label %931

870:                                              ; preds = %808
  store i32 0, ptr %9, align 4
  br label %871

871:                                              ; preds = %927, %870
  %872 = load i32, ptr %9, align 4
  %873 = load ptr, ptr %22, align 8
  %874 = getelementptr inbounds %struct.Codebook, ptr %873, i32 0, i32 1
  %875 = load i32, ptr %874, align 4
  %876 = icmp slt i32 %872, %875
  br i1 %876, label %877, label %930

877:                                              ; preds = %871
  %878 = load ptr, ptr %22, align 8
  %879 = getelementptr inbounds %struct.Codebook, ptr %878, i32 0, i32 8
  %880 = load i8, ptr %879, align 1
  %881 = zext i8 %880 to i32
  %882 = icmp ne i32 %881, 0
  br i1 %882, label %883, label %886

883:                                              ; preds = %877
  %884 = load ptr, ptr %3, align 8
  %885 = call i32 @get_bits(ptr noundef %884, i32 noundef 1) #4
  br label %887

886:                                              ; preds = %877
  br label %887

887:                                              ; preds = %886, %883
  %888 = phi i32 [ %885, %883 ], [ 1, %886 ]
  store i32 %888, ptr %27, align 4
  %889 = load ptr, ptr %3, align 8
  %890 = getelementptr inbounds %struct.stb_vorbis, ptr %889, i32 0, i32 65
  %891 = load i32, ptr %890, align 8
  %892 = icmp slt i32 %891, 0
  br i1 %892, label %893, label %896

893:                                              ; preds = %887
  %894 = load ptr, ptr %3, align 8
  %895 = call i32 @error(ptr noundef %894, i32 noundef 10) #4
  store i32 %895, ptr %2, align 4
  br label %3281

896:                                              ; preds = %887
  %897 = load i32, ptr %27, align 4
  %898 = icmp ne i32 %897, 0
  br i1 %898, label %899, label %921

899:                                              ; preds = %896
  %900 = load ptr, ptr %3, align 8
  %901 = call i32 @get_bits(ptr noundef %900, i32 noundef 5) #4
  %902 = add i32 %901, 1
  %903 = trunc i32 %902 to i8
  %904 = load ptr, ptr %21, align 8
  %905 = load i32, ptr %9, align 4
  %906 = sext i32 %905 to i64
  %907 = getelementptr inbounds i8, ptr %904, i64 %906
  store i8 %903, ptr %907, align 1
  %908 = load i32, ptr %20, align 4
  %909 = add nsw i32 %908, 1
  store i32 %909, ptr %20, align 4
  %910 = load ptr, ptr %21, align 8
  %911 = load i32, ptr %9, align 4
  %912 = sext i32 %911 to i64
  %913 = getelementptr inbounds i8, ptr %910, i64 %912
  %914 = load i8, ptr %913, align 1
  %915 = zext i8 %914 to i32
  %916 = icmp eq i32 %915, 32
  br i1 %916, label %917, label %920

917:                                              ; preds = %899
  %918 = load ptr, ptr %3, align 8
  %919 = call i32 @error(ptr noundef %918, i32 noundef 20) #4
  store i32 %919, ptr %2, align 4
  br label %3281

920:                                              ; preds = %899
  br label %926

921:                                              ; preds = %896
  %922 = load ptr, ptr %21, align 8
  %923 = load i32, ptr %9, align 4
  %924 = sext i32 %923 to i64
  %925 = getelementptr inbounds i8, ptr %922, i64 %924
  store i8 -1, ptr %925, align 1
  br label %926

926:                                              ; preds = %921, %920
  br label %927

927:                                              ; preds = %926
  %928 = load i32, ptr %9, align 4
  %929 = add nsw i32 %928, 1
  store i32 %929, ptr %9, align 4
  br label %871, !llvm.loop !37

930:                                              ; preds = %871
  br label %931

931:                                              ; preds = %930, %869
  %932 = load ptr, ptr %22, align 8
  %933 = getelementptr inbounds %struct.Codebook, ptr %932, i32 0, i32 8
  %934 = load i8, ptr %933, align 1
  %935 = zext i8 %934 to i32
  %936 = icmp ne i32 %935, 0
  br i1 %936, label %937, label %994

937:                                              ; preds = %931
  %938 = load i32, ptr %20, align 4
  %939 = load ptr, ptr %22, align 8
  %940 = getelementptr inbounds %struct.Codebook, ptr %939, i32 0, i32 1
  %941 = load i32, ptr %940, align 4
  %942 = ashr i32 %941, 2
  %943 = icmp sge i32 %938, %942
  br i1 %943, label %944, label %994

944:                                              ; preds = %937
  %945 = load ptr, ptr %22, align 8
  %946 = getelementptr inbounds %struct.Codebook, ptr %945, i32 0, i32 1
  %947 = load i32, ptr %946, align 4
  %948 = load ptr, ptr %3, align 8
  %949 = getelementptr inbounds %struct.stb_vorbis, ptr %948, i32 0, i32 4
  %950 = load i32, ptr %949, align 8
  %951 = icmp sgt i32 %947, %950
  br i1 %951, label %952, label %958

952:                                              ; preds = %944
  %953 = load ptr, ptr %22, align 8
  %954 = getelementptr inbounds %struct.Codebook, ptr %953, i32 0, i32 1
  %955 = load i32, ptr %954, align 4
  %956 = load ptr, ptr %3, align 8
  %957 = getelementptr inbounds %struct.stb_vorbis, ptr %956, i32 0, i32 4
  store i32 %955, ptr %957, align 8
  br label %958

958:                                              ; preds = %952, %944
  %959 = load ptr, ptr %3, align 8
  %960 = load ptr, ptr %22, align 8
  %961 = getelementptr inbounds %struct.Codebook, ptr %960, i32 0, i32 1
  %962 = load i32, ptr %961, align 4
  %963 = call ptr @setup_malloc(ptr noundef %959, i32 noundef %962) #4
  %964 = load ptr, ptr %22, align 8
  %965 = getelementptr inbounds %struct.Codebook, ptr %964, i32 0, i32 2
  store ptr %963, ptr %965, align 8
  %966 = load ptr, ptr %22, align 8
  %967 = getelementptr inbounds %struct.Codebook, ptr %966, i32 0, i32 2
  %968 = load ptr, ptr %967, align 8
  %969 = icmp eq ptr %968, null
  br i1 %969, label %970, label %973

970:                                              ; preds = %958
  %971 = load ptr, ptr %3, align 8
  %972 = call i32 @error(ptr noundef %971, i32 noundef 3) #4
  store i32 %972, ptr %2, align 4
  br label %3281

973:                                              ; preds = %958
  %974 = load ptr, ptr %22, align 8
  %975 = getelementptr inbounds %struct.Codebook, ptr %974, i32 0, i32 2
  %976 = load ptr, ptr %975, align 8
  %977 = load ptr, ptr %21, align 8
  %978 = load ptr, ptr %22, align 8
  %979 = getelementptr inbounds %struct.Codebook, ptr %978, i32 0, i32 1
  %980 = load i32, ptr %979, align 4
  %981 = sext i32 %980 to i64
  %982 = call ptr @memcpy(ptr noundef %976, ptr noundef %977, i64 noundef %981) #4
  %983 = load ptr, ptr %3, align 8
  %984 = load ptr, ptr %3, align 8
  %985 = getelementptr inbounds %struct.stb_vorbis, ptr %984, i32 0, i32 75
  %986 = load ptr, ptr %22, align 8
  %987 = getelementptr inbounds %struct.Codebook, ptr %986, i32 0, i32 1
  %988 = load i32, ptr %987, align 4
  call void @setup_temp_free(ptr noundef %983, ptr noundef %985, i32 noundef %988) #4
  %989 = load ptr, ptr %22, align 8
  %990 = getelementptr inbounds %struct.Codebook, ptr %989, i32 0, i32 2
  %991 = load ptr, ptr %990, align 8
  store ptr %991, ptr %21, align 8
  %992 = load ptr, ptr %22, align 8
  %993 = getelementptr inbounds %struct.Codebook, ptr %992, i32 0, i32 8
  store i8 0, ptr %993, align 1
  br label %994

994:                                              ; preds = %973, %937, %931
  %995 = load ptr, ptr %22, align 8
  %996 = getelementptr inbounds %struct.Codebook, ptr %995, i32 0, i32 8
  %997 = load i8, ptr %996, align 1
  %998 = icmp ne i8 %997, 0
  br i1 %998, label %999, label %1001

999:                                              ; preds = %994
  %1000 = load i32, ptr %20, align 4
  store i32 %1000, ptr %19, align 4
  br label %1032

1001:                                             ; preds = %994
  store i32 0, ptr %19, align 4
  store i32 0, ptr %9, align 4
  br label %1002

1002:                                             ; preds = %1028, %1001
  %1003 = load i32, ptr %9, align 4
  %1004 = load ptr, ptr %22, align 8
  %1005 = getelementptr inbounds %struct.Codebook, ptr %1004, i32 0, i32 1
  %1006 = load i32, ptr %1005, align 4
  %1007 = icmp slt i32 %1003, %1006
  br i1 %1007, label %1008, label %1031

1008:                                             ; preds = %1002
  %1009 = load ptr, ptr %21, align 8
  %1010 = load i32, ptr %9, align 4
  %1011 = sext i32 %1010 to i64
  %1012 = getelementptr inbounds i8, ptr %1009, i64 %1011
  %1013 = load i8, ptr %1012, align 1
  %1014 = zext i8 %1013 to i32
  %1015 = icmp sgt i32 %1014, 10
  br i1 %1015, label %1016, label %1027

1016:                                             ; preds = %1008
  %1017 = load ptr, ptr %21, align 8
  %1018 = load i32, ptr %9, align 4
  %1019 = sext i32 %1018 to i64
  %1020 = getelementptr inbounds i8, ptr %1017, i64 %1019
  %1021 = load i8, ptr %1020, align 1
  %1022 = zext i8 %1021 to i32
  %1023 = icmp ne i32 %1022, 255
  br i1 %1023, label %1024, label %1027

1024:                                             ; preds = %1016
  %1025 = load i32, ptr %19, align 4
  %1026 = add nsw i32 %1025, 1
  store i32 %1026, ptr %19, align 4
  br label %1027

1027:                                             ; preds = %1024, %1016, %1008
  br label %1028

1028:                                             ; preds = %1027
  %1029 = load i32, ptr %9, align 4
  %1030 = add nsw i32 %1029, 1
  store i32 %1030, ptr %9, align 4
  br label %1002, !llvm.loop !38

1031:                                             ; preds = %1002
  br label %1032

1032:                                             ; preds = %1031, %999
  %1033 = load i32, ptr %19, align 4
  %1034 = load ptr, ptr %22, align 8
  %1035 = getelementptr inbounds %struct.Codebook, ptr %1034, i32 0, i32 15
  store i32 %1033, ptr %1035, align 8
  store ptr null, ptr %17, align 8
  %1036 = load ptr, ptr %22, align 8
  %1037 = getelementptr inbounds %struct.Codebook, ptr %1036, i32 0, i32 8
  %1038 = load i8, ptr %1037, align 1
  %1039 = icmp ne i8 %1038, 0
  br i1 %1039, label %1059, label %1040

1040:                                             ; preds = %1032
  %1041 = load ptr, ptr %3, align 8
  %1042 = load ptr, ptr %22, align 8
  %1043 = getelementptr inbounds %struct.Codebook, ptr %1042, i32 0, i32 1
  %1044 = load i32, ptr %1043, align 4
  %1045 = sext i32 %1044 to i64
  %1046 = mul i64 4, %1045
  %1047 = trunc i64 %1046 to i32
  %1048 = call ptr @setup_malloc(ptr noundef %1041, i32 noundef %1047) #4
  %1049 = load ptr, ptr %22, align 8
  %1050 = getelementptr inbounds %struct.Codebook, ptr %1049, i32 0, i32 11
  store ptr %1048, ptr %1050, align 8
  %1051 = load ptr, ptr %22, align 8
  %1052 = getelementptr inbounds %struct.Codebook, ptr %1051, i32 0, i32 11
  %1053 = load ptr, ptr %1052, align 8
  %1054 = icmp ne ptr %1053, null
  br i1 %1054, label %1058, label %1055

1055:                                             ; preds = %1040
  %1056 = load ptr, ptr %3, align 8
  %1057 = call i32 @error(ptr noundef %1056, i32 noundef 3) #4
  store i32 %1057, ptr %2, align 4
  br label %3281

1058:                                             ; preds = %1040
  br label %1142

1059:                                             ; preds = %1032
  %1060 = load ptr, ptr %22, align 8
  %1061 = getelementptr inbounds %struct.Codebook, ptr %1060, i32 0, i32 15
  %1062 = load i32, ptr %1061, align 8
  %1063 = icmp ne i32 %1062, 0
  br i1 %1063, label %1064, label %1120

1064:                                             ; preds = %1059
  %1065 = load ptr, ptr %3, align 8
  %1066 = load ptr, ptr %22, align 8
  %1067 = getelementptr inbounds %struct.Codebook, ptr %1066, i32 0, i32 15
  %1068 = load i32, ptr %1067, align 8
  %1069 = call ptr @setup_malloc(ptr noundef %1065, i32 noundef %1068) #4
  %1070 = load ptr, ptr %22, align 8
  %1071 = getelementptr inbounds %struct.Codebook, ptr %1070, i32 0, i32 2
  store ptr %1069, ptr %1071, align 8
  %1072 = load ptr, ptr %22, align 8
  %1073 = getelementptr inbounds %struct.Codebook, ptr %1072, i32 0, i32 2
  %1074 = load ptr, ptr %1073, align 8
  %1075 = icmp ne ptr %1074, null
  br i1 %1075, label %1079, label %1076

1076:                                             ; preds = %1064
  %1077 = load ptr, ptr %3, align 8
  %1078 = call i32 @error(ptr noundef %1077, i32 noundef 3) #4
  store i32 %1078, ptr %2, align 4
  br label %3281

1079:                                             ; preds = %1064
  %1080 = load ptr, ptr %3, align 8
  %1081 = load ptr, ptr %22, align 8
  %1082 = getelementptr inbounds %struct.Codebook, ptr %1081, i32 0, i32 15
  %1083 = load i32, ptr %1082, align 8
  %1084 = sext i32 %1083 to i64
  %1085 = mul i64 4, %1084
  %1086 = trunc i64 %1085 to i32
  %1087 = call ptr @setup_temp_malloc(ptr noundef %1080, i32 noundef %1086) #4
  %1088 = load ptr, ptr %22, align 8
  %1089 = getelementptr inbounds %struct.Codebook, ptr %1088, i32 0, i32 11
  store ptr %1087, ptr %1089, align 8
  %1090 = load ptr, ptr %22, align 8
  %1091 = getelementptr inbounds %struct.Codebook, ptr %1090, i32 0, i32 11
  %1092 = load ptr, ptr %1091, align 8
  %1093 = load ptr, ptr %3, align 8
  %1094 = getelementptr inbounds %struct.stb_vorbis, ptr %1093, i32 0, i32 76
  store ptr %1092, ptr %1094, align 8
  %1095 = load ptr, ptr %22, align 8
  %1096 = getelementptr inbounds %struct.Codebook, ptr %1095, i32 0, i32 11
  %1097 = load ptr, ptr %1096, align 8
  %1098 = icmp ne ptr %1097, null
  br i1 %1098, label %1102, label %1099

1099:                                             ; preds = %1079
  %1100 = load ptr, ptr %3, align 8
  %1101 = call i32 @error(ptr noundef %1100, i32 noundef 3) #4
  store i32 %1101, ptr %2, align 4
  br label %3281

1102:                                             ; preds = %1079
  %1103 = load ptr, ptr %3, align 8
  %1104 = load ptr, ptr %22, align 8
  %1105 = getelementptr inbounds %struct.Codebook, ptr %1104, i32 0, i32 15
  %1106 = load i32, ptr %1105, align 8
  %1107 = sext i32 %1106 to i64
  %1108 = mul i64 4, %1107
  %1109 = trunc i64 %1108 to i32
  %1110 = call ptr @setup_temp_malloc(ptr noundef %1103, i32 noundef %1109) #4
  store ptr %1110, ptr %17, align 8
  %1111 = load ptr, ptr %17, align 8
  %1112 = load ptr, ptr %3, align 8
  %1113 = getelementptr inbounds %struct.stb_vorbis, ptr %1112, i32 0, i32 77
  store ptr %1111, ptr %1113, align 8
  %1114 = load ptr, ptr %17, align 8
  %1115 = icmp ne ptr %1114, null
  br i1 %1115, label %1119, label %1116

1116:                                             ; preds = %1102
  %1117 = load ptr, ptr %3, align 8
  %1118 = call i32 @error(ptr noundef %1117, i32 noundef 3) #4
  store i32 %1118, ptr %2, align 4
  br label %3281

1119:                                             ; preds = %1102
  br label %1120

1120:                                             ; preds = %1119, %1059
  %1121 = load ptr, ptr %22, align 8
  %1122 = getelementptr inbounds %struct.Codebook, ptr %1121, i32 0, i32 1
  %1123 = load i32, ptr %1122, align 4
  %1124 = sext i32 %1123 to i64
  %1125 = load ptr, ptr %22, align 8
  %1126 = getelementptr inbounds %struct.Codebook, ptr %1125, i32 0, i32 15
  %1127 = load i32, ptr %1126, align 8
  %1128 = sext i32 %1127 to i64
  %1129 = mul i64 8, %1128
  %1130 = add i64 %1124, %1129
  %1131 = trunc i64 %1130 to i32
  store i32 %1131, ptr %28, align 4
  %1132 = load i32, ptr %28, align 4
  %1133 = load ptr, ptr %3, align 8
  %1134 = getelementptr inbounds %struct.stb_vorbis, ptr %1133, i32 0, i32 4
  %1135 = load i32, ptr %1134, align 8
  %1136 = icmp ugt i32 %1132, %1135
  br i1 %1136, label %1137, label %1141

1137:                                             ; preds = %1120
  %1138 = load i32, ptr %28, align 4
  %1139 = load ptr, ptr %3, align 8
  %1140 = getelementptr inbounds %struct.stb_vorbis, ptr %1139, i32 0, i32 4
  store i32 %1138, ptr %1140, align 8
  br label %1141

1141:                                             ; preds = %1137, %1120
  br label %1142

1142:                                             ; preds = %1141, %1058
  %1143 = load ptr, ptr %22, align 8
  %1144 = load ptr, ptr %21, align 8
  %1145 = load ptr, ptr %22, align 8
  %1146 = getelementptr inbounds %struct.Codebook, ptr %1145, i32 0, i32 1
  %1147 = load i32, ptr %1146, align 4
  %1148 = load ptr, ptr %17, align 8
  %1149 = call i32 @compute_codewords(ptr noundef %1143, ptr noundef %1144, i32 noundef %1147, ptr noundef %1148) #4
  %1150 = icmp ne i32 %1149, 0
  br i1 %1150, label %1154, label %1151

1151:                                             ; preds = %1142
  %1152 = load ptr, ptr %3, align 8
  %1153 = call i32 @error(ptr noundef %1152, i32 noundef 20) #4
  store i32 %1153, ptr %2, align 4
  br label %3281

1154:                                             ; preds = %1142
  %1155 = load ptr, ptr %22, align 8
  %1156 = getelementptr inbounds %struct.Codebook, ptr %1155, i32 0, i32 15
  %1157 = load i32, ptr %1156, align 8
  %1158 = icmp ne i32 %1157, 0
  br i1 %1158, label %1159, label %1209

1159:                                             ; preds = %1154
  %1160 = load ptr, ptr %3, align 8
  %1161 = load ptr, ptr %22, align 8
  %1162 = getelementptr inbounds %struct.Codebook, ptr %1161, i32 0, i32 15
  %1163 = load i32, ptr %1162, align 8
  %1164 = add nsw i32 %1163, 1
  %1165 = sext i32 %1164 to i64
  %1166 = mul i64 4, %1165
  %1167 = trunc i64 %1166 to i32
  %1168 = call ptr @setup_malloc(ptr noundef %1160, i32 noundef %1167) #4
  %1169 = load ptr, ptr %22, align 8
  %1170 = getelementptr inbounds %struct.Codebook, ptr %1169, i32 0, i32 13
  store ptr %1168, ptr %1170, align 8
  %1171 = load ptr, ptr %22, align 8
  %1172 = getelementptr inbounds %struct.Codebook, ptr %1171, i32 0, i32 13
  %1173 = load ptr, ptr %1172, align 8
  %1174 = icmp eq ptr %1173, null
  br i1 %1174, label %1175, label %1178

1175:                                             ; preds = %1159
  %1176 = load ptr, ptr %3, align 8
  %1177 = call i32 @error(ptr noundef %1176, i32 noundef 3) #4
  store i32 %1177, ptr %2, align 4
  br label %3281

1178:                                             ; preds = %1159
  %1179 = load ptr, ptr %3, align 8
  %1180 = load ptr, ptr %22, align 8
  %1181 = getelementptr inbounds %struct.Codebook, ptr %1180, i32 0, i32 15
  %1182 = load i32, ptr %1181, align 8
  %1183 = add nsw i32 %1182, 1
  %1184 = sext i32 %1183 to i64
  %1185 = mul i64 4, %1184
  %1186 = trunc i64 %1185 to i32
  %1187 = call ptr @setup_malloc(ptr noundef %1179, i32 noundef %1186) #4
  %1188 = load ptr, ptr %22, align 8
  %1189 = getelementptr inbounds %struct.Codebook, ptr %1188, i32 0, i32 14
  store ptr %1187, ptr %1189, align 8
  %1190 = load ptr, ptr %22, align 8
  %1191 = getelementptr inbounds %struct.Codebook, ptr %1190, i32 0, i32 14
  %1192 = load ptr, ptr %1191, align 8
  %1193 = icmp eq ptr %1192, null
  br i1 %1193, label %1194, label %1197

1194:                                             ; preds = %1178
  %1195 = load ptr, ptr %3, align 8
  %1196 = call i32 @error(ptr noundef %1195, i32 noundef 3) #4
  store i32 %1196, ptr %2, align 4
  br label %3281

1197:                                             ; preds = %1178
  %1198 = load ptr, ptr %22, align 8
  %1199 = getelementptr inbounds %struct.Codebook, ptr %1198, i32 0, i32 14
  %1200 = load ptr, ptr %1199, align 8
  %1201 = getelementptr inbounds i32, ptr %1200, i32 1
  store ptr %1201, ptr %1199, align 8
  %1202 = load ptr, ptr %22, align 8
  %1203 = getelementptr inbounds %struct.Codebook, ptr %1202, i32 0, i32 14
  %1204 = load ptr, ptr %1203, align 8
  %1205 = getelementptr inbounds i32, ptr %1204, i64 -1
  store i32 -1, ptr %1205, align 4
  %1206 = load ptr, ptr %22, align 8
  %1207 = load ptr, ptr %21, align 8
  %1208 = load ptr, ptr %17, align 8
  call void @compute_sorted_huffman(ptr noundef %1206, ptr noundef %1207, ptr noundef %1208) #4
  br label %1209

1209:                                             ; preds = %1197, %1154
  %1210 = load ptr, ptr %22, align 8
  %1211 = getelementptr inbounds %struct.Codebook, ptr %1210, i32 0, i32 8
  %1212 = load i8, ptr %1211, align 1
  %1213 = icmp ne i8 %1212, 0
  br i1 %1213, label %1214, label %1241

1214:                                             ; preds = %1209
  %1215 = load ptr, ptr %3, align 8
  %1216 = load ptr, ptr %3, align 8
  %1217 = getelementptr inbounds %struct.stb_vorbis, ptr %1216, i32 0, i32 77
  %1218 = load ptr, ptr %22, align 8
  %1219 = getelementptr inbounds %struct.Codebook, ptr %1218, i32 0, i32 15
  %1220 = load i32, ptr %1219, align 8
  %1221 = sext i32 %1220 to i64
  %1222 = mul i64 4, %1221
  %1223 = trunc i64 %1222 to i32
  call void @setup_temp_free(ptr noundef %1215, ptr noundef %1217, i32 noundef %1223) #4
  %1224 = load ptr, ptr %3, align 8
  %1225 = load ptr, ptr %3, align 8
  %1226 = getelementptr inbounds %struct.stb_vorbis, ptr %1225, i32 0, i32 76
  %1227 = load ptr, ptr %22, align 8
  %1228 = getelementptr inbounds %struct.Codebook, ptr %1227, i32 0, i32 15
  %1229 = load i32, ptr %1228, align 8
  %1230 = sext i32 %1229 to i64
  %1231 = mul i64 4, %1230
  %1232 = trunc i64 %1231 to i32
  call void @setup_temp_free(ptr noundef %1224, ptr noundef %1226, i32 noundef %1232) #4
  %1233 = load ptr, ptr %3, align 8
  %1234 = load ptr, ptr %3, align 8
  %1235 = getelementptr inbounds %struct.stb_vorbis, ptr %1234, i32 0, i32 75
  %1236 = load ptr, ptr %22, align 8
  %1237 = getelementptr inbounds %struct.Codebook, ptr %1236, i32 0, i32 1
  %1238 = load i32, ptr %1237, align 4
  call void @setup_temp_free(ptr noundef %1233, ptr noundef %1235, i32 noundef %1238) #4
  %1239 = load ptr, ptr %22, align 8
  %1240 = getelementptr inbounds %struct.Codebook, ptr %1239, i32 0, i32 11
  store ptr null, ptr %1240, align 8
  br label %1241

1241:                                             ; preds = %1214, %1209
  %1242 = load ptr, ptr %22, align 8
  call void @compute_accelerated_huffman(ptr noundef %1242) #4
  %1243 = load ptr, ptr %3, align 8
  %1244 = call i32 @get_bits(ptr noundef %1243, i32 noundef 4) #4
  %1245 = trunc i32 %1244 to i8
  %1246 = load ptr, ptr %22, align 8
  %1247 = getelementptr inbounds %struct.Codebook, ptr %1246, i32 0, i32 6
  store i8 %1245, ptr %1247, align 1
  %1248 = load ptr, ptr %22, align 8
  %1249 = getelementptr inbounds %struct.Codebook, ptr %1248, i32 0, i32 6
  %1250 = load i8, ptr %1249, align 1
  %1251 = zext i8 %1250 to i32
  %1252 = icmp sgt i32 %1251, 2
  br i1 %1252, label %1253, label %1256

1253:                                             ; preds = %1241
  %1254 = load ptr, ptr %3, align 8
  %1255 = call i32 @error(ptr noundef %1254, i32 noundef 20) #4
  store i32 %1255, ptr %2, align 4
  br label %3281

1256:                                             ; preds = %1241
  %1257 = load ptr, ptr %22, align 8
  %1258 = getelementptr inbounds %struct.Codebook, ptr %1257, i32 0, i32 6
  %1259 = load i8, ptr %1258, align 1
  %1260 = zext i8 %1259 to i32
  %1261 = icmp sgt i32 %1260, 0
  br i1 %1261, label %1262, label %1617

1262:                                             ; preds = %1256
  %1263 = load ptr, ptr %3, align 8
  %1264 = call i32 @get_bits(ptr noundef %1263, i32 noundef 32) #4
  %1265 = call float @float32_unpack(i32 noundef %1264) #4
  %1266 = load ptr, ptr %22, align 8
  %1267 = getelementptr inbounds %struct.Codebook, ptr %1266, i32 0, i32 3
  store float %1265, ptr %1267, align 8
  %1268 = load ptr, ptr %3, align 8
  %1269 = call i32 @get_bits(ptr noundef %1268, i32 noundef 32) #4
  %1270 = call float @float32_unpack(i32 noundef %1269) #4
  %1271 = load ptr, ptr %22, align 8
  %1272 = getelementptr inbounds %struct.Codebook, ptr %1271, i32 0, i32 4
  store float %1270, ptr %1272, align 4
  %1273 = load ptr, ptr %3, align 8
  %1274 = call i32 @get_bits(ptr noundef %1273, i32 noundef 4) #4
  %1275 = add i32 %1274, 1
  %1276 = trunc i32 %1275 to i8
  %1277 = load ptr, ptr %22, align 8
  %1278 = getelementptr inbounds %struct.Codebook, ptr %1277, i32 0, i32 5
  store i8 %1276, ptr %1278, align 8
  %1279 = load ptr, ptr %3, align 8
  %1280 = call i32 @get_bits(ptr noundef %1279, i32 noundef 1) #4
  %1281 = trunc i32 %1280 to i8
  %1282 = load ptr, ptr %22, align 8
  %1283 = getelementptr inbounds %struct.Codebook, ptr %1282, i32 0, i32 7
  store i8 %1281, ptr %1283, align 2
  %1284 = load ptr, ptr %22, align 8
  %1285 = getelementptr inbounds %struct.Codebook, ptr %1284, i32 0, i32 6
  %1286 = load i8, ptr %1285, align 1
  %1287 = zext i8 %1286 to i32
  %1288 = icmp eq i32 %1287, 1
  br i1 %1288, label %1289, label %1306

1289:                                             ; preds = %1262
  %1290 = load ptr, ptr %22, align 8
  %1291 = getelementptr inbounds %struct.Codebook, ptr %1290, i32 0, i32 1
  %1292 = load i32, ptr %1291, align 4
  %1293 = load ptr, ptr %22, align 8
  %1294 = getelementptr inbounds %struct.Codebook, ptr %1293, i32 0, i32 0
  %1295 = load i32, ptr %1294, align 8
  %1296 = call i32 @lookup1_values(i32 noundef %1292, i32 noundef %1295) #4
  store i32 %1296, ptr %30, align 4
  %1297 = load i32, ptr %30, align 4
  %1298 = icmp slt i32 %1297, 0
  br i1 %1298, label %1299, label %1302

1299:                                             ; preds = %1289
  %1300 = load ptr, ptr %3, align 8
  %1301 = call i32 @error(ptr noundef %1300, i32 noundef 20) #4
  store i32 %1301, ptr %2, align 4
  br label %3281

1302:                                             ; preds = %1289
  %1303 = load i32, ptr %30, align 4
  %1304 = load ptr, ptr %22, align 8
  %1305 = getelementptr inbounds %struct.Codebook, ptr %1304, i32 0, i32 9
  store i32 %1303, ptr %1305, align 4
  br label %1316

1306:                                             ; preds = %1262
  %1307 = load ptr, ptr %22, align 8
  %1308 = getelementptr inbounds %struct.Codebook, ptr %1307, i32 0, i32 1
  %1309 = load i32, ptr %1308, align 4
  %1310 = load ptr, ptr %22, align 8
  %1311 = getelementptr inbounds %struct.Codebook, ptr %1310, i32 0, i32 0
  %1312 = load i32, ptr %1311, align 8
  %1313 = mul nsw i32 %1309, %1312
  %1314 = load ptr, ptr %22, align 8
  %1315 = getelementptr inbounds %struct.Codebook, ptr %1314, i32 0, i32 9
  store i32 %1313, ptr %1315, align 4
  br label %1316

1316:                                             ; preds = %1306, %1302
  %1317 = load ptr, ptr %22, align 8
  %1318 = getelementptr inbounds %struct.Codebook, ptr %1317, i32 0, i32 9
  %1319 = load i32, ptr %1318, align 4
  %1320 = icmp eq i32 %1319, 0
  br i1 %1320, label %1321, label %1324

1321:                                             ; preds = %1316
  %1322 = load ptr, ptr %3, align 8
  %1323 = call i32 @error(ptr noundef %1322, i32 noundef 20) #4
  store i32 %1323, ptr %2, align 4
  br label %3281

1324:                                             ; preds = %1316
  %1325 = load ptr, ptr %3, align 8
  %1326 = load ptr, ptr %22, align 8
  %1327 = getelementptr inbounds %struct.Codebook, ptr %1326, i32 0, i32 9
  %1328 = load i32, ptr %1327, align 4
  %1329 = zext i32 %1328 to i64
  %1330 = mul i64 2, %1329
  %1331 = trunc i64 %1330 to i32
  %1332 = call ptr @setup_temp_malloc(ptr noundef %1325, i32 noundef %1331) #4
  store ptr %1332, ptr %29, align 8
  %1333 = load ptr, ptr %29, align 8
  %1334 = load ptr, ptr %3, align 8
  %1335 = getelementptr inbounds %struct.stb_vorbis, ptr %1334, i32 0, i32 78
  store ptr %1333, ptr %1335, align 8
  %1336 = load ptr, ptr %29, align 8
  %1337 = icmp eq ptr %1336, null
  br i1 %1337, label %1338, label %1341

1338:                                             ; preds = %1324
  %1339 = load ptr, ptr %3, align 8
  %1340 = call i32 @error(ptr noundef %1339, i32 noundef 3) #4
  store i32 %1340, ptr %2, align 4
  br label %3281

1341:                                             ; preds = %1324
  store i32 0, ptr %9, align 4
  br label %1342

1342:                                             ; preds = %1369, %1341
  %1343 = load i32, ptr %9, align 4
  %1344 = load ptr, ptr %22, align 8
  %1345 = getelementptr inbounds %struct.Codebook, ptr %1344, i32 0, i32 9
  %1346 = load i32, ptr %1345, align 4
  %1347 = icmp slt i32 %1343, %1346
  br i1 %1347, label %1348, label %1372

1348:                                             ; preds = %1342
  %1349 = load ptr, ptr %3, align 8
  %1350 = load ptr, ptr %22, align 8
  %1351 = getelementptr inbounds %struct.Codebook, ptr %1350, i32 0, i32 5
  %1352 = load i8, ptr %1351, align 8
  %1353 = zext i8 %1352 to i32
  %1354 = call i32 @get_bits(ptr noundef %1349, i32 noundef %1353) #4
  store i32 %1354, ptr %31, align 4
  %1355 = load ptr, ptr %3, align 8
  %1356 = getelementptr inbounds %struct.stb_vorbis, ptr %1355, i32 0, i32 65
  %1357 = load i32, ptr %1356, align 8
  %1358 = icmp slt i32 %1357, 0
  br i1 %1358, label %1359, label %1362

1359:                                             ; preds = %1348
  %1360 = load ptr, ptr %3, align 8
  %1361 = call i32 @error(ptr noundef %1360, i32 noundef 20) #4
  store i32 %1361, ptr %2, align 4
  br label %3281

1362:                                             ; preds = %1348
  %1363 = load i32, ptr %31, align 4
  %1364 = trunc i32 %1363 to i16
  %1365 = load ptr, ptr %29, align 8
  %1366 = load i32, ptr %9, align 4
  %1367 = sext i32 %1366 to i64
  %1368 = getelementptr inbounds i16, ptr %1365, i64 %1367
  store i16 %1364, ptr %1368, align 2
  br label %1369

1369:                                             ; preds = %1362
  %1370 = load i32, ptr %9, align 4
  %1371 = add nsw i32 %1370, 1
  store i32 %1371, ptr %9, align 4
  br label %1342, !llvm.loop !39

1372:                                             ; preds = %1342
  %1373 = load ptr, ptr %22, align 8
  %1374 = getelementptr inbounds %struct.Codebook, ptr %1373, i32 0, i32 6
  %1375 = load i8, ptr %1374, align 1
  %1376 = zext i8 %1375 to i32
  %1377 = icmp eq i32 %1376, 1
  br i1 %1377, label %1378, label %1546

1378:                                             ; preds = %1372
  %1379 = load ptr, ptr %22, align 8
  %1380 = getelementptr inbounds %struct.Codebook, ptr %1379, i32 0, i32 8
  %1381 = load i8, ptr %1380, align 1
  %1382 = zext i8 %1381 to i32
  store i32 %1382, ptr %33, align 4
  store float 0.000000e+00, ptr %34, align 4
  %1383 = load i32, ptr %33, align 4
  %1384 = icmp ne i32 %1383, 0
  br i1 %1384, label %1385, label %1407

1385:                                             ; preds = %1378
  %1386 = load ptr, ptr %22, align 8
  %1387 = getelementptr inbounds %struct.Codebook, ptr %1386, i32 0, i32 15
  %1388 = load i32, ptr %1387, align 8
  %1389 = icmp eq i32 %1388, 0
  br i1 %1389, label %1390, label %1391

1390:                                             ; preds = %1385
  br label %1607

1391:                                             ; preds = %1385
  %1392 = load ptr, ptr %3, align 8
  %1393 = load ptr, ptr %22, align 8
  %1394 = getelementptr inbounds %struct.Codebook, ptr %1393, i32 0, i32 15
  %1395 = load i32, ptr %1394, align 8
  %1396 = sext i32 %1395 to i64
  %1397 = mul i64 4, %1396
  %1398 = load ptr, ptr %22, align 8
  %1399 = getelementptr inbounds %struct.Codebook, ptr %1398, i32 0, i32 0
  %1400 = load i32, ptr %1399, align 8
  %1401 = sext i32 %1400 to i64
  %1402 = mul i64 %1397, %1401
  %1403 = trunc i64 %1402 to i32
  %1404 = call ptr @setup_malloc(ptr noundef %1392, i32 noundef %1403) #4
  %1405 = load ptr, ptr %22, align 8
  %1406 = getelementptr inbounds %struct.Codebook, ptr %1405, i32 0, i32 10
  store ptr %1404, ptr %1406, align 8
  br label %1423

1407:                                             ; preds = %1378
  %1408 = load ptr, ptr %3, align 8
  %1409 = load ptr, ptr %22, align 8
  %1410 = getelementptr inbounds %struct.Codebook, ptr %1409, i32 0, i32 1
  %1411 = load i32, ptr %1410, align 4
  %1412 = sext i32 %1411 to i64
  %1413 = mul i64 4, %1412
  %1414 = load ptr, ptr %22, align 8
  %1415 = getelementptr inbounds %struct.Codebook, ptr %1414, i32 0, i32 0
  %1416 = load i32, ptr %1415, align 8
  %1417 = sext i32 %1416 to i64
  %1418 = mul i64 %1413, %1417
  %1419 = trunc i64 %1418 to i32
  %1420 = call ptr @setup_malloc(ptr noundef %1408, i32 noundef %1419) #4
  %1421 = load ptr, ptr %22, align 8
  %1422 = getelementptr inbounds %struct.Codebook, ptr %1421, i32 0, i32 10
  store ptr %1420, ptr %1422, align 8
  br label %1423

1423:                                             ; preds = %1407, %1391
  %1424 = load ptr, ptr %22, align 8
  %1425 = getelementptr inbounds %struct.Codebook, ptr %1424, i32 0, i32 10
  %1426 = load ptr, ptr %1425, align 8
  %1427 = icmp eq ptr %1426, null
  br i1 %1427, label %1428, label %1431

1428:                                             ; preds = %1423
  %1429 = load ptr, ptr %3, align 8
  %1430 = call i32 @error(ptr noundef %1429, i32 noundef 3) #4
  store i32 %1430, ptr %2, align 4
  br label %3281

1431:                                             ; preds = %1423
  %1432 = load i32, ptr %33, align 4
  %1433 = icmp ne i32 %1432, 0
  br i1 %1433, label %1434, label %1438

1434:                                             ; preds = %1431
  %1435 = load ptr, ptr %22, align 8
  %1436 = getelementptr inbounds %struct.Codebook, ptr %1435, i32 0, i32 15
  %1437 = load i32, ptr %1436, align 8
  br label %1442

1438:                                             ; preds = %1431
  %1439 = load ptr, ptr %22, align 8
  %1440 = getelementptr inbounds %struct.Codebook, ptr %1439, i32 0, i32 1
  %1441 = load i32, ptr %1440, align 4
  br label %1442

1442:                                             ; preds = %1438, %1434
  %1443 = phi i32 [ %1437, %1434 ], [ %1441, %1438 ]
  store i32 %1443, ptr %32, align 4
  store i32 0, ptr %9, align 4
  br label %1444

1444:                                             ; preds = %1540, %1442
  %1445 = load i32, ptr %9, align 4
  %1446 = load i32, ptr %32, align 4
  %1447 = icmp slt i32 %1445, %1446
  br i1 %1447, label %1448, label %1543

1448:                                             ; preds = %1444
  %1449 = load i32, ptr %33, align 4
  %1450 = icmp ne i32 %1449, 0
  br i1 %1450, label %1451, label %1459

1451:                                             ; preds = %1448
  %1452 = load ptr, ptr %22, align 8
  %1453 = getelementptr inbounds %struct.Codebook, ptr %1452, i32 0, i32 14
  %1454 = load ptr, ptr %1453, align 8
  %1455 = load i32, ptr %9, align 4
  %1456 = sext i32 %1455 to i64
  %1457 = getelementptr inbounds i32, ptr %1454, i64 %1456
  %1458 = load i32, ptr %1457, align 4
  br label %1461

1459:                                             ; preds = %1448
  %1460 = load i32, ptr %9, align 4
  br label %1461

1461:                                             ; preds = %1459, %1451
  %1462 = phi i32 [ %1458, %1451 ], [ %1460, %1459 ]
  store i32 %1462, ptr %35, align 4
  store i32 1, ptr %36, align 4
  store i32 0, ptr %10, align 4
  br label %1463

1463:                                             ; preds = %1536, %1461
  %1464 = load i32, ptr %10, align 4
  %1465 = load ptr, ptr %22, align 8
  %1466 = getelementptr inbounds %struct.Codebook, ptr %1465, i32 0, i32 0
  %1467 = load i32, ptr %1466, align 8
  %1468 = icmp slt i32 %1464, %1467
  br i1 %1468, label %1469, label %1539

1469:                                             ; preds = %1463
  %1470 = load i32, ptr %35, align 4
  %1471 = load i32, ptr %36, align 4
  %1472 = udiv i32 %1470, %1471
  %1473 = load ptr, ptr %22, align 8
  %1474 = getelementptr inbounds %struct.Codebook, ptr %1473, i32 0, i32 9
  %1475 = load i32, ptr %1474, align 4
  %1476 = urem i32 %1472, %1475
  store i32 %1476, ptr %37, align 4
  %1477 = load ptr, ptr %29, align 8
  %1478 = load i32, ptr %37, align 4
  %1479 = sext i32 %1478 to i64
  %1480 = getelementptr inbounds i16, ptr %1477, i64 %1479
  %1481 = load i16, ptr %1480, align 2
  %1482 = zext i16 %1481 to i32
  %1483 = sitofp i32 %1482 to float
  %1484 = load ptr, ptr %22, align 8
  %1485 = getelementptr inbounds %struct.Codebook, ptr %1484, i32 0, i32 4
  %1486 = load float, ptr %1485, align 4
  %1487 = load ptr, ptr %22, align 8
  %1488 = getelementptr inbounds %struct.Codebook, ptr %1487, i32 0, i32 3
  %1489 = load float, ptr %1488, align 8
  %1490 = call float @llvm.fmuladd.f32(float %1483, float %1486, float %1489)
  %1491 = load float, ptr %34, align 4
  %1492 = fadd float %1490, %1491
  store float %1492, ptr %38, align 4
  %1493 = load float, ptr %38, align 4
  %1494 = load ptr, ptr %22, align 8
  %1495 = getelementptr inbounds %struct.Codebook, ptr %1494, i32 0, i32 10
  %1496 = load ptr, ptr %1495, align 8
  %1497 = load i32, ptr %9, align 4
  %1498 = load ptr, ptr %22, align 8
  %1499 = getelementptr inbounds %struct.Codebook, ptr %1498, i32 0, i32 0
  %1500 = load i32, ptr %1499, align 8
  %1501 = mul nsw i32 %1497, %1500
  %1502 = load i32, ptr %10, align 4
  %1503 = add nsw i32 %1501, %1502
  %1504 = sext i32 %1503 to i64
  %1505 = getelementptr inbounds float, ptr %1496, i64 %1504
  store float %1493, ptr %1505, align 4
  %1506 = load ptr, ptr %22, align 8
  %1507 = getelementptr inbounds %struct.Codebook, ptr %1506, i32 0, i32 7
  %1508 = load i8, ptr %1507, align 2
  %1509 = icmp ne i8 %1508, 0
  br i1 %1509, label %1510, label %1512

1510:                                             ; preds = %1469
  %1511 = load float, ptr %38, align 4
  store float %1511, ptr %34, align 4
  br label %1512

1512:                                             ; preds = %1510, %1469
  %1513 = load i32, ptr %10, align 4
  %1514 = add nsw i32 %1513, 1
  %1515 = load ptr, ptr %22, align 8
  %1516 = getelementptr inbounds %struct.Codebook, ptr %1515, i32 0, i32 0
  %1517 = load i32, ptr %1516, align 8
  %1518 = icmp slt i32 %1514, %1517
  br i1 %1518, label %1519, label %1535

1519:                                             ; preds = %1512
  %1520 = load i32, ptr %36, align 4
  %1521 = load ptr, ptr %22, align 8
  %1522 = getelementptr inbounds %struct.Codebook, ptr %1521, i32 0, i32 9
  %1523 = load i32, ptr %1522, align 4
  %1524 = udiv i32 -1, %1523
  %1525 = icmp ugt i32 %1520, %1524
  br i1 %1525, label %1526, label %1529

1526:                                             ; preds = %1519
  %1527 = load ptr, ptr %3, align 8
  %1528 = call i32 @error(ptr noundef %1527, i32 noundef 20) #4
  store i32 %1528, ptr %2, align 4
  br label %3281

1529:                                             ; preds = %1519
  %1530 = load ptr, ptr %22, align 8
  %1531 = getelementptr inbounds %struct.Codebook, ptr %1530, i32 0, i32 9
  %1532 = load i32, ptr %1531, align 4
  %1533 = load i32, ptr %36, align 4
  %1534 = mul i32 %1533, %1532
  store i32 %1534, ptr %36, align 4
  br label %1535

1535:                                             ; preds = %1529, %1512
  br label %1536

1536:                                             ; preds = %1535
  %1537 = load i32, ptr %10, align 4
  %1538 = add nsw i32 %1537, 1
  store i32 %1538, ptr %10, align 4
  br label %1463, !llvm.loop !40

1539:                                             ; preds = %1463
  br label %1540

1540:                                             ; preds = %1539
  %1541 = load i32, ptr %9, align 4
  %1542 = add nsw i32 %1541, 1
  store i32 %1542, ptr %9, align 4
  br label %1444, !llvm.loop !41

1543:                                             ; preds = %1444
  %1544 = load ptr, ptr %22, align 8
  %1545 = getelementptr inbounds %struct.Codebook, ptr %1544, i32 0, i32 6
  store i8 2, ptr %1545, align 1
  br label %1606

1546:                                             ; preds = %1372
  store float 0.000000e+00, ptr %39, align 4
  %1547 = load ptr, ptr %3, align 8
  %1548 = load ptr, ptr %22, align 8
  %1549 = getelementptr inbounds %struct.Codebook, ptr %1548, i32 0, i32 9
  %1550 = load i32, ptr %1549, align 4
  %1551 = zext i32 %1550 to i64
  %1552 = mul i64 4, %1551
  %1553 = trunc i64 %1552 to i32
  %1554 = call ptr @setup_malloc(ptr noundef %1547, i32 noundef %1553) #4
  %1555 = load ptr, ptr %22, align 8
  %1556 = getelementptr inbounds %struct.Codebook, ptr %1555, i32 0, i32 10
  store ptr %1554, ptr %1556, align 8
  %1557 = load ptr, ptr %22, align 8
  %1558 = getelementptr inbounds %struct.Codebook, ptr %1557, i32 0, i32 10
  %1559 = load ptr, ptr %1558, align 8
  %1560 = icmp eq ptr %1559, null
  br i1 %1560, label %1561, label %1564

1561:                                             ; preds = %1546
  %1562 = load ptr, ptr %3, align 8
  %1563 = call i32 @error(ptr noundef %1562, i32 noundef 3) #4
  store i32 %1563, ptr %2, align 4
  br label %3281

1564:                                             ; preds = %1546
  store i32 0, ptr %9, align 4
  br label %1565

1565:                                             ; preds = %1602, %1564
  %1566 = load i32, ptr %9, align 4
  %1567 = load ptr, ptr %22, align 8
  %1568 = getelementptr inbounds %struct.Codebook, ptr %1567, i32 0, i32 9
  %1569 = load i32, ptr %1568, align 4
  %1570 = icmp slt i32 %1566, %1569
  br i1 %1570, label %1571, label %1605

1571:                                             ; preds = %1565
  %1572 = load ptr, ptr %29, align 8
  %1573 = load i32, ptr %9, align 4
  %1574 = sext i32 %1573 to i64
  %1575 = getelementptr inbounds i16, ptr %1572, i64 %1574
  %1576 = load i16, ptr %1575, align 2
  %1577 = zext i16 %1576 to i32
  %1578 = sitofp i32 %1577 to float
  %1579 = load ptr, ptr %22, align 8
  %1580 = getelementptr inbounds %struct.Codebook, ptr %1579, i32 0, i32 4
  %1581 = load float, ptr %1580, align 4
  %1582 = load ptr, ptr %22, align 8
  %1583 = getelementptr inbounds %struct.Codebook, ptr %1582, i32 0, i32 3
  %1584 = load float, ptr %1583, align 8
  %1585 = call float @llvm.fmuladd.f32(float %1578, float %1581, float %1584)
  %1586 = load float, ptr %39, align 4
  %1587 = fadd float %1585, %1586
  store float %1587, ptr %40, align 4
  %1588 = load float, ptr %40, align 4
  %1589 = load ptr, ptr %22, align 8
  %1590 = getelementptr inbounds %struct.Codebook, ptr %1589, i32 0, i32 10
  %1591 = load ptr, ptr %1590, align 8
  %1592 = load i32, ptr %9, align 4
  %1593 = sext i32 %1592 to i64
  %1594 = getelementptr inbounds float, ptr %1591, i64 %1593
  store float %1588, ptr %1594, align 4
  %1595 = load ptr, ptr %22, align 8
  %1596 = getelementptr inbounds %struct.Codebook, ptr %1595, i32 0, i32 7
  %1597 = load i8, ptr %1596, align 2
  %1598 = icmp ne i8 %1597, 0
  br i1 %1598, label %1599, label %1601

1599:                                             ; preds = %1571
  %1600 = load float, ptr %40, align 4
  store float %1600, ptr %39, align 4
  br label %1601

1601:                                             ; preds = %1599, %1571
  br label %1602

1602:                                             ; preds = %1601
  %1603 = load i32, ptr %9, align 4
  %1604 = add nsw i32 %1603, 1
  store i32 %1604, ptr %9, align 4
  br label %1565, !llvm.loop !42

1605:                                             ; preds = %1565
  br label %1606

1606:                                             ; preds = %1605, %1543
  br label %1607

1607:                                             ; preds = %1606, %1390
  %1608 = load ptr, ptr %3, align 8
  %1609 = load ptr, ptr %3, align 8
  %1610 = getelementptr inbounds %struct.stb_vorbis, ptr %1609, i32 0, i32 78
  %1611 = load ptr, ptr %22, align 8
  %1612 = getelementptr inbounds %struct.Codebook, ptr %1611, i32 0, i32 9
  %1613 = load i32, ptr %1612, align 4
  %1614 = zext i32 %1613 to i64
  %1615 = mul i64 2, %1614
  %1616 = trunc i64 %1615 to i32
  call void @setup_temp_free(ptr noundef %1608, ptr noundef %1610, i32 noundef %1616) #4
  br label %1617

1617:                                             ; preds = %1607, %1256
  br label %1618

1618:                                             ; preds = %1617
  %1619 = load i32, ptr %8, align 4
  %1620 = add nsw i32 %1619, 1
  store i32 %1620, ptr %8, align 4
  br label %656, !llvm.loop !43

1621:                                             ; preds = %656
  %1622 = load ptr, ptr %3, align 8
  %1623 = call i32 @get_bits(ptr noundef %1622, i32 noundef 6) #4
  %1624 = add i32 %1623, 1
  %1625 = trunc i32 %1624 to i8
  store i8 %1625, ptr %5, align 1
  store i32 0, ptr %8, align 4
  br label %1626

1626:                                             ; preds = %1640, %1621
  %1627 = load i32, ptr %8, align 4
  %1628 = load i8, ptr %5, align 1
  %1629 = zext i8 %1628 to i32
  %1630 = icmp slt i32 %1627, %1629
  br i1 %1630, label %1631, label %1643

1631:                                             ; preds = %1626
  %1632 = load ptr, ptr %3, align 8
  %1633 = call i32 @get_bits(ptr noundef %1632, i32 noundef 16) #4
  store i32 %1633, ptr %41, align 4
  %1634 = load i32, ptr %41, align 4
  %1635 = icmp ne i32 %1634, 0
  br i1 %1635, label %1636, label %1639

1636:                                             ; preds = %1631
  %1637 = load ptr, ptr %3, align 8
  %1638 = call i32 @error(ptr noundef %1637, i32 noundef 20) #4
  store i32 %1638, ptr %2, align 4
  br label %3281

1639:                                             ; preds = %1631
  br label %1640

1640:                                             ; preds = %1639
  %1641 = load i32, ptr %8, align 4
  %1642 = add nsw i32 %1641, 1
  store i32 %1642, ptr %8, align 4
  br label %1626, !llvm.loop !44

1643:                                             ; preds = %1626
  %1644 = load ptr, ptr %3, align 8
  %1645 = call i32 @get_bits(ptr noundef %1644, i32 noundef 6) #4
  %1646 = add i32 %1645, 1
  %1647 = load ptr, ptr %3, align 8
  %1648 = getelementptr inbounds %struct.stb_vorbis, ptr %1647, i32 0, i32 29
  store i32 %1646, ptr %1648, align 8
  %1649 = load ptr, ptr %3, align 8
  %1650 = getelementptr inbounds %struct.stb_vorbis, ptr %1649, i32 0, i32 65
  %1651 = load i32, ptr %1650, align 8
  %1652 = icmp slt i32 %1651, 0
  br i1 %1652, label %1653, label %1656

1653:                                             ; preds = %1643
  %1654 = load ptr, ptr %3, align 8
  %1655 = call i32 @error(ptr noundef %1654, i32 noundef 10) #4
  store i32 %1655, ptr %2, align 4
  br label %3281

1656:                                             ; preds = %1643
  %1657 = load ptr, ptr %3, align 8
  %1658 = load ptr, ptr %3, align 8
  %1659 = getelementptr inbounds %struct.stb_vorbis, ptr %1658, i32 0, i32 29
  %1660 = load i32, ptr %1659, align 8
  %1661 = sext i32 %1660 to i64
  %1662 = mul i64 %1661, 1596
  %1663 = trunc i64 %1662 to i32
  %1664 = call ptr @setup_malloc(ptr noundef %1657, i32 noundef %1663) #4
  %1665 = load ptr, ptr %3, align 8
  %1666 = getelementptr inbounds %struct.stb_vorbis, ptr %1665, i32 0, i32 31
  store ptr %1664, ptr %1666, align 8
  %1667 = load ptr, ptr %3, align 8
  %1668 = getelementptr inbounds %struct.stb_vorbis, ptr %1667, i32 0, i32 31
  %1669 = load ptr, ptr %1668, align 8
  %1670 = icmp eq ptr %1669, null
  br i1 %1670, label %1671, label %1674

1671:                                             ; preds = %1656
  %1672 = load ptr, ptr %3, align 8
  %1673 = call i32 @error(ptr noundef %1672, i32 noundef 3) #4
  store i32 %1673, ptr %2, align 4
  br label %3281

1674:                                             ; preds = %1656
  store i32 0, ptr %8, align 4
  br label %1675

1675:                                             ; preds = %2137, %1674
  %1676 = load i32, ptr %8, align 4
  %1677 = load ptr, ptr %3, align 8
  %1678 = getelementptr inbounds %struct.stb_vorbis, ptr %1677, i32 0, i32 29
  %1679 = load i32, ptr %1678, align 8
  %1680 = icmp slt i32 %1676, %1679
  br i1 %1680, label %1681, label %2140

1681:                                             ; preds = %1675
  %1682 = load ptr, ptr %3, align 8
  %1683 = call i32 @get_bits(ptr noundef %1682, i32 noundef 16) #4
  %1684 = trunc i32 %1683 to i16
  %1685 = load ptr, ptr %3, align 8
  %1686 = getelementptr inbounds %struct.stb_vorbis, ptr %1685, i32 0, i32 30
  %1687 = load i32, ptr %8, align 4
  %1688 = sext i32 %1687 to i64
  %1689 = getelementptr inbounds [64 x i16], ptr %1686, i64 0, i64 %1688
  store i16 %1684, ptr %1689, align 2
  %1690 = load ptr, ptr %3, align 8
  %1691 = getelementptr inbounds %struct.stb_vorbis, ptr %1690, i32 0, i32 30
  %1692 = load i32, ptr %8, align 4
  %1693 = sext i32 %1692 to i64
  %1694 = getelementptr inbounds [64 x i16], ptr %1691, i64 0, i64 %1693
  %1695 = load i16, ptr %1694, align 2
  %1696 = zext i16 %1695 to i32
  %1697 = icmp sgt i32 %1696, 1
  br i1 %1697, label %1698, label %1701

1698:                                             ; preds = %1681
  %1699 = load ptr, ptr %3, align 8
  %1700 = call i32 @error(ptr noundef %1699, i32 noundef 20) #4
  store i32 %1700, ptr %2, align 4
  br label %3281

1701:                                             ; preds = %1681
  %1702 = load ptr, ptr %3, align 8
  %1703 = getelementptr inbounds %struct.stb_vorbis, ptr %1702, i32 0, i32 30
  %1704 = load i32, ptr %8, align 4
  %1705 = sext i32 %1704 to i64
  %1706 = getelementptr inbounds [64 x i16], ptr %1703, i64 0, i64 %1705
  %1707 = load i16, ptr %1706, align 2
  %1708 = zext i16 %1707 to i32
  %1709 = icmp eq i32 %1708, 0
  br i1 %1709, label %1710, label %1770

1710:                                             ; preds = %1701
  %1711 = load ptr, ptr %3, align 8
  %1712 = getelementptr inbounds %struct.stb_vorbis, ptr %1711, i32 0, i32 31
  %1713 = load ptr, ptr %1712, align 8
  %1714 = load i32, ptr %8, align 4
  %1715 = sext i32 %1714 to i64
  %1716 = getelementptr inbounds %union.Floor, ptr %1713, i64 %1715
  store ptr %1716, ptr %42, align 8
  %1717 = load ptr, ptr %3, align 8
  %1718 = call i32 @get_bits(ptr noundef %1717, i32 noundef 8) #4
  %1719 = trunc i32 %1718 to i8
  %1720 = load ptr, ptr %42, align 8
  %1721 = getelementptr inbounds %struct.Floor0, ptr %1720, i32 0, i32 0
  store i8 %1719, ptr %1721, align 2
  %1722 = load ptr, ptr %3, align 8
  %1723 = call i32 @get_bits(ptr noundef %1722, i32 noundef 16) #4
  %1724 = trunc i32 %1723 to i16
  %1725 = load ptr, ptr %42, align 8
  %1726 = getelementptr inbounds %struct.Floor0, ptr %1725, i32 0, i32 1
  store i16 %1724, ptr %1726, align 2
  %1727 = load ptr, ptr %3, align 8
  %1728 = call i32 @get_bits(ptr noundef %1727, i32 noundef 16) #4
  %1729 = trunc i32 %1728 to i16
  %1730 = load ptr, ptr %42, align 8
  %1731 = getelementptr inbounds %struct.Floor0, ptr %1730, i32 0, i32 2
  store i16 %1729, ptr %1731, align 2
  %1732 = load ptr, ptr %3, align 8
  %1733 = call i32 @get_bits(ptr noundef %1732, i32 noundef 6) #4
  %1734 = trunc i32 %1733 to i8
  %1735 = load ptr, ptr %42, align 8
  %1736 = getelementptr inbounds %struct.Floor0, ptr %1735, i32 0, i32 3
  store i8 %1734, ptr %1736, align 2
  %1737 = load ptr, ptr %3, align 8
  %1738 = call i32 @get_bits(ptr noundef %1737, i32 noundef 8) #4
  %1739 = trunc i32 %1738 to i8
  %1740 = load ptr, ptr %42, align 8
  %1741 = getelementptr inbounds %struct.Floor0, ptr %1740, i32 0, i32 4
  store i8 %1739, ptr %1741, align 1
  %1742 = load ptr, ptr %3, align 8
  %1743 = call i32 @get_bits(ptr noundef %1742, i32 noundef 4) #4
  %1744 = add i32 %1743, 1
  %1745 = trunc i32 %1744 to i8
  %1746 = load ptr, ptr %42, align 8
  %1747 = getelementptr inbounds %struct.Floor0, ptr %1746, i32 0, i32 5
  store i8 %1745, ptr %1747, align 2
  store i32 0, ptr %9, align 4
  br label %1748

1748:                                             ; preds = %1764, %1710
  %1749 = load i32, ptr %9, align 4
  %1750 = load ptr, ptr %42, align 8
  %1751 = getelementptr inbounds %struct.Floor0, ptr %1750, i32 0, i32 5
  %1752 = load i8, ptr %1751, align 2
  %1753 = zext i8 %1752 to i32
  %1754 = icmp slt i32 %1749, %1753
  br i1 %1754, label %1755, label %1767

1755:                                             ; preds = %1748
  %1756 = load ptr, ptr %3, align 8
  %1757 = call i32 @get_bits(ptr noundef %1756, i32 noundef 8) #4
  %1758 = trunc i32 %1757 to i8
  %1759 = load ptr, ptr %42, align 8
  %1760 = getelementptr inbounds %struct.Floor0, ptr %1759, i32 0, i32 6
  %1761 = load i32, ptr %9, align 4
  %1762 = sext i32 %1761 to i64
  %1763 = getelementptr inbounds [16 x i8], ptr %1760, i64 0, i64 %1762
  store i8 %1758, ptr %1763, align 1
  br label %1764

1764:                                             ; preds = %1755
  %1765 = load i32, ptr %9, align 4
  %1766 = add nsw i32 %1765, 1
  store i32 %1766, ptr %9, align 4
  br label %1748, !llvm.loop !45

1767:                                             ; preds = %1748
  %1768 = load ptr, ptr %3, align 8
  %1769 = call i32 @error(ptr noundef %1768, i32 noundef 4) #4
  store i32 %1769, ptr %2, align 4
  br label %3281

1770:                                             ; preds = %1701
  %1771 = load ptr, ptr %3, align 8
  %1772 = getelementptr inbounds %struct.stb_vorbis, ptr %1771, i32 0, i32 31
  %1773 = load ptr, ptr %1772, align 8
  %1774 = load i32, ptr %8, align 4
  %1775 = sext i32 %1774 to i64
  %1776 = getelementptr inbounds %union.Floor, ptr %1773, i64 %1775
  store ptr %1776, ptr %44, align 8
  store i32 -1, ptr %45, align 4
  %1777 = load ptr, ptr %3, align 8
  %1778 = call i32 @get_bits(ptr noundef %1777, i32 noundef 5) #4
  %1779 = trunc i32 %1778 to i8
  %1780 = load ptr, ptr %44, align 8
  %1781 = getelementptr inbounds %struct.Floor1, ptr %1780, i32 0, i32 0
  store i8 %1779, ptr %1781, align 4
  store i32 0, ptr %9, align 4
  br label %1782

1782:                                             ; preds = %1816, %1770
  %1783 = load i32, ptr %9, align 4
  %1784 = load ptr, ptr %44, align 8
  %1785 = getelementptr inbounds %struct.Floor1, ptr %1784, i32 0, i32 0
  %1786 = load i8, ptr %1785, align 4
  %1787 = zext i8 %1786 to i32
  %1788 = icmp slt i32 %1783, %1787
  br i1 %1788, label %1789, label %1819

1789:                                             ; preds = %1782
  %1790 = load ptr, ptr %3, align 8
  %1791 = call i32 @get_bits(ptr noundef %1790, i32 noundef 4) #4
  %1792 = trunc i32 %1791 to i8
  %1793 = load ptr, ptr %44, align 8
  %1794 = getelementptr inbounds %struct.Floor1, ptr %1793, i32 0, i32 1
  %1795 = load i32, ptr %9, align 4
  %1796 = sext i32 %1795 to i64
  %1797 = getelementptr inbounds [32 x i8], ptr %1794, i64 0, i64 %1796
  store i8 %1792, ptr %1797, align 1
  %1798 = load ptr, ptr %44, align 8
  %1799 = getelementptr inbounds %struct.Floor1, ptr %1798, i32 0, i32 1
  %1800 = load i32, ptr %9, align 4
  %1801 = sext i32 %1800 to i64
  %1802 = getelementptr inbounds [32 x i8], ptr %1799, i64 0, i64 %1801
  %1803 = load i8, ptr %1802, align 1
  %1804 = zext i8 %1803 to i32
  %1805 = load i32, ptr %45, align 4
  %1806 = icmp sgt i32 %1804, %1805
  br i1 %1806, label %1807, label %1815

1807:                                             ; preds = %1789
  %1808 = load ptr, ptr %44, align 8
  %1809 = getelementptr inbounds %struct.Floor1, ptr %1808, i32 0, i32 1
  %1810 = load i32, ptr %9, align 4
  %1811 = sext i32 %1810 to i64
  %1812 = getelementptr inbounds [32 x i8], ptr %1809, i64 0, i64 %1811
  %1813 = load i8, ptr %1812, align 1
  %1814 = zext i8 %1813 to i32
  store i32 %1814, ptr %45, align 4
  br label %1815

1815:                                             ; preds = %1807, %1789
  br label %1816

1816:                                             ; preds = %1815
  %1817 = load i32, ptr %9, align 4
  %1818 = add nsw i32 %1817, 1
  store i32 %1818, ptr %9, align 4
  br label %1782, !llvm.loop !46

1819:                                             ; preds = %1782
  store i32 0, ptr %9, align 4
  br label %1820

1820:                                             ; preds = %1930, %1819
  %1821 = load i32, ptr %9, align 4
  %1822 = load i32, ptr %45, align 4
  %1823 = icmp sle i32 %1821, %1822
  br i1 %1823, label %1824, label %1933

1824:                                             ; preds = %1820
  %1825 = load ptr, ptr %3, align 8
  %1826 = call i32 @get_bits(ptr noundef %1825, i32 noundef 3) #4
  %1827 = add i32 %1826, 1
  %1828 = trunc i32 %1827 to i8
  %1829 = load ptr, ptr %44, align 8
  %1830 = getelementptr inbounds %struct.Floor1, ptr %1829, i32 0, i32 2
  %1831 = load i32, ptr %9, align 4
  %1832 = sext i32 %1831 to i64
  %1833 = getelementptr inbounds [16 x i8], ptr %1830, i64 0, i64 %1832
  store i8 %1828, ptr %1833, align 1
  %1834 = load ptr, ptr %3, align 8
  %1835 = call i32 @get_bits(ptr noundef %1834, i32 noundef 2) #4
  %1836 = trunc i32 %1835 to i8
  %1837 = load ptr, ptr %44, align 8
  %1838 = getelementptr inbounds %struct.Floor1, ptr %1837, i32 0, i32 3
  %1839 = load i32, ptr %9, align 4
  %1840 = sext i32 %1839 to i64
  %1841 = getelementptr inbounds [16 x i8], ptr %1838, i64 0, i64 %1840
  store i8 %1836, ptr %1841, align 1
  %1842 = load ptr, ptr %3, align 8
  %1843 = getelementptr inbounds %struct.stb_vorbis, ptr %1842, i32 0, i32 65
  %1844 = load i32, ptr %1843, align 8
  %1845 = icmp slt i32 %1844, 0
  br i1 %1845, label %1846, label %1849

1846:                                             ; preds = %1824
  %1847 = load ptr, ptr %3, align 8
  %1848 = call i32 @error(ptr noundef %1847, i32 noundef 10) #4
  store i32 %1848, ptr %2, align 4
  br label %3281

1849:                                             ; preds = %1824
  %1850 = load ptr, ptr %44, align 8
  %1851 = getelementptr inbounds %struct.Floor1, ptr %1850, i32 0, i32 3
  %1852 = load i32, ptr %9, align 4
  %1853 = sext i32 %1852 to i64
  %1854 = getelementptr inbounds [16 x i8], ptr %1851, i64 0, i64 %1853
  %1855 = load i8, ptr %1854, align 1
  %1856 = icmp ne i8 %1855, 0
  br i1 %1856, label %1857, label %1881

1857:                                             ; preds = %1849
  %1858 = load ptr, ptr %3, align 8
  %1859 = call i32 @get_bits(ptr noundef %1858, i32 noundef 8) #4
  %1860 = trunc i32 %1859 to i8
  %1861 = load ptr, ptr %44, align 8
  %1862 = getelementptr inbounds %struct.Floor1, ptr %1861, i32 0, i32 4
  %1863 = load i32, ptr %9, align 4
  %1864 = sext i32 %1863 to i64
  %1865 = getelementptr inbounds [16 x i8], ptr %1862, i64 0, i64 %1864
  store i8 %1860, ptr %1865, align 1
  %1866 = load ptr, ptr %44, align 8
  %1867 = getelementptr inbounds %struct.Floor1, ptr %1866, i32 0, i32 4
  %1868 = load i32, ptr %9, align 4
  %1869 = sext i32 %1868 to i64
  %1870 = getelementptr inbounds [16 x i8], ptr %1867, i64 0, i64 %1869
  %1871 = load i8, ptr %1870, align 1
  %1872 = zext i8 %1871 to i32
  %1873 = load ptr, ptr %3, align 8
  %1874 = getelementptr inbounds %struct.stb_vorbis, ptr %1873, i32 0, i32 27
  %1875 = load i32, ptr %1874, align 8
  %1876 = icmp sge i32 %1872, %1875
  br i1 %1876, label %1877, label %1880

1877:                                             ; preds = %1857
  %1878 = load ptr, ptr %3, align 8
  %1879 = call i32 @error(ptr noundef %1878, i32 noundef 20) #4
  store i32 %1879, ptr %2, align 4
  br label %3281

1880:                                             ; preds = %1857
  br label %1881

1881:                                             ; preds = %1880, %1849
  store i32 0, ptr %10, align 4
  br label %1882

1882:                                             ; preds = %1926, %1881
  %1883 = load i32, ptr %10, align 4
  %1884 = load ptr, ptr %44, align 8
  %1885 = getelementptr inbounds %struct.Floor1, ptr %1884, i32 0, i32 3
  %1886 = load i32, ptr %9, align 4
  %1887 = sext i32 %1886 to i64
  %1888 = getelementptr inbounds [16 x i8], ptr %1885, i64 0, i64 %1887
  %1889 = load i8, ptr %1888, align 1
  %1890 = zext i8 %1889 to i32
  %1891 = shl i32 1, %1890
  %1892 = icmp slt i32 %1883, %1891
  br i1 %1892, label %1893, label %1929

1893:                                             ; preds = %1882
  %1894 = load ptr, ptr %3, align 8
  %1895 = call i32 @get_bits(ptr noundef %1894, i32 noundef 8) #4
  %1896 = trunc i32 %1895 to i16
  %1897 = sext i16 %1896 to i32
  %1898 = sub nsw i32 %1897, 1
  %1899 = trunc i32 %1898 to i16
  %1900 = load ptr, ptr %44, align 8
  %1901 = getelementptr inbounds %struct.Floor1, ptr %1900, i32 0, i32 5
  %1902 = load i32, ptr %9, align 4
  %1903 = sext i32 %1902 to i64
  %1904 = getelementptr inbounds [16 x [8 x i16]], ptr %1901, i64 0, i64 %1903
  %1905 = load i32, ptr %10, align 4
  %1906 = sext i32 %1905 to i64
  %1907 = getelementptr inbounds [8 x i16], ptr %1904, i64 0, i64 %1906
  store i16 %1899, ptr %1907, align 2
  %1908 = load ptr, ptr %44, align 8
  %1909 = getelementptr inbounds %struct.Floor1, ptr %1908, i32 0, i32 5
  %1910 = load i32, ptr %9, align 4
  %1911 = sext i32 %1910 to i64
  %1912 = getelementptr inbounds [16 x [8 x i16]], ptr %1909, i64 0, i64 %1911
  %1913 = load i32, ptr %10, align 4
  %1914 = sext i32 %1913 to i64
  %1915 = getelementptr inbounds [8 x i16], ptr %1912, i64 0, i64 %1914
  %1916 = load i16, ptr %1915, align 2
  %1917 = sext i16 %1916 to i32
  %1918 = load ptr, ptr %3, align 8
  %1919 = getelementptr inbounds %struct.stb_vorbis, ptr %1918, i32 0, i32 27
  %1920 = load i32, ptr %1919, align 8
  %1921 = icmp sge i32 %1917, %1920
  br i1 %1921, label %1922, label %1925

1922:                                             ; preds = %1893
  %1923 = load ptr, ptr %3, align 8
  %1924 = call i32 @error(ptr noundef %1923, i32 noundef 20) #4
  store i32 %1924, ptr %2, align 4
  br label %3281

1925:                                             ; preds = %1893
  br label %1926

1926:                                             ; preds = %1925
  %1927 = load i32, ptr %10, align 4
  %1928 = add nsw i32 %1927, 1
  store i32 %1928, ptr %10, align 4
  br label %1882, !llvm.loop !47

1929:                                             ; preds = %1882
  br label %1930

1930:                                             ; preds = %1929
  %1931 = load i32, ptr %9, align 4
  %1932 = add nsw i32 %1931, 1
  store i32 %1932, ptr %9, align 4
  br label %1820, !llvm.loop !48

1933:                                             ; preds = %1820
  %1934 = load ptr, ptr %3, align 8
  %1935 = call i32 @get_bits(ptr noundef %1934, i32 noundef 2) #4
  %1936 = add i32 %1935, 1
  %1937 = trunc i32 %1936 to i8
  %1938 = load ptr, ptr %44, align 8
  %1939 = getelementptr inbounds %struct.Floor1, ptr %1938, i32 0, i32 9
  store i8 %1937, ptr %1939, align 4
  %1940 = load ptr, ptr %3, align 8
  %1941 = call i32 @get_bits(ptr noundef %1940, i32 noundef 4) #4
  %1942 = trunc i32 %1941 to i8
  %1943 = load ptr, ptr %44, align 8
  %1944 = getelementptr inbounds %struct.Floor1, ptr %1943, i32 0, i32 10
  store i8 %1942, ptr %1944, align 1
  %1945 = load ptr, ptr %44, align 8
  %1946 = getelementptr inbounds %struct.Floor1, ptr %1945, i32 0, i32 6
  %1947 = getelementptr inbounds [250 x i16], ptr %1946, i64 0, i64 0
  store i16 0, ptr %1947, align 2
  %1948 = load ptr, ptr %44, align 8
  %1949 = getelementptr inbounds %struct.Floor1, ptr %1948, i32 0, i32 10
  %1950 = load i8, ptr %1949, align 1
  %1951 = zext i8 %1950 to i32
  %1952 = shl i32 1, %1951
  %1953 = trunc i32 %1952 to i16
  %1954 = load ptr, ptr %44, align 8
  %1955 = getelementptr inbounds %struct.Floor1, ptr %1954, i32 0, i32 6
  %1956 = getelementptr inbounds [250 x i16], ptr %1955, i64 0, i64 1
  store i16 %1953, ptr %1956, align 2
  %1957 = load ptr, ptr %44, align 8
  %1958 = getelementptr inbounds %struct.Floor1, ptr %1957, i32 0, i32 11
  store i32 2, ptr %1958, align 4
  store i32 0, ptr %9, align 4
  br label %1959

1959:                                             ; preds = %2007, %1933
  %1960 = load i32, ptr %9, align 4
  %1961 = load ptr, ptr %44, align 8
  %1962 = getelementptr inbounds %struct.Floor1, ptr %1961, i32 0, i32 0
  %1963 = load i8, ptr %1962, align 4
  %1964 = zext i8 %1963 to i32
  %1965 = icmp slt i32 %1960, %1964
  br i1 %1965, label %1966, label %2010

1966:                                             ; preds = %1959
  %1967 = load ptr, ptr %44, align 8
  %1968 = getelementptr inbounds %struct.Floor1, ptr %1967, i32 0, i32 1
  %1969 = load i32, ptr %9, align 4
  %1970 = sext i32 %1969 to i64
  %1971 = getelementptr inbounds [32 x i8], ptr %1968, i64 0, i64 %1970
  %1972 = load i8, ptr %1971, align 1
  %1973 = zext i8 %1972 to i32
  store i32 %1973, ptr %46, align 4
  store i32 0, ptr %10, align 4
  br label %1974

1974:                                             ; preds = %2003, %1966
  %1975 = load i32, ptr %10, align 4
  %1976 = load ptr, ptr %44, align 8
  %1977 = getelementptr inbounds %struct.Floor1, ptr %1976, i32 0, i32 2
  %1978 = load i32, ptr %46, align 4
  %1979 = sext i32 %1978 to i64
  %1980 = getelementptr inbounds [16 x i8], ptr %1977, i64 0, i64 %1979
  %1981 = load i8, ptr %1980, align 1
  %1982 = zext i8 %1981 to i32
  %1983 = icmp slt i32 %1975, %1982
  br i1 %1983, label %1984, label %2006

1984:                                             ; preds = %1974
  %1985 = load ptr, ptr %3, align 8
  %1986 = load ptr, ptr %44, align 8
  %1987 = getelementptr inbounds %struct.Floor1, ptr %1986, i32 0, i32 10
  %1988 = load i8, ptr %1987, align 1
  %1989 = zext i8 %1988 to i32
  %1990 = call i32 @get_bits(ptr noundef %1985, i32 noundef %1989) #4
  %1991 = trunc i32 %1990 to i16
  %1992 = load ptr, ptr %44, align 8
  %1993 = getelementptr inbounds %struct.Floor1, ptr %1992, i32 0, i32 6
  %1994 = load ptr, ptr %44, align 8
  %1995 = getelementptr inbounds %struct.Floor1, ptr %1994, i32 0, i32 11
  %1996 = load i32, ptr %1995, align 4
  %1997 = sext i32 %1996 to i64
  %1998 = getelementptr inbounds [250 x i16], ptr %1993, i64 0, i64 %1997
  store i16 %1991, ptr %1998, align 2
  %1999 = load ptr, ptr %44, align 8
  %2000 = getelementptr inbounds %struct.Floor1, ptr %1999, i32 0, i32 11
  %2001 = load i32, ptr %2000, align 4
  %2002 = add nsw i32 %2001, 1
  store i32 %2002, ptr %2000, align 4
  br label %2003

2003:                                             ; preds = %1984
  %2004 = load i32, ptr %10, align 4
  %2005 = add nsw i32 %2004, 1
  store i32 %2005, ptr %10, align 4
  br label %1974, !llvm.loop !49

2006:                                             ; preds = %1974
  br label %2007

2007:                                             ; preds = %2006
  %2008 = load i32, ptr %9, align 4
  %2009 = add nsw i32 %2008, 1
  store i32 %2009, ptr %9, align 4
  br label %1959, !llvm.loop !50

2010:                                             ; preds = %1959
  store i32 0, ptr %9, align 4
  br label %2011

2011:                                             ; preds = %2034, %2010
  %2012 = load i32, ptr %9, align 4
  %2013 = load ptr, ptr %44, align 8
  %2014 = getelementptr inbounds %struct.Floor1, ptr %2013, i32 0, i32 11
  %2015 = load i32, ptr %2014, align 4
  %2016 = icmp slt i32 %2012, %2015
  br i1 %2016, label %2017, label %2037

2017:                                             ; preds = %2011
  %2018 = load ptr, ptr %44, align 8
  %2019 = getelementptr inbounds %struct.Floor1, ptr %2018, i32 0, i32 6
  %2020 = load i32, ptr %9, align 4
  %2021 = sext i32 %2020 to i64
  %2022 = getelementptr inbounds [250 x i16], ptr %2019, i64 0, i64 %2021
  %2023 = load i16, ptr %2022, align 2
  %2024 = load i32, ptr %9, align 4
  %2025 = sext i32 %2024 to i64
  %2026 = getelementptr inbounds [250 x %struct.stbv__floor_ordering], ptr %43, i64 0, i64 %2025
  %2027 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %2026, i32 0, i32 0
  store i16 %2023, ptr %2027, align 4
  %2028 = load i32, ptr %9, align 4
  %2029 = trunc i32 %2028 to i16
  %2030 = load i32, ptr %9, align 4
  %2031 = sext i32 %2030 to i64
  %2032 = getelementptr inbounds [250 x %struct.stbv__floor_ordering], ptr %43, i64 0, i64 %2031
  %2033 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %2032, i32 0, i32 1
  store i16 %2029, ptr %2033, align 2
  br label %2034

2034:                                             ; preds = %2017
  %2035 = load i32, ptr %9, align 4
  %2036 = add nsw i32 %2035, 1
  store i32 %2036, ptr %9, align 4
  br label %2011, !llvm.loop !51

2037:                                             ; preds = %2011
  %2038 = getelementptr inbounds [250 x %struct.stbv__floor_ordering], ptr %43, i64 0, i64 0
  %2039 = load ptr, ptr %44, align 8
  %2040 = getelementptr inbounds %struct.Floor1, ptr %2039, i32 0, i32 11
  %2041 = load i32, ptr %2040, align 4
  %2042 = sext i32 %2041 to i64
  call void @qsort(ptr noundef %2038, i64 noundef %2042, i64 noundef 4, ptr noundef @point_compare) #4
  store i32 0, ptr %9, align 4
  br label %2043

2043:                                             ; preds = %2069, %2037
  %2044 = load i32, ptr %9, align 4
  %2045 = load ptr, ptr %44, align 8
  %2046 = getelementptr inbounds %struct.Floor1, ptr %2045, i32 0, i32 11
  %2047 = load i32, ptr %2046, align 4
  %2048 = sub nsw i32 %2047, 1
  %2049 = icmp slt i32 %2044, %2048
  br i1 %2049, label %2050, label %2072

2050:                                             ; preds = %2043
  %2051 = load i32, ptr %9, align 4
  %2052 = sext i32 %2051 to i64
  %2053 = getelementptr inbounds [250 x %struct.stbv__floor_ordering], ptr %43, i64 0, i64 %2052
  %2054 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %2053, i32 0, i32 0
  %2055 = load i16, ptr %2054, align 4
  %2056 = zext i16 %2055 to i32
  %2057 = load i32, ptr %9, align 4
  %2058 = add nsw i32 %2057, 1
  %2059 = sext i32 %2058 to i64
  %2060 = getelementptr inbounds [250 x %struct.stbv__floor_ordering], ptr %43, i64 0, i64 %2059
  %2061 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %2060, i32 0, i32 0
  %2062 = load i16, ptr %2061, align 4
  %2063 = zext i16 %2062 to i32
  %2064 = icmp eq i32 %2056, %2063
  br i1 %2064, label %2065, label %2068

2065:                                             ; preds = %2050
  %2066 = load ptr, ptr %3, align 8
  %2067 = call i32 @error(ptr noundef %2066, i32 noundef 20) #4
  store i32 %2067, ptr %2, align 4
  br label %3281

2068:                                             ; preds = %2050
  br label %2069

2069:                                             ; preds = %2068
  %2070 = load i32, ptr %9, align 4
  %2071 = add nsw i32 %2070, 1
  store i32 %2071, ptr %9, align 4
  br label %2043, !llvm.loop !52

2072:                                             ; preds = %2043
  store i32 0, ptr %9, align 4
  br label %2073

2073:                                             ; preds = %2091, %2072
  %2074 = load i32, ptr %9, align 4
  %2075 = load ptr, ptr %44, align 8
  %2076 = getelementptr inbounds %struct.Floor1, ptr %2075, i32 0, i32 11
  %2077 = load i32, ptr %2076, align 4
  %2078 = icmp slt i32 %2074, %2077
  br i1 %2078, label %2079, label %2094

2079:                                             ; preds = %2073
  %2080 = load i32, ptr %9, align 4
  %2081 = sext i32 %2080 to i64
  %2082 = getelementptr inbounds [250 x %struct.stbv__floor_ordering], ptr %43, i64 0, i64 %2081
  %2083 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %2082, i32 0, i32 1
  %2084 = load i16, ptr %2083, align 2
  %2085 = trunc i16 %2084 to i8
  %2086 = load ptr, ptr %44, align 8
  %2087 = getelementptr inbounds %struct.Floor1, ptr %2086, i32 0, i32 7
  %2088 = load i32, ptr %9, align 4
  %2089 = sext i32 %2088 to i64
  %2090 = getelementptr inbounds [250 x i8], ptr %2087, i64 0, i64 %2089
  store i8 %2085, ptr %2090, align 1
  br label %2091

2091:                                             ; preds = %2079
  %2092 = load i32, ptr %9, align 4
  %2093 = add nsw i32 %2092, 1
  store i32 %2093, ptr %9, align 4
  br label %2073, !llvm.loop !53

2094:                                             ; preds = %2073
  store i32 2, ptr %9, align 4
  br label %2095

2095:                                             ; preds = %2122, %2094
  %2096 = load i32, ptr %9, align 4
  %2097 = load ptr, ptr %44, align 8
  %2098 = getelementptr inbounds %struct.Floor1, ptr %2097, i32 0, i32 11
  %2099 = load i32, ptr %2098, align 4
  %2100 = icmp slt i32 %2096, %2099
  br i1 %2100, label %2101, label %2125

2101:                                             ; preds = %2095
  store i32 0, ptr %47, align 4
  store i32 0, ptr %48, align 4
  %2102 = load ptr, ptr %44, align 8
  %2103 = getelementptr inbounds %struct.Floor1, ptr %2102, i32 0, i32 6
  %2104 = getelementptr inbounds [250 x i16], ptr %2103, i64 0, i64 0
  %2105 = load i32, ptr %9, align 4
  call void @neighbors(ptr noundef %2104, i32 noundef %2105, ptr noundef %47, ptr noundef %48) #4
  %2106 = load i32, ptr %47, align 4
  %2107 = trunc i32 %2106 to i8
  %2108 = load ptr, ptr %44, align 8
  %2109 = getelementptr inbounds %struct.Floor1, ptr %2108, i32 0, i32 8
  %2110 = load i32, ptr %9, align 4
  %2111 = sext i32 %2110 to i64
  %2112 = getelementptr inbounds [250 x [2 x i8]], ptr %2109, i64 0, i64 %2111
  %2113 = getelementptr inbounds [2 x i8], ptr %2112, i64 0, i64 0
  store i8 %2107, ptr %2113, align 2
  %2114 = load i32, ptr %48, align 4
  %2115 = trunc i32 %2114 to i8
  %2116 = load ptr, ptr %44, align 8
  %2117 = getelementptr inbounds %struct.Floor1, ptr %2116, i32 0, i32 8
  %2118 = load i32, ptr %9, align 4
  %2119 = sext i32 %2118 to i64
  %2120 = getelementptr inbounds [250 x [2 x i8]], ptr %2117, i64 0, i64 %2119
  %2121 = getelementptr inbounds [2 x i8], ptr %2120, i64 0, i64 1
  store i8 %2115, ptr %2121, align 1
  br label %2122

2122:                                             ; preds = %2101
  %2123 = load i32, ptr %9, align 4
  %2124 = add nsw i32 %2123, 1
  store i32 %2124, ptr %9, align 4
  br label %2095, !llvm.loop !54

2125:                                             ; preds = %2095
  %2126 = load ptr, ptr %44, align 8
  %2127 = getelementptr inbounds %struct.Floor1, ptr %2126, i32 0, i32 11
  %2128 = load i32, ptr %2127, align 4
  %2129 = load i32, ptr %14, align 4
  %2130 = icmp sgt i32 %2128, %2129
  br i1 %2130, label %2131, label %2135

2131:                                             ; preds = %2125
  %2132 = load ptr, ptr %44, align 8
  %2133 = getelementptr inbounds %struct.Floor1, ptr %2132, i32 0, i32 11
  %2134 = load i32, ptr %2133, align 4
  store i32 %2134, ptr %14, align 4
  br label %2135

2135:                                             ; preds = %2131, %2125
  br label %2136

2136:                                             ; preds = %2135
  br label %2137

2137:                                             ; preds = %2136
  %2138 = load i32, ptr %8, align 4
  %2139 = add nsw i32 %2138, 1
  store i32 %2139, ptr %8, align 4
  br label %1675, !llvm.loop !55

2140:                                             ; preds = %1675
  %2141 = load ptr, ptr %3, align 8
  %2142 = call i32 @get_bits(ptr noundef %2141, i32 noundef 6) #4
  %2143 = add i32 %2142, 1
  %2144 = load ptr, ptr %3, align 8
  %2145 = getelementptr inbounds %struct.stb_vorbis, ptr %2144, i32 0, i32 32
  store i32 %2143, ptr %2145, align 8
  %2146 = load ptr, ptr %3, align 8
  %2147 = getelementptr inbounds %struct.stb_vorbis, ptr %2146, i32 0, i32 65
  %2148 = load i32, ptr %2147, align 8
  %2149 = icmp slt i32 %2148, 0
  br i1 %2149, label %2150, label %2153

2150:                                             ; preds = %2140
  %2151 = load ptr, ptr %3, align 8
  %2152 = call i32 @error(ptr noundef %2151, i32 noundef 10) #4
  store i32 %2152, ptr %2, align 4
  br label %3281

2153:                                             ; preds = %2140
  %2154 = load ptr, ptr %3, align 8
  %2155 = load ptr, ptr %3, align 8
  %2156 = getelementptr inbounds %struct.stb_vorbis, ptr %2155, i32 0, i32 32
  %2157 = load i32, ptr %2156, align 8
  %2158 = sext i32 %2157 to i64
  %2159 = mul i64 %2158, 32
  %2160 = trunc i64 %2159 to i32
  %2161 = call ptr @setup_malloc(ptr noundef %2154, i32 noundef %2160) #4
  %2162 = load ptr, ptr %3, align 8
  %2163 = getelementptr inbounds %struct.stb_vorbis, ptr %2162, i32 0, i32 34
  store ptr %2161, ptr %2163, align 8
  %2164 = load ptr, ptr %3, align 8
  %2165 = getelementptr inbounds %struct.stb_vorbis, ptr %2164, i32 0, i32 34
  %2166 = load ptr, ptr %2165, align 8
  %2167 = icmp eq ptr %2166, null
  br i1 %2167, label %2168, label %2171

2168:                                             ; preds = %2153
  %2169 = load ptr, ptr %3, align 8
  %2170 = call i32 @error(ptr noundef %2169, i32 noundef 3) #4
  store i32 %2170, ptr %2, align 4
  br label %3281

2171:                                             ; preds = %2153
  %2172 = load i32, ptr %12, align 4
  %2173 = load ptr, ptr %3, align 8
  %2174 = getelementptr inbounds %struct.stb_vorbis, ptr %2173, i32 0, i32 1
  %2175 = load i32, ptr %2174, align 4
  %2176 = mul i32 %2172, %2175
  store i32 %2176, ptr %13, align 4
  %2177 = load ptr, ptr %3, align 8
  %2178 = getelementptr inbounds %struct.stb_vorbis, ptr %2177, i32 0, i32 34
  %2179 = load ptr, ptr %2178, align 8
  %2180 = load ptr, ptr %3, align 8
  %2181 = getelementptr inbounds %struct.stb_vorbis, ptr %2180, i32 0, i32 32
  %2182 = load i32, ptr %2181, align 8
  %2183 = sext i32 %2182 to i64
  %2184 = mul i64 %2183, 32
  %2185 = call ptr @memset(ptr noundef %2179, i32 noundef 0, i64 noundef %2184) #4
  store i32 0, ptr %8, align 4
  br label %2186

2186:                                             ; preds = %2558, %2171
  %2187 = load i32, ptr %8, align 4
  %2188 = load ptr, ptr %3, align 8
  %2189 = getelementptr inbounds %struct.stb_vorbis, ptr %2188, i32 0, i32 32
  %2190 = load i32, ptr %2189, align 8
  %2191 = icmp slt i32 %2187, %2190
  br i1 %2191, label %2192, label %2561

2192:                                             ; preds = %2186
  %2193 = load ptr, ptr %3, align 8
  %2194 = getelementptr inbounds %struct.stb_vorbis, ptr %2193, i32 0, i32 34
  %2195 = load ptr, ptr %2194, align 8
  %2196 = load i32, ptr %8, align 4
  %2197 = sext i32 %2196 to i64
  %2198 = getelementptr inbounds %struct.Residue, ptr %2195, i64 %2197
  store ptr %2198, ptr %50, align 8
  %2199 = load ptr, ptr %3, align 8
  %2200 = call i32 @get_bits(ptr noundef %2199, i32 noundef 16) #4
  %2201 = trunc i32 %2200 to i16
  %2202 = load ptr, ptr %3, align 8
  %2203 = getelementptr inbounds %struct.stb_vorbis, ptr %2202, i32 0, i32 33
  %2204 = load i32, ptr %8, align 4
  %2205 = sext i32 %2204 to i64
  %2206 = getelementptr inbounds [64 x i16], ptr %2203, i64 0, i64 %2205
  store i16 %2201, ptr %2206, align 2
  %2207 = load ptr, ptr %3, align 8
  %2208 = getelementptr inbounds %struct.stb_vorbis, ptr %2207, i32 0, i32 33
  %2209 = load i32, ptr %8, align 4
  %2210 = sext i32 %2209 to i64
  %2211 = getelementptr inbounds [64 x i16], ptr %2208, i64 0, i64 %2210
  %2212 = load i16, ptr %2211, align 2
  %2213 = zext i16 %2212 to i32
  %2214 = icmp sgt i32 %2213, 2
  br i1 %2214, label %2215, label %2218

2215:                                             ; preds = %2192
  %2216 = load ptr, ptr %3, align 8
  %2217 = call i32 @error(ptr noundef %2216, i32 noundef 20) #4
  store i32 %2217, ptr %2, align 4
  br label %3281

2218:                                             ; preds = %2192
  %2219 = load ptr, ptr %3, align 8
  %2220 = call i32 @get_bits(ptr noundef %2219, i32 noundef 24) #4
  %2221 = load ptr, ptr %50, align 8
  %2222 = getelementptr inbounds %struct.Residue, ptr %2221, i32 0, i32 0
  store i32 %2220, ptr %2222, align 8
  %2223 = load ptr, ptr %3, align 8
  %2224 = call i32 @get_bits(ptr noundef %2223, i32 noundef 24) #4
  %2225 = load ptr, ptr %50, align 8
  %2226 = getelementptr inbounds %struct.Residue, ptr %2225, i32 0, i32 1
  store i32 %2224, ptr %2226, align 4
  %2227 = load ptr, ptr %50, align 8
  %2228 = getelementptr inbounds %struct.Residue, ptr %2227, i32 0, i32 1
  %2229 = load i32, ptr %2228, align 4
  %2230 = load ptr, ptr %50, align 8
  %2231 = getelementptr inbounds %struct.Residue, ptr %2230, i32 0, i32 0
  %2232 = load i32, ptr %2231, align 8
  %2233 = icmp ult i32 %2229, %2232
  br i1 %2233, label %2234, label %2237

2234:                                             ; preds = %2218
  %2235 = load ptr, ptr %3, align 8
  %2236 = call i32 @error(ptr noundef %2235, i32 noundef 20) #4
  store i32 %2236, ptr %2, align 4
  br label %3281

2237:                                             ; preds = %2218
  %2238 = load ptr, ptr %50, align 8
  %2239 = getelementptr inbounds %struct.Residue, ptr %2238, i32 0, i32 1
  %2240 = load i32, ptr %2239, align 4
  %2241 = load i32, ptr %13, align 4
  %2242 = icmp ugt i32 %2240, %2241
  br i1 %2242, label %2243, label %2246

2243:                                             ; preds = %2237
  %2244 = load ptr, ptr %3, align 8
  %2245 = call i32 @error(ptr noundef %2244, i32 noundef 20) #4
  store i32 %2245, ptr %2, align 4
  br label %3281

2246:                                             ; preds = %2237
  %2247 = load ptr, ptr %3, align 8
  %2248 = call i32 @get_bits(ptr noundef %2247, i32 noundef 24) #4
  %2249 = add i32 %2248, 1
  %2250 = load ptr, ptr %50, align 8
  %2251 = getelementptr inbounds %struct.Residue, ptr %2250, i32 0, i32 2
  store i32 %2249, ptr %2251, align 8
  %2252 = load ptr, ptr %50, align 8
  %2253 = getelementptr inbounds %struct.Residue, ptr %2252, i32 0, i32 2
  %2254 = load i32, ptr %2253, align 8
  %2255 = load i32, ptr %13, align 4
  %2256 = icmp ugt i32 %2254, %2255
  br i1 %2256, label %2257, label %2260

2257:                                             ; preds = %2246
  %2258 = load ptr, ptr %3, align 8
  %2259 = call i32 @error(ptr noundef %2258, i32 noundef 20) #4
  store i32 %2259, ptr %2, align 4
  br label %3281

2260:                                             ; preds = %2246
  %2261 = load ptr, ptr %3, align 8
  %2262 = call i32 @get_bits(ptr noundef %2261, i32 noundef 6) #4
  %2263 = add i32 %2262, 1
  %2264 = trunc i32 %2263 to i8
  %2265 = load ptr, ptr %50, align 8
  %2266 = getelementptr inbounds %struct.Residue, ptr %2265, i32 0, i32 3
  store i8 %2264, ptr %2266, align 4
  %2267 = load ptr, ptr %3, align 8
  %2268 = call i32 @get_bits(ptr noundef %2267, i32 noundef 8) #4
  %2269 = trunc i32 %2268 to i8
  %2270 = load ptr, ptr %50, align 8
  %2271 = getelementptr inbounds %struct.Residue, ptr %2270, i32 0, i32 4
  store i8 %2269, ptr %2271, align 1
  %2272 = load ptr, ptr %3, align 8
  %2273 = getelementptr inbounds %struct.stb_vorbis, ptr %2272, i32 0, i32 65
  %2274 = load i32, ptr %2273, align 8
  %2275 = icmp slt i32 %2274, 0
  br i1 %2275, label %2276, label %2279

2276:                                             ; preds = %2260
  %2277 = load ptr, ptr %3, align 8
  %2278 = call i32 @error(ptr noundef %2277, i32 noundef 10) #4
  store i32 %2278, ptr %2, align 4
  br label %3281

2279:                                             ; preds = %2260
  %2280 = load ptr, ptr %50, align 8
  %2281 = getelementptr inbounds %struct.Residue, ptr %2280, i32 0, i32 4
  %2282 = load i8, ptr %2281, align 1
  %2283 = zext i8 %2282 to i32
  %2284 = load ptr, ptr %3, align 8
  %2285 = getelementptr inbounds %struct.stb_vorbis, ptr %2284, i32 0, i32 27
  %2286 = load i32, ptr %2285, align 8
  %2287 = icmp sge i32 %2283, %2286
  br i1 %2287, label %2288, label %2291

2288:                                             ; preds = %2279
  %2289 = load ptr, ptr %3, align 8
  %2290 = call i32 @error(ptr noundef %2289, i32 noundef 20) #4
  store i32 %2290, ptr %2, align 4
  br label %3281

2291:                                             ; preds = %2279
  store i32 0, ptr %9, align 4
  br label %2292

2292:                                             ; preds = %2321, %2291
  %2293 = load i32, ptr %9, align 4
  %2294 = load ptr, ptr %50, align 8
  %2295 = getelementptr inbounds %struct.Residue, ptr %2294, i32 0, i32 3
  %2296 = load i8, ptr %2295, align 4
  %2297 = zext i8 %2296 to i32
  %2298 = icmp slt i32 %2293, %2297
  br i1 %2298, label %2299, label %2324

2299:                                             ; preds = %2292
  store i8 0, ptr %51, align 1
  %2300 = load ptr, ptr %3, align 8
  %2301 = call i32 @get_bits(ptr noundef %2300, i32 noundef 3) #4
  %2302 = trunc i32 %2301 to i8
  store i8 %2302, ptr %52, align 1
  %2303 = load ptr, ptr %3, align 8
  %2304 = call i32 @get_bits(ptr noundef %2303, i32 noundef 1) #4
  %2305 = icmp ne i32 %2304, 0
  br i1 %2305, label %2306, label %2310

2306:                                             ; preds = %2299
  %2307 = load ptr, ptr %3, align 8
  %2308 = call i32 @get_bits(ptr noundef %2307, i32 noundef 5) #4
  %2309 = trunc i32 %2308 to i8
  store i8 %2309, ptr %51, align 1
  br label %2310

2310:                                             ; preds = %2306, %2299
  %2311 = load i8, ptr %51, align 1
  %2312 = zext i8 %2311 to i32
  %2313 = mul nsw i32 %2312, 8
  %2314 = load i8, ptr %52, align 1
  %2315 = zext i8 %2314 to i32
  %2316 = add nsw i32 %2313, %2315
  %2317 = trunc i32 %2316 to i8
  %2318 = load i32, ptr %9, align 4
  %2319 = sext i32 %2318 to i64
  %2320 = getelementptr inbounds [64 x i8], ptr %49, i64 0, i64 %2319
  store i8 %2317, ptr %2320, align 1
  br label %2321

2321:                                             ; preds = %2310
  %2322 = load i32, ptr %9, align 4
  %2323 = add nsw i32 %2322, 1
  store i32 %2323, ptr %9, align 4
  br label %2292, !llvm.loop !56

2324:                                             ; preds = %2292
  %2325 = load ptr, ptr %3, align 8
  %2326 = getelementptr inbounds %struct.stb_vorbis, ptr %2325, i32 0, i32 65
  %2327 = load i32, ptr %2326, align 8
  %2328 = icmp slt i32 %2327, 0
  br i1 %2328, label %2329, label %2332

2329:                                             ; preds = %2324
  %2330 = load ptr, ptr %3, align 8
  %2331 = call i32 @error(ptr noundef %2330, i32 noundef 10) #4
  store i32 %2331, ptr %2, align 4
  br label %3281

2332:                                             ; preds = %2324
  %2333 = load ptr, ptr %3, align 8
  %2334 = load ptr, ptr %50, align 8
  %2335 = getelementptr inbounds %struct.Residue, ptr %2334, i32 0, i32 3
  %2336 = load i8, ptr %2335, align 4
  %2337 = zext i8 %2336 to i64
  %2338 = mul i64 16, %2337
  %2339 = trunc i64 %2338 to i32
  %2340 = call ptr @setup_malloc(ptr noundef %2333, i32 noundef %2339) #4
  %2341 = load ptr, ptr %50, align 8
  %2342 = getelementptr inbounds %struct.Residue, ptr %2341, i32 0, i32 6
  store ptr %2340, ptr %2342, align 8
  %2343 = load ptr, ptr %50, align 8
  %2344 = getelementptr inbounds %struct.Residue, ptr %2343, i32 0, i32 6
  %2345 = load ptr, ptr %2344, align 8
  %2346 = icmp eq ptr %2345, null
  br i1 %2346, label %2347, label %2350

2347:                                             ; preds = %2332
  %2348 = load ptr, ptr %3, align 8
  %2349 = call i32 @error(ptr noundef %2348, i32 noundef 3) #4
  store i32 %2349, ptr %2, align 4
  br label %3281

2350:                                             ; preds = %2332
  store i32 0, ptr %9, align 4
  br label %2351

2351:                                             ; preds = %2427, %2350
  %2352 = load i32, ptr %9, align 4
  %2353 = load ptr, ptr %50, align 8
  %2354 = getelementptr inbounds %struct.Residue, ptr %2353, i32 0, i32 3
  %2355 = load i8, ptr %2354, align 4
  %2356 = zext i8 %2355 to i32
  %2357 = icmp slt i32 %2352, %2356
  br i1 %2357, label %2358, label %2430

2358:                                             ; preds = %2351
  store i32 0, ptr %10, align 4
  br label %2359

2359:                                             ; preds = %2423, %2358
  %2360 = load i32, ptr %10, align 4
  %2361 = icmp slt i32 %2360, 8
  br i1 %2361, label %2362, label %2426

2362:                                             ; preds = %2359
  %2363 = load i32, ptr %9, align 4
  %2364 = sext i32 %2363 to i64
  %2365 = getelementptr inbounds [64 x i8], ptr %49, i64 0, i64 %2364
  %2366 = load i8, ptr %2365, align 1
  %2367 = zext i8 %2366 to i32
  %2368 = load i32, ptr %10, align 4
  %2369 = shl i32 1, %2368
  %2370 = and i32 %2367, %2369
  %2371 = icmp ne i32 %2370, 0
  br i1 %2371, label %2372, label %2412

2372:                                             ; preds = %2362
  %2373 = load ptr, ptr %3, align 8
  %2374 = call i32 @get_bits(ptr noundef %2373, i32 noundef 8) #4
  %2375 = trunc i32 %2374 to i16
  %2376 = load ptr, ptr %50, align 8
  %2377 = getelementptr inbounds %struct.Residue, ptr %2376, i32 0, i32 6
  %2378 = load ptr, ptr %2377, align 8
  %2379 = load i32, ptr %9, align 4
  %2380 = sext i32 %2379 to i64
  %2381 = getelementptr inbounds [8 x i16], ptr %2378, i64 %2380
  %2382 = load i32, ptr %10, align 4
  %2383 = sext i32 %2382 to i64
  %2384 = getelementptr inbounds [8 x i16], ptr %2381, i64 0, i64 %2383
  store i16 %2375, ptr %2384, align 2
  %2385 = load ptr, ptr %3, align 8
  %2386 = getelementptr inbounds %struct.stb_vorbis, ptr %2385, i32 0, i32 65
  %2387 = load i32, ptr %2386, align 8
  %2388 = icmp slt i32 %2387, 0
  br i1 %2388, label %2389, label %2392

2389:                                             ; preds = %2372
  %2390 = load ptr, ptr %3, align 8
  %2391 = call i32 @error(ptr noundef %2390, i32 noundef 10) #4
  store i32 %2391, ptr %2, align 4
  br label %3281

2392:                                             ; preds = %2372
  %2393 = load ptr, ptr %50, align 8
  %2394 = getelementptr inbounds %struct.Residue, ptr %2393, i32 0, i32 6
  %2395 = load ptr, ptr %2394, align 8
  %2396 = load i32, ptr %9, align 4
  %2397 = sext i32 %2396 to i64
  %2398 = getelementptr inbounds [8 x i16], ptr %2395, i64 %2397
  %2399 = load i32, ptr %10, align 4
  %2400 = sext i32 %2399 to i64
  %2401 = getelementptr inbounds [8 x i16], ptr %2398, i64 0, i64 %2400
  %2402 = load i16, ptr %2401, align 2
  %2403 = sext i16 %2402 to i32
  %2404 = load ptr, ptr %3, align 8
  %2405 = getelementptr inbounds %struct.stb_vorbis, ptr %2404, i32 0, i32 27
  %2406 = load i32, ptr %2405, align 8
  %2407 = icmp sge i32 %2403, %2406
  br i1 %2407, label %2408, label %2411

2408:                                             ; preds = %2392
  %2409 = load ptr, ptr %3, align 8
  %2410 = call i32 @error(ptr noundef %2409, i32 noundef 20) #4
  store i32 %2410, ptr %2, align 4
  br label %3281

2411:                                             ; preds = %2392
  br label %2422

2412:                                             ; preds = %2362
  %2413 = load ptr, ptr %50, align 8
  %2414 = getelementptr inbounds %struct.Residue, ptr %2413, i32 0, i32 6
  %2415 = load ptr, ptr %2414, align 8
  %2416 = load i32, ptr %9, align 4
  %2417 = sext i32 %2416 to i64
  %2418 = getelementptr inbounds [8 x i16], ptr %2415, i64 %2417
  %2419 = load i32, ptr %10, align 4
  %2420 = sext i32 %2419 to i64
  %2421 = getelementptr inbounds [8 x i16], ptr %2418, i64 0, i64 %2420
  store i16 -1, ptr %2421, align 2
  br label %2422

2422:                                             ; preds = %2412, %2411
  br label %2423

2423:                                             ; preds = %2422
  %2424 = load i32, ptr %10, align 4
  %2425 = add nsw i32 %2424, 1
  store i32 %2425, ptr %10, align 4
  br label %2359, !llvm.loop !57

2426:                                             ; preds = %2359
  br label %2427

2427:                                             ; preds = %2426
  %2428 = load i32, ptr %9, align 4
  %2429 = add nsw i32 %2428, 1
  store i32 %2429, ptr %9, align 4
  br label %2351, !llvm.loop !58

2430:                                             ; preds = %2351
  %2431 = load ptr, ptr %3, align 8
  %2432 = load ptr, ptr %3, align 8
  %2433 = getelementptr inbounds %struct.stb_vorbis, ptr %2432, i32 0, i32 28
  %2434 = load ptr, ptr %2433, align 8
  %2435 = load ptr, ptr %50, align 8
  %2436 = getelementptr inbounds %struct.Residue, ptr %2435, i32 0, i32 4
  %2437 = load i8, ptr %2436, align 1
  %2438 = zext i8 %2437 to i64
  %2439 = getelementptr inbounds %struct.Codebook, ptr %2434, i64 %2438
  %2440 = getelementptr inbounds %struct.Codebook, ptr %2439, i32 0, i32 1
  %2441 = load i32, ptr %2440, align 4
  %2442 = sext i32 %2441 to i64
  %2443 = mul i64 8, %2442
  %2444 = trunc i64 %2443 to i32
  %2445 = call ptr @setup_malloc(ptr noundef %2431, i32 noundef %2444) #4
  %2446 = load ptr, ptr %50, align 8
  %2447 = getelementptr inbounds %struct.Residue, ptr %2446, i32 0, i32 5
  store ptr %2445, ptr %2447, align 8
  %2448 = load ptr, ptr %50, align 8
  %2449 = getelementptr inbounds %struct.Residue, ptr %2448, i32 0, i32 5
  %2450 = load ptr, ptr %2449, align 8
  %2451 = icmp ne ptr %2450, null
  br i1 %2451, label %2455, label %2452

2452:                                             ; preds = %2430
  %2453 = load ptr, ptr %3, align 8
  %2454 = call i32 @error(ptr noundef %2453, i32 noundef 3) #4
  store i32 %2454, ptr %2, align 4
  br label %3281

2455:                                             ; preds = %2430
  %2456 = load ptr, ptr %50, align 8
  %2457 = getelementptr inbounds %struct.Residue, ptr %2456, i32 0, i32 5
  %2458 = load ptr, ptr %2457, align 8
  %2459 = load ptr, ptr %3, align 8
  %2460 = getelementptr inbounds %struct.stb_vorbis, ptr %2459, i32 0, i32 28
  %2461 = load ptr, ptr %2460, align 8
  %2462 = load ptr, ptr %50, align 8
  %2463 = getelementptr inbounds %struct.Residue, ptr %2462, i32 0, i32 4
  %2464 = load i8, ptr %2463, align 1
  %2465 = zext i8 %2464 to i64
  %2466 = getelementptr inbounds %struct.Codebook, ptr %2461, i64 %2465
  %2467 = getelementptr inbounds %struct.Codebook, ptr %2466, i32 0, i32 1
  %2468 = load i32, ptr %2467, align 4
  %2469 = sext i32 %2468 to i64
  %2470 = mul i64 8, %2469
  %2471 = call ptr @memset(ptr noundef %2458, i32 noundef 0, i64 noundef %2470) #4
  store i32 0, ptr %9, align 4
  br label %2472

2472:                                             ; preds = %2554, %2455
  %2473 = load i32, ptr %9, align 4
  %2474 = load ptr, ptr %3, align 8
  %2475 = getelementptr inbounds %struct.stb_vorbis, ptr %2474, i32 0, i32 28
  %2476 = load ptr, ptr %2475, align 8
  %2477 = load ptr, ptr %50, align 8
  %2478 = getelementptr inbounds %struct.Residue, ptr %2477, i32 0, i32 4
  %2479 = load i8, ptr %2478, align 1
  %2480 = zext i8 %2479 to i64
  %2481 = getelementptr inbounds %struct.Codebook, ptr %2476, i64 %2480
  %2482 = getelementptr inbounds %struct.Codebook, ptr %2481, i32 0, i32 1
  %2483 = load i32, ptr %2482, align 4
  %2484 = icmp slt i32 %2473, %2483
  br i1 %2484, label %2485, label %2557

2485:                                             ; preds = %2472
  %2486 = load ptr, ptr %3, align 8
  %2487 = getelementptr inbounds %struct.stb_vorbis, ptr %2486, i32 0, i32 28
  %2488 = load ptr, ptr %2487, align 8
  %2489 = load ptr, ptr %50, align 8
  %2490 = getelementptr inbounds %struct.Residue, ptr %2489, i32 0, i32 4
  %2491 = load i8, ptr %2490, align 1
  %2492 = zext i8 %2491 to i64
  %2493 = getelementptr inbounds %struct.Codebook, ptr %2488, i64 %2492
  %2494 = getelementptr inbounds %struct.Codebook, ptr %2493, i32 0, i32 0
  %2495 = load i32, ptr %2494, align 8
  store i32 %2495, ptr %53, align 4
  %2496 = load i32, ptr %9, align 4
  store i32 %2496, ptr %54, align 4
  %2497 = load ptr, ptr %3, align 8
  %2498 = load i32, ptr %53, align 4
  %2499 = sext i32 %2498 to i64
  %2500 = mul i64 1, %2499
  %2501 = trunc i64 %2500 to i32
  %2502 = call ptr @setup_malloc(ptr noundef %2497, i32 noundef %2501) #4
  %2503 = load ptr, ptr %50, align 8
  %2504 = getelementptr inbounds %struct.Residue, ptr %2503, i32 0, i32 5
  %2505 = load ptr, ptr %2504, align 8
  %2506 = load i32, ptr %9, align 4
  %2507 = sext i32 %2506 to i64
  %2508 = getelementptr inbounds ptr, ptr %2505, i64 %2507
  store ptr %2502, ptr %2508, align 8
  %2509 = load ptr, ptr %50, align 8
  %2510 = getelementptr inbounds %struct.Residue, ptr %2509, i32 0, i32 5
  %2511 = load ptr, ptr %2510, align 8
  %2512 = load i32, ptr %9, align 4
  %2513 = sext i32 %2512 to i64
  %2514 = getelementptr inbounds ptr, ptr %2511, i64 %2513
  %2515 = load ptr, ptr %2514, align 8
  %2516 = icmp eq ptr %2515, null
  br i1 %2516, label %2517, label %2520

2517:                                             ; preds = %2485
  %2518 = load ptr, ptr %3, align 8
  %2519 = call i32 @error(ptr noundef %2518, i32 noundef 3) #4
  store i32 %2519, ptr %2, align 4
  br label %3281

2520:                                             ; preds = %2485
  %2521 = load i32, ptr %53, align 4
  %2522 = sub nsw i32 %2521, 1
  store i32 %2522, ptr %10, align 4
  br label %2523

2523:                                             ; preds = %2550, %2520
  %2524 = load i32, ptr %10, align 4
  %2525 = icmp sge i32 %2524, 0
  br i1 %2525, label %2526, label %2553

2526:                                             ; preds = %2523
  %2527 = load i32, ptr %54, align 4
  %2528 = load ptr, ptr %50, align 8
  %2529 = getelementptr inbounds %struct.Residue, ptr %2528, i32 0, i32 3
  %2530 = load i8, ptr %2529, align 4
  %2531 = zext i8 %2530 to i32
  %2532 = srem i32 %2527, %2531
  %2533 = trunc i32 %2532 to i8
  %2534 = load ptr, ptr %50, align 8
  %2535 = getelementptr inbounds %struct.Residue, ptr %2534, i32 0, i32 5
  %2536 = load ptr, ptr %2535, align 8
  %2537 = load i32, ptr %9, align 4
  %2538 = sext i32 %2537 to i64
  %2539 = getelementptr inbounds ptr, ptr %2536, i64 %2538
  %2540 = load ptr, ptr %2539, align 8
  %2541 = load i32, ptr %10, align 4
  %2542 = sext i32 %2541 to i64
  %2543 = getelementptr inbounds i8, ptr %2540, i64 %2542
  store i8 %2533, ptr %2543, align 1
  %2544 = load ptr, ptr %50, align 8
  %2545 = getelementptr inbounds %struct.Residue, ptr %2544, i32 0, i32 3
  %2546 = load i8, ptr %2545, align 4
  %2547 = zext i8 %2546 to i32
  %2548 = load i32, ptr %54, align 4
  %2549 = sdiv i32 %2548, %2547
  store i32 %2549, ptr %54, align 4
  br label %2550

2550:                                             ; preds = %2526
  %2551 = load i32, ptr %10, align 4
  %2552 = add nsw i32 %2551, -1
  store i32 %2552, ptr %10, align 4
  br label %2523, !llvm.loop !59

2553:                                             ; preds = %2523
  br label %2554

2554:                                             ; preds = %2553
  %2555 = load i32, ptr %9, align 4
  %2556 = add nsw i32 %2555, 1
  store i32 %2556, ptr %9, align 4
  br label %2472, !llvm.loop !60

2557:                                             ; preds = %2472
  br label %2558

2558:                                             ; preds = %2557
  %2559 = load i32, ptr %8, align 4
  %2560 = add nsw i32 %2559, 1
  store i32 %2560, ptr %8, align 4
  br label %2186, !llvm.loop !61

2561:                                             ; preds = %2186
  %2562 = load ptr, ptr %3, align 8
  %2563 = call i32 @get_bits(ptr noundef %2562, i32 noundef 6) #4
  %2564 = add i32 %2563, 1
  %2565 = load ptr, ptr %3, align 8
  %2566 = getelementptr inbounds %struct.stb_vorbis, ptr %2565, i32 0, i32 35
  store i32 %2564, ptr %2566, align 8
  %2567 = load ptr, ptr %3, align 8
  %2568 = getelementptr inbounds %struct.stb_vorbis, ptr %2567, i32 0, i32 65
  %2569 = load i32, ptr %2568, align 8
  %2570 = icmp slt i32 %2569, 0
  br i1 %2570, label %2571, label %2574

2571:                                             ; preds = %2561
  %2572 = load ptr, ptr %3, align 8
  %2573 = call i32 @error(ptr noundef %2572, i32 noundef 10) #4
  store i32 %2573, ptr %2, align 4
  br label %3281

2574:                                             ; preds = %2561
  %2575 = load ptr, ptr %3, align 8
  %2576 = load ptr, ptr %3, align 8
  %2577 = getelementptr inbounds %struct.stb_vorbis, ptr %2576, i32 0, i32 35
  %2578 = load i32, ptr %2577, align 8
  %2579 = sext i32 %2578 to i64
  %2580 = mul i64 %2579, 48
  %2581 = trunc i64 %2580 to i32
  %2582 = call ptr @setup_malloc(ptr noundef %2575, i32 noundef %2581) #4
  %2583 = load ptr, ptr %3, align 8
  %2584 = getelementptr inbounds %struct.stb_vorbis, ptr %2583, i32 0, i32 36
  store ptr %2582, ptr %2584, align 8
  %2585 = load ptr, ptr %3, align 8
  %2586 = getelementptr inbounds %struct.stb_vorbis, ptr %2585, i32 0, i32 36
  %2587 = load ptr, ptr %2586, align 8
  %2588 = icmp eq ptr %2587, null
  br i1 %2588, label %2589, label %2592

2589:                                             ; preds = %2574
  %2590 = load ptr, ptr %3, align 8
  %2591 = call i32 @error(ptr noundef %2590, i32 noundef 3) #4
  store i32 %2591, ptr %2, align 4
  br label %3281

2592:                                             ; preds = %2574
  %2593 = load ptr, ptr %3, align 8
  %2594 = getelementptr inbounds %struct.stb_vorbis, ptr %2593, i32 0, i32 36
  %2595 = load ptr, ptr %2594, align 8
  %2596 = load ptr, ptr %3, align 8
  %2597 = getelementptr inbounds %struct.stb_vorbis, ptr %2596, i32 0, i32 35
  %2598 = load i32, ptr %2597, align 8
  %2599 = sext i32 %2598 to i64
  %2600 = mul i64 %2599, 48
  %2601 = call ptr @memset(ptr noundef %2595, i32 noundef 0, i64 noundef %2600) #4
  store i32 0, ptr %8, align 4
  br label %2602

2602:                                             ; preds = %2932, %2592
  %2603 = load i32, ptr %8, align 4
  %2604 = load ptr, ptr %3, align 8
  %2605 = getelementptr inbounds %struct.stb_vorbis, ptr %2604, i32 0, i32 35
  %2606 = load i32, ptr %2605, align 8
  %2607 = icmp slt i32 %2603, %2606
  br i1 %2607, label %2608, label %2935

2608:                                             ; preds = %2602
  %2609 = load ptr, ptr %3, align 8
  %2610 = getelementptr inbounds %struct.stb_vorbis, ptr %2609, i32 0, i32 36
  %2611 = load ptr, ptr %2610, align 8
  %2612 = load i32, ptr %8, align 4
  %2613 = sext i32 %2612 to i64
  %2614 = getelementptr inbounds %struct.Mapping, ptr %2611, i64 %2613
  store ptr %2614, ptr %55, align 8
  %2615 = load ptr, ptr %3, align 8
  %2616 = call i32 @get_bits(ptr noundef %2615, i32 noundef 16) #4
  store i32 %2616, ptr %56, align 4
  %2617 = load i32, ptr %56, align 4
  %2618 = icmp ne i32 %2617, 0
  br i1 %2618, label %2619, label %2622

2619:                                             ; preds = %2608
  %2620 = load ptr, ptr %3, align 8
  %2621 = call i32 @error(ptr noundef %2620, i32 noundef 20) #4
  store i32 %2621, ptr %2, align 4
  br label %3281

2622:                                             ; preds = %2608
  %2623 = load ptr, ptr %3, align 8
  %2624 = load ptr, ptr %3, align 8
  %2625 = getelementptr inbounds %struct.stb_vorbis, ptr %2624, i32 0, i32 1
  %2626 = load i32, ptr %2625, align 4
  %2627 = sext i32 %2626 to i64
  %2628 = mul i64 %2627, 3
  %2629 = trunc i64 %2628 to i32
  %2630 = call ptr @setup_malloc(ptr noundef %2623, i32 noundef %2629) #4
  %2631 = load ptr, ptr %55, align 8
  %2632 = getelementptr inbounds %struct.Mapping, ptr %2631, i32 0, i32 0
  store ptr %2630, ptr %2632, align 8
  %2633 = load ptr, ptr %55, align 8
  %2634 = getelementptr inbounds %struct.Mapping, ptr %2633, i32 0, i32 0
  %2635 = load ptr, ptr %2634, align 8
  %2636 = icmp eq ptr %2635, null
  br i1 %2636, label %2637, label %2640

2637:                                             ; preds = %2622
  %2638 = load ptr, ptr %3, align 8
  %2639 = call i32 @error(ptr noundef %2638, i32 noundef 3) #4
  store i32 %2639, ptr %2, align 4
  br label %3281

2640:                                             ; preds = %2622
  %2641 = load ptr, ptr %3, align 8
  %2642 = call i32 @get_bits(ptr noundef %2641, i32 noundef 1) #4
  %2643 = icmp ne i32 %2642, 0
  br i1 %2643, label %2644, label %2651

2644:                                             ; preds = %2640
  %2645 = load ptr, ptr %3, align 8
  %2646 = call i32 @get_bits(ptr noundef %2645, i32 noundef 4) #4
  %2647 = add i32 %2646, 1
  %2648 = trunc i32 %2647 to i8
  %2649 = load ptr, ptr %55, align 8
  %2650 = getelementptr inbounds %struct.Mapping, ptr %2649, i32 0, i32 2
  store i8 %2648, ptr %2650, align 2
  br label %2654

2651:                                             ; preds = %2640
  %2652 = load ptr, ptr %55, align 8
  %2653 = getelementptr inbounds %struct.Mapping, ptr %2652, i32 0, i32 2
  store i8 1, ptr %2653, align 2
  br label %2654

2654:                                             ; preds = %2651, %2644
  %2655 = load ptr, ptr %55, align 8
  %2656 = getelementptr inbounds %struct.Mapping, ptr %2655, i32 0, i32 2
  %2657 = load i8, ptr %2656, align 2
  %2658 = zext i8 %2657 to i32
  %2659 = load i32, ptr %11, align 4
  %2660 = icmp sgt i32 %2658, %2659
  br i1 %2660, label %2661, label %2666

2661:                                             ; preds = %2654
  %2662 = load ptr, ptr %55, align 8
  %2663 = getelementptr inbounds %struct.Mapping, ptr %2662, i32 0, i32 2
  %2664 = load i8, ptr %2663, align 2
  %2665 = zext i8 %2664 to i32
  store i32 %2665, ptr %11, align 4
  br label %2666

2666:                                             ; preds = %2661, %2654
  %2667 = load ptr, ptr %3, align 8
  %2668 = call i32 @get_bits(ptr noundef %2667, i32 noundef 1) #4
  %2669 = icmp ne i32 %2668, 0
  br i1 %2669, label %2670, label %2796

2670:                                             ; preds = %2666
  %2671 = load ptr, ptr %3, align 8
  %2672 = call i32 @get_bits(ptr noundef %2671, i32 noundef 8) #4
  %2673 = add i32 %2672, 1
  %2674 = trunc i32 %2673 to i16
  %2675 = load ptr, ptr %55, align 8
  %2676 = getelementptr inbounds %struct.Mapping, ptr %2675, i32 0, i32 1
  store i16 %2674, ptr %2676, align 8
  %2677 = load ptr, ptr %55, align 8
  %2678 = getelementptr inbounds %struct.Mapping, ptr %2677, i32 0, i32 1
  %2679 = load i16, ptr %2678, align 8
  %2680 = zext i16 %2679 to i32
  %2681 = load ptr, ptr %3, align 8
  %2682 = getelementptr inbounds %struct.stb_vorbis, ptr %2681, i32 0, i32 1
  %2683 = load i32, ptr %2682, align 4
  %2684 = icmp sgt i32 %2680, %2683
  br i1 %2684, label %2685, label %2688

2685:                                             ; preds = %2670
  %2686 = load ptr, ptr %3, align 8
  %2687 = call i32 @error(ptr noundef %2686, i32 noundef 20) #4
  store i32 %2687, ptr %2, align 4
  br label %3281

2688:                                             ; preds = %2670
  store i32 0, ptr %10, align 4
  br label %2689

2689:                                             ; preds = %2792, %2688
  %2690 = load i32, ptr %10, align 4
  %2691 = load ptr, ptr %55, align 8
  %2692 = getelementptr inbounds %struct.Mapping, ptr %2691, i32 0, i32 1
  %2693 = load i16, ptr %2692, align 8
  %2694 = zext i16 %2693 to i32
  %2695 = icmp slt i32 %2690, %2694
  br i1 %2695, label %2696, label %2795

2696:                                             ; preds = %2689
  %2697 = load ptr, ptr %3, align 8
  %2698 = load ptr, ptr %3, align 8
  %2699 = getelementptr inbounds %struct.stb_vorbis, ptr %2698, i32 0, i32 1
  %2700 = load i32, ptr %2699, align 4
  %2701 = sub nsw i32 %2700, 1
  %2702 = call i32 @ilog(i32 noundef %2701) #4
  %2703 = call i32 @get_bits(ptr noundef %2697, i32 noundef %2702) #4
  %2704 = trunc i32 %2703 to i8
  %2705 = load ptr, ptr %55, align 8
  %2706 = getelementptr inbounds %struct.Mapping, ptr %2705, i32 0, i32 0
  %2707 = load ptr, ptr %2706, align 8
  %2708 = load i32, ptr %10, align 4
  %2709 = sext i32 %2708 to i64
  %2710 = getelementptr inbounds %struct.MappingChannel, ptr %2707, i64 %2709
  %2711 = getelementptr inbounds %struct.MappingChannel, ptr %2710, i32 0, i32 0
  store i8 %2704, ptr %2711, align 1
  %2712 = load ptr, ptr %3, align 8
  %2713 = load ptr, ptr %3, align 8
  %2714 = getelementptr inbounds %struct.stb_vorbis, ptr %2713, i32 0, i32 1
  %2715 = load i32, ptr %2714, align 4
  %2716 = sub nsw i32 %2715, 1
  %2717 = call i32 @ilog(i32 noundef %2716) #4
  %2718 = call i32 @get_bits(ptr noundef %2712, i32 noundef %2717) #4
  %2719 = trunc i32 %2718 to i8
  %2720 = load ptr, ptr %55, align 8
  %2721 = getelementptr inbounds %struct.Mapping, ptr %2720, i32 0, i32 0
  %2722 = load ptr, ptr %2721, align 8
  %2723 = load i32, ptr %10, align 4
  %2724 = sext i32 %2723 to i64
  %2725 = getelementptr inbounds %struct.MappingChannel, ptr %2722, i64 %2724
  %2726 = getelementptr inbounds %struct.MappingChannel, ptr %2725, i32 0, i32 1
  store i8 %2719, ptr %2726, align 1
  %2727 = load ptr, ptr %3, align 8
  %2728 = getelementptr inbounds %struct.stb_vorbis, ptr %2727, i32 0, i32 65
  %2729 = load i32, ptr %2728, align 8
  %2730 = icmp slt i32 %2729, 0
  br i1 %2730, label %2731, label %2734

2731:                                             ; preds = %2696
  %2732 = load ptr, ptr %3, align 8
  %2733 = call i32 @error(ptr noundef %2732, i32 noundef 10) #4
  store i32 %2733, ptr %2, align 4
  br label %3281

2734:                                             ; preds = %2696
  %2735 = load ptr, ptr %55, align 8
  %2736 = getelementptr inbounds %struct.Mapping, ptr %2735, i32 0, i32 0
  %2737 = load ptr, ptr %2736, align 8
  %2738 = load i32, ptr %10, align 4
  %2739 = sext i32 %2738 to i64
  %2740 = getelementptr inbounds %struct.MappingChannel, ptr %2737, i64 %2739
  %2741 = getelementptr inbounds %struct.MappingChannel, ptr %2740, i32 0, i32 0
  %2742 = load i8, ptr %2741, align 1
  %2743 = zext i8 %2742 to i32
  %2744 = load ptr, ptr %3, align 8
  %2745 = getelementptr inbounds %struct.stb_vorbis, ptr %2744, i32 0, i32 1
  %2746 = load i32, ptr %2745, align 4
  %2747 = icmp sge i32 %2743, %2746
  br i1 %2747, label %2748, label %2751

2748:                                             ; preds = %2734
  %2749 = load ptr, ptr %3, align 8
  %2750 = call i32 @error(ptr noundef %2749, i32 noundef 20) #4
  store i32 %2750, ptr %2, align 4
  br label %3281

2751:                                             ; preds = %2734
  %2752 = load ptr, ptr %55, align 8
  %2753 = getelementptr inbounds %struct.Mapping, ptr %2752, i32 0, i32 0
  %2754 = load ptr, ptr %2753, align 8
  %2755 = load i32, ptr %10, align 4
  %2756 = sext i32 %2755 to i64
  %2757 = getelementptr inbounds %struct.MappingChannel, ptr %2754, i64 %2756
  %2758 = getelementptr inbounds %struct.MappingChannel, ptr %2757, i32 0, i32 1
  %2759 = load i8, ptr %2758, align 1
  %2760 = zext i8 %2759 to i32
  %2761 = load ptr, ptr %3, align 8
  %2762 = getelementptr inbounds %struct.stb_vorbis, ptr %2761, i32 0, i32 1
  %2763 = load i32, ptr %2762, align 4
  %2764 = icmp sge i32 %2760, %2763
  br i1 %2764, label %2765, label %2768

2765:                                             ; preds = %2751
  %2766 = load ptr, ptr %3, align 8
  %2767 = call i32 @error(ptr noundef %2766, i32 noundef 20) #4
  store i32 %2767, ptr %2, align 4
  br label %3281

2768:                                             ; preds = %2751
  %2769 = load ptr, ptr %55, align 8
  %2770 = getelementptr inbounds %struct.Mapping, ptr %2769, i32 0, i32 0
  %2771 = load ptr, ptr %2770, align 8
  %2772 = load i32, ptr %10, align 4
  %2773 = sext i32 %2772 to i64
  %2774 = getelementptr inbounds %struct.MappingChannel, ptr %2771, i64 %2773
  %2775 = getelementptr inbounds %struct.MappingChannel, ptr %2774, i32 0, i32 0
  %2776 = load i8, ptr %2775, align 1
  %2777 = zext i8 %2776 to i32
  %2778 = load ptr, ptr %55, align 8
  %2779 = getelementptr inbounds %struct.Mapping, ptr %2778, i32 0, i32 0
  %2780 = load ptr, ptr %2779, align 8
  %2781 = load i32, ptr %10, align 4
  %2782 = sext i32 %2781 to i64
  %2783 = getelementptr inbounds %struct.MappingChannel, ptr %2780, i64 %2782
  %2784 = getelementptr inbounds %struct.MappingChannel, ptr %2783, i32 0, i32 1
  %2785 = load i8, ptr %2784, align 1
  %2786 = zext i8 %2785 to i32
  %2787 = icmp eq i32 %2777, %2786
  br i1 %2787, label %2788, label %2791

2788:                                             ; preds = %2768
  %2789 = load ptr, ptr %3, align 8
  %2790 = call i32 @error(ptr noundef %2789, i32 noundef 20) #4
  store i32 %2790, ptr %2, align 4
  br label %3281

2791:                                             ; preds = %2768
  br label %2792

2792:                                             ; preds = %2791
  %2793 = load i32, ptr %10, align 4
  %2794 = add nsw i32 %2793, 1
  store i32 %2794, ptr %10, align 4
  br label %2689, !llvm.loop !62

2795:                                             ; preds = %2689
  br label %2799

2796:                                             ; preds = %2666
  %2797 = load ptr, ptr %55, align 8
  %2798 = getelementptr inbounds %struct.Mapping, ptr %2797, i32 0, i32 1
  store i16 0, ptr %2798, align 8
  br label %2799

2799:                                             ; preds = %2796, %2795
  %2800 = load ptr, ptr %3, align 8
  %2801 = call i32 @get_bits(ptr noundef %2800, i32 noundef 2) #4
  %2802 = icmp ne i32 %2801, 0
  br i1 %2802, label %2803, label %2806

2803:                                             ; preds = %2799
  %2804 = load ptr, ptr %3, align 8
  %2805 = call i32 @error(ptr noundef %2804, i32 noundef 20) #4
  store i32 %2805, ptr %2, align 4
  br label %3281

2806:                                             ; preds = %2799
  %2807 = load ptr, ptr %55, align 8
  %2808 = getelementptr inbounds %struct.Mapping, ptr %2807, i32 0, i32 2
  %2809 = load i8, ptr %2808, align 2
  %2810 = zext i8 %2809 to i32
  %2811 = icmp sgt i32 %2810, 1
  br i1 %2811, label %2812, label %2852

2812:                                             ; preds = %2806
  store i32 0, ptr %9, align 4
  br label %2813

2813:                                             ; preds = %2848, %2812
  %2814 = load i32, ptr %9, align 4
  %2815 = load ptr, ptr %3, align 8
  %2816 = getelementptr inbounds %struct.stb_vorbis, ptr %2815, i32 0, i32 1
  %2817 = load i32, ptr %2816, align 4
  %2818 = icmp slt i32 %2814, %2817
  br i1 %2818, label %2819, label %2851

2819:                                             ; preds = %2813
  %2820 = load ptr, ptr %3, align 8
  %2821 = call i32 @get_bits(ptr noundef %2820, i32 noundef 4) #4
  %2822 = trunc i32 %2821 to i8
  %2823 = load ptr, ptr %55, align 8
  %2824 = getelementptr inbounds %struct.Mapping, ptr %2823, i32 0, i32 0
  %2825 = load ptr, ptr %2824, align 8
  %2826 = load i32, ptr %9, align 4
  %2827 = sext i32 %2826 to i64
  %2828 = getelementptr inbounds %struct.MappingChannel, ptr %2825, i64 %2827
  %2829 = getelementptr inbounds %struct.MappingChannel, ptr %2828, i32 0, i32 2
  store i8 %2822, ptr %2829, align 1
  %2830 = load ptr, ptr %55, align 8
  %2831 = getelementptr inbounds %struct.Mapping, ptr %2830, i32 0, i32 0
  %2832 = load ptr, ptr %2831, align 8
  %2833 = load i32, ptr %9, align 4
  %2834 = sext i32 %2833 to i64
  %2835 = getelementptr inbounds %struct.MappingChannel, ptr %2832, i64 %2834
  %2836 = getelementptr inbounds %struct.MappingChannel, ptr %2835, i32 0, i32 2
  %2837 = load i8, ptr %2836, align 1
  %2838 = zext i8 %2837 to i32
  %2839 = load ptr, ptr %55, align 8
  %2840 = getelementptr inbounds %struct.Mapping, ptr %2839, i32 0, i32 2
  %2841 = load i8, ptr %2840, align 2
  %2842 = zext i8 %2841 to i32
  %2843 = icmp sge i32 %2838, %2842
  br i1 %2843, label %2844, label %2847

2844:                                             ; preds = %2819
  %2845 = load ptr, ptr %3, align 8
  %2846 = call i32 @error(ptr noundef %2845, i32 noundef 20) #4
  store i32 %2846, ptr %2, align 4
  br label %3281

2847:                                             ; preds = %2819
  br label %2848

2848:                                             ; preds = %2847
  %2849 = load i32, ptr %9, align 4
  %2850 = add nsw i32 %2849, 1
  store i32 %2850, ptr %9, align 4
  br label %2813, !llvm.loop !63

2851:                                             ; preds = %2813
  br label %2871

2852:                                             ; preds = %2806
  store i32 0, ptr %9, align 4
  br label %2853

2853:                                             ; preds = %2867, %2852
  %2854 = load i32, ptr %9, align 4
  %2855 = load ptr, ptr %3, align 8
  %2856 = getelementptr inbounds %struct.stb_vorbis, ptr %2855, i32 0, i32 1
  %2857 = load i32, ptr %2856, align 4
  %2858 = icmp slt i32 %2854, %2857
  br i1 %2858, label %2859, label %2870

2859:                                             ; preds = %2853
  %2860 = load ptr, ptr %55, align 8
  %2861 = getelementptr inbounds %struct.Mapping, ptr %2860, i32 0, i32 0
  %2862 = load ptr, ptr %2861, align 8
  %2863 = load i32, ptr %9, align 4
  %2864 = sext i32 %2863 to i64
  %2865 = getelementptr inbounds %struct.MappingChannel, ptr %2862, i64 %2864
  %2866 = getelementptr inbounds %struct.MappingChannel, ptr %2865, i32 0, i32 2
  store i8 0, ptr %2866, align 1
  br label %2867

2867:                                             ; preds = %2859
  %2868 = load i32, ptr %9, align 4
  %2869 = add nsw i32 %2868, 1
  store i32 %2869, ptr %9, align 4
  br label %2853, !llvm.loop !64

2870:                                             ; preds = %2853
  br label %2871

2871:                                             ; preds = %2870, %2851
  store i32 0, ptr %9, align 4
  br label %2872

2872:                                             ; preds = %2928, %2871
  %2873 = load i32, ptr %9, align 4
  %2874 = load ptr, ptr %55, align 8
  %2875 = getelementptr inbounds %struct.Mapping, ptr %2874, i32 0, i32 2
  %2876 = load i8, ptr %2875, align 2
  %2877 = zext i8 %2876 to i32
  %2878 = icmp slt i32 %2873, %2877
  br i1 %2878, label %2879, label %2931

2879:                                             ; preds = %2872
  %2880 = load ptr, ptr %3, align 8
  %2881 = call i32 @get_bits(ptr noundef %2880, i32 noundef 8) #4
  %2882 = load ptr, ptr %3, align 8
  %2883 = call i32 @get_bits(ptr noundef %2882, i32 noundef 8) #4
  %2884 = trunc i32 %2883 to i8
  %2885 = load ptr, ptr %55, align 8
  %2886 = getelementptr inbounds %struct.Mapping, ptr %2885, i32 0, i32 3
  %2887 = load i32, ptr %9, align 4
  %2888 = sext i32 %2887 to i64
  %2889 = getelementptr inbounds [16 x i8], ptr %2886, i64 0, i64 %2888
  store i8 %2884, ptr %2889, align 1
  %2890 = load ptr, ptr %3, align 8
  %2891 = call i32 @get_bits(ptr noundef %2890, i32 noundef 8) #4
  %2892 = trunc i32 %2891 to i8
  %2893 = load ptr, ptr %55, align 8
  %2894 = getelementptr inbounds %struct.Mapping, ptr %2893, i32 0, i32 4
  %2895 = load i32, ptr %9, align 4
  %2896 = sext i32 %2895 to i64
  %2897 = getelementptr inbounds [16 x i8], ptr %2894, i64 0, i64 %2896
  store i8 %2892, ptr %2897, align 1
  %2898 = load ptr, ptr %55, align 8
  %2899 = getelementptr inbounds %struct.Mapping, ptr %2898, i32 0, i32 3
  %2900 = load i32, ptr %9, align 4
  %2901 = sext i32 %2900 to i64
  %2902 = getelementptr inbounds [16 x i8], ptr %2899, i64 0, i64 %2901
  %2903 = load i8, ptr %2902, align 1
  %2904 = zext i8 %2903 to i32
  %2905 = load ptr, ptr %3, align 8
  %2906 = getelementptr inbounds %struct.stb_vorbis, ptr %2905, i32 0, i32 29
  %2907 = load i32, ptr %2906, align 8
  %2908 = icmp sge i32 %2904, %2907
  br i1 %2908, label %2909, label %2912

2909:                                             ; preds = %2879
  %2910 = load ptr, ptr %3, align 8
  %2911 = call i32 @error(ptr noundef %2910, i32 noundef 20) #4
  store i32 %2911, ptr %2, align 4
  br label %3281

2912:                                             ; preds = %2879
  %2913 = load ptr, ptr %55, align 8
  %2914 = getelementptr inbounds %struct.Mapping, ptr %2913, i32 0, i32 4
  %2915 = load i32, ptr %9, align 4
  %2916 = sext i32 %2915 to i64
  %2917 = getelementptr inbounds [16 x i8], ptr %2914, i64 0, i64 %2916
  %2918 = load i8, ptr %2917, align 1
  %2919 = zext i8 %2918 to i32
  %2920 = load ptr, ptr %3, align 8
  %2921 = getelementptr inbounds %struct.stb_vorbis, ptr %2920, i32 0, i32 32
  %2922 = load i32, ptr %2921, align 8
  %2923 = icmp sge i32 %2919, %2922
  br i1 %2923, label %2924, label %2927

2924:                                             ; preds = %2912
  %2925 = load ptr, ptr %3, align 8
  %2926 = call i32 @error(ptr noundef %2925, i32 noundef 20) #4
  store i32 %2926, ptr %2, align 4
  br label %3281

2927:                                             ; preds = %2912
  br label %2928

2928:                                             ; preds = %2927
  %2929 = load i32, ptr %9, align 4
  %2930 = add nsw i32 %2929, 1
  store i32 %2930, ptr %9, align 4
  br label %2872, !llvm.loop !65

2931:                                             ; preds = %2872
  br label %2932

2932:                                             ; preds = %2931
  %2933 = load i32, ptr %8, align 4
  %2934 = add nsw i32 %2933, 1
  store i32 %2934, ptr %8, align 4
  br label %2602, !llvm.loop !66

2935:                                             ; preds = %2602
  %2936 = load ptr, ptr %3, align 8
  %2937 = call i32 @get_bits(ptr noundef %2936, i32 noundef 6) #4
  %2938 = add i32 %2937, 1
  %2939 = load ptr, ptr %3, align 8
  %2940 = getelementptr inbounds %struct.stb_vorbis, ptr %2939, i32 0, i32 37
  store i32 %2938, ptr %2940, align 8
  store i32 0, ptr %8, align 4
  br label %2941

2941:                                             ; preds = %3012, %2935
  %2942 = load i32, ptr %8, align 4
  %2943 = load ptr, ptr %3, align 8
  %2944 = getelementptr inbounds %struct.stb_vorbis, ptr %2943, i32 0, i32 37
  %2945 = load i32, ptr %2944, align 8
  %2946 = icmp slt i32 %2942, %2945
  br i1 %2946, label %2947, label %3015

2947:                                             ; preds = %2941
  %2948 = load ptr, ptr %3, align 8
  %2949 = getelementptr inbounds %struct.stb_vorbis, ptr %2948, i32 0, i32 38
  %2950 = getelementptr inbounds [64 x %struct.Mode], ptr %2949, i64 0, i64 0
  %2951 = load i32, ptr %8, align 4
  %2952 = sext i32 %2951 to i64
  %2953 = getelementptr inbounds %struct.Mode, ptr %2950, i64 %2952
  store ptr %2953, ptr %57, align 8
  %2954 = load ptr, ptr %3, align 8
  %2955 = call i32 @get_bits(ptr noundef %2954, i32 noundef 1) #4
  %2956 = trunc i32 %2955 to i8
  %2957 = load ptr, ptr %57, align 8
  %2958 = getelementptr inbounds %struct.Mode, ptr %2957, i32 0, i32 0
  store i8 %2956, ptr %2958, align 2
  %2959 = load ptr, ptr %3, align 8
  %2960 = call i32 @get_bits(ptr noundef %2959, i32 noundef 16) #4
  %2961 = trunc i32 %2960 to i16
  %2962 = load ptr, ptr %57, align 8
  %2963 = getelementptr inbounds %struct.Mode, ptr %2962, i32 0, i32 2
  store i16 %2961, ptr %2963, align 2
  %2964 = load ptr, ptr %3, align 8
  %2965 = call i32 @get_bits(ptr noundef %2964, i32 noundef 16) #4
  %2966 = trunc i32 %2965 to i16
  %2967 = load ptr, ptr %57, align 8
  %2968 = getelementptr inbounds %struct.Mode, ptr %2967, i32 0, i32 3
  store i16 %2966, ptr %2968, align 2
  %2969 = load ptr, ptr %3, align 8
  %2970 = call i32 @get_bits(ptr noundef %2969, i32 noundef 8) #4
  %2971 = trunc i32 %2970 to i8
  %2972 = load ptr, ptr %57, align 8
  %2973 = getelementptr inbounds %struct.Mode, ptr %2972, i32 0, i32 1
  store i8 %2971, ptr %2973, align 1
  %2974 = load ptr, ptr %3, align 8
  %2975 = getelementptr inbounds %struct.stb_vorbis, ptr %2974, i32 0, i32 65
  %2976 = load i32, ptr %2975, align 8
  %2977 = icmp slt i32 %2976, 0
  br i1 %2977, label %2978, label %2981

2978:                                             ; preds = %2947
  %2979 = load ptr, ptr %3, align 8
  %2980 = call i32 @error(ptr noundef %2979, i32 noundef 10) #4
  store i32 %2980, ptr %2, align 4
  br label %3281

2981:                                             ; preds = %2947
  %2982 = load ptr, ptr %57, align 8
  %2983 = getelementptr inbounds %struct.Mode, ptr %2982, i32 0, i32 2
  %2984 = load i16, ptr %2983, align 2
  %2985 = zext i16 %2984 to i32
  %2986 = icmp ne i32 %2985, 0
  br i1 %2986, label %2987, label %2990

2987:                                             ; preds = %2981
  %2988 = load ptr, ptr %3, align 8
  %2989 = call i32 @error(ptr noundef %2988, i32 noundef 20) #4
  store i32 %2989, ptr %2, align 4
  br label %3281

2990:                                             ; preds = %2981
  %2991 = load ptr, ptr %57, align 8
  %2992 = getelementptr inbounds %struct.Mode, ptr %2991, i32 0, i32 3
  %2993 = load i16, ptr %2992, align 2
  %2994 = zext i16 %2993 to i32
  %2995 = icmp ne i32 %2994, 0
  br i1 %2995, label %2996, label %2999

2996:                                             ; preds = %2990
  %2997 = load ptr, ptr %3, align 8
  %2998 = call i32 @error(ptr noundef %2997, i32 noundef 20) #4
  store i32 %2998, ptr %2, align 4
  br label %3281

2999:                                             ; preds = %2990
  %3000 = load ptr, ptr %57, align 8
  %3001 = getelementptr inbounds %struct.Mode, ptr %3000, i32 0, i32 1
  %3002 = load i8, ptr %3001, align 1
  %3003 = zext i8 %3002 to i32
  %3004 = load ptr, ptr %3, align 8
  %3005 = getelementptr inbounds %struct.stb_vorbis, ptr %3004, i32 0, i32 35
  %3006 = load i32, ptr %3005, align 8
  %3007 = icmp sge i32 %3003, %3006
  br i1 %3007, label %3008, label %3011

3008:                                             ; preds = %2999
  %3009 = load ptr, ptr %3, align 8
  %3010 = call i32 @error(ptr noundef %3009, i32 noundef 20) #4
  store i32 %3010, ptr %2, align 4
  br label %3281

3011:                                             ; preds = %2999
  br label %3012

3012:                                             ; preds = %3011
  %3013 = load i32, ptr %8, align 4
  %3014 = add nsw i32 %3013, 1
  store i32 %3014, ptr %8, align 4
  br label %2941, !llvm.loop !67

3015:                                             ; preds = %2941
  %3016 = load ptr, ptr %3, align 8
  call void @flush_packet(ptr noundef %3016) #4
  %3017 = load ptr, ptr %3, align 8
  %3018 = getelementptr inbounds %struct.stb_vorbis, ptr %3017, i32 0, i32 43
  store i32 0, ptr %3018, align 8
  store i32 0, ptr %8, align 4
  br label %3019

3019:                                             ; preds = %3103, %3015
  %3020 = load i32, ptr %8, align 4
  %3021 = load ptr, ptr %3, align 8
  %3022 = getelementptr inbounds %struct.stb_vorbis, ptr %3021, i32 0, i32 1
  %3023 = load i32, ptr %3022, align 4
  %3024 = icmp slt i32 %3020, %3023
  br i1 %3024, label %3025, label %3106

3025:                                             ; preds = %3019
  %3026 = load ptr, ptr %3, align 8
  %3027 = load ptr, ptr %3, align 8
  %3028 = getelementptr inbounds %struct.stb_vorbis, ptr %3027, i32 0, i32 26
  %3029 = load i32, ptr %3028, align 4
  %3030 = sext i32 %3029 to i64
  %3031 = mul i64 4, %3030
  %3032 = trunc i64 %3031 to i32
  %3033 = call ptr @setup_malloc(ptr noundef %3026, i32 noundef %3032) #4
  %3034 = load ptr, ptr %3, align 8
  %3035 = getelementptr inbounds %struct.stb_vorbis, ptr %3034, i32 0, i32 40
  %3036 = load i32, ptr %8, align 4
  %3037 = sext i32 %3036 to i64
  %3038 = getelementptr inbounds [16 x ptr], ptr %3035, i64 0, i64 %3037
  store ptr %3033, ptr %3038, align 8
  %3039 = load ptr, ptr %3, align 8
  %3040 = load ptr, ptr %3, align 8
  %3041 = getelementptr inbounds %struct.stb_vorbis, ptr %3040, i32 0, i32 26
  %3042 = load i32, ptr %3041, align 4
  %3043 = sext i32 %3042 to i64
  %3044 = mul i64 4, %3043
  %3045 = udiv i64 %3044, 2
  %3046 = trunc i64 %3045 to i32
  %3047 = call ptr @setup_malloc(ptr noundef %3039, i32 noundef %3046) #4
  %3048 = load ptr, ptr %3, align 8
  %3049 = getelementptr inbounds %struct.stb_vorbis, ptr %3048, i32 0, i32 42
  %3050 = load i32, ptr %8, align 4
  %3051 = sext i32 %3050 to i64
  %3052 = getelementptr inbounds [16 x ptr], ptr %3049, i64 0, i64 %3051
  store ptr %3047, ptr %3052, align 8
  %3053 = load ptr, ptr %3, align 8
  %3054 = load i32, ptr %14, align 4
  %3055 = sext i32 %3054 to i64
  %3056 = mul i64 2, %3055
  %3057 = trunc i64 %3056 to i32
  %3058 = call ptr @setup_malloc(ptr noundef %3053, i32 noundef %3057) #4
  %3059 = load ptr, ptr %3, align 8
  %3060 = getelementptr inbounds %struct.stb_vorbis, ptr %3059, i32 0, i32 44
  %3061 = load i32, ptr %8, align 4
  %3062 = sext i32 %3061 to i64
  %3063 = getelementptr inbounds [16 x ptr], ptr %3060, i64 0, i64 %3062
  store ptr %3058, ptr %3063, align 8
  %3064 = load ptr, ptr %3, align 8
  %3065 = getelementptr inbounds %struct.stb_vorbis, ptr %3064, i32 0, i32 40
  %3066 = load i32, ptr %8, align 4
  %3067 = sext i32 %3066 to i64
  %3068 = getelementptr inbounds [16 x ptr], ptr %3065, i64 0, i64 %3067
  %3069 = load ptr, ptr %3068, align 8
  %3070 = icmp eq ptr %3069, null
  br i1 %3070, label %3087, label %3071

3071:                                             ; preds = %3025
  %3072 = load ptr, ptr %3, align 8
  %3073 = getelementptr inbounds %struct.stb_vorbis, ptr %3072, i32 0, i32 42
  %3074 = load i32, ptr %8, align 4
  %3075 = sext i32 %3074 to i64
  %3076 = getelementptr inbounds [16 x ptr], ptr %3073, i64 0, i64 %3075
  %3077 = load ptr, ptr %3076, align 8
  %3078 = icmp eq ptr %3077, null
  br i1 %3078, label %3087, label %3079

3079:                                             ; preds = %3071
  %3080 = load ptr, ptr %3, align 8
  %3081 = getelementptr inbounds %struct.stb_vorbis, ptr %3080, i32 0, i32 44
  %3082 = load i32, ptr %8, align 4
  %3083 = sext i32 %3082 to i64
  %3084 = getelementptr inbounds [16 x ptr], ptr %3081, i64 0, i64 %3083
  %3085 = load ptr, ptr %3084, align 8
  %3086 = icmp eq ptr %3085, null
  br i1 %3086, label %3087, label %3090

3087:                                             ; preds = %3079, %3071, %3025
  %3088 = load ptr, ptr %3, align 8
  %3089 = call i32 @error(ptr noundef %3088, i32 noundef 3) #4
  store i32 %3089, ptr %2, align 4
  br label %3281

3090:                                             ; preds = %3079
  %3091 = load ptr, ptr %3, align 8
  %3092 = getelementptr inbounds %struct.stb_vorbis, ptr %3091, i32 0, i32 40
  %3093 = load i32, ptr %8, align 4
  %3094 = sext i32 %3093 to i64
  %3095 = getelementptr inbounds [16 x ptr], ptr %3092, i64 0, i64 %3094
  %3096 = load ptr, ptr %3095, align 8
  %3097 = load ptr, ptr %3, align 8
  %3098 = getelementptr inbounds %struct.stb_vorbis, ptr %3097, i32 0, i32 26
  %3099 = load i32, ptr %3098, align 4
  %3100 = sext i32 %3099 to i64
  %3101 = mul i64 4, %3100
  %3102 = call ptr @memset(ptr noundef %3096, i32 noundef 0, i64 noundef %3101) #4
  br label %3103

3103:                                             ; preds = %3090
  %3104 = load i32, ptr %8, align 4
  %3105 = add nsw i32 %3104, 1
  store i32 %3105, ptr %8, align 4
  br label %3019, !llvm.loop !68

3106:                                             ; preds = %3019
  %3107 = load ptr, ptr %3, align 8
  %3108 = load ptr, ptr %3, align 8
  %3109 = getelementptr inbounds %struct.stb_vorbis, ptr %3108, i32 0, i32 25
  %3110 = load i32, ptr %3109, align 8
  %3111 = call i32 @init_blocksize(ptr noundef %3107, i32 noundef 0, i32 noundef %3110) #4
  %3112 = icmp ne i32 %3111, 0
  br i1 %3112, label %3114, label %3113

3113:                                             ; preds = %3106
  store i32 0, ptr %2, align 4
  br label %3281

3114:                                             ; preds = %3106
  %3115 = load ptr, ptr %3, align 8
  %3116 = load ptr, ptr %3, align 8
  %3117 = getelementptr inbounds %struct.stb_vorbis, ptr %3116, i32 0, i32 26
  %3118 = load i32, ptr %3117, align 4
  %3119 = call i32 @init_blocksize(ptr noundef %3115, i32 noundef 1, i32 noundef %3118) #4
  %3120 = icmp ne i32 %3119, 0
  br i1 %3120, label %3122, label %3121

3121:                                             ; preds = %3114
  store i32 0, ptr %2, align 4
  br label %3281

3122:                                             ; preds = %3114
  %3123 = load ptr, ptr %3, align 8
  %3124 = getelementptr inbounds %struct.stb_vorbis, ptr %3123, i32 0, i32 25
  %3125 = load i32, ptr %3124, align 8
  %3126 = load ptr, ptr %3, align 8
  %3127 = getelementptr inbounds %struct.stb_vorbis, ptr %3126, i32 0, i32 24
  %3128 = getelementptr inbounds [2 x i32], ptr %3127, i64 0, i64 0
  store i32 %3125, ptr %3128, align 8
  %3129 = load ptr, ptr %3, align 8
  %3130 = getelementptr inbounds %struct.stb_vorbis, ptr %3129, i32 0, i32 26
  %3131 = load i32, ptr %3130, align 4
  %3132 = load ptr, ptr %3, align 8
  %3133 = getelementptr inbounds %struct.stb_vorbis, ptr %3132, i32 0, i32 24
  %3134 = getelementptr inbounds [2 x i32], ptr %3133, i64 0, i64 1
  store i32 %3131, ptr %3134, align 4
  %3135 = load ptr, ptr %3, align 8
  %3136 = getelementptr inbounds %struct.stb_vorbis, ptr %3135, i32 0, i32 26
  %3137 = load i32, ptr %3136, align 4
  %3138 = sext i32 %3137 to i64
  %3139 = mul i64 %3138, 4
  %3140 = lshr i64 %3139, 1
  %3141 = trunc i64 %3140 to i32
  store i32 %3141, ptr %58, align 4
  store i32 0, ptr %60, align 4
  store i32 0, ptr %8, align 4
  br label %3142

3142:                                             ; preds = %3215, %3122
  %3143 = load i32, ptr %8, align 4
  %3144 = load ptr, ptr %3, align 8
  %3145 = getelementptr inbounds %struct.stb_vorbis, ptr %3144, i32 0, i32 32
  %3146 = load i32, ptr %3145, align 8
  %3147 = icmp slt i32 %3143, %3146
  br i1 %3147, label %3148, label %3218

3148:                                             ; preds = %3142
  %3149 = load ptr, ptr %3, align 8
  %3150 = getelementptr inbounds %struct.stb_vorbis, ptr %3149, i32 0, i32 34
  %3151 = load ptr, ptr %3150, align 8
  %3152 = load i32, ptr %8, align 4
  %3153 = sext i32 %3152 to i64
  %3154 = getelementptr inbounds %struct.Residue, ptr %3151, i64 %3153
  store ptr %3154, ptr %61, align 8
  %3155 = load ptr, ptr %3, align 8
  %3156 = getelementptr inbounds %struct.stb_vorbis, ptr %3155, i32 0, i32 26
  %3157 = load i32, ptr %3156, align 4
  %3158 = load ptr, ptr %3, align 8
  %3159 = getelementptr inbounds %struct.stb_vorbis, ptr %3158, i32 0, i32 33
  %3160 = load i32, ptr %8, align 4
  %3161 = sext i32 %3160 to i64
  %3162 = getelementptr inbounds [64 x i16], ptr %3159, i64 0, i64 %3161
  %3163 = load i16, ptr %3162, align 2
  %3164 = zext i16 %3163 to i32
  %3165 = icmp eq i32 %3164, 2
  br i1 %3165, label %3166, label %3170

3166:                                             ; preds = %3148
  %3167 = load ptr, ptr %3, align 8
  %3168 = getelementptr inbounds %struct.stb_vorbis, ptr %3167, i32 0, i32 1
  %3169 = load i32, ptr %3168, align 4
  br label %3171

3170:                                             ; preds = %3148
  br label %3171

3171:                                             ; preds = %3170, %3166
  %3172 = phi i32 [ %3169, %3166 ], [ 1, %3170 ]
  %3173 = mul nsw i32 %3157, %3172
  %3174 = sdiv i32 %3173, 2
  store i32 %3174, ptr %62, align 4
  %3175 = load ptr, ptr %61, align 8
  %3176 = getelementptr inbounds %struct.Residue, ptr %3175, i32 0, i32 0
  %3177 = load i32, ptr %3176, align 8
  %3178 = load i32, ptr %62, align 4
  %3179 = icmp ult i32 %3177, %3178
  br i1 %3179, label %3180, label %3184

3180:                                             ; preds = %3171
  %3181 = load ptr, ptr %61, align 8
  %3182 = getelementptr inbounds %struct.Residue, ptr %3181, i32 0, i32 0
  %3183 = load i32, ptr %3182, align 8
  br label %3186

3184:                                             ; preds = %3171
  %3185 = load i32, ptr %62, align 4
  br label %3186

3186:                                             ; preds = %3184, %3180
  %3187 = phi i32 [ %3183, %3180 ], [ %3185, %3184 ]
  store i32 %3187, ptr %63, align 4
  %3188 = load ptr, ptr %61, align 8
  %3189 = getelementptr inbounds %struct.Residue, ptr %3188, i32 0, i32 1
  %3190 = load i32, ptr %3189, align 4
  %3191 = load i32, ptr %62, align 4
  %3192 = icmp ult i32 %3190, %3191
  br i1 %3192, label %3193, label %3197

3193:                                             ; preds = %3186
  %3194 = load ptr, ptr %61, align 8
  %3195 = getelementptr inbounds %struct.Residue, ptr %3194, i32 0, i32 1
  %3196 = load i32, ptr %3195, align 4
  br label %3199

3197:                                             ; preds = %3186
  %3198 = load i32, ptr %62, align 4
  br label %3199

3199:                                             ; preds = %3197, %3193
  %3200 = phi i32 [ %3196, %3193 ], [ %3198, %3197 ]
  store i32 %3200, ptr %64, align 4
  %3201 = load i32, ptr %64, align 4
  %3202 = load i32, ptr %63, align 4
  %3203 = sub i32 %3201, %3202
  store i32 %3203, ptr %65, align 4
  %3204 = load i32, ptr %65, align 4
  %3205 = load ptr, ptr %61, align 8
  %3206 = getelementptr inbounds %struct.Residue, ptr %3205, i32 0, i32 2
  %3207 = load i32, ptr %3206, align 8
  %3208 = udiv i32 %3204, %3207
  store i32 %3208, ptr %66, align 4
  %3209 = load i32, ptr %66, align 4
  %3210 = load i32, ptr %60, align 4
  %3211 = icmp sgt i32 %3209, %3210
  br i1 %3211, label %3212, label %3214

3212:                                             ; preds = %3199
  %3213 = load i32, ptr %66, align 4
  store i32 %3213, ptr %60, align 4
  br label %3214

3214:                                             ; preds = %3212, %3199
  br label %3215

3215:                                             ; preds = %3214
  %3216 = load i32, ptr %8, align 4
  %3217 = add nsw i32 %3216, 1
  store i32 %3217, ptr %8, align 4
  br label %3142, !llvm.loop !69

3218:                                             ; preds = %3142
  %3219 = load ptr, ptr %3, align 8
  %3220 = getelementptr inbounds %struct.stb_vorbis, ptr %3219, i32 0, i32 1
  %3221 = load i32, ptr %3220, align 4
  %3222 = sext i32 %3221 to i64
  %3223 = load i32, ptr %60, align 4
  %3224 = sext i32 %3223 to i64
  %3225 = mul i64 %3224, 8
  %3226 = add i64 8, %3225
  %3227 = mul i64 %3222, %3226
  %3228 = trunc i64 %3227 to i32
  store i32 %3228, ptr %59, align 4
  %3229 = load i32, ptr %59, align 4
  %3230 = load ptr, ptr %3, align 8
  %3231 = getelementptr inbounds %struct.stb_vorbis, ptr %3230, i32 0, i32 3
  store i32 %3229, ptr %3231, align 4
  %3232 = load i32, ptr %58, align 4
  %3233 = load ptr, ptr %3, align 8
  %3234 = getelementptr inbounds %struct.stb_vorbis, ptr %3233, i32 0, i32 3
  %3235 = load i32, ptr %3234, align 4
  %3236 = icmp ugt i32 %3232, %3235
  br i1 %3236, label %3237, label %3241

3237:                                             ; preds = %3218
  %3238 = load i32, ptr %58, align 4
  %3239 = load ptr, ptr %3, align 8
  %3240 = getelementptr inbounds %struct.stb_vorbis, ptr %3239, i32 0, i32 3
  store i32 %3238, ptr %3240, align 4
  br label %3241

3241:                                             ; preds = %3237, %3218
  %3242 = load ptr, ptr %3, align 8
  %3243 = getelementptr inbounds %struct.stb_vorbis, ptr %3242, i32 0, i32 19
  %3244 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %3243, i32 0, i32 0
  %3245 = load ptr, ptr %3244, align 8
  %3246 = icmp ne ptr %3245, null
  br i1 %3246, label %3247, label %3267

3247:                                             ; preds = %3241
  %3248 = load ptr, ptr %3, align 8
  %3249 = getelementptr inbounds %struct.stb_vorbis, ptr %3248, i32 0, i32 20
  %3250 = load i32, ptr %3249, align 8
  %3251 = sext i32 %3250 to i64
  %3252 = add i64 %3251, 2024
  %3253 = load ptr, ptr %3, align 8
  %3254 = getelementptr inbounds %struct.stb_vorbis, ptr %3253, i32 0, i32 3
  %3255 = load i32, ptr %3254, align 4
  %3256 = zext i32 %3255 to i64
  %3257 = add i64 %3252, %3256
  %3258 = load ptr, ptr %3, align 8
  %3259 = getelementptr inbounds %struct.stb_vorbis, ptr %3258, i32 0, i32 21
  %3260 = load i32, ptr %3259, align 4
  %3261 = zext i32 %3260 to i64
  %3262 = icmp ugt i64 %3257, %3261
  br i1 %3262, label %3263, label %3266

3263:                                             ; preds = %3247
  %3264 = load ptr, ptr %3, align 8
  %3265 = call i32 @error(ptr noundef %3264, i32 noundef 3) #4
  store i32 %3265, ptr %2, align 4
  br label %3281

3266:                                             ; preds = %3247
  br label %3267

3267:                                             ; preds = %3266, %3241
  %3268 = load ptr, ptr %3, align 8
  %3269 = getelementptr inbounds %struct.stb_vorbis, ptr %3268, i32 0, i32 61
  %3270 = load i32, ptr %3269, align 8
  %3271 = icmp eq i32 %3270, -1
  br i1 %3271, label %3272, label %3277

3272:                                             ; preds = %3267
  %3273 = load ptr, ptr %3, align 8
  %3274 = call i32 @stb_vorbis_get_file_offset(ptr noundef %3273) #4
  %3275 = load ptr, ptr %3, align 8
  %3276 = getelementptr inbounds %struct.stb_vorbis, ptr %3275, i32 0, i32 16
  store i32 %3274, ptr %3276, align 8
  br label %3280

3277:                                             ; preds = %3267
  %3278 = load ptr, ptr %3, align 8
  %3279 = getelementptr inbounds %struct.stb_vorbis, ptr %3278, i32 0, i32 16
  store i32 0, ptr %3279, align 8
  br label %3280

3280:                                             ; preds = %3277, %3272
  store i32 1, ptr %2, align 4
  br label %3281

3281:                                             ; preds = %3280, %3263, %3121, %3113, %3087, %3008, %2996, %2987, %2978, %2924, %2909, %2844, %2803, %2788, %2765, %2748, %2731, %2685, %2637, %2619, %2589, %2571, %2517, %2452, %2408, %2389, %2347, %2329, %2288, %2276, %2257, %2243, %2234, %2215, %2168, %2150, %2065, %1922, %1877, %1846, %1767, %1698, %1671, %1653, %1636, %1561, %1526, %1428, %1359, %1338, %1321, %1299, %1253, %1194, %1175, %1151, %1116, %1099, %1076, %1055, %970, %917, %893, %852, %841, %835, %805, %777, %769, %752, %695, %685, %675, %643, %625, %612, %591, %585, %567, %542, %495, %470, %442, %424, %381, %364, %353, %332, %327, %322, %317, %310, %283, %276, %267, %236, %224, %216, %203, %196, %189, %181, %173, %170, %108, %100, %90, %80, %72
  %3282 = load i32, ptr %2, align 4
  ret i32 %3282
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vorbis_alloc(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = call ptr @setup_malloc(ptr noundef %4, i32 noundef 2024) #4
  store ptr %5, ptr %3, align 8
  %6 = load ptr, ptr %3, align 8
  ret ptr %6
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_file_offset(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 15
  %6 = load i8, ptr %5, align 4
  %7 = icmp ne i8 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %36

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds %struct.stb_vorbis, ptr %10, i32 0, i32 11
  %12 = load ptr, ptr %11, align 8
  %13 = icmp ne ptr %12, null
  br i1 %13, label %14, label %25

14:                                               ; preds = %9
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds %struct.stb_vorbis, ptr %15, i32 0, i32 11
  %17 = load ptr, ptr %16, align 8
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 12
  %20 = load ptr, ptr %19, align 8
  %21 = ptrtoint ptr %17 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = trunc i64 %23 to i32
  store i32 %24, ptr %2, align 4
  br label %36

25:                                               ; preds = %9
  %26 = load ptr, ptr %3, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 8
  %28 = load ptr, ptr %27, align 8
  %29 = call i64 @ftell(ptr noundef %28) #4
  %30 = load ptr, ptr %3, align 8
  %31 = getelementptr inbounds %struct.stb_vorbis, ptr %30, i32 0, i32 9
  %32 = load i32, ptr %31, align 8
  %33 = zext i32 %32 to i64
  %34 = sub nsw i64 %29, %33
  %35 = trunc i64 %34 to i32
  store i32 %35, ptr %2, align 4
  br label %36

36:                                               ; preds = %25, %14, %8
  %37 = load i32, ptr %2, align 4
  ret i32 %37
}

declare dso_local i64 @ftell(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_seek_frame(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr %4, align 4
  %7 = zext i32 %6 to i64
  %8 = call i32 @stb_vorbis_seek_frame64(ptr noundef %5, i64 noundef %7) #4
  ret i32 %8
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_seek_frame64(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 15
  %15 = load i8, ptr %14, align 4
  %16 = icmp ne i8 %15, 0
  br i1 %16, label %17, label %20

17:                                               ; preds = %2
  %18 = load ptr, ptr %4, align 8
  %19 = call i32 @error(ptr noundef %18, i32 noundef 2) #4
  store i32 %19, ptr %3, align 4
  br label %104

20:                                               ; preds = %2
  %21 = load ptr, ptr %4, align 8
  %22 = load i64, ptr %5, align 8
  %23 = call i32 @seek_to_sample_coarse(ptr noundef %21, i64 noundef %22) #4
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %26, label %25

25:                                               ; preds = %20
  store i32 0, ptr %3, align 4
  br label %104

26:                                               ; preds = %20
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds %struct.stb_vorbis, ptr %27, i32 0, i32 26
  %29 = load i32, ptr %28, align 4
  %30 = mul nsw i32 %29, 3
  %31 = load ptr, ptr %4, align 8
  %32 = getelementptr inbounds %struct.stb_vorbis, ptr %31, i32 0, i32 25
  %33 = load i32, ptr %32, align 8
  %34 = sub nsw i32 %30, %33
  %35 = ashr i32 %34, 2
  store i32 %35, ptr %6, align 4
  br label %36

36:                                               ; preds = %90, %26
  %37 = load ptr, ptr %4, align 8
  %38 = getelementptr inbounds %struct.stb_vorbis, ptr %37, i32 0, i32 45
  %39 = load i64, ptr %38, align 8
  %40 = load i64, ptr %5, align 8
  %41 = icmp slt i64 %39, %40
  br i1 %41, label %42, label %91

42:                                               ; preds = %36
  %43 = load ptr, ptr %4, align 8
  %44 = call i32 @peek_decode_initial(ptr noundef %43, ptr noundef %7, ptr noundef %8, ptr noundef %9, ptr noundef %10, ptr noundef %11) #4
  %45 = icmp ne i32 %44, 0
  br i1 %45, label %49, label %46

46:                                               ; preds = %42
  %47 = load ptr, ptr %4, align 8
  %48 = call i32 @error(ptr noundef %47, i32 noundef 37) #4
  store i32 %48, ptr %3, align 4
  br label %104

49:                                               ; preds = %42
  %50 = load i32, ptr %9, align 4
  %51 = load i32, ptr %7, align 4
  %52 = sub nsw i32 %50, %51
  store i32 %52, ptr %12, align 4
  %53 = load ptr, ptr %4, align 8
  %54 = getelementptr inbounds %struct.stb_vorbis, ptr %53, i32 0, i32 45
  %55 = load i64, ptr %54, align 8
  %56 = load i32, ptr %12, align 4
  %57 = sext i32 %56 to i64
  %58 = add nsw i64 %55, %57
  %59 = load i64, ptr %5, align 8
  %60 = icmp sgt i64 %58, %59
  br i1 %60, label %61, label %62

61:                                               ; preds = %49
  store i32 1, ptr %3, align 4
  br label %104

62:                                               ; preds = %49
  %63 = load ptr, ptr %4, align 8
  %64 = getelementptr inbounds %struct.stb_vorbis, ptr %63, i32 0, i32 45
  %65 = load i64, ptr %64, align 8
  %66 = load i32, ptr %12, align 4
  %67 = sext i32 %66 to i64
  %68 = add nsw i64 %65, %67
  %69 = load i32, ptr %6, align 4
  %70 = zext i32 %69 to i64
  %71 = add nsw i64 %68, %70
  %72 = load i64, ptr %5, align 8
  %73 = icmp sgt i64 %71, %72
  br i1 %73, label %74, label %77

74:                                               ; preds = %62
  %75 = load ptr, ptr %4, align 8
  %76 = call i32 @vorbis_pump_first_frame(ptr noundef %75) #4
  br label %89

77:                                               ; preds = %62
  %78 = load i32, ptr %12, align 4
  %79 = sext i32 %78 to i64
  %80 = load ptr, ptr %4, align 8
  %81 = getelementptr inbounds %struct.stb_vorbis, ptr %80, i32 0, i32 45
  %82 = load i64, ptr %81, align 8
  %83 = add nsw i64 %82, %79
  store i64 %83, ptr %81, align 8
  %84 = load ptr, ptr %4, align 8
  %85 = getelementptr inbounds %struct.stb_vorbis, ptr %84, i32 0, i32 43
  store i32 0, ptr %85, align 8
  %86 = load ptr, ptr %4, align 8
  %87 = call i32 @maybe_start_packet(ptr noundef %86) #4
  %88 = load ptr, ptr %4, align 8
  call void @flush_packet(ptr noundef %88) #4
  br label %89

89:                                               ; preds = %77, %74
  br label %90

90:                                               ; preds = %89
  br label %36, !llvm.loop !70

91:                                               ; preds = %36
  %92 = load ptr, ptr %4, align 8
  %93 = getelementptr inbounds %struct.stb_vorbis, ptr %92, i32 0, i32 45
  %94 = load i64, ptr %93, align 8
  %95 = load i64, ptr %5, align 8
  %96 = icmp ne i64 %94, %95
  br i1 %96, label %97, label %100

97:                                               ; preds = %91
  %98 = load ptr, ptr %4, align 8
  %99 = call i32 @error(ptr noundef %98, i32 noundef 37) #4
  store i32 %99, ptr %3, align 4
  br label %104

100:                                              ; preds = %91
  %101 = load i64, ptr %5, align 8
  %102 = load ptr, ptr %4, align 8
  %103 = getelementptr inbounds %struct.stb_vorbis, ptr %102, i32 0, i32 47
  store i64 %101, ptr %103, align 8
  store i32 1, ptr %3, align 4
  br label %104

104:                                              ; preds = %100, %97, %61, %46, %25, %17
  %105 = load i32, ptr %3, align 4
  ret i32 %105
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seek_to_sample_coarse(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca %struct.ProbedPage, align 8
  %7 = alloca %struct.ProbedPage, align 8
  %8 = alloca %struct.ProbedPage, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i64, align 8
  %13 = alloca i64, align 8
  %14 = alloca i64, align 8
  %15 = alloca i64, align 8
  %16 = alloca i64, align 8
  %17 = alloca double, align 8
  %18 = alloca double, align 8
  %19 = alloca i32, align 4
  %20 = alloca double, align 8
  %21 = alloca double, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store double 0.000000e+00, ptr %17, align 8
  store double 0.000000e+00, ptr %18, align 8
  store i32 0, ptr %19, align 4
  %22 = load ptr, ptr %4, align 8
  %23 = call i64 @stb_vorbis_stream_length_in_samples64(ptr noundef %22) #4
  store i64 %23, ptr %13, align 8
  %24 = load i64, ptr %13, align 8
  %25 = icmp eq i64 %24, 0
  br i1 %25, label %26, label %29

26:                                               ; preds = %2
  %27 = load ptr, ptr %4, align 8
  %28 = call i32 @error(ptr noundef %27, i32 noundef 7) #4
  store i32 %28, ptr %3, align 4
  br label %378

29:                                               ; preds = %2
  %30 = load i64, ptr %5, align 8
  %31 = load i64, ptr %13, align 8
  %32 = icmp sgt i64 %30, %31
  br i1 %32, label %33, label %36

33:                                               ; preds = %29
  %34 = load ptr, ptr %4, align 8
  %35 = call i32 @error(ptr noundef %34, i32 noundef 11) #4
  store i32 %35, ptr %3, align 4
  br label %378

36:                                               ; preds = %29
  %37 = load ptr, ptr %4, align 8
  %38 = getelementptr inbounds %struct.stb_vorbis, ptr %37, i32 0, i32 26
  %39 = load i32, ptr %38, align 4
  %40 = load ptr, ptr %4, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 25
  %42 = load i32, ptr %41, align 8
  %43 = sub nsw i32 %39, %42
  %44 = ashr i32 %43, 2
  %45 = sext i32 %44 to i64
  store i64 %45, ptr %14, align 8
  %46 = load i64, ptr %5, align 8
  %47 = load i64, ptr %14, align 8
  %48 = icmp slt i64 %46, %47
  br i1 %48, label %49, label %50

49:                                               ; preds = %36
  store i64 0, ptr %15, align 8
  br label %54

50:                                               ; preds = %36
  %51 = load i64, ptr %5, align 8
  %52 = load i64, ptr %14, align 8
  %53 = sub nsw i64 %51, %52
  store i64 %53, ptr %15, align 8
  br label %54

54:                                               ; preds = %50, %49
  %55 = load ptr, ptr %4, align 8
  %56 = getelementptr inbounds %struct.stb_vorbis, ptr %55, i32 0, i32 17
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %6, ptr align 8 %56, i64 24, i1 false)
  br label %57

57:                                               ; preds = %70, %54
  %58 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 2
  %59 = load i64, ptr %58, align 8
  %60 = icmp eq i64 %59, -1
  br i1 %60, label %61, label %71

61:                                               ; preds = %57
  %62 = load ptr, ptr %4, align 8
  %63 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %64 = load i64, ptr %63, align 8
  %65 = call i32 @set_file_offset(ptr noundef %62, i64 noundef %64) #4
  %66 = load ptr, ptr %4, align 8
  %67 = call i32 @get_seek_page_info(ptr noundef %66, ptr noundef %6) #4
  %68 = icmp ne i32 %67, 0
  br i1 %68, label %70, label %69

69:                                               ; preds = %61
  br label %373

70:                                               ; preds = %61
  br label %57, !llvm.loop !71

71:                                               ; preds = %57
  %72 = load ptr, ptr %4, align 8
  %73 = getelementptr inbounds %struct.stb_vorbis, ptr %72, i32 0, i32 18
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %7, ptr align 8 %73, i64 24, i1 false)
  %74 = load i64, ptr %15, align 8
  %75 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 2
  %76 = load i64, ptr %75, align 8
  %77 = icmp sle i64 %74, %76
  br i1 %77, label %78, label %93

78:                                               ; preds = %71
  %79 = load ptr, ptr %4, align 8
  %80 = call i32 @stb_vorbis_seek_start(ptr noundef %79) #4
  %81 = icmp ne i32 %80, 0
  br i1 %81, label %82, label %92

82:                                               ; preds = %78
  %83 = load ptr, ptr %4, align 8
  %84 = getelementptr inbounds %struct.stb_vorbis, ptr %83, i32 0, i32 45
  %85 = load i64, ptr %84, align 8
  %86 = load i64, ptr %5, align 8
  %87 = icmp sgt i64 %85, %86
  br i1 %87, label %88, label %91

88:                                               ; preds = %82
  %89 = load ptr, ptr %4, align 8
  %90 = call i32 @error(ptr noundef %89, i32 noundef 37) #4
  store i32 %90, ptr %3, align 4
  br label %378

91:                                               ; preds = %82
  store i32 1, ptr %3, align 4
  br label %378

92:                                               ; preds = %78
  store i32 0, ptr %3, align 4
  br label %378

93:                                               ; preds = %71
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %8, ptr align 8 %6, i64 24, i1 false)
  br label %94

94:                                               ; preds = %256, %93
  %95 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %96 = load i64, ptr %95, align 8
  %97 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 0
  %98 = load i64, ptr %97, align 8
  %99 = icmp ne i64 %96, %98
  br i1 %99, label %100, label %259

100:                                              ; preds = %94
  %101 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %102 = load i64, ptr %101, align 8
  %103 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 0
  %104 = load i64, ptr %103, align 8
  %105 = icmp sge i64 %102, %104
  br i1 %105, label %106, label %109

106:                                              ; preds = %100
  %107 = load ptr, ptr %4, align 8
  %108 = call i32 @error(ptr noundef %107, i32 noundef 37) #4
  store i32 %108, ptr %3, align 4
  br label %378

109:                                              ; preds = %100
  %110 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 0
  %111 = load i64, ptr %110, align 8
  %112 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %113 = load i64, ptr %112, align 8
  %114 = sub nsw i64 %111, %113
  store i64 %114, ptr %12, align 8
  %115 = load i64, ptr %12, align 8
  %116 = icmp sle i64 %115, 65536
  br i1 %116, label %117, label %122

117:                                              ; preds = %109
  %118 = load ptr, ptr %4, align 8
  %119 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %120 = load i64, ptr %119, align 8
  %121 = call i32 @set_file_offset(ptr noundef %118, i64 noundef %120) #4
  br label %218

122:                                              ; preds = %109
  %123 = load i32, ptr %19, align 4
  %124 = icmp slt i32 %123, 2
  br i1 %124, label %125, label %203

125:                                              ; preds = %122
  %126 = load i32, ptr %19, align 4
  %127 = icmp eq i32 %126, 0
  br i1 %127, label %128, label %150

128:                                              ; preds = %125
  %129 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 1
  %130 = load i64, ptr %129, align 8
  %131 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 0
  %132 = load i64, ptr %131, align 8
  %133 = sub nsw i64 %130, %132
  %134 = sitofp i64 %133 to double
  store double %134, ptr %20, align 8
  %135 = load double, ptr %20, align 8
  %136 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 2
  %137 = load i64, ptr %136, align 8
  %138 = sitofp i64 %137 to double
  %139 = fdiv double %135, %138
  store double %139, ptr %18, align 8
  %140 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 0
  %141 = load i64, ptr %140, align 8
  %142 = sitofp i64 %141 to double
  %143 = load double, ptr %18, align 8
  %144 = load i64, ptr %15, align 8
  %145 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 2
  %146 = load i64, ptr %145, align 8
  %147 = sub nsw i64 %144, %146
  %148 = sitofp i64 %147 to double
  %149 = call double @llvm.fmuladd.f64(double %143, double %148, double %142)
  store double %149, ptr %17, align 8
  br label %176

150:                                              ; preds = %125
  %151 = load i64, ptr %15, align 8
  %152 = sitofp i64 %151 to double
  %153 = getelementptr inbounds %struct.ProbedPage, ptr %8, i32 0, i32 2
  %154 = load i64, ptr %153, align 8
  %155 = sitofp i64 %154 to double
  %156 = fsub double %152, %155
  %157 = load double, ptr %18, align 8
  %158 = fmul double %156, %157
  store double %158, ptr %21, align 8
  %159 = load double, ptr %21, align 8
  %160 = fcmp oge double %159, 0.000000e+00
  br i1 %160, label %161, label %165

161:                                              ; preds = %150
  %162 = load double, ptr %21, align 8
  %163 = fcmp olt double %162, 8.000000e+03
  br i1 %163, label %164, label %165

164:                                              ; preds = %161
  store double 8.000000e+03, ptr %21, align 8
  br label %165

165:                                              ; preds = %164, %161, %150
  %166 = load double, ptr %21, align 8
  %167 = fcmp olt double %166, 0.000000e+00
  br i1 %167, label %168, label %172

168:                                              ; preds = %165
  %169 = load double, ptr %21, align 8
  %170 = fcmp ogt double %169, -8.000000e+03
  br i1 %170, label %171, label %172

171:                                              ; preds = %168
  store double -8.000000e+03, ptr %21, align 8
  br label %172

172:                                              ; preds = %171, %168, %165
  %173 = load double, ptr %21, align 8
  %174 = load double, ptr %17, align 8
  %175 = call double @llvm.fmuladd.f64(double %173, double 2.000000e+00, double %174)
  store double %175, ptr %17, align 8
  br label %176

176:                                              ; preds = %172, %128
  %177 = load double, ptr %17, align 8
  %178 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %179 = load i64, ptr %178, align 8
  %180 = sitofp i64 %179 to double
  %181 = fcmp olt double %177, %180
  br i1 %181, label %182, label %186

182:                                              ; preds = %176
  %183 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %184 = load i64, ptr %183, align 8
  %185 = sitofp i64 %184 to double
  store double %185, ptr %17, align 8
  br label %186

186:                                              ; preds = %182, %176
  %187 = load double, ptr %17, align 8
  %188 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 0
  %189 = load i64, ptr %188, align 8
  %190 = sub nsw i64 %189, 65536
  %191 = sitofp i64 %190 to double
  %192 = fcmp ogt double %187, %191
  br i1 %192, label %193, label %198

193:                                              ; preds = %186
  %194 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 0
  %195 = load i64, ptr %194, align 8
  %196 = sub nsw i64 %195, 65536
  %197 = sitofp i64 %196 to double
  store double %197, ptr %17, align 8
  br label %198

198:                                              ; preds = %193, %186
  %199 = load ptr, ptr %4, align 8
  %200 = load double, ptr %17, align 8
  %201 = fptosi double %200 to i64
  %202 = call i32 @set_file_offset(ptr noundef %199, i64 noundef %201) #4
  br label %212

203:                                              ; preds = %122
  %204 = load ptr, ptr %4, align 8
  %205 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 1
  %206 = load i64, ptr %205, align 8
  %207 = load i64, ptr %12, align 8
  %208 = sdiv i64 %207, 2
  %209 = add nsw i64 %206, %208
  %210 = sub nsw i64 %209, 32768
  %211 = call i32 @set_file_offset(ptr noundef %204, i64 noundef %210) #4
  br label %212

212:                                              ; preds = %203, %198
  %213 = load ptr, ptr %4, align 8
  %214 = call i32 @vorbis_find_page(ptr noundef %213, ptr noundef null, ptr noundef null) #4
  %215 = icmp ne i32 %214, 0
  br i1 %215, label %217, label %216

216:                                              ; preds = %212
  br label %373

217:                                              ; preds = %212
  br label %218

218:                                              ; preds = %217, %117
  br label %219

219:                                              ; preds = %229, %218
  %220 = load ptr, ptr %4, align 8
  %221 = call i32 @get_seek_page_info(ptr noundef %220, ptr noundef %8) #4
  %222 = icmp ne i32 %221, 0
  br i1 %222, label %224, label %223

223:                                              ; preds = %219
  br label %373

224:                                              ; preds = %219
  %225 = getelementptr inbounds %struct.ProbedPage, ptr %8, i32 0, i32 2
  %226 = load i64, ptr %225, align 8
  %227 = icmp ne i64 %226, -1
  br i1 %227, label %228, label %229

228:                                              ; preds = %224
  br label %234

229:                                              ; preds = %224
  %230 = load ptr, ptr %4, align 8
  %231 = getelementptr inbounds %struct.ProbedPage, ptr %8, i32 0, i32 1
  %232 = load i64, ptr %231, align 8
  %233 = call i32 @set_file_offset(ptr noundef %230, i64 noundef %232) #4
  br label %219

234:                                              ; preds = %228
  %235 = getelementptr inbounds %struct.ProbedPage, ptr %8, i32 0, i32 0
  %236 = load i64, ptr %235, align 8
  %237 = getelementptr inbounds %struct.ProbedPage, ptr %7, i32 0, i32 0
  %238 = load i64, ptr %237, align 8
  %239 = icmp eq i64 %236, %238
  br i1 %239, label %240, label %248

240:                                              ; preds = %234
  %241 = load i32, ptr %19, align 4
  %242 = icmp sge i32 %241, 2
  br i1 %242, label %246, label %243

243:                                              ; preds = %240
  %244 = load i64, ptr %12, align 8
  %245 = icmp sle i64 %244, 65536
  br i1 %245, label %246, label %247

246:                                              ; preds = %243, %240
  br label %259

247:                                              ; preds = %243
  br label %256

248:                                              ; preds = %234
  %249 = load i64, ptr %15, align 8
  %250 = getelementptr inbounds %struct.ProbedPage, ptr %8, i32 0, i32 2
  %251 = load i64, ptr %250, align 8
  %252 = icmp slt i64 %249, %251
  br i1 %252, label %253, label %254

253:                                              ; preds = %248
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %7, ptr align 8 %8, i64 24, i1 false)
  br label %255

254:                                              ; preds = %248
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %6, ptr align 8 %8, i64 24, i1 false)
  br label %255

255:                                              ; preds = %254, %253
  br label %256

256:                                              ; preds = %255, %247
  %257 = load i32, ptr %19, align 4
  %258 = add nsw i32 %257, 1
  store i32 %258, ptr %19, align 4
  br label %94, !llvm.loop !72

259:                                              ; preds = %246, %94
  %260 = getelementptr inbounds %struct.ProbedPage, ptr %6, i32 0, i32 0
  %261 = load i64, ptr %260, align 8
  store i64 %261, ptr %16, align 8
  %262 = load ptr, ptr %4, align 8
  %263 = load i64, ptr %16, align 8
  %264 = call i32 @set_file_offset(ptr noundef %262, i64 noundef %263) #4
  %265 = load ptr, ptr %4, align 8
  %266 = call i32 @start_page(ptr noundef %265) #4
  %267 = icmp ne i32 %266, 0
  br i1 %267, label %271, label %268

268:                                              ; preds = %259
  %269 = load ptr, ptr %4, align 8
  %270 = call i32 @error(ptr noundef %269, i32 noundef 37) #4
  store i32 %270, ptr %3, align 4
  br label %378

271:                                              ; preds = %259
  %272 = load ptr, ptr %4, align 8
  %273 = getelementptr inbounds %struct.stb_vorbis, ptr %272, i32 0, i32 67
  %274 = load i32, ptr %273, align 8
  store i32 %274, ptr %11, align 4
  br label %275

275:                                              ; preds = %321, %271
  %276 = load i32, ptr %11, align 4
  store i32 %276, ptr %9, align 4
  br label %277

277:                                              ; preds = %292, %275
  %278 = load i32, ptr %9, align 4
  %279 = icmp sgt i32 %278, 0
  br i1 %279, label %280, label %295

280:                                              ; preds = %277
  %281 = load ptr, ptr %4, align 8
  %282 = getelementptr inbounds %struct.stb_vorbis, ptr %281, i32 0, i32 57
  %283 = load i32, ptr %9, align 4
  %284 = sub nsw i32 %283, 1
  %285 = sext i32 %284 to i64
  %286 = getelementptr inbounds [255 x i8], ptr %282, i64 0, i64 %285
  %287 = load i8, ptr %286, align 1
  %288 = zext i8 %287 to i32
  %289 = icmp ne i32 %288, 255
  br i1 %289, label %290, label %291

290:                                              ; preds = %280
  br label %295

291:                                              ; preds = %280
  br label %292

292:                                              ; preds = %291
  %293 = load i32, ptr %9, align 4
  %294 = add nsw i32 %293, -1
  store i32 %294, ptr %9, align 4
  br label %277, !llvm.loop !73

295:                                              ; preds = %290, %277
  %296 = load i32, ptr %9, align 4
  store i32 %296, ptr %10, align 4
  %297 = load i32, ptr %10, align 4
  %298 = icmp sgt i32 %297, 0
  br i1 %298, label %306, label %299

299:                                              ; preds = %295
  %300 = load ptr, ptr %4, align 8
  %301 = getelementptr inbounds %struct.stb_vorbis, ptr %300, i32 0, i32 58
  %302 = load i8, ptr %301, align 1
  %303 = zext i8 %302 to i32
  %304 = and i32 %303, 1
  %305 = icmp ne i32 %304, 0
  br i1 %305, label %307, label %306

306:                                              ; preds = %299, %295
  br label %326

307:                                              ; preds = %299
  %308 = load ptr, ptr %4, align 8
  %309 = load i64, ptr %16, align 8
  %310 = call i32 @go_to_page_before(ptr noundef %308, i64 noundef %309) #4
  %311 = icmp ne i32 %310, 0
  br i1 %311, label %313, label %312

312:                                              ; preds = %307
  br label %373

313:                                              ; preds = %307
  %314 = load ptr, ptr %4, align 8
  %315 = call i32 @stb_vorbis_get_file_offset(ptr noundef %314) #4
  %316 = zext i32 %315 to i64
  store i64 %316, ptr %16, align 8
  %317 = load ptr, ptr %4, align 8
  %318 = call i32 @start_page(ptr noundef %317) #4
  %319 = icmp ne i32 %318, 0
  br i1 %319, label %321, label %320

320:                                              ; preds = %313
  br label %373

321:                                              ; preds = %313
  %322 = load ptr, ptr %4, align 8
  %323 = getelementptr inbounds %struct.stb_vorbis, ptr %322, i32 0, i32 56
  %324 = load i32, ptr %323, align 8
  %325 = sub nsw i32 %324, 1
  store i32 %325, ptr %11, align 4
  br label %275

326:                                              ; preds = %306
  %327 = load ptr, ptr %4, align 8
  %328 = getelementptr inbounds %struct.stb_vorbis, ptr %327, i32 0, i32 46
  store i32 0, ptr %328, align 8
  %329 = load ptr, ptr %4, align 8
  %330 = getelementptr inbounds %struct.stb_vorbis, ptr %329, i32 0, i32 62
  store i32 0, ptr %330, align 4
  %331 = load ptr, ptr %4, align 8
  %332 = getelementptr inbounds %struct.stb_vorbis, ptr %331, i32 0, i32 65
  store i32 0, ptr %332, align 8
  %333 = load ptr, ptr %4, align 8
  %334 = getelementptr inbounds %struct.stb_vorbis, ptr %333, i32 0, i32 66
  store i32 0, ptr %334, align 4
  %335 = load ptr, ptr %4, align 8
  %336 = getelementptr inbounds %struct.stb_vorbis, ptr %335, i32 0, i32 59
  store i8 0, ptr %336, align 4
  %337 = load ptr, ptr %4, align 8
  %338 = getelementptr inbounds %struct.stb_vorbis, ptr %337, i32 0, i32 43
  store i32 0, ptr %338, align 8
  %339 = load i32, ptr %10, align 4
  %340 = load ptr, ptr %4, align 8
  %341 = getelementptr inbounds %struct.stb_vorbis, ptr %340, i32 0, i32 61
  store i32 %339, ptr %341, align 8
  store i32 0, ptr %9, align 4
  br label %342

342:                                              ; preds = %355, %326
  %343 = load i32, ptr %9, align 4
  %344 = load i32, ptr %10, align 4
  %345 = icmp slt i32 %343, %344
  br i1 %345, label %346, label %358

346:                                              ; preds = %342
  %347 = load ptr, ptr %4, align 8
  %348 = load ptr, ptr %4, align 8
  %349 = getelementptr inbounds %struct.stb_vorbis, ptr %348, i32 0, i32 57
  %350 = load i32, ptr %9, align 4
  %351 = sext i32 %350 to i64
  %352 = getelementptr inbounds [255 x i8], ptr %349, i64 0, i64 %351
  %353 = load i8, ptr %352, align 1
  %354 = zext i8 %353 to i32
  call void @skip(ptr noundef %347, i32 noundef %354) #4
  br label %355

355:                                              ; preds = %346
  %356 = load i32, ptr %9, align 4
  %357 = add nsw i32 %356, 1
  store i32 %357, ptr %9, align 4
  br label %342, !llvm.loop !74

358:                                              ; preds = %342
  %359 = load ptr, ptr %4, align 8
  %360 = call i32 @vorbis_pump_first_frame(ptr noundef %359) #4
  %361 = icmp ne i32 %360, 0
  br i1 %361, label %363, label %362

362:                                              ; preds = %358
  store i32 0, ptr %3, align 4
  br label %378

363:                                              ; preds = %358
  %364 = load ptr, ptr %4, align 8
  %365 = getelementptr inbounds %struct.stb_vorbis, ptr %364, i32 0, i32 45
  %366 = load i64, ptr %365, align 8
  %367 = load i64, ptr %5, align 8
  %368 = icmp sgt i64 %366, %367
  br i1 %368, label %369, label %372

369:                                              ; preds = %363
  %370 = load ptr, ptr %4, align 8
  %371 = call i32 @error(ptr noundef %370, i32 noundef 37) #4
  store i32 %371, ptr %3, align 4
  br label %378

372:                                              ; preds = %363
  store i32 1, ptr %3, align 4
  br label %378

373:                                              ; preds = %320, %312, %223, %216, %69
  %374 = load ptr, ptr %4, align 8
  %375 = call i32 @stb_vorbis_seek_start(ptr noundef %374) #4
  %376 = load ptr, ptr %4, align 8
  %377 = call i32 @error(ptr noundef %376, i32 noundef 37) #4
  store i32 %377, ptr %3, align 4
  br label %378

378:                                              ; preds = %373, %372, %369, %362, %268, %106, %92, %91, %88, %33, %26
  %379 = load i32, ptr %3, align 4
  ret i32 %379
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @peek_decode_initial(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store ptr %2, ptr %10, align 8
  store ptr %3, ptr %11, align 8
  store ptr %4, ptr %12, align 8
  store ptr %5, ptr %13, align 8
  %16 = load ptr, ptr %8, align 8
  %17 = load ptr, ptr %9, align 8
  %18 = load ptr, ptr %10, align 8
  %19 = load ptr, ptr %11, align 8
  %20 = load ptr, ptr %12, align 8
  %21 = load ptr, ptr %13, align 8
  %22 = call i32 @vorbis_decode_initial(ptr noundef %16, ptr noundef %17, ptr noundef %18, ptr noundef %19, ptr noundef %20, ptr noundef %21) #4
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %25, label %24

24:                                               ; preds = %6
  store i32 0, ptr %7, align 4
  br label %84

25:                                               ; preds = %6
  %26 = load ptr, ptr %8, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 37
  %28 = load i32, ptr %27, align 8
  %29 = sub nsw i32 %28, 1
  %30 = call i32 @ilog(i32 noundef %29) #4
  %31 = add nsw i32 1, %30
  store i32 %31, ptr %14, align 4
  %32 = load ptr, ptr %8, align 8
  %33 = getelementptr inbounds %struct.stb_vorbis, ptr %32, i32 0, i32 38
  %34 = load ptr, ptr %13, align 8
  %35 = load i32, ptr %34, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds [64 x %struct.Mode], ptr %33, i64 0, i64 %36
  %38 = getelementptr inbounds %struct.Mode, ptr %37, i32 0, i32 0
  %39 = load i8, ptr %38, align 2
  %40 = icmp ne i8 %39, 0
  br i1 %40, label %41, label %44

41:                                               ; preds = %25
  %42 = load i32, ptr %14, align 4
  %43 = add nsw i32 %42, 2
  store i32 %43, ptr %14, align 4
  br label %44

44:                                               ; preds = %41, %25
  %45 = load i32, ptr %14, align 4
  %46 = add nsw i32 %45, 7
  %47 = sdiv i32 %46, 8
  store i32 %47, ptr %15, align 4
  %48 = load i32, ptr %15, align 4
  %49 = trunc i32 %48 to i8
  %50 = zext i8 %49 to i32
  %51 = load ptr, ptr %8, align 8
  %52 = getelementptr inbounds %struct.stb_vorbis, ptr %51, i32 0, i32 59
  %53 = load i8, ptr %52, align 4
  %54 = zext i8 %53 to i32
  %55 = add nsw i32 %54, %50
  %56 = trunc i32 %55 to i8
  store i8 %56, ptr %52, align 4
  %57 = load i32, ptr %15, align 4
  %58 = load ptr, ptr %8, align 8
  %59 = getelementptr inbounds %struct.stb_vorbis, ptr %58, i32 0, i32 66
  %60 = load i32, ptr %59, align 4
  %61 = sub nsw i32 %60, %57
  store i32 %61, ptr %59, align 4
  %62 = load ptr, ptr %8, align 8
  %63 = load i32, ptr %15, align 4
  %64 = sub nsw i32 0, %63
  call void @skip(ptr noundef %62, i32 noundef %64) #4
  %65 = load ptr, ptr %8, align 8
  %66 = getelementptr inbounds %struct.stb_vorbis, ptr %65, i32 0, i32 61
  %67 = load i32, ptr %66, align 8
  %68 = icmp eq i32 %67, -1
  br i1 %68, label %69, label %76

69:                                               ; preds = %44
  %70 = load ptr, ptr %8, align 8
  %71 = getelementptr inbounds %struct.stb_vorbis, ptr %70, i32 0, i32 56
  %72 = load i32, ptr %71, align 8
  %73 = sub nsw i32 %72, 1
  %74 = load ptr, ptr %8, align 8
  %75 = getelementptr inbounds %struct.stb_vorbis, ptr %74, i32 0, i32 61
  store i32 %73, ptr %75, align 8
  br label %81

76:                                               ; preds = %44
  %77 = load ptr, ptr %8, align 8
  %78 = getelementptr inbounds %struct.stb_vorbis, ptr %77, i32 0, i32 61
  %79 = load i32, ptr %78, align 8
  %80 = add nsw i32 %79, -1
  store i32 %80, ptr %78, align 8
  br label %81

81:                                               ; preds = %76, %69
  %82 = load ptr, ptr %8, align 8
  %83 = getelementptr inbounds %struct.stb_vorbis, ptr %82, i32 0, i32 65
  store i32 0, ptr %83, align 8
  store i32 1, ptr %7, align 4
  br label %84

84:                                               ; preds = %81, %24
  %85 = load i32, ptr %7, align 4
  ret i32 %85
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_pump_first_frame(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %7 = load ptr, ptr %2, align 8
  %8 = call i32 @vorbis_decode_packet(ptr noundef %7, ptr noundef %3, ptr noundef %5, ptr noundef %4) #4
  store i32 %8, ptr %6, align 4
  %9 = load i32, ptr %6, align 4
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %11, label %17

11:                                               ; preds = %1
  %12 = load ptr, ptr %2, align 8
  %13 = load i32, ptr %3, align 4
  %14 = load i32, ptr %5, align 4
  %15 = load i32, ptr %4, align 4
  %16 = call i32 @vorbis_finish_frame(ptr noundef %12, i32 noundef %13, i32 noundef %14, i32 noundef %15) #4
  br label %17

17:                                               ; preds = %11, %1
  %18 = load ptr, ptr %2, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 47
  store i64 0, ptr %19, align 8
  %20 = load ptr, ptr %2, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 48
  store i32 1, ptr %21, align 8
  %22 = load i32, ptr %6, align 4
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @maybe_start_packet(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stb_vorbis, ptr %5, i32 0, i32 61
  %7 = load i32, ptr %6, align 8
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %68

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = call zeroext i8 @get8(ptr noundef %10) #4
  %12 = zext i8 %11 to i32
  store i32 %12, ptr %4, align 4
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 22
  %15 = load i32, ptr %14, align 8
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %9
  store i32 0, ptr %2, align 4
  br label %71

18:                                               ; preds = %9
  %19 = load i32, ptr %4, align 4
  %20 = icmp ne i32 79, %19
  br i1 %20, label %21, label %24

21:                                               ; preds = %18
  %22 = load ptr, ptr %3, align 8
  %23 = call i32 @error(ptr noundef %22, i32 noundef 30) #4
  store i32 %23, ptr %2, align 4
  br label %71

24:                                               ; preds = %18
  %25 = load ptr, ptr %3, align 8
  %26 = call zeroext i8 @get8(ptr noundef %25) #4
  %27 = zext i8 %26 to i32
  %28 = icmp ne i32 103, %27
  br i1 %28, label %29, label %32

29:                                               ; preds = %24
  %30 = load ptr, ptr %3, align 8
  %31 = call i32 @error(ptr noundef %30, i32 noundef 30) #4
  store i32 %31, ptr %2, align 4
  br label %71

32:                                               ; preds = %24
  %33 = load ptr, ptr %3, align 8
  %34 = call zeroext i8 @get8(ptr noundef %33) #4
  %35 = zext i8 %34 to i32
  %36 = icmp ne i32 103, %35
  br i1 %36, label %37, label %40

37:                                               ; preds = %32
  %38 = load ptr, ptr %3, align 8
  %39 = call i32 @error(ptr noundef %38, i32 noundef 30) #4
  store i32 %39, ptr %2, align 4
  br label %71

40:                                               ; preds = %32
  %41 = load ptr, ptr %3, align 8
  %42 = call zeroext i8 @get8(ptr noundef %41) #4
  %43 = zext i8 %42 to i32
  %44 = icmp ne i32 83, %43
  br i1 %44, label %45, label %48

45:                                               ; preds = %40
  %46 = load ptr, ptr %3, align 8
  %47 = call i32 @error(ptr noundef %46, i32 noundef 30) #4
  store i32 %47, ptr %2, align 4
  br label %71

48:                                               ; preds = %40
  %49 = load ptr, ptr %3, align 8
  %50 = call i32 @start_page_no_capturepattern(ptr noundef %49) #4
  %51 = icmp ne i32 %50, 0
  br i1 %51, label %53, label %52

52:                                               ; preds = %48
  store i32 0, ptr %2, align 4
  br label %71

53:                                               ; preds = %48
  %54 = load ptr, ptr %3, align 8
  %55 = getelementptr inbounds %struct.stb_vorbis, ptr %54, i32 0, i32 58
  %56 = load i8, ptr %55, align 1
  %57 = zext i8 %56 to i32
  %58 = and i32 %57, 1
  %59 = icmp ne i32 %58, 0
  br i1 %59, label %60, label %67

60:                                               ; preds = %53
  %61 = load ptr, ptr %3, align 8
  %62 = getelementptr inbounds %struct.stb_vorbis, ptr %61, i32 0, i32 62
  store i32 0, ptr %62, align 4
  %63 = load ptr, ptr %3, align 8
  %64 = getelementptr inbounds %struct.stb_vorbis, ptr %63, i32 0, i32 59
  store i8 0, ptr %64, align 4
  %65 = load ptr, ptr %3, align 8
  %66 = call i32 @error(ptr noundef %65, i32 noundef 32) #4
  store i32 %66, ptr %2, align 4
  br label %71

67:                                               ; preds = %53
  br label %68

68:                                               ; preds = %67, %1
  %69 = load ptr, ptr %3, align 8
  %70 = call i32 @start_packet(ptr noundef %69) #4
  store i32 %70, ptr %2, align 4
  br label %71

71:                                               ; preds = %68, %60, %52, %45, %37, %29, %21, %17
  %72 = load i32, ptr %2, align 4
  ret i32 %72
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @flush_packet(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  br label %3

3:                                                ; preds = %7, %1
  %4 = load ptr, ptr %2, align 8
  %5 = call i32 @get8_packet_raw(ptr noundef %4) #4
  %6 = icmp ne i32 %5, -1
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  br label %3, !llvm.loop !75

8:                                                ; preds = %3
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_seek(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr %4, align 4
  %7 = zext i32 %6 to i64
  %8 = call i32 @stb_vorbis_seek64(ptr noundef %5, i64 noundef %7) #4
  ret i32 %8
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_seek64(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i64, ptr %5, align 8
  %10 = call i32 @stb_vorbis_seek_frame64(ptr noundef %8, i64 noundef %9) #4
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %2
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 48
  store i32 0, ptr %14, align 8
  store i32 0, ptr %3, align 4
  br label %41

15:                                               ; preds = %2
  %16 = load i64, ptr %5, align 8
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds %struct.stb_vorbis, ptr %17, i32 0, i32 45
  %19 = load i64, ptr %18, align 8
  %20 = icmp ne i64 %16, %19
  br i1 %20, label %21, label %35

21:                                               ; preds = %15
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 45
  %24 = load i64, ptr %23, align 8
  store i64 %24, ptr %7, align 8
  %25 = load ptr, ptr %4, align 8
  %26 = call i32 @stb_vorbis_get_frame_float(ptr noundef %25, ptr noundef %6, ptr noundef null) #4
  %27 = load i64, ptr %5, align 8
  %28 = load i64, ptr %7, align 8
  %29 = sub nsw i64 %27, %28
  %30 = trunc i64 %29 to i32
  %31 = load ptr, ptr %4, align 8
  %32 = getelementptr inbounds %struct.stb_vorbis, ptr %31, i32 0, i32 73
  %33 = load i32, ptr %32, align 8
  %34 = add nsw i32 %33, %30
  store i32 %34, ptr %32, align 8
  br label %35

35:                                               ; preds = %21, %15
  %36 = load ptr, ptr %4, align 8
  %37 = getelementptr inbounds %struct.stb_vorbis, ptr %36, i32 0, i32 48
  store i32 1, ptr %37, align 8
  %38 = load i64, ptr %5, align 8
  %39 = load ptr, ptr %4, align 8
  %40 = getelementptr inbounds %struct.stb_vorbis, ptr %39, i32 0, i32 47
  store i64 %38, ptr %40, align 8
  store i32 1, ptr %3, align 4
  br label %41

41:                                               ; preds = %35, %12
  %42 = load i32, ptr %3, align 4
  ret i32 %42
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_frame_float(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds %struct.stb_vorbis, ptr %12, i32 0, i32 15
  %14 = load i8, ptr %13, align 4
  %15 = icmp ne i8 %14, 0
  br i1 %15, label %16, label %19

16:                                               ; preds = %3
  %17 = load ptr, ptr %5, align 8
  %18 = call i32 @error(ptr noundef %17, i32 noundef 2) #4
  store i32 %18, ptr %4, align 4
  br label %84

19:                                               ; preds = %3
  %20 = load ptr, ptr %5, align 8
  %21 = call i32 @vorbis_decode_packet(ptr noundef %20, ptr noundef %8, ptr noundef %10, ptr noundef %9) #4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %28, label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 74
  store i32 0, ptr %25, align 4
  %26 = load ptr, ptr %5, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 73
  store i32 0, ptr %27, align 8
  store i32 0, ptr %4, align 4
  br label %84

28:                                               ; preds = %19
  %29 = load ptr, ptr %5, align 8
  %30 = load i32, ptr %8, align 4
  %31 = load i32, ptr %10, align 4
  %32 = load i32, ptr %9, align 4
  %33 = call i32 @vorbis_finish_frame(ptr noundef %29, i32 noundef %30, i32 noundef %31, i32 noundef %32) #4
  store i32 %33, ptr %8, align 4
  store i32 0, ptr %11, align 4
  br label %34

34:                                               ; preds = %55, %28
  %35 = load i32, ptr %11, align 4
  %36 = load ptr, ptr %5, align 8
  %37 = getelementptr inbounds %struct.stb_vorbis, ptr %36, i32 0, i32 1
  %38 = load i32, ptr %37, align 4
  %39 = icmp slt i32 %35, %38
  br i1 %39, label %40, label %58

40:                                               ; preds = %34
  %41 = load ptr, ptr %5, align 8
  %42 = getelementptr inbounds %struct.stb_vorbis, ptr %41, i32 0, i32 40
  %43 = load i32, ptr %11, align 4
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds [16 x ptr], ptr %42, i64 0, i64 %44
  %46 = load ptr, ptr %45, align 8
  %47 = load i32, ptr %10, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds float, ptr %46, i64 %48
  %50 = load ptr, ptr %5, align 8
  %51 = getelementptr inbounds %struct.stb_vorbis, ptr %50, i32 0, i32 41
  %52 = load i32, ptr %11, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds [16 x ptr], ptr %51, i64 0, i64 %53
  store ptr %49, ptr %54, align 8
  br label %55

55:                                               ; preds = %40
  %56 = load i32, ptr %11, align 4
  %57 = add nsw i32 %56, 1
  store i32 %57, ptr %11, align 4
  br label %34, !llvm.loop !76

58:                                               ; preds = %34
  %59 = load i32, ptr %10, align 4
  %60 = load ptr, ptr %5, align 8
  %61 = getelementptr inbounds %struct.stb_vorbis, ptr %60, i32 0, i32 73
  store i32 %59, ptr %61, align 8
  %62 = load i32, ptr %10, align 4
  %63 = load i32, ptr %8, align 4
  %64 = add nsw i32 %62, %63
  %65 = load ptr, ptr %5, align 8
  %66 = getelementptr inbounds %struct.stb_vorbis, ptr %65, i32 0, i32 74
  store i32 %64, ptr %66, align 4
  %67 = load ptr, ptr %6, align 8
  %68 = icmp ne ptr %67, null
  br i1 %68, label %69, label %74

69:                                               ; preds = %58
  %70 = load ptr, ptr %5, align 8
  %71 = getelementptr inbounds %struct.stb_vorbis, ptr %70, i32 0, i32 1
  %72 = load i32, ptr %71, align 4
  %73 = load ptr, ptr %6, align 8
  store i32 %72, ptr %73, align 4
  br label %74

74:                                               ; preds = %69, %58
  %75 = load ptr, ptr %7, align 8
  %76 = icmp ne ptr %75, null
  br i1 %76, label %77, label %82

77:                                               ; preds = %74
  %78 = load ptr, ptr %5, align 8
  %79 = getelementptr inbounds %struct.stb_vorbis, ptr %78, i32 0, i32 41
  %80 = getelementptr inbounds [16 x ptr], ptr %79, i64 0, i64 0
  %81 = load ptr, ptr %7, align 8
  store ptr %80, ptr %81, align 8
  br label %82

82:                                               ; preds = %77, %74
  %83 = load i32, ptr %8, align 4
  store i32 %83, ptr %4, align 4
  br label %84

84:                                               ; preds = %82, %23, %16
  %85 = load i32, ptr %4, align 4
  ret i32 %85
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_seek_start(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 15
  %6 = load i8, ptr %5, align 4
  %7 = icmp ne i8 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = call i32 @error(ptr noundef %9, i32 noundef 2) #4
  store i32 %10, ptr %2, align 4
  br label %26

11:                                               ; preds = %1
  %12 = load ptr, ptr %3, align 8
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 16
  %15 = load i32, ptr %14, align 8
  %16 = zext i32 %15 to i64
  %17 = call i32 @set_file_offset(ptr noundef %12, i64 noundef %16) #4
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 43
  store i32 0, ptr %19, align 8
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 60
  store i8 1, ptr %21, align 1
  %22 = load ptr, ptr %3, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 61
  store i32 -1, ptr %23, align 8
  %24 = load ptr, ptr %3, align 8
  %25 = call i32 @vorbis_pump_first_frame(ptr noundef %24) #4
  store i32 %25, ptr %2, align 4
  br label %26

26:                                               ; preds = %11, %8
  %27 = load i32, ptr %2, align 4
  ret i32 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @set_file_offset(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds %struct.stb_vorbis, ptr %6, i32 0, i32 15
  %8 = load i8, ptr %7, align 4
  %9 = icmp ne i8 %8, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %2
  store i32 0, ptr %3, align 4
  br label %76

11:                                               ; preds = %2
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds %struct.stb_vorbis, ptr %12, i32 0, i32 22
  store i32 0, ptr %13, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis, ptr %14, i32 0, i32 11
  %16 = load ptr, ptr %15, align 8
  %17 = icmp ne ptr %16, null
  br i1 %17, label %18, label %41

18:                                               ; preds = %11
  %19 = load i64, ptr %5, align 8
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 14
  %22 = load i32, ptr %21, align 8
  %23 = zext i32 %22 to i64
  %24 = icmp sge i64 %19, %23
  br i1 %24, label %25, label %33

25:                                               ; preds = %18
  %26 = load ptr, ptr %4, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 13
  %28 = load ptr, ptr %27, align 8
  %29 = load ptr, ptr %4, align 8
  %30 = getelementptr inbounds %struct.stb_vorbis, ptr %29, i32 0, i32 11
  store ptr %28, ptr %30, align 8
  %31 = load ptr, ptr %4, align 8
  %32 = getelementptr inbounds %struct.stb_vorbis, ptr %31, i32 0, i32 22
  store i32 1, ptr %32, align 8
  store i32 0, ptr %3, align 4
  br label %76

33:                                               ; preds = %18
  %34 = load ptr, ptr %4, align 8
  %35 = getelementptr inbounds %struct.stb_vorbis, ptr %34, i32 0, i32 12
  %36 = load ptr, ptr %35, align 8
  %37 = load i64, ptr %5, align 8
  %38 = getelementptr inbounds i8, ptr %36, i64 %37
  %39 = load ptr, ptr %4, align 8
  %40 = getelementptr inbounds %struct.stb_vorbis, ptr %39, i32 0, i32 11
  store ptr %38, ptr %40, align 8
  store i32 1, ptr %3, align 4
  br label %76

41:                                               ; preds = %11
  %42 = load i64, ptr %5, align 8
  %43 = icmp slt i64 %42, 0
  br i1 %43, label %47, label %44

44:                                               ; preds = %41
  %45 = load i64, ptr %5, align 8
  %46 = icmp sgt i64 %45, 4611686018427387904
  br i1 %46, label %47, label %50

47:                                               ; preds = %44, %41
  store i64 -1, ptr %5, align 8
  %48 = load ptr, ptr %4, align 8
  %49 = getelementptr inbounds %struct.stb_vorbis, ptr %48, i32 0, i32 22
  store i32 1, ptr %49, align 8
  br label %57

50:                                               ; preds = %44
  %51 = load ptr, ptr %4, align 8
  %52 = getelementptr inbounds %struct.stb_vorbis, ptr %51, i32 0, i32 9
  %53 = load i32, ptr %52, align 8
  %54 = zext i32 %53 to i64
  %55 = load i64, ptr %5, align 8
  %56 = add nsw i64 %55, %54
  store i64 %56, ptr %5, align 8
  br label %57

57:                                               ; preds = %50, %47
  %58 = load ptr, ptr %4, align 8
  %59 = getelementptr inbounds %struct.stb_vorbis, ptr %58, i32 0, i32 8
  %60 = load ptr, ptr %59, align 8
  %61 = load i64, ptr %5, align 8
  %62 = call i32 @fseek(ptr noundef %60, i64 noundef %61, i32 noundef 0) #4
  %63 = icmp ne i32 %62, 0
  br i1 %63, label %65, label %64

64:                                               ; preds = %57
  store i32 1, ptr %3, align 4
  br label %76

65:                                               ; preds = %57
  %66 = load ptr, ptr %4, align 8
  %67 = getelementptr inbounds %struct.stb_vorbis, ptr %66, i32 0, i32 22
  store i32 1, ptr %67, align 8
  %68 = load ptr, ptr %4, align 8
  %69 = getelementptr inbounds %struct.stb_vorbis, ptr %68, i32 0, i32 8
  %70 = load ptr, ptr %69, align 8
  %71 = load ptr, ptr %4, align 8
  %72 = getelementptr inbounds %struct.stb_vorbis, ptr %71, i32 0, i32 9
  %73 = load i32, ptr %72, align 8
  %74 = zext i32 %73 to i64
  %75 = call i32 @fseek(ptr noundef %70, i64 noundef %74, i32 noundef 2) #4
  store i32 0, ptr %3, align 4
  br label %76

76:                                               ; preds = %65, %64, %33, %25, %10
  %77 = load i32, ptr %3, align 4
  ret i32 %77
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_stream_length_in_samples(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = call i64 @stb_vorbis_stream_length_in_samples64(ptr noundef %5) #4
  store i64 %6, ptr %4, align 8
  %7 = load i64, ptr %4, align 8
  %8 = icmp sgt i64 %7, 4294967295
  br i1 %8, label %9, label %10

9:                                                ; preds = %1
  store i32 -1, ptr %2, align 4
  br label %13

10:                                               ; preds = %1
  %11 = load i64, ptr %4, align 8
  %12 = trunc i64 %11 to i32
  store i32 %12, ptr %2, align 4
  br label %13

13:                                               ; preds = %10, %9
  %14 = load i32, ptr %2, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @stb_vorbis_stream_length_in_samples64(ptr noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca i64, align 8
  %10 = alloca [6 x i8], align 1
  store ptr %0, ptr %3, align 8
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 15
  %13 = load i8, ptr %12, align 4
  %14 = icmp ne i8 %13, 0
  br i1 %14, label %15, label %19

15:                                               ; preds = %1
  %16 = load ptr, ptr %3, align 8
  %17 = call i32 @error(ptr noundef %16, i32 noundef 2) #4
  %18 = sext i32 %17 to i64
  store i64 %18, ptr %2, align 8
  br label %131

19:                                               ; preds = %1
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 39
  %22 = load i64, ptr %21, align 8
  %23 = icmp ne i64 %22, 0
  br i1 %23, label %119, label %24

24:                                               ; preds = %19
  %25 = load ptr, ptr %3, align 8
  %26 = call i32 @stb_vorbis_get_file_offset(ptr noundef %25) #4
  store i32 %26, ptr %4, align 4
  %27 = load ptr, ptr %3, align 8
  %28 = getelementptr inbounds %struct.stb_vorbis, ptr %27, i32 0, i32 14
  %29 = load i32, ptr %28, align 8
  %30 = icmp uge i32 %29, 65536
  br i1 %30, label %31, label %45

31:                                               ; preds = %24
  %32 = load ptr, ptr %3, align 8
  %33 = getelementptr inbounds %struct.stb_vorbis, ptr %32, i32 0, i32 14
  %34 = load i32, ptr %33, align 8
  %35 = sub i32 %34, 65536
  %36 = load ptr, ptr %3, align 8
  %37 = getelementptr inbounds %struct.stb_vorbis, ptr %36, i32 0, i32 16
  %38 = load i32, ptr %37, align 8
  %39 = icmp uge i32 %35, %38
  br i1 %39, label %40, label %45

40:                                               ; preds = %31
  %41 = load ptr, ptr %3, align 8
  %42 = getelementptr inbounds %struct.stb_vorbis, ptr %41, i32 0, i32 14
  %43 = load i32, ptr %42, align 8
  %44 = sub i32 %43, 65536
  store i32 %44, ptr %5, align 4
  br label %49

45:                                               ; preds = %31, %24
  %46 = load ptr, ptr %3, align 8
  %47 = getelementptr inbounds %struct.stb_vorbis, ptr %46, i32 0, i32 16
  %48 = load i32, ptr %47, align 8
  store i32 %48, ptr %5, align 4
  br label %49

49:                                               ; preds = %45, %40
  %50 = load ptr, ptr %3, align 8
  %51 = load i32, ptr %5, align 4
  %52 = zext i32 %51 to i64
  %53 = call i32 @set_file_offset(ptr noundef %50, i64 noundef %52) #4
  %54 = load ptr, ptr %3, align 8
  %55 = call i32 @vorbis_find_page(ptr noundef %54, ptr noundef %7, ptr noundef %8) #4
  %56 = icmp ne i32 %55, 0
  br i1 %56, label %62, label %57

57:                                               ; preds = %49
  %58 = load ptr, ptr %3, align 8
  %59 = getelementptr inbounds %struct.stb_vorbis, ptr %58, i32 0, i32 23
  store i32 36, ptr %59, align 4
  %60 = load ptr, ptr %3, align 8
  %61 = getelementptr inbounds %struct.stb_vorbis, ptr %60, i32 0, i32 39
  store i64 -1, ptr %61, align 8
  br label %114

62:                                               ; preds = %49
  %63 = load ptr, ptr %3, align 8
  %64 = call i32 @stb_vorbis_get_file_offset(ptr noundef %63) #4
  store i32 %64, ptr %6, align 4
  br label %65

65:                                               ; preds = %77, %62
  %66 = load i64, ptr %8, align 8
  %67 = icmp ne i64 %66, 0
  %68 = xor i1 %67, true
  br i1 %68, label %69, label %80

69:                                               ; preds = %65
  %70 = load ptr, ptr %3, align 8
  %71 = load i64, ptr %7, align 8
  %72 = call i32 @set_file_offset(ptr noundef %70, i64 noundef %71) #4
  %73 = load ptr, ptr %3, align 8
  %74 = call i32 @vorbis_find_page(ptr noundef %73, ptr noundef %7, ptr noundef %8) #4
  %75 = icmp ne i32 %74, 0
  br i1 %75, label %77, label %76

76:                                               ; preds = %69
  br label %80

77:                                               ; preds = %69
  %78 = load ptr, ptr %3, align 8
  %79 = call i32 @stb_vorbis_get_file_offset(ptr noundef %78) #4
  store i32 %79, ptr %6, align 4
  br label %65, !llvm.loop !77

80:                                               ; preds = %76, %65
  %81 = load ptr, ptr %3, align 8
  %82 = load i32, ptr %6, align 4
  %83 = zext i32 %82 to i64
  %84 = call i32 @set_file_offset(ptr noundef %81, i64 noundef %83) #4
  %85 = load ptr, ptr %3, align 8
  %86 = getelementptr inbounds [6 x i8], ptr %10, i64 0, i64 0
  %87 = call i32 @getn(ptr noundef %85, ptr noundef %86, i32 noundef 6) #4
  %88 = load ptr, ptr %3, align 8
  %89 = call i64 @get64(ptr noundef %88) #4
  store i64 %89, ptr %9, align 8
  %90 = load i64, ptr %9, align 8
  %91 = icmp eq i64 %90, -1
  br i1 %91, label %92, label %97

92:                                               ; preds = %80
  %93 = load ptr, ptr %3, align 8
  %94 = getelementptr inbounds %struct.stb_vorbis, ptr %93, i32 0, i32 23
  store i32 36, ptr %94, align 4
  %95 = load ptr, ptr %3, align 8
  %96 = getelementptr inbounds %struct.stb_vorbis, ptr %95, i32 0, i32 39
  store i64 -1, ptr %96, align 8
  br label %114

97:                                               ; preds = %80
  %98 = load i64, ptr %9, align 8
  %99 = load ptr, ptr %3, align 8
  %100 = getelementptr inbounds %struct.stb_vorbis, ptr %99, i32 0, i32 39
  store i64 %98, ptr %100, align 8
  %101 = load i32, ptr %6, align 4
  %102 = zext i32 %101 to i64
  %103 = load ptr, ptr %3, align 8
  %104 = getelementptr inbounds %struct.stb_vorbis, ptr %103, i32 0, i32 18
  %105 = getelementptr inbounds %struct.ProbedPage, ptr %104, i32 0, i32 0
  store i64 %102, ptr %105, align 8
  %106 = load i64, ptr %7, align 8
  %107 = load ptr, ptr %3, align 8
  %108 = getelementptr inbounds %struct.stb_vorbis, ptr %107, i32 0, i32 18
  %109 = getelementptr inbounds %struct.ProbedPage, ptr %108, i32 0, i32 1
  store i64 %106, ptr %109, align 8
  %110 = load i64, ptr %9, align 8
  %111 = load ptr, ptr %3, align 8
  %112 = getelementptr inbounds %struct.stb_vorbis, ptr %111, i32 0, i32 18
  %113 = getelementptr inbounds %struct.ProbedPage, ptr %112, i32 0, i32 2
  store i64 %110, ptr %113, align 8
  br label %114

114:                                              ; preds = %97, %92, %57
  %115 = load ptr, ptr %3, align 8
  %116 = load i32, ptr %4, align 4
  %117 = zext i32 %116 to i64
  %118 = call i32 @set_file_offset(ptr noundef %115, i64 noundef %117) #4
  br label %119

119:                                              ; preds = %114, %19
  %120 = load ptr, ptr %3, align 8
  %121 = getelementptr inbounds %struct.stb_vorbis, ptr %120, i32 0, i32 39
  %122 = load i64, ptr %121, align 8
  %123 = icmp eq i64 %122, -1
  br i1 %123, label %124, label %125

124:                                              ; preds = %119
  br label %129

125:                                              ; preds = %119
  %126 = load ptr, ptr %3, align 8
  %127 = getelementptr inbounds %struct.stb_vorbis, ptr %126, i32 0, i32 39
  %128 = load i64, ptr %127, align 8
  br label %129

129:                                              ; preds = %125, %124
  %130 = phi i64 [ 0, %124 ], [ %128, %125 ]
  store i64 %130, ptr %2, align 8
  br label %131

131:                                              ; preds = %129, %15
  %132 = load i64, ptr %2, align 8
  ret i64 %132
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_find_page(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca [27 x i8], align 16
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i8, align 1
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  br label %16

16:                                               ; preds = %230, %3
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds %struct.stb_vorbis, ptr %17, i32 0, i32 22
  %19 = load i32, ptr %18, align 8
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %16
  store i32 0, ptr %4, align 4
  br label %231

22:                                               ; preds = %16
  %23 = load ptr, ptr %5, align 8
  %24 = call zeroext i8 @get8(ptr noundef %23) #4
  %25 = zext i8 %24 to i32
  store i32 %25, ptr %8, align 4
  %26 = load i32, ptr %8, align 4
  %27 = icmp eq i32 %26, 79
  br i1 %27, label %28, label %230

28:                                               ; preds = %22
  %29 = load ptr, ptr %5, align 8
  %30 = call i32 @stb_vorbis_get_file_offset(ptr noundef %29) #4
  store i32 %30, ptr %9, align 4
  %31 = load i32, ptr %9, align 4
  %32 = sub i32 %31, 25
  %33 = load ptr, ptr %5, align 8
  %34 = getelementptr inbounds %struct.stb_vorbis, ptr %33, i32 0, i32 14
  %35 = load i32, ptr %34, align 8
  %36 = icmp ugt i32 %32, %35
  br i1 %36, label %37, label %38

37:                                               ; preds = %28
  store i32 0, ptr %4, align 4
  br label %231

38:                                               ; preds = %28
  store i32 1, ptr %10, align 4
  br label %39

39:                                               ; preds = %54, %38
  %40 = load i32, ptr %10, align 4
  %41 = icmp ult i32 %40, 4
  br i1 %41, label %42, label %57

42:                                               ; preds = %39
  %43 = load ptr, ptr %5, align 8
  %44 = call zeroext i8 @get8(ptr noundef %43) #4
  %45 = zext i8 %44 to i32
  %46 = load i32, ptr %10, align 4
  %47 = zext i32 %46 to i64
  %48 = getelementptr inbounds [4 x i8], ptr @ogg_page_header, i64 0, i64 %47
  %49 = load i8, ptr %48, align 1
  %50 = zext i8 %49 to i32
  %51 = icmp ne i32 %45, %50
  br i1 %51, label %52, label %53

52:                                               ; preds = %42
  br label %57

53:                                               ; preds = %42
  br label %54

54:                                               ; preds = %53
  %55 = load i32, ptr %10, align 4
  %56 = add i32 %55, 1
  store i32 %56, ptr %10, align 4
  br label %39, !llvm.loop !78

57:                                               ; preds = %52, %39
  %58 = load ptr, ptr %5, align 8
  %59 = getelementptr inbounds %struct.stb_vorbis, ptr %58, i32 0, i32 22
  %60 = load i32, ptr %59, align 8
  %61 = icmp ne i32 %60, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %57
  store i32 0, ptr %4, align 4
  br label %231

63:                                               ; preds = %57
  %64 = load i32, ptr %10, align 4
  %65 = icmp eq i32 %64, 4
  br i1 %65, label %66, label %224

66:                                               ; preds = %63
  store i32 0, ptr %10, align 4
  br label %67

67:                                               ; preds = %78, %66
  %68 = load i32, ptr %10, align 4
  %69 = icmp ult i32 %68, 4
  br i1 %69, label %70, label %81

70:                                               ; preds = %67
  %71 = load i32, ptr %10, align 4
  %72 = zext i32 %71 to i64
  %73 = getelementptr inbounds [4 x i8], ptr @ogg_page_header, i64 0, i64 %72
  %74 = load i8, ptr %73, align 1
  %75 = load i32, ptr %10, align 4
  %76 = zext i32 %75 to i64
  %77 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 %76
  store i8 %74, ptr %77, align 1
  br label %78

78:                                               ; preds = %70
  %79 = load i32, ptr %10, align 4
  %80 = add i32 %79, 1
  store i32 %80, ptr %10, align 4
  br label %67, !llvm.loop !79

81:                                               ; preds = %67
  br label %82

82:                                               ; preds = %91, %81
  %83 = load i32, ptr %10, align 4
  %84 = icmp ult i32 %83, 27
  br i1 %84, label %85, label %94

85:                                               ; preds = %82
  %86 = load ptr, ptr %5, align 8
  %87 = call zeroext i8 @get8(ptr noundef %86) #4
  %88 = load i32, ptr %10, align 4
  %89 = zext i32 %88 to i64
  %90 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 %89
  store i8 %87, ptr %90, align 1
  br label %91

91:                                               ; preds = %85
  %92 = load i32, ptr %10, align 4
  %93 = add i32 %92, 1
  store i32 %93, ptr %10, align 4
  br label %82, !llvm.loop !80

94:                                               ; preds = %82
  %95 = load ptr, ptr %5, align 8
  %96 = getelementptr inbounds %struct.stb_vorbis, ptr %95, i32 0, i32 22
  %97 = load i32, ptr %96, align 8
  %98 = icmp ne i32 %97, 0
  br i1 %98, label %99, label %100

99:                                               ; preds = %94
  store i32 0, ptr %4, align 4
  br label %231

100:                                              ; preds = %94
  %101 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 4
  %102 = load i8, ptr %101, align 4
  %103 = zext i8 %102 to i32
  %104 = icmp ne i32 %103, 0
  br i1 %104, label %105, label %106

105:                                              ; preds = %100
  br label %225

106:                                              ; preds = %100
  %107 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 22
  %108 = load i8, ptr %107, align 2
  %109 = zext i8 %108 to i32
  %110 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 23
  %111 = load i8, ptr %110, align 1
  %112 = zext i8 %111 to i32
  %113 = shl i32 %112, 8
  %114 = add nsw i32 %109, %113
  %115 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 24
  %116 = load i8, ptr %115, align 8
  %117 = zext i8 %116 to i32
  %118 = shl i32 %117, 16
  %119 = add nsw i32 %114, %118
  %120 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 25
  %121 = load i8, ptr %120, align 1
  %122 = zext i8 %121 to i32
  %123 = shl i32 %122, 24
  %124 = add i32 %119, %123
  store i32 %124, ptr %13, align 4
  store i32 22, ptr %10, align 4
  br label %125

125:                                              ; preds = %132, %106
  %126 = load i32, ptr %10, align 4
  %127 = icmp ult i32 %126, 26
  br i1 %127, label %128, label %135

128:                                              ; preds = %125
  %129 = load i32, ptr %10, align 4
  %130 = zext i32 %129 to i64
  %131 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 %130
  store i8 0, ptr %131, align 1
  br label %132

132:                                              ; preds = %128
  %133 = load i32, ptr %10, align 4
  %134 = add i32 %133, 1
  store i32 %134, ptr %10, align 4
  br label %125, !llvm.loop !81

135:                                              ; preds = %125
  store i32 0, ptr %12, align 4
  store i32 0, ptr %10, align 4
  br label %136

136:                                              ; preds = %146, %135
  %137 = load i32, ptr %10, align 4
  %138 = icmp ult i32 %137, 27
  br i1 %138, label %139, label %149

139:                                              ; preds = %136
  %140 = load i32, ptr %12, align 4
  %141 = load i32, ptr %10, align 4
  %142 = zext i32 %141 to i64
  %143 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 %142
  %144 = load i8, ptr %143, align 1
  %145 = call i32 @crc32_update(i32 noundef %140, i8 noundef zeroext %144) #4
  store i32 %145, ptr %12, align 4
  br label %146

146:                                              ; preds = %139
  %147 = load i32, ptr %10, align 4
  %148 = add i32 %147, 1
  store i32 %148, ptr %10, align 4
  br label %136, !llvm.loop !82

149:                                              ; preds = %136
  store i32 0, ptr %14, align 4
  store i32 0, ptr %10, align 4
  br label %150

150:                                              ; preds = %166, %149
  %151 = load i32, ptr %10, align 4
  %152 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 26
  %153 = load i8, ptr %152, align 2
  %154 = zext i8 %153 to i32
  %155 = icmp ult i32 %151, %154
  br i1 %155, label %156, label %169

156:                                              ; preds = %150
  %157 = load ptr, ptr %5, align 8
  %158 = call zeroext i8 @get8(ptr noundef %157) #4
  store i8 %158, ptr %15, align 1
  %159 = load i32, ptr %12, align 4
  %160 = load i8, ptr %15, align 1
  %161 = call i32 @crc32_update(i32 noundef %159, i8 noundef zeroext %160) #4
  store i32 %161, ptr %12, align 4
  %162 = load i8, ptr %15, align 1
  %163 = zext i8 %162 to i32
  %164 = load i32, ptr %14, align 4
  %165 = add i32 %164, %163
  store i32 %165, ptr %14, align 4
  br label %166

166:                                              ; preds = %156
  %167 = load i32, ptr %10, align 4
  %168 = add i32 %167, 1
  store i32 %168, ptr %10, align 4
  br label %150, !llvm.loop !83

169:                                              ; preds = %150
  %170 = load i32, ptr %14, align 4
  %171 = icmp ne i32 %170, 0
  br i1 %171, label %172, label %178

172:                                              ; preds = %169
  %173 = load ptr, ptr %5, align 8
  %174 = getelementptr inbounds %struct.stb_vorbis, ptr %173, i32 0, i32 22
  %175 = load i32, ptr %174, align 8
  %176 = icmp ne i32 %175, 0
  br i1 %176, label %177, label %178

177:                                              ; preds = %172
  store i32 0, ptr %4, align 4
  br label %231

178:                                              ; preds = %172, %169
  store i32 0, ptr %10, align 4
  br label %179

179:                                              ; preds = %188, %178
  %180 = load i32, ptr %10, align 4
  %181 = load i32, ptr %14, align 4
  %182 = icmp ult i32 %180, %181
  br i1 %182, label %183, label %191

183:                                              ; preds = %179
  %184 = load i32, ptr %12, align 4
  %185 = load ptr, ptr %5, align 8
  %186 = call zeroext i8 @get8(ptr noundef %185) #4
  %187 = call i32 @crc32_update(i32 noundef %184, i8 noundef zeroext %186) #4
  store i32 %187, ptr %12, align 4
  br label %188

188:                                              ; preds = %183
  %189 = load i32, ptr %10, align 4
  %190 = add i32 %189, 1
  store i32 %190, ptr %10, align 4
  br label %179, !llvm.loop !84

191:                                              ; preds = %179
  %192 = load i32, ptr %12, align 4
  %193 = load i32, ptr %13, align 4
  %194 = icmp eq i32 %192, %193
  br i1 %194, label %195, label %223

195:                                              ; preds = %191
  %196 = load ptr, ptr %6, align 8
  %197 = icmp ne ptr %196, null
  br i1 %197, label %198, label %203

198:                                              ; preds = %195
  %199 = load ptr, ptr %5, align 8
  %200 = call i32 @stb_vorbis_get_file_offset(ptr noundef %199) #4
  %201 = zext i32 %200 to i64
  %202 = load ptr, ptr %6, align 8
  store i64 %201, ptr %202, align 8
  br label %203

203:                                              ; preds = %198, %195
  %204 = load ptr, ptr %7, align 8
  %205 = icmp ne ptr %204, null
  br i1 %205, label %206, label %217

206:                                              ; preds = %203
  %207 = getelementptr inbounds [27 x i8], ptr %11, i64 0, i64 5
  %208 = load i8, ptr %207, align 1
  %209 = zext i8 %208 to i32
  %210 = and i32 %209, 4
  %211 = icmp ne i32 %210, 0
  br i1 %211, label %212, label %214

212:                                              ; preds = %206
  %213 = load ptr, ptr %7, align 8
  store i64 1, ptr %213, align 8
  br label %216

214:                                              ; preds = %206
  %215 = load ptr, ptr %7, align 8
  store i64 0, ptr %215, align 8
  br label %216

216:                                              ; preds = %214, %212
  br label %217

217:                                              ; preds = %216, %203
  %218 = load ptr, ptr %5, align 8
  %219 = load i32, ptr %9, align 4
  %220 = sub i32 %219, 1
  %221 = zext i32 %220 to i64
  %222 = call i32 @set_file_offset(ptr noundef %218, i64 noundef %221) #4
  store i32 1, ptr %4, align 4
  br label %231

223:                                              ; preds = %191
  br label %224

224:                                              ; preds = %223, %63
  br label %225

225:                                              ; preds = %224, %105
  %226 = load ptr, ptr %5, align 8
  %227 = load i32, ptr %9, align 4
  %228 = zext i32 %227 to i64
  %229 = call i32 @set_file_offset(ptr noundef %226, i64 noundef %228) #4
  br label %230

230:                                              ; preds = %225, %22
  br label %16

231:                                              ; preds = %217, %177, %99, %62, %37, %21
  %232 = load i32, ptr %4, align 4
  ret i32 %232
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @getn(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds %struct.stb_vorbis, ptr %8, i32 0, i32 11
  %10 = load ptr, ptr %9, align 8
  %11 = icmp ne ptr %10, null
  br i1 %11, label %12, label %40

12:                                               ; preds = %3
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 11
  %15 = load ptr, ptr %14, align 8
  %16 = load i32, ptr %7, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i8, ptr %15, i64 %17
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds %struct.stb_vorbis, ptr %19, i32 0, i32 13
  %21 = load ptr, ptr %20, align 8
  %22 = icmp ugt ptr %18, %21
  br i1 %22, label %23, label %26

23:                                               ; preds = %12
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 22
  store i32 1, ptr %25, align 8
  store i32 0, ptr %4, align 4
  br label %53

26:                                               ; preds = %12
  %27 = load ptr, ptr %6, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds %struct.stb_vorbis, ptr %28, i32 0, i32 11
  %30 = load ptr, ptr %29, align 8
  %31 = load i32, ptr %7, align 4
  %32 = sext i32 %31 to i64
  %33 = call ptr @memcpy(ptr noundef %27, ptr noundef %30, i64 noundef %32) #4
  %34 = load i32, ptr %7, align 4
  %35 = load ptr, ptr %5, align 8
  %36 = getelementptr inbounds %struct.stb_vorbis, ptr %35, i32 0, i32 11
  %37 = load ptr, ptr %36, align 8
  %38 = sext i32 %34 to i64
  %39 = getelementptr inbounds i8, ptr %37, i64 %38
  store ptr %39, ptr %36, align 8
  store i32 1, ptr %4, align 4
  br label %53

40:                                               ; preds = %3
  %41 = load ptr, ptr %6, align 8
  %42 = load i32, ptr %7, align 4
  %43 = sext i32 %42 to i64
  %44 = load ptr, ptr %5, align 8
  %45 = getelementptr inbounds %struct.stb_vorbis, ptr %44, i32 0, i32 8
  %46 = load ptr, ptr %45, align 8
  %47 = call i64 @fread(ptr noundef %41, i64 noundef %43, i64 noundef 1, ptr noundef %46) #4
  %48 = icmp eq i64 %47, 1
  br i1 %48, label %49, label %50

49:                                               ; preds = %40
  store i32 1, ptr %4, align 4
  br label %53

50:                                               ; preds = %40
  %51 = load ptr, ptr %5, align 8
  %52 = getelementptr inbounds %struct.stb_vorbis, ptr %51, i32 0, i32 22
  store i32 1, ptr %52, align 8
  store i32 0, ptr %4, align 4
  br label %53

53:                                               ; preds = %50, %49, %26, %23
  %54 = load i32, ptr %4, align 4
  ret i32 %54
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @get64(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
  store i64 0, ptr %4, align 8
  store i32 0, ptr %3, align 4
  br label %5

5:                                                ; preds = %17, %1
  %6 = load i32, ptr %3, align 4
  %7 = icmp slt i32 %6, 64
  br i1 %7, label %8, label %20

8:                                                ; preds = %5
  %9 = load ptr, ptr %2, align 8
  %10 = call zeroext i8 @get8(ptr noundef %9) #4
  %11 = zext i8 %10 to i64
  %12 = load i32, ptr %3, align 4
  %13 = zext i32 %12 to i64
  %14 = shl i64 %11, %13
  %15 = load i64, ptr %4, align 8
  %16 = add i64 %15, %14
  store i64 %16, ptr %4, align 8
  br label %17

17:                                               ; preds = %8
  %18 = load i32, ptr %3, align 4
  %19 = add nsw i32 %18, 8
  store i32 %19, ptr %3, align 4
  br label %5, !llvm.loop !85

20:                                               ; preds = %5
  %21 = load i64, ptr %4, align 8
  ret i64 %21
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_vorbis_stream_length_in_seconds(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call i64 @stb_vorbis_stream_length_in_samples64(ptr noundef %3) #4
  %5 = sitofp i64 %4 to float
  %6 = load ptr, ptr %2, align 8
  %7 = getelementptr inbounds %struct.stb_vorbis, ptr %6, i32 0, i32 0
  %8 = load i32, ptr %7, align 8
  %9 = uitofp i32 %8 to float
  %10 = fdiv float %5, %9
  ret float %10
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stb_vorbis_open_file_section(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca %struct.stb_vorbis, align 8
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store ptr %2, ptr %9, align 8
  store ptr %3, ptr %10, align 8
  store i32 %4, ptr %11, align 4
  %14 = load ptr, ptr %10, align 8
  call void @vorbis_init(ptr noundef %13, ptr noundef %14) #4
  %15 = load ptr, ptr %7, align 8
  %16 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 8
  store ptr %15, ptr %16, align 8
  %17 = load ptr, ptr %7, align 8
  %18 = call i64 @ftell(ptr noundef %17) #4
  %19 = trunc i64 %18 to i32
  %20 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 9
  store i32 %19, ptr %20, align 8
  %21 = load i32, ptr %11, align 4
  %22 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 14
  store i32 %21, ptr %22, align 8
  %23 = load i32, ptr %8, align 4
  %24 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 10
  store i32 %23, ptr %24, align 4
  %25 = call i32 @start_decoder(ptr noundef %13) #4
  %26 = icmp ne i32 %25, 0
  br i1 %26, label %27, label %37

27:                                               ; preds = %5
  %28 = call ptr @vorbis_alloc(ptr noundef %13) #4
  store ptr %28, ptr %12, align 8
  %29 = load ptr, ptr %12, align 8
  %30 = icmp ne ptr %29, null
  br i1 %30, label %31, label %36

31:                                               ; preds = %27
  %32 = load ptr, ptr %12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %32, ptr align 8 %13, i64 2024, i1 false)
  %33 = load ptr, ptr %12, align 8
  %34 = call i32 @vorbis_pump_first_frame(ptr noundef %33) #4
  %35 = load ptr, ptr %12, align 8
  store ptr %35, ptr %6, align 8
  br label %45

36:                                               ; preds = %27
  br label %37

37:                                               ; preds = %36, %5
  %38 = load ptr, ptr %9, align 8
  %39 = icmp ne ptr %38, null
  br i1 %39, label %40, label %44

40:                                               ; preds = %37
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 23
  %42 = load i32, ptr %41, align 4
  %43 = load ptr, ptr %9, align 8
  store i32 %42, ptr %43, align 4
  br label %44

44:                                               ; preds = %40, %37
  call void @vorbis_deinit(ptr noundef %13) #4
  store ptr null, ptr %6, align 8
  br label %45

45:                                               ; preds = %44, %31
  %46 = load ptr, ptr %6, align 8
  ret ptr %46
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stb_vorbis_open_file(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = call i64 @ftell(ptr noundef %11) #4
  %13 = trunc i64 %12 to i32
  store i32 %13, ptr %10, align 4
  %14 = load ptr, ptr %5, align 8
  %15 = call i32 @fseek(ptr noundef %14, i64 noundef 0, i32 noundef 2) #4
  %16 = load ptr, ptr %5, align 8
  %17 = call i64 @ftell(ptr noundef %16) #4
  %18 = load i32, ptr %10, align 4
  %19 = zext i32 %18 to i64
  %20 = sub nsw i64 %17, %19
  %21 = trunc i64 %20 to i32
  store i32 %21, ptr %9, align 4
  %22 = load ptr, ptr %5, align 8
  %23 = load i32, ptr %10, align 4
  %24 = zext i32 %23 to i64
  %25 = call i32 @fseek(ptr noundef %22, i64 noundef %24, i32 noundef 0) #4
  %26 = load ptr, ptr %5, align 8
  %27 = load i32, ptr %6, align 4
  %28 = load ptr, ptr %7, align 8
  %29 = load ptr, ptr %8, align 8
  %30 = load i32, ptr %9, align 4
  %31 = call ptr @stb_vorbis_open_file_section(ptr noundef %26, i32 noundef %27, ptr noundef %28, ptr noundef %29, i32 noundef %30) #4
  ret ptr %31
}

declare dso_local i32 @fseek(ptr noundef, i64 noundef, i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stb_vorbis_open_filename(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = call ptr @fopen(ptr noundef %9, ptr noundef @.str) #4
  store ptr %10, ptr %8, align 8
  %11 = load ptr, ptr %8, align 8
  %12 = icmp ne ptr %11, null
  br i1 %12, label %13, label %18

13:                                               ; preds = %3
  %14 = load ptr, ptr %8, align 8
  %15 = load ptr, ptr %6, align 8
  %16 = load ptr, ptr %7, align 8
  %17 = call ptr @stb_vorbis_open_file(ptr noundef %14, i32 noundef 1, ptr noundef %15, ptr noundef %16) #4
  store ptr %17, ptr %4, align 8
  br label %24

18:                                               ; preds = %3
  %19 = load ptr, ptr %6, align 8
  %20 = icmp ne ptr %19, null
  br i1 %20, label %21, label %23

21:                                               ; preds = %18
  %22 = load ptr, ptr %6, align 8
  store i32 6, ptr %22, align 4
  br label %23

23:                                               ; preds = %21, %18
  store ptr null, ptr %4, align 8
  br label %24

24:                                               ; preds = %23, %13
  %25 = load ptr, ptr %4, align 8
  ret ptr %25
}

declare dso_local ptr @fopen(ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stb_vorbis_open_memory(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca %struct.stb_vorbis, align 8
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = icmp ne ptr %12, null
  br i1 %13, label %20, label %14

14:                                               ; preds = %4
  %15 = load ptr, ptr %8, align 8
  %16 = icmp ne ptr %15, null
  br i1 %16, label %17, label %19

17:                                               ; preds = %14
  %18 = load ptr, ptr %8, align 8
  store i32 10, ptr %18, align 4
  br label %19

19:                                               ; preds = %17, %14
  store ptr null, ptr %5, align 8
  br label %60

20:                                               ; preds = %4
  %21 = load ptr, ptr %9, align 8
  call void @vorbis_init(ptr noundef %11, ptr noundef %21) #4
  %22 = load ptr, ptr %6, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 11
  store ptr %22, ptr %23, align 8
  %24 = load ptr, ptr %6, align 8
  %25 = load i32, ptr %7, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds i8, ptr %24, i64 %26
  %28 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 13
  store ptr %27, ptr %28, align 8
  %29 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 11
  %30 = load ptr, ptr %29, align 8
  %31 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 12
  store ptr %30, ptr %31, align 8
  %32 = load i32, ptr %7, align 4
  %33 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 14
  store i32 %32, ptr %33, align 8
  %34 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 15
  store i8 0, ptr %34, align 4
  %35 = call i32 @start_decoder(ptr noundef %11) #4
  %36 = icmp ne i32 %35, 0
  br i1 %36, label %37, label %52

37:                                               ; preds = %20
  %38 = call ptr @vorbis_alloc(ptr noundef %11) #4
  store ptr %38, ptr %10, align 8
  %39 = load ptr, ptr %10, align 8
  %40 = icmp ne ptr %39, null
  br i1 %40, label %41, label %51

41:                                               ; preds = %37
  %42 = load ptr, ptr %10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %42, ptr align 8 %11, i64 2024, i1 false)
  %43 = load ptr, ptr %10, align 8
  %44 = call i32 @vorbis_pump_first_frame(ptr noundef %43) #4
  %45 = load ptr, ptr %8, align 8
  %46 = icmp ne ptr %45, null
  br i1 %46, label %47, label %49

47:                                               ; preds = %41
  %48 = load ptr, ptr %8, align 8
  store i32 0, ptr %48, align 4
  br label %49

49:                                               ; preds = %47, %41
  %50 = load ptr, ptr %10, align 8
  store ptr %50, ptr %5, align 8
  br label %60

51:                                               ; preds = %37
  br label %52

52:                                               ; preds = %51, %20
  %53 = load ptr, ptr %8, align 8
  %54 = icmp ne ptr %53, null
  br i1 %54, label %55, label %59

55:                                               ; preds = %52
  %56 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 23
  %57 = load i32, ptr %56, align 4
  %58 = load ptr, ptr %8, align 8
  store i32 %57, ptr %58, align 4
  br label %59

59:                                               ; preds = %55, %52
  call void @vorbis_deinit(ptr noundef %11) #4
  store ptr null, ptr %5, align 8
  br label %60

60:                                               ; preds = %59, %49, %19
  %61 = load ptr, ptr %5, align 8
  ret ptr %61
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_frame_short(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  store ptr null, ptr %9, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = call i32 @stb_vorbis_get_frame_float(ptr noundef %11, ptr noundef null, ptr noundef %9) #4
  store i32 %12, ptr %10, align 4
  %13 = load i32, ptr %10, align 4
  %14 = load i32, ptr %8, align 4
  %15 = icmp sgt i32 %13, %14
  br i1 %15, label %16, label %18

16:                                               ; preds = %4
  %17 = load i32, ptr %8, align 4
  store i32 %17, ptr %10, align 4
  br label %18

18:                                               ; preds = %16, %4
  %19 = load i32, ptr %10, align 4
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %21, label %29

21:                                               ; preds = %18
  %22 = load i32, ptr %6, align 4
  %23 = load ptr, ptr %7, align 8
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 1
  %26 = load i32, ptr %25, align 4
  %27 = load ptr, ptr %9, align 8
  %28 = load i32, ptr %10, align 4
  call void @convert_samples_short(i32 noundef %22, ptr noundef %23, i32 noundef 0, i32 noundef %26, ptr noundef %27, i32 noundef 0, i32 noundef %28) #4
  br label %29

29:                                               ; preds = %21, %18
  %30 = load i32, ptr %10, align 4
  ret i32 %30
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @convert_samples_short(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  store i32 %0, ptr %8, align 4
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i32 %5, ptr %13, align 4
  store i32 %6, ptr %14, align 4
  %17 = load i32, ptr %8, align 4
  %18 = load i32, ptr %11, align 4
  %19 = icmp ne i32 %17, %18
  br i1 %19, label %20, label %55

20:                                               ; preds = %7
  %21 = load i32, ptr %8, align 4
  %22 = icmp sle i32 %21, 2
  br i1 %22, label %23, label %55

23:                                               ; preds = %20
  %24 = load i32, ptr %11, align 4
  %25 = icmp sle i32 %24, 6
  br i1 %25, label %26, label %55

26:                                               ; preds = %23
  store i32 0, ptr %15, align 4
  br label %27

27:                                               ; preds = %51, %26
  %28 = load i32, ptr %15, align 4
  %29 = load i32, ptr %8, align 4
  %30 = icmp slt i32 %28, %29
  br i1 %30, label %31, label %54

31:                                               ; preds = %27
  %32 = load i32, ptr %8, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds [3 x [2 x i32]], ptr @convert_samples_short.channel_selector, i64 0, i64 %33
  %35 = load i32, ptr %15, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds [2 x i32], ptr %34, i64 0, i64 %36
  %38 = load i32, ptr %37, align 4
  %39 = load ptr, ptr %9, align 8
  %40 = load i32, ptr %15, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds ptr, ptr %39, i64 %41
  %43 = load ptr, ptr %42, align 8
  %44 = load i32, ptr %10, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds i16, ptr %43, i64 %45
  %47 = load i32, ptr %11, align 4
  %48 = load ptr, ptr %12, align 8
  %49 = load i32, ptr %13, align 4
  %50 = load i32, ptr %14, align 4
  call void @compute_samples(i32 noundef %38, ptr noundef %46, i32 noundef %47, ptr noundef %48, i32 noundef %49, i32 noundef %50) #4
  br label %51

51:                                               ; preds = %31
  %52 = load i32, ptr %15, align 4
  %53 = add nsw i32 %52, 1
  store i32 %53, ptr %15, align 4
  br label %27, !llvm.loop !86

54:                                               ; preds = %27
  br label %112

55:                                               ; preds = %23, %20, %7
  %56 = load i32, ptr %8, align 4
  %57 = load i32, ptr %11, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %61

59:                                               ; preds = %55
  %60 = load i32, ptr %8, align 4
  br label %63

61:                                               ; preds = %55
  %62 = load i32, ptr %11, align 4
  br label %63

63:                                               ; preds = %61, %59
  %64 = phi i32 [ %60, %59 ], [ %62, %61 ]
  store i32 %64, ptr %16, align 4
  store i32 0, ptr %15, align 4
  br label %65

65:                                               ; preds = %87, %63
  %66 = load i32, ptr %15, align 4
  %67 = load i32, ptr %16, align 4
  %68 = icmp slt i32 %66, %67
  br i1 %68, label %69, label %90

69:                                               ; preds = %65
  %70 = load ptr, ptr %9, align 8
  %71 = load i32, ptr %15, align 4
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds ptr, ptr %70, i64 %72
  %74 = load ptr, ptr %73, align 8
  %75 = load i32, ptr %10, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i16, ptr %74, i64 %76
  %78 = load ptr, ptr %12, align 8
  %79 = load i32, ptr %15, align 4
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds ptr, ptr %78, i64 %80
  %82 = load ptr, ptr %81, align 8
  %83 = load i32, ptr %13, align 4
  %84 = sext i32 %83 to i64
  %85 = getelementptr inbounds float, ptr %82, i64 %84
  %86 = load i32, ptr %14, align 4
  call void @copy_samples(ptr noundef %77, ptr noundef %85, i32 noundef %86) #4
  br label %87

87:                                               ; preds = %69
  %88 = load i32, ptr %15, align 4
  %89 = add nsw i32 %88, 1
  store i32 %89, ptr %15, align 4
  br label %65, !llvm.loop !87

90:                                               ; preds = %65
  br label %91

91:                                               ; preds = %108, %90
  %92 = load i32, ptr %15, align 4
  %93 = load i32, ptr %8, align 4
  %94 = icmp slt i32 %92, %93
  br i1 %94, label %95, label %111

95:                                               ; preds = %91
  %96 = load ptr, ptr %9, align 8
  %97 = load i32, ptr %15, align 4
  %98 = sext i32 %97 to i64
  %99 = getelementptr inbounds ptr, ptr %96, i64 %98
  %100 = load ptr, ptr %99, align 8
  %101 = load i32, ptr %10, align 4
  %102 = sext i32 %101 to i64
  %103 = getelementptr inbounds i16, ptr %100, i64 %102
  %104 = load i32, ptr %14, align 4
  %105 = sext i32 %104 to i64
  %106 = mul i64 2, %105
  %107 = call ptr @memset(ptr noundef %103, i32 noundef 0, i64 noundef %106) #4
  br label %108

108:                                              ; preds = %95
  %109 = load i32, ptr %15, align 4
  %110 = add nsw i32 %109, 1
  store i32 %110, ptr %15, align 4
  br label %91, !llvm.loop !88

111:                                              ; preds = %91
  br label %112

112:                                              ; preds = %111, %54
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_frame_short_interleaved(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  %12 = load i32, ptr %7, align 4
  %13 = icmp eq i32 %12, 1
  br i1 %13, label %14, label %19

14:                                               ; preds = %4
  %15 = load ptr, ptr %6, align 8
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %9, align 4
  %18 = call i32 @stb_vorbis_get_frame_short(ptr noundef %15, i32 noundef %16, ptr noundef %8, i32 noundef %17) #4
  store i32 %18, ptr %5, align 4
  br label %44

19:                                               ; preds = %4
  %20 = load ptr, ptr %6, align 8
  %21 = call i32 @stb_vorbis_get_frame_float(ptr noundef %20, ptr noundef null, ptr noundef %10) #4
  store i32 %21, ptr %11, align 4
  %22 = load i32, ptr %11, align 4
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %24, label %42

24:                                               ; preds = %19
  %25 = load i32, ptr %11, align 4
  %26 = load i32, ptr %7, align 4
  %27 = mul nsw i32 %25, %26
  %28 = load i32, ptr %9, align 4
  %29 = icmp sgt i32 %27, %28
  br i1 %29, label %30, label %34

30:                                               ; preds = %24
  %31 = load i32, ptr %9, align 4
  %32 = load i32, ptr %7, align 4
  %33 = sdiv i32 %31, %32
  store i32 %33, ptr %11, align 4
  br label %34

34:                                               ; preds = %30, %24
  %35 = load i32, ptr %7, align 4
  %36 = load ptr, ptr %8, align 8
  %37 = load ptr, ptr %6, align 8
  %38 = getelementptr inbounds %struct.stb_vorbis, ptr %37, i32 0, i32 1
  %39 = load i32, ptr %38, align 4
  %40 = load ptr, ptr %10, align 8
  %41 = load i32, ptr %11, align 4
  call void @convert_channels_short_interleaved(i32 noundef %35, ptr noundef %36, i32 noundef %39, ptr noundef %40, i32 noundef 0, i32 noundef %41) #4
  br label %42

42:                                               ; preds = %34, %19
  %43 = load i32, ptr %11, align 4
  store i32 %43, ptr %5, align 4
  br label %44

44:                                               ; preds = %42, %14
  %45 = load i32, ptr %5, align 4
  ret i32 %45
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @convert_channels_short_interleaved(i32 noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store i32 %0, ptr %7, align 4
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store ptr %3, ptr %10, align 8
  store i32 %4, ptr %11, align 4
  store i32 %5, ptr %12, align 4
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %9, align 4
  %18 = icmp ne i32 %16, %17
  br i1 %18, label %19, label %40

19:                                               ; preds = %6
  %20 = load i32, ptr %7, align 4
  %21 = icmp eq i32 %20, 2
  br i1 %21, label %22, label %40

22:                                               ; preds = %19
  %23 = load i32, ptr %9, align 4
  %24 = icmp sle i32 %23, 6
  br i1 %24, label %25, label %40

25:                                               ; preds = %22
  store i32 0, ptr %13, align 4
  br label %26

26:                                               ; preds = %36, %25
  %27 = load i32, ptr %13, align 4
  %28 = load i32, ptr %7, align 4
  %29 = icmp slt i32 %27, %28
  br i1 %29, label %30, label %39

30:                                               ; preds = %26
  %31 = load ptr, ptr %8, align 8
  %32 = load i32, ptr %9, align 4
  %33 = load ptr, ptr %10, align 8
  %34 = load i32, ptr %11, align 4
  %35 = load i32, ptr %12, align 4
  call void @compute_stereo_samples(ptr noundef %31, i32 noundef %32, ptr noundef %33, i32 noundef %34, i32 noundef %35) #4
  br label %36

36:                                               ; preds = %30
  %37 = load i32, ptr %13, align 4
  %38 = add nsw i32 %37, 1
  store i32 %38, ptr %13, align 4
  br label %26, !llvm.loop !89

39:                                               ; preds = %26
  br label %93

40:                                               ; preds = %22, %19, %6
  %41 = load i32, ptr %7, align 4
  %42 = load i32, ptr %9, align 4
  %43 = icmp slt i32 %41, %42
  br i1 %43, label %44, label %46

44:                                               ; preds = %40
  %45 = load i32, ptr %7, align 4
  br label %48

46:                                               ; preds = %40
  %47 = load i32, ptr %9, align 4
  br label %48

48:                                               ; preds = %46, %44
  %49 = phi i32 [ %45, %44 ], [ %47, %46 ]
  store i32 %49, ptr %14, align 4
  store i32 0, ptr %15, align 4
  br label %50

50:                                               ; preds = %89, %48
  %51 = load i32, ptr %15, align 4
  %52 = load i32, ptr %12, align 4
  %53 = icmp slt i32 %51, %52
  br i1 %53, label %54, label %92

54:                                               ; preds = %50
  store i32 0, ptr %13, align 4
  br label %55

55:                                               ; preds = %74, %54
  %56 = load i32, ptr %13, align 4
  %57 = load i32, ptr %14, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %77

59:                                               ; preds = %55
  %60 = load ptr, ptr %10, align 8
  %61 = load i32, ptr %13, align 4
  %62 = sext i32 %61 to i64
  %63 = getelementptr inbounds ptr, ptr %60, i64 %62
  %64 = load ptr, ptr %63, align 8
  %65 = load i32, ptr %11, align 4
  %66 = load i32, ptr %15, align 4
  %67 = add nsw i32 %65, %66
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds float, ptr %64, i64 %68
  %70 = load float, ptr %69, align 4
  %71 = call signext i16 @float_to_sample(float noundef %70) #4
  %72 = load ptr, ptr %8, align 8
  %73 = getelementptr inbounds i16, ptr %72, i32 1
  store ptr %73, ptr %8, align 8
  store i16 %71, ptr %72, align 2
  br label %74

74:                                               ; preds = %59
  %75 = load i32, ptr %13, align 4
  %76 = add nsw i32 %75, 1
  store i32 %76, ptr %13, align 4
  br label %55, !llvm.loop !90

77:                                               ; preds = %55
  br label %78

78:                                               ; preds = %85, %77
  %79 = load i32, ptr %13, align 4
  %80 = load i32, ptr %7, align 4
  %81 = icmp slt i32 %79, %80
  br i1 %81, label %82, label %88

82:                                               ; preds = %78
  %83 = load ptr, ptr %8, align 8
  %84 = getelementptr inbounds i16, ptr %83, i32 1
  store ptr %84, ptr %8, align 8
  store i16 0, ptr %83, align 2
  br label %85

85:                                               ; preds = %82
  %86 = load i32, ptr %13, align 4
  %87 = add nsw i32 %86, 1
  store i32 %87, ptr %13, align 4
  br label %78, !llvm.loop !91

88:                                               ; preds = %78
  br label %89

89:                                               ; preds = %88
  %90 = load i32, ptr %15, align 4
  %91 = add nsw i32 %90, 1
  store i32 %91, ptr %15, align 4
  br label %50, !llvm.loop !92

92:                                               ; preds = %50
  br label %93

93:                                               ; preds = %92, %39
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_samples_short_interleaved(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  %13 = load i32, ptr %8, align 4
  %14 = load i32, ptr %6, align 4
  %15 = sdiv i32 %13, %14
  store i32 %15, ptr %10, align 4
  store i32 0, ptr %11, align 4
  br label %16

16:                                               ; preds = %77, %4
  %17 = load i32, ptr %11, align 4
  %18 = load i32, ptr %10, align 4
  %19 = icmp slt i32 %17, %18
  br i1 %19, label %20, label %78

20:                                               ; preds = %16
  %21 = load ptr, ptr %5, align 8
  %22 = getelementptr inbounds %struct.stb_vorbis, ptr %21, i32 0, i32 74
  %23 = load i32, ptr %22, align 4
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 73
  %26 = load i32, ptr %25, align 8
  %27 = sub nsw i32 %23, %26
  store i32 %27, ptr %12, align 4
  %28 = load i32, ptr %11, align 4
  %29 = load i32, ptr %12, align 4
  %30 = add nsw i32 %28, %29
  %31 = load i32, ptr %10, align 4
  %32 = icmp sge i32 %30, %31
  br i1 %32, label %33, label %37

33:                                               ; preds = %20
  %34 = load i32, ptr %10, align 4
  %35 = load i32, ptr %11, align 4
  %36 = sub nsw i32 %34, %35
  store i32 %36, ptr %12, align 4
  br label %37

37:                                               ; preds = %33, %20
  %38 = load i32, ptr %12, align 4
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %40, label %53

40:                                               ; preds = %37
  %41 = load i32, ptr %6, align 4
  %42 = load ptr, ptr %7, align 8
  %43 = load ptr, ptr %5, align 8
  %44 = getelementptr inbounds %struct.stb_vorbis, ptr %43, i32 0, i32 1
  %45 = load i32, ptr %44, align 4
  %46 = load ptr, ptr %5, align 8
  %47 = getelementptr inbounds %struct.stb_vorbis, ptr %46, i32 0, i32 40
  %48 = getelementptr inbounds [16 x ptr], ptr %47, i64 0, i64 0
  %49 = load ptr, ptr %5, align 8
  %50 = getelementptr inbounds %struct.stb_vorbis, ptr %49, i32 0, i32 73
  %51 = load i32, ptr %50, align 8
  %52 = load i32, ptr %12, align 4
  call void @convert_channels_short_interleaved(i32 noundef %41, ptr noundef %42, i32 noundef %45, ptr noundef %48, i32 noundef %51, i32 noundef %52) #4
  br label %53

53:                                               ; preds = %40, %37
  %54 = load i32, ptr %12, align 4
  %55 = load i32, ptr %6, align 4
  %56 = mul nsw i32 %54, %55
  %57 = load ptr, ptr %7, align 8
  %58 = sext i32 %56 to i64
  %59 = getelementptr inbounds i16, ptr %57, i64 %58
  store ptr %59, ptr %7, align 8
  %60 = load i32, ptr %12, align 4
  %61 = load i32, ptr %11, align 4
  %62 = add nsw i32 %61, %60
  store i32 %62, ptr %11, align 4
  %63 = load i32, ptr %12, align 4
  %64 = load ptr, ptr %5, align 8
  %65 = getelementptr inbounds %struct.stb_vorbis, ptr %64, i32 0, i32 73
  %66 = load i32, ptr %65, align 8
  %67 = add nsw i32 %66, %63
  store i32 %67, ptr %65, align 8
  %68 = load i32, ptr %11, align 4
  %69 = load i32, ptr %10, align 4
  %70 = icmp eq i32 %68, %69
  br i1 %70, label %71, label %72

71:                                               ; preds = %53
  br label %78

72:                                               ; preds = %53
  %73 = load ptr, ptr %5, align 8
  %74 = call i32 @stb_vorbis_get_frame_float(ptr noundef %73, ptr noundef null, ptr noundef %9) #4
  %75 = icmp ne i32 %74, 0
  br i1 %75, label %77, label %76

76:                                               ; preds = %72
  br label %78

77:                                               ; preds = %72
  br label %16, !llvm.loop !93

78:                                               ; preds = %76, %71, %16
  %79 = load ptr, ptr %5, align 8
  %80 = load i32, ptr %11, align 4
  %81 = call i32 @fixup_current_playback_loc(ptr noundef %79, i32 noundef %80) #4
  ret i32 %81
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @fixup_current_playback_loc(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i64, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %8 = load i32, ptr %5, align 4
  %9 = sext i32 %8 to i64
  %10 = load ptr, ptr %4, align 8
  %11 = getelementptr inbounds %struct.stb_vorbis, ptr %10, i32 0, i32 47
  %12 = load i64, ptr %11, align 8
  %13 = add nsw i64 %12, %9
  store i64 %13, ptr %11, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = call i64 @stb_vorbis_stream_length_in_samples64(ptr noundef %14) #4
  store i64 %15, ptr %6, align 8
  %16 = load i64, ptr %6, align 8
  %17 = icmp ne i64 %16, 0
  br i1 %17, label %18, label %41

18:                                               ; preds = %2
  %19 = load i64, ptr %6, align 8
  %20 = icmp ne i64 %19, -1
  br i1 %20, label %21, label %41

21:                                               ; preds = %18
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 47
  %24 = load i64, ptr %23, align 8
  %25 = load i64, ptr %6, align 8
  %26 = icmp sgt i64 %24, %25
  br i1 %26, label %27, label %41

27:                                               ; preds = %21
  %28 = load i32, ptr %5, align 4
  %29 = sext i32 %28 to i64
  %30 = load ptr, ptr %4, align 8
  %31 = getelementptr inbounds %struct.stb_vorbis, ptr %30, i32 0, i32 47
  %32 = load i64, ptr %31, align 8
  %33 = load i64, ptr %6, align 8
  %34 = sub nsw i64 %32, %33
  %35 = sub nsw i64 %29, %34
  %36 = trunc i64 %35 to i32
  store i32 %36, ptr %7, align 4
  %37 = load i64, ptr %6, align 8
  %38 = load ptr, ptr %4, align 8
  %39 = getelementptr inbounds %struct.stb_vorbis, ptr %38, i32 0, i32 47
  store i64 %37, ptr %39, align 8
  %40 = load i32, ptr %7, align 4
  store i32 %40, ptr %3, align 4
  br label %43

41:                                               ; preds = %21, %18, %2
  %42 = load i32, ptr %5, align 4
  store i32 %42, ptr %3, align 4
  br label %43

43:                                               ; preds = %41, %27
  %44 = load i32, ptr %3, align 4
  ret i32 %44
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_samples_short(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  store i32 0, ptr %10, align 4
  br label %12

12:                                               ; preds = %68, %4
  %13 = load i32, ptr %10, align 4
  %14 = load i32, ptr %8, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %16, label %69

16:                                               ; preds = %12
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds %struct.stb_vorbis, ptr %17, i32 0, i32 74
  %19 = load i32, ptr %18, align 4
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 73
  %22 = load i32, ptr %21, align 8
  %23 = sub nsw i32 %19, %22
  store i32 %23, ptr %11, align 4
  %24 = load i32, ptr %10, align 4
  %25 = load i32, ptr %11, align 4
  %26 = add nsw i32 %24, %25
  %27 = load i32, ptr %8, align 4
  %28 = icmp sge i32 %26, %27
  br i1 %28, label %29, label %33

29:                                               ; preds = %16
  %30 = load i32, ptr %8, align 4
  %31 = load i32, ptr %10, align 4
  %32 = sub nsw i32 %30, %31
  store i32 %32, ptr %11, align 4
  br label %33

33:                                               ; preds = %29, %16
  %34 = load i32, ptr %11, align 4
  %35 = icmp ne i32 %34, 0
  br i1 %35, label %36, label %50

36:                                               ; preds = %33
  %37 = load i32, ptr %6, align 4
  %38 = load ptr, ptr %7, align 8
  %39 = load i32, ptr %10, align 4
  %40 = load ptr, ptr %5, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 1
  %42 = load i32, ptr %41, align 4
  %43 = load ptr, ptr %5, align 8
  %44 = getelementptr inbounds %struct.stb_vorbis, ptr %43, i32 0, i32 40
  %45 = getelementptr inbounds [16 x ptr], ptr %44, i64 0, i64 0
  %46 = load ptr, ptr %5, align 8
  %47 = getelementptr inbounds %struct.stb_vorbis, ptr %46, i32 0, i32 73
  %48 = load i32, ptr %47, align 8
  %49 = load i32, ptr %11, align 4
  call void @convert_samples_short(i32 noundef %37, ptr noundef %38, i32 noundef %39, i32 noundef %42, ptr noundef %45, i32 noundef %48, i32 noundef %49) #4
  br label %50

50:                                               ; preds = %36, %33
  %51 = load i32, ptr %11, align 4
  %52 = load i32, ptr %10, align 4
  %53 = add nsw i32 %52, %51
  store i32 %53, ptr %10, align 4
  %54 = load i32, ptr %11, align 4
  %55 = load ptr, ptr %5, align 8
  %56 = getelementptr inbounds %struct.stb_vorbis, ptr %55, i32 0, i32 73
  %57 = load i32, ptr %56, align 8
  %58 = add nsw i32 %57, %54
  store i32 %58, ptr %56, align 8
  %59 = load i32, ptr %10, align 4
  %60 = load i32, ptr %8, align 4
  %61 = icmp eq i32 %59, %60
  br i1 %61, label %62, label %63

62:                                               ; preds = %50
  br label %69

63:                                               ; preds = %50
  %64 = load ptr, ptr %5, align 8
  %65 = call i32 @stb_vorbis_get_frame_float(ptr noundef %64, ptr noundef null, ptr noundef %9) #4
  %66 = icmp ne i32 %65, 0
  br i1 %66, label %68, label %67

67:                                               ; preds = %63
  br label %69

68:                                               ; preds = %63
  br label %12, !llvm.loop !94

69:                                               ; preds = %67, %62, %12
  %70 = load ptr, ptr %5, align 8
  %71 = load i32, ptr %10, align 4
  %72 = call i32 @fixup_current_playback_loc(ptr noundef %70, i32 noundef %71) #4
  ret i32 %72
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_decode_filename(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  %19 = load ptr, ptr %6, align 8
  %20 = call ptr @stb_vorbis_open_filename(ptr noundef %19, ptr noundef %14, ptr noundef null) #4
  store ptr %20, ptr %16, align 8
  %21 = load ptr, ptr %16, align 8
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %30

23:                                               ; preds = %4
  %24 = load i32, ptr %14, align 4
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %26, label %29

26:                                               ; preds = %23
  %27 = load i32, ptr %14, align 4
  %28 = sub nsw i32 0, %27
  store i32 %28, ptr %5, align 4
  br label %110

29:                                               ; preds = %23
  store i32 -6, ptr %5, align 4
  br label %110

30:                                               ; preds = %4
  %31 = load ptr, ptr %16, align 8
  %32 = getelementptr inbounds %struct.stb_vorbis, ptr %31, i32 0, i32 1
  %33 = load i32, ptr %32, align 4
  %34 = mul nsw i32 %33, 4096
  store i32 %34, ptr %13, align 4
  %35 = load ptr, ptr %16, align 8
  %36 = getelementptr inbounds %struct.stb_vorbis, ptr %35, i32 0, i32 1
  %37 = load i32, ptr %36, align 4
  %38 = load ptr, ptr %7, align 8
  store i32 %37, ptr %38, align 4
  %39 = load ptr, ptr %8, align 8
  %40 = icmp ne ptr %39, null
  br i1 %40, label %41, label %46

41:                                               ; preds = %30
  %42 = load ptr, ptr %16, align 8
  %43 = getelementptr inbounds %struct.stb_vorbis, ptr %42, i32 0, i32 0
  %44 = load i32, ptr %43, align 8
  %45 = load ptr, ptr %8, align 8
  store i32 %44, ptr %45, align 4
  br label %46

46:                                               ; preds = %41, %30
  store i32 0, ptr %10, align 4
  store i32 0, ptr %11, align 4
  %47 = load i32, ptr %13, align 4
  store i32 %47, ptr %12, align 4
  %48 = load i32, ptr %12, align 4
  %49 = sext i32 %48 to i64
  %50 = mul i64 %49, 2
  %51 = call ptr @malloc(i64 noundef %50) #4
  store ptr %51, ptr %15, align 8
  %52 = load ptr, ptr %15, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %54, label %56

54:                                               ; preds = %46
  %55 = load ptr, ptr %16, align 8
  call void @stb_vorbis_close(ptr noundef %55) #4
  store i32 -3, ptr %5, align 4
  br label %110

56:                                               ; preds = %46
  br label %57

57:                                               ; preds = %104, %56
  %58 = load ptr, ptr %16, align 8
  %59 = load ptr, ptr %16, align 8
  %60 = getelementptr inbounds %struct.stb_vorbis, ptr %59, i32 0, i32 1
  %61 = load i32, ptr %60, align 4
  %62 = load ptr, ptr %15, align 8
  %63 = load i32, ptr %11, align 4
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds i16, ptr %62, i64 %64
  %66 = load i32, ptr %12, align 4
  %67 = load i32, ptr %11, align 4
  %68 = sub nsw i32 %66, %67
  %69 = call i32 @stb_vorbis_get_frame_short_interleaved(ptr noundef %58, i32 noundef %61, ptr noundef %65, i32 noundef %68) #4
  store i32 %69, ptr %17, align 4
  %70 = load i32, ptr %17, align 4
  %71 = icmp eq i32 %70, 0
  br i1 %71, label %72, label %73

72:                                               ; preds = %57
  br label %105

73:                                               ; preds = %57
  %74 = load i32, ptr %17, align 4
  %75 = load i32, ptr %10, align 4
  %76 = add nsw i32 %75, %74
  store i32 %76, ptr %10, align 4
  %77 = load i32, ptr %17, align 4
  %78 = load ptr, ptr %16, align 8
  %79 = getelementptr inbounds %struct.stb_vorbis, ptr %78, i32 0, i32 1
  %80 = load i32, ptr %79, align 4
  %81 = mul nsw i32 %77, %80
  %82 = load i32, ptr %11, align 4
  %83 = add nsw i32 %82, %81
  store i32 %83, ptr %11, align 4
  %84 = load i32, ptr %11, align 4
  %85 = load i32, ptr %13, align 4
  %86 = add nsw i32 %84, %85
  %87 = load i32, ptr %12, align 4
  %88 = icmp sgt i32 %86, %87
  br i1 %88, label %89, label %104

89:                                               ; preds = %73
  %90 = load i32, ptr %12, align 4
  %91 = mul nsw i32 %90, 2
  store i32 %91, ptr %12, align 4
  %92 = load ptr, ptr %15, align 8
  %93 = load i32, ptr %12, align 4
  %94 = sext i32 %93 to i64
  %95 = mul i64 %94, 2
  %96 = call ptr @realloc(ptr noundef %92, i64 noundef %95) #4
  store ptr %96, ptr %18, align 8
  %97 = load ptr, ptr %18, align 8
  %98 = icmp eq ptr %97, null
  br i1 %98, label %99, label %102

99:                                               ; preds = %89
  %100 = load ptr, ptr %15, align 8
  call void @free(ptr noundef %100) #4
  %101 = load ptr, ptr %16, align 8
  call void @stb_vorbis_close(ptr noundef %101) #4
  store i32 -3, ptr %5, align 4
  br label %110

102:                                              ; preds = %89
  %103 = load ptr, ptr %18, align 8
  store ptr %103, ptr %15, align 8
  br label %104

104:                                              ; preds = %102, %73
  br label %57

105:                                              ; preds = %72
  %106 = load ptr, ptr %15, align 8
  %107 = load ptr, ptr %9, align 8
  store ptr %106, ptr %107, align 8
  %108 = load ptr, ptr %16, align 8
  call void @stb_vorbis_close(ptr noundef %108) #4
  %109 = load i32, ptr %10, align 4
  store i32 %109, ptr %5, align 4
  br label %110

110:                                              ; preds = %105, %99, %54, %29, %26
  %111 = load i32, ptr %5, align 4
  ret i32 %111
}

declare dso_local ptr @malloc(i64 noundef) #2

declare dso_local ptr @realloc(ptr noundef, i64 noundef) #2

declare dso_local void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_decode_memory(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca i32, align 4
  %20 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store ptr %2, ptr %9, align 8
  store ptr %3, ptr %10, align 8
  store ptr %4, ptr %11, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = load i32, ptr %8, align 4
  %23 = call ptr @stb_vorbis_open_memory(ptr noundef %21, i32 noundef %22, ptr noundef %16, ptr noundef null) #4
  store ptr %23, ptr %18, align 8
  %24 = load ptr, ptr %18, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %26, label %27

26:                                               ; preds = %5
  store i32 -1, ptr %6, align 4
  br label %107

27:                                               ; preds = %5
  %28 = load ptr, ptr %18, align 8
  %29 = getelementptr inbounds %struct.stb_vorbis, ptr %28, i32 0, i32 1
  %30 = load i32, ptr %29, align 4
  %31 = mul nsw i32 %30, 4096
  store i32 %31, ptr %15, align 4
  %32 = load ptr, ptr %18, align 8
  %33 = getelementptr inbounds %struct.stb_vorbis, ptr %32, i32 0, i32 1
  %34 = load i32, ptr %33, align 4
  %35 = load ptr, ptr %9, align 8
  store i32 %34, ptr %35, align 4
  %36 = load ptr, ptr %10, align 8
  %37 = icmp ne ptr %36, null
  br i1 %37, label %38, label %43

38:                                               ; preds = %27
  %39 = load ptr, ptr %18, align 8
  %40 = getelementptr inbounds %struct.stb_vorbis, ptr %39, i32 0, i32 0
  %41 = load i32, ptr %40, align 8
  %42 = load ptr, ptr %10, align 8
  store i32 %41, ptr %42, align 4
  br label %43

43:                                               ; preds = %38, %27
  store i32 0, ptr %12, align 4
  store i32 0, ptr %13, align 4
  %44 = load i32, ptr %15, align 4
  store i32 %44, ptr %14, align 4
  %45 = load i32, ptr %14, align 4
  %46 = sext i32 %45 to i64
  %47 = mul i64 %46, 2
  %48 = call ptr @malloc(i64 noundef %47) #4
  store ptr %48, ptr %17, align 8
  %49 = load ptr, ptr %17, align 8
  %50 = icmp eq ptr %49, null
  br i1 %50, label %51, label %53

51:                                               ; preds = %43
  %52 = load ptr, ptr %18, align 8
  call void @stb_vorbis_close(ptr noundef %52) #4
  store i32 -2, ptr %6, align 4
  br label %107

53:                                               ; preds = %43
  br label %54

54:                                               ; preds = %101, %53
  %55 = load ptr, ptr %18, align 8
  %56 = load ptr, ptr %18, align 8
  %57 = getelementptr inbounds %struct.stb_vorbis, ptr %56, i32 0, i32 1
  %58 = load i32, ptr %57, align 4
  %59 = load ptr, ptr %17, align 8
  %60 = load i32, ptr %13, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds i16, ptr %59, i64 %61
  %63 = load i32, ptr %14, align 4
  %64 = load i32, ptr %13, align 4
  %65 = sub nsw i32 %63, %64
  %66 = call i32 @stb_vorbis_get_frame_short_interleaved(ptr noundef %55, i32 noundef %58, ptr noundef %62, i32 noundef %65) #4
  store i32 %66, ptr %19, align 4
  %67 = load i32, ptr %19, align 4
  %68 = icmp eq i32 %67, 0
  br i1 %68, label %69, label %70

69:                                               ; preds = %54
  br label %102

70:                                               ; preds = %54
  %71 = load i32, ptr %19, align 4
  %72 = load i32, ptr %12, align 4
  %73 = add nsw i32 %72, %71
  store i32 %73, ptr %12, align 4
  %74 = load i32, ptr %19, align 4
  %75 = load ptr, ptr %18, align 8
  %76 = getelementptr inbounds %struct.stb_vorbis, ptr %75, i32 0, i32 1
  %77 = load i32, ptr %76, align 4
  %78 = mul nsw i32 %74, %77
  %79 = load i32, ptr %13, align 4
  %80 = add nsw i32 %79, %78
  store i32 %80, ptr %13, align 4
  %81 = load i32, ptr %13, align 4
  %82 = load i32, ptr %15, align 4
  %83 = add nsw i32 %81, %82
  %84 = load i32, ptr %14, align 4
  %85 = icmp sgt i32 %83, %84
  br i1 %85, label %86, label %101

86:                                               ; preds = %70
  %87 = load i32, ptr %14, align 4
  %88 = mul nsw i32 %87, 2
  store i32 %88, ptr %14, align 4
  %89 = load ptr, ptr %17, align 8
  %90 = load i32, ptr %14, align 4
  %91 = sext i32 %90 to i64
  %92 = mul i64 %91, 2
  %93 = call ptr @realloc(ptr noundef %89, i64 noundef %92) #4
  store ptr %93, ptr %20, align 8
  %94 = load ptr, ptr %20, align 8
  %95 = icmp eq ptr %94, null
  br i1 %95, label %96, label %99

96:                                               ; preds = %86
  %97 = load ptr, ptr %17, align 8
  call void @free(ptr noundef %97) #4
  %98 = load ptr, ptr %18, align 8
  call void @stb_vorbis_close(ptr noundef %98) #4
  store i32 -2, ptr %6, align 4
  br label %107

99:                                               ; preds = %86
  %100 = load ptr, ptr %20, align 8
  store ptr %100, ptr %17, align 8
  br label %101

101:                                              ; preds = %99, %70
  br label %54

102:                                              ; preds = %69
  %103 = load ptr, ptr %17, align 8
  %104 = load ptr, ptr %11, align 8
  store ptr %103, ptr %104, align 8
  %105 = load ptr, ptr %18, align 8
  call void @stb_vorbis_close(ptr noundef %105) #4
  %106 = load i32, ptr %12, align 4
  store i32 %106, ptr %6, align 4
  br label %107

107:                                              ; preds = %102, %96, %51, %26
  %108 = load i32, ptr %6, align 4
  ret i32 %108
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_samples_float_interleaved(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  %16 = load i32, ptr %8, align 4
  %17 = load i32, ptr %6, align 4
  %18 = sdiv i32 %16, %17
  store i32 %18, ptr %10, align 4
  store i32 0, ptr %11, align 4
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds %struct.stb_vorbis, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 4
  store i32 %21, ptr %12, align 4
  %22 = load i32, ptr %12, align 4
  %23 = load i32, ptr %6, align 4
  %24 = icmp sgt i32 %22, %23
  br i1 %24, label %25, label %27

25:                                               ; preds = %4
  %26 = load i32, ptr %6, align 4
  store i32 %26, ptr %12, align 4
  br label %27

27:                                               ; preds = %25, %4
  br label %28

28:                                               ; preds = %112, %27
  %29 = load i32, ptr %11, align 4
  %30 = load i32, ptr %10, align 4
  %31 = icmp slt i32 %29, %30
  br i1 %31, label %32, label %113

32:                                               ; preds = %28
  %33 = load ptr, ptr %5, align 8
  %34 = getelementptr inbounds %struct.stb_vorbis, ptr %33, i32 0, i32 74
  %35 = load i32, ptr %34, align 4
  %36 = load ptr, ptr %5, align 8
  %37 = getelementptr inbounds %struct.stb_vorbis, ptr %36, i32 0, i32 73
  %38 = load i32, ptr %37, align 8
  %39 = sub nsw i32 %35, %38
  store i32 %39, ptr %15, align 4
  %40 = load i32, ptr %11, align 4
  %41 = load i32, ptr %15, align 4
  %42 = add nsw i32 %40, %41
  %43 = load i32, ptr %10, align 4
  %44 = icmp sge i32 %42, %43
  br i1 %44, label %45, label %49

45:                                               ; preds = %32
  %46 = load i32, ptr %10, align 4
  %47 = load i32, ptr %11, align 4
  %48 = sub nsw i32 %46, %47
  store i32 %48, ptr %15, align 4
  br label %49

49:                                               ; preds = %45, %32
  store i32 0, ptr %14, align 4
  br label %50

50:                                               ; preds = %91, %49
  %51 = load i32, ptr %14, align 4
  %52 = load i32, ptr %15, align 4
  %53 = icmp slt i32 %51, %52
  br i1 %53, label %54, label %94

54:                                               ; preds = %50
  store i32 0, ptr %13, align 4
  br label %55

55:                                               ; preds = %76, %54
  %56 = load i32, ptr %13, align 4
  %57 = load i32, ptr %12, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %79

59:                                               ; preds = %55
  %60 = load ptr, ptr %5, align 8
  %61 = getelementptr inbounds %struct.stb_vorbis, ptr %60, i32 0, i32 40
  %62 = load i32, ptr %13, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds [16 x ptr], ptr %61, i64 0, i64 %63
  %65 = load ptr, ptr %64, align 8
  %66 = load ptr, ptr %5, align 8
  %67 = getelementptr inbounds %struct.stb_vorbis, ptr %66, i32 0, i32 73
  %68 = load i32, ptr %67, align 8
  %69 = load i32, ptr %14, align 4
  %70 = add nsw i32 %68, %69
  %71 = sext i32 %70 to i64
  %72 = getelementptr inbounds float, ptr %65, i64 %71
  %73 = load float, ptr %72, align 4
  %74 = load ptr, ptr %7, align 8
  %75 = getelementptr inbounds float, ptr %74, i32 1
  store ptr %75, ptr %7, align 8
  store float %73, ptr %74, align 4
  br label %76

76:                                               ; preds = %59
  %77 = load i32, ptr %13, align 4
  %78 = add nsw i32 %77, 1
  store i32 %78, ptr %13, align 4
  br label %55, !llvm.loop !95

79:                                               ; preds = %55
  br label %80

80:                                               ; preds = %87, %79
  %81 = load i32, ptr %13, align 4
  %82 = load i32, ptr %6, align 4
  %83 = icmp slt i32 %81, %82
  br i1 %83, label %84, label %90

84:                                               ; preds = %80
  %85 = load ptr, ptr %7, align 8
  %86 = getelementptr inbounds float, ptr %85, i32 1
  store ptr %86, ptr %7, align 8
  store float 0.000000e+00, ptr %85, align 4
  br label %87

87:                                               ; preds = %84
  %88 = load i32, ptr %13, align 4
  %89 = add nsw i32 %88, 1
  store i32 %89, ptr %13, align 4
  br label %80, !llvm.loop !96

90:                                               ; preds = %80
  br label %91

91:                                               ; preds = %90
  %92 = load i32, ptr %14, align 4
  %93 = add nsw i32 %92, 1
  store i32 %93, ptr %14, align 4
  br label %50, !llvm.loop !97

94:                                               ; preds = %50
  %95 = load i32, ptr %15, align 4
  %96 = load i32, ptr %11, align 4
  %97 = add nsw i32 %96, %95
  store i32 %97, ptr %11, align 4
  %98 = load i32, ptr %15, align 4
  %99 = load ptr, ptr %5, align 8
  %100 = getelementptr inbounds %struct.stb_vorbis, ptr %99, i32 0, i32 73
  %101 = load i32, ptr %100, align 8
  %102 = add nsw i32 %101, %98
  store i32 %102, ptr %100, align 8
  %103 = load i32, ptr %11, align 4
  %104 = load i32, ptr %10, align 4
  %105 = icmp eq i32 %103, %104
  br i1 %105, label %106, label %107

106:                                              ; preds = %94
  br label %113

107:                                              ; preds = %94
  %108 = load ptr, ptr %5, align 8
  %109 = call i32 @stb_vorbis_get_frame_float(ptr noundef %108, ptr noundef null, ptr noundef %9) #4
  %110 = icmp ne i32 %109, 0
  br i1 %110, label %112, label %111

111:                                              ; preds = %107
  br label %113

112:                                              ; preds = %107
  br label %28, !llvm.loop !98

113:                                              ; preds = %111, %106, %28
  %114 = load ptr, ptr %5, align 8
  %115 = load i32, ptr %11, align 4
  %116 = call i32 @fixup_current_playback_loc(ptr noundef %114, i32 noundef %115) #4
  ret i32 %116
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stb_vorbis_get_samples_float(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  store i32 0, ptr %10, align 4
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis, ptr %14, i32 0, i32 1
  %16 = load i32, ptr %15, align 4
  store i32 %16, ptr %11, align 4
  %17 = load i32, ptr %11, align 4
  %18 = load i32, ptr %6, align 4
  %19 = icmp sgt i32 %17, %18
  br i1 %19, label %20, label %22

20:                                               ; preds = %4
  %21 = load i32, ptr %6, align 4
  store i32 %21, ptr %11, align 4
  br label %22

22:                                               ; preds = %20, %4
  br label %23

23:                                               ; preds = %119, %22
  %24 = load i32, ptr %10, align 4
  %25 = load i32, ptr %8, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %27, label %120

27:                                               ; preds = %23
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds %struct.stb_vorbis, ptr %28, i32 0, i32 74
  %30 = load i32, ptr %29, align 4
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds %struct.stb_vorbis, ptr %31, i32 0, i32 73
  %33 = load i32, ptr %32, align 8
  %34 = sub nsw i32 %30, %33
  store i32 %34, ptr %13, align 4
  %35 = load i32, ptr %10, align 4
  %36 = load i32, ptr %13, align 4
  %37 = add nsw i32 %35, %36
  %38 = load i32, ptr %8, align 4
  %39 = icmp sge i32 %37, %38
  br i1 %39, label %40, label %44

40:                                               ; preds = %27
  %41 = load i32, ptr %8, align 4
  %42 = load i32, ptr %10, align 4
  %43 = sub nsw i32 %41, %42
  store i32 %43, ptr %13, align 4
  br label %44

44:                                               ; preds = %40, %27
  %45 = load i32, ptr %13, align 4
  %46 = icmp ne i32 %45, 0
  br i1 %46, label %47, label %101

47:                                               ; preds = %44
  store i32 0, ptr %12, align 4
  br label %48

48:                                               ; preds = %76, %47
  %49 = load i32, ptr %12, align 4
  %50 = load i32, ptr %11, align 4
  %51 = icmp slt i32 %49, %50
  br i1 %51, label %52, label %79

52:                                               ; preds = %48
  %53 = load ptr, ptr %7, align 8
  %54 = load i32, ptr %12, align 4
  %55 = sext i32 %54 to i64
  %56 = getelementptr inbounds ptr, ptr %53, i64 %55
  %57 = load ptr, ptr %56, align 8
  %58 = load i32, ptr %10, align 4
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds float, ptr %57, i64 %59
  %61 = load ptr, ptr %5, align 8
  %62 = getelementptr inbounds %struct.stb_vorbis, ptr %61, i32 0, i32 40
  %63 = load i32, ptr %12, align 4
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds [16 x ptr], ptr %62, i64 0, i64 %64
  %66 = load ptr, ptr %65, align 8
  %67 = load ptr, ptr %5, align 8
  %68 = getelementptr inbounds %struct.stb_vorbis, ptr %67, i32 0, i32 73
  %69 = load i32, ptr %68, align 8
  %70 = sext i32 %69 to i64
  %71 = getelementptr inbounds float, ptr %66, i64 %70
  %72 = load i32, ptr %13, align 4
  %73 = sext i32 %72 to i64
  %74 = mul i64 4, %73
  %75 = call ptr @memcpy(ptr noundef %60, ptr noundef %71, i64 noundef %74) #4
  br label %76

76:                                               ; preds = %52
  %77 = load i32, ptr %12, align 4
  %78 = add nsw i32 %77, 1
  store i32 %78, ptr %12, align 4
  br label %48, !llvm.loop !99

79:                                               ; preds = %48
  br label %80

80:                                               ; preds = %97, %79
  %81 = load i32, ptr %12, align 4
  %82 = load i32, ptr %6, align 4
  %83 = icmp slt i32 %81, %82
  br i1 %83, label %84, label %100

84:                                               ; preds = %80
  %85 = load ptr, ptr %7, align 8
  %86 = load i32, ptr %12, align 4
  %87 = sext i32 %86 to i64
  %88 = getelementptr inbounds ptr, ptr %85, i64 %87
  %89 = load ptr, ptr %88, align 8
  %90 = load i32, ptr %10, align 4
  %91 = sext i32 %90 to i64
  %92 = getelementptr inbounds float, ptr %89, i64 %91
  %93 = load i32, ptr %13, align 4
  %94 = sext i32 %93 to i64
  %95 = mul i64 4, %94
  %96 = call ptr @memset(ptr noundef %92, i32 noundef 0, i64 noundef %95) #4
  br label %97

97:                                               ; preds = %84
  %98 = load i32, ptr %12, align 4
  %99 = add nsw i32 %98, 1
  store i32 %99, ptr %12, align 4
  br label %80, !llvm.loop !100

100:                                              ; preds = %80
  br label %101

101:                                              ; preds = %100, %44
  %102 = load i32, ptr %13, align 4
  %103 = load i32, ptr %10, align 4
  %104 = add nsw i32 %103, %102
  store i32 %104, ptr %10, align 4
  %105 = load i32, ptr %13, align 4
  %106 = load ptr, ptr %5, align 8
  %107 = getelementptr inbounds %struct.stb_vorbis, ptr %106, i32 0, i32 73
  %108 = load i32, ptr %107, align 8
  %109 = add nsw i32 %108, %105
  store i32 %109, ptr %107, align 8
  %110 = load i32, ptr %10, align 4
  %111 = load i32, ptr %8, align 4
  %112 = icmp eq i32 %110, %111
  br i1 %112, label %113, label %114

113:                                              ; preds = %101
  br label %120

114:                                              ; preds = %101
  %115 = load ptr, ptr %5, align 8
  %116 = call i32 @stb_vorbis_get_frame_float(ptr noundef %115, ptr noundef null, ptr noundef %9) #4
  %117 = icmp ne i32 %116, 0
  br i1 %117, label %119, label %118

118:                                              ; preds = %114
  br label %120

119:                                              ; preds = %114
  br label %23, !llvm.loop !101

120:                                              ; preds = %118, %113, %23
  %121 = load ptr, ptr %5, align 8
  %122 = load i32, ptr %10, align 4
  %123 = call i32 @fixup_current_playback_loc(ptr noundef %121, i32 noundef %122) #4
  ret i32 %123
}

declare dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) #2

declare dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @setup_temp_free(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %7, align 8
  %10 = load ptr, ptr %5, align 8
  store ptr null, ptr %10, align 8
  %11 = load ptr, ptr %4, align 8
  %12 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 19
  %13 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %12, i32 0, i32 0
  %14 = load ptr, ptr %13, align 8
  %15 = icmp ne ptr %14, null
  br i1 %15, label %16, label %24

16:                                               ; preds = %3
  %17 = load i32, ptr %6, align 4
  %18 = add nsw i32 %17, 7
  %19 = and i32 %18, -8
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 21
  %22 = load i32, ptr %21, align 4
  %23 = add nsw i32 %22, %19
  store i32 %23, ptr %21, align 4
  br label %26

24:                                               ; preds = %3
  %25 = load ptr, ptr %7, align 8
  call void @free(ptr noundef %25) #4
  br label %26

26:                                               ; preds = %24, %16
  ret void
}

declare dso_local i32 @fclose(ptr noundef) #2

declare dso_local i32 @memcmp(ptr noundef, ptr noundef, i64 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @crc32_update(i32 noundef %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  store i32 %0, ptr %3, align 4
  store i8 %1, ptr %4, align 1
  %5 = load i32, ptr %3, align 4
  %6 = shl i32 %5, 8
  %7 = load i8, ptr %4, align 1
  %8 = zext i8 %7 to i32
  %9 = load i32, ptr %3, align 4
  %10 = lshr i32 %9, 24
  %11 = xor i32 %8, %10
  %12 = zext i32 %11 to i64
  %13 = getelementptr inbounds [256 x i32], ptr @crc_table, i64 0, i64 %12
  %14 = load i32, ptr %13, align 4
  %15 = xor i32 %6, %14
  ret i32 %15
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @get64raw(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
  store i64 0, ptr %4, align 8
  store i32 0, ptr %3, align 4
  br label %5

5:                                                ; preds = %18, %1
  %6 = load i32, ptr %3, align 4
  %7 = icmp slt i32 %6, 64
  br i1 %7, label %8, label %21

8:                                                ; preds = %5
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds i8, ptr %9, i32 1
  store ptr %10, ptr %2, align 8
  %11 = load i8, ptr %9, align 1
  %12 = zext i8 %11 to i64
  %13 = load i32, ptr %3, align 4
  %14 = zext i32 %13 to i64
  %15 = shl i64 %12, %14
  %16 = load i64, ptr %4, align 8
  %17 = or i64 %16, %15
  store i64 %17, ptr %4, align 8
  br label %18

18:                                               ; preds = %8
  %19 = load i32, ptr %3, align 4
  %20 = add nsw i32 %19, 8
  store i32 %20, ptr %3, align 4
  br label %5, !llvm.loop !102

21:                                               ; preds = %5
  %22 = load i64, ptr %4, align 8
  ret i64 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_decode_initial(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store ptr %2, ptr %10, align 8
  store ptr %3, ptr %11, align 8
  store ptr %4, ptr %12, align 8
  store ptr %5, ptr %13, align 8
  %20 = load ptr, ptr %8, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 74
  store i32 0, ptr %21, align 4
  %22 = load ptr, ptr %8, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 73
  store i32 0, ptr %23, align 8
  br label %24

24:                                               ; preds = %53, %6
  %25 = load ptr, ptr %8, align 8
  %26 = getelementptr inbounds %struct.stb_vorbis, ptr %25, i32 0, i32 22
  %27 = load i32, ptr %26, align 8
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  store i32 0, ptr %7, align 4
  br label %166

30:                                               ; preds = %24
  %31 = load ptr, ptr %8, align 8
  %32 = call i32 @maybe_start_packet(ptr noundef %31) #4
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %35, label %34

34:                                               ; preds = %30
  store i32 0, ptr %7, align 4
  br label %166

35:                                               ; preds = %30
  %36 = load ptr, ptr %8, align 8
  %37 = call i32 @get_bits(ptr noundef %36, i32 noundef 1) #4
  %38 = icmp ne i32 %37, 0
  br i1 %38, label %39, label %54

39:                                               ; preds = %35
  %40 = load ptr, ptr %8, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 15
  %42 = load i8, ptr %41, align 4
  %43 = icmp ne i8 %42, 0
  br i1 %43, label %44, label %47

44:                                               ; preds = %39
  %45 = load ptr, ptr %8, align 8
  %46 = call i32 @error(ptr noundef %45, i32 noundef 35) #4
  store i32 %46, ptr %7, align 4
  br label %166

47:                                               ; preds = %39
  br label %48

48:                                               ; preds = %52, %47
  %49 = load ptr, ptr %8, align 8
  %50 = call i32 @get8_packet(ptr noundef %49) #4
  %51 = icmp ne i32 -1, %50
  br i1 %51, label %52, label %53

52:                                               ; preds = %48
  br label %48, !llvm.loop !103

53:                                               ; preds = %48
  br label %24

54:                                               ; preds = %35
  %55 = load ptr, ptr %8, align 8
  %56 = getelementptr inbounds %struct.stb_vorbis, ptr %55, i32 0, i32 19
  %57 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %56, i32 0, i32 0
  %58 = load ptr, ptr %57, align 8
  %59 = icmp ne ptr %58, null
  br i1 %59, label %60, label %61

60:                                               ; preds = %54
  br label %61

61:                                               ; preds = %60, %54
  %62 = load ptr, ptr %8, align 8
  %63 = load ptr, ptr %8, align 8
  %64 = getelementptr inbounds %struct.stb_vorbis, ptr %63, i32 0, i32 37
  %65 = load i32, ptr %64, align 8
  %66 = sub nsw i32 %65, 1
  %67 = call i32 @ilog(i32 noundef %66) #4
  %68 = call i32 @get_bits(ptr noundef %62, i32 noundef %67) #4
  store i32 %68, ptr %15, align 4
  %69 = load i32, ptr %15, align 4
  %70 = icmp eq i32 %69, -1
  br i1 %70, label %71, label %72

71:                                               ; preds = %61
  store i32 0, ptr %7, align 4
  br label %166

72:                                               ; preds = %61
  %73 = load i32, ptr %15, align 4
  %74 = load ptr, ptr %8, align 8
  %75 = getelementptr inbounds %struct.stb_vorbis, ptr %74, i32 0, i32 37
  %76 = load i32, ptr %75, align 8
  %77 = icmp sge i32 %73, %76
  br i1 %77, label %78, label %79

78:                                               ; preds = %72
  store i32 0, ptr %7, align 4
  br label %166

79:                                               ; preds = %72
  %80 = load i32, ptr %15, align 4
  %81 = load ptr, ptr %13, align 8
  store i32 %80, ptr %81, align 4
  %82 = load ptr, ptr %8, align 8
  %83 = getelementptr inbounds %struct.stb_vorbis, ptr %82, i32 0, i32 38
  %84 = getelementptr inbounds [64 x %struct.Mode], ptr %83, i64 0, i64 0
  %85 = load i32, ptr %15, align 4
  %86 = sext i32 %85 to i64
  %87 = getelementptr inbounds %struct.Mode, ptr %84, i64 %86
  store ptr %87, ptr %14, align 8
  %88 = load ptr, ptr %14, align 8
  %89 = getelementptr inbounds %struct.Mode, ptr %88, i32 0, i32 0
  %90 = load i8, ptr %89, align 2
  %91 = icmp ne i8 %90, 0
  br i1 %91, label %92, label %100

92:                                               ; preds = %79
  %93 = load ptr, ptr %8, align 8
  %94 = getelementptr inbounds %struct.stb_vorbis, ptr %93, i32 0, i32 26
  %95 = load i32, ptr %94, align 4
  store i32 %95, ptr %16, align 4
  %96 = load ptr, ptr %8, align 8
  %97 = call i32 @get_bits(ptr noundef %96, i32 noundef 1) #4
  store i32 %97, ptr %17, align 4
  %98 = load ptr, ptr %8, align 8
  %99 = call i32 @get_bits(ptr noundef %98, i32 noundef 1) #4
  store i32 %99, ptr %18, align 4
  br label %104

100:                                              ; preds = %79
  store i32 0, ptr %18, align 4
  store i32 0, ptr %17, align 4
  %101 = load ptr, ptr %8, align 8
  %102 = getelementptr inbounds %struct.stb_vorbis, ptr %101, i32 0, i32 25
  %103 = load i32, ptr %102, align 8
  store i32 %103, ptr %16, align 4
  br label %104

104:                                              ; preds = %100, %92
  %105 = load i32, ptr %16, align 4
  %106 = ashr i32 %105, 1
  store i32 %106, ptr %19, align 4
  %107 = load ptr, ptr %14, align 8
  %108 = getelementptr inbounds %struct.Mode, ptr %107, i32 0, i32 0
  %109 = load i8, ptr %108, align 2
  %110 = zext i8 %109 to i32
  %111 = icmp ne i32 %110, 0
  br i1 %111, label %112, label %130

112:                                              ; preds = %104
  %113 = load i32, ptr %17, align 4
  %114 = icmp ne i32 %113, 0
  br i1 %114, label %130, label %115

115:                                              ; preds = %112
  %116 = load i32, ptr %16, align 4
  %117 = load ptr, ptr %8, align 8
  %118 = getelementptr inbounds %struct.stb_vorbis, ptr %117, i32 0, i32 25
  %119 = load i32, ptr %118, align 8
  %120 = sub nsw i32 %116, %119
  %121 = ashr i32 %120, 2
  %122 = load ptr, ptr %9, align 8
  store i32 %121, ptr %122, align 4
  %123 = load i32, ptr %16, align 4
  %124 = load ptr, ptr %8, align 8
  %125 = getelementptr inbounds %struct.stb_vorbis, ptr %124, i32 0, i32 25
  %126 = load i32, ptr %125, align 8
  %127 = add nsw i32 %123, %126
  %128 = ashr i32 %127, 2
  %129 = load ptr, ptr %10, align 8
  store i32 %128, ptr %129, align 4
  br label %134

130:                                              ; preds = %112, %104
  %131 = load ptr, ptr %9, align 8
  store i32 0, ptr %131, align 4
  %132 = load i32, ptr %19, align 4
  %133 = load ptr, ptr %10, align 8
  store i32 %132, ptr %133, align 4
  br label %134

134:                                              ; preds = %130, %115
  %135 = load ptr, ptr %14, align 8
  %136 = getelementptr inbounds %struct.Mode, ptr %135, i32 0, i32 0
  %137 = load i8, ptr %136, align 2
  %138 = zext i8 %137 to i32
  %139 = icmp ne i32 %138, 0
  br i1 %139, label %140, label %160

140:                                              ; preds = %134
  %141 = load i32, ptr %18, align 4
  %142 = icmp ne i32 %141, 0
  br i1 %142, label %160, label %143

143:                                              ; preds = %140
  %144 = load i32, ptr %16, align 4
  %145 = mul nsw i32 %144, 3
  %146 = load ptr, ptr %8, align 8
  %147 = getelementptr inbounds %struct.stb_vorbis, ptr %146, i32 0, i32 25
  %148 = load i32, ptr %147, align 8
  %149 = sub nsw i32 %145, %148
  %150 = ashr i32 %149, 2
  %151 = load ptr, ptr %11, align 8
  store i32 %150, ptr %151, align 4
  %152 = load i32, ptr %16, align 4
  %153 = mul nsw i32 %152, 3
  %154 = load ptr, ptr %8, align 8
  %155 = getelementptr inbounds %struct.stb_vorbis, ptr %154, i32 0, i32 25
  %156 = load i32, ptr %155, align 8
  %157 = add nsw i32 %153, %156
  %158 = ashr i32 %157, 2
  %159 = load ptr, ptr %12, align 8
  store i32 %158, ptr %159, align 4
  br label %165

160:                                              ; preds = %140, %134
  %161 = load i32, ptr %19, align 4
  %162 = load ptr, ptr %11, align 8
  store i32 %161, ptr %162, align 4
  %163 = load i32, ptr %16, align 4
  %164 = load ptr, ptr %12, align 8
  store i32 %163, ptr %164, align 4
  br label %165

165:                                              ; preds = %160, %143
  store i32 1, ptr %7, align 4
  br label %166

166:                                              ; preds = %165, %78, %71, %44, %34, %29
  %167 = load i32, ptr %7, align 4
  ret i32 %167
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_decode_packet_rest(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7) #0 {
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca [256 x i32], align 16
  %25 = alloca [256 x i32], align 16
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca ptr, align 8
  %29 = alloca ptr, align 8
  %30 = alloca [256 x i8], align 16
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca ptr, align 8
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca i32, align 4
  %42 = alloca ptr, align 8
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca i32, align 4
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca [16 x ptr], align 16
  %52 = alloca i32, align 4
  %53 = alloca [256 x i8], align 16
  %54 = alloca i32, align 4
  %55 = alloca ptr, align 8
  %56 = alloca ptr, align 8
  %57 = alloca float, align 4
  %58 = alloca float, align 4
  %59 = alloca i64, align 8
  store ptr %0, ptr %10, align 8
  store ptr %1, ptr %11, align 8
  store ptr %2, ptr %12, align 8
  store i32 %3, ptr %13, align 4
  store i32 %4, ptr %14, align 4
  store i32 %5, ptr %15, align 4
  store i32 %6, ptr %16, align 4
  store ptr %7, ptr %17, align 8
  %60 = load ptr, ptr %10, align 8
  %61 = getelementptr inbounds %struct.stb_vorbis, ptr %60, i32 0, i32 24
  %62 = load ptr, ptr %12, align 8
  %63 = getelementptr inbounds %struct.Mode, ptr %62, i32 0, i32 0
  %64 = load i8, ptr %63, align 2
  %65 = zext i8 %64 to i64
  %66 = getelementptr inbounds [2 x i32], ptr %61, i64 0, i64 %65
  %67 = load i32, ptr %66, align 4
  store i32 %67, ptr %22, align 4
  %68 = load ptr, ptr %10, align 8
  %69 = getelementptr inbounds %struct.stb_vorbis, ptr %68, i32 0, i32 36
  %70 = load ptr, ptr %69, align 8
  %71 = load ptr, ptr %12, align 8
  %72 = getelementptr inbounds %struct.Mode, ptr %71, i32 0, i32 1
  %73 = load i8, ptr %72, align 1
  %74 = zext i8 %73 to i64
  %75 = getelementptr inbounds %struct.Mapping, ptr %70, i64 %74
  store ptr %75, ptr %18, align 8
  %76 = load i32, ptr %22, align 4
  %77 = ashr i32 %76, 1
  store i32 %77, ptr %23, align 4
  store i32 0, ptr %19, align 4
  br label %78

78:                                               ; preds = %584, %8
  %79 = load i32, ptr %19, align 4
  %80 = load ptr, ptr %10, align 8
  %81 = getelementptr inbounds %struct.stb_vorbis, ptr %80, i32 0, i32 1
  %82 = load i32, ptr %81, align 4
  %83 = icmp slt i32 %79, %82
  br i1 %83, label %84, label %587

84:                                               ; preds = %78
  %85 = load ptr, ptr %18, align 8
  %86 = getelementptr inbounds %struct.Mapping, ptr %85, i32 0, i32 0
  %87 = load ptr, ptr %86, align 8
  %88 = load i32, ptr %19, align 4
  %89 = sext i32 %88 to i64
  %90 = getelementptr inbounds %struct.MappingChannel, ptr %87, i64 %89
  %91 = getelementptr inbounds %struct.MappingChannel, ptr %90, i32 0, i32 2
  %92 = load i8, ptr %91, align 1
  %93 = zext i8 %92 to i32
  store i32 %93, ptr %26, align 4
  %94 = load i32, ptr %19, align 4
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 %95
  store i32 0, ptr %96, align 4
  %97 = load ptr, ptr %18, align 8
  %98 = getelementptr inbounds %struct.Mapping, ptr %97, i32 0, i32 3
  %99 = load i32, ptr %26, align 4
  %100 = sext i32 %99 to i64
  %101 = getelementptr inbounds [16 x i8], ptr %98, i64 0, i64 %100
  %102 = load i8, ptr %101, align 1
  %103 = zext i8 %102 to i32
  store i32 %103, ptr %27, align 4
  %104 = load ptr, ptr %10, align 8
  %105 = getelementptr inbounds %struct.stb_vorbis, ptr %104, i32 0, i32 30
  %106 = load i32, ptr %27, align 4
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds [64 x i16], ptr %105, i64 0, i64 %107
  %109 = load i16, ptr %108, align 2
  %110 = zext i16 %109 to i32
  %111 = icmp eq i32 %110, 0
  br i1 %111, label %112, label %115

112:                                              ; preds = %84
  %113 = load ptr, ptr %10, align 8
  %114 = call i32 @error(ptr noundef %113, i32 noundef 21) #4
  store i32 %114, ptr %9, align 4
  br label %1147

115:                                              ; preds = %84
  %116 = load ptr, ptr %10, align 8
  %117 = getelementptr inbounds %struct.stb_vorbis, ptr %116, i32 0, i32 31
  %118 = load ptr, ptr %117, align 8
  %119 = load i32, ptr %27, align 4
  %120 = sext i32 %119 to i64
  %121 = getelementptr inbounds %union.Floor, ptr %118, i64 %120
  store ptr %121, ptr %28, align 8
  %122 = load ptr, ptr %10, align 8
  %123 = call i32 @get_bits(ptr noundef %122, i32 noundef 1) #4
  %124 = icmp ne i32 %123, 0
  br i1 %124, label %125, label %577

125:                                              ; preds = %115
  %126 = load ptr, ptr %28, align 8
  %127 = getelementptr inbounds %struct.Floor1, ptr %126, i32 0, i32 9
  %128 = load i8, ptr %127, align 4
  %129 = zext i8 %128 to i32
  %130 = sub nsw i32 %129, 1
  %131 = sext i32 %130 to i64
  %132 = getelementptr inbounds [4 x i32], ptr @vorbis_decode_packet_rest.range_list, i64 0, i64 %131
  %133 = load i32, ptr %132, align 4
  store i32 %133, ptr %31, align 4
  store i32 2, ptr %32, align 4
  %134 = load ptr, ptr %10, align 8
  %135 = getelementptr inbounds %struct.stb_vorbis, ptr %134, i32 0, i32 44
  %136 = load i32, ptr %19, align 4
  %137 = sext i32 %136 to i64
  %138 = getelementptr inbounds [16 x ptr], ptr %135, i64 0, i64 %137
  %139 = load ptr, ptr %138, align 8
  store ptr %139, ptr %29, align 8
  %140 = load ptr, ptr %10, align 8
  %141 = load i32, ptr %31, align 4
  %142 = call i32 @ilog(i32 noundef %141) #4
  %143 = sub nsw i32 %142, 1
  %144 = call i32 @get_bits(ptr noundef %140, i32 noundef %143) #4
  %145 = trunc i32 %144 to i16
  %146 = load ptr, ptr %29, align 8
  %147 = getelementptr inbounds i16, ptr %146, i64 0
  store i16 %145, ptr %147, align 2
  %148 = load ptr, ptr %10, align 8
  %149 = load i32, ptr %31, align 4
  %150 = call i32 @ilog(i32 noundef %149) #4
  %151 = sub nsw i32 %150, 1
  %152 = call i32 @get_bits(ptr noundef %148, i32 noundef %151) #4
  %153 = trunc i32 %152 to i16
  %154 = load ptr, ptr %29, align 8
  %155 = getelementptr inbounds i16, ptr %154, i64 1
  store i16 %153, ptr %155, align 2
  store i32 0, ptr %20, align 4
  br label %156

156:                                              ; preds = %381, %125
  %157 = load i32, ptr %20, align 4
  %158 = load ptr, ptr %28, align 8
  %159 = getelementptr inbounds %struct.Floor1, ptr %158, i32 0, i32 0
  %160 = load i8, ptr %159, align 4
  %161 = zext i8 %160 to i32
  %162 = icmp slt i32 %157, %161
  br i1 %162, label %163, label %384

163:                                              ; preds = %156
  %164 = load ptr, ptr %28, align 8
  %165 = getelementptr inbounds %struct.Floor1, ptr %164, i32 0, i32 1
  %166 = load i32, ptr %20, align 4
  %167 = sext i32 %166 to i64
  %168 = getelementptr inbounds [32 x i8], ptr %165, i64 0, i64 %167
  %169 = load i8, ptr %168, align 1
  %170 = zext i8 %169 to i32
  store i32 %170, ptr %33, align 4
  %171 = load ptr, ptr %28, align 8
  %172 = getelementptr inbounds %struct.Floor1, ptr %171, i32 0, i32 2
  %173 = load i32, ptr %33, align 4
  %174 = sext i32 %173 to i64
  %175 = getelementptr inbounds [16 x i8], ptr %172, i64 0, i64 %174
  %176 = load i8, ptr %175, align 1
  %177 = zext i8 %176 to i32
  store i32 %177, ptr %34, align 4
  %178 = load ptr, ptr %28, align 8
  %179 = getelementptr inbounds %struct.Floor1, ptr %178, i32 0, i32 3
  %180 = load i32, ptr %33, align 4
  %181 = sext i32 %180 to i64
  %182 = getelementptr inbounds [16 x i8], ptr %179, i64 0, i64 %181
  %183 = load i8, ptr %182, align 1
  %184 = zext i8 %183 to i32
  store i32 %184, ptr %35, align 4
  %185 = load i32, ptr %35, align 4
  %186 = shl i32 1, %185
  %187 = sub nsw i32 %186, 1
  store i32 %187, ptr %36, align 4
  store i32 0, ptr %37, align 4
  %188 = load i32, ptr %35, align 4
  %189 = icmp ne i32 %188, 0
  br i1 %189, label %190, label %268

190:                                              ; preds = %163
  %191 = load ptr, ptr %10, align 8
  %192 = getelementptr inbounds %struct.stb_vorbis, ptr %191, i32 0, i32 28
  %193 = load ptr, ptr %192, align 8
  %194 = load ptr, ptr %28, align 8
  %195 = getelementptr inbounds %struct.Floor1, ptr %194, i32 0, i32 4
  %196 = load i32, ptr %33, align 4
  %197 = sext i32 %196 to i64
  %198 = getelementptr inbounds [16 x i8], ptr %195, i64 0, i64 %197
  %199 = load i8, ptr %198, align 1
  %200 = zext i8 %199 to i32
  %201 = sext i32 %200 to i64
  %202 = getelementptr inbounds %struct.Codebook, ptr %193, i64 %201
  store ptr %202, ptr %38, align 8
  %203 = load ptr, ptr %10, align 8
  %204 = getelementptr inbounds %struct.stb_vorbis, ptr %203, i32 0, i32 65
  %205 = load i32, ptr %204, align 8
  %206 = icmp slt i32 %205, 10
  br i1 %206, label %207, label %209

207:                                              ; preds = %190
  %208 = load ptr, ptr %10, align 8
  call void @prep_huffman(ptr noundef %208) #4
  br label %209

209:                                              ; preds = %207, %190
  %210 = load ptr, ptr %10, align 8
  %211 = getelementptr inbounds %struct.stb_vorbis, ptr %210, i32 0, i32 64
  %212 = load i32, ptr %211, align 4
  %213 = and i32 %212, 1023
  store i32 %213, ptr %37, align 4
  %214 = load ptr, ptr %38, align 8
  %215 = getelementptr inbounds %struct.Codebook, ptr %214, i32 0, i32 12
  %216 = load i32, ptr %37, align 4
  %217 = sext i32 %216 to i64
  %218 = getelementptr inbounds [1024 x i16], ptr %215, i64 0, i64 %217
  %219 = load i16, ptr %218, align 2
  %220 = sext i16 %219 to i32
  store i32 %220, ptr %37, align 4
  %221 = load i32, ptr %37, align 4
  %222 = icmp sge i32 %221, 0
  br i1 %222, label %223, label %250

223:                                              ; preds = %209
  %224 = load ptr, ptr %38, align 8
  %225 = getelementptr inbounds %struct.Codebook, ptr %224, i32 0, i32 2
  %226 = load ptr, ptr %225, align 8
  %227 = load i32, ptr %37, align 4
  %228 = sext i32 %227 to i64
  %229 = getelementptr inbounds i8, ptr %226, i64 %228
  %230 = load i8, ptr %229, align 1
  %231 = zext i8 %230 to i32
  store i32 %231, ptr %39, align 4
  %232 = load i32, ptr %39, align 4
  %233 = load ptr, ptr %10, align 8
  %234 = getelementptr inbounds %struct.stb_vorbis, ptr %233, i32 0, i32 64
  %235 = load i32, ptr %234, align 4
  %236 = lshr i32 %235, %232
  store i32 %236, ptr %234, align 4
  %237 = load i32, ptr %39, align 4
  %238 = load ptr, ptr %10, align 8
  %239 = getelementptr inbounds %struct.stb_vorbis, ptr %238, i32 0, i32 65
  %240 = load i32, ptr %239, align 8
  %241 = sub nsw i32 %240, %237
  store i32 %241, ptr %239, align 8
  %242 = load ptr, ptr %10, align 8
  %243 = getelementptr inbounds %struct.stb_vorbis, ptr %242, i32 0, i32 65
  %244 = load i32, ptr %243, align 8
  %245 = icmp slt i32 %244, 0
  br i1 %245, label %246, label %249

246:                                              ; preds = %223
  %247 = load ptr, ptr %10, align 8
  %248 = getelementptr inbounds %struct.stb_vorbis, ptr %247, i32 0, i32 65
  store i32 0, ptr %248, align 8
  store i32 -1, ptr %37, align 4
  br label %249

249:                                              ; preds = %246, %223
  br label %254

250:                                              ; preds = %209
  %251 = load ptr, ptr %10, align 8
  %252 = load ptr, ptr %38, align 8
  %253 = call i32 @codebook_decode_scalar_raw(ptr noundef %251, ptr noundef %252) #4
  store i32 %253, ptr %37, align 4
  br label %254

254:                                              ; preds = %250, %249
  %255 = load ptr, ptr %38, align 8
  %256 = getelementptr inbounds %struct.Codebook, ptr %255, i32 0, i32 8
  %257 = load i8, ptr %256, align 1
  %258 = icmp ne i8 %257, 0
  br i1 %258, label %259, label %267

259:                                              ; preds = %254
  %260 = load ptr, ptr %38, align 8
  %261 = getelementptr inbounds %struct.Codebook, ptr %260, i32 0, i32 14
  %262 = load ptr, ptr %261, align 8
  %263 = load i32, ptr %37, align 4
  %264 = sext i32 %263 to i64
  %265 = getelementptr inbounds i32, ptr %262, i64 %264
  %266 = load i32, ptr %265, align 4
  store i32 %266, ptr %37, align 4
  br label %267

267:                                              ; preds = %259, %254
  br label %268

268:                                              ; preds = %267, %163
  store i32 0, ptr %21, align 4
  br label %269

269:                                              ; preds = %377, %268
  %270 = load i32, ptr %21, align 4
  %271 = load i32, ptr %34, align 4
  %272 = icmp slt i32 %270, %271
  br i1 %272, label %273, label %380

273:                                              ; preds = %269
  %274 = load ptr, ptr %28, align 8
  %275 = getelementptr inbounds %struct.Floor1, ptr %274, i32 0, i32 5
  %276 = load i32, ptr %33, align 4
  %277 = sext i32 %276 to i64
  %278 = getelementptr inbounds [16 x [8 x i16]], ptr %275, i64 0, i64 %277
  %279 = load i32, ptr %37, align 4
  %280 = load i32, ptr %36, align 4
  %281 = and i32 %279, %280
  %282 = sext i32 %281 to i64
  %283 = getelementptr inbounds [8 x i16], ptr %278, i64 0, i64 %282
  %284 = load i16, ptr %283, align 2
  %285 = sext i16 %284 to i32
  store i32 %285, ptr %40, align 4
  %286 = load i32, ptr %37, align 4
  %287 = load i32, ptr %35, align 4
  %288 = ashr i32 %286, %287
  store i32 %288, ptr %37, align 4
  %289 = load i32, ptr %40, align 4
  %290 = icmp sge i32 %289, 0
  br i1 %290, label %291, label %370

291:                                              ; preds = %273
  %292 = load ptr, ptr %10, align 8
  %293 = getelementptr inbounds %struct.stb_vorbis, ptr %292, i32 0, i32 28
  %294 = load ptr, ptr %293, align 8
  %295 = load i32, ptr %40, align 4
  %296 = sext i32 %295 to i64
  %297 = getelementptr inbounds %struct.Codebook, ptr %294, i64 %296
  store ptr %297, ptr %42, align 8
  %298 = load ptr, ptr %10, align 8
  %299 = getelementptr inbounds %struct.stb_vorbis, ptr %298, i32 0, i32 65
  %300 = load i32, ptr %299, align 8
  %301 = icmp slt i32 %300, 10
  br i1 %301, label %302, label %304

302:                                              ; preds = %291
  %303 = load ptr, ptr %10, align 8
  call void @prep_huffman(ptr noundef %303) #4
  br label %304

304:                                              ; preds = %302, %291
  %305 = load ptr, ptr %10, align 8
  %306 = getelementptr inbounds %struct.stb_vorbis, ptr %305, i32 0, i32 64
  %307 = load i32, ptr %306, align 4
  %308 = and i32 %307, 1023
  store i32 %308, ptr %41, align 4
  %309 = load ptr, ptr %42, align 8
  %310 = getelementptr inbounds %struct.Codebook, ptr %309, i32 0, i32 12
  %311 = load i32, ptr %41, align 4
  %312 = sext i32 %311 to i64
  %313 = getelementptr inbounds [1024 x i16], ptr %310, i64 0, i64 %312
  %314 = load i16, ptr %313, align 2
  %315 = sext i16 %314 to i32
  store i32 %315, ptr %41, align 4
  %316 = load i32, ptr %41, align 4
  %317 = icmp sge i32 %316, 0
  br i1 %317, label %318, label %345

318:                                              ; preds = %304
  %319 = load ptr, ptr %42, align 8
  %320 = getelementptr inbounds %struct.Codebook, ptr %319, i32 0, i32 2
  %321 = load ptr, ptr %320, align 8
  %322 = load i32, ptr %41, align 4
  %323 = sext i32 %322 to i64
  %324 = getelementptr inbounds i8, ptr %321, i64 %323
  %325 = load i8, ptr %324, align 1
  %326 = zext i8 %325 to i32
  store i32 %326, ptr %43, align 4
  %327 = load i32, ptr %43, align 4
  %328 = load ptr, ptr %10, align 8
  %329 = getelementptr inbounds %struct.stb_vorbis, ptr %328, i32 0, i32 64
  %330 = load i32, ptr %329, align 4
  %331 = lshr i32 %330, %327
  store i32 %331, ptr %329, align 4
  %332 = load i32, ptr %43, align 4
  %333 = load ptr, ptr %10, align 8
  %334 = getelementptr inbounds %struct.stb_vorbis, ptr %333, i32 0, i32 65
  %335 = load i32, ptr %334, align 8
  %336 = sub nsw i32 %335, %332
  store i32 %336, ptr %334, align 8
  %337 = load ptr, ptr %10, align 8
  %338 = getelementptr inbounds %struct.stb_vorbis, ptr %337, i32 0, i32 65
  %339 = load i32, ptr %338, align 8
  %340 = icmp slt i32 %339, 0
  br i1 %340, label %341, label %344

341:                                              ; preds = %318
  %342 = load ptr, ptr %10, align 8
  %343 = getelementptr inbounds %struct.stb_vorbis, ptr %342, i32 0, i32 65
  store i32 0, ptr %343, align 8
  store i32 -1, ptr %41, align 4
  br label %344

344:                                              ; preds = %341, %318
  br label %349

345:                                              ; preds = %304
  %346 = load ptr, ptr %10, align 8
  %347 = load ptr, ptr %42, align 8
  %348 = call i32 @codebook_decode_scalar_raw(ptr noundef %346, ptr noundef %347) #4
  store i32 %348, ptr %41, align 4
  br label %349

349:                                              ; preds = %345, %344
  %350 = load ptr, ptr %42, align 8
  %351 = getelementptr inbounds %struct.Codebook, ptr %350, i32 0, i32 8
  %352 = load i8, ptr %351, align 1
  %353 = icmp ne i8 %352, 0
  br i1 %353, label %354, label %362

354:                                              ; preds = %349
  %355 = load ptr, ptr %42, align 8
  %356 = getelementptr inbounds %struct.Codebook, ptr %355, i32 0, i32 14
  %357 = load ptr, ptr %356, align 8
  %358 = load i32, ptr %41, align 4
  %359 = sext i32 %358 to i64
  %360 = getelementptr inbounds i32, ptr %357, i64 %359
  %361 = load i32, ptr %360, align 4
  store i32 %361, ptr %41, align 4
  br label %362

362:                                              ; preds = %354, %349
  %363 = load i32, ptr %41, align 4
  %364 = trunc i32 %363 to i16
  %365 = load ptr, ptr %29, align 8
  %366 = load i32, ptr %32, align 4
  %367 = add nsw i32 %366, 1
  store i32 %367, ptr %32, align 4
  %368 = sext i32 %366 to i64
  %369 = getelementptr inbounds i16, ptr %365, i64 %368
  store i16 %364, ptr %369, align 2
  br label %376

370:                                              ; preds = %273
  %371 = load ptr, ptr %29, align 8
  %372 = load i32, ptr %32, align 4
  %373 = add nsw i32 %372, 1
  store i32 %373, ptr %32, align 4
  %374 = sext i32 %372 to i64
  %375 = getelementptr inbounds i16, ptr %371, i64 %374
  store i16 0, ptr %375, align 2
  br label %376

376:                                              ; preds = %370, %362
  br label %377

377:                                              ; preds = %376
  %378 = load i32, ptr %21, align 4
  %379 = add nsw i32 %378, 1
  store i32 %379, ptr %21, align 4
  br label %269, !llvm.loop !104

380:                                              ; preds = %269
  br label %381

381:                                              ; preds = %380
  %382 = load i32, ptr %20, align 4
  %383 = add nsw i32 %382, 1
  store i32 %383, ptr %20, align 4
  br label %156, !llvm.loop !105

384:                                              ; preds = %156
  %385 = load ptr, ptr %10, align 8
  %386 = getelementptr inbounds %struct.stb_vorbis, ptr %385, i32 0, i32 65
  %387 = load i32, ptr %386, align 8
  %388 = icmp eq i32 %387, -1
  br i1 %388, label %389, label %390

389:                                              ; preds = %384
  br label %578

390:                                              ; preds = %384
  %391 = getelementptr inbounds [256 x i8], ptr %30, i64 0, i64 1
  store i8 1, ptr %391, align 1
  %392 = getelementptr inbounds [256 x i8], ptr %30, i64 0, i64 0
  store i8 1, ptr %392, align 16
  store i32 2, ptr %20, align 4
  br label %393

393:                                              ; preds = %551, %390
  %394 = load i32, ptr %20, align 4
  %395 = load ptr, ptr %28, align 8
  %396 = getelementptr inbounds %struct.Floor1, ptr %395, i32 0, i32 11
  %397 = load i32, ptr %396, align 4
  %398 = icmp slt i32 %394, %397
  br i1 %398, label %399, label %554

399:                                              ; preds = %393
  %400 = load ptr, ptr %28, align 8
  %401 = getelementptr inbounds %struct.Floor1, ptr %400, i32 0, i32 8
  %402 = load i32, ptr %20, align 4
  %403 = sext i32 %402 to i64
  %404 = getelementptr inbounds [250 x [2 x i8]], ptr %401, i64 0, i64 %403
  %405 = getelementptr inbounds [2 x i8], ptr %404, i64 0, i64 0
  %406 = load i8, ptr %405, align 2
  %407 = zext i8 %406 to i32
  store i32 %407, ptr %44, align 4
  %408 = load ptr, ptr %28, align 8
  %409 = getelementptr inbounds %struct.Floor1, ptr %408, i32 0, i32 8
  %410 = load i32, ptr %20, align 4
  %411 = sext i32 %410 to i64
  %412 = getelementptr inbounds [250 x [2 x i8]], ptr %409, i64 0, i64 %411
  %413 = getelementptr inbounds [2 x i8], ptr %412, i64 0, i64 1
  %414 = load i8, ptr %413, align 1
  %415 = zext i8 %414 to i32
  store i32 %415, ptr %45, align 4
  %416 = load ptr, ptr %28, align 8
  %417 = getelementptr inbounds %struct.Floor1, ptr %416, i32 0, i32 6
  %418 = load i32, ptr %20, align 4
  %419 = sext i32 %418 to i64
  %420 = getelementptr inbounds [250 x i16], ptr %417, i64 0, i64 %419
  %421 = load i16, ptr %420, align 2
  %422 = zext i16 %421 to i32
  %423 = load ptr, ptr %28, align 8
  %424 = getelementptr inbounds %struct.Floor1, ptr %423, i32 0, i32 6
  %425 = load i32, ptr %44, align 4
  %426 = sext i32 %425 to i64
  %427 = getelementptr inbounds [250 x i16], ptr %424, i64 0, i64 %426
  %428 = load i16, ptr %427, align 2
  %429 = zext i16 %428 to i32
  %430 = load ptr, ptr %28, align 8
  %431 = getelementptr inbounds %struct.Floor1, ptr %430, i32 0, i32 6
  %432 = load i32, ptr %45, align 4
  %433 = sext i32 %432 to i64
  %434 = getelementptr inbounds [250 x i16], ptr %431, i64 0, i64 %433
  %435 = load i16, ptr %434, align 2
  %436 = zext i16 %435 to i32
  %437 = load ptr, ptr %29, align 8
  %438 = load i32, ptr %44, align 4
  %439 = sext i32 %438 to i64
  %440 = getelementptr inbounds i16, ptr %437, i64 %439
  %441 = load i16, ptr %440, align 2
  %442 = sext i16 %441 to i32
  %443 = load ptr, ptr %29, align 8
  %444 = load i32, ptr %45, align 4
  %445 = sext i32 %444 to i64
  %446 = getelementptr inbounds i16, ptr %443, i64 %445
  %447 = load i16, ptr %446, align 2
  %448 = sext i16 %447 to i32
  %449 = call i32 @predict_point(i32 noundef %422, i32 noundef %429, i32 noundef %436, i32 noundef %442, i32 noundef %448) #4
  store i32 %449, ptr %46, align 4
  %450 = load ptr, ptr %29, align 8
  %451 = load i32, ptr %20, align 4
  %452 = sext i32 %451 to i64
  %453 = getelementptr inbounds i16, ptr %450, i64 %452
  %454 = load i16, ptr %453, align 2
  %455 = sext i16 %454 to i32
  store i32 %455, ptr %50, align 4
  %456 = load i32, ptr %31, align 4
  %457 = load i32, ptr %46, align 4
  %458 = sub nsw i32 %456, %457
  store i32 %458, ptr %47, align 4
  %459 = load i32, ptr %46, align 4
  store i32 %459, ptr %48, align 4
  %460 = load i32, ptr %47, align 4
  %461 = load i32, ptr %48, align 4
  %462 = icmp slt i32 %460, %461
  br i1 %462, label %463, label %466

463:                                              ; preds = %399
  %464 = load i32, ptr %47, align 4
  %465 = mul nsw i32 %464, 2
  store i32 %465, ptr %49, align 4
  br label %469

466:                                              ; preds = %399
  %467 = load i32, ptr %48, align 4
  %468 = mul nsw i32 %467, 2
  store i32 %468, ptr %49, align 4
  br label %469

469:                                              ; preds = %466, %463
  %470 = load i32, ptr %50, align 4
  %471 = icmp ne i32 %470, 0
  br i1 %471, label %472, label %540

472:                                              ; preds = %469
  %473 = load i32, ptr %45, align 4
  %474 = sext i32 %473 to i64
  %475 = getelementptr inbounds [256 x i8], ptr %30, i64 0, i64 %474
  store i8 1, ptr %475, align 1
  %476 = load i32, ptr %44, align 4
  %477 = sext i32 %476 to i64
  %478 = getelementptr inbounds [256 x i8], ptr %30, i64 0, i64 %477
  store i8 1, ptr %478, align 1
  %479 = load i32, ptr %20, align 4
  %480 = sext i32 %479 to i64
  %481 = getelementptr inbounds [256 x i8], ptr %30, i64 0, i64 %480
  store i8 1, ptr %481, align 1
  %482 = load i32, ptr %50, align 4
  %483 = load i32, ptr %49, align 4
  %484 = icmp sge i32 %482, %483
  br i1 %484, label %485, label %513

485:                                              ; preds = %472
  %486 = load i32, ptr %47, align 4
  %487 = load i32, ptr %48, align 4
  %488 = icmp sgt i32 %486, %487
  br i1 %488, label %489, label %500

489:                                              ; preds = %485
  %490 = load i32, ptr %50, align 4
  %491 = load i32, ptr %48, align 4
  %492 = sub nsw i32 %490, %491
  %493 = load i32, ptr %46, align 4
  %494 = add nsw i32 %492, %493
  %495 = trunc i32 %494 to i16
  %496 = load ptr, ptr %29, align 8
  %497 = load i32, ptr %20, align 4
  %498 = sext i32 %497 to i64
  %499 = getelementptr inbounds i16, ptr %496, i64 %498
  store i16 %495, ptr %499, align 2
  br label %512

500:                                              ; preds = %485
  %501 = load i32, ptr %46, align 4
  %502 = load i32, ptr %50, align 4
  %503 = sub nsw i32 %501, %502
  %504 = load i32, ptr %47, align 4
  %505 = add nsw i32 %503, %504
  %506 = sub nsw i32 %505, 1
  %507 = trunc i32 %506 to i16
  %508 = load ptr, ptr %29, align 8
  %509 = load i32, ptr %20, align 4
  %510 = sext i32 %509 to i64
  %511 = getelementptr inbounds i16, ptr %508, i64 %510
  store i16 %507, ptr %511, align 2
  br label %512

512:                                              ; preds = %500, %489
  br label %539

513:                                              ; preds = %472
  %514 = load i32, ptr %50, align 4
  %515 = and i32 %514, 1
  %516 = icmp ne i32 %515, 0
  br i1 %516, label %517, label %528

517:                                              ; preds = %513
  %518 = load i32, ptr %46, align 4
  %519 = load i32, ptr %50, align 4
  %520 = add nsw i32 %519, 1
  %521 = ashr i32 %520, 1
  %522 = sub nsw i32 %518, %521
  %523 = trunc i32 %522 to i16
  %524 = load ptr, ptr %29, align 8
  %525 = load i32, ptr %20, align 4
  %526 = sext i32 %525 to i64
  %527 = getelementptr inbounds i16, ptr %524, i64 %526
  store i16 %523, ptr %527, align 2
  br label %538

528:                                              ; preds = %513
  %529 = load i32, ptr %46, align 4
  %530 = load i32, ptr %50, align 4
  %531 = ashr i32 %530, 1
  %532 = add nsw i32 %529, %531
  %533 = trunc i32 %532 to i16
  %534 = load ptr, ptr %29, align 8
  %535 = load i32, ptr %20, align 4
  %536 = sext i32 %535 to i64
  %537 = getelementptr inbounds i16, ptr %534, i64 %536
  store i16 %533, ptr %537, align 2
  br label %538

538:                                              ; preds = %528, %517
  br label %539

539:                                              ; preds = %538, %512
  br label %550

540:                                              ; preds = %469
  %541 = load i32, ptr %20, align 4
  %542 = sext i32 %541 to i64
  %543 = getelementptr inbounds [256 x i8], ptr %30, i64 0, i64 %542
  store i8 0, ptr %543, align 1
  %544 = load i32, ptr %46, align 4
  %545 = trunc i32 %544 to i16
  %546 = load ptr, ptr %29, align 8
  %547 = load i32, ptr %20, align 4
  %548 = sext i32 %547 to i64
  %549 = getelementptr inbounds i16, ptr %546, i64 %548
  store i16 %545, ptr %549, align 2
  br label %550

550:                                              ; preds = %540, %539
  br label %551

551:                                              ; preds = %550
  %552 = load i32, ptr %20, align 4
  %553 = add nsw i32 %552, 1
  store i32 %553, ptr %20, align 4
  br label %393, !llvm.loop !106

554:                                              ; preds = %393
  store i32 0, ptr %20, align 4
  br label %555

555:                                              ; preds = %573, %554
  %556 = load i32, ptr %20, align 4
  %557 = load ptr, ptr %28, align 8
  %558 = getelementptr inbounds %struct.Floor1, ptr %557, i32 0, i32 11
  %559 = load i32, ptr %558, align 4
  %560 = icmp slt i32 %556, %559
  br i1 %560, label %561, label %576

561:                                              ; preds = %555
  %562 = load i32, ptr %20, align 4
  %563 = sext i32 %562 to i64
  %564 = getelementptr inbounds [256 x i8], ptr %30, i64 0, i64 %563
  %565 = load i8, ptr %564, align 1
  %566 = icmp ne i8 %565, 0
  br i1 %566, label %572, label %567

567:                                              ; preds = %561
  %568 = load ptr, ptr %29, align 8
  %569 = load i32, ptr %20, align 4
  %570 = sext i32 %569 to i64
  %571 = getelementptr inbounds i16, ptr %568, i64 %570
  store i16 -1, ptr %571, align 2
  br label %572

572:                                              ; preds = %567, %561
  br label %573

573:                                              ; preds = %572
  %574 = load i32, ptr %20, align 4
  %575 = add nsw i32 %574, 1
  store i32 %575, ptr %20, align 4
  br label %555, !llvm.loop !107

576:                                              ; preds = %555
  br label %582

577:                                              ; preds = %115
  br label %578

578:                                              ; preds = %577, %389
  %579 = load i32, ptr %19, align 4
  %580 = sext i32 %579 to i64
  %581 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 %580
  store i32 1, ptr %581, align 4
  br label %582

582:                                              ; preds = %578, %576
  br label %583

583:                                              ; preds = %582
  br label %584

584:                                              ; preds = %583
  %585 = load i32, ptr %19, align 4
  %586 = add nsw i32 %585, 1
  store i32 %586, ptr %19, align 4
  br label %78, !llvm.loop !108

587:                                              ; preds = %78
  %588 = load ptr, ptr %10, align 8
  %589 = getelementptr inbounds %struct.stb_vorbis, ptr %588, i32 0, i32 19
  %590 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %589, i32 0, i32 0
  %591 = load ptr, ptr %590, align 8
  %592 = icmp ne ptr %591, null
  br i1 %592, label %593, label %594

593:                                              ; preds = %587
  br label %594

594:                                              ; preds = %593, %587
  %595 = getelementptr inbounds [256 x i32], ptr %25, i64 0, i64 0
  %596 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 0
  %597 = load ptr, ptr %10, align 8
  %598 = getelementptr inbounds %struct.stb_vorbis, ptr %597, i32 0, i32 1
  %599 = load i32, ptr %598, align 4
  %600 = sext i32 %599 to i64
  %601 = mul i64 4, %600
  %602 = call ptr @memcpy(ptr noundef %595, ptr noundef %596, i64 noundef %601) #4
  store i32 0, ptr %19, align 4
  br label %603

603:                                              ; preds = %658, %594
  %604 = load i32, ptr %19, align 4
  %605 = load ptr, ptr %18, align 8
  %606 = getelementptr inbounds %struct.Mapping, ptr %605, i32 0, i32 1
  %607 = load i16, ptr %606, align 8
  %608 = zext i16 %607 to i32
  %609 = icmp slt i32 %604, %608
  br i1 %609, label %610, label %661

610:                                              ; preds = %603
  %611 = load ptr, ptr %18, align 8
  %612 = getelementptr inbounds %struct.Mapping, ptr %611, i32 0, i32 0
  %613 = load ptr, ptr %612, align 8
  %614 = load i32, ptr %19, align 4
  %615 = sext i32 %614 to i64
  %616 = getelementptr inbounds %struct.MappingChannel, ptr %613, i64 %615
  %617 = getelementptr inbounds %struct.MappingChannel, ptr %616, i32 0, i32 0
  %618 = load i8, ptr %617, align 1
  %619 = zext i8 %618 to i64
  %620 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 %619
  %621 = load i32, ptr %620, align 4
  %622 = icmp ne i32 %621, 0
  br i1 %622, label %623, label %636

623:                                              ; preds = %610
  %624 = load ptr, ptr %18, align 8
  %625 = getelementptr inbounds %struct.Mapping, ptr %624, i32 0, i32 0
  %626 = load ptr, ptr %625, align 8
  %627 = load i32, ptr %19, align 4
  %628 = sext i32 %627 to i64
  %629 = getelementptr inbounds %struct.MappingChannel, ptr %626, i64 %628
  %630 = getelementptr inbounds %struct.MappingChannel, ptr %629, i32 0, i32 1
  %631 = load i8, ptr %630, align 1
  %632 = zext i8 %631 to i64
  %633 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 %632
  %634 = load i32, ptr %633, align 4
  %635 = icmp ne i32 %634, 0
  br i1 %635, label %657, label %636

636:                                              ; preds = %623, %610
  %637 = load ptr, ptr %18, align 8
  %638 = getelementptr inbounds %struct.Mapping, ptr %637, i32 0, i32 0
  %639 = load ptr, ptr %638, align 8
  %640 = load i32, ptr %19, align 4
  %641 = sext i32 %640 to i64
  %642 = getelementptr inbounds %struct.MappingChannel, ptr %639, i64 %641
  %643 = getelementptr inbounds %struct.MappingChannel, ptr %642, i32 0, i32 1
  %644 = load i8, ptr %643, align 1
  %645 = zext i8 %644 to i64
  %646 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 %645
  store i32 0, ptr %646, align 4
  %647 = load ptr, ptr %18, align 8
  %648 = getelementptr inbounds %struct.Mapping, ptr %647, i32 0, i32 0
  %649 = load ptr, ptr %648, align 8
  %650 = load i32, ptr %19, align 4
  %651 = sext i32 %650 to i64
  %652 = getelementptr inbounds %struct.MappingChannel, ptr %649, i64 %651
  %653 = getelementptr inbounds %struct.MappingChannel, ptr %652, i32 0, i32 0
  %654 = load i8, ptr %653, align 1
  %655 = zext i8 %654 to i64
  %656 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 %655
  store i32 0, ptr %656, align 4
  br label %657

657:                                              ; preds = %636, %623
  br label %658

658:                                              ; preds = %657
  %659 = load i32, ptr %19, align 4
  %660 = add nsw i32 %659, 1
  store i32 %660, ptr %19, align 4
  br label %603, !llvm.loop !109

661:                                              ; preds = %603
  store i32 0, ptr %19, align 4
  br label %662

662:                                              ; preds = %735, %661
  %663 = load i32, ptr %19, align 4
  %664 = load ptr, ptr %18, align 8
  %665 = getelementptr inbounds %struct.Mapping, ptr %664, i32 0, i32 2
  %666 = load i8, ptr %665, align 2
  %667 = zext i8 %666 to i32
  %668 = icmp slt i32 %663, %667
  br i1 %668, label %669, label %738

669:                                              ; preds = %662
  store i32 0, ptr %54, align 4
  store i32 0, ptr %20, align 4
  br label %670

670:                                              ; preds = %718, %669
  %671 = load i32, ptr %20, align 4
  %672 = load ptr, ptr %10, align 8
  %673 = getelementptr inbounds %struct.stb_vorbis, ptr %672, i32 0, i32 1
  %674 = load i32, ptr %673, align 4
  %675 = icmp slt i32 %671, %674
  br i1 %675, label %676, label %721

676:                                              ; preds = %670
  %677 = load ptr, ptr %18, align 8
  %678 = getelementptr inbounds %struct.Mapping, ptr %677, i32 0, i32 0
  %679 = load ptr, ptr %678, align 8
  %680 = load i32, ptr %20, align 4
  %681 = sext i32 %680 to i64
  %682 = getelementptr inbounds %struct.MappingChannel, ptr %679, i64 %681
  %683 = getelementptr inbounds %struct.MappingChannel, ptr %682, i32 0, i32 2
  %684 = load i8, ptr %683, align 1
  %685 = zext i8 %684 to i32
  %686 = load i32, ptr %19, align 4
  %687 = icmp eq i32 %685, %686
  br i1 %687, label %688, label %717

688:                                              ; preds = %676
  %689 = load i32, ptr %20, align 4
  %690 = sext i32 %689 to i64
  %691 = getelementptr inbounds [256 x i32], ptr %24, i64 0, i64 %690
  %692 = load i32, ptr %691, align 4
  %693 = icmp ne i32 %692, 0
  br i1 %693, label %694, label %701

694:                                              ; preds = %688
  %695 = load i32, ptr %54, align 4
  %696 = sext i32 %695 to i64
  %697 = getelementptr inbounds [256 x i8], ptr %53, i64 0, i64 %696
  store i8 1, ptr %697, align 1
  %698 = load i32, ptr %54, align 4
  %699 = sext i32 %698 to i64
  %700 = getelementptr inbounds [16 x ptr], ptr %51, i64 0, i64 %699
  store ptr null, ptr %700, align 8
  br label %714

701:                                              ; preds = %688
  %702 = load i32, ptr %54, align 4
  %703 = sext i32 %702 to i64
  %704 = getelementptr inbounds [256 x i8], ptr %53, i64 0, i64 %703
  store i8 0, ptr %704, align 1
  %705 = load ptr, ptr %10, align 8
  %706 = getelementptr inbounds %struct.stb_vorbis, ptr %705, i32 0, i32 40
  %707 = load i32, ptr %20, align 4
  %708 = sext i32 %707 to i64
  %709 = getelementptr inbounds [16 x ptr], ptr %706, i64 0, i64 %708
  %710 = load ptr, ptr %709, align 8
  %711 = load i32, ptr %54, align 4
  %712 = sext i32 %711 to i64
  %713 = getelementptr inbounds [16 x ptr], ptr %51, i64 0, i64 %712
  store ptr %710, ptr %713, align 8
  br label %714

714:                                              ; preds = %701, %694
  %715 = load i32, ptr %54, align 4
  %716 = add nsw i32 %715, 1
  store i32 %716, ptr %54, align 4
  br label %717

717:                                              ; preds = %714, %676
  br label %718

718:                                              ; preds = %717
  %719 = load i32, ptr %20, align 4
  %720 = add nsw i32 %719, 1
  store i32 %720, ptr %20, align 4
  br label %670, !llvm.loop !110

721:                                              ; preds = %670
  %722 = load ptr, ptr %18, align 8
  %723 = getelementptr inbounds %struct.Mapping, ptr %722, i32 0, i32 4
  %724 = load i32, ptr %19, align 4
  %725 = sext i32 %724 to i64
  %726 = getelementptr inbounds [16 x i8], ptr %723, i64 0, i64 %725
  %727 = load i8, ptr %726, align 1
  %728 = zext i8 %727 to i32
  store i32 %728, ptr %52, align 4
  %729 = load ptr, ptr %10, align 8
  %730 = getelementptr inbounds [16 x ptr], ptr %51, i64 0, i64 0
  %731 = load i32, ptr %54, align 4
  %732 = load i32, ptr %23, align 4
  %733 = load i32, ptr %52, align 4
  %734 = getelementptr inbounds [256 x i8], ptr %53, i64 0, i64 0
  call void @decode_residue(ptr noundef %729, ptr noundef %730, i32 noundef %731, i32 noundef %732, i32 noundef %733, ptr noundef %734) #4
  br label %735

735:                                              ; preds = %721
  %736 = load i32, ptr %19, align 4
  %737 = add nsw i32 %736, 1
  store i32 %737, ptr %19, align 4
  br label %662, !llvm.loop !111

738:                                              ; preds = %662
  %739 = load ptr, ptr %10, align 8
  %740 = getelementptr inbounds %struct.stb_vorbis, ptr %739, i32 0, i32 19
  %741 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %740, i32 0, i32 0
  %742 = load ptr, ptr %741, align 8
  %743 = icmp ne ptr %742, null
  br i1 %743, label %744, label %745

744:                                              ; preds = %738
  br label %745

745:                                              ; preds = %744, %738
  %746 = load ptr, ptr %18, align 8
  %747 = getelementptr inbounds %struct.Mapping, ptr %746, i32 0, i32 1
  %748 = load i16, ptr %747, align 8
  %749 = zext i16 %748 to i32
  %750 = sub nsw i32 %749, 1
  store i32 %750, ptr %19, align 4
  br label %751

751:                                              ; preds = %891, %745
  %752 = load i32, ptr %19, align 4
  %753 = icmp sge i32 %752, 0
  br i1 %753, label %754, label %894

754:                                              ; preds = %751
  %755 = load ptr, ptr %10, align 8
  %756 = getelementptr inbounds %struct.stb_vorbis, ptr %755, i32 0, i32 40
  %757 = load ptr, ptr %18, align 8
  %758 = getelementptr inbounds %struct.Mapping, ptr %757, i32 0, i32 0
  %759 = load ptr, ptr %758, align 8
  %760 = load i32, ptr %19, align 4
  %761 = sext i32 %760 to i64
  %762 = getelementptr inbounds %struct.MappingChannel, ptr %759, i64 %761
  %763 = getelementptr inbounds %struct.MappingChannel, ptr %762, i32 0, i32 0
  %764 = load i8, ptr %763, align 1
  %765 = zext i8 %764 to i64
  %766 = getelementptr inbounds [16 x ptr], ptr %756, i64 0, i64 %765
  %767 = load ptr, ptr %766, align 8
  store ptr %767, ptr %55, align 8
  %768 = load ptr, ptr %10, align 8
  %769 = getelementptr inbounds %struct.stb_vorbis, ptr %768, i32 0, i32 40
  %770 = load ptr, ptr %18, align 8
  %771 = getelementptr inbounds %struct.Mapping, ptr %770, i32 0, i32 0
  %772 = load ptr, ptr %771, align 8
  %773 = load i32, ptr %19, align 4
  %774 = sext i32 %773 to i64
  %775 = getelementptr inbounds %struct.MappingChannel, ptr %772, i64 %774
  %776 = getelementptr inbounds %struct.MappingChannel, ptr %775, i32 0, i32 1
  %777 = load i8, ptr %776, align 1
  %778 = zext i8 %777 to i64
  %779 = getelementptr inbounds [16 x ptr], ptr %769, i64 0, i64 %778
  %780 = load ptr, ptr %779, align 8
  store ptr %780, ptr %56, align 8
  store i32 0, ptr %20, align 4
  br label %781

781:                                              ; preds = %887, %754
  %782 = load i32, ptr %20, align 4
  %783 = load i32, ptr %23, align 4
  %784 = icmp slt i32 %782, %783
  br i1 %784, label %785, label %890

785:                                              ; preds = %781
  %786 = load ptr, ptr %55, align 8
  %787 = load i32, ptr %20, align 4
  %788 = sext i32 %787 to i64
  %789 = getelementptr inbounds float, ptr %786, i64 %788
  %790 = load float, ptr %789, align 4
  %791 = fcmp ogt float %790, 0.000000e+00
  br i1 %791, label %792, label %834

792:                                              ; preds = %785
  %793 = load ptr, ptr %56, align 8
  %794 = load i32, ptr %20, align 4
  %795 = sext i32 %794 to i64
  %796 = getelementptr inbounds float, ptr %793, i64 %795
  %797 = load float, ptr %796, align 4
  %798 = fcmp ogt float %797, 0.000000e+00
  br i1 %798, label %799, label %816

799:                                              ; preds = %792
  %800 = load ptr, ptr %55, align 8
  %801 = load i32, ptr %20, align 4
  %802 = sext i32 %801 to i64
  %803 = getelementptr inbounds float, ptr %800, i64 %802
  %804 = load float, ptr %803, align 4
  store float %804, ptr %58, align 4
  %805 = load ptr, ptr %55, align 8
  %806 = load i32, ptr %20, align 4
  %807 = sext i32 %806 to i64
  %808 = getelementptr inbounds float, ptr %805, i64 %807
  %809 = load float, ptr %808, align 4
  %810 = load ptr, ptr %56, align 8
  %811 = load i32, ptr %20, align 4
  %812 = sext i32 %811 to i64
  %813 = getelementptr inbounds float, ptr %810, i64 %812
  %814 = load float, ptr %813, align 4
  %815 = fsub float %809, %814
  store float %815, ptr %57, align 4
  br label %833

816:                                              ; preds = %792
  %817 = load ptr, ptr %55, align 8
  %818 = load i32, ptr %20, align 4
  %819 = sext i32 %818 to i64
  %820 = getelementptr inbounds float, ptr %817, i64 %819
  %821 = load float, ptr %820, align 4
  store float %821, ptr %57, align 4
  %822 = load ptr, ptr %55, align 8
  %823 = load i32, ptr %20, align 4
  %824 = sext i32 %823 to i64
  %825 = getelementptr inbounds float, ptr %822, i64 %824
  %826 = load float, ptr %825, align 4
  %827 = load ptr, ptr %56, align 8
  %828 = load i32, ptr %20, align 4
  %829 = sext i32 %828 to i64
  %830 = getelementptr inbounds float, ptr %827, i64 %829
  %831 = load float, ptr %830, align 4
  %832 = fadd float %826, %831
  store float %832, ptr %58, align 4
  br label %833

833:                                              ; preds = %816, %799
  br label %876

834:                                              ; preds = %785
  %835 = load ptr, ptr %56, align 8
  %836 = load i32, ptr %20, align 4
  %837 = sext i32 %836 to i64
  %838 = getelementptr inbounds float, ptr %835, i64 %837
  %839 = load float, ptr %838, align 4
  %840 = fcmp ogt float %839, 0.000000e+00
  br i1 %840, label %841, label %858

841:                                              ; preds = %834
  %842 = load ptr, ptr %55, align 8
  %843 = load i32, ptr %20, align 4
  %844 = sext i32 %843 to i64
  %845 = getelementptr inbounds float, ptr %842, i64 %844
  %846 = load float, ptr %845, align 4
  store float %846, ptr %58, align 4
  %847 = load ptr, ptr %55, align 8
  %848 = load i32, ptr %20, align 4
  %849 = sext i32 %848 to i64
  %850 = getelementptr inbounds float, ptr %847, i64 %849
  %851 = load float, ptr %850, align 4
  %852 = load ptr, ptr %56, align 8
  %853 = load i32, ptr %20, align 4
  %854 = sext i32 %853 to i64
  %855 = getelementptr inbounds float, ptr %852, i64 %854
  %856 = load float, ptr %855, align 4
  %857 = fadd float %851, %856
  store float %857, ptr %57, align 4
  br label %875

858:                                              ; preds = %834
  %859 = load ptr, ptr %55, align 8
  %860 = load i32, ptr %20, align 4
  %861 = sext i32 %860 to i64
  %862 = getelementptr inbounds float, ptr %859, i64 %861
  %863 = load float, ptr %862, align 4
  store float %863, ptr %57, align 4
  %864 = load ptr, ptr %55, align 8
  %865 = load i32, ptr %20, align 4
  %866 = sext i32 %865 to i64
  %867 = getelementptr inbounds float, ptr %864, i64 %866
  %868 = load float, ptr %867, align 4
  %869 = load ptr, ptr %56, align 8
  %870 = load i32, ptr %20, align 4
  %871 = sext i32 %870 to i64
  %872 = getelementptr inbounds float, ptr %869, i64 %871
  %873 = load float, ptr %872, align 4
  %874 = fsub float %868, %873
  store float %874, ptr %58, align 4
  br label %875

875:                                              ; preds = %858, %841
  br label %876

876:                                              ; preds = %875, %833
  %877 = load float, ptr %58, align 4
  %878 = load ptr, ptr %55, align 8
  %879 = load i32, ptr %20, align 4
  %880 = sext i32 %879 to i64
  %881 = getelementptr inbounds float, ptr %878, i64 %880
  store float %877, ptr %881, align 4
  %882 = load float, ptr %57, align 4
  %883 = load ptr, ptr %56, align 8
  %884 = load i32, ptr %20, align 4
  %885 = sext i32 %884 to i64
  %886 = getelementptr inbounds float, ptr %883, i64 %885
  store float %882, ptr %886, align 4
  br label %887

887:                                              ; preds = %876
  %888 = load i32, ptr %20, align 4
  %889 = add nsw i32 %888, 1
  store i32 %889, ptr %20, align 4
  br label %781, !llvm.loop !112

890:                                              ; preds = %781
  br label %891

891:                                              ; preds = %890
  %892 = load i32, ptr %19, align 4
  %893 = add nsw i32 %892, -1
  store i32 %893, ptr %19, align 4
  br label %751, !llvm.loop !113

894:                                              ; preds = %751
  store i32 0, ptr %19, align 4
  br label %895

895:                                              ; preds = %937, %894
  %896 = load i32, ptr %19, align 4
  %897 = load ptr, ptr %10, align 8
  %898 = getelementptr inbounds %struct.stb_vorbis, ptr %897, i32 0, i32 1
  %899 = load i32, ptr %898, align 4
  %900 = icmp slt i32 %896, %899
  br i1 %900, label %901, label %940

901:                                              ; preds = %895
  %902 = load i32, ptr %19, align 4
  %903 = sext i32 %902 to i64
  %904 = getelementptr inbounds [256 x i32], ptr %25, i64 0, i64 %903
  %905 = load i32, ptr %904, align 4
  %906 = icmp ne i32 %905, 0
  br i1 %906, label %907, label %918

907:                                              ; preds = %901
  %908 = load ptr, ptr %10, align 8
  %909 = getelementptr inbounds %struct.stb_vorbis, ptr %908, i32 0, i32 40
  %910 = load i32, ptr %19, align 4
  %911 = sext i32 %910 to i64
  %912 = getelementptr inbounds [16 x ptr], ptr %909, i64 0, i64 %911
  %913 = load ptr, ptr %912, align 8
  %914 = load i32, ptr %23, align 4
  %915 = sext i32 %914 to i64
  %916 = mul i64 4, %915
  %917 = call ptr @memset(ptr noundef %913, i32 noundef 0, i64 noundef %916) #4
  br label %936

918:                                              ; preds = %901
  %919 = load ptr, ptr %10, align 8
  %920 = load ptr, ptr %18, align 8
  %921 = load i32, ptr %19, align 4
  %922 = load i32, ptr %22, align 4
  %923 = load ptr, ptr %10, align 8
  %924 = getelementptr inbounds %struct.stb_vorbis, ptr %923, i32 0, i32 40
  %925 = load i32, ptr %19, align 4
  %926 = sext i32 %925 to i64
  %927 = getelementptr inbounds [16 x ptr], ptr %924, i64 0, i64 %926
  %928 = load ptr, ptr %927, align 8
  %929 = load ptr, ptr %10, align 8
  %930 = getelementptr inbounds %struct.stb_vorbis, ptr %929, i32 0, i32 44
  %931 = load i32, ptr %19, align 4
  %932 = sext i32 %931 to i64
  %933 = getelementptr inbounds [16 x ptr], ptr %930, i64 0, i64 %932
  %934 = load ptr, ptr %933, align 8
  %935 = call i32 @do_floor(ptr noundef %919, ptr noundef %920, i32 noundef %921, i32 noundef %922, ptr noundef %928, ptr noundef %934, ptr noundef null) #4
  br label %936

936:                                              ; preds = %918, %907
  br label %937

937:                                              ; preds = %936
  %938 = load i32, ptr %19, align 4
  %939 = add nsw i32 %938, 1
  store i32 %939, ptr %19, align 4
  br label %895, !llvm.loop !114

940:                                              ; preds = %895
  store i32 0, ptr %19, align 4
  br label %941

941:                                              ; preds = %960, %940
  %942 = load i32, ptr %19, align 4
  %943 = load ptr, ptr %10, align 8
  %944 = getelementptr inbounds %struct.stb_vorbis, ptr %943, i32 0, i32 1
  %945 = load i32, ptr %944, align 4
  %946 = icmp slt i32 %942, %945
  br i1 %946, label %947, label %963

947:                                              ; preds = %941
  %948 = load ptr, ptr %10, align 8
  %949 = getelementptr inbounds %struct.stb_vorbis, ptr %948, i32 0, i32 40
  %950 = load i32, ptr %19, align 4
  %951 = sext i32 %950 to i64
  %952 = getelementptr inbounds [16 x ptr], ptr %949, i64 0, i64 %951
  %953 = load ptr, ptr %952, align 8
  %954 = load i32, ptr %22, align 4
  %955 = load ptr, ptr %10, align 8
  %956 = load ptr, ptr %12, align 8
  %957 = getelementptr inbounds %struct.Mode, ptr %956, i32 0, i32 0
  %958 = load i8, ptr %957, align 2
  %959 = zext i8 %958 to i32
  call void @inverse_mdct(ptr noundef %953, i32 noundef %954, ptr noundef %955, i32 noundef %959) #4
  br label %960

960:                                              ; preds = %947
  %961 = load i32, ptr %19, align 4
  %962 = add nsw i32 %961, 1
  store i32 %962, ptr %19, align 4
  br label %941, !llvm.loop !115

963:                                              ; preds = %941
  %964 = load ptr, ptr %10, align 8
  call void @flush_packet(ptr noundef %964) #4
  %965 = load ptr, ptr %10, align 8
  %966 = getelementptr inbounds %struct.stb_vorbis, ptr %965, i32 0, i32 60
  %967 = load i8, ptr %966, align 1
  %968 = icmp ne i8 %967, 0
  br i1 %968, label %969, label %984

969:                                              ; preds = %963
  %970 = load i32, ptr %23, align 4
  %971 = sub nsw i32 0, %970
  %972 = sext i32 %971 to i64
  %973 = load ptr, ptr %10, align 8
  %974 = getelementptr inbounds %struct.stb_vorbis, ptr %973, i32 0, i32 45
  store i64 %972, ptr %974, align 8
  %975 = load i32, ptr %22, align 4
  %976 = load i32, ptr %16, align 4
  %977 = sub nsw i32 %975, %976
  %978 = load ptr, ptr %10, align 8
  %979 = getelementptr inbounds %struct.stb_vorbis, ptr %978, i32 0, i32 69
  store i32 %977, ptr %979, align 8
  %980 = load ptr, ptr %10, align 8
  %981 = getelementptr inbounds %struct.stb_vorbis, ptr %980, i32 0, i32 46
  store i32 1, ptr %981, align 8
  %982 = load ptr, ptr %10, align 8
  %983 = getelementptr inbounds %struct.stb_vorbis, ptr %982, i32 0, i32 60
  store i8 0, ptr %983, align 1
  br label %1032

984:                                              ; preds = %963
  %985 = load ptr, ptr %10, align 8
  %986 = getelementptr inbounds %struct.stb_vorbis, ptr %985, i32 0, i32 69
  %987 = load i32, ptr %986, align 8
  %988 = icmp ne i32 %987, 0
  br i1 %988, label %989, label %1019

989:                                              ; preds = %984
  %990 = load ptr, ptr %10, align 8
  %991 = getelementptr inbounds %struct.stb_vorbis, ptr %990, i32 0, i32 69
  %992 = load i32, ptr %991, align 8
  %993 = load i32, ptr %15, align 4
  %994 = load i32, ptr %13, align 4
  %995 = sub nsw i32 %993, %994
  %996 = icmp sge i32 %992, %995
  br i1 %996, label %997, label %1008

997:                                              ; preds = %989
  %998 = load i32, ptr %15, align 4
  %999 = load i32, ptr %13, align 4
  %1000 = sub nsw i32 %998, %999
  %1001 = load ptr, ptr %10, align 8
  %1002 = getelementptr inbounds %struct.stb_vorbis, ptr %1001, i32 0, i32 69
  %1003 = load i32, ptr %1002, align 8
  %1004 = sub nsw i32 %1003, %1000
  store i32 %1004, ptr %1002, align 8
  %1005 = load i32, ptr %15, align 4
  store i32 %1005, ptr %13, align 4
  %1006 = load i32, ptr %13, align 4
  %1007 = load ptr, ptr %17, align 8
  store i32 %1006, ptr %1007, align 4
  br label %1018

1008:                                             ; preds = %989
  %1009 = load ptr, ptr %10, align 8
  %1010 = getelementptr inbounds %struct.stb_vorbis, ptr %1009, i32 0, i32 69
  %1011 = load i32, ptr %1010, align 8
  %1012 = load i32, ptr %13, align 4
  %1013 = add nsw i32 %1012, %1011
  store i32 %1013, ptr %13, align 4
  %1014 = load i32, ptr %13, align 4
  %1015 = load ptr, ptr %17, align 8
  store i32 %1014, ptr %1015, align 4
  %1016 = load ptr, ptr %10, align 8
  %1017 = getelementptr inbounds %struct.stb_vorbis, ptr %1016, i32 0, i32 69
  store i32 0, ptr %1017, align 8
  br label %1018

1018:                                             ; preds = %1008, %997
  br label %1031

1019:                                             ; preds = %984
  %1020 = load ptr, ptr %10, align 8
  %1021 = getelementptr inbounds %struct.stb_vorbis, ptr %1020, i32 0, i32 43
  %1022 = load i32, ptr %1021, align 8
  %1023 = icmp eq i32 %1022, 0
  br i1 %1023, label %1024, label %1030

1024:                                             ; preds = %1019
  %1025 = load ptr, ptr %10, align 8
  %1026 = getelementptr inbounds %struct.stb_vorbis, ptr %1025, i32 0, i32 46
  %1027 = load i32, ptr %1026, align 8
  %1028 = icmp ne i32 %1027, 0
  br i1 %1028, label %1029, label %1030

1029:                                             ; preds = %1024
  br label %1030

1030:                                             ; preds = %1029, %1024, %1019
  br label %1031

1031:                                             ; preds = %1030, %1018
  br label %1032

1032:                                             ; preds = %1031, %969
  %1033 = load ptr, ptr %10, align 8
  %1034 = getelementptr inbounds %struct.stb_vorbis, ptr %1033, i32 0, i32 63
  %1035 = load i32, ptr %1034, align 8
  %1036 = load ptr, ptr %10, align 8
  %1037 = getelementptr inbounds %struct.stb_vorbis, ptr %1036, i32 0, i32 67
  %1038 = load i32, ptr %1037, align 8
  %1039 = icmp eq i32 %1035, %1038
  br i1 %1039, label %1040, label %1123

1040:                                             ; preds = %1032
  %1041 = load ptr, ptr %10, align 8
  %1042 = getelementptr inbounds %struct.stb_vorbis, ptr %1041, i32 0, i32 46
  %1043 = load i32, ptr %1042, align 8
  %1044 = icmp ne i32 %1043, 0
  br i1 %1044, label %1045, label %1110

1045:                                             ; preds = %1040
  %1046 = load ptr, ptr %10, align 8
  %1047 = getelementptr inbounds %struct.stb_vorbis, ptr %1046, i32 0, i32 58
  %1048 = load i8, ptr %1047, align 1
  %1049 = zext i8 %1048 to i32
  %1050 = and i32 %1049, 4
  %1051 = icmp ne i32 %1050, 0
  br i1 %1051, label %1052, label %1110

1052:                                             ; preds = %1045
  %1053 = load ptr, ptr %10, align 8
  %1054 = getelementptr inbounds %struct.stb_vorbis, ptr %1053, i32 0, i32 68
  %1055 = load i64, ptr %1054, align 8
  store i64 %1055, ptr %59, align 8
  %1056 = load i64, ptr %59, align 8
  %1057 = load ptr, ptr %10, align 8
  %1058 = getelementptr inbounds %struct.stb_vorbis, ptr %1057, i32 0, i32 45
  %1059 = load i64, ptr %1058, align 8
  %1060 = load i32, ptr %16, align 4
  %1061 = load i32, ptr %13, align 4
  %1062 = sub nsw i32 %1060, %1061
  %1063 = sext i32 %1062 to i64
  %1064 = add nsw i64 %1059, %1063
  %1065 = icmp slt i64 %1056, %1064
  br i1 %1065, label %1066, label %1109

1066:                                             ; preds = %1052
  %1067 = load ptr, ptr %10, align 8
  %1068 = getelementptr inbounds %struct.stb_vorbis, ptr %1067, i32 0, i32 43
  %1069 = load i32, ptr %1068, align 8
  %1070 = icmp slt i32 %1069, 0
  br i1 %1070, label %1071, label %1073

1071:                                             ; preds = %1066
  %1072 = load ptr, ptr %11, align 8
  store i32 0, ptr %1072, align 4
  store i32 1, ptr %9, align 4
  br label %1147

1073:                                             ; preds = %1066
  %1074 = load i64, ptr %59, align 8
  %1075 = load ptr, ptr %10, align 8
  %1076 = getelementptr inbounds %struct.stb_vorbis, ptr %1075, i32 0, i32 45
  %1077 = load i64, ptr %1076, align 8
  %1078 = icmp slt i64 %1074, %1077
  br i1 %1078, label %1079, label %1081

1079:                                             ; preds = %1073
  %1080 = load ptr, ptr %11, align 8
  store i32 0, ptr %1080, align 4
  br label %1089

1081:                                             ; preds = %1073
  %1082 = load i64, ptr %59, align 8
  %1083 = load ptr, ptr %10, align 8
  %1084 = getelementptr inbounds %struct.stb_vorbis, ptr %1083, i32 0, i32 45
  %1085 = load i64, ptr %1084, align 8
  %1086 = sub nsw i64 %1082, %1085
  %1087 = trunc i64 %1086 to i32
  %1088 = load ptr, ptr %11, align 8
  store i32 %1087, ptr %1088, align 4
  br label %1089

1089:                                             ; preds = %1081, %1079
  %1090 = load i32, ptr %13, align 4
  %1091 = load ptr, ptr %11, align 8
  %1092 = load i32, ptr %1091, align 4
  %1093 = add nsw i32 %1092, %1090
  store i32 %1093, ptr %1091, align 4
  %1094 = load ptr, ptr %11, align 8
  %1095 = load i32, ptr %1094, align 4
  %1096 = load i32, ptr %16, align 4
  %1097 = icmp sgt i32 %1095, %1096
  br i1 %1097, label %1098, label %1101

1098:                                             ; preds = %1089
  %1099 = load i32, ptr %16, align 4
  %1100 = load ptr, ptr %11, align 8
  store i32 %1099, ptr %1100, align 4
  br label %1101

1101:                                             ; preds = %1098, %1089
  %1102 = load ptr, ptr %11, align 8
  %1103 = load i32, ptr %1102, align 4
  %1104 = sext i32 %1103 to i64
  %1105 = load ptr, ptr %10, align 8
  %1106 = getelementptr inbounds %struct.stb_vorbis, ptr %1105, i32 0, i32 45
  %1107 = load i64, ptr %1106, align 8
  %1108 = add nsw i64 %1107, %1104
  store i64 %1108, ptr %1106, align 8
  store i32 1, ptr %9, align 4
  br label %1147

1109:                                             ; preds = %1052
  br label %1110

1110:                                             ; preds = %1109, %1045, %1040
  %1111 = load ptr, ptr %10, align 8
  %1112 = getelementptr inbounds %struct.stb_vorbis, ptr %1111, i32 0, i32 68
  %1113 = load i64, ptr %1112, align 8
  %1114 = load i32, ptr %23, align 4
  %1115 = load i32, ptr %13, align 4
  %1116 = sub nsw i32 %1114, %1115
  %1117 = sext i32 %1116 to i64
  %1118 = sub i64 %1113, %1117
  %1119 = load ptr, ptr %10, align 8
  %1120 = getelementptr inbounds %struct.stb_vorbis, ptr %1119, i32 0, i32 45
  store i64 %1118, ptr %1120, align 8
  %1121 = load ptr, ptr %10, align 8
  %1122 = getelementptr inbounds %struct.stb_vorbis, ptr %1121, i32 0, i32 46
  store i32 1, ptr %1122, align 8
  br label %1123

1123:                                             ; preds = %1110, %1032
  %1124 = load ptr, ptr %10, align 8
  %1125 = getelementptr inbounds %struct.stb_vorbis, ptr %1124, i32 0, i32 46
  %1126 = load i32, ptr %1125, align 8
  %1127 = icmp ne i32 %1126, 0
  br i1 %1127, label %1128, label %1137

1128:                                             ; preds = %1123
  %1129 = load i32, ptr %15, align 4
  %1130 = load i32, ptr %13, align 4
  %1131 = sub nsw i32 %1129, %1130
  %1132 = sext i32 %1131 to i64
  %1133 = load ptr, ptr %10, align 8
  %1134 = getelementptr inbounds %struct.stb_vorbis, ptr %1133, i32 0, i32 45
  %1135 = load i64, ptr %1134, align 8
  %1136 = add nsw i64 %1135, %1132
  store i64 %1136, ptr %1134, align 8
  br label %1137

1137:                                             ; preds = %1128, %1123
  %1138 = load ptr, ptr %10, align 8
  %1139 = getelementptr inbounds %struct.stb_vorbis, ptr %1138, i32 0, i32 19
  %1140 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %1139, i32 0, i32 0
  %1141 = load ptr, ptr %1140, align 8
  %1142 = icmp ne ptr %1141, null
  br i1 %1142, label %1143, label %1144

1143:                                             ; preds = %1137
  br label %1144

1144:                                             ; preds = %1143, %1137
  %1145 = load i32, ptr %16, align 4
  %1146 = load ptr, ptr %11, align 8
  store i32 %1145, ptr %1146, align 4
  store i32 1, ptr %9, align 4
  br label %1147

1147:                                             ; preds = %1144, %1101, %1071, %112
  %1148 = load i32, ptr %9, align 4
  ret i32 %1148
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @get_bits(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds %struct.stb_vorbis, ptr %8, i32 0, i32 65
  %10 = load i32, ptr %9, align 8
  %11 = icmp slt i32 %10, 0
  br i1 %11, label %12, label %13

12:                                               ; preds = %2
  store i32 0, ptr %3, align 4
  br label %90

13:                                               ; preds = %2
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis, ptr %14, i32 0, i32 65
  %16 = load i32, ptr %15, align 8
  %17 = load i32, ptr %5, align 4
  %18 = icmp slt i32 %16, %17
  br i1 %18, label %19, label %71

19:                                               ; preds = %13
  %20 = load i32, ptr %5, align 4
  %21 = icmp sgt i32 %20, 24
  br i1 %21, label %22, label %33

22:                                               ; preds = %19
  %23 = load ptr, ptr %4, align 8
  %24 = call i32 @get_bits(ptr noundef %23, i32 noundef 24) #4
  store i32 %24, ptr %6, align 4
  %25 = load ptr, ptr %4, align 8
  %26 = load i32, ptr %5, align 4
  %27 = sub nsw i32 %26, 24
  %28 = call i32 @get_bits(ptr noundef %25, i32 noundef %27) #4
  %29 = shl i32 %28, 24
  %30 = load i32, ptr %6, align 4
  %31 = add i32 %30, %29
  store i32 %31, ptr %6, align 4
  %32 = load i32, ptr %6, align 4
  store i32 %32, ptr %3, align 4
  br label %90

33:                                               ; preds = %19
  %34 = load ptr, ptr %4, align 8
  %35 = getelementptr inbounds %struct.stb_vorbis, ptr %34, i32 0, i32 65
  %36 = load i32, ptr %35, align 8
  %37 = icmp eq i32 %36, 0
  br i1 %37, label %38, label %41

38:                                               ; preds = %33
  %39 = load ptr, ptr %4, align 8
  %40 = getelementptr inbounds %struct.stb_vorbis, ptr %39, i32 0, i32 64
  store i32 0, ptr %40, align 4
  br label %41

41:                                               ; preds = %38, %33
  br label %42

42:                                               ; preds = %56, %41
  %43 = load ptr, ptr %4, align 8
  %44 = getelementptr inbounds %struct.stb_vorbis, ptr %43, i32 0, i32 65
  %45 = load i32, ptr %44, align 8
  %46 = load i32, ptr %5, align 4
  %47 = icmp slt i32 %45, %46
  br i1 %47, label %48, label %70

48:                                               ; preds = %42
  %49 = load ptr, ptr %4, align 8
  %50 = call i32 @get8_packet_raw(ptr noundef %49) #4
  store i32 %50, ptr %7, align 4
  %51 = load i32, ptr %7, align 4
  %52 = icmp eq i32 %51, -1
  br i1 %52, label %53, label %56

53:                                               ; preds = %48
  %54 = load ptr, ptr %4, align 8
  %55 = getelementptr inbounds %struct.stb_vorbis, ptr %54, i32 0, i32 65
  store i32 -1, ptr %55, align 8
  store i32 0, ptr %3, align 4
  br label %90

56:                                               ; preds = %48
  %57 = load i32, ptr %7, align 4
  %58 = load ptr, ptr %4, align 8
  %59 = getelementptr inbounds %struct.stb_vorbis, ptr %58, i32 0, i32 65
  %60 = load i32, ptr %59, align 8
  %61 = shl i32 %57, %60
  %62 = load ptr, ptr %4, align 8
  %63 = getelementptr inbounds %struct.stb_vorbis, ptr %62, i32 0, i32 64
  %64 = load i32, ptr %63, align 4
  %65 = add i32 %64, %61
  store i32 %65, ptr %63, align 4
  %66 = load ptr, ptr %4, align 8
  %67 = getelementptr inbounds %struct.stb_vorbis, ptr %66, i32 0, i32 65
  %68 = load i32, ptr %67, align 8
  %69 = add nsw i32 %68, 8
  store i32 %69, ptr %67, align 8
  br label %42, !llvm.loop !116

70:                                               ; preds = %42
  br label %71

71:                                               ; preds = %70, %13
  %72 = load ptr, ptr %4, align 8
  %73 = getelementptr inbounds %struct.stb_vorbis, ptr %72, i32 0, i32 64
  %74 = load i32, ptr %73, align 4
  %75 = load i32, ptr %5, align 4
  %76 = shl i32 1, %75
  %77 = sub nsw i32 %76, 1
  %78 = and i32 %74, %77
  store i32 %78, ptr %6, align 4
  %79 = load i32, ptr %5, align 4
  %80 = load ptr, ptr %4, align 8
  %81 = getelementptr inbounds %struct.stb_vorbis, ptr %80, i32 0, i32 64
  %82 = load i32, ptr %81, align 4
  %83 = lshr i32 %82, %79
  store i32 %83, ptr %81, align 4
  %84 = load i32, ptr %5, align 4
  %85 = load ptr, ptr %4, align 8
  %86 = getelementptr inbounds %struct.stb_vorbis, ptr %85, i32 0, i32 65
  %87 = load i32, ptr %86, align 8
  %88 = sub nsw i32 %87, %84
  store i32 %88, ptr %86, align 8
  %89 = load i32, ptr %6, align 4
  store i32 %89, ptr %3, align 4
  br label %90

90:                                               ; preds = %71, %53, %22, %12
  %91 = load i32, ptr %3, align 4
  ret i32 %91
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ilog(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  %4 = load i32, ptr %3, align 4
  %5 = icmp slt i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %80

7:                                                ; preds = %1
  %8 = load i32, ptr %3, align 4
  %9 = icmp slt i32 %8, 16384
  br i1 %9, label %10, label %39

10:                                               ; preds = %7
  %11 = load i32, ptr %3, align 4
  %12 = icmp slt i32 %11, 16
  br i1 %12, label %13, label %20

13:                                               ; preds = %10
  %14 = load i32, ptr %3, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds [16 x i8], ptr @ilog.log2_4, i64 0, i64 %15
  %17 = load i8, ptr %16, align 1
  %18 = sext i8 %17 to i32
  %19 = add nsw i32 0, %18
  store i32 %19, ptr %2, align 4
  br label %80

20:                                               ; preds = %10
  %21 = load i32, ptr %3, align 4
  %22 = icmp slt i32 %21, 512
  br i1 %22, label %23, label %31

23:                                               ; preds = %20
  %24 = load i32, ptr %3, align 4
  %25 = ashr i32 %24, 5
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds [16 x i8], ptr @ilog.log2_4, i64 0, i64 %26
  %28 = load i8, ptr %27, align 1
  %29 = sext i8 %28 to i32
  %30 = add nsw i32 5, %29
  store i32 %30, ptr %2, align 4
  br label %80

31:                                               ; preds = %20
  %32 = load i32, ptr %3, align 4
  %33 = ashr i32 %32, 10
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds [16 x i8], ptr @ilog.log2_4, i64 0, i64 %34
  %36 = load i8, ptr %35, align 1
  %37 = sext i8 %36 to i32
  %38 = add nsw i32 10, %37
  store i32 %38, ptr %2, align 4
  br label %80

39:                                               ; preds = %7
  %40 = load i32, ptr %3, align 4
  %41 = icmp slt i32 %40, 16777216
  br i1 %41, label %42, label %61

42:                                               ; preds = %39
  %43 = load i32, ptr %3, align 4
  %44 = icmp slt i32 %43, 524288
  br i1 %44, label %45, label %53

45:                                               ; preds = %42
  %46 = load i32, ptr %3, align 4
  %47 = ashr i32 %46, 15
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds [16 x i8], ptr @ilog.log2_4, i64 0, i64 %48
  %50 = load i8, ptr %49, align 1
  %51 = sext i8 %50 to i32
  %52 = add nsw i32 15, %51
  store i32 %52, ptr %2, align 4
  br label %80

53:                                               ; preds = %42
  %54 = load i32, ptr %3, align 4
  %55 = ashr i32 %54, 20
  %56 = sext i32 %55 to i64
  %57 = getelementptr inbounds [16 x i8], ptr @ilog.log2_4, i64 0, i64 %56
  %58 = load i8, ptr %57, align 1
  %59 = sext i8 %58 to i32
  %60 = add nsw i32 20, %59
  store i32 %60, ptr %2, align 4
  br label %80

61:                                               ; preds = %39
  %62 = load i32, ptr %3, align 4
  %63 = icmp slt i32 %62, 536870912
  br i1 %63, label %64, label %72

64:                                               ; preds = %61
  %65 = load i32, ptr %3, align 4
  %66 = ashr i32 %65, 25
  %67 = sext i32 %66 to i64
  %68 = getelementptr inbounds [16 x i8], ptr @ilog.log2_4, i64 0, i64 %67
  %69 = load i8, ptr %68, align 1
  %70 = sext i8 %69 to i32
  %71 = add nsw i32 25, %70
  store i32 %71, ptr %2, align 4
  br label %80

72:                                               ; preds = %61
  %73 = load i32, ptr %3, align 4
  %74 = ashr i32 %73, 30
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds [16 x i8], ptr @ilog.log2_4, i64 0, i64 %75
  %77 = load i8, ptr %76, align 1
  %78 = sext i8 %77 to i32
  %79 = add nsw i32 30, %78
  store i32 %79, ptr %2, align 4
  br label %80

80:                                               ; preds = %72, %64, %53, %45, %31, %23, %13, %6
  %81 = load i32, ptr %2, align 4
  ret i32 %81
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @get8_packet_raw(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 59
  %6 = load i8, ptr %5, align 4
  %7 = icmp ne i8 %6, 0
  br i1 %7, label %21, label %8

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 62
  %11 = load i32, ptr %10, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %14

13:                                               ; preds = %8
  store i32 -1, ptr %2, align 4
  br label %33

14:                                               ; preds = %8
  %15 = load ptr, ptr %3, align 8
  %16 = call i32 @next_segment(ptr noundef %15) #4
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %19, label %18

18:                                               ; preds = %14
  store i32 -1, ptr %2, align 4
  br label %33

19:                                               ; preds = %14
  br label %20

20:                                               ; preds = %19
  br label %21

21:                                               ; preds = %20, %1
  %22 = load ptr, ptr %3, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 59
  %24 = load i8, ptr %23, align 4
  %25 = add i8 %24, -1
  store i8 %25, ptr %23, align 4
  %26 = load ptr, ptr %3, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 66
  %28 = load i32, ptr %27, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, ptr %27, align 4
  %30 = load ptr, ptr %3, align 8
  %31 = call zeroext i8 @get8(ptr noundef %30) #4
  %32 = zext i8 %31 to i32
  store i32 %32, ptr %2, align 4
  br label %33

33:                                               ; preds = %21, %18, %13
  %34 = load i32, ptr %2, align 4
  ret i32 %34
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @next_segment(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i8, align 1
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stb_vorbis, ptr %5, i32 0, i32 62
  %7 = load i32, ptr %6, align 4
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %9, label %10

9:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %78

10:                                               ; preds = %1
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds %struct.stb_vorbis, ptr %11, i32 0, i32 61
  %13 = load i32, ptr %12, align 8
  %14 = icmp eq i32 %13, -1
  br i1 %14, label %15, label %39

15:                                               ; preds = %10
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds %struct.stb_vorbis, ptr %16, i32 0, i32 56
  %18 = load i32, ptr %17, align 8
  %19 = sub nsw i32 %18, 1
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 63
  store i32 %19, ptr %21, align 8
  %22 = load ptr, ptr %3, align 8
  %23 = call i32 @start_page(ptr noundef %22) #4
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %28, label %25

25:                                               ; preds = %15
  %26 = load ptr, ptr %3, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 62
  store i32 1, ptr %27, align 4
  store i32 0, ptr %2, align 4
  br label %78

28:                                               ; preds = %15
  %29 = load ptr, ptr %3, align 8
  %30 = getelementptr inbounds %struct.stb_vorbis, ptr %29, i32 0, i32 58
  %31 = load i8, ptr %30, align 1
  %32 = zext i8 %31 to i32
  %33 = and i32 %32, 1
  %34 = icmp ne i32 %33, 0
  br i1 %34, label %38, label %35

35:                                               ; preds = %28
  %36 = load ptr, ptr %3, align 8
  %37 = call i32 @error(ptr noundef %36, i32 noundef 32) #4
  store i32 %37, ptr %2, align 4
  br label %78

38:                                               ; preds = %28
  br label %39

39:                                               ; preds = %38, %10
  %40 = load ptr, ptr %3, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 57
  %42 = load ptr, ptr %3, align 8
  %43 = getelementptr inbounds %struct.stb_vorbis, ptr %42, i32 0, i32 61
  %44 = load i32, ptr %43, align 8
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %43, align 8
  %46 = sext i32 %44 to i64
  %47 = getelementptr inbounds [255 x i8], ptr %41, i64 0, i64 %46
  %48 = load i8, ptr %47, align 1
  store i8 %48, ptr %4, align 1
  %49 = load i8, ptr %4, align 1
  %50 = zext i8 %49 to i32
  %51 = icmp slt i32 %50, 255
  br i1 %51, label %52, label %61

52:                                               ; preds = %39
  %53 = load ptr, ptr %3, align 8
  %54 = getelementptr inbounds %struct.stb_vorbis, ptr %53, i32 0, i32 62
  store i32 1, ptr %54, align 4
  %55 = load ptr, ptr %3, align 8
  %56 = getelementptr inbounds %struct.stb_vorbis, ptr %55, i32 0, i32 61
  %57 = load i32, ptr %56, align 8
  %58 = sub nsw i32 %57, 1
  %59 = load ptr, ptr %3, align 8
  %60 = getelementptr inbounds %struct.stb_vorbis, ptr %59, i32 0, i32 63
  store i32 %58, ptr %60, align 8
  br label %61

61:                                               ; preds = %52, %39
  %62 = load ptr, ptr %3, align 8
  %63 = getelementptr inbounds %struct.stb_vorbis, ptr %62, i32 0, i32 61
  %64 = load i32, ptr %63, align 8
  %65 = load ptr, ptr %3, align 8
  %66 = getelementptr inbounds %struct.stb_vorbis, ptr %65, i32 0, i32 56
  %67 = load i32, ptr %66, align 8
  %68 = icmp sge i32 %64, %67
  br i1 %68, label %69, label %72

69:                                               ; preds = %61
  %70 = load ptr, ptr %3, align 8
  %71 = getelementptr inbounds %struct.stb_vorbis, ptr %70, i32 0, i32 61
  store i32 -1, ptr %71, align 8
  br label %72

72:                                               ; preds = %69, %61
  %73 = load i8, ptr %4, align 1
  %74 = load ptr, ptr %3, align 8
  %75 = getelementptr inbounds %struct.stb_vorbis, ptr %74, i32 0, i32 59
  store i8 %73, ptr %75, align 4
  %76 = load i8, ptr %4, align 1
  %77 = zext i8 %76 to i32
  store i32 %77, ptr %2, align 4
  br label %78

78:                                               ; preds = %72, %35, %25, %9
  %79 = load i32, ptr %2, align 4
  ret i32 %79
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @get8(ptr noundef %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stb_vorbis, ptr %5, i32 0, i32 11
  %7 = load ptr, ptr %6, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %26

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds %struct.stb_vorbis, ptr %10, i32 0, i32 11
  %12 = load ptr, ptr %11, align 8
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 13
  %15 = load ptr, ptr %14, align 8
  %16 = icmp uge ptr %12, %15
  br i1 %16, label %17, label %20

17:                                               ; preds = %9
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 22
  store i32 1, ptr %19, align 8
  store i8 0, ptr %2, align 1
  br label %39

20:                                               ; preds = %9
  %21 = load ptr, ptr %3, align 8
  %22 = getelementptr inbounds %struct.stb_vorbis, ptr %21, i32 0, i32 11
  %23 = load ptr, ptr %22, align 8
  %24 = getelementptr inbounds i8, ptr %23, i32 1
  store ptr %24, ptr %22, align 8
  %25 = load i8, ptr %23, align 1
  store i8 %25, ptr %2, align 1
  br label %39

26:                                               ; preds = %1
  %27 = load ptr, ptr %3, align 8
  %28 = getelementptr inbounds %struct.stb_vorbis, ptr %27, i32 0, i32 8
  %29 = load ptr, ptr %28, align 8
  %30 = call i32 @fgetc(ptr noundef %29) #4
  store i32 %30, ptr %4, align 4
  %31 = load i32, ptr %4, align 4
  %32 = icmp eq i32 %31, -1
  br i1 %32, label %33, label %36

33:                                               ; preds = %26
  %34 = load ptr, ptr %3, align 8
  %35 = getelementptr inbounds %struct.stb_vorbis, ptr %34, i32 0, i32 22
  store i32 1, ptr %35, align 8
  store i8 0, ptr %2, align 1
  br label %39

36:                                               ; preds = %26
  %37 = load i32, ptr %4, align 4
  %38 = trunc i32 %37 to i8
  store i8 %38, ptr %2, align 1
  br label %39

39:                                               ; preds = %36, %33, %20, %17
  %40 = load i8, ptr %2, align 1
  ret i8 %40
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @start_page(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @capture_pattern(ptr noundef %4) #4
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %1
  %8 = load ptr, ptr %3, align 8
  %9 = call i32 @error(ptr noundef %8, i32 noundef 30) #4
  store i32 %9, ptr %2, align 4
  br label %13

10:                                               ; preds = %1
  %11 = load ptr, ptr %3, align 8
  %12 = call i32 @start_page_no_capturepattern(ptr noundef %11) #4
  store i32 %12, ptr %2, align 4
  br label %13

13:                                               ; preds = %10, %7
  %14 = load i32, ptr %2, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @capture_pattern(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = call zeroext i8 @get8(ptr noundef %4) #4
  %6 = zext i8 %5 to i32
  %7 = icmp ne i32 79, %6
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  store i32 0, ptr %2, align 4
  br label %28

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = call zeroext i8 @get8(ptr noundef %10) #4
  %12 = zext i8 %11 to i32
  %13 = icmp ne i32 103, %12
  br i1 %13, label %14, label %15

14:                                               ; preds = %9
  store i32 0, ptr %2, align 4
  br label %28

15:                                               ; preds = %9
  %16 = load ptr, ptr %3, align 8
  %17 = call zeroext i8 @get8(ptr noundef %16) #4
  %18 = zext i8 %17 to i32
  %19 = icmp ne i32 103, %18
  br i1 %19, label %20, label %21

20:                                               ; preds = %15
  store i32 0, ptr %2, align 4
  br label %28

21:                                               ; preds = %15
  %22 = load ptr, ptr %3, align 8
  %23 = call zeroext i8 @get8(ptr noundef %22) #4
  %24 = zext i8 %23 to i32
  %25 = icmp ne i32 83, %24
  br i1 %25, label %26, label %27

26:                                               ; preds = %21
  store i32 0, ptr %2, align 4
  br label %28

27:                                               ; preds = %21
  store i32 1, ptr %2, align 4
  br label %28

28:                                               ; preds = %27, %26, %20, %14, %8
  %29 = load i32, ptr %2, align 4
  ret i32 %29
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @start_page_no_capturepattern(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 60
  %11 = load i8, ptr %10, align 1
  %12 = zext i8 %11 to i32
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %14, label %27

14:                                               ; preds = %1
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds %struct.stb_vorbis, ptr %15, i32 0, i32 15
  %17 = load i8, ptr %16, align 4
  %18 = icmp ne i8 %17, 0
  br i1 %18, label %27, label %19

19:                                               ; preds = %14
  %20 = load ptr, ptr %3, align 8
  %21 = call i32 @stb_vorbis_get_file_offset(ptr noundef %20) #4
  %22 = sub i32 %21, 4
  %23 = zext i32 %22 to i64
  %24 = load ptr, ptr %3, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 17
  %26 = getelementptr inbounds %struct.ProbedPage, ptr %25, i32 0, i32 0
  store i64 %23, ptr %26, align 8
  br label %27

27:                                               ; preds = %19, %14, %1
  %28 = load ptr, ptr %3, align 8
  %29 = call zeroext i8 @get8(ptr noundef %28) #4
  %30 = zext i8 %29 to i32
  %31 = icmp ne i32 0, %30
  br i1 %31, label %32, label %35

32:                                               ; preds = %27
  %33 = load ptr, ptr %3, align 8
  %34 = call i32 @error(ptr noundef %33, i32 noundef 31) #4
  store i32 %34, ptr %2, align 4
  br label %162

35:                                               ; preds = %27
  %36 = load ptr, ptr %3, align 8
  %37 = call zeroext i8 @get8(ptr noundef %36) #4
  %38 = load ptr, ptr %3, align 8
  %39 = getelementptr inbounds %struct.stb_vorbis, ptr %38, i32 0, i32 58
  store i8 %37, ptr %39, align 1
  %40 = load ptr, ptr %3, align 8
  %41 = call i64 @get64(ptr noundef %40) #4
  store i64 %41, ptr %4, align 8
  %42 = load i64, ptr %4, align 8
  %43 = icmp uge i64 %42, 1125899906842624
  br i1 %43, label %44, label %47

44:                                               ; preds = %35
  %45 = load ptr, ptr %3, align 8
  %46 = call i32 @error(ptr noundef %45, i32 noundef 39) #4
  store i32 %46, ptr %2, align 4
  br label %162

47:                                               ; preds = %35
  %48 = load ptr, ptr %3, align 8
  %49 = call i32 @get32(ptr noundef %48) #4
  %50 = load ptr, ptr %3, align 8
  %51 = call i32 @get32(ptr noundef %50) #4
  %52 = zext i32 %51 to i64
  store i64 %52, ptr %5, align 8
  %53 = load i64, ptr %5, align 8
  %54 = load ptr, ptr %3, align 8
  %55 = getelementptr inbounds %struct.stb_vorbis, ptr %54, i32 0, i32 55
  store i64 %53, ptr %55, align 8
  %56 = load ptr, ptr %3, align 8
  %57 = call i32 @get32(ptr noundef %56) #4
  %58 = load ptr, ptr %3, align 8
  %59 = call zeroext i8 @get8(ptr noundef %58) #4
  %60 = zext i8 %59 to i32
  %61 = load ptr, ptr %3, align 8
  %62 = getelementptr inbounds %struct.stb_vorbis, ptr %61, i32 0, i32 56
  store i32 %60, ptr %62, align 8
  %63 = load ptr, ptr %3, align 8
  %64 = load ptr, ptr %3, align 8
  %65 = getelementptr inbounds %struct.stb_vorbis, ptr %64, i32 0, i32 57
  %66 = getelementptr inbounds [255 x i8], ptr %65, i64 0, i64 0
  %67 = load ptr, ptr %3, align 8
  %68 = getelementptr inbounds %struct.stb_vorbis, ptr %67, i32 0, i32 56
  %69 = load i32, ptr %68, align 8
  %70 = call i32 @getn(ptr noundef %63, ptr noundef %66, i32 noundef %69) #4
  %71 = icmp ne i32 %70, 0
  br i1 %71, label %75, label %72

72:                                               ; preds = %47
  %73 = load ptr, ptr %3, align 8
  %74 = call i32 @error(ptr noundef %73, i32 noundef 10) #4
  store i32 %74, ptr %2, align 4
  br label %162

75:                                               ; preds = %47
  %76 = load ptr, ptr %3, align 8
  %77 = getelementptr inbounds %struct.stb_vorbis, ptr %76, i32 0, i32 67
  store i32 -2, ptr %77, align 8
  %78 = load i64, ptr %4, align 8
  %79 = icmp ne i64 %78, -1
  br i1 %79, label %80, label %113

80:                                               ; preds = %75
  %81 = load ptr, ptr %3, align 8
  %82 = getelementptr inbounds %struct.stb_vorbis, ptr %81, i32 0, i32 56
  %83 = load i32, ptr %82, align 8
  %84 = sub nsw i32 %83, 1
  store i32 %84, ptr %6, align 4
  br label %85

85:                                               ; preds = %99, %80
  %86 = load i32, ptr %6, align 4
  %87 = icmp sge i32 %86, 0
  br i1 %87, label %88, label %102

88:                                               ; preds = %85
  %89 = load ptr, ptr %3, align 8
  %90 = getelementptr inbounds %struct.stb_vorbis, ptr %89, i32 0, i32 57
  %91 = load i32, ptr %6, align 4
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds [255 x i8], ptr %90, i64 0, i64 %92
  %94 = load i8, ptr %93, align 1
  %95 = zext i8 %94 to i32
  %96 = icmp slt i32 %95, 255
  br i1 %96, label %97, label %98

97:                                               ; preds = %88
  br label %102

98:                                               ; preds = %88
  br label %99

99:                                               ; preds = %98
  %100 = load i32, ptr %6, align 4
  %101 = add nsw i32 %100, -1
  store i32 %101, ptr %6, align 4
  br label %85, !llvm.loop !117

102:                                              ; preds = %97, %85
  %103 = load i32, ptr %6, align 4
  %104 = icmp sge i32 %103, 0
  br i1 %104, label %105, label %112

105:                                              ; preds = %102
  %106 = load i32, ptr %6, align 4
  %107 = load ptr, ptr %3, align 8
  %108 = getelementptr inbounds %struct.stb_vorbis, ptr %107, i32 0, i32 67
  store i32 %106, ptr %108, align 8
  %109 = load i64, ptr %4, align 8
  %110 = load ptr, ptr %3, align 8
  %111 = getelementptr inbounds %struct.stb_vorbis, ptr %110, i32 0, i32 68
  store i64 %109, ptr %111, align 8
  br label %112

112:                                              ; preds = %105, %102
  br label %113

113:                                              ; preds = %112, %75
  %114 = load ptr, ptr %3, align 8
  %115 = getelementptr inbounds %struct.stb_vorbis, ptr %114, i32 0, i32 60
  %116 = load i8, ptr %115, align 1
  %117 = icmp ne i8 %116, 0
  br i1 %117, label %118, label %159

118:                                              ; preds = %113
  store i32 0, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %119

119:                                              ; preds = %135, %118
  %120 = load i32, ptr %7, align 4
  %121 = load ptr, ptr %3, align 8
  %122 = getelementptr inbounds %struct.stb_vorbis, ptr %121, i32 0, i32 56
  %123 = load i32, ptr %122, align 8
  %124 = icmp slt i32 %120, %123
  br i1 %124, label %125, label %138

125:                                              ; preds = %119
  %126 = load ptr, ptr %3, align 8
  %127 = getelementptr inbounds %struct.stb_vorbis, ptr %126, i32 0, i32 57
  %128 = load i32, ptr %7, align 4
  %129 = sext i32 %128 to i64
  %130 = getelementptr inbounds [255 x i8], ptr %127, i64 0, i64 %129
  %131 = load i8, ptr %130, align 1
  %132 = zext i8 %131 to i32
  %133 = load i32, ptr %8, align 4
  %134 = add nsw i32 %133, %132
  store i32 %134, ptr %8, align 4
  br label %135

135:                                              ; preds = %125
  %136 = load i32, ptr %7, align 4
  %137 = add nsw i32 %136, 1
  store i32 %137, ptr %7, align 4
  br label %119, !llvm.loop !118

138:                                              ; preds = %119
  %139 = load ptr, ptr %3, align 8
  %140 = getelementptr inbounds %struct.stb_vorbis, ptr %139, i32 0, i32 56
  %141 = load i32, ptr %140, align 8
  %142 = add nsw i32 27, %141
  %143 = load i32, ptr %8, align 4
  %144 = add nsw i32 %143, %142
  store i32 %144, ptr %8, align 4
  %145 = load ptr, ptr %3, align 8
  %146 = getelementptr inbounds %struct.stb_vorbis, ptr %145, i32 0, i32 17
  %147 = getelementptr inbounds %struct.ProbedPage, ptr %146, i32 0, i32 0
  %148 = load i64, ptr %147, align 8
  %149 = load i32, ptr %8, align 4
  %150 = sext i32 %149 to i64
  %151 = add nsw i64 %148, %150
  %152 = load ptr, ptr %3, align 8
  %153 = getelementptr inbounds %struct.stb_vorbis, ptr %152, i32 0, i32 17
  %154 = getelementptr inbounds %struct.ProbedPage, ptr %153, i32 0, i32 1
  store i64 %151, ptr %154, align 8
  %155 = load i64, ptr %4, align 8
  %156 = load ptr, ptr %3, align 8
  %157 = getelementptr inbounds %struct.stb_vorbis, ptr %156, i32 0, i32 17
  %158 = getelementptr inbounds %struct.ProbedPage, ptr %157, i32 0, i32 2
  store i64 %155, ptr %158, align 8
  br label %159

159:                                              ; preds = %138, %113
  %160 = load ptr, ptr %3, align 8
  %161 = getelementptr inbounds %struct.stb_vorbis, ptr %160, i32 0, i32 61
  store i32 0, ptr %161, align 8
  store i32 1, ptr %2, align 4
  br label %162

162:                                              ; preds = %159, %72, %44, %32
  %163 = load i32, ptr %2, align 4
  ret i32 %163
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @get32(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = call zeroext i8 @get8(ptr noundef %4) #4
  %6 = zext i8 %5 to i32
  store i32 %6, ptr %3, align 4
  %7 = load ptr, ptr %2, align 8
  %8 = call zeroext i8 @get8(ptr noundef %7) #4
  %9 = zext i8 %8 to i32
  %10 = shl i32 %9, 8
  %11 = load i32, ptr %3, align 4
  %12 = add i32 %11, %10
  store i32 %12, ptr %3, align 4
  %13 = load ptr, ptr %2, align 8
  %14 = call zeroext i8 @get8(ptr noundef %13) #4
  %15 = zext i8 %14 to i32
  %16 = shl i32 %15, 16
  %17 = load i32, ptr %3, align 4
  %18 = add i32 %17, %16
  store i32 %18, ptr %3, align 4
  %19 = load ptr, ptr %2, align 8
  %20 = call zeroext i8 @get8(ptr noundef %19) #4
  %21 = zext i8 %20 to i32
  %22 = shl i32 %21, 24
  %23 = load i32, ptr %3, align 4
  %24 = add i32 %23, %22
  store i32 %24, ptr %3, align 4
  %25 = load i32, ptr %3, align 4
  ret i32 %25
}

declare dso_local i32 @fgetc(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @prep_huffman(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = getelementptr inbounds %struct.stb_vorbis, ptr %4, i32 0, i32 65
  %6 = load i32, ptr %5, align 8
  %7 = icmp sle i32 %6, 24
  br i1 %7, label %8, label %54

8:                                                ; preds = %1
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 65
  %11 = load i32, ptr %10, align 8
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %16

13:                                               ; preds = %8
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis, ptr %14, i32 0, i32 64
  store i32 0, ptr %15, align 4
  br label %16

16:                                               ; preds = %13, %8
  br label %17

17:                                               ; preds = %48, %16
  %18 = load ptr, ptr %2, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 62
  %20 = load i32, ptr %19, align 4
  %21 = icmp ne i32 %20, 0
  br i1 %21, label %22, label %28

22:                                               ; preds = %17
  %23 = load ptr, ptr %2, align 8
  %24 = getelementptr inbounds %struct.stb_vorbis, ptr %23, i32 0, i32 59
  %25 = load i8, ptr %24, align 4
  %26 = icmp ne i8 %25, 0
  br i1 %26, label %28, label %27

27:                                               ; preds = %22
  br label %54

28:                                               ; preds = %22, %17
  %29 = load ptr, ptr %2, align 8
  %30 = call i32 @get8_packet_raw(ptr noundef %29) #4
  store i32 %30, ptr %3, align 4
  %31 = load i32, ptr %3, align 4
  %32 = icmp eq i32 %31, -1
  br i1 %32, label %33, label %34

33:                                               ; preds = %28
  br label %54

34:                                               ; preds = %28
  %35 = load i32, ptr %3, align 4
  %36 = load ptr, ptr %2, align 8
  %37 = getelementptr inbounds %struct.stb_vorbis, ptr %36, i32 0, i32 65
  %38 = load i32, ptr %37, align 8
  %39 = shl i32 %35, %38
  %40 = load ptr, ptr %2, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 64
  %42 = load i32, ptr %41, align 4
  %43 = add i32 %42, %39
  store i32 %43, ptr %41, align 4
  %44 = load ptr, ptr %2, align 8
  %45 = getelementptr inbounds %struct.stb_vorbis, ptr %44, i32 0, i32 65
  %46 = load i32, ptr %45, align 8
  %47 = add nsw i32 %46, 8
  store i32 %47, ptr %45, align 8
  br label %48

48:                                               ; preds = %34
  %49 = load ptr, ptr %2, align 8
  %50 = getelementptr inbounds %struct.stb_vorbis, ptr %49, i32 0, i32 65
  %51 = load i32, ptr %50, align 8
  %52 = icmp sle i32 %51, 24
  br i1 %52, label %17, label %53, !llvm.loop !119

53:                                               ; preds = %48
  br label %54

54:                                               ; preds = %27, %33, %53, %1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @codebook_decode_scalar_raw(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %13 = load ptr, ptr %4, align 8
  call void @prep_huffman(ptr noundef %13) #4
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds %struct.Codebook, ptr %14, i32 0, i32 11
  %16 = load ptr, ptr %15, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %24

18:                                               ; preds = %2
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds %struct.Codebook, ptr %19, i32 0, i32 13
  %21 = load ptr, ptr %20, align 8
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %18
  store i32 -1, ptr %3, align 4
  br label %210

24:                                               ; preds = %18, %2
  %25 = load ptr, ptr %5, align 8
  %26 = getelementptr inbounds %struct.Codebook, ptr %25, i32 0, i32 1
  %27 = load i32, ptr %26, align 4
  %28 = icmp sgt i32 %27, 8
  br i1 %28, label %29, label %34

29:                                               ; preds = %24
  %30 = load ptr, ptr %5, align 8
  %31 = getelementptr inbounds %struct.Codebook, ptr %30, i32 0, i32 13
  %32 = load ptr, ptr %31, align 8
  %33 = icmp ne ptr %32, null
  br i1 %33, label %39, label %116

34:                                               ; preds = %24
  %35 = load ptr, ptr %5, align 8
  %36 = getelementptr inbounds %struct.Codebook, ptr %35, i32 0, i32 11
  %37 = load ptr, ptr %36, align 8
  %38 = icmp ne ptr %37, null
  br i1 %38, label %116, label %39

39:                                               ; preds = %34, %29
  %40 = load ptr, ptr %4, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 64
  %42 = load i32, ptr %41, align 4
  %43 = call i32 @bit_reverse(i32 noundef %42) #4
  store i32 %43, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %44 = load ptr, ptr %5, align 8
  %45 = getelementptr inbounds %struct.Codebook, ptr %44, i32 0, i32 15
  %46 = load i32, ptr %45, align 8
  store i32 %46, ptr %9, align 4
  br label %47

47:                                               ; preds = %73, %39
  %48 = load i32, ptr %9, align 4
  %49 = icmp sgt i32 %48, 1
  br i1 %49, label %50, label %74

50:                                               ; preds = %47
  %51 = load i32, ptr %8, align 4
  %52 = load i32, ptr %9, align 4
  %53 = ashr i32 %52, 1
  %54 = add nsw i32 %51, %53
  store i32 %54, ptr %11, align 4
  %55 = load ptr, ptr %5, align 8
  %56 = getelementptr inbounds %struct.Codebook, ptr %55, i32 0, i32 13
  %57 = load ptr, ptr %56, align 8
  %58 = load i32, ptr %11, align 4
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds i32, ptr %57, i64 %59
  %61 = load i32, ptr %60, align 4
  %62 = load i32, ptr %7, align 4
  %63 = icmp ule i32 %61, %62
  br i1 %63, label %64, label %70

64:                                               ; preds = %50
  %65 = load i32, ptr %11, align 4
  store i32 %65, ptr %8, align 4
  %66 = load i32, ptr %9, align 4
  %67 = ashr i32 %66, 1
  %68 = load i32, ptr %9, align 4
  %69 = sub nsw i32 %68, %67
  store i32 %69, ptr %9, align 4
  br label %73

70:                                               ; preds = %50
  %71 = load i32, ptr %9, align 4
  %72 = ashr i32 %71, 1
  store i32 %72, ptr %9, align 4
  br label %73

73:                                               ; preds = %70, %64
  br label %47, !llvm.loop !120

74:                                               ; preds = %47
  %75 = load ptr, ptr %5, align 8
  %76 = getelementptr inbounds %struct.Codebook, ptr %75, i32 0, i32 8
  %77 = load i8, ptr %76, align 1
  %78 = icmp ne i8 %77, 0
  br i1 %78, label %87, label %79

79:                                               ; preds = %74
  %80 = load ptr, ptr %5, align 8
  %81 = getelementptr inbounds %struct.Codebook, ptr %80, i32 0, i32 14
  %82 = load ptr, ptr %81, align 8
  %83 = load i32, ptr %8, align 4
  %84 = sext i32 %83 to i64
  %85 = getelementptr inbounds i32, ptr %82, i64 %84
  %86 = load i32, ptr %85, align 4
  store i32 %86, ptr %8, align 4
  br label %87

87:                                               ; preds = %79, %74
  %88 = load ptr, ptr %5, align 8
  %89 = getelementptr inbounds %struct.Codebook, ptr %88, i32 0, i32 2
  %90 = load ptr, ptr %89, align 8
  %91 = load i32, ptr %8, align 4
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds i8, ptr %90, i64 %92
  %94 = load i8, ptr %93, align 1
  %95 = zext i8 %94 to i32
  store i32 %95, ptr %10, align 4
  %96 = load ptr, ptr %4, align 8
  %97 = getelementptr inbounds %struct.stb_vorbis, ptr %96, i32 0, i32 65
  %98 = load i32, ptr %97, align 8
  %99 = load i32, ptr %10, align 4
  %100 = icmp sge i32 %98, %99
  br i1 %100, label %101, label %113

101:                                              ; preds = %87
  %102 = load i32, ptr %10, align 4
  %103 = load ptr, ptr %4, align 8
  %104 = getelementptr inbounds %struct.stb_vorbis, ptr %103, i32 0, i32 64
  %105 = load i32, ptr %104, align 4
  %106 = lshr i32 %105, %102
  store i32 %106, ptr %104, align 4
  %107 = load i32, ptr %10, align 4
  %108 = load ptr, ptr %4, align 8
  %109 = getelementptr inbounds %struct.stb_vorbis, ptr %108, i32 0, i32 65
  %110 = load i32, ptr %109, align 8
  %111 = sub nsw i32 %110, %107
  store i32 %111, ptr %109, align 8
  %112 = load i32, ptr %8, align 4
  store i32 %112, ptr %3, align 4
  br label %210

113:                                              ; preds = %87
  %114 = load ptr, ptr %4, align 8
  %115 = getelementptr inbounds %struct.stb_vorbis, ptr %114, i32 0, i32 65
  store i32 0, ptr %115, align 8
  store i32 -1, ptr %3, align 4
  br label %210

116:                                              ; preds = %34, %29
  store i32 0, ptr %6, align 4
  br label %117

117:                                              ; preds = %202, %116
  %118 = load i32, ptr %6, align 4
  %119 = load ptr, ptr %5, align 8
  %120 = getelementptr inbounds %struct.Codebook, ptr %119, i32 0, i32 1
  %121 = load i32, ptr %120, align 4
  %122 = icmp slt i32 %118, %121
  br i1 %122, label %123, label %205

123:                                              ; preds = %117
  %124 = load ptr, ptr %5, align 8
  %125 = getelementptr inbounds %struct.Codebook, ptr %124, i32 0, i32 2
  %126 = load ptr, ptr %125, align 8
  %127 = load i32, ptr %6, align 4
  %128 = sext i32 %127 to i64
  %129 = getelementptr inbounds i8, ptr %126, i64 %128
  %130 = load i8, ptr %129, align 1
  %131 = zext i8 %130 to i32
  %132 = icmp eq i32 %131, 255
  br i1 %132, label %133, label %134

133:                                              ; preds = %123
  br label %202

134:                                              ; preds = %123
  %135 = load ptr, ptr %5, align 8
  %136 = getelementptr inbounds %struct.Codebook, ptr %135, i32 0, i32 2
  %137 = load ptr, ptr %136, align 8
  %138 = load i32, ptr %6, align 4
  %139 = sext i32 %138 to i64
  %140 = getelementptr inbounds i8, ptr %137, i64 %139
  %141 = load i8, ptr %140, align 1
  %142 = zext i8 %141 to i32
  %143 = sub nsw i32 %142, 1
  %144 = shl i32 2, %143
  %145 = sub i32 %144, 1
  store i32 %145, ptr %12, align 4
  %146 = load ptr, ptr %5, align 8
  %147 = getelementptr inbounds %struct.Codebook, ptr %146, i32 0, i32 11
  %148 = load ptr, ptr %147, align 8
  %149 = load i32, ptr %6, align 4
  %150 = sext i32 %149 to i64
  %151 = getelementptr inbounds i32, ptr %148, i64 %150
  %152 = load i32, ptr %151, align 4
  %153 = load ptr, ptr %4, align 8
  %154 = getelementptr inbounds %struct.stb_vorbis, ptr %153, i32 0, i32 64
  %155 = load i32, ptr %154, align 4
  %156 = load i32, ptr %12, align 4
  %157 = and i32 %155, %156
  %158 = icmp eq i32 %152, %157
  br i1 %158, label %159, label %201

159:                                              ; preds = %134
  %160 = load ptr, ptr %4, align 8
  %161 = getelementptr inbounds %struct.stb_vorbis, ptr %160, i32 0, i32 65
  %162 = load i32, ptr %161, align 8
  %163 = load ptr, ptr %5, align 8
  %164 = getelementptr inbounds %struct.Codebook, ptr %163, i32 0, i32 2
  %165 = load ptr, ptr %164, align 8
  %166 = load i32, ptr %6, align 4
  %167 = sext i32 %166 to i64
  %168 = getelementptr inbounds i8, ptr %165, i64 %167
  %169 = load i8, ptr %168, align 1
  %170 = zext i8 %169 to i32
  %171 = icmp sge i32 %162, %170
  br i1 %171, label %172, label %198

172:                                              ; preds = %159
  %173 = load ptr, ptr %5, align 8
  %174 = getelementptr inbounds %struct.Codebook, ptr %173, i32 0, i32 2
  %175 = load ptr, ptr %174, align 8
  %176 = load i32, ptr %6, align 4
  %177 = sext i32 %176 to i64
  %178 = getelementptr inbounds i8, ptr %175, i64 %177
  %179 = load i8, ptr %178, align 1
  %180 = zext i8 %179 to i32
  %181 = load ptr, ptr %4, align 8
  %182 = getelementptr inbounds %struct.stb_vorbis, ptr %181, i32 0, i32 64
  %183 = load i32, ptr %182, align 4
  %184 = lshr i32 %183, %180
  store i32 %184, ptr %182, align 4
  %185 = load ptr, ptr %5, align 8
  %186 = getelementptr inbounds %struct.Codebook, ptr %185, i32 0, i32 2
  %187 = load ptr, ptr %186, align 8
  %188 = load i32, ptr %6, align 4
  %189 = sext i32 %188 to i64
  %190 = getelementptr inbounds i8, ptr %187, i64 %189
  %191 = load i8, ptr %190, align 1
  %192 = zext i8 %191 to i32
  %193 = load ptr, ptr %4, align 8
  %194 = getelementptr inbounds %struct.stb_vorbis, ptr %193, i32 0, i32 65
  %195 = load i32, ptr %194, align 8
  %196 = sub nsw i32 %195, %192
  store i32 %196, ptr %194, align 8
  %197 = load i32, ptr %6, align 4
  store i32 %197, ptr %3, align 4
  br label %210

198:                                              ; preds = %159
  %199 = load ptr, ptr %4, align 8
  %200 = getelementptr inbounds %struct.stb_vorbis, ptr %199, i32 0, i32 65
  store i32 0, ptr %200, align 8
  store i32 -1, ptr %3, align 4
  br label %210

201:                                              ; preds = %134
  br label %202

202:                                              ; preds = %201, %133
  %203 = load i32, ptr %6, align 4
  %204 = add nsw i32 %203, 1
  store i32 %204, ptr %6, align 4
  br label %117, !llvm.loop !121

205:                                              ; preds = %117
  %206 = load ptr, ptr %4, align 8
  %207 = call i32 @error(ptr noundef %206, i32 noundef 21) #4
  %208 = load ptr, ptr %4, align 8
  %209 = getelementptr inbounds %struct.stb_vorbis, ptr %208, i32 0, i32 65
  store i32 0, ptr %209, align 8
  store i32 -1, ptr %3, align 4
  br label %210

210:                                              ; preds = %205, %198, %172, %113, %101, %23
  %211 = load i32, ptr %3, align 4
  ret i32 %211
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @predict_point(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  store i32 %0, ptr %6, align 4
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store i32 %4, ptr %10, align 4
  %15 = load i32, ptr %10, align 4
  %16 = load i32, ptr %9, align 4
  %17 = sub nsw i32 %15, %16
  store i32 %17, ptr %11, align 4
  %18 = load i32, ptr %8, align 4
  %19 = load i32, ptr %7, align 4
  %20 = sub nsw i32 %18, %19
  store i32 %20, ptr %12, align 4
  %21 = load i32, ptr %11, align 4
  %22 = call i32 @abs(i32 noundef %21) #4
  %23 = load i32, ptr %6, align 4
  %24 = load i32, ptr %7, align 4
  %25 = sub nsw i32 %23, %24
  %26 = mul nsw i32 %22, %25
  store i32 %26, ptr %13, align 4
  %27 = load i32, ptr %13, align 4
  %28 = load i32, ptr %12, align 4
  %29 = sdiv i32 %27, %28
  store i32 %29, ptr %14, align 4
  %30 = load i32, ptr %11, align 4
  %31 = icmp slt i32 %30, 0
  br i1 %31, label %32, label %36

32:                                               ; preds = %5
  %33 = load i32, ptr %9, align 4
  %34 = load i32, ptr %14, align 4
  %35 = sub nsw i32 %33, %34
  br label %40

36:                                               ; preds = %5
  %37 = load i32, ptr %9, align 4
  %38 = load i32, ptr %14, align 4
  %39 = add nsw i32 %37, %38
  br label %40

40:                                               ; preds = %36, %32
  %41 = phi i32 [ %35, %32 ], [ %39, %36 ]
  ret i32 %41
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @decode_residue(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca ptr, align 8
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca ptr, align 8
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca ptr, align 8
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca ptr, align 8
  %42 = alloca i32, align 4
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca ptr, align 8
  %48 = alloca i32, align 4
  %49 = alloca i32, align 4
  %50 = alloca ptr, align 8
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca ptr, align 8
  %56 = alloca i32, align 4
  %57 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store ptr %5, ptr %12, align 8
  %58 = load ptr, ptr %7, align 8
  %59 = getelementptr inbounds %struct.stb_vorbis, ptr %58, i32 0, i32 34
  %60 = load ptr, ptr %59, align 8
  %61 = load i32, ptr %11, align 4
  %62 = sext i32 %61 to i64
  %63 = getelementptr inbounds %struct.Residue, ptr %60, i64 %62
  store ptr %63, ptr %16, align 8
  %64 = load ptr, ptr %7, align 8
  %65 = getelementptr inbounds %struct.stb_vorbis, ptr %64, i32 0, i32 33
  %66 = load i32, ptr %11, align 4
  %67 = sext i32 %66 to i64
  %68 = getelementptr inbounds [64 x i16], ptr %65, i64 0, i64 %67
  %69 = load i16, ptr %68, align 2
  %70 = zext i16 %69 to i32
  store i32 %70, ptr %17, align 4
  %71 = load ptr, ptr %7, align 8
  %72 = getelementptr inbounds %struct.stb_vorbis, ptr %71, i32 0, i32 28
  %73 = load ptr, ptr %72, align 8
  %74 = load ptr, ptr %16, align 8
  %75 = getelementptr inbounds %struct.Residue, ptr %74, i32 0, i32 4
  %76 = load i8, ptr %75, align 1
  %77 = zext i8 %76 to i64
  %78 = getelementptr inbounds %struct.Codebook, ptr %73, i64 %77
  %79 = getelementptr inbounds %struct.Codebook, ptr %78, i32 0, i32 0
  %80 = load i32, ptr %79, align 8
  store i32 %80, ptr %18, align 4
  %81 = load i32, ptr %17, align 4
  %82 = icmp eq i32 %81, 2
  br i1 %82, label %83, label %87

83:                                               ; preds = %6
  %84 = load i32, ptr %10, align 4
  %85 = load i32, ptr %9, align 4
  %86 = mul nsw i32 %84, %85
  br label %89

87:                                               ; preds = %6
  %88 = load i32, ptr %10, align 4
  br label %89

89:                                               ; preds = %87, %83
  %90 = phi i32 [ %86, %83 ], [ %88, %87 ]
  store i32 %90, ptr %19, align 4
  %91 = load ptr, ptr %16, align 8
  %92 = getelementptr inbounds %struct.Residue, ptr %91, i32 0, i32 0
  %93 = load i32, ptr %92, align 8
  %94 = load i32, ptr %19, align 4
  %95 = icmp ult i32 %93, %94
  br i1 %95, label %96, label %100

96:                                               ; preds = %89
  %97 = load ptr, ptr %16, align 8
  %98 = getelementptr inbounds %struct.Residue, ptr %97, i32 0, i32 0
  %99 = load i32, ptr %98, align 8
  br label %102

100:                                              ; preds = %89
  %101 = load i32, ptr %19, align 4
  br label %102

102:                                              ; preds = %100, %96
  %103 = phi i32 [ %99, %96 ], [ %101, %100 ]
  store i32 %103, ptr %20, align 4
  %104 = load ptr, ptr %16, align 8
  %105 = getelementptr inbounds %struct.Residue, ptr %104, i32 0, i32 1
  %106 = load i32, ptr %105, align 4
  %107 = load i32, ptr %19, align 4
  %108 = icmp ult i32 %106, %107
  br i1 %108, label %109, label %113

109:                                              ; preds = %102
  %110 = load ptr, ptr %16, align 8
  %111 = getelementptr inbounds %struct.Residue, ptr %110, i32 0, i32 1
  %112 = load i32, ptr %111, align 4
  br label %115

113:                                              ; preds = %102
  %114 = load i32, ptr %19, align 4
  br label %115

115:                                              ; preds = %113, %109
  %116 = phi i32 [ %112, %109 ], [ %114, %113 ]
  store i32 %116, ptr %21, align 4
  %117 = load i32, ptr %21, align 4
  %118 = load i32, ptr %20, align 4
  %119 = sub i32 %117, %118
  store i32 %119, ptr %22, align 4
  %120 = load i32, ptr %22, align 4
  %121 = load ptr, ptr %16, align 8
  %122 = getelementptr inbounds %struct.Residue, ptr %121, i32 0, i32 2
  %123 = load i32, ptr %122, align 8
  %124 = udiv i32 %120, %123
  store i32 %124, ptr %23, align 4
  %125 = load ptr, ptr %7, align 8
  %126 = getelementptr inbounds %struct.stb_vorbis, ptr %125, i32 0, i32 21
  %127 = load i32, ptr %126, align 4
  store i32 %127, ptr %24, align 4
  %128 = load ptr, ptr %7, align 8
  %129 = getelementptr inbounds %struct.stb_vorbis, ptr %128, i32 0, i32 19
  %130 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %129, i32 0, i32 0
  %131 = load ptr, ptr %130, align 8
  %132 = icmp ne ptr %131, null
  br i1 %132, label %133, label %146

133:                                              ; preds = %115
  %134 = load ptr, ptr %7, align 8
  %135 = load ptr, ptr %7, align 8
  %136 = getelementptr inbounds %struct.stb_vorbis, ptr %135, i32 0, i32 1
  %137 = load i32, ptr %136, align 4
  %138 = sext i32 %137 to i64
  %139 = load i32, ptr %23, align 4
  %140 = sext i32 %139 to i64
  %141 = mul i64 %140, 8
  %142 = add i64 8, %141
  %143 = mul i64 %138, %142
  %144 = trunc i64 %143 to i32
  %145 = call ptr @setup_temp_malloc(ptr noundef %134, i32 noundef %144) #4
  br label %157

146:                                              ; preds = %115
  %147 = load ptr, ptr %7, align 8
  %148 = getelementptr inbounds %struct.stb_vorbis, ptr %147, i32 0, i32 1
  %149 = load i32, ptr %148, align 4
  %150 = sext i32 %149 to i64
  %151 = load i32, ptr %23, align 4
  %152 = sext i32 %151 to i64
  %153 = mul i64 %152, 8
  %154 = add i64 8, %153
  %155 = mul i64 %150, %154
  %156 = alloca i8, i64 %155, align 16
  br label %157

157:                                              ; preds = %146, %133
  %158 = phi ptr [ %145, %133 ], [ %156, %146 ]
  %159 = load ptr, ptr %7, align 8
  %160 = getelementptr inbounds %struct.stb_vorbis, ptr %159, i32 0, i32 1
  %161 = load i32, ptr %160, align 4
  %162 = load i32, ptr %23, align 4
  %163 = sext i32 %162 to i64
  %164 = mul i64 %163, 8
  %165 = trunc i64 %164 to i32
  %166 = call ptr @make_block_array(ptr noundef %158, i32 noundef %161, i32 noundef %165) #4
  store ptr %166, ptr %25, align 8
  store i32 0, ptr %13, align 4
  br label %167

167:                                              ; preds = %189, %157
  %168 = load i32, ptr %13, align 4
  %169 = load i32, ptr %9, align 4
  %170 = icmp slt i32 %168, %169
  br i1 %170, label %171, label %192

171:                                              ; preds = %167
  %172 = load ptr, ptr %12, align 8
  %173 = load i32, ptr %13, align 4
  %174 = sext i32 %173 to i64
  %175 = getelementptr inbounds i8, ptr %172, i64 %174
  %176 = load i8, ptr %175, align 1
  %177 = icmp ne i8 %176, 0
  br i1 %177, label %188, label %178

178:                                              ; preds = %171
  %179 = load ptr, ptr %8, align 8
  %180 = load i32, ptr %13, align 4
  %181 = sext i32 %180 to i64
  %182 = getelementptr inbounds ptr, ptr %179, i64 %181
  %183 = load ptr, ptr %182, align 8
  %184 = load i32, ptr %10, align 4
  %185 = sext i32 %184 to i64
  %186 = mul i64 4, %185
  %187 = call ptr @memset(ptr noundef %183, i32 noundef 0, i64 noundef %186) #4
  br label %188

188:                                              ; preds = %178, %171
  br label %189

189:                                              ; preds = %188
  %190 = load i32, ptr %13, align 4
  %191 = add nsw i32 %190, 1
  store i32 %191, ptr %13, align 4
  br label %167, !llvm.loop !122

192:                                              ; preds = %167
  %193 = load i32, ptr %17, align 4
  %194 = icmp eq i32 %193, 2
  br i1 %194, label %195, label %636

195:                                              ; preds = %192
  %196 = load i32, ptr %9, align 4
  %197 = icmp ne i32 %196, 1
  br i1 %197, label %198, label %636

198:                                              ; preds = %195
  store i32 0, ptr %14, align 4
  br label %199

199:                                              ; preds = %212, %198
  %200 = load i32, ptr %14, align 4
  %201 = load i32, ptr %9, align 4
  %202 = icmp slt i32 %200, %201
  br i1 %202, label %203, label %215

203:                                              ; preds = %199
  %204 = load ptr, ptr %12, align 8
  %205 = load i32, ptr %14, align 4
  %206 = sext i32 %205 to i64
  %207 = getelementptr inbounds i8, ptr %204, i64 %206
  %208 = load i8, ptr %207, align 1
  %209 = icmp ne i8 %208, 0
  br i1 %209, label %211, label %210

210:                                              ; preds = %203
  br label %215

211:                                              ; preds = %203
  br label %212

212:                                              ; preds = %211
  %213 = load i32, ptr %14, align 4
  %214 = add nsw i32 %213, 1
  store i32 %214, ptr %14, align 4
  br label %199, !llvm.loop !123

215:                                              ; preds = %210, %199
  %216 = load i32, ptr %14, align 4
  %217 = load i32, ptr %9, align 4
  %218 = icmp eq i32 %216, %217
  br i1 %218, label %219, label %220

219:                                              ; preds = %215
  br label %862

220:                                              ; preds = %215
  store i32 0, ptr %15, align 4
  br label %221

221:                                              ; preds = %632, %220
  %222 = load i32, ptr %15, align 4
  %223 = icmp slt i32 %222, 8
  br i1 %223, label %224, label %635

224:                                              ; preds = %221
  store i32 0, ptr %26, align 4
  store i32 0, ptr %27, align 4
  %225 = load i32, ptr %9, align 4
  %226 = icmp eq i32 %225, 2
  br i1 %226, label %227, label %425

227:                                              ; preds = %224
  br label %228

228:                                              ; preds = %421, %227
  %229 = load i32, ptr %26, align 4
  %230 = load i32, ptr %23, align 4
  %231 = icmp slt i32 %229, %230
  br i1 %231, label %232, label %424

232:                                              ; preds = %228
  %233 = load ptr, ptr %16, align 8
  %234 = getelementptr inbounds %struct.Residue, ptr %233, i32 0, i32 0
  %235 = load i32, ptr %234, align 8
  %236 = load i32, ptr %26, align 4
  %237 = load ptr, ptr %16, align 8
  %238 = getelementptr inbounds %struct.Residue, ptr %237, i32 0, i32 2
  %239 = load i32, ptr %238, align 8
  %240 = mul i32 %236, %239
  %241 = add i32 %235, %240
  store i32 %241, ptr %28, align 4
  %242 = load i32, ptr %28, align 4
  %243 = and i32 %242, 1
  store i32 %243, ptr %29, align 4
  %244 = load i32, ptr %28, align 4
  %245 = ashr i32 %244, 1
  store i32 %245, ptr %30, align 4
  %246 = load i32, ptr %15, align 4
  %247 = icmp eq i32 %246, 0
  br i1 %247, label %248, label %340

248:                                              ; preds = %232
  %249 = load ptr, ptr %7, align 8
  %250 = getelementptr inbounds %struct.stb_vorbis, ptr %249, i32 0, i32 28
  %251 = load ptr, ptr %250, align 8
  %252 = load ptr, ptr %16, align 8
  %253 = getelementptr inbounds %struct.Residue, ptr %252, i32 0, i32 4
  %254 = load i8, ptr %253, align 1
  %255 = zext i8 %254 to i32
  %256 = sext i32 %255 to i64
  %257 = getelementptr inbounds %struct.Codebook, ptr %251, i64 %256
  store ptr %257, ptr %31, align 8
  %258 = load ptr, ptr %7, align 8
  %259 = getelementptr inbounds %struct.stb_vorbis, ptr %258, i32 0, i32 65
  %260 = load i32, ptr %259, align 8
  %261 = icmp slt i32 %260, 10
  br i1 %261, label %262, label %264

262:                                              ; preds = %248
  %263 = load ptr, ptr %7, align 8
  call void @prep_huffman(ptr noundef %263) #4
  br label %264

264:                                              ; preds = %262, %248
  %265 = load ptr, ptr %7, align 8
  %266 = getelementptr inbounds %struct.stb_vorbis, ptr %265, i32 0, i32 64
  %267 = load i32, ptr %266, align 4
  %268 = and i32 %267, 1023
  store i32 %268, ptr %32, align 4
  %269 = load ptr, ptr %31, align 8
  %270 = getelementptr inbounds %struct.Codebook, ptr %269, i32 0, i32 12
  %271 = load i32, ptr %32, align 4
  %272 = sext i32 %271 to i64
  %273 = getelementptr inbounds [1024 x i16], ptr %270, i64 0, i64 %272
  %274 = load i16, ptr %273, align 2
  %275 = sext i16 %274 to i32
  store i32 %275, ptr %32, align 4
  %276 = load i32, ptr %32, align 4
  %277 = icmp sge i32 %276, 0
  br i1 %277, label %278, label %305

278:                                              ; preds = %264
  %279 = load ptr, ptr %31, align 8
  %280 = getelementptr inbounds %struct.Codebook, ptr %279, i32 0, i32 2
  %281 = load ptr, ptr %280, align 8
  %282 = load i32, ptr %32, align 4
  %283 = sext i32 %282 to i64
  %284 = getelementptr inbounds i8, ptr %281, i64 %283
  %285 = load i8, ptr %284, align 1
  %286 = zext i8 %285 to i32
  store i32 %286, ptr %33, align 4
  %287 = load i32, ptr %33, align 4
  %288 = load ptr, ptr %7, align 8
  %289 = getelementptr inbounds %struct.stb_vorbis, ptr %288, i32 0, i32 64
  %290 = load i32, ptr %289, align 4
  %291 = lshr i32 %290, %287
  store i32 %291, ptr %289, align 4
  %292 = load i32, ptr %33, align 4
  %293 = load ptr, ptr %7, align 8
  %294 = getelementptr inbounds %struct.stb_vorbis, ptr %293, i32 0, i32 65
  %295 = load i32, ptr %294, align 8
  %296 = sub nsw i32 %295, %292
  store i32 %296, ptr %294, align 8
  %297 = load ptr, ptr %7, align 8
  %298 = getelementptr inbounds %struct.stb_vorbis, ptr %297, i32 0, i32 65
  %299 = load i32, ptr %298, align 8
  %300 = icmp slt i32 %299, 0
  br i1 %300, label %301, label %304

301:                                              ; preds = %278
  %302 = load ptr, ptr %7, align 8
  %303 = getelementptr inbounds %struct.stb_vorbis, ptr %302, i32 0, i32 65
  store i32 0, ptr %303, align 8
  store i32 -1, ptr %32, align 4
  br label %304

304:                                              ; preds = %301, %278
  br label %309

305:                                              ; preds = %264
  %306 = load ptr, ptr %7, align 8
  %307 = load ptr, ptr %31, align 8
  %308 = call i32 @codebook_decode_scalar_raw(ptr noundef %306, ptr noundef %307) #4
  store i32 %308, ptr %32, align 4
  br label %309

309:                                              ; preds = %305, %304
  %310 = load ptr, ptr %31, align 8
  %311 = getelementptr inbounds %struct.Codebook, ptr %310, i32 0, i32 8
  %312 = load i8, ptr %311, align 1
  %313 = icmp ne i8 %312, 0
  br i1 %313, label %314, label %322

314:                                              ; preds = %309
  %315 = load ptr, ptr %31, align 8
  %316 = getelementptr inbounds %struct.Codebook, ptr %315, i32 0, i32 14
  %317 = load ptr, ptr %316, align 8
  %318 = load i32, ptr %32, align 4
  %319 = sext i32 %318 to i64
  %320 = getelementptr inbounds i32, ptr %317, i64 %319
  %321 = load i32, ptr %320, align 4
  store i32 %321, ptr %32, align 4
  br label %322

322:                                              ; preds = %314, %309
  %323 = load i32, ptr %32, align 4
  %324 = icmp eq i32 %323, -1
  br i1 %324, label %325, label %326

325:                                              ; preds = %322
  br label %862

326:                                              ; preds = %322
  %327 = load ptr, ptr %16, align 8
  %328 = getelementptr inbounds %struct.Residue, ptr %327, i32 0, i32 5
  %329 = load ptr, ptr %328, align 8
  %330 = load i32, ptr %32, align 4
  %331 = sext i32 %330 to i64
  %332 = getelementptr inbounds ptr, ptr %329, i64 %331
  %333 = load ptr, ptr %332, align 8
  %334 = load ptr, ptr %25, align 8
  %335 = getelementptr inbounds ptr, ptr %334, i64 0
  %336 = load ptr, ptr %335, align 8
  %337 = load i32, ptr %27, align 4
  %338 = sext i32 %337 to i64
  %339 = getelementptr inbounds ptr, ptr %336, i64 %338
  store ptr %333, ptr %339, align 8
  br label %340

340:                                              ; preds = %326, %232
  store i32 0, ptr %13, align 4
  br label %341

341:                                              ; preds = %416, %340
  %342 = load i32, ptr %13, align 4
  %343 = load i32, ptr %18, align 4
  %344 = icmp slt i32 %342, %343
  br i1 %344, label %345, label %349

345:                                              ; preds = %341
  %346 = load i32, ptr %26, align 4
  %347 = load i32, ptr %23, align 4
  %348 = icmp slt i32 %346, %347
  br label %349

349:                                              ; preds = %345, %341
  %350 = phi i1 [ false, %341 ], [ %348, %345 ]
  br i1 %350, label %351, label %421

351:                                              ; preds = %349
  %352 = load ptr, ptr %16, align 8
  %353 = getelementptr inbounds %struct.Residue, ptr %352, i32 0, i32 0
  %354 = load i32, ptr %353, align 8
  %355 = load i32, ptr %26, align 4
  %356 = load ptr, ptr %16, align 8
  %357 = getelementptr inbounds %struct.Residue, ptr %356, i32 0, i32 2
  %358 = load i32, ptr %357, align 8
  %359 = mul i32 %355, %358
  %360 = add i32 %354, %359
  store i32 %360, ptr %34, align 4
  %361 = load ptr, ptr %25, align 8
  %362 = getelementptr inbounds ptr, ptr %361, i64 0
  %363 = load ptr, ptr %362, align 8
  %364 = load i32, ptr %27, align 4
  %365 = sext i32 %364 to i64
  %366 = getelementptr inbounds ptr, ptr %363, i64 %365
  %367 = load ptr, ptr %366, align 8
  %368 = load i32, ptr %13, align 4
  %369 = sext i32 %368 to i64
  %370 = getelementptr inbounds i8, ptr %367, i64 %369
  %371 = load i8, ptr %370, align 1
  %372 = zext i8 %371 to i32
  store i32 %372, ptr %35, align 4
  %373 = load ptr, ptr %16, align 8
  %374 = getelementptr inbounds %struct.Residue, ptr %373, i32 0, i32 6
  %375 = load ptr, ptr %374, align 8
  %376 = load i32, ptr %35, align 4
  %377 = sext i32 %376 to i64
  %378 = getelementptr inbounds [8 x i16], ptr %375, i64 %377
  %379 = load i32, ptr %15, align 4
  %380 = sext i32 %379 to i64
  %381 = getelementptr inbounds [8 x i16], ptr %378, i64 0, i64 %380
  %382 = load i16, ptr %381, align 2
  %383 = sext i16 %382 to i32
  store i32 %383, ptr %36, align 4
  %384 = load i32, ptr %36, align 4
  %385 = icmp sge i32 %384, 0
  br i1 %385, label %386, label %405

386:                                              ; preds = %351
  %387 = load ptr, ptr %7, align 8
  %388 = getelementptr inbounds %struct.stb_vorbis, ptr %387, i32 0, i32 28
  %389 = load ptr, ptr %388, align 8
  %390 = load i32, ptr %36, align 4
  %391 = sext i32 %390 to i64
  %392 = getelementptr inbounds %struct.Codebook, ptr %389, i64 %391
  store ptr %392, ptr %37, align 8
  %393 = load ptr, ptr %7, align 8
  %394 = load ptr, ptr %37, align 8
  %395 = load ptr, ptr %8, align 8
  %396 = load i32, ptr %9, align 4
  %397 = load i32, ptr %10, align 4
  %398 = load ptr, ptr %16, align 8
  %399 = getelementptr inbounds %struct.Residue, ptr %398, i32 0, i32 2
  %400 = load i32, ptr %399, align 8
  %401 = call i32 @codebook_decode_deinterleave_repeat(ptr noundef %393, ptr noundef %394, ptr noundef %395, i32 noundef %396, ptr noundef %29, ptr noundef %30, i32 noundef %397, i32 noundef %400) #4
  %402 = icmp ne i32 %401, 0
  br i1 %402, label %404, label %403

403:                                              ; preds = %386
  br label %862

404:                                              ; preds = %386
  br label %415

405:                                              ; preds = %351
  %406 = load ptr, ptr %16, align 8
  %407 = getelementptr inbounds %struct.Residue, ptr %406, i32 0, i32 2
  %408 = load i32, ptr %407, align 8
  %409 = load i32, ptr %34, align 4
  %410 = add i32 %409, %408
  store i32 %410, ptr %34, align 4
  %411 = load i32, ptr %34, align 4
  %412 = and i32 %411, 1
  store i32 %412, ptr %29, align 4
  %413 = load i32, ptr %34, align 4
  %414 = ashr i32 %413, 1
  store i32 %414, ptr %30, align 4
  br label %415

415:                                              ; preds = %405, %404
  br label %416

416:                                              ; preds = %415
  %417 = load i32, ptr %13, align 4
  %418 = add nsw i32 %417, 1
  store i32 %418, ptr %13, align 4
  %419 = load i32, ptr %26, align 4
  %420 = add nsw i32 %419, 1
  store i32 %420, ptr %26, align 4
  br label %341, !llvm.loop !124

421:                                              ; preds = %349
  %422 = load i32, ptr %27, align 4
  %423 = add nsw i32 %422, 1
  store i32 %423, ptr %27, align 4
  br label %228, !llvm.loop !125

424:                                              ; preds = %228
  br label %631

425:                                              ; preds = %224
  %426 = load i32, ptr %9, align 4
  %427 = icmp sgt i32 %426, 2
  br i1 %427, label %428, label %630

428:                                              ; preds = %425
  br label %429

429:                                              ; preds = %626, %428
  %430 = load i32, ptr %26, align 4
  %431 = load i32, ptr %23, align 4
  %432 = icmp slt i32 %430, %431
  br i1 %432, label %433, label %629

433:                                              ; preds = %429
  %434 = load ptr, ptr %16, align 8
  %435 = getelementptr inbounds %struct.Residue, ptr %434, i32 0, i32 0
  %436 = load i32, ptr %435, align 8
  %437 = load i32, ptr %26, align 4
  %438 = load ptr, ptr %16, align 8
  %439 = getelementptr inbounds %struct.Residue, ptr %438, i32 0, i32 2
  %440 = load i32, ptr %439, align 8
  %441 = mul i32 %437, %440
  %442 = add i32 %436, %441
  store i32 %442, ptr %38, align 4
  %443 = load i32, ptr %38, align 4
  %444 = load i32, ptr %9, align 4
  %445 = srem i32 %443, %444
  store i32 %445, ptr %39, align 4
  %446 = load i32, ptr %38, align 4
  %447 = load i32, ptr %9, align 4
  %448 = sdiv i32 %446, %447
  store i32 %448, ptr %40, align 4
  %449 = load i32, ptr %15, align 4
  %450 = icmp eq i32 %449, 0
  br i1 %450, label %451, label %543

451:                                              ; preds = %433
  %452 = load ptr, ptr %7, align 8
  %453 = getelementptr inbounds %struct.stb_vorbis, ptr %452, i32 0, i32 28
  %454 = load ptr, ptr %453, align 8
  %455 = load ptr, ptr %16, align 8
  %456 = getelementptr inbounds %struct.Residue, ptr %455, i32 0, i32 4
  %457 = load i8, ptr %456, align 1
  %458 = zext i8 %457 to i32
  %459 = sext i32 %458 to i64
  %460 = getelementptr inbounds %struct.Codebook, ptr %454, i64 %459
  store ptr %460, ptr %41, align 8
  %461 = load ptr, ptr %7, align 8
  %462 = getelementptr inbounds %struct.stb_vorbis, ptr %461, i32 0, i32 65
  %463 = load i32, ptr %462, align 8
  %464 = icmp slt i32 %463, 10
  br i1 %464, label %465, label %467

465:                                              ; preds = %451
  %466 = load ptr, ptr %7, align 8
  call void @prep_huffman(ptr noundef %466) #4
  br label %467

467:                                              ; preds = %465, %451
  %468 = load ptr, ptr %7, align 8
  %469 = getelementptr inbounds %struct.stb_vorbis, ptr %468, i32 0, i32 64
  %470 = load i32, ptr %469, align 4
  %471 = and i32 %470, 1023
  store i32 %471, ptr %42, align 4
  %472 = load ptr, ptr %41, align 8
  %473 = getelementptr inbounds %struct.Codebook, ptr %472, i32 0, i32 12
  %474 = load i32, ptr %42, align 4
  %475 = sext i32 %474 to i64
  %476 = getelementptr inbounds [1024 x i16], ptr %473, i64 0, i64 %475
  %477 = load i16, ptr %476, align 2
  %478 = sext i16 %477 to i32
  store i32 %478, ptr %42, align 4
  %479 = load i32, ptr %42, align 4
  %480 = icmp sge i32 %479, 0
  br i1 %480, label %481, label %508

481:                                              ; preds = %467
  %482 = load ptr, ptr %41, align 8
  %483 = getelementptr inbounds %struct.Codebook, ptr %482, i32 0, i32 2
  %484 = load ptr, ptr %483, align 8
  %485 = load i32, ptr %42, align 4
  %486 = sext i32 %485 to i64
  %487 = getelementptr inbounds i8, ptr %484, i64 %486
  %488 = load i8, ptr %487, align 1
  %489 = zext i8 %488 to i32
  store i32 %489, ptr %43, align 4
  %490 = load i32, ptr %43, align 4
  %491 = load ptr, ptr %7, align 8
  %492 = getelementptr inbounds %struct.stb_vorbis, ptr %491, i32 0, i32 64
  %493 = load i32, ptr %492, align 4
  %494 = lshr i32 %493, %490
  store i32 %494, ptr %492, align 4
  %495 = load i32, ptr %43, align 4
  %496 = load ptr, ptr %7, align 8
  %497 = getelementptr inbounds %struct.stb_vorbis, ptr %496, i32 0, i32 65
  %498 = load i32, ptr %497, align 8
  %499 = sub nsw i32 %498, %495
  store i32 %499, ptr %497, align 8
  %500 = load ptr, ptr %7, align 8
  %501 = getelementptr inbounds %struct.stb_vorbis, ptr %500, i32 0, i32 65
  %502 = load i32, ptr %501, align 8
  %503 = icmp slt i32 %502, 0
  br i1 %503, label %504, label %507

504:                                              ; preds = %481
  %505 = load ptr, ptr %7, align 8
  %506 = getelementptr inbounds %struct.stb_vorbis, ptr %505, i32 0, i32 65
  store i32 0, ptr %506, align 8
  store i32 -1, ptr %42, align 4
  br label %507

507:                                              ; preds = %504, %481
  br label %512

508:                                              ; preds = %467
  %509 = load ptr, ptr %7, align 8
  %510 = load ptr, ptr %41, align 8
  %511 = call i32 @codebook_decode_scalar_raw(ptr noundef %509, ptr noundef %510) #4
  store i32 %511, ptr %42, align 4
  br label %512

512:                                              ; preds = %508, %507
  %513 = load ptr, ptr %41, align 8
  %514 = getelementptr inbounds %struct.Codebook, ptr %513, i32 0, i32 8
  %515 = load i8, ptr %514, align 1
  %516 = icmp ne i8 %515, 0
  br i1 %516, label %517, label %525

517:                                              ; preds = %512
  %518 = load ptr, ptr %41, align 8
  %519 = getelementptr inbounds %struct.Codebook, ptr %518, i32 0, i32 14
  %520 = load ptr, ptr %519, align 8
  %521 = load i32, ptr %42, align 4
  %522 = sext i32 %521 to i64
  %523 = getelementptr inbounds i32, ptr %520, i64 %522
  %524 = load i32, ptr %523, align 4
  store i32 %524, ptr %42, align 4
  br label %525

525:                                              ; preds = %517, %512
  %526 = load i32, ptr %42, align 4
  %527 = icmp eq i32 %526, -1
  br i1 %527, label %528, label %529

528:                                              ; preds = %525
  br label %862

529:                                              ; preds = %525
  %530 = load ptr, ptr %16, align 8
  %531 = getelementptr inbounds %struct.Residue, ptr %530, i32 0, i32 5
  %532 = load ptr, ptr %531, align 8
  %533 = load i32, ptr %42, align 4
  %534 = sext i32 %533 to i64
  %535 = getelementptr inbounds ptr, ptr %532, i64 %534
  %536 = load ptr, ptr %535, align 8
  %537 = load ptr, ptr %25, align 8
  %538 = getelementptr inbounds ptr, ptr %537, i64 0
  %539 = load ptr, ptr %538, align 8
  %540 = load i32, ptr %27, align 4
  %541 = sext i32 %540 to i64
  %542 = getelementptr inbounds ptr, ptr %539, i64 %541
  store ptr %536, ptr %542, align 8
  br label %543

543:                                              ; preds = %529, %433
  store i32 0, ptr %13, align 4
  br label %544

544:                                              ; preds = %621, %543
  %545 = load i32, ptr %13, align 4
  %546 = load i32, ptr %18, align 4
  %547 = icmp slt i32 %545, %546
  br i1 %547, label %548, label %552

548:                                              ; preds = %544
  %549 = load i32, ptr %26, align 4
  %550 = load i32, ptr %23, align 4
  %551 = icmp slt i32 %549, %550
  br label %552

552:                                              ; preds = %548, %544
  %553 = phi i1 [ false, %544 ], [ %551, %548 ]
  br i1 %553, label %554, label %626

554:                                              ; preds = %552
  %555 = load ptr, ptr %16, align 8
  %556 = getelementptr inbounds %struct.Residue, ptr %555, i32 0, i32 0
  %557 = load i32, ptr %556, align 8
  %558 = load i32, ptr %26, align 4
  %559 = load ptr, ptr %16, align 8
  %560 = getelementptr inbounds %struct.Residue, ptr %559, i32 0, i32 2
  %561 = load i32, ptr %560, align 8
  %562 = mul i32 %558, %561
  %563 = add i32 %557, %562
  store i32 %563, ptr %44, align 4
  %564 = load ptr, ptr %25, align 8
  %565 = getelementptr inbounds ptr, ptr %564, i64 0
  %566 = load ptr, ptr %565, align 8
  %567 = load i32, ptr %27, align 4
  %568 = sext i32 %567 to i64
  %569 = getelementptr inbounds ptr, ptr %566, i64 %568
  %570 = load ptr, ptr %569, align 8
  %571 = load i32, ptr %13, align 4
  %572 = sext i32 %571 to i64
  %573 = getelementptr inbounds i8, ptr %570, i64 %572
  %574 = load i8, ptr %573, align 1
  %575 = zext i8 %574 to i32
  store i32 %575, ptr %45, align 4
  %576 = load ptr, ptr %16, align 8
  %577 = getelementptr inbounds %struct.Residue, ptr %576, i32 0, i32 6
  %578 = load ptr, ptr %577, align 8
  %579 = load i32, ptr %45, align 4
  %580 = sext i32 %579 to i64
  %581 = getelementptr inbounds [8 x i16], ptr %578, i64 %580
  %582 = load i32, ptr %15, align 4
  %583 = sext i32 %582 to i64
  %584 = getelementptr inbounds [8 x i16], ptr %581, i64 0, i64 %583
  %585 = load i16, ptr %584, align 2
  %586 = sext i16 %585 to i32
  store i32 %586, ptr %46, align 4
  %587 = load i32, ptr %46, align 4
  %588 = icmp sge i32 %587, 0
  br i1 %588, label %589, label %608

589:                                              ; preds = %554
  %590 = load ptr, ptr %7, align 8
  %591 = getelementptr inbounds %struct.stb_vorbis, ptr %590, i32 0, i32 28
  %592 = load ptr, ptr %591, align 8
  %593 = load i32, ptr %46, align 4
  %594 = sext i32 %593 to i64
  %595 = getelementptr inbounds %struct.Codebook, ptr %592, i64 %594
  store ptr %595, ptr %47, align 8
  %596 = load ptr, ptr %7, align 8
  %597 = load ptr, ptr %47, align 8
  %598 = load ptr, ptr %8, align 8
  %599 = load i32, ptr %9, align 4
  %600 = load i32, ptr %10, align 4
  %601 = load ptr, ptr %16, align 8
  %602 = getelementptr inbounds %struct.Residue, ptr %601, i32 0, i32 2
  %603 = load i32, ptr %602, align 8
  %604 = call i32 @codebook_decode_deinterleave_repeat(ptr noundef %596, ptr noundef %597, ptr noundef %598, i32 noundef %599, ptr noundef %39, ptr noundef %40, i32 noundef %600, i32 noundef %603) #4
  %605 = icmp ne i32 %604, 0
  br i1 %605, label %607, label %606

606:                                              ; preds = %589
  br label %862

607:                                              ; preds = %589
  br label %620

608:                                              ; preds = %554
  %609 = load ptr, ptr %16, align 8
  %610 = getelementptr inbounds %struct.Residue, ptr %609, i32 0, i32 2
  %611 = load i32, ptr %610, align 8
  %612 = load i32, ptr %44, align 4
  %613 = add i32 %612, %611
  store i32 %613, ptr %44, align 4
  %614 = load i32, ptr %44, align 4
  %615 = load i32, ptr %9, align 4
  %616 = srem i32 %614, %615
  store i32 %616, ptr %39, align 4
  %617 = load i32, ptr %44, align 4
  %618 = load i32, ptr %9, align 4
  %619 = sdiv i32 %617, %618
  store i32 %619, ptr %40, align 4
  br label %620

620:                                              ; preds = %608, %607
  br label %621

621:                                              ; preds = %620
  %622 = load i32, ptr %13, align 4
  %623 = add nsw i32 %622, 1
  store i32 %623, ptr %13, align 4
  %624 = load i32, ptr %26, align 4
  %625 = add nsw i32 %624, 1
  store i32 %625, ptr %26, align 4
  br label %544, !llvm.loop !126

626:                                              ; preds = %552
  %627 = load i32, ptr %27, align 4
  %628 = add nsw i32 %627, 1
  store i32 %628, ptr %27, align 4
  br label %429, !llvm.loop !127

629:                                              ; preds = %429
  br label %630

630:                                              ; preds = %629, %425
  br label %631

631:                                              ; preds = %630, %424
  br label %632

632:                                              ; preds = %631
  %633 = load i32, ptr %15, align 4
  %634 = add nsw i32 %633, 1
  store i32 %634, ptr %15, align 4
  br label %221, !llvm.loop !128

635:                                              ; preds = %221
  br label %862

636:                                              ; preds = %195, %192
  store i32 0, ptr %15, align 4
  br label %637

637:                                              ; preds = %858, %636
  %638 = load i32, ptr %15, align 4
  %639 = icmp slt i32 %638, 8
  br i1 %639, label %640, label %861

640:                                              ; preds = %637
  store i32 0, ptr %48, align 4
  store i32 0, ptr %49, align 4
  br label %641

641:                                              ; preds = %854, %640
  %642 = load i32, ptr %48, align 4
  %643 = load i32, ptr %23, align 4
  %644 = icmp slt i32 %642, %643
  br i1 %644, label %645, label %857

645:                                              ; preds = %641
  %646 = load i32, ptr %15, align 4
  %647 = icmp eq i32 %646, 0
  br i1 %647, label %648, label %759

648:                                              ; preds = %645
  store i32 0, ptr %14, align 4
  br label %649

649:                                              ; preds = %755, %648
  %650 = load i32, ptr %14, align 4
  %651 = load i32, ptr %9, align 4
  %652 = icmp slt i32 %650, %651
  br i1 %652, label %653, label %758

653:                                              ; preds = %649
  %654 = load ptr, ptr %12, align 8
  %655 = load i32, ptr %14, align 4
  %656 = sext i32 %655 to i64
  %657 = getelementptr inbounds i8, ptr %654, i64 %656
  %658 = load i8, ptr %657, align 1
  %659 = icmp ne i8 %658, 0
  br i1 %659, label %754, label %660

660:                                              ; preds = %653
  %661 = load ptr, ptr %7, align 8
  %662 = getelementptr inbounds %struct.stb_vorbis, ptr %661, i32 0, i32 28
  %663 = load ptr, ptr %662, align 8
  %664 = load ptr, ptr %16, align 8
  %665 = getelementptr inbounds %struct.Residue, ptr %664, i32 0, i32 4
  %666 = load i8, ptr %665, align 1
  %667 = zext i8 %666 to i32
  %668 = sext i32 %667 to i64
  %669 = getelementptr inbounds %struct.Codebook, ptr %663, i64 %668
  store ptr %669, ptr %50, align 8
  %670 = load ptr, ptr %7, align 8
  %671 = getelementptr inbounds %struct.stb_vorbis, ptr %670, i32 0, i32 65
  %672 = load i32, ptr %671, align 8
  %673 = icmp slt i32 %672, 10
  br i1 %673, label %674, label %676

674:                                              ; preds = %660
  %675 = load ptr, ptr %7, align 8
  call void @prep_huffman(ptr noundef %675) #4
  br label %676

676:                                              ; preds = %674, %660
  %677 = load ptr, ptr %7, align 8
  %678 = getelementptr inbounds %struct.stb_vorbis, ptr %677, i32 0, i32 64
  %679 = load i32, ptr %678, align 4
  %680 = and i32 %679, 1023
  store i32 %680, ptr %51, align 4
  %681 = load ptr, ptr %50, align 8
  %682 = getelementptr inbounds %struct.Codebook, ptr %681, i32 0, i32 12
  %683 = load i32, ptr %51, align 4
  %684 = sext i32 %683 to i64
  %685 = getelementptr inbounds [1024 x i16], ptr %682, i64 0, i64 %684
  %686 = load i16, ptr %685, align 2
  %687 = sext i16 %686 to i32
  store i32 %687, ptr %51, align 4
  %688 = load i32, ptr %51, align 4
  %689 = icmp sge i32 %688, 0
  br i1 %689, label %690, label %717

690:                                              ; preds = %676
  %691 = load ptr, ptr %50, align 8
  %692 = getelementptr inbounds %struct.Codebook, ptr %691, i32 0, i32 2
  %693 = load ptr, ptr %692, align 8
  %694 = load i32, ptr %51, align 4
  %695 = sext i32 %694 to i64
  %696 = getelementptr inbounds i8, ptr %693, i64 %695
  %697 = load i8, ptr %696, align 1
  %698 = zext i8 %697 to i32
  store i32 %698, ptr %52, align 4
  %699 = load i32, ptr %52, align 4
  %700 = load ptr, ptr %7, align 8
  %701 = getelementptr inbounds %struct.stb_vorbis, ptr %700, i32 0, i32 64
  %702 = load i32, ptr %701, align 4
  %703 = lshr i32 %702, %699
  store i32 %703, ptr %701, align 4
  %704 = load i32, ptr %52, align 4
  %705 = load ptr, ptr %7, align 8
  %706 = getelementptr inbounds %struct.stb_vorbis, ptr %705, i32 0, i32 65
  %707 = load i32, ptr %706, align 8
  %708 = sub nsw i32 %707, %704
  store i32 %708, ptr %706, align 8
  %709 = load ptr, ptr %7, align 8
  %710 = getelementptr inbounds %struct.stb_vorbis, ptr %709, i32 0, i32 65
  %711 = load i32, ptr %710, align 8
  %712 = icmp slt i32 %711, 0
  br i1 %712, label %713, label %716

713:                                              ; preds = %690
  %714 = load ptr, ptr %7, align 8
  %715 = getelementptr inbounds %struct.stb_vorbis, ptr %714, i32 0, i32 65
  store i32 0, ptr %715, align 8
  store i32 -1, ptr %51, align 4
  br label %716

716:                                              ; preds = %713, %690
  br label %721

717:                                              ; preds = %676
  %718 = load ptr, ptr %7, align 8
  %719 = load ptr, ptr %50, align 8
  %720 = call i32 @codebook_decode_scalar_raw(ptr noundef %718, ptr noundef %719) #4
  store i32 %720, ptr %51, align 4
  br label %721

721:                                              ; preds = %717, %716
  %722 = load ptr, ptr %50, align 8
  %723 = getelementptr inbounds %struct.Codebook, ptr %722, i32 0, i32 8
  %724 = load i8, ptr %723, align 1
  %725 = icmp ne i8 %724, 0
  br i1 %725, label %726, label %734

726:                                              ; preds = %721
  %727 = load ptr, ptr %50, align 8
  %728 = getelementptr inbounds %struct.Codebook, ptr %727, i32 0, i32 14
  %729 = load ptr, ptr %728, align 8
  %730 = load i32, ptr %51, align 4
  %731 = sext i32 %730 to i64
  %732 = getelementptr inbounds i32, ptr %729, i64 %731
  %733 = load i32, ptr %732, align 4
  store i32 %733, ptr %51, align 4
  br label %734

734:                                              ; preds = %726, %721
  %735 = load i32, ptr %51, align 4
  %736 = icmp eq i32 %735, -1
  br i1 %736, label %737, label %738

737:                                              ; preds = %734
  br label %862

738:                                              ; preds = %734
  %739 = load ptr, ptr %16, align 8
  %740 = getelementptr inbounds %struct.Residue, ptr %739, i32 0, i32 5
  %741 = load ptr, ptr %740, align 8
  %742 = load i32, ptr %51, align 4
  %743 = sext i32 %742 to i64
  %744 = getelementptr inbounds ptr, ptr %741, i64 %743
  %745 = load ptr, ptr %744, align 8
  %746 = load ptr, ptr %25, align 8
  %747 = load i32, ptr %14, align 4
  %748 = sext i32 %747 to i64
  %749 = getelementptr inbounds ptr, ptr %746, i64 %748
  %750 = load ptr, ptr %749, align 8
  %751 = load i32, ptr %49, align 4
  %752 = sext i32 %751 to i64
  %753 = getelementptr inbounds ptr, ptr %750, i64 %752
  store ptr %745, ptr %753, align 8
  br label %754

754:                                              ; preds = %738, %653
  br label %755

755:                                              ; preds = %754
  %756 = load i32, ptr %14, align 4
  %757 = add nsw i32 %756, 1
  store i32 %757, ptr %14, align 4
  br label %649, !llvm.loop !129

758:                                              ; preds = %649
  br label %759

759:                                              ; preds = %758, %645
  store i32 0, ptr %13, align 4
  br label %760

760:                                              ; preds = %849, %759
  %761 = load i32, ptr %13, align 4
  %762 = load i32, ptr %18, align 4
  %763 = icmp slt i32 %761, %762
  br i1 %763, label %764, label %768

764:                                              ; preds = %760
  %765 = load i32, ptr %48, align 4
  %766 = load i32, ptr %23, align 4
  %767 = icmp slt i32 %765, %766
  br label %768

768:                                              ; preds = %764, %760
  %769 = phi i1 [ false, %760 ], [ %767, %764 ]
  br i1 %769, label %770, label %854

770:                                              ; preds = %768
  store i32 0, ptr %14, align 4
  br label %771

771:                                              ; preds = %845, %770
  %772 = load i32, ptr %14, align 4
  %773 = load i32, ptr %9, align 4
  %774 = icmp slt i32 %772, %773
  br i1 %774, label %775, label %848

775:                                              ; preds = %771
  %776 = load ptr, ptr %12, align 8
  %777 = load i32, ptr %14, align 4
  %778 = sext i32 %777 to i64
  %779 = getelementptr inbounds i8, ptr %776, i64 %778
  %780 = load i8, ptr %779, align 1
  %781 = icmp ne i8 %780, 0
  br i1 %781, label %844, label %782

782:                                              ; preds = %775
  %783 = load ptr, ptr %25, align 8
  %784 = load i32, ptr %14, align 4
  %785 = sext i32 %784 to i64
  %786 = getelementptr inbounds ptr, ptr %783, i64 %785
  %787 = load ptr, ptr %786, align 8
  %788 = load i32, ptr %49, align 4
  %789 = sext i32 %788 to i64
  %790 = getelementptr inbounds ptr, ptr %787, i64 %789
  %791 = load ptr, ptr %790, align 8
  %792 = load i32, ptr %13, align 4
  %793 = sext i32 %792 to i64
  %794 = getelementptr inbounds i8, ptr %791, i64 %793
  %795 = load i8, ptr %794, align 1
  %796 = zext i8 %795 to i32
  store i32 %796, ptr %53, align 4
  %797 = load ptr, ptr %16, align 8
  %798 = getelementptr inbounds %struct.Residue, ptr %797, i32 0, i32 6
  %799 = load ptr, ptr %798, align 8
  %800 = load i32, ptr %53, align 4
  %801 = sext i32 %800 to i64
  %802 = getelementptr inbounds [8 x i16], ptr %799, i64 %801
  %803 = load i32, ptr %15, align 4
  %804 = sext i32 %803 to i64
  %805 = getelementptr inbounds [8 x i16], ptr %802, i64 0, i64 %804
  %806 = load i16, ptr %805, align 2
  %807 = sext i16 %806 to i32
  store i32 %807, ptr %54, align 4
  %808 = load i32, ptr %54, align 4
  %809 = icmp sge i32 %808, 0
  br i1 %809, label %810, label %843

810:                                              ; preds = %782
  %811 = load ptr, ptr %8, align 8
  %812 = load i32, ptr %14, align 4
  %813 = sext i32 %812 to i64
  %814 = getelementptr inbounds ptr, ptr %811, i64 %813
  %815 = load ptr, ptr %814, align 8
  store ptr %815, ptr %55, align 8
  %816 = load ptr, ptr %16, align 8
  %817 = getelementptr inbounds %struct.Residue, ptr %816, i32 0, i32 0
  %818 = load i32, ptr %817, align 8
  %819 = load i32, ptr %48, align 4
  %820 = load ptr, ptr %16, align 8
  %821 = getelementptr inbounds %struct.Residue, ptr %820, i32 0, i32 2
  %822 = load i32, ptr %821, align 8
  %823 = mul i32 %819, %822
  %824 = add i32 %818, %823
  store i32 %824, ptr %56, align 4
  %825 = load ptr, ptr %7, align 8
  %826 = getelementptr inbounds %struct.stb_vorbis, ptr %825, i32 0, i32 28
  %827 = load ptr, ptr %826, align 8
  %828 = load i32, ptr %54, align 4
  %829 = sext i32 %828 to i64
  %830 = getelementptr inbounds %struct.Codebook, ptr %827, i64 %829
  store ptr %830, ptr %57, align 8
  %831 = load ptr, ptr %7, align 8
  %832 = load ptr, ptr %57, align 8
  %833 = load ptr, ptr %55, align 8
  %834 = load i32, ptr %56, align 4
  %835 = load ptr, ptr %16, align 8
  %836 = getelementptr inbounds %struct.Residue, ptr %835, i32 0, i32 2
  %837 = load i32, ptr %836, align 8
  %838 = load i32, ptr %17, align 4
  %839 = call i32 @residue_decode(ptr noundef %831, ptr noundef %832, ptr noundef %833, i32 noundef %834, i32 noundef %837, i32 noundef %838) #4
  %840 = icmp ne i32 %839, 0
  br i1 %840, label %842, label %841

841:                                              ; preds = %810
  br label %862

842:                                              ; preds = %810
  br label %843

843:                                              ; preds = %842, %782
  br label %844

844:                                              ; preds = %843, %775
  br label %845

845:                                              ; preds = %844
  %846 = load i32, ptr %14, align 4
  %847 = add nsw i32 %846, 1
  store i32 %847, ptr %14, align 4
  br label %771, !llvm.loop !130

848:                                              ; preds = %771
  br label %849

849:                                              ; preds = %848
  %850 = load i32, ptr %13, align 4
  %851 = add nsw i32 %850, 1
  store i32 %851, ptr %13, align 4
  %852 = load i32, ptr %48, align 4
  %853 = add nsw i32 %852, 1
  store i32 %853, ptr %48, align 4
  br label %760, !llvm.loop !131

854:                                              ; preds = %768
  %855 = load i32, ptr %49, align 4
  %856 = add nsw i32 %855, 1
  store i32 %856, ptr %49, align 4
  br label %641, !llvm.loop !132

857:                                              ; preds = %641
  br label %858

858:                                              ; preds = %857
  %859 = load i32, ptr %15, align 4
  %860 = add nsw i32 %859, 1
  store i32 %860, ptr %15, align 4
  br label %637, !llvm.loop !133

861:                                              ; preds = %637
  br label %862

862:                                              ; preds = %861, %841, %737, %635, %606, %528, %403, %325, %219
  %863 = load i32, ptr %24, align 4
  %864 = load ptr, ptr %7, align 8
  %865 = getelementptr inbounds %struct.stb_vorbis, ptr %864, i32 0, i32 21
  store i32 %863, ptr %865, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @do_floor(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca ptr, align 8
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  %26 = load i32, ptr %12, align 4
  %27 = ashr i32 %26, 1
  store i32 %27, ptr %16, align 4
  %28 = load ptr, ptr %10, align 8
  %29 = getelementptr inbounds %struct.Mapping, ptr %28, i32 0, i32 0
  %30 = load ptr, ptr %29, align 8
  %31 = load i32, ptr %11, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds %struct.MappingChannel, ptr %30, i64 %32
  %34 = getelementptr inbounds %struct.MappingChannel, ptr %33, i32 0, i32 2
  %35 = load i8, ptr %34, align 1
  %36 = zext i8 %35 to i32
  store i32 %36, ptr %17, align 4
  %37 = load ptr, ptr %10, align 8
  %38 = getelementptr inbounds %struct.Mapping, ptr %37, i32 0, i32 3
  %39 = load i32, ptr %17, align 4
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds [16 x i8], ptr %38, i64 0, i64 %40
  %42 = load i8, ptr %41, align 1
  %43 = zext i8 %42 to i32
  store i32 %43, ptr %18, align 4
  %44 = load ptr, ptr %9, align 8
  %45 = getelementptr inbounds %struct.stb_vorbis, ptr %44, i32 0, i32 30
  %46 = load i32, ptr %18, align 4
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds [64 x i16], ptr %45, i64 0, i64 %47
  %49 = load i16, ptr %48, align 2
  %50 = zext i16 %49 to i32
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %55

52:                                               ; preds = %7
  %53 = load ptr, ptr %9, align 8
  %54 = call i32 @error(ptr noundef %53, i32 noundef 21) #4
  store i32 %54, ptr %8, align 4
  br label %156

55:                                               ; preds = %7
  %56 = load ptr, ptr %9, align 8
  %57 = getelementptr inbounds %struct.stb_vorbis, ptr %56, i32 0, i32 31
  %58 = load ptr, ptr %57, align 8
  %59 = load i32, ptr %18, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds %union.Floor, ptr %58, i64 %60
  store ptr %61, ptr %19, align 8
  store i32 0, ptr %22, align 4
  %62 = load ptr, ptr %14, align 8
  %63 = getelementptr inbounds i16, ptr %62, i64 0
  %64 = load i16, ptr %63, align 2
  %65 = sext i16 %64 to i32
  %66 = load ptr, ptr %19, align 8
  %67 = getelementptr inbounds %struct.Floor1, ptr %66, i32 0, i32 9
  %68 = load i8, ptr %67, align 4
  %69 = zext i8 %68 to i32
  %70 = mul nsw i32 %65, %69
  store i32 %70, ptr %23, align 4
  store i32 1, ptr %21, align 4
  br label %71

71:                                               ; preds = %125, %55
  %72 = load i32, ptr %21, align 4
  %73 = load ptr, ptr %19, align 8
  %74 = getelementptr inbounds %struct.Floor1, ptr %73, i32 0, i32 11
  %75 = load i32, ptr %74, align 4
  %76 = icmp slt i32 %72, %75
  br i1 %76, label %77, label %128

77:                                               ; preds = %71
  %78 = load ptr, ptr %19, align 8
  %79 = getelementptr inbounds %struct.Floor1, ptr %78, i32 0, i32 7
  %80 = load i32, ptr %21, align 4
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds [250 x i8], ptr %79, i64 0, i64 %81
  %83 = load i8, ptr %82, align 1
  %84 = zext i8 %83 to i32
  store i32 %84, ptr %20, align 4
  %85 = load ptr, ptr %14, align 8
  %86 = load i32, ptr %20, align 4
  %87 = sext i32 %86 to i64
  %88 = getelementptr inbounds i16, ptr %85, i64 %87
  %89 = load i16, ptr %88, align 2
  %90 = sext i16 %89 to i32
  %91 = icmp sge i32 %90, 0
  br i1 %91, label %92, label %124

92:                                               ; preds = %77
  %93 = load ptr, ptr %14, align 8
  %94 = load i32, ptr %20, align 4
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds i16, ptr %93, i64 %95
  %97 = load i16, ptr %96, align 2
  %98 = sext i16 %97 to i32
  %99 = load ptr, ptr %19, align 8
  %100 = getelementptr inbounds %struct.Floor1, ptr %99, i32 0, i32 9
  %101 = load i8, ptr %100, align 4
  %102 = zext i8 %101 to i32
  %103 = mul nsw i32 %98, %102
  store i32 %103, ptr %24, align 4
  %104 = load ptr, ptr %19, align 8
  %105 = getelementptr inbounds %struct.Floor1, ptr %104, i32 0, i32 6
  %106 = load i32, ptr %20, align 4
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds [250 x i16], ptr %105, i64 0, i64 %107
  %109 = load i16, ptr %108, align 2
  %110 = zext i16 %109 to i32
  store i32 %110, ptr %25, align 4
  %111 = load i32, ptr %22, align 4
  %112 = load i32, ptr %25, align 4
  %113 = icmp ne i32 %111, %112
  br i1 %113, label %114, label %121

114:                                              ; preds = %92
  %115 = load ptr, ptr %13, align 8
  %116 = load i32, ptr %22, align 4
  %117 = load i32, ptr %23, align 4
  %118 = load i32, ptr %25, align 4
  %119 = load i32, ptr %24, align 4
  %120 = load i32, ptr %16, align 4
  call void @draw_line(ptr noundef %115, i32 noundef %116, i32 noundef %117, i32 noundef %118, i32 noundef %119, i32 noundef %120) #4
  br label %121

121:                                              ; preds = %114, %92
  %122 = load i32, ptr %25, align 4
  store i32 %122, ptr %22, align 4
  %123 = load i32, ptr %24, align 4
  store i32 %123, ptr %23, align 4
  br label %124

124:                                              ; preds = %121, %77
  br label %125

125:                                              ; preds = %124
  %126 = load i32, ptr %21, align 4
  %127 = add nsw i32 %126, 1
  store i32 %127, ptr %21, align 4
  br label %71, !llvm.loop !134

128:                                              ; preds = %71
  %129 = load i32, ptr %22, align 4
  %130 = load i32, ptr %16, align 4
  %131 = icmp slt i32 %129, %130
  br i1 %131, label %132, label %154

132:                                              ; preds = %128
  %133 = load i32, ptr %22, align 4
  store i32 %133, ptr %20, align 4
  br label %134

134:                                              ; preds = %150, %132
  %135 = load i32, ptr %20, align 4
  %136 = load i32, ptr %16, align 4
  %137 = icmp slt i32 %135, %136
  br i1 %137, label %138, label %153

138:                                              ; preds = %134
  %139 = load i32, ptr %23, align 4
  %140 = and i32 %139, 255
  %141 = sext i32 %140 to i64
  %142 = getelementptr inbounds [256 x float], ptr @inverse_db_table, i64 0, i64 %141
  %143 = load float, ptr %142, align 4
  %144 = load ptr, ptr %13, align 8
  %145 = load i32, ptr %20, align 4
  %146 = sext i32 %145 to i64
  %147 = getelementptr inbounds float, ptr %144, i64 %146
  %148 = load float, ptr %147, align 4
  %149 = fmul float %148, %143
  store float %149, ptr %147, align 4
  br label %150

150:                                              ; preds = %138
  %151 = load i32, ptr %20, align 4
  %152 = add nsw i32 %151, 1
  store i32 %152, ptr %20, align 4
  br label %134, !llvm.loop !135

153:                                              ; preds = %134
  br label %154

154:                                              ; preds = %153, %128
  br label %155

155:                                              ; preds = %154
  store i32 1, ptr %8, align 4
  br label %156

156:                                              ; preds = %155, %52
  %157 = load i32, ptr %8, align 4
  ret i32 %157
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @inverse_mdct(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca ptr, align 8
  %23 = alloca ptr, align 8
  %24 = alloca ptr, align 8
  %25 = alloca ptr, align 8
  %26 = alloca ptr, align 8
  %27 = alloca ptr, align 8
  %28 = alloca float, align 4
  %29 = alloca float, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca ptr, align 8
  %42 = alloca ptr, align 8
  %43 = alloca ptr, align 8
  %44 = alloca ptr, align 8
  %45 = alloca i32, align 4
  %46 = alloca ptr, align 8
  %47 = alloca ptr, align 8
  %48 = alloca ptr, align 8
  %49 = alloca float, align 4
  %50 = alloca float, align 4
  %51 = alloca float, align 4
  %52 = alloca float, align 4
  %53 = alloca float, align 4
  %54 = alloca float, align 4
  %55 = alloca ptr, align 8
  %56 = alloca ptr, align 8
  %57 = alloca ptr, align 8
  %58 = alloca ptr, align 8
  %59 = alloca ptr, align 8
  %60 = alloca ptr, align 8
  %61 = alloca float, align 4
  %62 = alloca float, align 4
  %63 = alloca float, align 4
  %64 = alloca float, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  %65 = load i32, ptr %6, align 4
  %66 = ashr i32 %65, 1
  store i32 %66, ptr %9, align 4
  %67 = load i32, ptr %6, align 4
  %68 = ashr i32 %67, 2
  store i32 %68, ptr %10, align 4
  %69 = load i32, ptr %6, align 4
  %70 = ashr i32 %69, 3
  store i32 %70, ptr %11, align 4
  %71 = load ptr, ptr %7, align 8
  %72 = getelementptr inbounds %struct.stb_vorbis, ptr %71, i32 0, i32 21
  %73 = load i32, ptr %72, align 4
  store i32 %73, ptr %14, align 4
  %74 = load ptr, ptr %7, align 8
  %75 = getelementptr inbounds %struct.stb_vorbis, ptr %74, i32 0, i32 19
  %76 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %75, i32 0, i32 0
  %77 = load ptr, ptr %76, align 8
  %78 = icmp ne ptr %77, null
  br i1 %78, label %79, label %86

79:                                               ; preds = %4
  %80 = load ptr, ptr %7, align 8
  %81 = load i32, ptr %9, align 4
  %82 = sext i32 %81 to i64
  %83 = mul i64 %82, 4
  %84 = trunc i64 %83 to i32
  %85 = call ptr @setup_temp_malloc(ptr noundef %80, i32 noundef %84) #4
  br label %91

86:                                               ; preds = %4
  %87 = load i32, ptr %9, align 4
  %88 = sext i32 %87 to i64
  %89 = mul i64 %88, 4
  %90 = alloca i8, i64 %89, align 16
  br label %91

91:                                               ; preds = %86, %79
  %92 = phi ptr [ %85, %79 ], [ %90, %86 ]
  store ptr %92, ptr %15, align 8
  store ptr null, ptr %16, align 8
  store ptr null, ptr %17, align 8
  %93 = load ptr, ptr %7, align 8
  %94 = getelementptr inbounds %struct.stb_vorbis, ptr %93, i32 0, i32 49
  %95 = load i32, ptr %8, align 4
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds [2 x ptr], ptr %94, i64 0, i64 %96
  %98 = load ptr, ptr %97, align 8
  store ptr %98, ptr %18, align 8
  %99 = load ptr, ptr %15, align 8
  %100 = load i32, ptr %9, align 4
  %101 = sub nsw i32 %100, 2
  %102 = sext i32 %101 to i64
  %103 = getelementptr inbounds float, ptr %99, i64 %102
  store ptr %103, ptr %19, align 8
  %104 = load ptr, ptr %18, align 8
  store ptr %104, ptr %21, align 8
  %105 = load ptr, ptr %5, align 8
  %106 = getelementptr inbounds float, ptr %105, i64 0
  store ptr %106, ptr %20, align 8
  %107 = load ptr, ptr %5, align 8
  %108 = load i32, ptr %9, align 4
  %109 = sext i32 %108 to i64
  %110 = getelementptr inbounds float, ptr %107, i64 %109
  store ptr %110, ptr %22, align 8
  br label %111

111:                                              ; preds = %115, %91
  %112 = load ptr, ptr %20, align 8
  %113 = load ptr, ptr %22, align 8
  %114 = icmp ne ptr %112, %113
  br i1 %114, label %115, label %155

115:                                              ; preds = %111
  %116 = load ptr, ptr %20, align 8
  %117 = getelementptr inbounds float, ptr %116, i64 0
  %118 = load float, ptr %117, align 4
  %119 = load ptr, ptr %21, align 8
  %120 = getelementptr inbounds float, ptr %119, i64 0
  %121 = load float, ptr %120, align 4
  %122 = load ptr, ptr %20, align 8
  %123 = getelementptr inbounds float, ptr %122, i64 2
  %124 = load float, ptr %123, align 4
  %125 = load ptr, ptr %21, align 8
  %126 = getelementptr inbounds float, ptr %125, i64 1
  %127 = load float, ptr %126, align 4
  %128 = fmul float %124, %127
  %129 = fneg float %128
  %130 = call float @llvm.fmuladd.f32(float %118, float %121, float %129)
  %131 = load ptr, ptr %19, align 8
  %132 = getelementptr inbounds float, ptr %131, i64 1
  store float %130, ptr %132, align 4
  %133 = load ptr, ptr %20, align 8
  %134 = getelementptr inbounds float, ptr %133, i64 0
  %135 = load float, ptr %134, align 4
  %136 = load ptr, ptr %21, align 8
  %137 = getelementptr inbounds float, ptr %136, i64 1
  %138 = load float, ptr %137, align 4
  %139 = load ptr, ptr %20, align 8
  %140 = getelementptr inbounds float, ptr %139, i64 2
  %141 = load float, ptr %140, align 4
  %142 = load ptr, ptr %21, align 8
  %143 = getelementptr inbounds float, ptr %142, i64 0
  %144 = load float, ptr %143, align 4
  %145 = fmul float %141, %144
  %146 = call float @llvm.fmuladd.f32(float %135, float %138, float %145)
  %147 = load ptr, ptr %19, align 8
  %148 = getelementptr inbounds float, ptr %147, i64 0
  store float %146, ptr %148, align 4
  %149 = load ptr, ptr %19, align 8
  %150 = getelementptr inbounds float, ptr %149, i64 -2
  store ptr %150, ptr %19, align 8
  %151 = load ptr, ptr %21, align 8
  %152 = getelementptr inbounds float, ptr %151, i64 2
  store ptr %152, ptr %21, align 8
  %153 = load ptr, ptr %20, align 8
  %154 = getelementptr inbounds float, ptr %153, i64 4
  store ptr %154, ptr %20, align 8
  br label %111, !llvm.loop !136

155:                                              ; preds = %111
  %156 = load ptr, ptr %5, align 8
  %157 = load i32, ptr %9, align 4
  %158 = sub nsw i32 %157, 3
  %159 = sext i32 %158 to i64
  %160 = getelementptr inbounds float, ptr %156, i64 %159
  store ptr %160, ptr %20, align 8
  br label %161

161:                                              ; preds = %165, %155
  %162 = load ptr, ptr %19, align 8
  %163 = load ptr, ptr %15, align 8
  %164 = icmp uge ptr %162, %163
  br i1 %164, label %165, label %209

165:                                              ; preds = %161
  %166 = load ptr, ptr %20, align 8
  %167 = getelementptr inbounds float, ptr %166, i64 2
  %168 = load float, ptr %167, align 4
  %169 = fneg float %168
  %170 = load ptr, ptr %21, align 8
  %171 = getelementptr inbounds float, ptr %170, i64 0
  %172 = load float, ptr %171, align 4
  %173 = load ptr, ptr %20, align 8
  %174 = getelementptr inbounds float, ptr %173, i64 0
  %175 = load float, ptr %174, align 4
  %176 = fneg float %175
  %177 = load ptr, ptr %21, align 8
  %178 = getelementptr inbounds float, ptr %177, i64 1
  %179 = load float, ptr %178, align 4
  %180 = fmul float %176, %179
  %181 = fneg float %180
  %182 = call float @llvm.fmuladd.f32(float %169, float %172, float %181)
  %183 = load ptr, ptr %19, align 8
  %184 = getelementptr inbounds float, ptr %183, i64 1
  store float %182, ptr %184, align 4
  %185 = load ptr, ptr %20, align 8
  %186 = getelementptr inbounds float, ptr %185, i64 2
  %187 = load float, ptr %186, align 4
  %188 = fneg float %187
  %189 = load ptr, ptr %21, align 8
  %190 = getelementptr inbounds float, ptr %189, i64 1
  %191 = load float, ptr %190, align 4
  %192 = load ptr, ptr %20, align 8
  %193 = getelementptr inbounds float, ptr %192, i64 0
  %194 = load float, ptr %193, align 4
  %195 = fneg float %194
  %196 = load ptr, ptr %21, align 8
  %197 = getelementptr inbounds float, ptr %196, i64 0
  %198 = load float, ptr %197, align 4
  %199 = fmul float %195, %198
  %200 = call float @llvm.fmuladd.f32(float %188, float %191, float %199)
  %201 = load ptr, ptr %19, align 8
  %202 = getelementptr inbounds float, ptr %201, i64 0
  store float %200, ptr %202, align 4
  %203 = load ptr, ptr %19, align 8
  %204 = getelementptr inbounds float, ptr %203, i64 -2
  store ptr %204, ptr %19, align 8
  %205 = load ptr, ptr %21, align 8
  %206 = getelementptr inbounds float, ptr %205, i64 2
  store ptr %206, ptr %21, align 8
  %207 = load ptr, ptr %20, align 8
  %208 = getelementptr inbounds float, ptr %207, i64 -4
  store ptr %208, ptr %20, align 8
  br label %161, !llvm.loop !137

209:                                              ; preds = %161
  %210 = load ptr, ptr %5, align 8
  store ptr %210, ptr %16, align 8
  %211 = load ptr, ptr %15, align 8
  store ptr %211, ptr %17, align 8
  %212 = load ptr, ptr %18, align 8
  %213 = load i32, ptr %9, align 4
  %214 = sub nsw i32 %213, 8
  %215 = sext i32 %214 to i64
  %216 = getelementptr inbounds float, ptr %212, i64 %215
  store ptr %216, ptr %23, align 8
  %217 = load ptr, ptr %17, align 8
  %218 = load i32, ptr %10, align 4
  %219 = sext i32 %218 to i64
  %220 = getelementptr inbounds float, ptr %217, i64 %219
  store ptr %220, ptr %26, align 8
  %221 = load ptr, ptr %17, align 8
  %222 = getelementptr inbounds float, ptr %221, i64 0
  store ptr %222, ptr %27, align 8
  %223 = load ptr, ptr %16, align 8
  %224 = load i32, ptr %10, align 4
  %225 = sext i32 %224 to i64
  %226 = getelementptr inbounds float, ptr %223, i64 %225
  store ptr %226, ptr %24, align 8
  %227 = load ptr, ptr %16, align 8
  %228 = getelementptr inbounds float, ptr %227, i64 0
  store ptr %228, ptr %25, align 8
  br label %229

229:                                              ; preds = %233, %209
  %230 = load ptr, ptr %23, align 8
  %231 = load ptr, ptr %18, align 8
  %232 = icmp uge ptr %230, %231
  br i1 %232, label %233, label %358

233:                                              ; preds = %229
  %234 = load ptr, ptr %26, align 8
  %235 = getelementptr inbounds float, ptr %234, i64 1
  %236 = load float, ptr %235, align 4
  %237 = load ptr, ptr %27, align 8
  %238 = getelementptr inbounds float, ptr %237, i64 1
  %239 = load float, ptr %238, align 4
  %240 = fsub float %236, %239
  store float %240, ptr %29, align 4
  %241 = load ptr, ptr %26, align 8
  %242 = getelementptr inbounds float, ptr %241, i64 0
  %243 = load float, ptr %242, align 4
  %244 = load ptr, ptr %27, align 8
  %245 = getelementptr inbounds float, ptr %244, i64 0
  %246 = load float, ptr %245, align 4
  %247 = fsub float %243, %246
  store float %247, ptr %28, align 4
  %248 = load ptr, ptr %26, align 8
  %249 = getelementptr inbounds float, ptr %248, i64 1
  %250 = load float, ptr %249, align 4
  %251 = load ptr, ptr %27, align 8
  %252 = getelementptr inbounds float, ptr %251, i64 1
  %253 = load float, ptr %252, align 4
  %254 = fadd float %250, %253
  %255 = load ptr, ptr %24, align 8
  %256 = getelementptr inbounds float, ptr %255, i64 1
  store float %254, ptr %256, align 4
  %257 = load ptr, ptr %26, align 8
  %258 = getelementptr inbounds float, ptr %257, i64 0
  %259 = load float, ptr %258, align 4
  %260 = load ptr, ptr %27, align 8
  %261 = getelementptr inbounds float, ptr %260, i64 0
  %262 = load float, ptr %261, align 4
  %263 = fadd float %259, %262
  %264 = load ptr, ptr %24, align 8
  %265 = getelementptr inbounds float, ptr %264, i64 0
  store float %263, ptr %265, align 4
  %266 = load float, ptr %29, align 4
  %267 = load ptr, ptr %23, align 8
  %268 = getelementptr inbounds float, ptr %267, i64 4
  %269 = load float, ptr %268, align 4
  %270 = load float, ptr %28, align 4
  %271 = load ptr, ptr %23, align 8
  %272 = getelementptr inbounds float, ptr %271, i64 5
  %273 = load float, ptr %272, align 4
  %274 = fmul float %270, %273
  %275 = fneg float %274
  %276 = call float @llvm.fmuladd.f32(float %266, float %269, float %275)
  %277 = load ptr, ptr %25, align 8
  %278 = getelementptr inbounds float, ptr %277, i64 1
  store float %276, ptr %278, align 4
  %279 = load float, ptr %28, align 4
  %280 = load ptr, ptr %23, align 8
  %281 = getelementptr inbounds float, ptr %280, i64 4
  %282 = load float, ptr %281, align 4
  %283 = load float, ptr %29, align 4
  %284 = load ptr, ptr %23, align 8
  %285 = getelementptr inbounds float, ptr %284, i64 5
  %286 = load float, ptr %285, align 4
  %287 = fmul float %283, %286
  %288 = call float @llvm.fmuladd.f32(float %279, float %282, float %287)
  %289 = load ptr, ptr %25, align 8
  %290 = getelementptr inbounds float, ptr %289, i64 0
  store float %288, ptr %290, align 4
  %291 = load ptr, ptr %26, align 8
  %292 = getelementptr inbounds float, ptr %291, i64 3
  %293 = load float, ptr %292, align 4
  %294 = load ptr, ptr %27, align 8
  %295 = getelementptr inbounds float, ptr %294, i64 3
  %296 = load float, ptr %295, align 4
  %297 = fsub float %293, %296
  store float %297, ptr %29, align 4
  %298 = load ptr, ptr %26, align 8
  %299 = getelementptr inbounds float, ptr %298, i64 2
  %300 = load float, ptr %299, align 4
  %301 = load ptr, ptr %27, align 8
  %302 = getelementptr inbounds float, ptr %301, i64 2
  %303 = load float, ptr %302, align 4
  %304 = fsub float %300, %303
  store float %304, ptr %28, align 4
  %305 = load ptr, ptr %26, align 8
  %306 = getelementptr inbounds float, ptr %305, i64 3
  %307 = load float, ptr %306, align 4
  %308 = load ptr, ptr %27, align 8
  %309 = getelementptr inbounds float, ptr %308, i64 3
  %310 = load float, ptr %309, align 4
  %311 = fadd float %307, %310
  %312 = load ptr, ptr %24, align 8
  %313 = getelementptr inbounds float, ptr %312, i64 3
  store float %311, ptr %313, align 4
  %314 = load ptr, ptr %26, align 8
  %315 = getelementptr inbounds float, ptr %314, i64 2
  %316 = load float, ptr %315, align 4
  %317 = load ptr, ptr %27, align 8
  %318 = getelementptr inbounds float, ptr %317, i64 2
  %319 = load float, ptr %318, align 4
  %320 = fadd float %316, %319
  %321 = load ptr, ptr %24, align 8
  %322 = getelementptr inbounds float, ptr %321, i64 2
  store float %320, ptr %322, align 4
  %323 = load float, ptr %29, align 4
  %324 = load ptr, ptr %23, align 8
  %325 = getelementptr inbounds float, ptr %324, i64 0
  %326 = load float, ptr %325, align 4
  %327 = load float, ptr %28, align 4
  %328 = load ptr, ptr %23, align 8
  %329 = getelementptr inbounds float, ptr %328, i64 1
  %330 = load float, ptr %329, align 4
  %331 = fmul float %327, %330
  %332 = fneg float %331
  %333 = call float @llvm.fmuladd.f32(float %323, float %326, float %332)
  %334 = load ptr, ptr %25, align 8
  %335 = getelementptr inbounds float, ptr %334, i64 3
  store float %333, ptr %335, align 4
  %336 = load float, ptr %28, align 4
  %337 = load ptr, ptr %23, align 8
  %338 = getelementptr inbounds float, ptr %337, i64 0
  %339 = load float, ptr %338, align 4
  %340 = load float, ptr %29, align 4
  %341 = load ptr, ptr %23, align 8
  %342 = getelementptr inbounds float, ptr %341, i64 1
  %343 = load float, ptr %342, align 4
  %344 = fmul float %340, %343
  %345 = call float @llvm.fmuladd.f32(float %336, float %339, float %344)
  %346 = load ptr, ptr %25, align 8
  %347 = getelementptr inbounds float, ptr %346, i64 2
  store float %345, ptr %347, align 4
  %348 = load ptr, ptr %23, align 8
  %349 = getelementptr inbounds float, ptr %348, i64 -8
  store ptr %349, ptr %23, align 8
  %350 = load ptr, ptr %24, align 8
  %351 = getelementptr inbounds float, ptr %350, i64 4
  store ptr %351, ptr %24, align 8
  %352 = load ptr, ptr %25, align 8
  %353 = getelementptr inbounds float, ptr %352, i64 4
  store ptr %353, ptr %25, align 8
  %354 = load ptr, ptr %26, align 8
  %355 = getelementptr inbounds float, ptr %354, i64 4
  store ptr %355, ptr %26, align 8
  %356 = load ptr, ptr %27, align 8
  %357 = getelementptr inbounds float, ptr %356, i64 4
  store ptr %357, ptr %27, align 8
  br label %229, !llvm.loop !138

358:                                              ; preds = %229
  %359 = load i32, ptr %6, align 4
  %360 = call i32 @ilog(i32 noundef %359) #4
  %361 = sub nsw i32 %360, 1
  store i32 %361, ptr %13, align 4
  %362 = load i32, ptr %6, align 4
  %363 = ashr i32 %362, 4
  %364 = load ptr, ptr %16, align 8
  %365 = load i32, ptr %9, align 4
  %366 = sub nsw i32 %365, 1
  %367 = load i32, ptr %10, align 4
  %368 = mul nsw i32 %367, 0
  %369 = sub nsw i32 %366, %368
  %370 = load i32, ptr %6, align 4
  %371 = ashr i32 %370, 3
  %372 = sub nsw i32 0, %371
  %373 = load ptr, ptr %18, align 8
  call void @imdct_step3_iter0_loop(i32 noundef %363, ptr noundef %364, i32 noundef %369, i32 noundef %372, ptr noundef %373) #4
  %374 = load i32, ptr %6, align 4
  %375 = ashr i32 %374, 4
  %376 = load ptr, ptr %16, align 8
  %377 = load i32, ptr %9, align 4
  %378 = sub nsw i32 %377, 1
  %379 = load i32, ptr %10, align 4
  %380 = mul nsw i32 %379, 1
  %381 = sub nsw i32 %378, %380
  %382 = load i32, ptr %6, align 4
  %383 = ashr i32 %382, 3
  %384 = sub nsw i32 0, %383
  %385 = load ptr, ptr %18, align 8
  call void @imdct_step3_iter0_loop(i32 noundef %375, ptr noundef %376, i32 noundef %381, i32 noundef %384, ptr noundef %385) #4
  %386 = load i32, ptr %6, align 4
  %387 = ashr i32 %386, 5
  %388 = load ptr, ptr %16, align 8
  %389 = load i32, ptr %9, align 4
  %390 = sub nsw i32 %389, 1
  %391 = load i32, ptr %11, align 4
  %392 = mul nsw i32 %391, 0
  %393 = sub nsw i32 %390, %392
  %394 = load i32, ptr %6, align 4
  %395 = ashr i32 %394, 4
  %396 = sub nsw i32 0, %395
  %397 = load ptr, ptr %18, align 8
  call void @imdct_step3_inner_r_loop(i32 noundef %387, ptr noundef %388, i32 noundef %393, i32 noundef %396, ptr noundef %397, i32 noundef 16) #4
  %398 = load i32, ptr %6, align 4
  %399 = ashr i32 %398, 5
  %400 = load ptr, ptr %16, align 8
  %401 = load i32, ptr %9, align 4
  %402 = sub nsw i32 %401, 1
  %403 = load i32, ptr %11, align 4
  %404 = mul nsw i32 %403, 1
  %405 = sub nsw i32 %402, %404
  %406 = load i32, ptr %6, align 4
  %407 = ashr i32 %406, 4
  %408 = sub nsw i32 0, %407
  %409 = load ptr, ptr %18, align 8
  call void @imdct_step3_inner_r_loop(i32 noundef %399, ptr noundef %400, i32 noundef %405, i32 noundef %408, ptr noundef %409, i32 noundef 16) #4
  %410 = load i32, ptr %6, align 4
  %411 = ashr i32 %410, 5
  %412 = load ptr, ptr %16, align 8
  %413 = load i32, ptr %9, align 4
  %414 = sub nsw i32 %413, 1
  %415 = load i32, ptr %11, align 4
  %416 = mul nsw i32 %415, 2
  %417 = sub nsw i32 %414, %416
  %418 = load i32, ptr %6, align 4
  %419 = ashr i32 %418, 4
  %420 = sub nsw i32 0, %419
  %421 = load ptr, ptr %18, align 8
  call void @imdct_step3_inner_r_loop(i32 noundef %411, ptr noundef %412, i32 noundef %417, i32 noundef %420, ptr noundef %421, i32 noundef 16) #4
  %422 = load i32, ptr %6, align 4
  %423 = ashr i32 %422, 5
  %424 = load ptr, ptr %16, align 8
  %425 = load i32, ptr %9, align 4
  %426 = sub nsw i32 %425, 1
  %427 = load i32, ptr %11, align 4
  %428 = mul nsw i32 %427, 3
  %429 = sub nsw i32 %426, %428
  %430 = load i32, ptr %6, align 4
  %431 = ashr i32 %430, 4
  %432 = sub nsw i32 0, %431
  %433 = load ptr, ptr %18, align 8
  call void @imdct_step3_inner_r_loop(i32 noundef %423, ptr noundef %424, i32 noundef %429, i32 noundef %432, ptr noundef %433, i32 noundef 16) #4
  store i32 2, ptr %12, align 4
  br label %434

434:                                              ; preds = %476, %358
  %435 = load i32, ptr %12, align 4
  %436 = load i32, ptr %13, align 4
  %437 = sub nsw i32 %436, 3
  %438 = ashr i32 %437, 1
  %439 = icmp slt i32 %435, %438
  br i1 %439, label %440, label %479

440:                                              ; preds = %434
  %441 = load i32, ptr %6, align 4
  %442 = load i32, ptr %12, align 4
  %443 = add nsw i32 %442, 2
  %444 = ashr i32 %441, %443
  store i32 %444, ptr %30, align 4
  %445 = load i32, ptr %30, align 4
  %446 = ashr i32 %445, 1
  store i32 %446, ptr %31, align 4
  %447 = load i32, ptr %12, align 4
  %448 = add nsw i32 %447, 1
  %449 = shl i32 1, %448
  store i32 %449, ptr %32, align 4
  store i32 0, ptr %33, align 4
  br label %450

450:                                              ; preds = %472, %440
  %451 = load i32, ptr %33, align 4
  %452 = load i32, ptr %32, align 4
  %453 = icmp slt i32 %451, %452
  br i1 %453, label %454, label %475

454:                                              ; preds = %450
  %455 = load i32, ptr %6, align 4
  %456 = load i32, ptr %12, align 4
  %457 = add nsw i32 %456, 4
  %458 = ashr i32 %455, %457
  %459 = load ptr, ptr %16, align 8
  %460 = load i32, ptr %9, align 4
  %461 = sub nsw i32 %460, 1
  %462 = load i32, ptr %30, align 4
  %463 = load i32, ptr %33, align 4
  %464 = mul nsw i32 %462, %463
  %465 = sub nsw i32 %461, %464
  %466 = load i32, ptr %31, align 4
  %467 = sub nsw i32 0, %466
  %468 = load ptr, ptr %18, align 8
  %469 = load i32, ptr %12, align 4
  %470 = add nsw i32 %469, 3
  %471 = shl i32 1, %470
  call void @imdct_step3_inner_r_loop(i32 noundef %458, ptr noundef %459, i32 noundef %465, i32 noundef %467, ptr noundef %468, i32 noundef %471) #4
  br label %472

472:                                              ; preds = %454
  %473 = load i32, ptr %33, align 4
  %474 = add nsw i32 %473, 1
  store i32 %474, ptr %33, align 4
  br label %450, !llvm.loop !139

475:                                              ; preds = %450
  br label %476

476:                                              ; preds = %475
  %477 = load i32, ptr %12, align 4
  %478 = add nsw i32 %477, 1
  store i32 %478, ptr %12, align 4
  br label %434, !llvm.loop !140

479:                                              ; preds = %434
  br label %480

480:                                              ; preds = %529, %479
  %481 = load i32, ptr %12, align 4
  %482 = load i32, ptr %13, align 4
  %483 = sub nsw i32 %482, 6
  %484 = icmp slt i32 %481, %483
  br i1 %484, label %485, label %532

485:                                              ; preds = %480
  %486 = load i32, ptr %6, align 4
  %487 = load i32, ptr %12, align 4
  %488 = add nsw i32 %487, 2
  %489 = ashr i32 %486, %488
  store i32 %489, ptr %34, align 4
  %490 = load i32, ptr %12, align 4
  %491 = add nsw i32 %490, 3
  %492 = shl i32 1, %491
  store i32 %492, ptr %35, align 4
  %493 = load i32, ptr %34, align 4
  %494 = ashr i32 %493, 1
  store i32 %494, ptr %36, align 4
  %495 = load i32, ptr %6, align 4
  %496 = load i32, ptr %12, align 4
  %497 = add nsw i32 %496, 6
  %498 = ashr i32 %495, %497
  store i32 %498, ptr %37, align 4
  %499 = load i32, ptr %12, align 4
  %500 = add nsw i32 %499, 1
  %501 = shl i32 1, %500
  store i32 %501, ptr %39, align 4
  %502 = load ptr, ptr %18, align 8
  store ptr %502, ptr %41, align 8
  %503 = load i32, ptr %9, align 4
  %504 = sub nsw i32 %503, 1
  store i32 %504, ptr %40, align 4
  %505 = load i32, ptr %37, align 4
  store i32 %505, ptr %38, align 4
  br label %506

506:                                              ; preds = %525, %485
  %507 = load i32, ptr %38, align 4
  %508 = icmp sgt i32 %507, 0
  br i1 %508, label %509, label %528

509:                                              ; preds = %506
  %510 = load i32, ptr %39, align 4
  %511 = load ptr, ptr %16, align 8
  %512 = load i32, ptr %40, align 4
  %513 = load i32, ptr %36, align 4
  %514 = sub nsw i32 0, %513
  %515 = load ptr, ptr %41, align 8
  %516 = load i32, ptr %35, align 4
  %517 = load i32, ptr %34, align 4
  call void @imdct_step3_inner_s_loop(i32 noundef %510, ptr noundef %511, i32 noundef %512, i32 noundef %514, ptr noundef %515, i32 noundef %516, i32 noundef %517) #4
  %518 = load i32, ptr %35, align 4
  %519 = mul nsw i32 %518, 4
  %520 = load ptr, ptr %41, align 8
  %521 = sext i32 %519 to i64
  %522 = getelementptr inbounds float, ptr %520, i64 %521
  store ptr %522, ptr %41, align 8
  %523 = load i32, ptr %40, align 4
  %524 = sub nsw i32 %523, 8
  store i32 %524, ptr %40, align 4
  br label %525

525:                                              ; preds = %509
  %526 = load i32, ptr %38, align 4
  %527 = add nsw i32 %526, -1
  store i32 %527, ptr %38, align 4
  br label %506, !llvm.loop !141

528:                                              ; preds = %506
  br label %529

529:                                              ; preds = %528
  %530 = load i32, ptr %12, align 4
  %531 = add nsw i32 %530, 1
  store i32 %531, ptr %12, align 4
  br label %480, !llvm.loop !142

532:                                              ; preds = %480
  %533 = load i32, ptr %6, align 4
  %534 = ashr i32 %533, 5
  %535 = load ptr, ptr %16, align 8
  %536 = load i32, ptr %9, align 4
  %537 = sub nsw i32 %536, 1
  %538 = load ptr, ptr %18, align 8
  %539 = load i32, ptr %6, align 4
  call void @imdct_step3_inner_s_loop_ld654(i32 noundef %534, ptr noundef %535, i32 noundef %537, ptr noundef %538, i32 noundef %539) #4
  %540 = load ptr, ptr %7, align 8
  %541 = getelementptr inbounds %struct.stb_vorbis, ptr %540, i32 0, i32 53
  %542 = load i32, ptr %8, align 4
  %543 = sext i32 %542 to i64
  %544 = getelementptr inbounds [2 x ptr], ptr %541, i64 0, i64 %543
  %545 = load ptr, ptr %544, align 8
  store ptr %545, ptr %42, align 8
  %546 = load ptr, ptr %17, align 8
  %547 = load i32, ptr %10, align 4
  %548 = sub nsw i32 %547, 4
  %549 = sext i32 %548 to i64
  %550 = getelementptr inbounds float, ptr %546, i64 %549
  store ptr %550, ptr %43, align 8
  %551 = load ptr, ptr %17, align 8
  %552 = load i32, ptr %9, align 4
  %553 = sub nsw i32 %552, 4
  %554 = sext i32 %553 to i64
  %555 = getelementptr inbounds float, ptr %551, i64 %554
  store ptr %555, ptr %44, align 8
  br label %556

556:                                              ; preds = %560, %532
  %557 = load ptr, ptr %43, align 8
  %558 = load ptr, ptr %17, align 8
  %559 = icmp uge ptr %557, %558
  br i1 %559, label %560, label %639

560:                                              ; preds = %556
  %561 = load ptr, ptr %42, align 8
  %562 = getelementptr inbounds i16, ptr %561, i64 0
  %563 = load i16, ptr %562, align 2
  %564 = zext i16 %563 to i32
  store i32 %564, ptr %45, align 4
  %565 = load ptr, ptr %16, align 8
  %566 = load i32, ptr %45, align 4
  %567 = add nsw i32 %566, 0
  %568 = sext i32 %567 to i64
  %569 = getelementptr inbounds float, ptr %565, i64 %568
  %570 = load float, ptr %569, align 4
  %571 = load ptr, ptr %44, align 8
  %572 = getelementptr inbounds float, ptr %571, i64 3
  store float %570, ptr %572, align 4
  %573 = load ptr, ptr %16, align 8
  %574 = load i32, ptr %45, align 4
  %575 = add nsw i32 %574, 1
  %576 = sext i32 %575 to i64
  %577 = getelementptr inbounds float, ptr %573, i64 %576
  %578 = load float, ptr %577, align 4
  %579 = load ptr, ptr %44, align 8
  %580 = getelementptr inbounds float, ptr %579, i64 2
  store float %578, ptr %580, align 4
  %581 = load ptr, ptr %16, align 8
  %582 = load i32, ptr %45, align 4
  %583 = add nsw i32 %582, 2
  %584 = sext i32 %583 to i64
  %585 = getelementptr inbounds float, ptr %581, i64 %584
  %586 = load float, ptr %585, align 4
  %587 = load ptr, ptr %43, align 8
  %588 = getelementptr inbounds float, ptr %587, i64 3
  store float %586, ptr %588, align 4
  %589 = load ptr, ptr %16, align 8
  %590 = load i32, ptr %45, align 4
  %591 = add nsw i32 %590, 3
  %592 = sext i32 %591 to i64
  %593 = getelementptr inbounds float, ptr %589, i64 %592
  %594 = load float, ptr %593, align 4
  %595 = load ptr, ptr %43, align 8
  %596 = getelementptr inbounds float, ptr %595, i64 2
  store float %594, ptr %596, align 4
  %597 = load ptr, ptr %42, align 8
  %598 = getelementptr inbounds i16, ptr %597, i64 1
  %599 = load i16, ptr %598, align 2
  %600 = zext i16 %599 to i32
  store i32 %600, ptr %45, align 4
  %601 = load ptr, ptr %16, align 8
  %602 = load i32, ptr %45, align 4
  %603 = add nsw i32 %602, 0
  %604 = sext i32 %603 to i64
  %605 = getelementptr inbounds float, ptr %601, i64 %604
  %606 = load float, ptr %605, align 4
  %607 = load ptr, ptr %44, align 8
  %608 = getelementptr inbounds float, ptr %607, i64 1
  store float %606, ptr %608, align 4
  %609 = load ptr, ptr %16, align 8
  %610 = load i32, ptr %45, align 4
  %611 = add nsw i32 %610, 1
  %612 = sext i32 %611 to i64
  %613 = getelementptr inbounds float, ptr %609, i64 %612
  %614 = load float, ptr %613, align 4
  %615 = load ptr, ptr %44, align 8
  %616 = getelementptr inbounds float, ptr %615, i64 0
  store float %614, ptr %616, align 4
  %617 = load ptr, ptr %16, align 8
  %618 = load i32, ptr %45, align 4
  %619 = add nsw i32 %618, 2
  %620 = sext i32 %619 to i64
  %621 = getelementptr inbounds float, ptr %617, i64 %620
  %622 = load float, ptr %621, align 4
  %623 = load ptr, ptr %43, align 8
  %624 = getelementptr inbounds float, ptr %623, i64 1
  store float %622, ptr %624, align 4
  %625 = load ptr, ptr %16, align 8
  %626 = load i32, ptr %45, align 4
  %627 = add nsw i32 %626, 3
  %628 = sext i32 %627 to i64
  %629 = getelementptr inbounds float, ptr %625, i64 %628
  %630 = load float, ptr %629, align 4
  %631 = load ptr, ptr %43, align 8
  %632 = getelementptr inbounds float, ptr %631, i64 0
  store float %630, ptr %632, align 4
  %633 = load ptr, ptr %43, align 8
  %634 = getelementptr inbounds float, ptr %633, i64 -4
  store ptr %634, ptr %43, align 8
  %635 = load ptr, ptr %44, align 8
  %636 = getelementptr inbounds float, ptr %635, i64 -4
  store ptr %636, ptr %44, align 8
  %637 = load ptr, ptr %42, align 8
  %638 = getelementptr inbounds i16, ptr %637, i64 2
  store ptr %638, ptr %42, align 8
  br label %556, !llvm.loop !143

639:                                              ; preds = %556
  %640 = load ptr, ptr %7, align 8
  %641 = getelementptr inbounds %struct.stb_vorbis, ptr %640, i32 0, i32 51
  %642 = load i32, ptr %8, align 4
  %643 = sext i32 %642 to i64
  %644 = getelementptr inbounds [2 x ptr], ptr %641, i64 0, i64 %643
  %645 = load ptr, ptr %644, align 8
  store ptr %645, ptr %46, align 8
  %646 = load ptr, ptr %17, align 8
  store ptr %646, ptr %47, align 8
  %647 = load ptr, ptr %17, align 8
  %648 = load i32, ptr %9, align 4
  %649 = sext i32 %648 to i64
  %650 = getelementptr inbounds float, ptr %647, i64 %649
  %651 = getelementptr inbounds float, ptr %650, i64 -4
  store ptr %651, ptr %48, align 8
  br label %652

652:                                              ; preds = %656, %639
  %653 = load ptr, ptr %47, align 8
  %654 = load ptr, ptr %48, align 8
  %655 = icmp ult ptr %653, %654
  br i1 %655, label %656, label %801

656:                                              ; preds = %652
  %657 = load ptr, ptr %47, align 8
  %658 = getelementptr inbounds float, ptr %657, i64 0
  %659 = load float, ptr %658, align 4
  %660 = load ptr, ptr %48, align 8
  %661 = getelementptr inbounds float, ptr %660, i64 2
  %662 = load float, ptr %661, align 4
  %663 = fsub float %659, %662
  store float %663, ptr %49, align 4
  %664 = load ptr, ptr %47, align 8
  %665 = getelementptr inbounds float, ptr %664, i64 1
  %666 = load float, ptr %665, align 4
  %667 = load ptr, ptr %48, align 8
  %668 = getelementptr inbounds float, ptr %667, i64 3
  %669 = load float, ptr %668, align 4
  %670 = fadd float %666, %669
  store float %670, ptr %50, align 4
  %671 = load ptr, ptr %46, align 8
  %672 = getelementptr inbounds float, ptr %671, i64 1
  %673 = load float, ptr %672, align 4
  %674 = load float, ptr %49, align 4
  %675 = load ptr, ptr %46, align 8
  %676 = getelementptr inbounds float, ptr %675, i64 0
  %677 = load float, ptr %676, align 4
  %678 = load float, ptr %50, align 4
  %679 = fmul float %677, %678
  %680 = call float @llvm.fmuladd.f32(float %673, float %674, float %679)
  store float %680, ptr %51, align 4
  %681 = load ptr, ptr %46, align 8
  %682 = getelementptr inbounds float, ptr %681, i64 1
  %683 = load float, ptr %682, align 4
  %684 = load float, ptr %50, align 4
  %685 = load ptr, ptr %46, align 8
  %686 = getelementptr inbounds float, ptr %685, i64 0
  %687 = load float, ptr %686, align 4
  %688 = load float, ptr %49, align 4
  %689 = fmul float %687, %688
  %690 = fneg float %689
  %691 = call float @llvm.fmuladd.f32(float %683, float %684, float %690)
  store float %691, ptr %52, align 4
  %692 = load ptr, ptr %47, align 8
  %693 = getelementptr inbounds float, ptr %692, i64 0
  %694 = load float, ptr %693, align 4
  %695 = load ptr, ptr %48, align 8
  %696 = getelementptr inbounds float, ptr %695, i64 2
  %697 = load float, ptr %696, align 4
  %698 = fadd float %694, %697
  store float %698, ptr %53, align 4
  %699 = load ptr, ptr %47, align 8
  %700 = getelementptr inbounds float, ptr %699, i64 1
  %701 = load float, ptr %700, align 4
  %702 = load ptr, ptr %48, align 8
  %703 = getelementptr inbounds float, ptr %702, i64 3
  %704 = load float, ptr %703, align 4
  %705 = fsub float %701, %704
  store float %705, ptr %54, align 4
  %706 = load float, ptr %53, align 4
  %707 = load float, ptr %51, align 4
  %708 = fadd float %706, %707
  %709 = load ptr, ptr %47, align 8
  %710 = getelementptr inbounds float, ptr %709, i64 0
  store float %708, ptr %710, align 4
  %711 = load float, ptr %54, align 4
  %712 = load float, ptr %52, align 4
  %713 = fadd float %711, %712
  %714 = load ptr, ptr %47, align 8
  %715 = getelementptr inbounds float, ptr %714, i64 1
  store float %713, ptr %715, align 4
  %716 = load float, ptr %53, align 4
  %717 = load float, ptr %51, align 4
  %718 = fsub float %716, %717
  %719 = load ptr, ptr %48, align 8
  %720 = getelementptr inbounds float, ptr %719, i64 2
  store float %718, ptr %720, align 4
  %721 = load float, ptr %52, align 4
  %722 = load float, ptr %54, align 4
  %723 = fsub float %721, %722
  %724 = load ptr, ptr %48, align 8
  %725 = getelementptr inbounds float, ptr %724, i64 3
  store float %723, ptr %725, align 4
  %726 = load ptr, ptr %47, align 8
  %727 = getelementptr inbounds float, ptr %726, i64 2
  %728 = load float, ptr %727, align 4
  %729 = load ptr, ptr %48, align 8
  %730 = getelementptr inbounds float, ptr %729, i64 0
  %731 = load float, ptr %730, align 4
  %732 = fsub float %728, %731
  store float %732, ptr %49, align 4
  %733 = load ptr, ptr %47, align 8
  %734 = getelementptr inbounds float, ptr %733, i64 3
  %735 = load float, ptr %734, align 4
  %736 = load ptr, ptr %48, align 8
  %737 = getelementptr inbounds float, ptr %736, i64 1
  %738 = load float, ptr %737, align 4
  %739 = fadd float %735, %738
  store float %739, ptr %50, align 4
  %740 = load ptr, ptr %46, align 8
  %741 = getelementptr inbounds float, ptr %740, i64 3
  %742 = load float, ptr %741, align 4
  %743 = load float, ptr %49, align 4
  %744 = load ptr, ptr %46, align 8
  %745 = getelementptr inbounds float, ptr %744, i64 2
  %746 = load float, ptr %745, align 4
  %747 = load float, ptr %50, align 4
  %748 = fmul float %746, %747
  %749 = call float @llvm.fmuladd.f32(float %742, float %743, float %748)
  store float %749, ptr %51, align 4
  %750 = load ptr, ptr %46, align 8
  %751 = getelementptr inbounds float, ptr %750, i64 3
  %752 = load float, ptr %751, align 4
  %753 = load float, ptr %50, align 4
  %754 = load ptr, ptr %46, align 8
  %755 = getelementptr inbounds float, ptr %754, i64 2
  %756 = load float, ptr %755, align 4
  %757 = load float, ptr %49, align 4
  %758 = fmul float %756, %757
  %759 = fneg float %758
  %760 = call float @llvm.fmuladd.f32(float %752, float %753, float %759)
  store float %760, ptr %52, align 4
  %761 = load ptr, ptr %47, align 8
  %762 = getelementptr inbounds float, ptr %761, i64 2
  %763 = load float, ptr %762, align 4
  %764 = load ptr, ptr %48, align 8
  %765 = getelementptr inbounds float, ptr %764, i64 0
  %766 = load float, ptr %765, align 4
  %767 = fadd float %763, %766
  store float %767, ptr %53, align 4
  %768 = load ptr, ptr %47, align 8
  %769 = getelementptr inbounds float, ptr %768, i64 3
  %770 = load float, ptr %769, align 4
  %771 = load ptr, ptr %48, align 8
  %772 = getelementptr inbounds float, ptr %771, i64 1
  %773 = load float, ptr %772, align 4
  %774 = fsub float %770, %773
  store float %774, ptr %54, align 4
  %775 = load float, ptr %53, align 4
  %776 = load float, ptr %51, align 4
  %777 = fadd float %775, %776
  %778 = load ptr, ptr %47, align 8
  %779 = getelementptr inbounds float, ptr %778, i64 2
  store float %777, ptr %779, align 4
  %780 = load float, ptr %54, align 4
  %781 = load float, ptr %52, align 4
  %782 = fadd float %780, %781
  %783 = load ptr, ptr %47, align 8
  %784 = getelementptr inbounds float, ptr %783, i64 3
  store float %782, ptr %784, align 4
  %785 = load float, ptr %53, align 4
  %786 = load float, ptr %51, align 4
  %787 = fsub float %785, %786
  %788 = load ptr, ptr %48, align 8
  %789 = getelementptr inbounds float, ptr %788, i64 0
  store float %787, ptr %789, align 4
  %790 = load float, ptr %52, align 4
  %791 = load float, ptr %54, align 4
  %792 = fsub float %790, %791
  %793 = load ptr, ptr %48, align 8
  %794 = getelementptr inbounds float, ptr %793, i64 1
  store float %792, ptr %794, align 4
  %795 = load ptr, ptr %46, align 8
  %796 = getelementptr inbounds float, ptr %795, i64 4
  store ptr %796, ptr %46, align 8
  %797 = load ptr, ptr %47, align 8
  %798 = getelementptr inbounds float, ptr %797, i64 4
  store ptr %798, ptr %47, align 8
  %799 = load ptr, ptr %48, align 8
  %800 = getelementptr inbounds float, ptr %799, i64 -4
  store ptr %800, ptr %48, align 8
  br label %652, !llvm.loop !144

801:                                              ; preds = %652
  %802 = load ptr, ptr %7, align 8
  %803 = getelementptr inbounds %struct.stb_vorbis, ptr %802, i32 0, i32 50
  %804 = load i32, ptr %8, align 4
  %805 = sext i32 %804 to i64
  %806 = getelementptr inbounds [2 x ptr], ptr %803, i64 0, i64 %805
  %807 = load ptr, ptr %806, align 8
  %808 = load i32, ptr %9, align 4
  %809 = sext i32 %808 to i64
  %810 = getelementptr inbounds float, ptr %807, i64 %809
  %811 = getelementptr inbounds float, ptr %810, i64 -8
  store ptr %811, ptr %59, align 8
  %812 = load ptr, ptr %15, align 8
  %813 = load i32, ptr %9, align 4
  %814 = sext i32 %813 to i64
  %815 = getelementptr inbounds float, ptr %812, i64 %814
  %816 = getelementptr inbounds float, ptr %815, i64 -8
  store ptr %816, ptr %60, align 8
  %817 = load ptr, ptr %5, align 8
  %818 = getelementptr inbounds float, ptr %817, i64 0
  store ptr %818, ptr %55, align 8
  %819 = load ptr, ptr %5, align 8
  %820 = load i32, ptr %9, align 4
  %821 = sub nsw i32 %820, 4
  %822 = sext i32 %821 to i64
  %823 = getelementptr inbounds float, ptr %819, i64 %822
  store ptr %823, ptr %56, align 8
  %824 = load ptr, ptr %5, align 8
  %825 = load i32, ptr %9, align 4
  %826 = sext i32 %825 to i64
  %827 = getelementptr inbounds float, ptr %824, i64 %826
  store ptr %827, ptr %57, align 8
  %828 = load ptr, ptr %5, align 8
  %829 = load i32, ptr %6, align 4
  %830 = sub nsw i32 %829, 4
  %831 = sext i32 %830 to i64
  %832 = getelementptr inbounds float, ptr %828, i64 %831
  store ptr %832, ptr %58, align 8
  br label %833

833:                                              ; preds = %837, %801
  %834 = load ptr, ptr %60, align 8
  %835 = load ptr, ptr %17, align 8
  %836 = icmp uge ptr %834, %835
  br i1 %836, label %837, label %1026

837:                                              ; preds = %833
  %838 = load ptr, ptr %60, align 8
  %839 = getelementptr inbounds float, ptr %838, i64 6
  %840 = load float, ptr %839, align 4
  %841 = load ptr, ptr %59, align 8
  %842 = getelementptr inbounds float, ptr %841, i64 7
  %843 = load float, ptr %842, align 4
  %844 = load ptr, ptr %60, align 8
  %845 = getelementptr inbounds float, ptr %844, i64 7
  %846 = load float, ptr %845, align 4
  %847 = load ptr, ptr %59, align 8
  %848 = getelementptr inbounds float, ptr %847, i64 6
  %849 = load float, ptr %848, align 4
  %850 = fmul float %846, %849
  %851 = fneg float %850
  %852 = call float @llvm.fmuladd.f32(float %840, float %843, float %851)
  store float %852, ptr %64, align 4
  %853 = load ptr, ptr %60, align 8
  %854 = getelementptr inbounds float, ptr %853, i64 6
  %855 = load float, ptr %854, align 4
  %856 = fneg float %855
  %857 = load ptr, ptr %59, align 8
  %858 = getelementptr inbounds float, ptr %857, i64 6
  %859 = load float, ptr %858, align 4
  %860 = load ptr, ptr %60, align 8
  %861 = getelementptr inbounds float, ptr %860, i64 7
  %862 = load float, ptr %861, align 4
  %863 = load ptr, ptr %59, align 8
  %864 = getelementptr inbounds float, ptr %863, i64 7
  %865 = load float, ptr %864, align 4
  %866 = fmul float %862, %865
  %867 = fneg float %866
  %868 = call float @llvm.fmuladd.f32(float %856, float %859, float %867)
  store float %868, ptr %63, align 4
  %869 = load float, ptr %64, align 4
  %870 = load ptr, ptr %55, align 8
  %871 = getelementptr inbounds float, ptr %870, i64 0
  store float %869, ptr %871, align 4
  %872 = load float, ptr %64, align 4
  %873 = fneg float %872
  %874 = load ptr, ptr %56, align 8
  %875 = getelementptr inbounds float, ptr %874, i64 3
  store float %873, ptr %875, align 4
  %876 = load float, ptr %63, align 4
  %877 = load ptr, ptr %57, align 8
  %878 = getelementptr inbounds float, ptr %877, i64 0
  store float %876, ptr %878, align 4
  %879 = load float, ptr %63, align 4
  %880 = load ptr, ptr %58, align 8
  %881 = getelementptr inbounds float, ptr %880, i64 3
  store float %879, ptr %881, align 4
  %882 = load ptr, ptr %60, align 8
  %883 = getelementptr inbounds float, ptr %882, i64 4
  %884 = load float, ptr %883, align 4
  %885 = load ptr, ptr %59, align 8
  %886 = getelementptr inbounds float, ptr %885, i64 5
  %887 = load float, ptr %886, align 4
  %888 = load ptr, ptr %60, align 8
  %889 = getelementptr inbounds float, ptr %888, i64 5
  %890 = load float, ptr %889, align 4
  %891 = load ptr, ptr %59, align 8
  %892 = getelementptr inbounds float, ptr %891, i64 4
  %893 = load float, ptr %892, align 4
  %894 = fmul float %890, %893
  %895 = fneg float %894
  %896 = call float @llvm.fmuladd.f32(float %884, float %887, float %895)
  store float %896, ptr %62, align 4
  %897 = load ptr, ptr %60, align 8
  %898 = getelementptr inbounds float, ptr %897, i64 4
  %899 = load float, ptr %898, align 4
  %900 = fneg float %899
  %901 = load ptr, ptr %59, align 8
  %902 = getelementptr inbounds float, ptr %901, i64 4
  %903 = load float, ptr %902, align 4
  %904 = load ptr, ptr %60, align 8
  %905 = getelementptr inbounds float, ptr %904, i64 5
  %906 = load float, ptr %905, align 4
  %907 = load ptr, ptr %59, align 8
  %908 = getelementptr inbounds float, ptr %907, i64 5
  %909 = load float, ptr %908, align 4
  %910 = fmul float %906, %909
  %911 = fneg float %910
  %912 = call float @llvm.fmuladd.f32(float %900, float %903, float %911)
  store float %912, ptr %61, align 4
  %913 = load float, ptr %62, align 4
  %914 = load ptr, ptr %55, align 8
  %915 = getelementptr inbounds float, ptr %914, i64 1
  store float %913, ptr %915, align 4
  %916 = load float, ptr %62, align 4
  %917 = fneg float %916
  %918 = load ptr, ptr %56, align 8
  %919 = getelementptr inbounds float, ptr %918, i64 2
  store float %917, ptr %919, align 4
  %920 = load float, ptr %61, align 4
  %921 = load ptr, ptr %57, align 8
  %922 = getelementptr inbounds float, ptr %921, i64 1
  store float %920, ptr %922, align 4
  %923 = load float, ptr %61, align 4
  %924 = load ptr, ptr %58, align 8
  %925 = getelementptr inbounds float, ptr %924, i64 2
  store float %923, ptr %925, align 4
  %926 = load ptr, ptr %60, align 8
  %927 = getelementptr inbounds float, ptr %926, i64 2
  %928 = load float, ptr %927, align 4
  %929 = load ptr, ptr %59, align 8
  %930 = getelementptr inbounds float, ptr %929, i64 3
  %931 = load float, ptr %930, align 4
  %932 = load ptr, ptr %60, align 8
  %933 = getelementptr inbounds float, ptr %932, i64 3
  %934 = load float, ptr %933, align 4
  %935 = load ptr, ptr %59, align 8
  %936 = getelementptr inbounds float, ptr %935, i64 2
  %937 = load float, ptr %936, align 4
  %938 = fmul float %934, %937
  %939 = fneg float %938
  %940 = call float @llvm.fmuladd.f32(float %928, float %931, float %939)
  store float %940, ptr %64, align 4
  %941 = load ptr, ptr %60, align 8
  %942 = getelementptr inbounds float, ptr %941, i64 2
  %943 = load float, ptr %942, align 4
  %944 = fneg float %943
  %945 = load ptr, ptr %59, align 8
  %946 = getelementptr inbounds float, ptr %945, i64 2
  %947 = load float, ptr %946, align 4
  %948 = load ptr, ptr %60, align 8
  %949 = getelementptr inbounds float, ptr %948, i64 3
  %950 = load float, ptr %949, align 4
  %951 = load ptr, ptr %59, align 8
  %952 = getelementptr inbounds float, ptr %951, i64 3
  %953 = load float, ptr %952, align 4
  %954 = fmul float %950, %953
  %955 = fneg float %954
  %956 = call float @llvm.fmuladd.f32(float %944, float %947, float %955)
  store float %956, ptr %63, align 4
  %957 = load float, ptr %64, align 4
  %958 = load ptr, ptr %55, align 8
  %959 = getelementptr inbounds float, ptr %958, i64 2
  store float %957, ptr %959, align 4
  %960 = load float, ptr %64, align 4
  %961 = fneg float %960
  %962 = load ptr, ptr %56, align 8
  %963 = getelementptr inbounds float, ptr %962, i64 1
  store float %961, ptr %963, align 4
  %964 = load float, ptr %63, align 4
  %965 = load ptr, ptr %57, align 8
  %966 = getelementptr inbounds float, ptr %965, i64 2
  store float %964, ptr %966, align 4
  %967 = load float, ptr %63, align 4
  %968 = load ptr, ptr %58, align 8
  %969 = getelementptr inbounds float, ptr %968, i64 1
  store float %967, ptr %969, align 4
  %970 = load ptr, ptr %60, align 8
  %971 = getelementptr inbounds float, ptr %970, i64 0
  %972 = load float, ptr %971, align 4
  %973 = load ptr, ptr %59, align 8
  %974 = getelementptr inbounds float, ptr %973, i64 1
  %975 = load float, ptr %974, align 4
  %976 = load ptr, ptr %60, align 8
  %977 = getelementptr inbounds float, ptr %976, i64 1
  %978 = load float, ptr %977, align 4
  %979 = load ptr, ptr %59, align 8
  %980 = getelementptr inbounds float, ptr %979, i64 0
  %981 = load float, ptr %980, align 4
  %982 = fmul float %978, %981
  %983 = fneg float %982
  %984 = call float @llvm.fmuladd.f32(float %972, float %975, float %983)
  store float %984, ptr %62, align 4
  %985 = load ptr, ptr %60, align 8
  %986 = getelementptr inbounds float, ptr %985, i64 0
  %987 = load float, ptr %986, align 4
  %988 = fneg float %987
  %989 = load ptr, ptr %59, align 8
  %990 = getelementptr inbounds float, ptr %989, i64 0
  %991 = load float, ptr %990, align 4
  %992 = load ptr, ptr %60, align 8
  %993 = getelementptr inbounds float, ptr %992, i64 1
  %994 = load float, ptr %993, align 4
  %995 = load ptr, ptr %59, align 8
  %996 = getelementptr inbounds float, ptr %995, i64 1
  %997 = load float, ptr %996, align 4
  %998 = fmul float %994, %997
  %999 = fneg float %998
  %1000 = call float @llvm.fmuladd.f32(float %988, float %991, float %999)
  store float %1000, ptr %61, align 4
  %1001 = load float, ptr %62, align 4
  %1002 = load ptr, ptr %55, align 8
  %1003 = getelementptr inbounds float, ptr %1002, i64 3
  store float %1001, ptr %1003, align 4
  %1004 = load float, ptr %62, align 4
  %1005 = fneg float %1004
  %1006 = load ptr, ptr %56, align 8
  %1007 = getelementptr inbounds float, ptr %1006, i64 0
  store float %1005, ptr %1007, align 4
  %1008 = load float, ptr %61, align 4
  %1009 = load ptr, ptr %57, align 8
  %1010 = getelementptr inbounds float, ptr %1009, i64 3
  store float %1008, ptr %1010, align 4
  %1011 = load float, ptr %61, align 4
  %1012 = load ptr, ptr %58, align 8
  %1013 = getelementptr inbounds float, ptr %1012, i64 0
  store float %1011, ptr %1013, align 4
  %1014 = load ptr, ptr %59, align 8
  %1015 = getelementptr inbounds float, ptr %1014, i64 -8
  store ptr %1015, ptr %59, align 8
  %1016 = load ptr, ptr %60, align 8
  %1017 = getelementptr inbounds float, ptr %1016, i64 -8
  store ptr %1017, ptr %60, align 8
  %1018 = load ptr, ptr %55, align 8
  %1019 = getelementptr inbounds float, ptr %1018, i64 4
  store ptr %1019, ptr %55, align 8
  %1020 = load ptr, ptr %57, align 8
  %1021 = getelementptr inbounds float, ptr %1020, i64 4
  store ptr %1021, ptr %57, align 8
  %1022 = load ptr, ptr %56, align 8
  %1023 = getelementptr inbounds float, ptr %1022, i64 -4
  store ptr %1023, ptr %56, align 8
  %1024 = load ptr, ptr %58, align 8
  %1025 = getelementptr inbounds float, ptr %1024, i64 -4
  store ptr %1025, ptr %58, align 8
  br label %833, !llvm.loop !145

1026:                                             ; preds = %833
  %1027 = load i32, ptr %14, align 4
  %1028 = load ptr, ptr %7, align 8
  %1029 = getelementptr inbounds %struct.stb_vorbis, ptr %1028, i32 0, i32 21
  store i32 %1027, ptr %1029, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bit_reverse(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = and i32 %3, -1431655766
  %5 = lshr i32 %4, 1
  %6 = load i32, ptr %2, align 4
  %7 = and i32 %6, 1431655765
  %8 = shl i32 %7, 1
  %9 = or i32 %5, %8
  store i32 %9, ptr %2, align 4
  %10 = load i32, ptr %2, align 4
  %11 = and i32 %10, -858993460
  %12 = lshr i32 %11, 2
  %13 = load i32, ptr %2, align 4
  %14 = and i32 %13, 858993459
  %15 = shl i32 %14, 2
  %16 = or i32 %12, %15
  store i32 %16, ptr %2, align 4
  %17 = load i32, ptr %2, align 4
  %18 = and i32 %17, -252645136
  %19 = lshr i32 %18, 4
  %20 = load i32, ptr %2, align 4
  %21 = and i32 %20, 252645135
  %22 = shl i32 %21, 4
  %23 = or i32 %19, %22
  store i32 %23, ptr %2, align 4
  %24 = load i32, ptr %2, align 4
  %25 = and i32 %24, -16711936
  %26 = lshr i32 %25, 8
  %27 = load i32, ptr %2, align 4
  %28 = and i32 %27, 16711935
  %29 = shl i32 %28, 8
  %30 = or i32 %26, %29
  store i32 %30, ptr %2, align 4
  %31 = load i32, ptr %2, align 4
  %32 = lshr i32 %31, 16
  %33 = load i32, ptr %2, align 4
  %34 = shl i32 %33, 16
  %35 = or i32 %32, %34
  ret i32 %35
}

declare dso_local i32 @abs(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @make_block_array(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %10 = load ptr, ptr %4, align 8
  store ptr %10, ptr %8, align 8
  %11 = load ptr, ptr %8, align 8
  %12 = load i32, ptr %5, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds ptr, ptr %11, i64 %13
  store ptr %14, ptr %9, align 8
  store i32 0, ptr %7, align 4
  br label %15

15:                                               ; preds = %29, %3
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %5, align 4
  %18 = icmp slt i32 %16, %17
  br i1 %18, label %19, label %32

19:                                               ; preds = %15
  %20 = load ptr, ptr %9, align 8
  %21 = load ptr, ptr %8, align 8
  %22 = load i32, ptr %7, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds ptr, ptr %21, i64 %23
  store ptr %20, ptr %24, align 8
  %25 = load i32, ptr %6, align 4
  %26 = load ptr, ptr %9, align 8
  %27 = sext i32 %25 to i64
  %28 = getelementptr inbounds i8, ptr %26, i64 %27
  store ptr %28, ptr %9, align 8
  br label %29

29:                                               ; preds = %19
  %30 = load i32, ptr %7, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, ptr %7, align 4
  br label %15, !llvm.loop !146

32:                                               ; preds = %15
  %33 = load ptr, ptr %8, align 8
  ret ptr %33
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @setup_temp_malloc(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %6 = load i32, ptr %5, align 4
  %7 = icmp sle i32 %6, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %5, align 4
  %10 = icmp sgt i32 %9, 2147483640
  br i1 %10, label %11, label %12

11:                                               ; preds = %8, %2
  store ptr null, ptr %3, align 8
  br label %63

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4
  %14 = add nsw i32 %13, 7
  %15 = and i32 %14, -8
  store i32 %15, ptr %5, align 4
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds %struct.stb_vorbis, ptr %16, i32 0, i32 19
  %18 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18, align 8
  %20 = icmp ne ptr %19, null
  br i1 %20, label %21, label %53

21:                                               ; preds = %12
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 21
  %24 = load i32, ptr %23, align 4
  %25 = load i32, ptr %5, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %37, label %27

27:                                               ; preds = %21
  %28 = load ptr, ptr %4, align 8
  %29 = getelementptr inbounds %struct.stb_vorbis, ptr %28, i32 0, i32 21
  %30 = load i32, ptr %29, align 4
  %31 = load i32, ptr %5, align 4
  %32 = sub nsw i32 %30, %31
  %33 = load ptr, ptr %4, align 8
  %34 = getelementptr inbounds %struct.stb_vorbis, ptr %33, i32 0, i32 20
  %35 = load i32, ptr %34, align 8
  %36 = icmp slt i32 %32, %35
  br i1 %36, label %37, label %38

37:                                               ; preds = %27, %21
  store ptr null, ptr %3, align 8
  br label %63

38:                                               ; preds = %27
  %39 = load i32, ptr %5, align 4
  %40 = load ptr, ptr %4, align 8
  %41 = getelementptr inbounds %struct.stb_vorbis, ptr %40, i32 0, i32 21
  %42 = load i32, ptr %41, align 4
  %43 = sub nsw i32 %42, %39
  store i32 %43, ptr %41, align 4
  %44 = load ptr, ptr %4, align 8
  %45 = getelementptr inbounds %struct.stb_vorbis, ptr %44, i32 0, i32 19
  %46 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %45, i32 0, i32 0
  %47 = load ptr, ptr %46, align 8
  %48 = load ptr, ptr %4, align 8
  %49 = getelementptr inbounds %struct.stb_vorbis, ptr %48, i32 0, i32 21
  %50 = load i32, ptr %49, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i8, ptr %47, i64 %51
  store ptr %52, ptr %3, align 8
  br label %63

53:                                               ; preds = %12
  %54 = load i32, ptr %5, align 4
  %55 = icmp ne i32 %54, 0
  br i1 %55, label %56, label %60

56:                                               ; preds = %53
  %57 = load i32, ptr %5, align 4
  %58 = sext i32 %57 to i64
  %59 = call ptr @malloc(i64 noundef %58) #4
  br label %61

60:                                               ; preds = %53
  br label %61

61:                                               ; preds = %60, %56
  %62 = phi ptr [ %59, %56 ], [ null, %60 ]
  store ptr %62, ptr %3, align 8
  br label %63

63:                                               ; preds = %61, %38, %37, %11
  %64 = load ptr, ptr %3, align 8
  ret ptr %64
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @codebook_decode_deinterleave_repeat(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7) #0 {
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca float, align 4
  %24 = alloca i32, align 4
  %25 = alloca float, align 4
  %26 = alloca float, align 4
  store ptr %0, ptr %10, align 8
  store ptr %1, ptr %11, align 8
  store ptr %2, ptr %12, align 8
  store i32 %3, ptr %13, align 4
  store ptr %4, ptr %14, align 8
  store ptr %5, ptr %15, align 8
  store i32 %6, ptr %16, align 4
  store i32 %7, ptr %17, align 4
  %27 = load ptr, ptr %14, align 8
  %28 = load i32, ptr %27, align 4
  store i32 %28, ptr %18, align 4
  %29 = load ptr, ptr %15, align 8
  %30 = load i32, ptr %29, align 4
  store i32 %30, ptr %19, align 4
  %31 = load ptr, ptr %11, align 8
  %32 = getelementptr inbounds %struct.Codebook, ptr %31, i32 0, i32 0
  %33 = load i32, ptr %32, align 8
  store i32 %33, ptr %22, align 4
  %34 = load ptr, ptr %11, align 8
  %35 = getelementptr inbounds %struct.Codebook, ptr %34, i32 0, i32 6
  %36 = load i8, ptr %35, align 1
  %37 = zext i8 %36 to i32
  %38 = icmp eq i32 %37, 0
  br i1 %38, label %39, label %42

39:                                               ; preds = %8
  %40 = load ptr, ptr %10, align 8
  %41 = call i32 @error(ptr noundef %40, i32 noundef 21) #4
  store i32 %41, ptr %9, align 4
  br label %254

42:                                               ; preds = %8
  br label %43

43:                                               ; preds = %245, %42
  %44 = load i32, ptr %17, align 4
  %45 = icmp sgt i32 %44, 0
  br i1 %45, label %46, label %249

46:                                               ; preds = %43
  store float 0.000000e+00, ptr %23, align 4
  %47 = load ptr, ptr %10, align 8
  %48 = getelementptr inbounds %struct.stb_vorbis, ptr %47, i32 0, i32 65
  %49 = load i32, ptr %48, align 8
  %50 = icmp slt i32 %49, 10
  br i1 %50, label %51, label %53

51:                                               ; preds = %46
  %52 = load ptr, ptr %10, align 8
  call void @prep_huffman(ptr noundef %52) #4
  br label %53

53:                                               ; preds = %51, %46
  %54 = load ptr, ptr %10, align 8
  %55 = getelementptr inbounds %struct.stb_vorbis, ptr %54, i32 0, i32 64
  %56 = load i32, ptr %55, align 4
  %57 = and i32 %56, 1023
  store i32 %57, ptr %21, align 4
  %58 = load ptr, ptr %11, align 8
  %59 = getelementptr inbounds %struct.Codebook, ptr %58, i32 0, i32 12
  %60 = load i32, ptr %21, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds [1024 x i16], ptr %59, i64 0, i64 %61
  %63 = load i16, ptr %62, align 2
  %64 = sext i16 %63 to i32
  store i32 %64, ptr %21, align 4
  %65 = load i32, ptr %21, align 4
  %66 = icmp sge i32 %65, 0
  br i1 %66, label %67, label %94

67:                                               ; preds = %53
  %68 = load ptr, ptr %11, align 8
  %69 = getelementptr inbounds %struct.Codebook, ptr %68, i32 0, i32 2
  %70 = load ptr, ptr %69, align 8
  %71 = load i32, ptr %21, align 4
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds i8, ptr %70, i64 %72
  %74 = load i8, ptr %73, align 1
  %75 = zext i8 %74 to i32
  store i32 %75, ptr %24, align 4
  %76 = load i32, ptr %24, align 4
  %77 = load ptr, ptr %10, align 8
  %78 = getelementptr inbounds %struct.stb_vorbis, ptr %77, i32 0, i32 64
  %79 = load i32, ptr %78, align 4
  %80 = lshr i32 %79, %76
  store i32 %80, ptr %78, align 4
  %81 = load i32, ptr %24, align 4
  %82 = load ptr, ptr %10, align 8
  %83 = getelementptr inbounds %struct.stb_vorbis, ptr %82, i32 0, i32 65
  %84 = load i32, ptr %83, align 8
  %85 = sub nsw i32 %84, %81
  store i32 %85, ptr %83, align 8
  %86 = load ptr, ptr %10, align 8
  %87 = getelementptr inbounds %struct.stb_vorbis, ptr %86, i32 0, i32 65
  %88 = load i32, ptr %87, align 8
  %89 = icmp slt i32 %88, 0
  br i1 %89, label %90, label %93

90:                                               ; preds = %67
  %91 = load ptr, ptr %10, align 8
  %92 = getelementptr inbounds %struct.stb_vorbis, ptr %91, i32 0, i32 65
  store i32 0, ptr %92, align 8
  store i32 -1, ptr %21, align 4
  br label %93

93:                                               ; preds = %90, %67
  br label %98

94:                                               ; preds = %53
  %95 = load ptr, ptr %10, align 8
  %96 = load ptr, ptr %11, align 8
  %97 = call i32 @codebook_decode_scalar_raw(ptr noundef %95, ptr noundef %96) #4
  store i32 %97, ptr %21, align 4
  br label %98

98:                                               ; preds = %94, %93
  %99 = load i32, ptr %21, align 4
  %100 = icmp slt i32 %99, 0
  br i1 %100, label %101, label %116

101:                                              ; preds = %98
  %102 = load ptr, ptr %10, align 8
  %103 = getelementptr inbounds %struct.stb_vorbis, ptr %102, i32 0, i32 59
  %104 = load i8, ptr %103, align 4
  %105 = icmp ne i8 %104, 0
  br i1 %105, label %113, label %106

106:                                              ; preds = %101
  %107 = load ptr, ptr %10, align 8
  %108 = getelementptr inbounds %struct.stb_vorbis, ptr %107, i32 0, i32 62
  %109 = load i32, ptr %108, align 4
  %110 = icmp ne i32 %109, 0
  br i1 %110, label %111, label %112

111:                                              ; preds = %106
  store i32 0, ptr %9, align 4
  br label %254

112:                                              ; preds = %106
  br label %113

113:                                              ; preds = %112, %101
  %114 = load ptr, ptr %10, align 8
  %115 = call i32 @error(ptr noundef %114, i32 noundef 21) #4
  store i32 %115, ptr %9, align 4
  br label %254

116:                                              ; preds = %98
  %117 = load i32, ptr %18, align 4
  %118 = load i32, ptr %19, align 4
  %119 = load i32, ptr %13, align 4
  %120 = mul nsw i32 %118, %119
  %121 = add nsw i32 %117, %120
  %122 = load i32, ptr %22, align 4
  %123 = add nsw i32 %121, %122
  %124 = load i32, ptr %16, align 4
  %125 = load i32, ptr %13, align 4
  %126 = mul nsw i32 %124, %125
  %127 = icmp sgt i32 %123, %126
  br i1 %127, label %128, label %138

128:                                              ; preds = %116
  %129 = load i32, ptr %16, align 4
  %130 = load i32, ptr %13, align 4
  %131 = mul nsw i32 %129, %130
  %132 = load i32, ptr %19, align 4
  %133 = load i32, ptr %13, align 4
  %134 = mul nsw i32 %132, %133
  %135 = sub nsw i32 %131, %134
  %136 = load i32, ptr %18, align 4
  %137 = sub nsw i32 %135, %136
  store i32 %137, ptr %22, align 4
  br label %138

138:                                              ; preds = %128, %116
  %139 = load ptr, ptr %11, align 8
  %140 = getelementptr inbounds %struct.Codebook, ptr %139, i32 0, i32 0
  %141 = load i32, ptr %140, align 8
  %142 = load i32, ptr %21, align 4
  %143 = mul nsw i32 %142, %141
  store i32 %143, ptr %21, align 4
  %144 = load ptr, ptr %11, align 8
  %145 = getelementptr inbounds %struct.Codebook, ptr %144, i32 0, i32 7
  %146 = load i8, ptr %145, align 2
  %147 = icmp ne i8 %146, 0
  br i1 %147, label %148, label %197

148:                                              ; preds = %138
  store i32 0, ptr %20, align 4
  br label %149

149:                                              ; preds = %193, %148
  %150 = load i32, ptr %20, align 4
  %151 = load i32, ptr %22, align 4
  %152 = icmp slt i32 %150, %151
  br i1 %152, label %153, label %196

153:                                              ; preds = %149
  %154 = load ptr, ptr %11, align 8
  %155 = getelementptr inbounds %struct.Codebook, ptr %154, i32 0, i32 10
  %156 = load ptr, ptr %155, align 8
  %157 = load i32, ptr %21, align 4
  %158 = load i32, ptr %20, align 4
  %159 = add nsw i32 %157, %158
  %160 = sext i32 %159 to i64
  %161 = getelementptr inbounds float, ptr %156, i64 %160
  %162 = load float, ptr %161, align 4
  %163 = load float, ptr %23, align 4
  %164 = fadd float %162, %163
  store float %164, ptr %25, align 4
  %165 = load ptr, ptr %12, align 8
  %166 = load i32, ptr %18, align 4
  %167 = sext i32 %166 to i64
  %168 = getelementptr inbounds ptr, ptr %165, i64 %167
  %169 = load ptr, ptr %168, align 8
  %170 = icmp ne ptr %169, null
  br i1 %170, label %171, label %183

171:                                              ; preds = %153
  %172 = load float, ptr %25, align 4
  %173 = load ptr, ptr %12, align 8
  %174 = load i32, ptr %18, align 4
  %175 = sext i32 %174 to i64
  %176 = getelementptr inbounds ptr, ptr %173, i64 %175
  %177 = load ptr, ptr %176, align 8
  %178 = load i32, ptr %19, align 4
  %179 = sext i32 %178 to i64
  %180 = getelementptr inbounds float, ptr %177, i64 %179
  %181 = load float, ptr %180, align 4
  %182 = fadd float %181, %172
  store float %182, ptr %180, align 4
  br label %183

183:                                              ; preds = %171, %153
  %184 = load i32, ptr %18, align 4
  %185 = add nsw i32 %184, 1
  store i32 %185, ptr %18, align 4
  %186 = load i32, ptr %13, align 4
  %187 = icmp eq i32 %185, %186
  br i1 %187, label %188, label %191

188:                                              ; preds = %183
  store i32 0, ptr %18, align 4
  %189 = load i32, ptr %19, align 4
  %190 = add nsw i32 %189, 1
  store i32 %190, ptr %19, align 4
  br label %191

191:                                              ; preds = %188, %183
  %192 = load float, ptr %25, align 4
  store float %192, ptr %23, align 4
  br label %193

193:                                              ; preds = %191
  %194 = load i32, ptr %20, align 4
  %195 = add nsw i32 %194, 1
  store i32 %195, ptr %20, align 4
  br label %149, !llvm.loop !147

196:                                              ; preds = %149
  br label %245

197:                                              ; preds = %138
  store i32 0, ptr %20, align 4
  br label %198

198:                                              ; preds = %241, %197
  %199 = load i32, ptr %20, align 4
  %200 = load i32, ptr %22, align 4
  %201 = icmp slt i32 %199, %200
  br i1 %201, label %202, label %244

202:                                              ; preds = %198
  %203 = load ptr, ptr %11, align 8
  %204 = getelementptr inbounds %struct.Codebook, ptr %203, i32 0, i32 10
  %205 = load ptr, ptr %204, align 8
  %206 = load i32, ptr %21, align 4
  %207 = load i32, ptr %20, align 4
  %208 = add nsw i32 %206, %207
  %209 = sext i32 %208 to i64
  %210 = getelementptr inbounds float, ptr %205, i64 %209
  %211 = load float, ptr %210, align 4
  %212 = load float, ptr %23, align 4
  %213 = fadd float %211, %212
  store float %213, ptr %26, align 4
  %214 = load ptr, ptr %12, align 8
  %215 = load i32, ptr %18, align 4
  %216 = sext i32 %215 to i64
  %217 = getelementptr inbounds ptr, ptr %214, i64 %216
  %218 = load ptr, ptr %217, align 8
  %219 = icmp ne ptr %218, null
  br i1 %219, label %220, label %232

220:                                              ; preds = %202
  %221 = load float, ptr %26, align 4
  %222 = load ptr, ptr %12, align 8
  %223 = load i32, ptr %18, align 4
  %224 = sext i32 %223 to i64
  %225 = getelementptr inbounds ptr, ptr %222, i64 %224
  %226 = load ptr, ptr %225, align 8
  %227 = load i32, ptr %19, align 4
  %228 = sext i32 %227 to i64
  %229 = getelementptr inbounds float, ptr %226, i64 %228
  %230 = load float, ptr %229, align 4
  %231 = fadd float %230, %221
  store float %231, ptr %229, align 4
  br label %232

232:                                              ; preds = %220, %202
  %233 = load i32, ptr %18, align 4
  %234 = add nsw i32 %233, 1
  store i32 %234, ptr %18, align 4
  %235 = load i32, ptr %13, align 4
  %236 = icmp eq i32 %234, %235
  br i1 %236, label %237, label %240

237:                                              ; preds = %232
  store i32 0, ptr %18, align 4
  %238 = load i32, ptr %19, align 4
  %239 = add nsw i32 %238, 1
  store i32 %239, ptr %19, align 4
  br label %240

240:                                              ; preds = %237, %232
  br label %241

241:                                              ; preds = %240
  %242 = load i32, ptr %20, align 4
  %243 = add nsw i32 %242, 1
  store i32 %243, ptr %20, align 4
  br label %198, !llvm.loop !148

244:                                              ; preds = %198
  br label %245

245:                                              ; preds = %244, %196
  %246 = load i32, ptr %22, align 4
  %247 = load i32, ptr %17, align 4
  %248 = sub nsw i32 %247, %246
  store i32 %248, ptr %17, align 4
  br label %43, !llvm.loop !149

249:                                              ; preds = %43
  %250 = load i32, ptr %18, align 4
  %251 = load ptr, ptr %14, align 8
  store i32 %250, ptr %251, align 4
  %252 = load i32, ptr %19, align 4
  %253 = load ptr, ptr %15, align 8
  store i32 %252, ptr %253, align 4
  store i32 1, ptr %9, align 4
  br label %254

254:                                              ; preds = %249, %113, %111, %39
  %255 = load i32, ptr %9, align 4
  ret i32 %255
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @residue_decode(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store ptr %2, ptr %10, align 8
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  %16 = load i32, ptr %13, align 4
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %18, label %52

18:                                               ; preds = %6
  %19 = load i32, ptr %12, align 4
  %20 = load ptr, ptr %9, align 8
  %21 = getelementptr inbounds %struct.Codebook, ptr %20, i32 0, i32 0
  %22 = load i32, ptr %21, align 8
  %23 = sdiv i32 %19, %22
  store i32 %23, ptr %15, align 4
  store i32 0, ptr %14, align 4
  br label %24

24:                                               ; preds = %48, %18
  %25 = load i32, ptr %14, align 4
  %26 = load i32, ptr %15, align 4
  %27 = icmp slt i32 %25, %26
  br i1 %27, label %28, label %51

28:                                               ; preds = %24
  %29 = load ptr, ptr %8, align 8
  %30 = load ptr, ptr %9, align 8
  %31 = load ptr, ptr %10, align 8
  %32 = load i32, ptr %11, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds float, ptr %31, i64 %33
  %35 = load i32, ptr %14, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds float, ptr %34, i64 %36
  %38 = load i32, ptr %12, align 4
  %39 = load i32, ptr %11, align 4
  %40 = sub nsw i32 %38, %39
  %41 = load i32, ptr %14, align 4
  %42 = sub nsw i32 %40, %41
  %43 = load i32, ptr %15, align 4
  %44 = call i32 @codebook_decode_step(ptr noundef %29, ptr noundef %30, ptr noundef %37, i32 noundef %42, i32 noundef %43) #4
  %45 = icmp ne i32 %44, 0
  br i1 %45, label %47, label %46

46:                                               ; preds = %28
  store i32 0, ptr %7, align 4
  br label %83

47:                                               ; preds = %28
  br label %48

48:                                               ; preds = %47
  %49 = load i32, ptr %14, align 4
  %50 = add nsw i32 %49, 1
  store i32 %50, ptr %14, align 4
  br label %24, !llvm.loop !150

51:                                               ; preds = %24
  br label %82

52:                                               ; preds = %6
  store i32 0, ptr %14, align 4
  br label %53

53:                                               ; preds = %70, %52
  %54 = load i32, ptr %14, align 4
  %55 = load i32, ptr %12, align 4
  %56 = icmp slt i32 %54, %55
  br i1 %56, label %57, label %81

57:                                               ; preds = %53
  %58 = load ptr, ptr %8, align 8
  %59 = load ptr, ptr %9, align 8
  %60 = load ptr, ptr %10, align 8
  %61 = load i32, ptr %11, align 4
  %62 = sext i32 %61 to i64
  %63 = getelementptr inbounds float, ptr %60, i64 %62
  %64 = load i32, ptr %12, align 4
  %65 = load i32, ptr %14, align 4
  %66 = sub nsw i32 %64, %65
  %67 = call i32 @codebook_decode(ptr noundef %58, ptr noundef %59, ptr noundef %63, i32 noundef %66) #4
  %68 = icmp ne i32 %67, 0
  br i1 %68, label %70, label %69

69:                                               ; preds = %57
  store i32 0, ptr %7, align 4
  br label %83

70:                                               ; preds = %57
  %71 = load ptr, ptr %9, align 8
  %72 = getelementptr inbounds %struct.Codebook, ptr %71, i32 0, i32 0
  %73 = load i32, ptr %72, align 8
  %74 = load i32, ptr %14, align 4
  %75 = add nsw i32 %74, %73
  store i32 %75, ptr %14, align 4
  %76 = load ptr, ptr %9, align 8
  %77 = getelementptr inbounds %struct.Codebook, ptr %76, i32 0, i32 0
  %78 = load i32, ptr %77, align 8
  %79 = load i32, ptr %11, align 4
  %80 = add nsw i32 %79, %78
  store i32 %80, ptr %11, align 4
  br label %53, !llvm.loop !151

81:                                               ; preds = %53
  br label %82

82:                                               ; preds = %81, %51
  store i32 1, ptr %7, align 4
  br label %83

83:                                               ; preds = %82, %69, %46
  %84 = load i32, ptr %7, align 4
  ret i32 %84
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @codebook_decode_step(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store ptr %2, ptr %9, align 8
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  %16 = load ptr, ptr %7, align 8
  %17 = load ptr, ptr %8, align 8
  %18 = call i32 @codebook_decode_start(ptr noundef %16, ptr noundef %17) #4
  store i32 %18, ptr %13, align 4
  store float 0.000000e+00, ptr %14, align 4
  %19 = load i32, ptr %13, align 4
  %20 = icmp slt i32 %19, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %5
  store i32 0, ptr %6, align 4
  br label %74

22:                                               ; preds = %5
  %23 = load i32, ptr %10, align 4
  %24 = load ptr, ptr %8, align 8
  %25 = getelementptr inbounds %struct.Codebook, ptr %24, i32 0, i32 0
  %26 = load i32, ptr %25, align 8
  %27 = icmp sgt i32 %23, %26
  br i1 %27, label %28, label %32

28:                                               ; preds = %22
  %29 = load ptr, ptr %8, align 8
  %30 = getelementptr inbounds %struct.Codebook, ptr %29, i32 0, i32 0
  %31 = load i32, ptr %30, align 8
  store i32 %31, ptr %10, align 4
  br label %32

32:                                               ; preds = %28, %22
  %33 = load ptr, ptr %8, align 8
  %34 = getelementptr inbounds %struct.Codebook, ptr %33, i32 0, i32 0
  %35 = load i32, ptr %34, align 8
  %36 = load i32, ptr %13, align 4
  %37 = mul nsw i32 %36, %35
  store i32 %37, ptr %13, align 4
  store i32 0, ptr %12, align 4
  br label %38

38:                                               ; preds = %70, %32
  %39 = load i32, ptr %12, align 4
  %40 = load i32, ptr %10, align 4
  %41 = icmp slt i32 %39, %40
  br i1 %41, label %42, label %73

42:                                               ; preds = %38
  %43 = load ptr, ptr %8, align 8
  %44 = getelementptr inbounds %struct.Codebook, ptr %43, i32 0, i32 10
  %45 = load ptr, ptr %44, align 8
  %46 = load i32, ptr %13, align 4
  %47 = load i32, ptr %12, align 4
  %48 = add nsw i32 %46, %47
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds float, ptr %45, i64 %49
  %51 = load float, ptr %50, align 4
  %52 = load float, ptr %14, align 4
  %53 = fadd float %51, %52
  store float %53, ptr %15, align 4
  %54 = load float, ptr %15, align 4
  %55 = load ptr, ptr %9, align 8
  %56 = load i32, ptr %12, align 4
  %57 = load i32, ptr %11, align 4
  %58 = mul nsw i32 %56, %57
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds float, ptr %55, i64 %59
  %61 = load float, ptr %60, align 4
  %62 = fadd float %61, %54
  store float %62, ptr %60, align 4
  %63 = load ptr, ptr %8, align 8
  %64 = getelementptr inbounds %struct.Codebook, ptr %63, i32 0, i32 7
  %65 = load i8, ptr %64, align 2
  %66 = icmp ne i8 %65, 0
  br i1 %66, label %67, label %69

67:                                               ; preds = %42
  %68 = load float, ptr %15, align 4
  store float %68, ptr %14, align 4
  br label %69

69:                                               ; preds = %67, %42
  br label %70

70:                                               ; preds = %69
  %71 = load i32, ptr %12, align 4
  %72 = add nsw i32 %71, 1
  store i32 %72, ptr %12, align 4
  br label %38, !llvm.loop !152

73:                                               ; preds = %38
  store i32 1, ptr %6, align 4
  br label %74

74:                                               ; preds = %73, %21
  %75 = load i32, ptr %6, align 4
  ret i32 %75
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @codebook_decode(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  %15 = load ptr, ptr %6, align 8
  %16 = load ptr, ptr %7, align 8
  %17 = call i32 @codebook_decode_start(ptr noundef %15, ptr noundef %16) #4
  store i32 %17, ptr %11, align 4
  %18 = load i32, ptr %11, align 4
  %19 = icmp slt i32 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %4
  store i32 0, ptr %5, align 4
  br label %102

21:                                               ; preds = %4
  %22 = load i32, ptr %9, align 4
  %23 = load ptr, ptr %7, align 8
  %24 = getelementptr inbounds %struct.Codebook, ptr %23, i32 0, i32 0
  %25 = load i32, ptr %24, align 8
  %26 = icmp sgt i32 %22, %25
  br i1 %26, label %27, label %31

27:                                               ; preds = %21
  %28 = load ptr, ptr %7, align 8
  %29 = getelementptr inbounds %struct.Codebook, ptr %28, i32 0, i32 0
  %30 = load i32, ptr %29, align 8
  store i32 %30, ptr %9, align 4
  br label %31

31:                                               ; preds = %27, %21
  %32 = load ptr, ptr %7, align 8
  %33 = getelementptr inbounds %struct.Codebook, ptr %32, i32 0, i32 0
  %34 = load i32, ptr %33, align 8
  %35 = load i32, ptr %11, align 4
  %36 = mul nsw i32 %35, %34
  store i32 %36, ptr %11, align 4
  %37 = load ptr, ptr %7, align 8
  %38 = getelementptr inbounds %struct.Codebook, ptr %37, i32 0, i32 7
  %39 = load i8, ptr %38, align 2
  %40 = icmp ne i8 %39, 0
  br i1 %40, label %41, label %74

41:                                               ; preds = %31
  store float 0.000000e+00, ptr %12, align 4
  store i32 0, ptr %10, align 4
  br label %42

42:                                               ; preds = %70, %41
  %43 = load i32, ptr %10, align 4
  %44 = load i32, ptr %9, align 4
  %45 = icmp slt i32 %43, %44
  br i1 %45, label %46, label %73

46:                                               ; preds = %42
  %47 = load ptr, ptr %7, align 8
  %48 = getelementptr inbounds %struct.Codebook, ptr %47, i32 0, i32 10
  %49 = load ptr, ptr %48, align 8
  %50 = load i32, ptr %11, align 4
  %51 = load i32, ptr %10, align 4
  %52 = add nsw i32 %50, %51
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds float, ptr %49, i64 %53
  %55 = load float, ptr %54, align 4
  %56 = load float, ptr %12, align 4
  %57 = fadd float %55, %56
  store float %57, ptr %13, align 4
  %58 = load float, ptr %13, align 4
  %59 = load ptr, ptr %8, align 8
  %60 = load i32, ptr %10, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds float, ptr %59, i64 %61
  %63 = load float, ptr %62, align 4
  %64 = fadd float %63, %58
  store float %64, ptr %62, align 4
  %65 = load float, ptr %13, align 4
  %66 = load ptr, ptr %7, align 8
  %67 = getelementptr inbounds %struct.Codebook, ptr %66, i32 0, i32 3
  %68 = load float, ptr %67, align 8
  %69 = fadd float %65, %68
  store float %69, ptr %12, align 4
  br label %70

70:                                               ; preds = %46
  %71 = load i32, ptr %10, align 4
  %72 = add nsw i32 %71, 1
  store i32 %72, ptr %10, align 4
  br label %42, !llvm.loop !153

73:                                               ; preds = %42
  br label %101

74:                                               ; preds = %31
  store float 0.000000e+00, ptr %14, align 4
  store i32 0, ptr %10, align 4
  br label %75

75:                                               ; preds = %97, %74
  %76 = load i32, ptr %10, align 4
  %77 = load i32, ptr %9, align 4
  %78 = icmp slt i32 %76, %77
  br i1 %78, label %79, label %100

79:                                               ; preds = %75
  %80 = load ptr, ptr %7, align 8
  %81 = getelementptr inbounds %struct.Codebook, ptr %80, i32 0, i32 10
  %82 = load ptr, ptr %81, align 8
  %83 = load i32, ptr %11, align 4
  %84 = load i32, ptr %10, align 4
  %85 = add nsw i32 %83, %84
  %86 = sext i32 %85 to i64
  %87 = getelementptr inbounds float, ptr %82, i64 %86
  %88 = load float, ptr %87, align 4
  %89 = load float, ptr %14, align 4
  %90 = fadd float %88, %89
  %91 = load ptr, ptr %8, align 8
  %92 = load i32, ptr %10, align 4
  %93 = sext i32 %92 to i64
  %94 = getelementptr inbounds float, ptr %91, i64 %93
  %95 = load float, ptr %94, align 4
  %96 = fadd float %95, %90
  store float %96, ptr %94, align 4
  br label %97

97:                                               ; preds = %79
  %98 = load i32, ptr %10, align 4
  %99 = add nsw i32 %98, 1
  store i32 %99, ptr %10, align 4
  br label %75, !llvm.loop !154

100:                                              ; preds = %75
  br label %101

101:                                              ; preds = %100, %73
  store i32 1, ptr %5, align 4
  br label %102

102:                                              ; preds = %101, %20
  %103 = load i32, ptr %5, align 4
  ret i32 %103
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @codebook_decode_start(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 -1, ptr %6, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds %struct.Codebook, ptr %8, i32 0, i32 6
  %10 = load i8, ptr %9, align 1
  %11 = zext i8 %10 to i32
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %16

13:                                               ; preds = %2
  %14 = load ptr, ptr %4, align 8
  %15 = call i32 @error(ptr noundef %14, i32 noundef 21) #4
  br label %94

16:                                               ; preds = %2
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds %struct.stb_vorbis, ptr %17, i32 0, i32 65
  %19 = load i32, ptr %18, align 8
  %20 = icmp slt i32 %19, 10
  br i1 %20, label %21, label %23

21:                                               ; preds = %16
  %22 = load ptr, ptr %4, align 8
  call void @prep_huffman(ptr noundef %22) #4
  br label %23

23:                                               ; preds = %21, %16
  %24 = load ptr, ptr %4, align 8
  %25 = getelementptr inbounds %struct.stb_vorbis, ptr %24, i32 0, i32 64
  %26 = load i32, ptr %25, align 4
  %27 = and i32 %26, 1023
  store i32 %27, ptr %6, align 4
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds %struct.Codebook, ptr %28, i32 0, i32 12
  %30 = load i32, ptr %6, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds [1024 x i16], ptr %29, i64 0, i64 %31
  %33 = load i16, ptr %32, align 2
  %34 = sext i16 %33 to i32
  store i32 %34, ptr %6, align 4
  %35 = load i32, ptr %6, align 4
  %36 = icmp sge i32 %35, 0
  br i1 %36, label %37, label %64

37:                                               ; preds = %23
  %38 = load ptr, ptr %5, align 8
  %39 = getelementptr inbounds %struct.Codebook, ptr %38, i32 0, i32 2
  %40 = load ptr, ptr %39, align 8
  %41 = load i32, ptr %6, align 4
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds i8, ptr %40, i64 %42
  %44 = load i8, ptr %43, align 1
  %45 = zext i8 %44 to i32
  store i32 %45, ptr %7, align 4
  %46 = load i32, ptr %7, align 4
  %47 = load ptr, ptr %4, align 8
  %48 = getelementptr inbounds %struct.stb_vorbis, ptr %47, i32 0, i32 64
  %49 = load i32, ptr %48, align 4
  %50 = lshr i32 %49, %46
  store i32 %50, ptr %48, align 4
  %51 = load i32, ptr %7, align 4
  %52 = load ptr, ptr %4, align 8
  %53 = getelementptr inbounds %struct.stb_vorbis, ptr %52, i32 0, i32 65
  %54 = load i32, ptr %53, align 8
  %55 = sub nsw i32 %54, %51
  store i32 %55, ptr %53, align 8
  %56 = load ptr, ptr %4, align 8
  %57 = getelementptr inbounds %struct.stb_vorbis, ptr %56, i32 0, i32 65
  %58 = load i32, ptr %57, align 8
  %59 = icmp slt i32 %58, 0
  br i1 %59, label %60, label %63

60:                                               ; preds = %37
  %61 = load ptr, ptr %4, align 8
  %62 = getelementptr inbounds %struct.stb_vorbis, ptr %61, i32 0, i32 65
  store i32 0, ptr %62, align 8
  store i32 -1, ptr %6, align 4
  br label %63

63:                                               ; preds = %60, %37
  br label %68

64:                                               ; preds = %23
  %65 = load ptr, ptr %4, align 8
  %66 = load ptr, ptr %5, align 8
  %67 = call i32 @codebook_decode_scalar_raw(ptr noundef %65, ptr noundef %66) #4
  store i32 %67, ptr %6, align 4
  br label %68

68:                                               ; preds = %64, %63
  %69 = load ptr, ptr %5, align 8
  %70 = getelementptr inbounds %struct.Codebook, ptr %69, i32 0, i32 8
  %71 = load i8, ptr %70, align 1
  %72 = icmp ne i8 %71, 0
  br i1 %72, label %73, label %74

73:                                               ; preds = %68
  br label %74

74:                                               ; preds = %73, %68
  %75 = load i32, ptr %6, align 4
  %76 = icmp slt i32 %75, 0
  br i1 %76, label %77, label %93

77:                                               ; preds = %74
  %78 = load ptr, ptr %4, align 8
  %79 = getelementptr inbounds %struct.stb_vorbis, ptr %78, i32 0, i32 59
  %80 = load i8, ptr %79, align 4
  %81 = icmp ne i8 %80, 0
  br i1 %81, label %90, label %82

82:                                               ; preds = %77
  %83 = load ptr, ptr %4, align 8
  %84 = getelementptr inbounds %struct.stb_vorbis, ptr %83, i32 0, i32 62
  %85 = load i32, ptr %84, align 4
  %86 = icmp ne i32 %85, 0
  br i1 %86, label %87, label %89

87:                                               ; preds = %82
  %88 = load i32, ptr %6, align 4
  store i32 %88, ptr %3, align 4
  br label %96

89:                                               ; preds = %82
  br label %90

90:                                               ; preds = %89, %77
  %91 = load ptr, ptr %4, align 8
  %92 = call i32 @error(ptr noundef %91, i32 noundef 21) #4
  br label %93

93:                                               ; preds = %90, %74
  br label %94

94:                                               ; preds = %93, %13
  %95 = load i32, ptr %6, align 4
  store i32 %95, ptr %3, align 4
  br label %96

96:                                               ; preds = %94, %87
  %97 = load i32, ptr %3, align 4
  ret i32 %97
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @draw_line(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca ptr, align 8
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
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store i32 %5, ptr %12, align 4
  %21 = load i32, ptr %11, align 4
  %22 = load i32, ptr %9, align 4
  %23 = sub nsw i32 %21, %22
  store i32 %23, ptr %13, align 4
  %24 = load i32, ptr %10, align 4
  %25 = load i32, ptr %8, align 4
  %26 = sub nsw i32 %24, %25
  store i32 %26, ptr %14, align 4
  %27 = load i32, ptr %13, align 4
  %28 = call i32 @abs(i32 noundef %27) #4
  store i32 %28, ptr %15, align 4
  %29 = load i32, ptr %8, align 4
  store i32 %29, ptr %17, align 4
  %30 = load i32, ptr %9, align 4
  store i32 %30, ptr %18, align 4
  store i32 0, ptr %19, align 4
  %31 = load i32, ptr %13, align 4
  %32 = load i32, ptr %14, align 4
  %33 = sdiv i32 %31, %32
  store i32 %33, ptr %16, align 4
  %34 = load i32, ptr %16, align 4
  %35 = load i32, ptr %13, align 4
  %36 = icmp slt i32 %35, 0
  %37 = zext i1 %36 to i64
  %38 = select i1 %36, i32 -1, i32 1
  %39 = add nsw i32 %34, %38
  store i32 %39, ptr %20, align 4
  %40 = load i32, ptr %16, align 4
  %41 = call i32 @abs(i32 noundef %40) #4
  %42 = load i32, ptr %14, align 4
  %43 = mul nsw i32 %41, %42
  %44 = load i32, ptr %15, align 4
  %45 = sub nsw i32 %44, %43
  store i32 %45, ptr %15, align 4
  %46 = load i32, ptr %10, align 4
  %47 = load i32, ptr %12, align 4
  %48 = icmp sgt i32 %46, %47
  br i1 %48, label %49, label %51

49:                                               ; preds = %6
  %50 = load i32, ptr %12, align 4
  store i32 %50, ptr %10, align 4
  br label %51

51:                                               ; preds = %49, %6
  %52 = load i32, ptr %17, align 4
  %53 = load i32, ptr %10, align 4
  %54 = icmp slt i32 %52, %53
  br i1 %54, label %55, label %107

55:                                               ; preds = %51
  %56 = load i32, ptr %18, align 4
  %57 = and i32 %56, 255
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [256 x float], ptr @inverse_db_table, i64 0, i64 %58
  %60 = load float, ptr %59, align 4
  %61 = load ptr, ptr %7, align 8
  %62 = load i32, ptr %17, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds float, ptr %61, i64 %63
  %65 = load float, ptr %64, align 4
  %66 = fmul float %65, %60
  store float %66, ptr %64, align 4
  %67 = load i32, ptr %17, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %17, align 4
  br label %69

69:                                               ; preds = %103, %55
  %70 = load i32, ptr %17, align 4
  %71 = load i32, ptr %10, align 4
  %72 = icmp slt i32 %70, %71
  br i1 %72, label %73, label %106

73:                                               ; preds = %69
  %74 = load i32, ptr %15, align 4
  %75 = load i32, ptr %19, align 4
  %76 = add nsw i32 %75, %74
  store i32 %76, ptr %19, align 4
  %77 = load i32, ptr %19, align 4
  %78 = load i32, ptr %14, align 4
  %79 = icmp sge i32 %77, %78
  br i1 %79, label %80, label %87

80:                                               ; preds = %73
  %81 = load i32, ptr %14, align 4
  %82 = load i32, ptr %19, align 4
  %83 = sub nsw i32 %82, %81
  store i32 %83, ptr %19, align 4
  %84 = load i32, ptr %20, align 4
  %85 = load i32, ptr %18, align 4
  %86 = add nsw i32 %85, %84
  store i32 %86, ptr %18, align 4
  br label %91

87:                                               ; preds = %73
  %88 = load i32, ptr %16, align 4
  %89 = load i32, ptr %18, align 4
  %90 = add nsw i32 %89, %88
  store i32 %90, ptr %18, align 4
  br label %91

91:                                               ; preds = %87, %80
  %92 = load i32, ptr %18, align 4
  %93 = and i32 %92, 255
  %94 = sext i32 %93 to i64
  %95 = getelementptr inbounds [256 x float], ptr @inverse_db_table, i64 0, i64 %94
  %96 = load float, ptr %95, align 4
  %97 = load ptr, ptr %7, align 8
  %98 = load i32, ptr %17, align 4
  %99 = sext i32 %98 to i64
  %100 = getelementptr inbounds float, ptr %97, i64 %99
  %101 = load float, ptr %100, align 4
  %102 = fmul float %101, %96
  store float %102, ptr %100, align 4
  br label %103

103:                                              ; preds = %91
  %104 = load i32, ptr %17, align 4
  %105 = add nsw i32 %104, 1
  store i32 %105, ptr %17, align 4
  br label %69, !llvm.loop !155

106:                                              ; preds = %69
  br label %107

107:                                              ; preds = %106, %51
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @imdct_step3_iter0_loop(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  store i32 %0, ptr %6, align 4
  store ptr %1, ptr %7, align 8
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  %16 = load ptr, ptr %7, align 8
  %17 = load i32, ptr %8, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds float, ptr %16, i64 %18
  store ptr %19, ptr %11, align 8
  %20 = load ptr, ptr %11, align 8
  %21 = load i32, ptr %9, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds float, ptr %20, i64 %22
  store ptr %23, ptr %12, align 8
  %24 = load i32, ptr %6, align 4
  %25 = ashr i32 %24, 2
  store i32 %25, ptr %13, align 4
  br label %26

26:                                               ; preds = %254, %5
  %27 = load i32, ptr %13, align 4
  %28 = icmp sgt i32 %27, 0
  br i1 %28, label %29, label %257

29:                                               ; preds = %26
  %30 = load ptr, ptr %11, align 8
  %31 = getelementptr inbounds float, ptr %30, i64 0
  %32 = load float, ptr %31, align 4
  %33 = load ptr, ptr %12, align 8
  %34 = getelementptr inbounds float, ptr %33, i64 0
  %35 = load float, ptr %34, align 4
  %36 = fsub float %32, %35
  store float %36, ptr %14, align 4
  %37 = load ptr, ptr %11, align 8
  %38 = getelementptr inbounds float, ptr %37, i64 -1
  %39 = load float, ptr %38, align 4
  %40 = load ptr, ptr %12, align 8
  %41 = getelementptr inbounds float, ptr %40, i64 -1
  %42 = load float, ptr %41, align 4
  %43 = fsub float %39, %42
  store float %43, ptr %15, align 4
  %44 = load ptr, ptr %12, align 8
  %45 = getelementptr inbounds float, ptr %44, i64 0
  %46 = load float, ptr %45, align 4
  %47 = load ptr, ptr %11, align 8
  %48 = getelementptr inbounds float, ptr %47, i64 0
  %49 = load float, ptr %48, align 4
  %50 = fadd float %49, %46
  store float %50, ptr %48, align 4
  %51 = load ptr, ptr %12, align 8
  %52 = getelementptr inbounds float, ptr %51, i64 -1
  %53 = load float, ptr %52, align 4
  %54 = load ptr, ptr %11, align 8
  %55 = getelementptr inbounds float, ptr %54, i64 -1
  %56 = load float, ptr %55, align 4
  %57 = fadd float %56, %53
  store float %57, ptr %55, align 4
  %58 = load float, ptr %14, align 4
  %59 = load ptr, ptr %10, align 8
  %60 = getelementptr inbounds float, ptr %59, i64 0
  %61 = load float, ptr %60, align 4
  %62 = load float, ptr %15, align 4
  %63 = load ptr, ptr %10, align 8
  %64 = getelementptr inbounds float, ptr %63, i64 1
  %65 = load float, ptr %64, align 4
  %66 = fmul float %62, %65
  %67 = fneg float %66
  %68 = call float @llvm.fmuladd.f32(float %58, float %61, float %67)
  %69 = load ptr, ptr %12, align 8
  %70 = getelementptr inbounds float, ptr %69, i64 0
  store float %68, ptr %70, align 4
  %71 = load float, ptr %15, align 4
  %72 = load ptr, ptr %10, align 8
  %73 = getelementptr inbounds float, ptr %72, i64 0
  %74 = load float, ptr %73, align 4
  %75 = load float, ptr %14, align 4
  %76 = load ptr, ptr %10, align 8
  %77 = getelementptr inbounds float, ptr %76, i64 1
  %78 = load float, ptr %77, align 4
  %79 = fmul float %75, %78
  %80 = call float @llvm.fmuladd.f32(float %71, float %74, float %79)
  %81 = load ptr, ptr %12, align 8
  %82 = getelementptr inbounds float, ptr %81, i64 -1
  store float %80, ptr %82, align 4
  %83 = load ptr, ptr %10, align 8
  %84 = getelementptr inbounds float, ptr %83, i64 8
  store ptr %84, ptr %10, align 8
  %85 = load ptr, ptr %11, align 8
  %86 = getelementptr inbounds float, ptr %85, i64 -2
  %87 = load float, ptr %86, align 4
  %88 = load ptr, ptr %12, align 8
  %89 = getelementptr inbounds float, ptr %88, i64 -2
  %90 = load float, ptr %89, align 4
  %91 = fsub float %87, %90
  store float %91, ptr %14, align 4
  %92 = load ptr, ptr %11, align 8
  %93 = getelementptr inbounds float, ptr %92, i64 -3
  %94 = load float, ptr %93, align 4
  %95 = load ptr, ptr %12, align 8
  %96 = getelementptr inbounds float, ptr %95, i64 -3
  %97 = load float, ptr %96, align 4
  %98 = fsub float %94, %97
  store float %98, ptr %15, align 4
  %99 = load ptr, ptr %12, align 8
  %100 = getelementptr inbounds float, ptr %99, i64 -2
  %101 = load float, ptr %100, align 4
  %102 = load ptr, ptr %11, align 8
  %103 = getelementptr inbounds float, ptr %102, i64 -2
  %104 = load float, ptr %103, align 4
  %105 = fadd float %104, %101
  store float %105, ptr %103, align 4
  %106 = load ptr, ptr %12, align 8
  %107 = getelementptr inbounds float, ptr %106, i64 -3
  %108 = load float, ptr %107, align 4
  %109 = load ptr, ptr %11, align 8
  %110 = getelementptr inbounds float, ptr %109, i64 -3
  %111 = load float, ptr %110, align 4
  %112 = fadd float %111, %108
  store float %112, ptr %110, align 4
  %113 = load float, ptr %14, align 4
  %114 = load ptr, ptr %10, align 8
  %115 = getelementptr inbounds float, ptr %114, i64 0
  %116 = load float, ptr %115, align 4
  %117 = load float, ptr %15, align 4
  %118 = load ptr, ptr %10, align 8
  %119 = getelementptr inbounds float, ptr %118, i64 1
  %120 = load float, ptr %119, align 4
  %121 = fmul float %117, %120
  %122 = fneg float %121
  %123 = call float @llvm.fmuladd.f32(float %113, float %116, float %122)
  %124 = load ptr, ptr %12, align 8
  %125 = getelementptr inbounds float, ptr %124, i64 -2
  store float %123, ptr %125, align 4
  %126 = load float, ptr %15, align 4
  %127 = load ptr, ptr %10, align 8
  %128 = getelementptr inbounds float, ptr %127, i64 0
  %129 = load float, ptr %128, align 4
  %130 = load float, ptr %14, align 4
  %131 = load ptr, ptr %10, align 8
  %132 = getelementptr inbounds float, ptr %131, i64 1
  %133 = load float, ptr %132, align 4
  %134 = fmul float %130, %133
  %135 = call float @llvm.fmuladd.f32(float %126, float %129, float %134)
  %136 = load ptr, ptr %12, align 8
  %137 = getelementptr inbounds float, ptr %136, i64 -3
  store float %135, ptr %137, align 4
  %138 = load ptr, ptr %10, align 8
  %139 = getelementptr inbounds float, ptr %138, i64 8
  store ptr %139, ptr %10, align 8
  %140 = load ptr, ptr %11, align 8
  %141 = getelementptr inbounds float, ptr %140, i64 -4
  %142 = load float, ptr %141, align 4
  %143 = load ptr, ptr %12, align 8
  %144 = getelementptr inbounds float, ptr %143, i64 -4
  %145 = load float, ptr %144, align 4
  %146 = fsub float %142, %145
  store float %146, ptr %14, align 4
  %147 = load ptr, ptr %11, align 8
  %148 = getelementptr inbounds float, ptr %147, i64 -5
  %149 = load float, ptr %148, align 4
  %150 = load ptr, ptr %12, align 8
  %151 = getelementptr inbounds float, ptr %150, i64 -5
  %152 = load float, ptr %151, align 4
  %153 = fsub float %149, %152
  store float %153, ptr %15, align 4
  %154 = load ptr, ptr %12, align 8
  %155 = getelementptr inbounds float, ptr %154, i64 -4
  %156 = load float, ptr %155, align 4
  %157 = load ptr, ptr %11, align 8
  %158 = getelementptr inbounds float, ptr %157, i64 -4
  %159 = load float, ptr %158, align 4
  %160 = fadd float %159, %156
  store float %160, ptr %158, align 4
  %161 = load ptr, ptr %12, align 8
  %162 = getelementptr inbounds float, ptr %161, i64 -5
  %163 = load float, ptr %162, align 4
  %164 = load ptr, ptr %11, align 8
  %165 = getelementptr inbounds float, ptr %164, i64 -5
  %166 = load float, ptr %165, align 4
  %167 = fadd float %166, %163
  store float %167, ptr %165, align 4
  %168 = load float, ptr %14, align 4
  %169 = load ptr, ptr %10, align 8
  %170 = getelementptr inbounds float, ptr %169, i64 0
  %171 = load float, ptr %170, align 4
  %172 = load float, ptr %15, align 4
  %173 = load ptr, ptr %10, align 8
  %174 = getelementptr inbounds float, ptr %173, i64 1
  %175 = load float, ptr %174, align 4
  %176 = fmul float %172, %175
  %177 = fneg float %176
  %178 = call float @llvm.fmuladd.f32(float %168, float %171, float %177)
  %179 = load ptr, ptr %12, align 8
  %180 = getelementptr inbounds float, ptr %179, i64 -4
  store float %178, ptr %180, align 4
  %181 = load float, ptr %15, align 4
  %182 = load ptr, ptr %10, align 8
  %183 = getelementptr inbounds float, ptr %182, i64 0
  %184 = load float, ptr %183, align 4
  %185 = load float, ptr %14, align 4
  %186 = load ptr, ptr %10, align 8
  %187 = getelementptr inbounds float, ptr %186, i64 1
  %188 = load float, ptr %187, align 4
  %189 = fmul float %185, %188
  %190 = call float @llvm.fmuladd.f32(float %181, float %184, float %189)
  %191 = load ptr, ptr %12, align 8
  %192 = getelementptr inbounds float, ptr %191, i64 -5
  store float %190, ptr %192, align 4
  %193 = load ptr, ptr %10, align 8
  %194 = getelementptr inbounds float, ptr %193, i64 8
  store ptr %194, ptr %10, align 8
  %195 = load ptr, ptr %11, align 8
  %196 = getelementptr inbounds float, ptr %195, i64 -6
  %197 = load float, ptr %196, align 4
  %198 = load ptr, ptr %12, align 8
  %199 = getelementptr inbounds float, ptr %198, i64 -6
  %200 = load float, ptr %199, align 4
  %201 = fsub float %197, %200
  store float %201, ptr %14, align 4
  %202 = load ptr, ptr %11, align 8
  %203 = getelementptr inbounds float, ptr %202, i64 -7
  %204 = load float, ptr %203, align 4
  %205 = load ptr, ptr %12, align 8
  %206 = getelementptr inbounds float, ptr %205, i64 -7
  %207 = load float, ptr %206, align 4
  %208 = fsub float %204, %207
  store float %208, ptr %15, align 4
  %209 = load ptr, ptr %12, align 8
  %210 = getelementptr inbounds float, ptr %209, i64 -6
  %211 = load float, ptr %210, align 4
  %212 = load ptr, ptr %11, align 8
  %213 = getelementptr inbounds float, ptr %212, i64 -6
  %214 = load float, ptr %213, align 4
  %215 = fadd float %214, %211
  store float %215, ptr %213, align 4
  %216 = load ptr, ptr %12, align 8
  %217 = getelementptr inbounds float, ptr %216, i64 -7
  %218 = load float, ptr %217, align 4
  %219 = load ptr, ptr %11, align 8
  %220 = getelementptr inbounds float, ptr %219, i64 -7
  %221 = load float, ptr %220, align 4
  %222 = fadd float %221, %218
  store float %222, ptr %220, align 4
  %223 = load float, ptr %14, align 4
  %224 = load ptr, ptr %10, align 8
  %225 = getelementptr inbounds float, ptr %224, i64 0
  %226 = load float, ptr %225, align 4
  %227 = load float, ptr %15, align 4
  %228 = load ptr, ptr %10, align 8
  %229 = getelementptr inbounds float, ptr %228, i64 1
  %230 = load float, ptr %229, align 4
  %231 = fmul float %227, %230
  %232 = fneg float %231
  %233 = call float @llvm.fmuladd.f32(float %223, float %226, float %232)
  %234 = load ptr, ptr %12, align 8
  %235 = getelementptr inbounds float, ptr %234, i64 -6
  store float %233, ptr %235, align 4
  %236 = load float, ptr %15, align 4
  %237 = load ptr, ptr %10, align 8
  %238 = getelementptr inbounds float, ptr %237, i64 0
  %239 = load float, ptr %238, align 4
  %240 = load float, ptr %14, align 4
  %241 = load ptr, ptr %10, align 8
  %242 = getelementptr inbounds float, ptr %241, i64 1
  %243 = load float, ptr %242, align 4
  %244 = fmul float %240, %243
  %245 = call float @llvm.fmuladd.f32(float %236, float %239, float %244)
  %246 = load ptr, ptr %12, align 8
  %247 = getelementptr inbounds float, ptr %246, i64 -7
  store float %245, ptr %247, align 4
  %248 = load ptr, ptr %10, align 8
  %249 = getelementptr inbounds float, ptr %248, i64 8
  store ptr %249, ptr %10, align 8
  %250 = load ptr, ptr %11, align 8
  %251 = getelementptr inbounds float, ptr %250, i64 -8
  store ptr %251, ptr %11, align 8
  %252 = load ptr, ptr %12, align 8
  %253 = getelementptr inbounds float, ptr %252, i64 -8
  store ptr %253, ptr %12, align 8
  br label %254

254:                                              ; preds = %29
  %255 = load i32, ptr %13, align 4
  %256 = add nsw i32 %255, -1
  store i32 %256, ptr %13, align 4
  br label %26, !llvm.loop !156

257:                                              ; preds = %26
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @imdct_step3_inner_r_loop(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i32 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  store i32 %0, ptr %7, align 4
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store ptr %4, ptr %11, align 8
  store i32 %5, ptr %12, align 4
  %18 = load ptr, ptr %8, align 8
  %19 = load i32, ptr %9, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds float, ptr %18, i64 %20
  store ptr %21, ptr %16, align 8
  %22 = load ptr, ptr %16, align 8
  %23 = load i32, ptr %10, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds float, ptr %22, i64 %24
  store ptr %25, ptr %17, align 8
  %26 = load i32, ptr %7, align 4
  %27 = ashr i32 %26, 2
  store i32 %27, ptr %13, align 4
  br label %28

28:                                               ; preds = %264, %6
  %29 = load i32, ptr %13, align 4
  %30 = icmp sgt i32 %29, 0
  br i1 %30, label %31, label %267

31:                                               ; preds = %28
  %32 = load ptr, ptr %16, align 8
  %33 = getelementptr inbounds float, ptr %32, i64 0
  %34 = load float, ptr %33, align 4
  %35 = load ptr, ptr %17, align 8
  %36 = getelementptr inbounds float, ptr %35, i64 0
  %37 = load float, ptr %36, align 4
  %38 = fsub float %34, %37
  store float %38, ptr %14, align 4
  %39 = load ptr, ptr %16, align 8
  %40 = getelementptr inbounds float, ptr %39, i64 -1
  %41 = load float, ptr %40, align 4
  %42 = load ptr, ptr %17, align 8
  %43 = getelementptr inbounds float, ptr %42, i64 -1
  %44 = load float, ptr %43, align 4
  %45 = fsub float %41, %44
  store float %45, ptr %15, align 4
  %46 = load ptr, ptr %17, align 8
  %47 = getelementptr inbounds float, ptr %46, i64 0
  %48 = load float, ptr %47, align 4
  %49 = load ptr, ptr %16, align 8
  %50 = getelementptr inbounds float, ptr %49, i64 0
  %51 = load float, ptr %50, align 4
  %52 = fadd float %51, %48
  store float %52, ptr %50, align 4
  %53 = load ptr, ptr %17, align 8
  %54 = getelementptr inbounds float, ptr %53, i64 -1
  %55 = load float, ptr %54, align 4
  %56 = load ptr, ptr %16, align 8
  %57 = getelementptr inbounds float, ptr %56, i64 -1
  %58 = load float, ptr %57, align 4
  %59 = fadd float %58, %55
  store float %59, ptr %57, align 4
  %60 = load float, ptr %14, align 4
  %61 = load ptr, ptr %11, align 8
  %62 = getelementptr inbounds float, ptr %61, i64 0
  %63 = load float, ptr %62, align 4
  %64 = load float, ptr %15, align 4
  %65 = load ptr, ptr %11, align 8
  %66 = getelementptr inbounds float, ptr %65, i64 1
  %67 = load float, ptr %66, align 4
  %68 = fmul float %64, %67
  %69 = fneg float %68
  %70 = call float @llvm.fmuladd.f32(float %60, float %63, float %69)
  %71 = load ptr, ptr %17, align 8
  %72 = getelementptr inbounds float, ptr %71, i64 0
  store float %70, ptr %72, align 4
  %73 = load float, ptr %15, align 4
  %74 = load ptr, ptr %11, align 8
  %75 = getelementptr inbounds float, ptr %74, i64 0
  %76 = load float, ptr %75, align 4
  %77 = load float, ptr %14, align 4
  %78 = load ptr, ptr %11, align 8
  %79 = getelementptr inbounds float, ptr %78, i64 1
  %80 = load float, ptr %79, align 4
  %81 = fmul float %77, %80
  %82 = call float @llvm.fmuladd.f32(float %73, float %76, float %81)
  %83 = load ptr, ptr %17, align 8
  %84 = getelementptr inbounds float, ptr %83, i64 -1
  store float %82, ptr %84, align 4
  %85 = load i32, ptr %12, align 4
  %86 = load ptr, ptr %11, align 8
  %87 = sext i32 %85 to i64
  %88 = getelementptr inbounds float, ptr %86, i64 %87
  store ptr %88, ptr %11, align 8
  %89 = load ptr, ptr %16, align 8
  %90 = getelementptr inbounds float, ptr %89, i64 -2
  %91 = load float, ptr %90, align 4
  %92 = load ptr, ptr %17, align 8
  %93 = getelementptr inbounds float, ptr %92, i64 -2
  %94 = load float, ptr %93, align 4
  %95 = fsub float %91, %94
  store float %95, ptr %14, align 4
  %96 = load ptr, ptr %16, align 8
  %97 = getelementptr inbounds float, ptr %96, i64 -3
  %98 = load float, ptr %97, align 4
  %99 = load ptr, ptr %17, align 8
  %100 = getelementptr inbounds float, ptr %99, i64 -3
  %101 = load float, ptr %100, align 4
  %102 = fsub float %98, %101
  store float %102, ptr %15, align 4
  %103 = load ptr, ptr %17, align 8
  %104 = getelementptr inbounds float, ptr %103, i64 -2
  %105 = load float, ptr %104, align 4
  %106 = load ptr, ptr %16, align 8
  %107 = getelementptr inbounds float, ptr %106, i64 -2
  %108 = load float, ptr %107, align 4
  %109 = fadd float %108, %105
  store float %109, ptr %107, align 4
  %110 = load ptr, ptr %17, align 8
  %111 = getelementptr inbounds float, ptr %110, i64 -3
  %112 = load float, ptr %111, align 4
  %113 = load ptr, ptr %16, align 8
  %114 = getelementptr inbounds float, ptr %113, i64 -3
  %115 = load float, ptr %114, align 4
  %116 = fadd float %115, %112
  store float %116, ptr %114, align 4
  %117 = load float, ptr %14, align 4
  %118 = load ptr, ptr %11, align 8
  %119 = getelementptr inbounds float, ptr %118, i64 0
  %120 = load float, ptr %119, align 4
  %121 = load float, ptr %15, align 4
  %122 = load ptr, ptr %11, align 8
  %123 = getelementptr inbounds float, ptr %122, i64 1
  %124 = load float, ptr %123, align 4
  %125 = fmul float %121, %124
  %126 = fneg float %125
  %127 = call float @llvm.fmuladd.f32(float %117, float %120, float %126)
  %128 = load ptr, ptr %17, align 8
  %129 = getelementptr inbounds float, ptr %128, i64 -2
  store float %127, ptr %129, align 4
  %130 = load float, ptr %15, align 4
  %131 = load ptr, ptr %11, align 8
  %132 = getelementptr inbounds float, ptr %131, i64 0
  %133 = load float, ptr %132, align 4
  %134 = load float, ptr %14, align 4
  %135 = load ptr, ptr %11, align 8
  %136 = getelementptr inbounds float, ptr %135, i64 1
  %137 = load float, ptr %136, align 4
  %138 = fmul float %134, %137
  %139 = call float @llvm.fmuladd.f32(float %130, float %133, float %138)
  %140 = load ptr, ptr %17, align 8
  %141 = getelementptr inbounds float, ptr %140, i64 -3
  store float %139, ptr %141, align 4
  %142 = load i32, ptr %12, align 4
  %143 = load ptr, ptr %11, align 8
  %144 = sext i32 %142 to i64
  %145 = getelementptr inbounds float, ptr %143, i64 %144
  store ptr %145, ptr %11, align 8
  %146 = load ptr, ptr %16, align 8
  %147 = getelementptr inbounds float, ptr %146, i64 -4
  %148 = load float, ptr %147, align 4
  %149 = load ptr, ptr %17, align 8
  %150 = getelementptr inbounds float, ptr %149, i64 -4
  %151 = load float, ptr %150, align 4
  %152 = fsub float %148, %151
  store float %152, ptr %14, align 4
  %153 = load ptr, ptr %16, align 8
  %154 = getelementptr inbounds float, ptr %153, i64 -5
  %155 = load float, ptr %154, align 4
  %156 = load ptr, ptr %17, align 8
  %157 = getelementptr inbounds float, ptr %156, i64 -5
  %158 = load float, ptr %157, align 4
  %159 = fsub float %155, %158
  store float %159, ptr %15, align 4
  %160 = load ptr, ptr %17, align 8
  %161 = getelementptr inbounds float, ptr %160, i64 -4
  %162 = load float, ptr %161, align 4
  %163 = load ptr, ptr %16, align 8
  %164 = getelementptr inbounds float, ptr %163, i64 -4
  %165 = load float, ptr %164, align 4
  %166 = fadd float %165, %162
  store float %166, ptr %164, align 4
  %167 = load ptr, ptr %17, align 8
  %168 = getelementptr inbounds float, ptr %167, i64 -5
  %169 = load float, ptr %168, align 4
  %170 = load ptr, ptr %16, align 8
  %171 = getelementptr inbounds float, ptr %170, i64 -5
  %172 = load float, ptr %171, align 4
  %173 = fadd float %172, %169
  store float %173, ptr %171, align 4
  %174 = load float, ptr %14, align 4
  %175 = load ptr, ptr %11, align 8
  %176 = getelementptr inbounds float, ptr %175, i64 0
  %177 = load float, ptr %176, align 4
  %178 = load float, ptr %15, align 4
  %179 = load ptr, ptr %11, align 8
  %180 = getelementptr inbounds float, ptr %179, i64 1
  %181 = load float, ptr %180, align 4
  %182 = fmul float %178, %181
  %183 = fneg float %182
  %184 = call float @llvm.fmuladd.f32(float %174, float %177, float %183)
  %185 = load ptr, ptr %17, align 8
  %186 = getelementptr inbounds float, ptr %185, i64 -4
  store float %184, ptr %186, align 4
  %187 = load float, ptr %15, align 4
  %188 = load ptr, ptr %11, align 8
  %189 = getelementptr inbounds float, ptr %188, i64 0
  %190 = load float, ptr %189, align 4
  %191 = load float, ptr %14, align 4
  %192 = load ptr, ptr %11, align 8
  %193 = getelementptr inbounds float, ptr %192, i64 1
  %194 = load float, ptr %193, align 4
  %195 = fmul float %191, %194
  %196 = call float @llvm.fmuladd.f32(float %187, float %190, float %195)
  %197 = load ptr, ptr %17, align 8
  %198 = getelementptr inbounds float, ptr %197, i64 -5
  store float %196, ptr %198, align 4
  %199 = load i32, ptr %12, align 4
  %200 = load ptr, ptr %11, align 8
  %201 = sext i32 %199 to i64
  %202 = getelementptr inbounds float, ptr %200, i64 %201
  store ptr %202, ptr %11, align 8
  %203 = load ptr, ptr %16, align 8
  %204 = getelementptr inbounds float, ptr %203, i64 -6
  %205 = load float, ptr %204, align 4
  %206 = load ptr, ptr %17, align 8
  %207 = getelementptr inbounds float, ptr %206, i64 -6
  %208 = load float, ptr %207, align 4
  %209 = fsub float %205, %208
  store float %209, ptr %14, align 4
  %210 = load ptr, ptr %16, align 8
  %211 = getelementptr inbounds float, ptr %210, i64 -7
  %212 = load float, ptr %211, align 4
  %213 = load ptr, ptr %17, align 8
  %214 = getelementptr inbounds float, ptr %213, i64 -7
  %215 = load float, ptr %214, align 4
  %216 = fsub float %212, %215
  store float %216, ptr %15, align 4
  %217 = load ptr, ptr %17, align 8
  %218 = getelementptr inbounds float, ptr %217, i64 -6
  %219 = load float, ptr %218, align 4
  %220 = load ptr, ptr %16, align 8
  %221 = getelementptr inbounds float, ptr %220, i64 -6
  %222 = load float, ptr %221, align 4
  %223 = fadd float %222, %219
  store float %223, ptr %221, align 4
  %224 = load ptr, ptr %17, align 8
  %225 = getelementptr inbounds float, ptr %224, i64 -7
  %226 = load float, ptr %225, align 4
  %227 = load ptr, ptr %16, align 8
  %228 = getelementptr inbounds float, ptr %227, i64 -7
  %229 = load float, ptr %228, align 4
  %230 = fadd float %229, %226
  store float %230, ptr %228, align 4
  %231 = load float, ptr %14, align 4
  %232 = load ptr, ptr %11, align 8
  %233 = getelementptr inbounds float, ptr %232, i64 0
  %234 = load float, ptr %233, align 4
  %235 = load float, ptr %15, align 4
  %236 = load ptr, ptr %11, align 8
  %237 = getelementptr inbounds float, ptr %236, i64 1
  %238 = load float, ptr %237, align 4
  %239 = fmul float %235, %238
  %240 = fneg float %239
  %241 = call float @llvm.fmuladd.f32(float %231, float %234, float %240)
  %242 = load ptr, ptr %17, align 8
  %243 = getelementptr inbounds float, ptr %242, i64 -6
  store float %241, ptr %243, align 4
  %244 = load float, ptr %15, align 4
  %245 = load ptr, ptr %11, align 8
  %246 = getelementptr inbounds float, ptr %245, i64 0
  %247 = load float, ptr %246, align 4
  %248 = load float, ptr %14, align 4
  %249 = load ptr, ptr %11, align 8
  %250 = getelementptr inbounds float, ptr %249, i64 1
  %251 = load float, ptr %250, align 4
  %252 = fmul float %248, %251
  %253 = call float @llvm.fmuladd.f32(float %244, float %247, float %252)
  %254 = load ptr, ptr %17, align 8
  %255 = getelementptr inbounds float, ptr %254, i64 -7
  store float %253, ptr %255, align 4
  %256 = load ptr, ptr %16, align 8
  %257 = getelementptr inbounds float, ptr %256, i64 -8
  store ptr %257, ptr %16, align 8
  %258 = load ptr, ptr %17, align 8
  %259 = getelementptr inbounds float, ptr %258, i64 -8
  store ptr %259, ptr %17, align 8
  %260 = load i32, ptr %12, align 4
  %261 = load ptr, ptr %11, align 8
  %262 = sext i32 %260 to i64
  %263 = getelementptr inbounds float, ptr %261, i64 %262
  store ptr %263, ptr %11, align 8
  br label %264

264:                                              ; preds = %31
  %265 = load i32, ptr %13, align 4
  %266 = add nsw i32 %265, -1
  store i32 %266, ptr %13, align 4
  br label %28, !llvm.loop !157

267:                                              ; preds = %28
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @imdct_step3_inner_s_loop(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca float, align 4
  %25 = alloca float, align 4
  %26 = alloca ptr, align 8
  %27 = alloca ptr, align 8
  store i32 %0, ptr %8, align 4
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i32 %5, ptr %13, align 4
  store i32 %6, ptr %14, align 4
  %28 = load ptr, ptr %12, align 8
  %29 = getelementptr inbounds float, ptr %28, i64 0
  %30 = load float, ptr %29, align 4
  store float %30, ptr %16, align 4
  %31 = load ptr, ptr %12, align 8
  %32 = getelementptr inbounds float, ptr %31, i64 1
  %33 = load float, ptr %32, align 4
  store float %33, ptr %17, align 4
  %34 = load ptr, ptr %12, align 8
  %35 = load i32, ptr %13, align 4
  %36 = add nsw i32 0, %35
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds float, ptr %34, i64 %37
  %39 = load float, ptr %38, align 4
  store float %39, ptr %18, align 4
  %40 = load ptr, ptr %12, align 8
  %41 = load i32, ptr %13, align 4
  %42 = add nsw i32 0, %41
  %43 = add nsw i32 %42, 1
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds float, ptr %40, i64 %44
  %46 = load float, ptr %45, align 4
  store float %46, ptr %19, align 4
  %47 = load ptr, ptr %12, align 8
  %48 = load i32, ptr %13, align 4
  %49 = mul nsw i32 %48, 2
  %50 = add nsw i32 0, %49
  %51 = add nsw i32 %50, 0
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds float, ptr %47, i64 %52
  %54 = load float, ptr %53, align 4
  store float %54, ptr %20, align 4
  %55 = load ptr, ptr %12, align 8
  %56 = load i32, ptr %13, align 4
  %57 = mul nsw i32 %56, 2
  %58 = add nsw i32 0, %57
  %59 = add nsw i32 %58, 1
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds float, ptr %55, i64 %60
  %62 = load float, ptr %61, align 4
  store float %62, ptr %21, align 4
  %63 = load ptr, ptr %12, align 8
  %64 = load i32, ptr %13, align 4
  %65 = mul nsw i32 %64, 3
  %66 = add nsw i32 0, %65
  %67 = add nsw i32 %66, 0
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds float, ptr %63, i64 %68
  %70 = load float, ptr %69, align 4
  store float %70, ptr %22, align 4
  %71 = load ptr, ptr %12, align 8
  %72 = load i32, ptr %13, align 4
  %73 = mul nsw i32 %72, 3
  %74 = add nsw i32 0, %73
  %75 = add nsw i32 %74, 1
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds float, ptr %71, i64 %76
  %78 = load float, ptr %77, align 4
  store float %78, ptr %23, align 4
  %79 = load ptr, ptr %9, align 8
  %80 = load i32, ptr %10, align 4
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds float, ptr %79, i64 %81
  store ptr %82, ptr %26, align 8
  %83 = load ptr, ptr %26, align 8
  %84 = load i32, ptr %11, align 4
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds float, ptr %83, i64 %85
  store ptr %86, ptr %27, align 8
  %87 = load i32, ptr %8, align 4
  store i32 %87, ptr %15, align 4
  br label %88

88:                                               ; preds = %298, %7
  %89 = load i32, ptr %15, align 4
  %90 = icmp sgt i32 %89, 0
  br i1 %90, label %91, label %301

91:                                               ; preds = %88
  %92 = load ptr, ptr %26, align 8
  %93 = getelementptr inbounds float, ptr %92, i64 0
  %94 = load float, ptr %93, align 4
  %95 = load ptr, ptr %27, align 8
  %96 = getelementptr inbounds float, ptr %95, i64 0
  %97 = load float, ptr %96, align 4
  %98 = fsub float %94, %97
  store float %98, ptr %24, align 4
  %99 = load ptr, ptr %26, align 8
  %100 = getelementptr inbounds float, ptr %99, i64 -1
  %101 = load float, ptr %100, align 4
  %102 = load ptr, ptr %27, align 8
  %103 = getelementptr inbounds float, ptr %102, i64 -1
  %104 = load float, ptr %103, align 4
  %105 = fsub float %101, %104
  store float %105, ptr %25, align 4
  %106 = load ptr, ptr %26, align 8
  %107 = getelementptr inbounds float, ptr %106, i64 0
  %108 = load float, ptr %107, align 4
  %109 = load ptr, ptr %27, align 8
  %110 = getelementptr inbounds float, ptr %109, i64 0
  %111 = load float, ptr %110, align 4
  %112 = fadd float %108, %111
  %113 = load ptr, ptr %26, align 8
  %114 = getelementptr inbounds float, ptr %113, i64 0
  store float %112, ptr %114, align 4
  %115 = load ptr, ptr %26, align 8
  %116 = getelementptr inbounds float, ptr %115, i64 -1
  %117 = load float, ptr %116, align 4
  %118 = load ptr, ptr %27, align 8
  %119 = getelementptr inbounds float, ptr %118, i64 -1
  %120 = load float, ptr %119, align 4
  %121 = fadd float %117, %120
  %122 = load ptr, ptr %26, align 8
  %123 = getelementptr inbounds float, ptr %122, i64 -1
  store float %121, ptr %123, align 4
  %124 = load float, ptr %24, align 4
  %125 = load float, ptr %16, align 4
  %126 = load float, ptr %25, align 4
  %127 = load float, ptr %17, align 4
  %128 = fmul float %126, %127
  %129 = fneg float %128
  %130 = call float @llvm.fmuladd.f32(float %124, float %125, float %129)
  %131 = load ptr, ptr %27, align 8
  %132 = getelementptr inbounds float, ptr %131, i64 0
  store float %130, ptr %132, align 4
  %133 = load float, ptr %25, align 4
  %134 = load float, ptr %16, align 4
  %135 = load float, ptr %24, align 4
  %136 = load float, ptr %17, align 4
  %137 = fmul float %135, %136
  %138 = call float @llvm.fmuladd.f32(float %133, float %134, float %137)
  %139 = load ptr, ptr %27, align 8
  %140 = getelementptr inbounds float, ptr %139, i64 -1
  store float %138, ptr %140, align 4
  %141 = load ptr, ptr %26, align 8
  %142 = getelementptr inbounds float, ptr %141, i64 -2
  %143 = load float, ptr %142, align 4
  %144 = load ptr, ptr %27, align 8
  %145 = getelementptr inbounds float, ptr %144, i64 -2
  %146 = load float, ptr %145, align 4
  %147 = fsub float %143, %146
  store float %147, ptr %24, align 4
  %148 = load ptr, ptr %26, align 8
  %149 = getelementptr inbounds float, ptr %148, i64 -3
  %150 = load float, ptr %149, align 4
  %151 = load ptr, ptr %27, align 8
  %152 = getelementptr inbounds float, ptr %151, i64 -3
  %153 = load float, ptr %152, align 4
  %154 = fsub float %150, %153
  store float %154, ptr %25, align 4
  %155 = load ptr, ptr %26, align 8
  %156 = getelementptr inbounds float, ptr %155, i64 -2
  %157 = load float, ptr %156, align 4
  %158 = load ptr, ptr %27, align 8
  %159 = getelementptr inbounds float, ptr %158, i64 -2
  %160 = load float, ptr %159, align 4
  %161 = fadd float %157, %160
  %162 = load ptr, ptr %26, align 8
  %163 = getelementptr inbounds float, ptr %162, i64 -2
  store float %161, ptr %163, align 4
  %164 = load ptr, ptr %26, align 8
  %165 = getelementptr inbounds float, ptr %164, i64 -3
  %166 = load float, ptr %165, align 4
  %167 = load ptr, ptr %27, align 8
  %168 = getelementptr inbounds float, ptr %167, i64 -3
  %169 = load float, ptr %168, align 4
  %170 = fadd float %166, %169
  %171 = load ptr, ptr %26, align 8
  %172 = getelementptr inbounds float, ptr %171, i64 -3
  store float %170, ptr %172, align 4
  %173 = load float, ptr %24, align 4
  %174 = load float, ptr %18, align 4
  %175 = load float, ptr %25, align 4
  %176 = load float, ptr %19, align 4
  %177 = fmul float %175, %176
  %178 = fneg float %177
  %179 = call float @llvm.fmuladd.f32(float %173, float %174, float %178)
  %180 = load ptr, ptr %27, align 8
  %181 = getelementptr inbounds float, ptr %180, i64 -2
  store float %179, ptr %181, align 4
  %182 = load float, ptr %25, align 4
  %183 = load float, ptr %18, align 4
  %184 = load float, ptr %24, align 4
  %185 = load float, ptr %19, align 4
  %186 = fmul float %184, %185
  %187 = call float @llvm.fmuladd.f32(float %182, float %183, float %186)
  %188 = load ptr, ptr %27, align 8
  %189 = getelementptr inbounds float, ptr %188, i64 -3
  store float %187, ptr %189, align 4
  %190 = load ptr, ptr %26, align 8
  %191 = getelementptr inbounds float, ptr %190, i64 -4
  %192 = load float, ptr %191, align 4
  %193 = load ptr, ptr %27, align 8
  %194 = getelementptr inbounds float, ptr %193, i64 -4
  %195 = load float, ptr %194, align 4
  %196 = fsub float %192, %195
  store float %196, ptr %24, align 4
  %197 = load ptr, ptr %26, align 8
  %198 = getelementptr inbounds float, ptr %197, i64 -5
  %199 = load float, ptr %198, align 4
  %200 = load ptr, ptr %27, align 8
  %201 = getelementptr inbounds float, ptr %200, i64 -5
  %202 = load float, ptr %201, align 4
  %203 = fsub float %199, %202
  store float %203, ptr %25, align 4
  %204 = load ptr, ptr %26, align 8
  %205 = getelementptr inbounds float, ptr %204, i64 -4
  %206 = load float, ptr %205, align 4
  %207 = load ptr, ptr %27, align 8
  %208 = getelementptr inbounds float, ptr %207, i64 -4
  %209 = load float, ptr %208, align 4
  %210 = fadd float %206, %209
  %211 = load ptr, ptr %26, align 8
  %212 = getelementptr inbounds float, ptr %211, i64 -4
  store float %210, ptr %212, align 4
  %213 = load ptr, ptr %26, align 8
  %214 = getelementptr inbounds float, ptr %213, i64 -5
  %215 = load float, ptr %214, align 4
  %216 = load ptr, ptr %27, align 8
  %217 = getelementptr inbounds float, ptr %216, i64 -5
  %218 = load float, ptr %217, align 4
  %219 = fadd float %215, %218
  %220 = load ptr, ptr %26, align 8
  %221 = getelementptr inbounds float, ptr %220, i64 -5
  store float %219, ptr %221, align 4
  %222 = load float, ptr %24, align 4
  %223 = load float, ptr %20, align 4
  %224 = load float, ptr %25, align 4
  %225 = load float, ptr %21, align 4
  %226 = fmul float %224, %225
  %227 = fneg float %226
  %228 = call float @llvm.fmuladd.f32(float %222, float %223, float %227)
  %229 = load ptr, ptr %27, align 8
  %230 = getelementptr inbounds float, ptr %229, i64 -4
  store float %228, ptr %230, align 4
  %231 = load float, ptr %25, align 4
  %232 = load float, ptr %20, align 4
  %233 = load float, ptr %24, align 4
  %234 = load float, ptr %21, align 4
  %235 = fmul float %233, %234
  %236 = call float @llvm.fmuladd.f32(float %231, float %232, float %235)
  %237 = load ptr, ptr %27, align 8
  %238 = getelementptr inbounds float, ptr %237, i64 -5
  store float %236, ptr %238, align 4
  %239 = load ptr, ptr %26, align 8
  %240 = getelementptr inbounds float, ptr %239, i64 -6
  %241 = load float, ptr %240, align 4
  %242 = load ptr, ptr %27, align 8
  %243 = getelementptr inbounds float, ptr %242, i64 -6
  %244 = load float, ptr %243, align 4
  %245 = fsub float %241, %244
  store float %245, ptr %24, align 4
  %246 = load ptr, ptr %26, align 8
  %247 = getelementptr inbounds float, ptr %246, i64 -7
  %248 = load float, ptr %247, align 4
  %249 = load ptr, ptr %27, align 8
  %250 = getelementptr inbounds float, ptr %249, i64 -7
  %251 = load float, ptr %250, align 4
  %252 = fsub float %248, %251
  store float %252, ptr %25, align 4
  %253 = load ptr, ptr %26, align 8
  %254 = getelementptr inbounds float, ptr %253, i64 -6
  %255 = load float, ptr %254, align 4
  %256 = load ptr, ptr %27, align 8
  %257 = getelementptr inbounds float, ptr %256, i64 -6
  %258 = load float, ptr %257, align 4
  %259 = fadd float %255, %258
  %260 = load ptr, ptr %26, align 8
  %261 = getelementptr inbounds float, ptr %260, i64 -6
  store float %259, ptr %261, align 4
  %262 = load ptr, ptr %26, align 8
  %263 = getelementptr inbounds float, ptr %262, i64 -7
  %264 = load float, ptr %263, align 4
  %265 = load ptr, ptr %27, align 8
  %266 = getelementptr inbounds float, ptr %265, i64 -7
  %267 = load float, ptr %266, align 4
  %268 = fadd float %264, %267
  %269 = load ptr, ptr %26, align 8
  %270 = getelementptr inbounds float, ptr %269, i64 -7
  store float %268, ptr %270, align 4
  %271 = load float, ptr %24, align 4
  %272 = load float, ptr %22, align 4
  %273 = load float, ptr %25, align 4
  %274 = load float, ptr %23, align 4
  %275 = fmul float %273, %274
  %276 = fneg float %275
  %277 = call float @llvm.fmuladd.f32(float %271, float %272, float %276)
  %278 = load ptr, ptr %27, align 8
  %279 = getelementptr inbounds float, ptr %278, i64 -6
  store float %277, ptr %279, align 4
  %280 = load float, ptr %25, align 4
  %281 = load float, ptr %22, align 4
  %282 = load float, ptr %24, align 4
  %283 = load float, ptr %23, align 4
  %284 = fmul float %282, %283
  %285 = call float @llvm.fmuladd.f32(float %280, float %281, float %284)
  %286 = load ptr, ptr %27, align 8
  %287 = getelementptr inbounds float, ptr %286, i64 -7
  store float %285, ptr %287, align 4
  %288 = load i32, ptr %14, align 4
  %289 = load ptr, ptr %26, align 8
  %290 = sext i32 %288 to i64
  %291 = sub i64 0, %290
  %292 = getelementptr inbounds float, ptr %289, i64 %291
  store ptr %292, ptr %26, align 8
  %293 = load i32, ptr %14, align 4
  %294 = load ptr, ptr %27, align 8
  %295 = sext i32 %293 to i64
  %296 = sub i64 0, %295
  %297 = getelementptr inbounds float, ptr %294, i64 %296
  store ptr %297, ptr %27, align 8
  br label %298

298:                                              ; preds = %91
  %299 = load i32, ptr %15, align 4
  %300 = add nsw i32 %299, -1
  store i32 %300, ptr %15, align 4
  br label %88, !llvm.loop !158

301:                                              ; preds = %88
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @imdct_step3_inner_s_loop_ld654(i32 noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, i32 noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca float, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  store i32 %0, ptr %6, align 4
  store ptr %1, ptr %7, align 8
  store i32 %2, ptr %8, align 4
  store ptr %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  %19 = load i32, ptr %10, align 4
  %20 = ashr i32 %19, 3
  store i32 %20, ptr %11, align 4
  %21 = load ptr, ptr %9, align 8
  %22 = load i32, ptr %11, align 4
  %23 = add nsw i32 0, %22
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds float, ptr %21, i64 %24
  %26 = load float, ptr %25, align 4
  store float %26, ptr %12, align 4
  %27 = load ptr, ptr %7, align 8
  %28 = load i32, ptr %8, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds float, ptr %27, i64 %29
  store ptr %30, ptr %13, align 8
  %31 = load ptr, ptr %13, align 8
  %32 = load i32, ptr %6, align 4
  %33 = mul nsw i32 16, %32
  %34 = sext i32 %33 to i64
  %35 = sub i64 0, %34
  %36 = getelementptr inbounds float, ptr %31, i64 %35
  store ptr %36, ptr %14, align 8
  br label %37

37:                                               ; preds = %41, %5
  %38 = load ptr, ptr %13, align 8
  %39 = load ptr, ptr %14, align 8
  %40 = icmp ugt ptr %38, %39
  br i1 %40, label %41, label %217

41:                                               ; preds = %37
  %42 = load ptr, ptr %13, align 8
  %43 = getelementptr inbounds float, ptr %42, i64 0
  %44 = load float, ptr %43, align 4
  %45 = load ptr, ptr %13, align 8
  %46 = getelementptr inbounds float, ptr %45, i64 -8
  %47 = load float, ptr %46, align 4
  %48 = fsub float %44, %47
  store float %48, ptr %15, align 4
  %49 = load ptr, ptr %13, align 8
  %50 = getelementptr inbounds float, ptr %49, i64 -1
  %51 = load float, ptr %50, align 4
  %52 = load ptr, ptr %13, align 8
  %53 = getelementptr inbounds float, ptr %52, i64 -9
  %54 = load float, ptr %53, align 4
  %55 = fsub float %51, %54
  store float %55, ptr %16, align 4
  %56 = load ptr, ptr %13, align 8
  %57 = getelementptr inbounds float, ptr %56, i64 -2
  %58 = load float, ptr %57, align 4
  %59 = load ptr, ptr %13, align 8
  %60 = getelementptr inbounds float, ptr %59, i64 -10
  %61 = load float, ptr %60, align 4
  %62 = fsub float %58, %61
  store float %62, ptr %17, align 4
  %63 = load ptr, ptr %13, align 8
  %64 = getelementptr inbounds float, ptr %63, i64 -3
  %65 = load float, ptr %64, align 4
  %66 = load ptr, ptr %13, align 8
  %67 = getelementptr inbounds float, ptr %66, i64 -11
  %68 = load float, ptr %67, align 4
  %69 = fsub float %65, %68
  store float %69, ptr %18, align 4
  %70 = load ptr, ptr %13, align 8
  %71 = getelementptr inbounds float, ptr %70, i64 0
  %72 = load float, ptr %71, align 4
  %73 = load ptr, ptr %13, align 8
  %74 = getelementptr inbounds float, ptr %73, i64 -8
  %75 = load float, ptr %74, align 4
  %76 = fadd float %72, %75
  %77 = load ptr, ptr %13, align 8
  %78 = getelementptr inbounds float, ptr %77, i64 0
  store float %76, ptr %78, align 4
  %79 = load ptr, ptr %13, align 8
  %80 = getelementptr inbounds float, ptr %79, i64 -1
  %81 = load float, ptr %80, align 4
  %82 = load ptr, ptr %13, align 8
  %83 = getelementptr inbounds float, ptr %82, i64 -9
  %84 = load float, ptr %83, align 4
  %85 = fadd float %81, %84
  %86 = load ptr, ptr %13, align 8
  %87 = getelementptr inbounds float, ptr %86, i64 -1
  store float %85, ptr %87, align 4
  %88 = load ptr, ptr %13, align 8
  %89 = getelementptr inbounds float, ptr %88, i64 -2
  %90 = load float, ptr %89, align 4
  %91 = load ptr, ptr %13, align 8
  %92 = getelementptr inbounds float, ptr %91, i64 -10
  %93 = load float, ptr %92, align 4
  %94 = fadd float %90, %93
  %95 = load ptr, ptr %13, align 8
  %96 = getelementptr inbounds float, ptr %95, i64 -2
  store float %94, ptr %96, align 4
  %97 = load ptr, ptr %13, align 8
  %98 = getelementptr inbounds float, ptr %97, i64 -3
  %99 = load float, ptr %98, align 4
  %100 = load ptr, ptr %13, align 8
  %101 = getelementptr inbounds float, ptr %100, i64 -11
  %102 = load float, ptr %101, align 4
  %103 = fadd float %99, %102
  %104 = load ptr, ptr %13, align 8
  %105 = getelementptr inbounds float, ptr %104, i64 -3
  store float %103, ptr %105, align 4
  %106 = load float, ptr %15, align 4
  %107 = load ptr, ptr %13, align 8
  %108 = getelementptr inbounds float, ptr %107, i64 -8
  store float %106, ptr %108, align 4
  %109 = load float, ptr %16, align 4
  %110 = load ptr, ptr %13, align 8
  %111 = getelementptr inbounds float, ptr %110, i64 -9
  store float %109, ptr %111, align 4
  %112 = load float, ptr %17, align 4
  %113 = load float, ptr %18, align 4
  %114 = fadd float %112, %113
  %115 = load float, ptr %12, align 4
  %116 = fmul float %114, %115
  %117 = load ptr, ptr %13, align 8
  %118 = getelementptr inbounds float, ptr %117, i64 -10
  store float %116, ptr %118, align 4
  %119 = load float, ptr %18, align 4
  %120 = load float, ptr %17, align 4
  %121 = fsub float %119, %120
  %122 = load float, ptr %12, align 4
  %123 = fmul float %121, %122
  %124 = load ptr, ptr %13, align 8
  %125 = getelementptr inbounds float, ptr %124, i64 -11
  store float %123, ptr %125, align 4
  %126 = load ptr, ptr %13, align 8
  %127 = getelementptr inbounds float, ptr %126, i64 -4
  %128 = load float, ptr %127, align 4
  %129 = load ptr, ptr %13, align 8
  %130 = getelementptr inbounds float, ptr %129, i64 -12
  %131 = load float, ptr %130, align 4
  %132 = fsub float %128, %131
  store float %132, ptr %15, align 4
  %133 = load ptr, ptr %13, align 8
  %134 = getelementptr inbounds float, ptr %133, i64 -5
  %135 = load float, ptr %134, align 4
  %136 = load ptr, ptr %13, align 8
  %137 = getelementptr inbounds float, ptr %136, i64 -13
  %138 = load float, ptr %137, align 4
  %139 = fsub float %135, %138
  store float %139, ptr %16, align 4
  %140 = load ptr, ptr %13, align 8
  %141 = getelementptr inbounds float, ptr %140, i64 -6
  %142 = load float, ptr %141, align 4
  %143 = load ptr, ptr %13, align 8
  %144 = getelementptr inbounds float, ptr %143, i64 -14
  %145 = load float, ptr %144, align 4
  %146 = fsub float %142, %145
  store float %146, ptr %17, align 4
  %147 = load ptr, ptr %13, align 8
  %148 = getelementptr inbounds float, ptr %147, i64 -7
  %149 = load float, ptr %148, align 4
  %150 = load ptr, ptr %13, align 8
  %151 = getelementptr inbounds float, ptr %150, i64 -15
  %152 = load float, ptr %151, align 4
  %153 = fsub float %149, %152
  store float %153, ptr %18, align 4
  %154 = load ptr, ptr %13, align 8
  %155 = getelementptr inbounds float, ptr %154, i64 -4
  %156 = load float, ptr %155, align 4
  %157 = load ptr, ptr %13, align 8
  %158 = getelementptr inbounds float, ptr %157, i64 -12
  %159 = load float, ptr %158, align 4
  %160 = fadd float %156, %159
  %161 = load ptr, ptr %13, align 8
  %162 = getelementptr inbounds float, ptr %161, i64 -4
  store float %160, ptr %162, align 4
  %163 = load ptr, ptr %13, align 8
  %164 = getelementptr inbounds float, ptr %163, i64 -5
  %165 = load float, ptr %164, align 4
  %166 = load ptr, ptr %13, align 8
  %167 = getelementptr inbounds float, ptr %166, i64 -13
  %168 = load float, ptr %167, align 4
  %169 = fadd float %165, %168
  %170 = load ptr, ptr %13, align 8
  %171 = getelementptr inbounds float, ptr %170, i64 -5
  store float %169, ptr %171, align 4
  %172 = load ptr, ptr %13, align 8
  %173 = getelementptr inbounds float, ptr %172, i64 -6
  %174 = load float, ptr %173, align 4
  %175 = load ptr, ptr %13, align 8
  %176 = getelementptr inbounds float, ptr %175, i64 -14
  %177 = load float, ptr %176, align 4
  %178 = fadd float %174, %177
  %179 = load ptr, ptr %13, align 8
  %180 = getelementptr inbounds float, ptr %179, i64 -6
  store float %178, ptr %180, align 4
  %181 = load ptr, ptr %13, align 8
  %182 = getelementptr inbounds float, ptr %181, i64 -7
  %183 = load float, ptr %182, align 4
  %184 = load ptr, ptr %13, align 8
  %185 = getelementptr inbounds float, ptr %184, i64 -15
  %186 = load float, ptr %185, align 4
  %187 = fadd float %183, %186
  %188 = load ptr, ptr %13, align 8
  %189 = getelementptr inbounds float, ptr %188, i64 -7
  store float %187, ptr %189, align 4
  %190 = load float, ptr %16, align 4
  %191 = load ptr, ptr %13, align 8
  %192 = getelementptr inbounds float, ptr %191, i64 -12
  store float %190, ptr %192, align 4
  %193 = load float, ptr %15, align 4
  %194 = fneg float %193
  %195 = load ptr, ptr %13, align 8
  %196 = getelementptr inbounds float, ptr %195, i64 -13
  store float %194, ptr %196, align 4
  %197 = load float, ptr %18, align 4
  %198 = load float, ptr %17, align 4
  %199 = fsub float %197, %198
  %200 = load float, ptr %12, align 4
  %201 = fmul float %199, %200
  %202 = load ptr, ptr %13, align 8
  %203 = getelementptr inbounds float, ptr %202, i64 -14
  store float %201, ptr %203, align 4
  %204 = load float, ptr %17, align 4
  %205 = load float, ptr %18, align 4
  %206 = fadd float %204, %205
  %207 = load float, ptr %12, align 4
  %208 = fneg float %207
  %209 = fmul float %206, %208
  %210 = load ptr, ptr %13, align 8
  %211 = getelementptr inbounds float, ptr %210, i64 -15
  store float %209, ptr %211, align 4
  %212 = load ptr, ptr %13, align 8
  call void @iter_54(ptr noundef %212) #4
  %213 = load ptr, ptr %13, align 8
  %214 = getelementptr inbounds float, ptr %213, i64 -8
  call void @iter_54(ptr noundef %214) #4
  %215 = load ptr, ptr %13, align 8
  %216 = getelementptr inbounds float, ptr %215, i64 -16
  store ptr %216, ptr %13, align 8
  br label %37, !llvm.loop !159

217:                                              ; preds = %37
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @iter_54(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca float, align 4
  %4 = alloca float, align 4
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  store ptr %0, ptr %2, align 8
  %11 = load ptr, ptr %2, align 8
  %12 = getelementptr inbounds float, ptr %11, i64 0
  %13 = load float, ptr %12, align 4
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds float, ptr %14, i64 -4
  %16 = load float, ptr %15, align 4
  %17 = fsub float %13, %16
  store float %17, ptr %3, align 4
  %18 = load ptr, ptr %2, align 8
  %19 = getelementptr inbounds float, ptr %18, i64 0
  %20 = load float, ptr %19, align 4
  %21 = load ptr, ptr %2, align 8
  %22 = getelementptr inbounds float, ptr %21, i64 -4
  %23 = load float, ptr %22, align 4
  %24 = fadd float %20, %23
  store float %24, ptr %7, align 4
  %25 = load ptr, ptr %2, align 8
  %26 = getelementptr inbounds float, ptr %25, i64 -2
  %27 = load float, ptr %26, align 4
  %28 = load ptr, ptr %2, align 8
  %29 = getelementptr inbounds float, ptr %28, i64 -6
  %30 = load float, ptr %29, align 4
  %31 = fadd float %27, %30
  store float %31, ptr %9, align 4
  %32 = load ptr, ptr %2, align 8
  %33 = getelementptr inbounds float, ptr %32, i64 -2
  %34 = load float, ptr %33, align 4
  %35 = load ptr, ptr %2, align 8
  %36 = getelementptr inbounds float, ptr %35, i64 -6
  %37 = load float, ptr %36, align 4
  %38 = fsub float %34, %37
  store float %38, ptr %5, align 4
  %39 = load float, ptr %7, align 4
  %40 = load float, ptr %9, align 4
  %41 = fadd float %39, %40
  %42 = load ptr, ptr %2, align 8
  %43 = getelementptr inbounds float, ptr %42, i64 0
  store float %41, ptr %43, align 4
  %44 = load float, ptr %7, align 4
  %45 = load float, ptr %9, align 4
  %46 = fsub float %44, %45
  %47 = load ptr, ptr %2, align 8
  %48 = getelementptr inbounds float, ptr %47, i64 -2
  store float %46, ptr %48, align 4
  %49 = load ptr, ptr %2, align 8
  %50 = getelementptr inbounds float, ptr %49, i64 -3
  %51 = load float, ptr %50, align 4
  %52 = load ptr, ptr %2, align 8
  %53 = getelementptr inbounds float, ptr %52, i64 -7
  %54 = load float, ptr %53, align 4
  %55 = fsub float %51, %54
  store float %55, ptr %6, align 4
  %56 = load float, ptr %3, align 4
  %57 = load float, ptr %6, align 4
  %58 = fadd float %56, %57
  %59 = load ptr, ptr %2, align 8
  %60 = getelementptr inbounds float, ptr %59, i64 -4
  store float %58, ptr %60, align 4
  %61 = load float, ptr %3, align 4
  %62 = load float, ptr %6, align 4
  %63 = fsub float %61, %62
  %64 = load ptr, ptr %2, align 8
  %65 = getelementptr inbounds float, ptr %64, i64 -6
  store float %63, ptr %65, align 4
  %66 = load ptr, ptr %2, align 8
  %67 = getelementptr inbounds float, ptr %66, i64 -1
  %68 = load float, ptr %67, align 4
  %69 = load ptr, ptr %2, align 8
  %70 = getelementptr inbounds float, ptr %69, i64 -5
  %71 = load float, ptr %70, align 4
  %72 = fsub float %68, %71
  store float %72, ptr %4, align 4
  %73 = load ptr, ptr %2, align 8
  %74 = getelementptr inbounds float, ptr %73, i64 -1
  %75 = load float, ptr %74, align 4
  %76 = load ptr, ptr %2, align 8
  %77 = getelementptr inbounds float, ptr %76, i64 -5
  %78 = load float, ptr %77, align 4
  %79 = fadd float %75, %78
  store float %79, ptr %8, align 4
  %80 = load ptr, ptr %2, align 8
  %81 = getelementptr inbounds float, ptr %80, i64 -3
  %82 = load float, ptr %81, align 4
  %83 = load ptr, ptr %2, align 8
  %84 = getelementptr inbounds float, ptr %83, i64 -7
  %85 = load float, ptr %84, align 4
  %86 = fadd float %82, %85
  store float %86, ptr %10, align 4
  %87 = load float, ptr %8, align 4
  %88 = load float, ptr %10, align 4
  %89 = fadd float %87, %88
  %90 = load ptr, ptr %2, align 8
  %91 = getelementptr inbounds float, ptr %90, i64 -1
  store float %89, ptr %91, align 4
  %92 = load float, ptr %8, align 4
  %93 = load float, ptr %10, align 4
  %94 = fsub float %92, %93
  %95 = load ptr, ptr %2, align 8
  %96 = getelementptr inbounds float, ptr %95, i64 -3
  store float %94, ptr %96, align 4
  %97 = load float, ptr %4, align 4
  %98 = load float, ptr %5, align 4
  %99 = fsub float %97, %98
  %100 = load ptr, ptr %2, align 8
  %101 = getelementptr inbounds float, ptr %100, i64 -5
  store float %99, ptr %101, align 4
  %102 = load float, ptr %4, align 4
  %103 = load float, ptr %5, align 4
  %104 = fadd float %102, %103
  %105 = load ptr, ptr %2, align 8
  %106 = getelementptr inbounds float, ptr %105, i64 -7
  store float %104, ptr %106, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @get_window(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %6 = load i32, ptr %5, align 4
  %7 = shl i32 %6, 1
  store i32 %7, ptr %5, align 4
  %8 = load i32, ptr %5, align 4
  %9 = load ptr, ptr %4, align 8
  %10 = getelementptr inbounds %struct.stb_vorbis, ptr %9, i32 0, i32 25
  %11 = load i32, ptr %10, align 8
  %12 = icmp eq i32 %8, %11
  br i1 %12, label %13, label %18

13:                                               ; preds = %2
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds %struct.stb_vorbis, ptr %14, i32 0, i32 52
  %16 = getelementptr inbounds [2 x ptr], ptr %15, i64 0, i64 0
  %17 = load ptr, ptr %16, align 8
  store ptr %17, ptr %3, align 8
  br label %30

18:                                               ; preds = %2
  %19 = load i32, ptr %5, align 4
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 26
  %22 = load i32, ptr %21, align 4
  %23 = icmp eq i32 %19, %22
  br i1 %23, label %24, label %29

24:                                               ; preds = %18
  %25 = load ptr, ptr %4, align 8
  %26 = getelementptr inbounds %struct.stb_vorbis, ptr %25, i32 0, i32 52
  %27 = getelementptr inbounds [2 x ptr], ptr %26, i64 0, i64 1
  %28 = load ptr, ptr %27, align 8
  store ptr %28, ptr %3, align 8
  br label %30

29:                                               ; preds = %18
  store ptr null, ptr %3, align 8
  br label %30

30:                                               ; preds = %29, %24, %13
  %31 = load ptr, ptr %3, align 8
  ret ptr %31
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vorbis_validate(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call i32 @memcmp(ptr noundef %3, ptr noundef @vorbis_validate.vorbis, i64 noundef 6) #4
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i32
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @start_packet(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  br label %4

4:                                                ; preds = %24, %1
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stb_vorbis, ptr %5, i32 0, i32 61
  %7 = load i32, ptr %6, align 8
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %25

9:                                                ; preds = %4
  %10 = load ptr, ptr %3, align 8
  %11 = call i32 @start_page(ptr noundef %10) #4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %14, label %13

13:                                               ; preds = %9
  store i32 0, ptr %2, align 4
  br label %34

14:                                               ; preds = %9
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds %struct.stb_vorbis, ptr %15, i32 0, i32 58
  %17 = load i8, ptr %16, align 1
  %18 = zext i8 %17 to i32
  %19 = and i32 %18, 1
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %21, label %24

21:                                               ; preds = %14
  %22 = load ptr, ptr %3, align 8
  %23 = call i32 @error(ptr noundef %22, i32 noundef 32) #4
  store i32 %23, ptr %2, align 4
  br label %34

24:                                               ; preds = %14
  br label %4, !llvm.loop !160

25:                                               ; preds = %4
  %26 = load ptr, ptr %3, align 8
  %27 = getelementptr inbounds %struct.stb_vorbis, ptr %26, i32 0, i32 62
  store i32 0, ptr %27, align 4
  %28 = load ptr, ptr %3, align 8
  %29 = getelementptr inbounds %struct.stb_vorbis, ptr %28, i32 0, i32 65
  store i32 0, ptr %29, align 8
  %30 = load ptr, ptr %3, align 8
  %31 = getelementptr inbounds %struct.stb_vorbis, ptr %30, i32 0, i32 66
  store i32 0, ptr %31, align 4
  %32 = load ptr, ptr %3, align 8
  %33 = getelementptr inbounds %struct.stb_vorbis, ptr %32, i32 0, i32 59
  store i8 0, ptr %33, align 4
  store i32 1, ptr %2, align 4
  br label %34

34:                                               ; preds = %25, %21, %13
  %35 = load i32, ptr %2, align 4
  ret i32 %35
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @get32_packet(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %4, align 4
  store i32 0, ptr %3, align 4
  br label %5

5:                                                ; preds = %15, %1
  %6 = load i32, ptr %3, align 4
  %7 = icmp slt i32 %6, 32
  br i1 %7, label %8, label %18

8:                                                ; preds = %5
  %9 = load ptr, ptr %2, align 8
  %10 = call i32 @get8_packet(ptr noundef %9) #4
  %11 = load i32, ptr %3, align 4
  %12 = shl i32 %10, %11
  %13 = load i32, ptr %4, align 4
  %14 = or i32 %13, %12
  store i32 %14, ptr %4, align 4
  br label %15

15:                                               ; preds = %8
  %16 = load i32, ptr %3, align 4
  %17 = add nsw i32 %16, 8
  store i32 %17, ptr %3, align 4
  br label %5, !llvm.loop !161

18:                                               ; preds = %5
  %19 = load i32, ptr %4, align 4
  ret i32 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @setup_malloc(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %7 = load i32, ptr %5, align 4
  %8 = icmp sle i32 %7, 0
  br i1 %8, label %12, label %9

9:                                                ; preds = %2
  %10 = load i32, ptr %5, align 4
  %11 = icmp sgt i32 %10, 2147483640
  br i1 %11, label %12, label %13

12:                                               ; preds = %9, %2
  store ptr null, ptr %3, align 8
  br label %70

13:                                               ; preds = %9
  %14 = load i32, ptr %5, align 4
  %15 = add nsw i32 %14, 7
  %16 = and i32 %15, -8
  store i32 %16, ptr %5, align 4
  %17 = load i32, ptr %5, align 4
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds %struct.stb_vorbis, ptr %18, i32 0, i32 2
  %20 = load i32, ptr %19, align 8
  %21 = add i32 %20, %17
  store i32 %21, ptr %19, align 8
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 19
  %24 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %23, i32 0, i32 0
  %25 = load ptr, ptr %24, align 8
  %26 = icmp ne ptr %25, null
  br i1 %26, label %27, label %60

27:                                               ; preds = %13
  %28 = load ptr, ptr %4, align 8
  %29 = getelementptr inbounds %struct.stb_vorbis, ptr %28, i32 0, i32 19
  %30 = getelementptr inbounds %struct.stb_vorbis_alloc, ptr %29, i32 0, i32 0
  %31 = load ptr, ptr %30, align 8
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds %struct.stb_vorbis, ptr %32, i32 0, i32 20
  %34 = load i32, ptr %33, align 8
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds i8, ptr %31, i64 %35
  store ptr %36, ptr %6, align 8
  %37 = load ptr, ptr %4, align 8
  %38 = getelementptr inbounds %struct.stb_vorbis, ptr %37, i32 0, i32 21
  %39 = load i32, ptr %38, align 4
  %40 = load i32, ptr %5, align 4
  %41 = icmp slt i32 %39, %40
  br i1 %41, label %52, label %42

42:                                               ; preds = %27
  %43 = load ptr, ptr %4, align 8
  %44 = getelementptr inbounds %struct.stb_vorbis, ptr %43, i32 0, i32 21
  %45 = load i32, ptr %44, align 4
  %46 = load i32, ptr %5, align 4
  %47 = sub nsw i32 %45, %46
  %48 = load ptr, ptr %4, align 8
  %49 = getelementptr inbounds %struct.stb_vorbis, ptr %48, i32 0, i32 20
  %50 = load i32, ptr %49, align 8
  %51 = icmp slt i32 %47, %50
  br i1 %51, label %52, label %53

52:                                               ; preds = %42, %27
  store ptr null, ptr %3, align 8
  br label %70

53:                                               ; preds = %42
  %54 = load i32, ptr %5, align 4
  %55 = load ptr, ptr %4, align 8
  %56 = getelementptr inbounds %struct.stb_vorbis, ptr %55, i32 0, i32 20
  %57 = load i32, ptr %56, align 8
  %58 = add nsw i32 %57, %54
  store i32 %58, ptr %56, align 8
  %59 = load ptr, ptr %6, align 8
  store ptr %59, ptr %3, align 8
  br label %70

60:                                               ; preds = %13
  %61 = load i32, ptr %5, align 4
  %62 = icmp ne i32 %61, 0
  br i1 %62, label %63, label %67

63:                                               ; preds = %60
  %64 = load i32, ptr %5, align 4
  %65 = sext i32 %64 to i64
  %66 = call ptr @malloc(i64 noundef %65) #4
  br label %68

67:                                               ; preds = %60
  br label %68

68:                                               ; preds = %67, %63
  %69 = phi ptr [ %66, %63 ], [ null, %67 ]
  store ptr %69, ptr %3, align 8
  br label %70

70:                                               ; preds = %68, %53, %52, %12
  %71 = load ptr, ptr %3, align 8
  ret ptr %71
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @skip(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stb_vorbis, ptr %6, i32 0, i32 11
  %8 = load ptr, ptr %7, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %28

10:                                               ; preds = %2
  %11 = load i32, ptr %4, align 4
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds %struct.stb_vorbis, ptr %12, i32 0, i32 11
  %14 = load ptr, ptr %13, align 8
  %15 = sext i32 %11 to i64
  %16 = getelementptr inbounds i8, ptr %14, i64 %15
  store ptr %16, ptr %13, align 8
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds %struct.stb_vorbis, ptr %17, i32 0, i32 11
  %19 = load ptr, ptr %18, align 8
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stb_vorbis, ptr %20, i32 0, i32 13
  %22 = load ptr, ptr %21, align 8
  %23 = icmp uge ptr %19, %22
  br i1 %23, label %24, label %27

24:                                               ; preds = %10
  %25 = load ptr, ptr %3, align 8
  %26 = getelementptr inbounds %struct.stb_vorbis, ptr %25, i32 0, i32 22
  store i32 1, ptr %26, align 8
  br label %27

27:                                               ; preds = %24, %10
  br label %41

28:                                               ; preds = %2
  %29 = load ptr, ptr %3, align 8
  %30 = getelementptr inbounds %struct.stb_vorbis, ptr %29, i32 0, i32 8
  %31 = load ptr, ptr %30, align 8
  %32 = call i64 @ftell(ptr noundef %31) #4
  store i64 %32, ptr %5, align 8
  %33 = load ptr, ptr %3, align 8
  %34 = getelementptr inbounds %struct.stb_vorbis, ptr %33, i32 0, i32 8
  %35 = load ptr, ptr %34, align 8
  %36 = load i64, ptr %5, align 8
  %37 = load i32, ptr %4, align 4
  %38 = sext i32 %37 to i64
  %39 = add nsw i64 %36, %38
  %40 = call i32 @fseek(ptr noundef %35, i64 noundef %39, i32 noundef 0) #4
  br label %41

41:                                               ; preds = %28, %27
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @crc32_init() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  br label %4

4:                                                ; preds = %29, %0
  %5 = load i32, ptr %1, align 4
  %6 = icmp slt i32 %5, 256
  br i1 %6, label %7, label %32

7:                                                ; preds = %4
  %8 = load i32, ptr %1, align 4
  %9 = shl i32 %8, 24
  store i32 %9, ptr %3, align 4
  store i32 0, ptr %2, align 4
  br label %10

10:                                               ; preds = %21, %7
  %11 = load i32, ptr %2, align 4
  %12 = icmp slt i32 %11, 8
  br i1 %12, label %13, label %24

13:                                               ; preds = %10
  %14 = load i32, ptr %3, align 4
  %15 = shl i32 %14, 1
  %16 = load i32, ptr %3, align 4
  %17 = icmp uge i32 %16, -2147483648
  %18 = zext i1 %17 to i64
  %19 = select i1 %17, i32 79764919, i32 0
  %20 = xor i32 %15, %19
  store i32 %20, ptr %3, align 4
  br label %21

21:                                               ; preds = %13
  %22 = load i32, ptr %2, align 4
  %23 = add nsw i32 %22, 1
  store i32 %23, ptr %2, align 4
  br label %10, !llvm.loop !162

24:                                               ; preds = %10
  %25 = load i32, ptr %3, align 4
  %26 = load i32, ptr %1, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [256 x i32], ptr @crc_table, i64 0, i64 %27
  store i32 %25, ptr %28, align 4
  br label %29

29:                                               ; preds = %24
  %30 = load i32, ptr %1, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, ptr %1, align 4
  br label %4, !llvm.loop !163

32:                                               ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @compute_codewords(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca [32 x i32], align 16
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store i32 %2, ptr %8, align 4
  store ptr %3, ptr %9, align 8
  store i32 0, ptr %12, align 4
  %17 = getelementptr inbounds [32 x i32], ptr %13, i64 0, i64 0
  %18 = call ptr @memset(ptr noundef %17, i32 noundef 0, i64 noundef 128) #4
  store i32 0, ptr %11, align 4
  br label %19

19:                                               ; preds = %33, %4
  %20 = load i32, ptr %11, align 4
  %21 = load i32, ptr %8, align 4
  %22 = icmp slt i32 %20, %21
  br i1 %22, label %23, label %36

23:                                               ; preds = %19
  %24 = load ptr, ptr %7, align 8
  %25 = load i32, ptr %11, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds i8, ptr %24, i64 %26
  %28 = load i8, ptr %27, align 1
  %29 = zext i8 %28 to i32
  %30 = icmp slt i32 %29, 255
  br i1 %30, label %31, label %32

31:                                               ; preds = %23
  br label %36

32:                                               ; preds = %23
  br label %33

33:                                               ; preds = %32
  %34 = load i32, ptr %11, align 4
  %35 = add nsw i32 %34, 1
  store i32 %35, ptr %11, align 4
  br label %19, !llvm.loop !164

36:                                               ; preds = %31, %19
  %37 = load i32, ptr %11, align 4
  %38 = load i32, ptr %8, align 4
  %39 = icmp eq i32 %37, %38
  br i1 %39, label %40, label %41

40:                                               ; preds = %36
  store i32 1, ptr %5, align 4
  br label %167

41:                                               ; preds = %36
  %42 = load ptr, ptr %6, align 8
  %43 = load i32, ptr %11, align 4
  %44 = load i32, ptr %12, align 4
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %12, align 4
  %46 = load ptr, ptr %7, align 8
  %47 = load i32, ptr %11, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds i8, ptr %46, i64 %48
  %50 = load i8, ptr %49, align 1
  %51 = zext i8 %50 to i32
  %52 = load ptr, ptr %9, align 8
  call void @add_entry(ptr noundef %42, i32 noundef 0, i32 noundef %43, i32 noundef %44, i32 noundef %51, ptr noundef %52) #4
  store i32 1, ptr %10, align 4
  br label %53

53:                                               ; preds = %69, %41
  %54 = load i32, ptr %10, align 4
  %55 = load ptr, ptr %7, align 8
  %56 = load i32, ptr %11, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds i8, ptr %55, i64 %57
  %59 = load i8, ptr %58, align 1
  %60 = zext i8 %59 to i32
  %61 = icmp sle i32 %54, %60
  br i1 %61, label %62, label %72

62:                                               ; preds = %53
  %63 = load i32, ptr %10, align 4
  %64 = sub nsw i32 32, %63
  %65 = shl i32 1, %64
  %66 = load i32, ptr %10, align 4
  %67 = sext i32 %66 to i64
  %68 = getelementptr inbounds [32 x i32], ptr %13, i64 0, i64 %67
  store i32 %65, ptr %68, align 4
  br label %69

69:                                               ; preds = %62
  %70 = load i32, ptr %10, align 4
  %71 = add nsw i32 %70, 1
  store i32 %71, ptr %10, align 4
  br label %53, !llvm.loop !165

72:                                               ; preds = %53
  %73 = load i32, ptr %11, align 4
  %74 = add nsw i32 %73, 1
  store i32 %74, ptr %10, align 4
  br label %75

75:                                               ; preds = %163, %72
  %76 = load i32, ptr %10, align 4
  %77 = load i32, ptr %8, align 4
  %78 = icmp slt i32 %76, %77
  br i1 %78, label %79, label %166

79:                                               ; preds = %75
  %80 = load ptr, ptr %7, align 8
  %81 = load i32, ptr %10, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds i8, ptr %80, i64 %82
  %84 = load i8, ptr %83, align 1
  %85 = zext i8 %84 to i32
  store i32 %85, ptr %15, align 4
  %86 = load i32, ptr %15, align 4
  %87 = icmp eq i32 %86, 255
  br i1 %87, label %88, label %89

88:                                               ; preds = %79
  br label %163

89:                                               ; preds = %79
  br label %90

90:                                               ; preds = %102, %89
  %91 = load i32, ptr %15, align 4
  %92 = icmp sgt i32 %91, 0
  br i1 %92, label %93, label %100

93:                                               ; preds = %90
  %94 = load i32, ptr %15, align 4
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds [32 x i32], ptr %13, i64 0, i64 %95
  %97 = load i32, ptr %96, align 4
  %98 = icmp ne i32 %97, 0
  %99 = xor i1 %98, true
  br label %100

100:                                              ; preds = %93, %90
  %101 = phi i1 [ false, %90 ], [ %99, %93 ]
  br i1 %101, label %102, label %105

102:                                              ; preds = %100
  %103 = load i32, ptr %15, align 4
  %104 = add nsw i32 %103, -1
  store i32 %104, ptr %15, align 4
  br label %90, !llvm.loop !166

105:                                              ; preds = %100
  %106 = load i32, ptr %15, align 4
  %107 = icmp eq i32 %106, 0
  br i1 %107, label %108, label %109

108:                                              ; preds = %105
  store i32 0, ptr %5, align 4
  br label %167

109:                                              ; preds = %105
  %110 = load i32, ptr %15, align 4
  %111 = sext i32 %110 to i64
  %112 = getelementptr inbounds [32 x i32], ptr %13, i64 0, i64 %111
  %113 = load i32, ptr %112, align 4
  store i32 %113, ptr %14, align 4
  %114 = load i32, ptr %15, align 4
  %115 = sext i32 %114 to i64
  %116 = getelementptr inbounds [32 x i32], ptr %13, i64 0, i64 %115
  store i32 0, ptr %116, align 4
  %117 = load ptr, ptr %6, align 8
  %118 = load i32, ptr %14, align 4
  %119 = call i32 @bit_reverse(i32 noundef %118) #4
  %120 = load i32, ptr %10, align 4
  %121 = load i32, ptr %12, align 4
  %122 = add nsw i32 %121, 1
  store i32 %122, ptr %12, align 4
  %123 = load ptr, ptr %7, align 8
  %124 = load i32, ptr %10, align 4
  %125 = sext i32 %124 to i64
  %126 = getelementptr inbounds i8, ptr %123, i64 %125
  %127 = load i8, ptr %126, align 1
  %128 = zext i8 %127 to i32
  %129 = load ptr, ptr %9, align 8
  call void @add_entry(ptr noundef %117, i32 noundef %119, i32 noundef %120, i32 noundef %121, i32 noundef %128, ptr noundef %129) #4
  %130 = load i32, ptr %15, align 4
  %131 = load ptr, ptr %7, align 8
  %132 = load i32, ptr %10, align 4
  %133 = sext i32 %132 to i64
  %134 = getelementptr inbounds i8, ptr %131, i64 %133
  %135 = load i8, ptr %134, align 1
  %136 = zext i8 %135 to i32
  %137 = icmp ne i32 %130, %136
  br i1 %137, label %138, label %162

138:                                              ; preds = %109
  %139 = load ptr, ptr %7, align 8
  %140 = load i32, ptr %10, align 4
  %141 = sext i32 %140 to i64
  %142 = getelementptr inbounds i8, ptr %139, i64 %141
  %143 = load i8, ptr %142, align 1
  %144 = zext i8 %143 to i32
  store i32 %144, ptr %16, align 4
  br label %145

145:                                              ; preds = %158, %138
  %146 = load i32, ptr %16, align 4
  %147 = load i32, ptr %15, align 4
  %148 = icmp sgt i32 %146, %147
  br i1 %148, label %149, label %161

149:                                              ; preds = %145
  %150 = load i32, ptr %14, align 4
  %151 = load i32, ptr %16, align 4
  %152 = sub nsw i32 32, %151
  %153 = shl i32 1, %152
  %154 = add i32 %150, %153
  %155 = load i32, ptr %16, align 4
  %156 = sext i32 %155 to i64
  %157 = getelementptr inbounds [32 x i32], ptr %13, i64 0, i64 %156
  store i32 %154, ptr %157, align 4
  br label %158

158:                                              ; preds = %149
  %159 = load i32, ptr %16, align 4
  %160 = add nsw i32 %159, -1
  store i32 %160, ptr %16, align 4
  br label %145, !llvm.loop !167

161:                                              ; preds = %145
  br label %162

162:                                              ; preds = %161, %109
  br label %163

163:                                              ; preds = %162, %88
  %164 = load i32, ptr %10, align 4
  %165 = add nsw i32 %164, 1
  store i32 %165, ptr %10, align 4
  br label %75, !llvm.loop !168

166:                                              ; preds = %75
  store i32 1, ptr %5, align 4
  br label %167

167:                                              ; preds = %166, %108, %40
  %168 = load i32, ptr %5, align 4
  ret i32 %168
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @compute_sorted_huffman(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i8, align 1
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds %struct.Codebook, ptr %15, i32 0, i32 8
  %17 = load i8, ptr %16, align 1
  %18 = icmp ne i8 %17, 0
  br i1 %18, label %56, label %19

19:                                               ; preds = %3
  store i32 0, ptr %9, align 4
  store i32 0, ptr %7, align 4
  br label %20

20:                                               ; preds = %52, %19
  %21 = load i32, ptr %7, align 4
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.Codebook, ptr %22, i32 0, i32 1
  %24 = load i32, ptr %23, align 4
  %25 = icmp slt i32 %21, %24
  br i1 %25, label %26, label %55

26:                                               ; preds = %20
  %27 = load ptr, ptr %4, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = load i32, ptr %7, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds i8, ptr %28, i64 %30
  %32 = load i8, ptr %31, align 1
  %33 = call i32 @include_in_sort(ptr noundef %27, i8 noundef zeroext %32) #4
  %34 = icmp ne i32 %33, 0
  br i1 %34, label %35, label %51

35:                                               ; preds = %26
  %36 = load ptr, ptr %4, align 8
  %37 = getelementptr inbounds %struct.Codebook, ptr %36, i32 0, i32 11
  %38 = load ptr, ptr %37, align 8
  %39 = load i32, ptr %7, align 4
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds i32, ptr %38, i64 %40
  %42 = load i32, ptr %41, align 4
  %43 = call i32 @bit_reverse(i32 noundef %42) #4
  %44 = load ptr, ptr %4, align 8
  %45 = getelementptr inbounds %struct.Codebook, ptr %44, i32 0, i32 13
  %46 = load ptr, ptr %45, align 8
  %47 = load i32, ptr %9, align 4
  %48 = add nsw i32 %47, 1
  store i32 %48, ptr %9, align 4
  %49 = sext i32 %47 to i64
  %50 = getelementptr inbounds i32, ptr %46, i64 %49
  store i32 %43, ptr %50, align 4
  br label %51

51:                                               ; preds = %35, %26
  br label %52

52:                                               ; preds = %51
  %53 = load i32, ptr %7, align 4
  %54 = add nsw i32 %53, 1
  store i32 %54, ptr %7, align 4
  br label %20, !llvm.loop !169

55:                                               ; preds = %20
  br label %82

56:                                               ; preds = %3
  store i32 0, ptr %7, align 4
  br label %57

57:                                               ; preds = %78, %56
  %58 = load i32, ptr %7, align 4
  %59 = load ptr, ptr %4, align 8
  %60 = getelementptr inbounds %struct.Codebook, ptr %59, i32 0, i32 15
  %61 = load i32, ptr %60, align 8
  %62 = icmp slt i32 %58, %61
  br i1 %62, label %63, label %81

63:                                               ; preds = %57
  %64 = load ptr, ptr %4, align 8
  %65 = getelementptr inbounds %struct.Codebook, ptr %64, i32 0, i32 11
  %66 = load ptr, ptr %65, align 8
  %67 = load i32, ptr %7, align 4
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds i32, ptr %66, i64 %68
  %70 = load i32, ptr %69, align 4
  %71 = call i32 @bit_reverse(i32 noundef %70) #4
  %72 = load ptr, ptr %4, align 8
  %73 = getelementptr inbounds %struct.Codebook, ptr %72, i32 0, i32 13
  %74 = load ptr, ptr %73, align 8
  %75 = load i32, ptr %7, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i32, ptr %74, i64 %76
  store i32 %71, ptr %77, align 4
  br label %78

78:                                               ; preds = %63
  %79 = load i32, ptr %7, align 4
  %80 = add nsw i32 %79, 1
  store i32 %80, ptr %7, align 4
  br label %57, !llvm.loop !170

81:                                               ; preds = %57
  br label %82

82:                                               ; preds = %81, %55
  %83 = load ptr, ptr %4, align 8
  %84 = getelementptr inbounds %struct.Codebook, ptr %83, i32 0, i32 13
  %85 = load ptr, ptr %84, align 8
  %86 = load ptr, ptr %4, align 8
  %87 = getelementptr inbounds %struct.Codebook, ptr %86, i32 0, i32 15
  %88 = load i32, ptr %87, align 8
  %89 = sext i32 %88 to i64
  call void @qsort(ptr noundef %85, i64 noundef %89, i64 noundef 4, ptr noundef @uint32_compare) #4
  %90 = load ptr, ptr %4, align 8
  %91 = getelementptr inbounds %struct.Codebook, ptr %90, i32 0, i32 13
  %92 = load ptr, ptr %91, align 8
  %93 = load ptr, ptr %4, align 8
  %94 = getelementptr inbounds %struct.Codebook, ptr %93, i32 0, i32 15
  %95 = load i32, ptr %94, align 8
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds i32, ptr %92, i64 %96
  store i32 -1, ptr %97, align 4
  %98 = load ptr, ptr %4, align 8
  %99 = getelementptr inbounds %struct.Codebook, ptr %98, i32 0, i32 8
  %100 = load i8, ptr %99, align 1
  %101 = zext i8 %100 to i32
  %102 = icmp ne i32 %101, 0
  br i1 %102, label %103, label %107

103:                                              ; preds = %82
  %104 = load ptr, ptr %4, align 8
  %105 = getelementptr inbounds %struct.Codebook, ptr %104, i32 0, i32 15
  %106 = load i32, ptr %105, align 8
  br label %111

107:                                              ; preds = %82
  %108 = load ptr, ptr %4, align 8
  %109 = getelementptr inbounds %struct.Codebook, ptr %108, i32 0, i32 1
  %110 = load i32, ptr %109, align 4
  br label %111

111:                                              ; preds = %107, %103
  %112 = phi i32 [ %106, %103 ], [ %110, %107 ]
  store i32 %112, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %113

113:                                              ; preds = %221, %111
  %114 = load i32, ptr %7, align 4
  %115 = load i32, ptr %8, align 4
  %116 = icmp slt i32 %114, %115
  br i1 %116, label %117, label %224

117:                                              ; preds = %113
  %118 = load ptr, ptr %4, align 8
  %119 = getelementptr inbounds %struct.Codebook, ptr %118, i32 0, i32 8
  %120 = load i8, ptr %119, align 1
  %121 = zext i8 %120 to i32
  %122 = icmp ne i32 %121, 0
  br i1 %122, label %123, label %134

123:                                              ; preds = %117
  %124 = load ptr, ptr %5, align 8
  %125 = load ptr, ptr %6, align 8
  %126 = load i32, ptr %7, align 4
  %127 = sext i32 %126 to i64
  %128 = getelementptr inbounds i32, ptr %125, i64 %127
  %129 = load i32, ptr %128, align 4
  %130 = zext i32 %129 to i64
  %131 = getelementptr inbounds i8, ptr %124, i64 %130
  %132 = load i8, ptr %131, align 1
  %133 = zext i8 %132 to i32
  br label %141

134:                                              ; preds = %117
  %135 = load ptr, ptr %5, align 8
  %136 = load i32, ptr %7, align 4
  %137 = sext i32 %136 to i64
  %138 = getelementptr inbounds i8, ptr %135, i64 %137
  %139 = load i8, ptr %138, align 1
  %140 = zext i8 %139 to i32
  br label %141

141:                                              ; preds = %134, %123
  %142 = phi i32 [ %133, %123 ], [ %140, %134 ]
  %143 = trunc i32 %142 to i8
  store i8 %143, ptr %10, align 1
  %144 = load ptr, ptr %4, align 8
  %145 = load i8, ptr %10, align 1
  %146 = call i32 @include_in_sort(ptr noundef %144, i8 noundef zeroext %145) #4
  %147 = icmp ne i32 %146, 0
  br i1 %147, label %148, label %220

148:                                              ; preds = %141
  %149 = load ptr, ptr %4, align 8
  %150 = getelementptr inbounds %struct.Codebook, ptr %149, i32 0, i32 11
  %151 = load ptr, ptr %150, align 8
  %152 = load i32, ptr %7, align 4
  %153 = sext i32 %152 to i64
  %154 = getelementptr inbounds i32, ptr %151, i64 %153
  %155 = load i32, ptr %154, align 4
  %156 = call i32 @bit_reverse(i32 noundef %155) #4
  store i32 %156, ptr %11, align 4
  store i32 0, ptr %12, align 4
  %157 = load ptr, ptr %4, align 8
  %158 = getelementptr inbounds %struct.Codebook, ptr %157, i32 0, i32 15
  %159 = load i32, ptr %158, align 8
  store i32 %159, ptr %13, align 4
  br label %160

160:                                              ; preds = %186, %148
  %161 = load i32, ptr %13, align 4
  %162 = icmp sgt i32 %161, 1
  br i1 %162, label %163, label %187

163:                                              ; preds = %160
  %164 = load i32, ptr %12, align 4
  %165 = load i32, ptr %13, align 4
  %166 = ashr i32 %165, 1
  %167 = add nsw i32 %164, %166
  store i32 %167, ptr %14, align 4
  %168 = load ptr, ptr %4, align 8
  %169 = getelementptr inbounds %struct.Codebook, ptr %168, i32 0, i32 13
  %170 = load ptr, ptr %169, align 8
  %171 = load i32, ptr %14, align 4
  %172 = sext i32 %171 to i64
  %173 = getelementptr inbounds i32, ptr %170, i64 %172
  %174 = load i32, ptr %173, align 4
  %175 = load i32, ptr %11, align 4
  %176 = icmp ule i32 %174, %175
  br i1 %176, label %177, label %183

177:                                              ; preds = %163
  %178 = load i32, ptr %14, align 4
  store i32 %178, ptr %12, align 4
  %179 = load i32, ptr %13, align 4
  %180 = ashr i32 %179, 1
  %181 = load i32, ptr %13, align 4
  %182 = sub nsw i32 %181, %180
  store i32 %182, ptr %13, align 4
  br label %186

183:                                              ; preds = %163
  %184 = load i32, ptr %13, align 4
  %185 = ashr i32 %184, 1
  store i32 %185, ptr %13, align 4
  br label %186

186:                                              ; preds = %183, %177
  br label %160, !llvm.loop !171

187:                                              ; preds = %160
  %188 = load ptr, ptr %4, align 8
  %189 = getelementptr inbounds %struct.Codebook, ptr %188, i32 0, i32 8
  %190 = load i8, ptr %189, align 1
  %191 = icmp ne i8 %190, 0
  br i1 %191, label %192, label %211

192:                                              ; preds = %187
  %193 = load ptr, ptr %6, align 8
  %194 = load i32, ptr %7, align 4
  %195 = sext i32 %194 to i64
  %196 = getelementptr inbounds i32, ptr %193, i64 %195
  %197 = load i32, ptr %196, align 4
  %198 = load ptr, ptr %4, align 8
  %199 = getelementptr inbounds %struct.Codebook, ptr %198, i32 0, i32 14
  %200 = load ptr, ptr %199, align 8
  %201 = load i32, ptr %12, align 4
  %202 = sext i32 %201 to i64
  %203 = getelementptr inbounds i32, ptr %200, i64 %202
  store i32 %197, ptr %203, align 4
  %204 = load i8, ptr %10, align 1
  %205 = load ptr, ptr %4, align 8
  %206 = getelementptr inbounds %struct.Codebook, ptr %205, i32 0, i32 2
  %207 = load ptr, ptr %206, align 8
  %208 = load i32, ptr %12, align 4
  %209 = sext i32 %208 to i64
  %210 = getelementptr inbounds i8, ptr %207, i64 %209
  store i8 %204, ptr %210, align 1
  br label %219

211:                                              ; preds = %187
  %212 = load i32, ptr %7, align 4
  %213 = load ptr, ptr %4, align 8
  %214 = getelementptr inbounds %struct.Codebook, ptr %213, i32 0, i32 14
  %215 = load ptr, ptr %214, align 8
  %216 = load i32, ptr %12, align 4
  %217 = sext i32 %216 to i64
  %218 = getelementptr inbounds i32, ptr %215, i64 %217
  store i32 %212, ptr %218, align 4
  br label %219

219:                                              ; preds = %211, %192
  br label %220

220:                                              ; preds = %219, %141
  br label %221

221:                                              ; preds = %220
  %222 = load i32, ptr %7, align 4
  %223 = add nsw i32 %222, 1
  store i32 %223, ptr %7, align 4
  br label %113, !llvm.loop !172

224:                                              ; preds = %113
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @compute_accelerated_huffman(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %3, align 4
  br label %6

6:                                                ; preds = %15, %1
  %7 = load i32, ptr %3, align 4
  %8 = icmp slt i32 %7, 1024
  br i1 %8, label %9, label %18

9:                                                ; preds = %6
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds %struct.Codebook, ptr %10, i32 0, i32 12
  %12 = load i32, ptr %3, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [1024 x i16], ptr %11, i64 0, i64 %13
  store i16 -1, ptr %14, align 2
  br label %15

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, ptr %3, align 4
  br label %6, !llvm.loop !173

18:                                               ; preds = %6
  %19 = load ptr, ptr %2, align 8
  %20 = getelementptr inbounds %struct.Codebook, ptr %19, i32 0, i32 8
  %21 = load i8, ptr %20, align 1
  %22 = zext i8 %21 to i32
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %24, label %28

24:                                               ; preds = %18
  %25 = load ptr, ptr %2, align 8
  %26 = getelementptr inbounds %struct.Codebook, ptr %25, i32 0, i32 15
  %27 = load i32, ptr %26, align 8
  br label %32

28:                                               ; preds = %18
  %29 = load ptr, ptr %2, align 8
  %30 = getelementptr inbounds %struct.Codebook, ptr %29, i32 0, i32 1
  %31 = load i32, ptr %30, align 4
  br label %32

32:                                               ; preds = %28, %24
  %33 = phi i32 [ %27, %24 ], [ %31, %28 ]
  store i32 %33, ptr %4, align 4
  %34 = load i32, ptr %4, align 4
  %35 = icmp sgt i32 %34, 32767
  br i1 %35, label %36, label %37

36:                                               ; preds = %32
  store i32 32767, ptr %4, align 4
  br label %37

37:                                               ; preds = %36, %32
  store i32 0, ptr %3, align 4
  br label %38

38:                                               ; preds = %101, %37
  %39 = load i32, ptr %3, align 4
  %40 = load i32, ptr %4, align 4
  %41 = icmp slt i32 %39, %40
  br i1 %41, label %42, label %104

42:                                               ; preds = %38
  %43 = load ptr, ptr %2, align 8
  %44 = getelementptr inbounds %struct.Codebook, ptr %43, i32 0, i32 2
  %45 = load ptr, ptr %44, align 8
  %46 = load i32, ptr %3, align 4
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds i8, ptr %45, i64 %47
  %49 = load i8, ptr %48, align 1
  %50 = zext i8 %49 to i32
  %51 = icmp sle i32 %50, 10
  br i1 %51, label %52, label %100

52:                                               ; preds = %42
  %53 = load ptr, ptr %2, align 8
  %54 = getelementptr inbounds %struct.Codebook, ptr %53, i32 0, i32 8
  %55 = load i8, ptr %54, align 1
  %56 = zext i8 %55 to i32
  %57 = icmp ne i32 %56, 0
  br i1 %57, label %58, label %67

58:                                               ; preds = %52
  %59 = load ptr, ptr %2, align 8
  %60 = getelementptr inbounds %struct.Codebook, ptr %59, i32 0, i32 13
  %61 = load ptr, ptr %60, align 8
  %62 = load i32, ptr %3, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds i32, ptr %61, i64 %63
  %65 = load i32, ptr %64, align 4
  %66 = call i32 @bit_reverse(i32 noundef %65) #4
  br label %75

67:                                               ; preds = %52
  %68 = load ptr, ptr %2, align 8
  %69 = getelementptr inbounds %struct.Codebook, ptr %68, i32 0, i32 11
  %70 = load ptr, ptr %69, align 8
  %71 = load i32, ptr %3, align 4
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds i32, ptr %70, i64 %72
  %74 = load i32, ptr %73, align 4
  br label %75

75:                                               ; preds = %67, %58
  %76 = phi i32 [ %66, %58 ], [ %74, %67 ]
  store i32 %76, ptr %5, align 4
  br label %77

77:                                               ; preds = %80, %75
  %78 = load i32, ptr %5, align 4
  %79 = icmp ult i32 %78, 1024
  br i1 %79, label %80, label %99

80:                                               ; preds = %77
  %81 = load i32, ptr %3, align 4
  %82 = trunc i32 %81 to i16
  %83 = load ptr, ptr %2, align 8
  %84 = getelementptr inbounds %struct.Codebook, ptr %83, i32 0, i32 12
  %85 = load i32, ptr %5, align 4
  %86 = zext i32 %85 to i64
  %87 = getelementptr inbounds [1024 x i16], ptr %84, i64 0, i64 %86
  store i16 %82, ptr %87, align 2
  %88 = load ptr, ptr %2, align 8
  %89 = getelementptr inbounds %struct.Codebook, ptr %88, i32 0, i32 2
  %90 = load ptr, ptr %89, align 8
  %91 = load i32, ptr %3, align 4
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds i8, ptr %90, i64 %92
  %94 = load i8, ptr %93, align 1
  %95 = zext i8 %94 to i32
  %96 = shl i32 1, %95
  %97 = load i32, ptr %5, align 4
  %98 = add i32 %97, %96
  store i32 %98, ptr %5, align 4
  br label %77, !llvm.loop !174

99:                                               ; preds = %77
  br label %100

100:                                              ; preds = %99, %42
  br label %101

101:                                              ; preds = %100
  %102 = load i32, ptr %3, align 4
  %103 = add nsw i32 %102, 1
  store i32 %103, ptr %3, align 4
  br label %38, !llvm.loop !175

104:                                              ; preds = %38
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @float32_unpack(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca double, align 8
  store i32 %0, ptr %2, align 4
  %7 = load i32, ptr %2, align 4
  %8 = and i32 %7, 2097151
  store i32 %8, ptr %3, align 4
  %9 = load i32, ptr %2, align 4
  %10 = and i32 %9, -2147483648
  store i32 %10, ptr %4, align 4
  %11 = load i32, ptr %2, align 4
  %12 = and i32 %11, 2145386496
  %13 = lshr i32 %12, 21
  store i32 %13, ptr %5, align 4
  %14 = load i32, ptr %4, align 4
  %15 = icmp ne i32 %14, 0
  br i1 %15, label %16, label %20

16:                                               ; preds = %1
  %17 = load i32, ptr %3, align 4
  %18 = uitofp i32 %17 to double
  %19 = fneg double %18
  br label %23

20:                                               ; preds = %1
  %21 = load i32, ptr %3, align 4
  %22 = uitofp i32 %21 to double
  br label %23

23:                                               ; preds = %20, %16
  %24 = phi double [ %19, %16 ], [ %22, %20 ]
  store double %24, ptr %6, align 8
  %25 = load double, ptr %6, align 8
  %26 = fptrunc double %25 to float
  %27 = fpext float %26 to double
  %28 = load i32, ptr %5, align 4
  %29 = sub nsw i32 %28, 788
  %30 = call double @ldexp(double noundef %27, i32 noundef %29) #4
  %31 = fptrunc double %30 to float
  ret float %31
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @lookup1_values(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca double, align 8
  %7 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  %8 = load i32, ptr %4, align 4
  %9 = sitofp i32 %8 to double
  store double %9, ptr %6, align 8
  %10 = load double, ptr %6, align 8
  %11 = call double @log(double noundef %10) #4
  %12 = load i32, ptr %5, align 4
  %13 = sitofp i32 %12 to double
  %14 = fdiv double %11, %13
  %15 = call double @exp(double noundef %14) #4
  %16 = call double @floor(double noundef %15) #4
  %17 = fptosi double %16 to i32
  store i32 %17, ptr %7, align 4
  %18 = load i32, ptr %7, align 4
  %19 = sitofp i32 %18 to double
  %20 = fadd double %19, 1.000000e+00
  %21 = load i32, ptr %5, align 4
  %22 = sitofp i32 %21 to double
  %23 = call double @pow(double noundef %20, double noundef %22) #4
  %24 = call double @floor(double noundef %23) #4
  %25 = load double, ptr %6, align 8
  %26 = fcmp ole double %24, %25
  br i1 %26, label %27, label %30

27:                                               ; preds = %2
  %28 = load i32, ptr %7, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, ptr %7, align 4
  br label %30

30:                                               ; preds = %27, %2
  %31 = load i32, ptr %7, align 4
  %32 = sitofp i32 %31 to double
  %33 = fadd double %32, 1.000000e+00
  %34 = load i32, ptr %5, align 4
  %35 = sitofp i32 %34 to double
  %36 = call double @pow(double noundef %33, double noundef %35) #4
  %37 = load double, ptr %6, align 8
  %38 = fcmp ole double %36, %37
  br i1 %38, label %39, label %40

39:                                               ; preds = %30
  store i32 -1, ptr %3, align 4
  br label %52

40:                                               ; preds = %30
  %41 = load i32, ptr %7, align 4
  %42 = sitofp i32 %41 to double
  %43 = load i32, ptr %5, align 4
  %44 = sitofp i32 %43 to double
  %45 = call double @pow(double noundef %42, double noundef %44) #4
  %46 = call double @floor(double noundef %45) #4
  %47 = load double, ptr %6, align 8
  %48 = fcmp ogt double %46, %47
  br i1 %48, label %49, label %50

49:                                               ; preds = %40
  store i32 -1, ptr %3, align 4
  br label %52

50:                                               ; preds = %40
  %51 = load i32, ptr %7, align 4
  store i32 %51, ptr %3, align 4
  br label %52

52:                                               ; preds = %50, %49, %39
  %53 = load i32, ptr %3, align 4
  ret i32 %53
}

declare dso_local void @qsort(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @point_compare(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = load ptr, ptr %3, align 8
  store ptr %7, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  store ptr %8, ptr %6, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %9, i32 0, i32 0
  %11 = load i16, ptr %10, align 2
  %12 = zext i16 %11 to i32
  %13 = load ptr, ptr %6, align 8
  %14 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %13, i32 0, i32 0
  %15 = load i16, ptr %14, align 2
  %16 = zext i16 %15 to i32
  %17 = icmp slt i32 %12, %16
  br i1 %17, label %18, label %19

18:                                               ; preds = %2
  br label %30

19:                                               ; preds = %2
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %20, i32 0, i32 0
  %22 = load i16, ptr %21, align 2
  %23 = zext i16 %22 to i32
  %24 = load ptr, ptr %6, align 8
  %25 = getelementptr inbounds %struct.stbv__floor_ordering, ptr %24, i32 0, i32 0
  %26 = load i16, ptr %25, align 2
  %27 = zext i16 %26 to i32
  %28 = icmp sgt i32 %23, %27
  %29 = zext i1 %28 to i32
  br label %30

30:                                               ; preds = %19, %18
  %31 = phi i32 [ -1, %18 ], [ %29, %19 ]
  ret i32 %31
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @neighbors(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  store i32 -1, ptr %9, align 4
  store i32 65536, ptr %10, align 4
  store i32 0, ptr %11, align 4
  br label %12

12:                                               ; preds = %81, %4
  %13 = load i32, ptr %11, align 4
  %14 = load i32, ptr %6, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %16, label %84

16:                                               ; preds = %12
  %17 = load ptr, ptr %5, align 8
  %18 = load i32, ptr %11, align 4
  %19 = sext i32 %18 to i64
  %20 = getelementptr inbounds i16, ptr %17, i64 %19
  %21 = load i16, ptr %20, align 2
  %22 = zext i16 %21 to i32
  %23 = load i32, ptr %9, align 4
  %24 = icmp sgt i32 %22, %23
  br i1 %24, label %25, label %48

25:                                               ; preds = %16
  %26 = load ptr, ptr %5, align 8
  %27 = load i32, ptr %11, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds i16, ptr %26, i64 %28
  %30 = load i16, ptr %29, align 2
  %31 = zext i16 %30 to i32
  %32 = load ptr, ptr %5, align 8
  %33 = load i32, ptr %6, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds i16, ptr %32, i64 %34
  %36 = load i16, ptr %35, align 2
  %37 = zext i16 %36 to i32
  %38 = icmp slt i32 %31, %37
  br i1 %38, label %39, label %48

39:                                               ; preds = %25
  %40 = load i32, ptr %11, align 4
  %41 = load ptr, ptr %7, align 8
  store i32 %40, ptr %41, align 4
  %42 = load ptr, ptr %5, align 8
  %43 = load i32, ptr %11, align 4
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds i16, ptr %42, i64 %44
  %46 = load i16, ptr %45, align 2
  %47 = zext i16 %46 to i32
  store i32 %47, ptr %9, align 4
  br label %48

48:                                               ; preds = %39, %25, %16
  %49 = load ptr, ptr %5, align 8
  %50 = load i32, ptr %11, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i16, ptr %49, i64 %51
  %53 = load i16, ptr %52, align 2
  %54 = zext i16 %53 to i32
  %55 = load i32, ptr %10, align 4
  %56 = icmp slt i32 %54, %55
  br i1 %56, label %57, label %80

57:                                               ; preds = %48
  %58 = load ptr, ptr %5, align 8
  %59 = load i32, ptr %11, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds i16, ptr %58, i64 %60
  %62 = load i16, ptr %61, align 2
  %63 = zext i16 %62 to i32
  %64 = load ptr, ptr %5, align 8
  %65 = load i32, ptr %6, align 4
  %66 = sext i32 %65 to i64
  %67 = getelementptr inbounds i16, ptr %64, i64 %66
  %68 = load i16, ptr %67, align 2
  %69 = zext i16 %68 to i32
  %70 = icmp sgt i32 %63, %69
  br i1 %70, label %71, label %80

71:                                               ; preds = %57
  %72 = load i32, ptr %11, align 4
  %73 = load ptr, ptr %8, align 8
  store i32 %72, ptr %73, align 4
  %74 = load ptr, ptr %5, align 8
  %75 = load i32, ptr %11, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i16, ptr %74, i64 %76
  %78 = load i16, ptr %77, align 2
  %79 = zext i16 %78 to i32
  store i32 %79, ptr %10, align 4
  br label %80

80:                                               ; preds = %71, %57, %48
  br label %81

81:                                               ; preds = %80
  %82 = load i32, ptr %11, align 4
  %83 = add nsw i32 %82, 1
  store i32 %83, ptr %11, align 4
  br label %12, !llvm.loop !176

84:                                               ; preds = %12
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @init_blocksize(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %11 = load i32, ptr %7, align 4
  %12 = ashr i32 %11, 1
  store i32 %12, ptr %8, align 4
  %13 = load i32, ptr %7, align 4
  %14 = ashr i32 %13, 2
  store i32 %14, ptr %9, align 4
  %15 = load i32, ptr %7, align 4
  %16 = ashr i32 %15, 3
  store i32 %16, ptr %10, align 4
  %17 = load ptr, ptr %5, align 8
  %18 = load i32, ptr %8, align 4
  %19 = sext i32 %18 to i64
  %20 = mul i64 4, %19
  %21 = trunc i64 %20 to i32
  %22 = call ptr @setup_malloc(ptr noundef %17, i32 noundef %21) #4
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds %struct.stb_vorbis, ptr %23, i32 0, i32 49
  %25 = load i32, ptr %6, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds [2 x ptr], ptr %24, i64 0, i64 %26
  store ptr %22, ptr %27, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = load i32, ptr %8, align 4
  %30 = sext i32 %29 to i64
  %31 = mul i64 4, %30
  %32 = trunc i64 %31 to i32
  %33 = call ptr @setup_malloc(ptr noundef %28, i32 noundef %32) #4
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds %struct.stb_vorbis, ptr %34, i32 0, i32 50
  %36 = load i32, ptr %6, align 4
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds [2 x ptr], ptr %35, i64 0, i64 %37
  store ptr %33, ptr %38, align 8
  %39 = load ptr, ptr %5, align 8
  %40 = load i32, ptr %9, align 4
  %41 = sext i32 %40 to i64
  %42 = mul i64 4, %41
  %43 = trunc i64 %42 to i32
  %44 = call ptr @setup_malloc(ptr noundef %39, i32 noundef %43) #4
  %45 = load ptr, ptr %5, align 8
  %46 = getelementptr inbounds %struct.stb_vorbis, ptr %45, i32 0, i32 51
  %47 = load i32, ptr %6, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds [2 x ptr], ptr %46, i64 0, i64 %48
  store ptr %44, ptr %49, align 8
  %50 = load ptr, ptr %5, align 8
  %51 = getelementptr inbounds %struct.stb_vorbis, ptr %50, i32 0, i32 49
  %52 = load i32, ptr %6, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds [2 x ptr], ptr %51, i64 0, i64 %53
  %55 = load ptr, ptr %54, align 8
  %56 = icmp ne ptr %55, null
  br i1 %56, label %57, label %73

57:                                               ; preds = %3
  %58 = load ptr, ptr %5, align 8
  %59 = getelementptr inbounds %struct.stb_vorbis, ptr %58, i32 0, i32 50
  %60 = load i32, ptr %6, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds [2 x ptr], ptr %59, i64 0, i64 %61
  %63 = load ptr, ptr %62, align 8
  %64 = icmp ne ptr %63, null
  br i1 %64, label %65, label %73

65:                                               ; preds = %57
  %66 = load ptr, ptr %5, align 8
  %67 = getelementptr inbounds %struct.stb_vorbis, ptr %66, i32 0, i32 51
  %68 = load i32, ptr %6, align 4
  %69 = sext i32 %68 to i64
  %70 = getelementptr inbounds [2 x ptr], ptr %67, i64 0, i64 %69
  %71 = load ptr, ptr %70, align 8
  %72 = icmp ne ptr %71, null
  br i1 %72, label %76, label %73

73:                                               ; preds = %65, %57, %3
  %74 = load ptr, ptr %5, align 8
  %75 = call i32 @error(ptr noundef %74, i32 noundef 3) #4
  store i32 %75, ptr %4, align 4
  br label %154

76:                                               ; preds = %65
  %77 = load i32, ptr %7, align 4
  %78 = load ptr, ptr %5, align 8
  %79 = getelementptr inbounds %struct.stb_vorbis, ptr %78, i32 0, i32 49
  %80 = load i32, ptr %6, align 4
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds [2 x ptr], ptr %79, i64 0, i64 %81
  %83 = load ptr, ptr %82, align 8
  %84 = load ptr, ptr %5, align 8
  %85 = getelementptr inbounds %struct.stb_vorbis, ptr %84, i32 0, i32 50
  %86 = load i32, ptr %6, align 4
  %87 = sext i32 %86 to i64
  %88 = getelementptr inbounds [2 x ptr], ptr %85, i64 0, i64 %87
  %89 = load ptr, ptr %88, align 8
  %90 = load ptr, ptr %5, align 8
  %91 = getelementptr inbounds %struct.stb_vorbis, ptr %90, i32 0, i32 51
  %92 = load i32, ptr %6, align 4
  %93 = sext i32 %92 to i64
  %94 = getelementptr inbounds [2 x ptr], ptr %91, i64 0, i64 %93
  %95 = load ptr, ptr %94, align 8
  call void @compute_twiddle_factors(i32 noundef %77, ptr noundef %83, ptr noundef %89, ptr noundef %95) #4
  %96 = load ptr, ptr %5, align 8
  %97 = load i32, ptr %8, align 4
  %98 = sext i32 %97 to i64
  %99 = mul i64 4, %98
  %100 = trunc i64 %99 to i32
  %101 = call ptr @setup_malloc(ptr noundef %96, i32 noundef %100) #4
  %102 = load ptr, ptr %5, align 8
  %103 = getelementptr inbounds %struct.stb_vorbis, ptr %102, i32 0, i32 52
  %104 = load i32, ptr %6, align 4
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds [2 x ptr], ptr %103, i64 0, i64 %105
  store ptr %101, ptr %106, align 8
  %107 = load ptr, ptr %5, align 8
  %108 = getelementptr inbounds %struct.stb_vorbis, ptr %107, i32 0, i32 52
  %109 = load i32, ptr %6, align 4
  %110 = sext i32 %109 to i64
  %111 = getelementptr inbounds [2 x ptr], ptr %108, i64 0, i64 %110
  %112 = load ptr, ptr %111, align 8
  %113 = icmp ne ptr %112, null
  br i1 %113, label %117, label %114

114:                                              ; preds = %76
  %115 = load ptr, ptr %5, align 8
  %116 = call i32 @error(ptr noundef %115, i32 noundef 3) #4
  store i32 %116, ptr %4, align 4
  br label %154

117:                                              ; preds = %76
  %118 = load i32, ptr %7, align 4
  %119 = load ptr, ptr %5, align 8
  %120 = getelementptr inbounds %struct.stb_vorbis, ptr %119, i32 0, i32 52
  %121 = load i32, ptr %6, align 4
  %122 = sext i32 %121 to i64
  %123 = getelementptr inbounds [2 x ptr], ptr %120, i64 0, i64 %122
  %124 = load ptr, ptr %123, align 8
  call void @compute_window(i32 noundef %118, ptr noundef %124) #4
  %125 = load ptr, ptr %5, align 8
  %126 = load i32, ptr %10, align 4
  %127 = sext i32 %126 to i64
  %128 = mul i64 2, %127
  %129 = trunc i64 %128 to i32
  %130 = call ptr @setup_malloc(ptr noundef %125, i32 noundef %129) #4
  %131 = load ptr, ptr %5, align 8
  %132 = getelementptr inbounds %struct.stb_vorbis, ptr %131, i32 0, i32 53
  %133 = load i32, ptr %6, align 4
  %134 = sext i32 %133 to i64
  %135 = getelementptr inbounds [2 x ptr], ptr %132, i64 0, i64 %134
  store ptr %130, ptr %135, align 8
  %136 = load ptr, ptr %5, align 8
  %137 = getelementptr inbounds %struct.stb_vorbis, ptr %136, i32 0, i32 53
  %138 = load i32, ptr %6, align 4
  %139 = sext i32 %138 to i64
  %140 = getelementptr inbounds [2 x ptr], ptr %137, i64 0, i64 %139
  %141 = load ptr, ptr %140, align 8
  %142 = icmp ne ptr %141, null
  br i1 %142, label %146, label %143

143:                                              ; preds = %117
  %144 = load ptr, ptr %5, align 8
  %145 = call i32 @error(ptr noundef %144, i32 noundef 3) #4
  store i32 %145, ptr %4, align 4
  br label %154

146:                                              ; preds = %117
  %147 = load i32, ptr %7, align 4
  %148 = load ptr, ptr %5, align 8
  %149 = getelementptr inbounds %struct.stb_vorbis, ptr %148, i32 0, i32 53
  %150 = load i32, ptr %6, align 4
  %151 = sext i32 %150 to i64
  %152 = getelementptr inbounds [2 x ptr], ptr %149, i64 0, i64 %151
  %153 = load ptr, ptr %152, align 8
  call void @compute_bitreverse(i32 noundef %147, ptr noundef %153) #4
  store i32 1, ptr %4, align 4
  br label %154

154:                                              ; preds = %146, %143, %114, %73
  %155 = load i32, ptr %4, align 4
  ret i32 %155
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @add_entry(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store ptr %5, ptr %12, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = getelementptr inbounds %struct.Codebook, ptr %13, i32 0, i32 8
  %15 = load i8, ptr %14, align 1
  %16 = icmp ne i8 %15, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %6
  %18 = load i32, ptr %8, align 4
  %19 = load ptr, ptr %7, align 8
  %20 = getelementptr inbounds %struct.Codebook, ptr %19, i32 0, i32 11
  %21 = load ptr, ptr %20, align 8
  %22 = load i32, ptr %9, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds i32, ptr %21, i64 %23
  store i32 %18, ptr %24, align 4
  br label %46

25:                                               ; preds = %6
  %26 = load i32, ptr %8, align 4
  %27 = load ptr, ptr %7, align 8
  %28 = getelementptr inbounds %struct.Codebook, ptr %27, i32 0, i32 11
  %29 = load ptr, ptr %28, align 8
  %30 = load i32, ptr %10, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds i32, ptr %29, i64 %31
  store i32 %26, ptr %32, align 4
  %33 = load i32, ptr %11, align 4
  %34 = trunc i32 %33 to i8
  %35 = load ptr, ptr %7, align 8
  %36 = getelementptr inbounds %struct.Codebook, ptr %35, i32 0, i32 2
  %37 = load ptr, ptr %36, align 8
  %38 = load i32, ptr %10, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i8, ptr %37, i64 %39
  store i8 %34, ptr %40, align 1
  %41 = load i32, ptr %9, align 4
  %42 = load ptr, ptr %12, align 8
  %43 = load i32, ptr %10, align 4
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds i32, ptr %42, i64 %44
  store i32 %41, ptr %45, align 4
  br label %46

46:                                               ; preds = %25, %17
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @include_in_sort(ptr noundef %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store i8 %1, ptr %5, align 1
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds %struct.Codebook, ptr %6, i32 0, i32 8
  %8 = load i8, ptr %7, align 1
  %9 = icmp ne i8 %8, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %2
  store i32 1, ptr %3, align 4
  br label %22

11:                                               ; preds = %2
  %12 = load i8, ptr %5, align 1
  %13 = zext i8 %12 to i32
  %14 = icmp eq i32 %13, 255
  br i1 %14, label %15, label %16

15:                                               ; preds = %11
  store i32 0, ptr %3, align 4
  br label %22

16:                                               ; preds = %11
  %17 = load i8, ptr %5, align 1
  %18 = zext i8 %17 to i32
  %19 = icmp sgt i32 %18, 10
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  store i32 1, ptr %3, align 4
  br label %22

21:                                               ; preds = %16
  store i32 0, ptr %3, align 4
  br label %22

22:                                               ; preds = %21, %20, %15, %10
  %23 = load i32, ptr %3, align 4
  ret i32 %23
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @uint32_compare(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = load i32, ptr %7, align 4
  store i32 %8, ptr %5, align 4
  %9 = load ptr, ptr %4, align 8
  %10 = load i32, ptr %9, align 4
  store i32 %10, ptr %6, align 4
  %11 = load i32, ptr %5, align 4
  %12 = load i32, ptr %6, align 4
  %13 = icmp ult i32 %11, %12
  br i1 %13, label %14, label %15

14:                                               ; preds = %2
  br label %20

15:                                               ; preds = %2
  %16 = load i32, ptr %5, align 4
  %17 = load i32, ptr %6, align 4
  %18 = icmp ugt i32 %16, %17
  %19 = zext i1 %18 to i32
  br label %20

20:                                               ; preds = %15, %14
  %21 = phi i32 [ -1, %14 ], [ %19, %15 ]
  ret i32 %21
}

declare dso_local double @ldexp(double noundef, i32 noundef) #2

declare dso_local double @floor(double noundef) #2

declare dso_local double @exp(double noundef) #2

declare dso_local double @log(double noundef) #2

declare dso_local double @pow(double noundef, double noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @compute_twiddle_factors(i32 noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store i32 %0, ptr %5, align 4
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %13 = load i32, ptr %5, align 4
  %14 = ashr i32 %13, 2
  store i32 %14, ptr %9, align 4
  %15 = load i32, ptr %5, align 4
  %16 = ashr i32 %15, 3
  store i32 %16, ptr %10, align 4
  store i32 0, ptr %12, align 4
  store i32 0, ptr %11, align 4
  br label %17

17:                                               ; preds = %81, %4
  %18 = load i32, ptr %11, align 4
  %19 = load i32, ptr %9, align 4
  %20 = icmp slt i32 %18, %19
  br i1 %20, label %21, label %86

21:                                               ; preds = %17
  %22 = load i32, ptr %11, align 4
  %23 = mul nsw i32 4, %22
  %24 = sitofp i32 %23 to double
  %25 = fmul double %24, 0x400921FB54442D18
  %26 = load i32, ptr %5, align 4
  %27 = sitofp i32 %26 to double
  %28 = fdiv double %25, %27
  %29 = call double @cos(double noundef %28) #4
  %30 = fptrunc double %29 to float
  %31 = load ptr, ptr %6, align 8
  %32 = load i32, ptr %12, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds float, ptr %31, i64 %33
  store float %30, ptr %34, align 4
  %35 = load i32, ptr %11, align 4
  %36 = mul nsw i32 4, %35
  %37 = sitofp i32 %36 to double
  %38 = fmul double %37, 0x400921FB54442D18
  %39 = load i32, ptr %5, align 4
  %40 = sitofp i32 %39 to double
  %41 = fdiv double %38, %40
  %42 = call double @sin(double noundef %41) #4
  %43 = fneg double %42
  %44 = fptrunc double %43 to float
  %45 = load ptr, ptr %6, align 8
  %46 = load i32, ptr %12, align 4
  %47 = add nsw i32 %46, 1
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds float, ptr %45, i64 %48
  store float %44, ptr %49, align 4
  %50 = load i32, ptr %12, align 4
  %51 = add nsw i32 %50, 1
  %52 = sitofp i32 %51 to double
  %53 = fmul double %52, 0x400921FB54442D18
  %54 = load i32, ptr %5, align 4
  %55 = sitofp i32 %54 to double
  %56 = fdiv double %53, %55
  %57 = fdiv double %56, 2.000000e+00
  %58 = call double @cos(double noundef %57) #4
  %59 = fptrunc double %58 to float
  %60 = fmul float %59, 5.000000e-01
  %61 = load ptr, ptr %7, align 8
  %62 = load i32, ptr %12, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds float, ptr %61, i64 %63
  store float %60, ptr %64, align 4
  %65 = load i32, ptr %12, align 4
  %66 = add nsw i32 %65, 1
  %67 = sitofp i32 %66 to double
  %68 = fmul double %67, 0x400921FB54442D18
  %69 = load i32, ptr %5, align 4
  %70 = sitofp i32 %69 to double
  %71 = fdiv double %68, %70
  %72 = fdiv double %71, 2.000000e+00
  %73 = call double @sin(double noundef %72) #4
  %74 = fptrunc double %73 to float
  %75 = fmul float %74, 5.000000e-01
  %76 = load ptr, ptr %7, align 8
  %77 = load i32, ptr %12, align 4
  %78 = add nsw i32 %77, 1
  %79 = sext i32 %78 to i64
  %80 = getelementptr inbounds float, ptr %76, i64 %79
  store float %75, ptr %80, align 4
  br label %81

81:                                               ; preds = %21
  %82 = load i32, ptr %11, align 4
  %83 = add nsw i32 %82, 1
  store i32 %83, ptr %11, align 4
  %84 = load i32, ptr %12, align 4
  %85 = add nsw i32 %84, 2
  store i32 %85, ptr %12, align 4
  br label %17, !llvm.loop !177

86:                                               ; preds = %17
  store i32 0, ptr %12, align 4
  store i32 0, ptr %11, align 4
  br label %87

87:                                               ; preds = %122, %86
  %88 = load i32, ptr %11, align 4
  %89 = load i32, ptr %10, align 4
  %90 = icmp slt i32 %88, %89
  br i1 %90, label %91, label %127

91:                                               ; preds = %87
  %92 = load i32, ptr %12, align 4
  %93 = add nsw i32 %92, 1
  %94 = mul nsw i32 2, %93
  %95 = sitofp i32 %94 to double
  %96 = fmul double %95, 0x400921FB54442D18
  %97 = load i32, ptr %5, align 4
  %98 = sitofp i32 %97 to double
  %99 = fdiv double %96, %98
  %100 = call double @cos(double noundef %99) #4
  %101 = fptrunc double %100 to float
  %102 = load ptr, ptr %8, align 8
  %103 = load i32, ptr %12, align 4
  %104 = sext i32 %103 to i64
  %105 = getelementptr inbounds float, ptr %102, i64 %104
  store float %101, ptr %105, align 4
  %106 = load i32, ptr %12, align 4
  %107 = add nsw i32 %106, 1
  %108 = mul nsw i32 2, %107
  %109 = sitofp i32 %108 to double
  %110 = fmul double %109, 0x400921FB54442D18
  %111 = load i32, ptr %5, align 4
  %112 = sitofp i32 %111 to double
  %113 = fdiv double %110, %112
  %114 = call double @sin(double noundef %113) #4
  %115 = fneg double %114
  %116 = fptrunc double %115 to float
  %117 = load ptr, ptr %8, align 8
  %118 = load i32, ptr %12, align 4
  %119 = add nsw i32 %118, 1
  %120 = sext i32 %119 to i64
  %121 = getelementptr inbounds float, ptr %117, i64 %120
  store float %116, ptr %121, align 4
  br label %122

122:                                              ; preds = %91
  %123 = load i32, ptr %11, align 4
  %124 = add nsw i32 %123, 1
  store i32 %124, ptr %11, align 4
  %125 = load i32, ptr %12, align 4
  %126 = add nsw i32 %125, 2
  store i32 %126, ptr %12, align 4
  br label %87, !llvm.loop !178

127:                                              ; preds = %87
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @compute_window(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store ptr %1, ptr %4, align 8
  %7 = load i32, ptr %3, align 4
  %8 = ashr i32 %7, 1
  store i32 %8, ptr %5, align 4
  store i32 0, ptr %6, align 4
  br label %9

9:                                                ; preds = %34, %2
  %10 = load i32, ptr %6, align 4
  %11 = load i32, ptr %5, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %13, label %37

13:                                               ; preds = %9
  %14 = load i32, ptr %6, align 4
  %15 = sub nsw i32 %14, 0
  %16 = sitofp i32 %15 to double
  %17 = fadd double %16, 5.000000e-01
  %18 = load i32, ptr %5, align 4
  %19 = sitofp i32 %18 to double
  %20 = fdiv double %17, %19
  %21 = fmul double %20, 5.000000e-01
  %22 = fmul double %21, 0x400921FB54442D18
  %23 = call double @sin(double noundef %22) #4
  %24 = fptrunc double %23 to float
  %25 = call float @square(float noundef %24) #4
  %26 = fpext float %25 to double
  %27 = fmul double 0x3FF921FB54442D18, %26
  %28 = call double @sin(double noundef %27) #4
  %29 = fptrunc double %28 to float
  %30 = load ptr, ptr %4, align 8
  %31 = load i32, ptr %6, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds float, ptr %30, i64 %32
  store float %29, ptr %33, align 4
  br label %34

34:                                               ; preds = %13
  %35 = load i32, ptr %6, align 4
  %36 = add nsw i32 %35, 1
  store i32 %36, ptr %6, align 4
  br label %9, !llvm.loop !179

37:                                               ; preds = %9
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @compute_bitreverse(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store ptr %1, ptr %4, align 8
  %8 = load i32, ptr %3, align 4
  %9 = call i32 @ilog(i32 noundef %8) #4
  %10 = sub nsw i32 %9, 1
  store i32 %10, ptr %5, align 4
  %11 = load i32, ptr %3, align 4
  %12 = ashr i32 %11, 3
  store i32 %12, ptr %7, align 4
  store i32 0, ptr %6, align 4
  br label %13

13:                                               ; preds = %30, %2
  %14 = load i32, ptr %6, align 4
  %15 = load i32, ptr %7, align 4
  %16 = icmp slt i32 %14, %15
  br i1 %16, label %17, label %33

17:                                               ; preds = %13
  %18 = load i32, ptr %6, align 4
  %19 = call i32 @bit_reverse(i32 noundef %18) #4
  %20 = load i32, ptr %5, align 4
  %21 = sub nsw i32 32, %20
  %22 = add nsw i32 %21, 3
  %23 = lshr i32 %19, %22
  %24 = shl i32 %23, 2
  %25 = trunc i32 %24 to i16
  %26 = load ptr, ptr %4, align 8
  %27 = load i32, ptr %6, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds i16, ptr %26, i64 %28
  store i16 %25, ptr %29, align 2
  br label %30

30:                                               ; preds = %17
  %31 = load i32, ptr %6, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %6, align 4
  br label %13, !llvm.loop !180

33:                                               ; preds = %13
  ret void
}

declare dso_local double @cos(double noundef) #2

declare dso_local double @sin(double noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal float @square(float noundef %0) #0 {
  %2 = alloca float, align 4
  store float %0, ptr %2, align 4
  %3 = load float, ptr %2, align 4
  %4 = load float, ptr %2, align 4
  %5 = fmul float %3, %4
  ret float %5
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @get_seek_page_info(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca [27 x i8], align 16
  %7 = alloca [255 x i8], align 16
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %10 = load ptr, ptr %4, align 8
  %11 = call i32 @stb_vorbis_get_file_offset(ptr noundef %10) #4
  %12 = zext i32 %11 to i64
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds %struct.ProbedPage, ptr %13, i32 0, i32 0
  store i64 %12, ptr %14, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 0
  %17 = call i32 @getn(ptr noundef %15, ptr noundef %16, i32 noundef 27) #4
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %20, label %19

19:                                               ; preds = %2
  store i32 0, ptr %3, align 4
  br label %92

20:                                               ; preds = %2
  %21 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 0
  %22 = load i8, ptr %21, align 16
  %23 = zext i8 %22 to i32
  %24 = icmp ne i32 %23, 79
  br i1 %24, label %40, label %25

25:                                               ; preds = %20
  %26 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 1
  %27 = load i8, ptr %26, align 1
  %28 = zext i8 %27 to i32
  %29 = icmp ne i32 %28, 103
  br i1 %29, label %40, label %30

30:                                               ; preds = %25
  %31 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 2
  %32 = load i8, ptr %31, align 2
  %33 = zext i8 %32 to i32
  %34 = icmp ne i32 %33, 103
  br i1 %34, label %40, label %35

35:                                               ; preds = %30
  %36 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 3
  %37 = load i8, ptr %36, align 1
  %38 = zext i8 %37 to i32
  %39 = icmp ne i32 %38, 83
  br i1 %39, label %40, label %41

40:                                               ; preds = %35, %30, %25, %20
  store i32 0, ptr %3, align 4
  br label %92

41:                                               ; preds = %35
  %42 = load ptr, ptr %4, align 8
  %43 = getelementptr inbounds [255 x i8], ptr %7, i64 0, i64 0
  %44 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 26
  %45 = load i8, ptr %44, align 2
  %46 = zext i8 %45 to i32
  %47 = call i32 @getn(ptr noundef %42, ptr noundef %43, i32 noundef %46) #4
  %48 = icmp ne i32 %47, 0
  br i1 %48, label %50, label %49

49:                                               ; preds = %41
  store i32 0, ptr %3, align 4
  br label %92

50:                                               ; preds = %41
  store i32 0, ptr %9, align 4
  store i32 0, ptr %8, align 4
  br label %51

51:                                               ; preds = %65, %50
  %52 = load i32, ptr %8, align 4
  %53 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 26
  %54 = load i8, ptr %53, align 2
  %55 = zext i8 %54 to i32
  %56 = icmp slt i32 %52, %55
  br i1 %56, label %57, label %68

57:                                               ; preds = %51
  %58 = load i32, ptr %8, align 4
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds [255 x i8], ptr %7, i64 0, i64 %59
  %61 = load i8, ptr %60, align 1
  %62 = zext i8 %61 to i32
  %63 = load i32, ptr %9, align 4
  %64 = add nsw i32 %63, %62
  store i32 %64, ptr %9, align 4
  br label %65

65:                                               ; preds = %57
  %66 = load i32, ptr %8, align 4
  %67 = add nsw i32 %66, 1
  store i32 %67, ptr %8, align 4
  br label %51, !llvm.loop !181

68:                                               ; preds = %51
  %69 = load ptr, ptr %5, align 8
  %70 = getelementptr inbounds %struct.ProbedPage, ptr %69, i32 0, i32 0
  %71 = load i64, ptr %70, align 8
  %72 = add nsw i64 %71, 27
  %73 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 26
  %74 = load i8, ptr %73, align 2
  %75 = zext i8 %74 to i64
  %76 = add nsw i64 %72, %75
  %77 = load i32, ptr %9, align 4
  %78 = sext i32 %77 to i64
  %79 = add nsw i64 %76, %78
  %80 = load ptr, ptr %5, align 8
  %81 = getelementptr inbounds %struct.ProbedPage, ptr %80, i32 0, i32 1
  store i64 %79, ptr %81, align 8
  %82 = getelementptr inbounds [27 x i8], ptr %6, i64 0, i64 0
  %83 = getelementptr inbounds i8, ptr %82, i64 6
  %84 = call i64 @get64raw(ptr noundef %83) #4
  %85 = load ptr, ptr %5, align 8
  %86 = getelementptr inbounds %struct.ProbedPage, ptr %85, i32 0, i32 2
  store i64 %84, ptr %86, align 8
  %87 = load ptr, ptr %4, align 8
  %88 = load ptr, ptr %5, align 8
  %89 = getelementptr inbounds %struct.ProbedPage, ptr %88, i32 0, i32 0
  %90 = load i64, ptr %89, align 8
  %91 = call i32 @set_file_offset(ptr noundef %87, i64 noundef %90) #4
  store i32 1, ptr %3, align 4
  br label %92

92:                                               ; preds = %68, %49, %40, %19
  %93 = load i32, ptr %3, align 4
  ret i32 %93
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @go_to_page_before(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  %8 = load i64, ptr %5, align 8
  %9 = icmp sge i64 %8, 65536
  br i1 %9, label %10, label %21

10:                                               ; preds = %2
  %11 = load i64, ptr %5, align 8
  %12 = sub nsw i64 %11, 65536
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stb_vorbis, ptr %13, i32 0, i32 16
  %15 = load i32, ptr %14, align 8
  %16 = zext i32 %15 to i64
  %17 = icmp sge i64 %12, %16
  br i1 %17, label %18, label %21

18:                                               ; preds = %10
  %19 = load i64, ptr %5, align 8
  %20 = sub nsw i64 %19, 65536
  store i64 %20, ptr %6, align 8
  br label %26

21:                                               ; preds = %10, %2
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.stb_vorbis, ptr %22, i32 0, i32 16
  %24 = load i32, ptr %23, align 8
  %25 = zext i32 %24 to i64
  store i64 %25, ptr %6, align 8
  br label %26

26:                                               ; preds = %21, %18
  %27 = load ptr, ptr %4, align 8
  %28 = load i64, ptr %6, align 8
  %29 = call i32 @set_file_offset(ptr noundef %27, i64 noundef %28) #4
  br label %30

30:                                               ; preds = %45, %26
  %31 = load ptr, ptr %4, align 8
  %32 = call i32 @vorbis_find_page(ptr noundef %31, ptr noundef %7, ptr noundef null) #4
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %34, label %49

34:                                               ; preds = %30
  %35 = load i64, ptr %7, align 8
  %36 = load i64, ptr %5, align 8
  %37 = icmp sge i64 %35, %36
  br i1 %37, label %38, label %45

38:                                               ; preds = %34
  %39 = load ptr, ptr %4, align 8
  %40 = call i32 @stb_vorbis_get_file_offset(ptr noundef %39) #4
  %41 = zext i32 %40 to i64
  %42 = load i64, ptr %5, align 8
  %43 = icmp slt i64 %41, %42
  br i1 %43, label %44, label %45

44:                                               ; preds = %38
  store i32 1, ptr %3, align 4
  br label %50

45:                                               ; preds = %38, %34
  %46 = load ptr, ptr %4, align 8
  %47 = load i64, ptr %7, align 8
  %48 = call i32 @set_file_offset(ptr noundef %46, i64 noundef %47) #4
  br label %30, !llvm.loop !182

49:                                               ; preds = %30
  store i32 0, ptr %3, align 4
  br label %50

50:                                               ; preds = %49, %44
  %51 = load i32, ptr %3, align 4
  ret i32 %51
}

declare dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @compute_samples(i32 noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca [32 x float], align 16
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  store i32 %0, ptr %7, align 4
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store ptr %3, ptr %10, align 8
  store i32 %4, ptr %11, align 4
  store i32 %5, ptr %12, align 4
  store i32 32, ptr %17, align 4
  store i32 0, ptr %16, align 4
  br label %18

18:                                               ; preds = %104, %6
  %19 = load i32, ptr %16, align 4
  %20 = load i32, ptr %12, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %22, label %107

22:                                               ; preds = %18
  %23 = getelementptr inbounds [32 x float], ptr %13, i64 0, i64 0
  %24 = call ptr @memset(ptr noundef %23, i32 noundef 0, i64 noundef 128) #4
  %25 = load i32, ptr %16, align 4
  %26 = load i32, ptr %17, align 4
  %27 = add nsw i32 %25, %26
  %28 = load i32, ptr %12, align 4
  %29 = icmp sgt i32 %27, %28
  br i1 %29, label %30, label %34

30:                                               ; preds = %22
  %31 = load i32, ptr %12, align 4
  %32 = load i32, ptr %16, align 4
  %33 = sub nsw i32 %31, %32
  store i32 %33, ptr %17, align 4
  br label %34

34:                                               ; preds = %30, %22
  store i32 0, ptr %15, align 4
  br label %35

35:                                               ; preds = %80, %34
  %36 = load i32, ptr %15, align 4
  %37 = load i32, ptr %9, align 4
  %38 = icmp slt i32 %36, %37
  br i1 %38, label %39, label %83

39:                                               ; preds = %35
  %40 = load i32, ptr %9, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds [7 x [6 x i8]], ptr @channel_position, i64 0, i64 %41
  %43 = load i32, ptr %15, align 4
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds [6 x i8], ptr %42, i64 0, i64 %44
  %46 = load i8, ptr %45, align 1
  %47 = sext i8 %46 to i32
  %48 = load i32, ptr %7, align 4
  %49 = and i32 %47, %48
  %50 = icmp ne i32 %49, 0
  br i1 %50, label %51, label %79

51:                                               ; preds = %39
  store i32 0, ptr %14, align 4
  br label %52

52:                                               ; preds = %75, %51
  %53 = load i32, ptr %14, align 4
  %54 = load i32, ptr %17, align 4
  %55 = icmp slt i32 %53, %54
  br i1 %55, label %56, label %78

56:                                               ; preds = %52
  %57 = load ptr, ptr %10, align 8
  %58 = load i32, ptr %15, align 4
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds ptr, ptr %57, i64 %59
  %61 = load ptr, ptr %60, align 8
  %62 = load i32, ptr %11, align 4
  %63 = load i32, ptr %16, align 4
  %64 = add nsw i32 %62, %63
  %65 = load i32, ptr %14, align 4
  %66 = add nsw i32 %64, %65
  %67 = sext i32 %66 to i64
  %68 = getelementptr inbounds float, ptr %61, i64 %67
  %69 = load float, ptr %68, align 4
  %70 = load i32, ptr %14, align 4
  %71 = sext i32 %70 to i64
  %72 = getelementptr inbounds [32 x float], ptr %13, i64 0, i64 %71
  %73 = load float, ptr %72, align 4
  %74 = fadd float %73, %69
  store float %74, ptr %72, align 4
  br label %75

75:                                               ; preds = %56
  %76 = load i32, ptr %14, align 4
  %77 = add nsw i32 %76, 1
  store i32 %77, ptr %14, align 4
  br label %52, !llvm.loop !183

78:                                               ; preds = %52
  br label %79

79:                                               ; preds = %78, %39
  br label %80

80:                                               ; preds = %79
  %81 = load i32, ptr %15, align 4
  %82 = add nsw i32 %81, 1
  store i32 %82, ptr %15, align 4
  br label %35, !llvm.loop !184

83:                                               ; preds = %35
  store i32 0, ptr %14, align 4
  br label %84

84:                                               ; preds = %100, %83
  %85 = load i32, ptr %14, align 4
  %86 = load i32, ptr %17, align 4
  %87 = icmp slt i32 %85, %86
  br i1 %87, label %88, label %103

88:                                               ; preds = %84
  %89 = load i32, ptr %14, align 4
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds [32 x float], ptr %13, i64 0, i64 %90
  %92 = load float, ptr %91, align 4
  %93 = call signext i16 @float_to_sample(float noundef %92) #4
  %94 = load ptr, ptr %8, align 8
  %95 = load i32, ptr %16, align 4
  %96 = load i32, ptr %14, align 4
  %97 = add nsw i32 %95, %96
  %98 = sext i32 %97 to i64
  %99 = getelementptr inbounds i16, ptr %94, i64 %98
  store i16 %93, ptr %99, align 2
  br label %100

100:                                              ; preds = %88
  %101 = load i32, ptr %14, align 4
  %102 = add nsw i32 %101, 1
  store i32 %102, ptr %14, align 4
  br label %84, !llvm.loop !185

103:                                              ; preds = %84
  br label %104

104:                                              ; preds = %103
  %105 = load i32, ptr %16, align 4
  %106 = add nsw i32 %105, 32
  store i32 %106, ptr %16, align 4
  br label %18, !llvm.loop !186

107:                                              ; preds = %18
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @copy_samples(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  store i32 0, ptr %7, align 4
  br label %8

8:                                                ; preds = %23, %3
  %9 = load i32, ptr %7, align 4
  %10 = load i32, ptr %6, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %12, label %26

12:                                               ; preds = %8
  %13 = load ptr, ptr %5, align 8
  %14 = load i32, ptr %7, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds float, ptr %13, i64 %15
  %17 = load float, ptr %16, align 4
  %18 = call signext i16 @float_to_sample(float noundef %17) #4
  %19 = load ptr, ptr %4, align 8
  %20 = load i32, ptr %7, align 4
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds i16, ptr %19, i64 %21
  store i16 %18, ptr %22, align 2
  br label %23

23:                                               ; preds = %12
  %24 = load i32, ptr %7, align 4
  %25 = add nsw i32 %24, 1
  store i32 %25, ptr %7, align 4
  br label %8, !llvm.loop !187

26:                                               ; preds = %8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @float_to_sample(float noundef %0) #0 {
  %2 = alloca float, align 4
  store float %0, ptr %2, align 4
  %3 = load float, ptr %2, align 4
  %4 = fcmp olt float %3, 1.000000e+00
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = load float, ptr %2, align 4
  br label %8

7:                                                ; preds = %1
  br label %8

8:                                                ; preds = %7, %5
  %9 = phi float [ %6, %5 ], [ 1.000000e+00, %7 ]
  store float %9, ptr %2, align 4
  %10 = load float, ptr %2, align 4
  %11 = fcmp ogt float %10, -1.000000e+00
  br i1 %11, label %12, label %14

12:                                               ; preds = %8
  %13 = load float, ptr %2, align 4
  br label %15

14:                                               ; preds = %8
  br label %15

15:                                               ; preds = %14, %12
  %16 = phi float [ %13, %12 ], [ -1.000000e+00, %14 ]
  store float %16, ptr %2, align 4
  %17 = load float, ptr %2, align 4
  %18 = load float, ptr %2, align 4
  %19 = fcmp ogt float %18, 0.000000e+00
  %20 = zext i1 %19 to i64
  %21 = select i1 %19, float 5.000000e-01, float -5.000000e-01
  %22 = call float @llvm.fmuladd.f32(float %17, float 3.276700e+04, float %21)
  %23 = fptosi float %22 to i16
  ret i16 %23
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @compute_stereo_samples(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca [32 x float], align 16
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  store i32 %4, ptr %10, align 4
  store i32 16, ptr %15, align 4
  store i32 0, ptr %14, align 4
  br label %18

18:                                               ; preds = %197, %5
  %19 = load i32, ptr %14, align 4
  %20 = load i32, ptr %10, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %22, label %200

22:                                               ; preds = %18
  %23 = load i32, ptr %14, align 4
  %24 = shl i32 %23, 1
  store i32 %24, ptr %16, align 4
  %25 = getelementptr inbounds [32 x float], ptr %11, i64 0, i64 0
  %26 = call ptr @memset(ptr noundef %25, i32 noundef 0, i64 noundef 128) #4
  %27 = load i32, ptr %14, align 4
  %28 = load i32, ptr %15, align 4
  %29 = add nsw i32 %27, %28
  %30 = load i32, ptr %10, align 4
  %31 = icmp sgt i32 %29, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %22
  %33 = load i32, ptr %10, align 4
  %34 = load i32, ptr %14, align 4
  %35 = sub nsw i32 %33, %34
  store i32 %35, ptr %15, align 4
  br label %36

36:                                               ; preds = %32, %22
  store i32 0, ptr %13, align 4
  br label %37

37:                                               ; preds = %172, %36
  %38 = load i32, ptr %13, align 4
  %39 = load i32, ptr %7, align 4
  %40 = icmp slt i32 %38, %39
  br i1 %40, label %41, label %175

41:                                               ; preds = %37
  %42 = load i32, ptr %7, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds [7 x [6 x i8]], ptr @channel_position, i64 0, i64 %43
  %45 = load i32, ptr %13, align 4
  %46 = sext i32 %45 to i64
  %47 = getelementptr inbounds [6 x i8], ptr %44, i64 0, i64 %46
  %48 = load i8, ptr %47, align 1
  %49 = sext i8 %48 to i32
  %50 = and i32 %49, 6
  store i32 %50, ptr %17, align 4
  %51 = load i32, ptr %17, align 4
  %52 = icmp eq i32 %51, 6
  br i1 %52, label %53, label %103

53:                                               ; preds = %41
  store i32 0, ptr %12, align 4
  br label %54

54:                                               ; preds = %99, %53
  %55 = load i32, ptr %12, align 4
  %56 = load i32, ptr %15, align 4
  %57 = icmp slt i32 %55, %56
  br i1 %57, label %58, label %102

58:                                               ; preds = %54
  %59 = load ptr, ptr %8, align 8
  %60 = load i32, ptr %13, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds ptr, ptr %59, i64 %61
  %63 = load ptr, ptr %62, align 8
  %64 = load i32, ptr %9, align 4
  %65 = load i32, ptr %14, align 4
  %66 = add nsw i32 %64, %65
  %67 = load i32, ptr %12, align 4
  %68 = add nsw i32 %66, %67
  %69 = sext i32 %68 to i64
  %70 = getelementptr inbounds float, ptr %63, i64 %69
  %71 = load float, ptr %70, align 4
  %72 = load i32, ptr %12, align 4
  %73 = mul nsw i32 %72, 2
  %74 = add nsw i32 %73, 0
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds [32 x float], ptr %11, i64 0, i64 %75
  %77 = load float, ptr %76, align 4
  %78 = fadd float %77, %71
  store float %78, ptr %76, align 4
  %79 = load ptr, ptr %8, align 8
  %80 = load i32, ptr %13, align 4
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds ptr, ptr %79, i64 %81
  %83 = load ptr, ptr %82, align 8
  %84 = load i32, ptr %9, align 4
  %85 = load i32, ptr %14, align 4
  %86 = add nsw i32 %84, %85
  %87 = load i32, ptr %12, align 4
  %88 = add nsw i32 %86, %87
  %89 = sext i32 %88 to i64
  %90 = getelementptr inbounds float, ptr %83, i64 %89
  %91 = load float, ptr %90, align 4
  %92 = load i32, ptr %12, align 4
  %93 = mul nsw i32 %92, 2
  %94 = add nsw i32 %93, 1
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds [32 x float], ptr %11, i64 0, i64 %95
  %97 = load float, ptr %96, align 4
  %98 = fadd float %97, %91
  store float %98, ptr %96, align 4
  br label %99

99:                                               ; preds = %58
  %100 = load i32, ptr %12, align 4
  %101 = add nsw i32 %100, 1
  store i32 %101, ptr %12, align 4
  br label %54, !llvm.loop !188

102:                                              ; preds = %54
  br label %171

103:                                              ; preds = %41
  %104 = load i32, ptr %17, align 4
  %105 = icmp eq i32 %104, 2
  br i1 %105, label %106, label %136

106:                                              ; preds = %103
  store i32 0, ptr %12, align 4
  br label %107

107:                                              ; preds = %132, %106
  %108 = load i32, ptr %12, align 4
  %109 = load i32, ptr %15, align 4
  %110 = icmp slt i32 %108, %109
  br i1 %110, label %111, label %135

111:                                              ; preds = %107
  %112 = load ptr, ptr %8, align 8
  %113 = load i32, ptr %13, align 4
  %114 = sext i32 %113 to i64
  %115 = getelementptr inbounds ptr, ptr %112, i64 %114
  %116 = load ptr, ptr %115, align 8
  %117 = load i32, ptr %9, align 4
  %118 = load i32, ptr %14, align 4
  %119 = add nsw i32 %117, %118
  %120 = load i32, ptr %12, align 4
  %121 = add nsw i32 %119, %120
  %122 = sext i32 %121 to i64
  %123 = getelementptr inbounds float, ptr %116, i64 %122
  %124 = load float, ptr %123, align 4
  %125 = load i32, ptr %12, align 4
  %126 = mul nsw i32 %125, 2
  %127 = add nsw i32 %126, 0
  %128 = sext i32 %127 to i64
  %129 = getelementptr inbounds [32 x float], ptr %11, i64 0, i64 %128
  %130 = load float, ptr %129, align 4
  %131 = fadd float %130, %124
  store float %131, ptr %129, align 4
  br label %132

132:                                              ; preds = %111
  %133 = load i32, ptr %12, align 4
  %134 = add nsw i32 %133, 1
  store i32 %134, ptr %12, align 4
  br label %107, !llvm.loop !189

135:                                              ; preds = %107
  br label %170

136:                                              ; preds = %103
  %137 = load i32, ptr %17, align 4
  %138 = icmp eq i32 %137, 4
  br i1 %138, label %139, label %169

139:                                              ; preds = %136
  store i32 0, ptr %12, align 4
  br label %140

140:                                              ; preds = %165, %139
  %141 = load i32, ptr %12, align 4
  %142 = load i32, ptr %15, align 4
  %143 = icmp slt i32 %141, %142
  br i1 %143, label %144, label %168

144:                                              ; preds = %140
  %145 = load ptr, ptr %8, align 8
  %146 = load i32, ptr %13, align 4
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds ptr, ptr %145, i64 %147
  %149 = load ptr, ptr %148, align 8
  %150 = load i32, ptr %9, align 4
  %151 = load i32, ptr %14, align 4
  %152 = add nsw i32 %150, %151
  %153 = load i32, ptr %12, align 4
  %154 = add nsw i32 %152, %153
  %155 = sext i32 %154 to i64
  %156 = getelementptr inbounds float, ptr %149, i64 %155
  %157 = load float, ptr %156, align 4
  %158 = load i32, ptr %12, align 4
  %159 = mul nsw i32 %158, 2
  %160 = add nsw i32 %159, 1
  %161 = sext i32 %160 to i64
  %162 = getelementptr inbounds [32 x float], ptr %11, i64 0, i64 %161
  %163 = load float, ptr %162, align 4
  %164 = fadd float %163, %157
  store float %164, ptr %162, align 4
  br label %165

165:                                              ; preds = %144
  %166 = load i32, ptr %12, align 4
  %167 = add nsw i32 %166, 1
  store i32 %167, ptr %12, align 4
  br label %140, !llvm.loop !190

168:                                              ; preds = %140
  br label %169

169:                                              ; preds = %168, %136
  br label %170

170:                                              ; preds = %169, %135
  br label %171

171:                                              ; preds = %170, %102
  br label %172

172:                                              ; preds = %171
  %173 = load i32, ptr %13, align 4
  %174 = add nsw i32 %173, 1
  store i32 %174, ptr %13, align 4
  br label %37, !llvm.loop !191

175:                                              ; preds = %37
  store i32 0, ptr %12, align 4
  br label %176

176:                                              ; preds = %193, %175
  %177 = load i32, ptr %12, align 4
  %178 = load i32, ptr %15, align 4
  %179 = shl i32 %178, 1
  %180 = icmp slt i32 %177, %179
  br i1 %180, label %181, label %196

181:                                              ; preds = %176
  %182 = load i32, ptr %12, align 4
  %183 = sext i32 %182 to i64
  %184 = getelementptr inbounds [32 x float], ptr %11, i64 0, i64 %183
  %185 = load float, ptr %184, align 4
  %186 = call signext i16 @float_to_sample(float noundef %185) #4
  %187 = load ptr, ptr %6, align 8
  %188 = load i32, ptr %16, align 4
  %189 = load i32, ptr %12, align 4
  %190 = add nsw i32 %188, %189
  %191 = sext i32 %190 to i64
  %192 = getelementptr inbounds i16, ptr %187, i64 %191
  store i16 %186, ptr %192, align 2
  br label %193

193:                                              ; preds = %181
  %194 = load i32, ptr %12, align 4
  %195 = add nsw i32 %194, 1
  store i32 %195, ptr %12, align 4
  br label %176, !llvm.loop !192

196:                                              ; preds = %176
  br label %197

197:                                              ; preds = %196
  %198 = load i32, ptr %14, align 4
  %199 = add nsw i32 %198, 16
  store i32 %199, ptr %14, align 4
  br label %18, !llvm.loop !193

200:                                              ; preds = %18
  ret void
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nobuiltin "no-builtins" }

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
!23 = distinct !{!23, !6}
!24 = distinct !{!24, !6}
!25 = distinct !{!25, !6}
!26 = distinct !{!26, !6}
!27 = distinct !{!27, !6}
!28 = distinct !{!28, !6}
!29 = distinct !{!29, !6}
!30 = distinct !{!30, !6}
!31 = distinct !{!31, !6}
!32 = distinct !{!32, !6}
!33 = distinct !{!33, !6}
!34 = distinct !{!34, !6}
!35 = distinct !{!35, !6}
!36 = distinct !{!36, !6}
!37 = distinct !{!37, !6}
!38 = distinct !{!38, !6}
!39 = distinct !{!39, !6}
!40 = distinct !{!40, !6}
!41 = distinct !{!41, !6}
!42 = distinct !{!42, !6}
!43 = distinct !{!43, !6}
!44 = distinct !{!44, !6}
!45 = distinct !{!45, !6}
!46 = distinct !{!46, !6}
!47 = distinct !{!47, !6}
!48 = distinct !{!48, !6}
!49 = distinct !{!49, !6}
!50 = distinct !{!50, !6}
!51 = distinct !{!51, !6}
!52 = distinct !{!52, !6}
!53 = distinct !{!53, !6}
!54 = distinct !{!54, !6}
!55 = distinct !{!55, !6}
!56 = distinct !{!56, !6}
!57 = distinct !{!57, !6}
!58 = distinct !{!58, !6}
!59 = distinct !{!59, !6}
!60 = distinct !{!60, !6}
!61 = distinct !{!61, !6}
!62 = distinct !{!62, !6}
!63 = distinct !{!63, !6}
!64 = distinct !{!64, !6}
!65 = distinct !{!65, !6}
!66 = distinct !{!66, !6}
!67 = distinct !{!67, !6}
!68 = distinct !{!68, !6}
!69 = distinct !{!69, !6}
!70 = distinct !{!70, !6}
!71 = distinct !{!71, !6}
!72 = distinct !{!72, !6}
!73 = distinct !{!73, !6}
!74 = distinct !{!74, !6}
!75 = distinct !{!75, !6}
!76 = distinct !{!76, !6}
!77 = distinct !{!77, !6}
!78 = distinct !{!78, !6}
!79 = distinct !{!79, !6}
!80 = distinct !{!80, !6}
!81 = distinct !{!81, !6}
!82 = distinct !{!82, !6}
!83 = distinct !{!83, !6}
!84 = distinct !{!84, !6}
!85 = distinct !{!85, !6}
!86 = distinct !{!86, !6}
!87 = distinct !{!87, !6}
!88 = distinct !{!88, !6}
!89 = distinct !{!89, !6}
!90 = distinct !{!90, !6}
!91 = distinct !{!91, !6}
!92 = distinct !{!92, !6}
!93 = distinct !{!93, !6}
!94 = distinct !{!94, !6}
!95 = distinct !{!95, !6}
!96 = distinct !{!96, !6}
!97 = distinct !{!97, !6}
!98 = distinct !{!98, !6}
!99 = distinct !{!99, !6}
!100 = distinct !{!100, !6}
!101 = distinct !{!101, !6}
!102 = distinct !{!102, !6}
!103 = distinct !{!103, !6}
!104 = distinct !{!104, !6}
!105 = distinct !{!105, !6}
!106 = distinct !{!106, !6}
!107 = distinct !{!107, !6}
!108 = distinct !{!108, !6}
!109 = distinct !{!109, !6}
!110 = distinct !{!110, !6}
!111 = distinct !{!111, !6}
!112 = distinct !{!112, !6}
!113 = distinct !{!113, !6}
!114 = distinct !{!114, !6}
!115 = distinct !{!115, !6}
!116 = distinct !{!116, !6}
!117 = distinct !{!117, !6}
!118 = distinct !{!118, !6}
!119 = distinct !{!119, !6}
!120 = distinct !{!120, !6}
!121 = distinct !{!121, !6}
!122 = distinct !{!122, !6}
!123 = distinct !{!123, !6}
!124 = distinct !{!124, !6}
!125 = distinct !{!125, !6}
!126 = distinct !{!126, !6}
!127 = distinct !{!127, !6}
!128 = distinct !{!128, !6}
!129 = distinct !{!129, !6}
!130 = distinct !{!130, !6}
!131 = distinct !{!131, !6}
!132 = distinct !{!132, !6}
!133 = distinct !{!133, !6}
!134 = distinct !{!134, !6}
!135 = distinct !{!135, !6}
!136 = distinct !{!136, !6}
!137 = distinct !{!137, !6}
!138 = distinct !{!138, !6}
!139 = distinct !{!139, !6}
!140 = distinct !{!140, !6}
!141 = distinct !{!141, !6}
!142 = distinct !{!142, !6}
!143 = distinct !{!143, !6}
!144 = distinct !{!144, !6}
!145 = distinct !{!145, !6}
!146 = distinct !{!146, !6}
!147 = distinct !{!147, !6}
!148 = distinct !{!148, !6}
!149 = distinct !{!149, !6}
!150 = distinct !{!150, !6}
!151 = distinct !{!151, !6}
!152 = distinct !{!152, !6}
!153 = distinct !{!153, !6}
!154 = distinct !{!154, !6}
!155 = distinct !{!155, !6}
!156 = distinct !{!156, !6}
!157 = distinct !{!157, !6}
!158 = distinct !{!158, !6}
!159 = distinct !{!159, !6}
!160 = distinct !{!160, !6}
!161 = distinct !{!161, !6}
!162 = distinct !{!162, !6}
!163 = distinct !{!163, !6}
!164 = distinct !{!164, !6}
!165 = distinct !{!165, !6}
!166 = distinct !{!166, !6}
!167 = distinct !{!167, !6}
!168 = distinct !{!168, !6}
!169 = distinct !{!169, !6}
!170 = distinct !{!170, !6}
!171 = distinct !{!171, !6}
!172 = distinct !{!172, !6}
!173 = distinct !{!173, !6}
!174 = distinct !{!174, !6}
!175 = distinct !{!175, !6}
!176 = distinct !{!176, !6}
!177 = distinct !{!177, !6}
!178 = distinct !{!178, !6}
!179 = distinct !{!179, !6}
!180 = distinct !{!180, !6}
!181 = distinct !{!181, !6}
!182 = distinct !{!182, !6}
!183 = distinct !{!183, !6}
!184 = distinct !{!184, !6}
!185 = distinct !{!185, !6}
!186 = distinct !{!186, !6}
!187 = distinct !{!187, !6}
!188 = distinct !{!188, !6}
!189 = distinct !{!189, !6}
!190 = distinct !{!190, !6}
!191 = distinct !{!191, !6}
!192 = distinct !{!192, !6}
!193 = distinct !{!193, !6}
