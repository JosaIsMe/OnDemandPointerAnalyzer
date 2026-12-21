; ModuleID = 'stb_perlin.h'
source_filename = "stb_perlin.h"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux4.19.0-musl"

@stb__perlin_randtab = internal global [512 x i8] c"\17}\A14guF%\F7e\CB\A9|~,{\98\EE\91-\ABr\FD\0A\C0\88\04\9D\F9\1E#H\AF?MZ\B5\10`o\85hK\A2]8B\F0\082T\E51\D2\AD\EF\8D\01W\12\02\C6\8F9\E1\A0:\D9\A8\CE\F5\CC\C7\06I<\14\E6\D3\E9^\C8X\09J\9B!\0F\DB\82\E2\CAS\EC*\AC\A5\DA7\DE.kb\9AmC\C4\B2\7F\9E\0D\F3AO\A6\F8\19\E0sPD3\B8\80\E8\D0\97z\1A\D4i+\B3\D5\EB\94\92Y\0E\C3\1CNpL\FA/\18\FB\8Cl\BA\BE\E4\AA\B7\8B'\BC\F4\F6\840w\90\B4\8A\86\C1R\B6xyV\DC\D1\03[\F1\95U\CD\96q\D8\1Fd)\A4\B1\D6\99\E7&G\B9\AEa\C9\1D_\07\\6\FE\BFv\22\DD\83\0B\A3c\EAQ\E3\93\9C\B0\11\8EE\0Cn>\1B\FF\00\C2;t\F2\FC\13\15\BB5\CF\81@\87=(\A7\EDf\DFj\9F\C5\BD\D7\89$ \16\05\17}\A14guF%\F7e\CB\A9|~,{\98\EE\91-\ABr\FD\0A\C0\88\04\9D\F9\1E#H\AF?MZ\B5\10`o\85hK\A2]8B\F0\082T\E51\D2\AD\EF\8D\01W\12\02\C6\8F9\E1\A0:\D9\A8\CE\F5\CC\C7\06I<\14\E6\D3\E9^\C8X\09J\9B!\0F\DB\82\E2\CAS\EC*\AC\A5\DA7\DE.kb\9AmC\C4\B2\7F\9E\0D\F3AO\A6\F8\19\E0sPD3\B8\80\E8\D0\97z\1A\D4i+\B3\D5\EB\94\92Y\0E\C3\1CNpL\FA/\18\FB\8Cl\BA\BE\E4\AA\B7\8B'\BC\F4\F6\840w\90\B4\8A\86\C1R\B6xyV\DC\D1\03[\F1\95U\CD\96q\D8\1Fd)\A4\B1\D6\99\E7&G\B9\AEa\C9\1D_\07\\6\FE\BFv\22\DD\83\0B\A3c\EAQ\E3\93\9C\B0\11\8EE\0Cn>\1B\FF\00\C2;t\F2\FC\13\15\BB5\CF\81@\87=(\A7\EDf\DFj\9F\C5\BD\D7\89$ \16\05", align 16
@stb__perlin_randtab_grad_idx = internal global [512 x i8] c"\07\09\05\00\0B\01\06\09\03\09\0B\01\08\0A\04\07\08\06\01\05\03\0A\09\0A\00\08\04\01\05\02\07\08\07\0B\09\0A\01\00\04\07\05\00\0B\06\01\04\02\08\08\0A\04\09\09\02\05\07\09\01\07\02\02\06\0B\05\05\04\06\09\00\01\01\00\07\06\09\08\04\0A\03\01\02\08\08\09\0A\0B\05\0B\0B\02\06\0A\03\04\02\04\09\0A\03\02\06\03\06\0A\05\03\04\0A\0B\02\09\0B\01\0B\0A\04\09\04\0B\00\04\0B\04\00\00\00\07\06\0A\04\01\03\0B\05\03\04\02\09\01\03\00\01\08\00\06\07\08\07\00\04\06\0A\08\02\03\0B\0B\08\00\02\04\08\03\00\00\0A\06\01\02\02\04\05\06\00\01\03\0B\09\05\05\09\06\09\08\03\08\01\08\09\06\09\0B\0A\07\05\06\05\09\01\03\07\00\02\0A\0B\02\06\01\03\0B\07\07\02\01\07\03\00\08\01\01\05\00\06\0A\0B\0B\00\02\07\00\0A\08\03\05\07\01\0B\01\00\07\09\00\0B\05\0A\03\02\03\05\09\07\09\08\04\06\05\07\09\05\00\0B\01\06\09\03\09\0B\01\08\0A\04\07\08\06\01\05\03\0A\09\0A\00\08\04\01\05\02\07\08\07\0B\09\0A\01\00\04\07\05\00\0B\06\01\04\02\08\08\0A\04\09\09\02\05\07\09\01\07\02\02\06\0B\05\05\04\06\09\00\01\01\00\07\06\09\08\04\0A\03\01\02\08\08\09\0A\0B\05\0B\0B\02\06\0A\03\04\02\04\09\0A\03\02\06\03\06\0A\05\03\04\0A\0B\02\09\0B\01\0B\0A\04\09\04\0B\00\04\0B\04\00\00\00\07\06\0A\04\01\03\0B\05\03\04\02\09\01\03\00\01\08\00\06\07\08\07\00\04\06\0A\08\02\03\0B\0B\08\00\02\04\08\03\00\00\0A\06\01\02\02\04\05\06\00\01\03\0B\09\05\05\09\06\09\08\03\08\01\08\09\06\09\0B\0A\07\05\06\05\09\01\03\07\00\02\0A\0B\02\06\01\03\0B\07\07\02\01\07\03\00\08\01\01\05\00\06\0A\0B\0B\00\02\07\00\0A\08\03\05\07\01\0B\01\00\07\09\00\0B\05\0A\03\02\03\05\09\07\09\08\04\06\05", align 16
@stb__perlin_basistab = internal global [12 x [4 x float]] [[4 x float] [float 1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float -1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float -1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [4 x float] [float -1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float 0.000000e+00, float -1.000000e+00, float 0.000000e+00], [4 x float] [float -1.000000e+00, float 0.000000e+00, float -1.000000e+00, float 0.000000e+00], [4 x float] [float 0.000000e+00, float 1.000000e+00, float 1.000000e+00, float 0.000000e+00], [4 x float] [float 0.000000e+00, float -1.000000e+00, float 1.000000e+00, float 0.000000e+00], [4 x float] [float 0.000000e+00, float 1.000000e+00, float -1.000000e+00, float 0.000000e+00], [4 x float] [float 0.000000e+00, float -1.000000e+00, float -1.000000e+00, float 0.000000e+00]], align 16

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_perlin_noise3_derivatives(float noundef %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9) #0 {
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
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
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  store float %0, ptr %11, align 4
  store float %1, ptr %12, align 4
  store float %2, ptr %13, align 4
  store i32 %3, ptr %14, align 4
  store i32 %4, ptr %15, align 4
  store i32 %5, ptr %16, align 4
  store i32 %6, ptr %17, align 4
  store ptr %7, ptr %18, align 8
  store ptr %8, ptr %19, align 8
  store ptr %9, ptr %20, align 8
  %38 = load float, ptr %11, align 4
  %39 = call i32 @stb__perlin_fastfloor(float noundef %38) #3
  store i32 %39, ptr %21, align 4
  %40 = load float, ptr %12, align 4
  %41 = call i32 @stb__perlin_fastfloor(float noundef %40) #3
  store i32 %41, ptr %22, align 4
  %42 = load float, ptr %13, align 4
  %43 = call i32 @stb__perlin_fastfloor(float noundef %42) #3
  store i32 %43, ptr %23, align 4
  %44 = load i32, ptr %21, align 4
  %45 = sitofp i32 %44 to float
  %46 = load float, ptr %11, align 4
  %47 = fsub float %46, %45
  store float %47, ptr %11, align 4
  %48 = load i32, ptr %22, align 4
  %49 = sitofp i32 %48 to float
  %50 = load float, ptr %12, align 4
  %51 = fsub float %50, %49
  store float %51, ptr %12, align 4
  %52 = load i32, ptr %23, align 4
  %53 = sitofp i32 %52 to float
  %54 = load float, ptr %13, align 4
  %55 = fsub float %54, %53
  store float %55, ptr %13, align 4
  %56 = load i32, ptr %17, align 4
  %57 = and i32 %56, 255
  store i32 %57, ptr %17, align 4
  %58 = load i32, ptr %14, align 4
  %59 = load i32, ptr %14, align 4
  %60 = sub nsw i32 %59, 1
  %61 = and i32 %58, %60
  %62 = load i32, ptr %15, align 4
  %63 = load i32, ptr %15, align 4
  %64 = sub nsw i32 %63, 1
  %65 = and i32 %62, %64
  %66 = or i32 %61, %65
  %67 = load i32, ptr %16, align 4
  %68 = load i32, ptr %16, align 4
  %69 = sub nsw i32 %68, 1
  %70 = and i32 %67, %69
  %71 = or i32 %66, %70
  %72 = icmp ne i32 %71, 0
  br i1 %72, label %73, label %146

73:                                               ; preds = %10
  %74 = load i32, ptr %14, align 4
  %75 = icmp sgt i32 %74, 0
  br i1 %75, label %76, label %81

76:                                               ; preds = %73
  %77 = load i32, ptr %14, align 4
  %78 = icmp slt i32 %77, 256
  br i1 %78, label %79, label %81

79:                                               ; preds = %76
  %80 = load i32, ptr %14, align 4
  br label %82

81:                                               ; preds = %76, %73
  br label %82

82:                                               ; preds = %81, %79
  %83 = phi i32 [ %80, %79 ], [ 256, %81 ]
  store i32 %83, ptr %32, align 4
  %84 = load i32, ptr %15, align 4
  %85 = icmp sgt i32 %84, 0
  br i1 %85, label %86, label %91

86:                                               ; preds = %82
  %87 = load i32, ptr %15, align 4
  %88 = icmp slt i32 %87, 256
  br i1 %88, label %89, label %91

89:                                               ; preds = %86
  %90 = load i32, ptr %15, align 4
  br label %92

91:                                               ; preds = %86, %82
  br label %92

92:                                               ; preds = %91, %89
  %93 = phi i32 [ %90, %89 ], [ 256, %91 ]
  store i32 %93, ptr %33, align 4
  %94 = load i32, ptr %16, align 4
  %95 = icmp sgt i32 %94, 0
  br i1 %95, label %96, label %101

96:                                               ; preds = %92
  %97 = load i32, ptr %16, align 4
  %98 = icmp slt i32 %97, 256
  br i1 %98, label %99, label %101

99:                                               ; preds = %96
  %100 = load i32, ptr %16, align 4
  br label %102

101:                                              ; preds = %96, %92
  br label %102

102:                                              ; preds = %101, %99
  %103 = phi i32 [ %100, %99 ], [ 256, %101 ]
  store i32 %103, ptr %34, align 4
  %104 = load i32, ptr %21, align 4
  %105 = load i32, ptr %32, align 4
  %106 = srem i32 %104, %105
  store i32 %106, ptr %24, align 4
  %107 = load i32, ptr %22, align 4
  %108 = load i32, ptr %33, align 4
  %109 = srem i32 %107, %108
  store i32 %109, ptr %26, align 4
  %110 = load i32, ptr %23, align 4
  %111 = load i32, ptr %34, align 4
  %112 = srem i32 %110, %111
  store i32 %112, ptr %28, align 4
  %113 = load i32, ptr %24, align 4
  %114 = icmp slt i32 %113, 0
  br i1 %114, label %115, label %119

115:                                              ; preds = %102
  %116 = load i32, ptr %32, align 4
  %117 = load i32, ptr %24, align 4
  %118 = add nsw i32 %117, %116
  store i32 %118, ptr %24, align 4
  br label %119

119:                                              ; preds = %115, %102
  %120 = load i32, ptr %26, align 4
  %121 = icmp slt i32 %120, 0
  br i1 %121, label %122, label %126

122:                                              ; preds = %119
  %123 = load i32, ptr %33, align 4
  %124 = load i32, ptr %26, align 4
  %125 = add nsw i32 %124, %123
  store i32 %125, ptr %26, align 4
  br label %126

126:                                              ; preds = %122, %119
  %127 = load i32, ptr %28, align 4
  %128 = icmp slt i32 %127, 0
  br i1 %128, label %129, label %133

129:                                              ; preds = %126
  %130 = load i32, ptr %34, align 4
  %131 = load i32, ptr %28, align 4
  %132 = add nsw i32 %131, %130
  store i32 %132, ptr %28, align 4
  br label %133

133:                                              ; preds = %129, %126
  %134 = load i32, ptr %24, align 4
  %135 = add nsw i32 %134, 1
  %136 = load i32, ptr %32, align 4
  %137 = srem i32 %135, %136
  store i32 %137, ptr %25, align 4
  %138 = load i32, ptr %26, align 4
  %139 = add nsw i32 %138, 1
  %140 = load i32, ptr %33, align 4
  %141 = srem i32 %139, %140
  store i32 %141, ptr %27, align 4
  %142 = load i32, ptr %28, align 4
  %143 = add nsw i32 %142, 1
  %144 = load i32, ptr %34, align 4
  %145 = srem i32 %143, %144
  store i32 %145, ptr %29, align 4
  br label %177

146:                                              ; preds = %10
  %147 = load i32, ptr %14, align 4
  %148 = sub nsw i32 %147, 1
  %149 = and i32 %148, 255
  store i32 %149, ptr %35, align 4
  %150 = load i32, ptr %15, align 4
  %151 = sub nsw i32 %150, 1
  %152 = and i32 %151, 255
  store i32 %152, ptr %36, align 4
  %153 = load i32, ptr %16, align 4
  %154 = sub nsw i32 %153, 1
  %155 = and i32 %154, 255
  store i32 %155, ptr %37, align 4
  %156 = load i32, ptr %21, align 4
  %157 = load i32, ptr %35, align 4
  %158 = and i32 %156, %157
  store i32 %158, ptr %24, align 4
  %159 = load i32, ptr %21, align 4
  %160 = add nsw i32 %159, 1
  %161 = load i32, ptr %35, align 4
  %162 = and i32 %160, %161
  store i32 %162, ptr %25, align 4
  %163 = load i32, ptr %22, align 4
  %164 = load i32, ptr %36, align 4
  %165 = and i32 %163, %164
  store i32 %165, ptr %26, align 4
  %166 = load i32, ptr %22, align 4
  %167 = add nsw i32 %166, 1
  %168 = load i32, ptr %36, align 4
  %169 = and i32 %167, %168
  store i32 %169, ptr %27, align 4
  %170 = load i32, ptr %23, align 4
  %171 = load i32, ptr %37, align 4
  %172 = and i32 %170, %171
  store i32 %172, ptr %28, align 4
  %173 = load i32, ptr %23, align 4
  %174 = add nsw i32 %173, 1
  %175 = load i32, ptr %37, align 4
  %176 = and i32 %174, %175
  store i32 %176, ptr %29, align 4
  br label %177

177:                                              ; preds = %146, %133
  %178 = load i32, ptr %24, align 4
  %179 = sext i32 %178 to i64
  %180 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %179
  %181 = load i8, ptr %180, align 1
  %182 = zext i8 %181 to i32
  store i32 %182, ptr %30, align 4
  %183 = load i32, ptr %30, align 4
  %184 = load i32, ptr %17, align 4
  %185 = add nsw i32 %183, %184
  %186 = sext i32 %185 to i64
  %187 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %186
  %188 = load i8, ptr %187, align 1
  %189 = zext i8 %188 to i32
  store i32 %189, ptr %30, align 4
  %190 = load i32, ptr %25, align 4
  %191 = sext i32 %190 to i64
  %192 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %191
  %193 = load i8, ptr %192, align 1
  %194 = zext i8 %193 to i32
  store i32 %194, ptr %31, align 4
  %195 = load i32, ptr %31, align 4
  %196 = load i32, ptr %17, align 4
  %197 = add nsw i32 %195, %196
  %198 = sext i32 %197 to i64
  %199 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %198
  %200 = load i8, ptr %199, align 1
  %201 = zext i8 %200 to i32
  store i32 %201, ptr %31, align 4
  %202 = load i32, ptr %26, align 4
  %203 = load i32, ptr %28, align 4
  %204 = load i32, ptr %27, align 4
  %205 = load i32, ptr %29, align 4
  %206 = load i32, ptr %30, align 4
  %207 = load i32, ptr %31, align 4
  %208 = load float, ptr %11, align 4
  %209 = load float, ptr %12, align 4
  %210 = load float, ptr %13, align 4
  %211 = load ptr, ptr %18, align 8
  %212 = load ptr, ptr %19, align 8
  %213 = load ptr, ptr %20, align 8
  %214 = call float @stb__perlin_noise3_impl(i32 noundef %202, i32 noundef %203, i32 noundef %204, i32 noundef %205, i32 noundef %206, i32 noundef %207, float noundef %208, float noundef %209, float noundef %210, ptr noundef %211, ptr noundef %212, ptr noundef %213) #3
  ret float %214
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stb__perlin_fastfloor(float noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca i32, align 4
  store float %0, ptr %2, align 4
  %4 = load float, ptr %2, align 4
  %5 = fptosi float %4 to i32
  store i32 %5, ptr %3, align 4
  %6 = load float, ptr %2, align 4
  %7 = load i32, ptr %3, align 4
  %8 = sitofp i32 %7 to float
  %9 = fcmp olt float %6, %8
  br i1 %9, label %10, label %13

10:                                               ; preds = %1
  %11 = load i32, ptr %3, align 4
  %12 = sub nsw i32 %11, 1
  br label %15

13:                                               ; preds = %1
  %14 = load i32, ptr %3, align 4
  br label %15

15:                                               ; preds = %13, %10
  %16 = phi i32 [ %12, %10 ], [ %14, %13 ]
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stb__perlin_noise3_impl(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8, ptr noundef %9, ptr noundef %10, ptr noundef %11) #0 {
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca ptr, align 8
  %23 = alloca ptr, align 8
  %24 = alloca ptr, align 8
  %25 = alloca float, align 4
  %26 = alloca float, align 4
  %27 = alloca float, align 4
  %28 = alloca float, align 4
  %29 = alloca float, align 4
  %30 = alloca float, align 4
  %31 = alloca float, align 4
  %32 = alloca float, align 4
  %33 = alloca float, align 4
  %34 = alloca float, align 4
  %35 = alloca float, align 4
  %36 = alloca float, align 4
  %37 = alloca float, align 4
  %38 = alloca float, align 4
  %39 = alloca float, align 4
  %40 = alloca float, align 4
  %41 = alloca float, align 4
  %42 = alloca float, align 4
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca [3 x ptr], align 16
  %49 = alloca float, align 4
  %50 = alloca float, align 4
  %51 = alloca float, align 4
  %52 = alloca float, align 4
  %53 = alloca float, align 4
  %54 = alloca float, align 4
  %55 = alloca float, align 4
  %56 = alloca float, align 4
  %57 = alloca float, align 4
  %58 = alloca float, align 4
  %59 = alloca float, align 4
  %60 = alloca float, align 4
  %61 = alloca float, align 4
  %62 = alloca float, align 4
  %63 = alloca float, align 4
  %64 = alloca float, align 4
  %65 = alloca float, align 4
  %66 = alloca float, align 4
  %67 = alloca float, align 4
  %68 = alloca float, align 4
  %69 = alloca float, align 4
  %70 = alloca float, align 4
  %71 = alloca float, align 4
  %72 = alloca float, align 4
  %73 = alloca float, align 4
  %74 = alloca float, align 4
  %75 = alloca float, align 4
  %76 = alloca float, align 4
  store i32 %0, ptr %13, align 4
  store i32 %1, ptr %14, align 4
  store i32 %2, ptr %15, align 4
  store i32 %3, ptr %16, align 4
  store i32 %4, ptr %17, align 4
  store i32 %5, ptr %18, align 4
  store float %6, ptr %19, align 4
  store float %7, ptr %20, align 4
  store float %8, ptr %21, align 4
  store ptr %9, ptr %22, align 8
  store ptr %10, ptr %23, align 8
  store ptr %11, ptr %24, align 8
  %77 = load ptr, ptr %22, align 8
  store ptr %77, ptr %48, align 8
  %78 = getelementptr inbounds ptr, ptr %48, i64 1
  %79 = load ptr, ptr %23, align 8
  store ptr %79, ptr %78, align 8
  %80 = getelementptr inbounds ptr, ptr %48, i64 2
  %81 = load ptr, ptr %24, align 8
  store ptr %81, ptr %80, align 8
  %82 = load float, ptr %19, align 4
  %83 = call float @llvm.fmuladd.f32(float %82, float 6.000000e+00, float -1.500000e+01)
  %84 = load float, ptr %19, align 4
  %85 = call float @llvm.fmuladd.f32(float %83, float %84, float 1.000000e+01)
  %86 = load float, ptr %19, align 4
  %87 = fmul float %85, %86
  %88 = load float, ptr %19, align 4
  %89 = fmul float %87, %88
  %90 = load float, ptr %19, align 4
  %91 = fmul float %89, %90
  store float %91, ptr %25, align 4
  %92 = load float, ptr %20, align 4
  %93 = call float @llvm.fmuladd.f32(float %92, float 6.000000e+00, float -1.500000e+01)
  %94 = load float, ptr %20, align 4
  %95 = call float @llvm.fmuladd.f32(float %93, float %94, float 1.000000e+01)
  %96 = load float, ptr %20, align 4
  %97 = fmul float %95, %96
  %98 = load float, ptr %20, align 4
  %99 = fmul float %97, %98
  %100 = load float, ptr %20, align 4
  %101 = fmul float %99, %100
  store float %101, ptr %26, align 4
  %102 = load float, ptr %21, align 4
  %103 = call float @llvm.fmuladd.f32(float %102, float 6.000000e+00, float -1.500000e+01)
  %104 = load float, ptr %21, align 4
  %105 = call float @llvm.fmuladd.f32(float %103, float %104, float 1.000000e+01)
  %106 = load float, ptr %21, align 4
  %107 = fmul float %105, %106
  %108 = load float, ptr %21, align 4
  %109 = fmul float %107, %108
  %110 = load float, ptr %21, align 4
  %111 = fmul float %109, %110
  store float %111, ptr %27, align 4
  %112 = load i32, ptr %17, align 4
  %113 = load i32, ptr %13, align 4
  %114 = add nsw i32 %112, %113
  %115 = sext i32 %114 to i64
  %116 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %115
  %117 = load i8, ptr %116, align 1
  %118 = zext i8 %117 to i32
  store i32 %118, ptr %43, align 4
  %119 = load i32, ptr %17, align 4
  %120 = load i32, ptr %15, align 4
  %121 = add nsw i32 %119, %120
  %122 = sext i32 %121 to i64
  %123 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %122
  %124 = load i8, ptr %123, align 1
  %125 = zext i8 %124 to i32
  store i32 %125, ptr %44, align 4
  %126 = load i32, ptr %18, align 4
  %127 = load i32, ptr %13, align 4
  %128 = add nsw i32 %126, %127
  %129 = sext i32 %128 to i64
  %130 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %129
  %131 = load i8, ptr %130, align 1
  %132 = zext i8 %131 to i32
  store i32 %132, ptr %45, align 4
  %133 = load i32, ptr %18, align 4
  %134 = load i32, ptr %15, align 4
  %135 = add nsw i32 %133, %134
  %136 = sext i32 %135 to i64
  %137 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %136
  %138 = load i8, ptr %137, align 1
  %139 = zext i8 %138 to i32
  store i32 %139, ptr %46, align 4
  %140 = load i32, ptr %43, align 4
  %141 = load i32, ptr %14, align 4
  %142 = add nsw i32 %140, %141
  %143 = sext i32 %142 to i64
  %144 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %143
  %145 = load i8, ptr %144, align 1
  %146 = zext i8 %145 to i32
  %147 = load float, ptr %19, align 4
  %148 = load float, ptr %20, align 4
  %149 = load float, ptr %21, align 4
  %150 = call float @stb__perlin_grad(i32 noundef %146, float noundef %147, float noundef %148, float noundef %149) #3
  store float %150, ptr %28, align 4
  %151 = load i32, ptr %43, align 4
  %152 = load i32, ptr %16, align 4
  %153 = add nsw i32 %151, %152
  %154 = sext i32 %153 to i64
  %155 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %154
  %156 = load i8, ptr %155, align 1
  %157 = zext i8 %156 to i32
  %158 = load float, ptr %19, align 4
  %159 = load float, ptr %20, align 4
  %160 = load float, ptr %21, align 4
  %161 = fsub float %160, 1.000000e+00
  %162 = call float @stb__perlin_grad(i32 noundef %157, float noundef %158, float noundef %159, float noundef %161) #3
  store float %162, ptr %29, align 4
  %163 = load i32, ptr %44, align 4
  %164 = load i32, ptr %14, align 4
  %165 = add nsw i32 %163, %164
  %166 = sext i32 %165 to i64
  %167 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %166
  %168 = load i8, ptr %167, align 1
  %169 = zext i8 %168 to i32
  %170 = load float, ptr %19, align 4
  %171 = load float, ptr %20, align 4
  %172 = fsub float %171, 1.000000e+00
  %173 = load float, ptr %21, align 4
  %174 = call float @stb__perlin_grad(i32 noundef %169, float noundef %170, float noundef %172, float noundef %173) #3
  store float %174, ptr %30, align 4
  %175 = load i32, ptr %44, align 4
  %176 = load i32, ptr %16, align 4
  %177 = add nsw i32 %175, %176
  %178 = sext i32 %177 to i64
  %179 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %178
  %180 = load i8, ptr %179, align 1
  %181 = zext i8 %180 to i32
  %182 = load float, ptr %19, align 4
  %183 = load float, ptr %20, align 4
  %184 = fsub float %183, 1.000000e+00
  %185 = load float, ptr %21, align 4
  %186 = fsub float %185, 1.000000e+00
  %187 = call float @stb__perlin_grad(i32 noundef %181, float noundef %182, float noundef %184, float noundef %186) #3
  store float %187, ptr %31, align 4
  %188 = load i32, ptr %45, align 4
  %189 = load i32, ptr %14, align 4
  %190 = add nsw i32 %188, %189
  %191 = sext i32 %190 to i64
  %192 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %191
  %193 = load i8, ptr %192, align 1
  %194 = zext i8 %193 to i32
  %195 = load float, ptr %19, align 4
  %196 = fsub float %195, 1.000000e+00
  %197 = load float, ptr %20, align 4
  %198 = load float, ptr %21, align 4
  %199 = call float @stb__perlin_grad(i32 noundef %194, float noundef %196, float noundef %197, float noundef %198) #3
  store float %199, ptr %32, align 4
  %200 = load i32, ptr %45, align 4
  %201 = load i32, ptr %16, align 4
  %202 = add nsw i32 %200, %201
  %203 = sext i32 %202 to i64
  %204 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %203
  %205 = load i8, ptr %204, align 1
  %206 = zext i8 %205 to i32
  %207 = load float, ptr %19, align 4
  %208 = fsub float %207, 1.000000e+00
  %209 = load float, ptr %20, align 4
  %210 = load float, ptr %21, align 4
  %211 = fsub float %210, 1.000000e+00
  %212 = call float @stb__perlin_grad(i32 noundef %206, float noundef %208, float noundef %209, float noundef %211) #3
  store float %212, ptr %33, align 4
  %213 = load i32, ptr %46, align 4
  %214 = load i32, ptr %14, align 4
  %215 = add nsw i32 %213, %214
  %216 = sext i32 %215 to i64
  %217 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %216
  %218 = load i8, ptr %217, align 1
  %219 = zext i8 %218 to i32
  %220 = load float, ptr %19, align 4
  %221 = fsub float %220, 1.000000e+00
  %222 = load float, ptr %20, align 4
  %223 = fsub float %222, 1.000000e+00
  %224 = load float, ptr %21, align 4
  %225 = call float @stb__perlin_grad(i32 noundef %219, float noundef %221, float noundef %223, float noundef %224) #3
  store float %225, ptr %34, align 4
  %226 = load i32, ptr %46, align 4
  %227 = load i32, ptr %16, align 4
  %228 = add nsw i32 %226, %227
  %229 = sext i32 %228 to i64
  %230 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %229
  %231 = load i8, ptr %230, align 1
  %232 = zext i8 %231 to i32
  %233 = load float, ptr %19, align 4
  %234 = fsub float %233, 1.000000e+00
  %235 = load float, ptr %20, align 4
  %236 = fsub float %235, 1.000000e+00
  %237 = load float, ptr %21, align 4
  %238 = fsub float %237, 1.000000e+00
  %239 = call float @stb__perlin_grad(i32 noundef %232, float noundef %234, float noundef %236, float noundef %238) #3
  store float %239, ptr %35, align 4
  %240 = load float, ptr %28, align 4
  %241 = load float, ptr %29, align 4
  %242 = load float, ptr %27, align 4
  %243 = call float @stb__perlin_lerp(float noundef %240, float noundef %241, float noundef %242) #3
  store float %243, ptr %36, align 4
  %244 = load float, ptr %30, align 4
  %245 = load float, ptr %31, align 4
  %246 = load float, ptr %27, align 4
  %247 = call float @stb__perlin_lerp(float noundef %244, float noundef %245, float noundef %246) #3
  store float %247, ptr %37, align 4
  %248 = load float, ptr %32, align 4
  %249 = load float, ptr %33, align 4
  %250 = load float, ptr %27, align 4
  %251 = call float @stb__perlin_lerp(float noundef %248, float noundef %249, float noundef %250) #3
  store float %251, ptr %38, align 4
  %252 = load float, ptr %34, align 4
  %253 = load float, ptr %35, align 4
  %254 = load float, ptr %27, align 4
  %255 = call float @stb__perlin_lerp(float noundef %252, float noundef %253, float noundef %254) #3
  store float %255, ptr %39, align 4
  %256 = load float, ptr %36, align 4
  %257 = load float, ptr %37, align 4
  %258 = load float, ptr %26, align 4
  %259 = call float @stb__perlin_lerp(float noundef %256, float noundef %257, float noundef %258) #3
  store float %259, ptr %40, align 4
  %260 = load float, ptr %38, align 4
  %261 = load float, ptr %39, align 4
  %262 = load float, ptr %26, align 4
  %263 = call float @stb__perlin_lerp(float noundef %260, float noundef %261, float noundef %262) #3
  store float %263, ptr %41, align 4
  %264 = load float, ptr %40, align 4
  %265 = load float, ptr %41, align 4
  %266 = load float, ptr %25, align 4
  %267 = call float @stb__perlin_lerp(float noundef %264, float noundef %265, float noundef %266) #3
  store float %267, ptr %42, align 4
  store i32 0, ptr %47, align 4
  br label %268

268:                                              ; preds = %503, %12
  %269 = load i32, ptr %47, align 4
  %270 = icmp slt i32 %269, 3
  br i1 %270, label %271, label %506

271:                                              ; preds = %268
  %272 = load float, ptr %25, align 4
  %273 = fsub float 1.000000e+00, %272
  store float %273, ptr %71, align 4
  %274 = load float, ptr %26, align 4
  %275 = fsub float 1.000000e+00, %274
  store float %275, ptr %72, align 4
  %276 = load float, ptr %27, align 4
  %277 = fsub float 1.000000e+00, %276
  store float %277, ptr %73, align 4
  %278 = load float, ptr %25, align 4
  store float %278, ptr %74, align 4
  %279 = load float, ptr %26, align 4
  store float %279, ptr %75, align 4
  %280 = load float, ptr %27, align 4
  store float %280, ptr %76, align 4
  %281 = load i32, ptr %47, align 4
  %282 = sext i32 %281 to i64
  %283 = getelementptr inbounds [3 x ptr], ptr %48, i64 0, i64 %282
  %284 = load ptr, ptr %283, align 8
  %285 = icmp eq ptr %284, null
  br i1 %285, label %286, label %287

286:                                              ; preds = %271
  br label %503

287:                                              ; preds = %271
  %288 = load i32, ptr %47, align 4
  %289 = icmp eq i32 %288, 0
  br i1 %289, label %290, label %301

290:                                              ; preds = %287
  %291 = load float, ptr %19, align 4
  %292 = call float @llvm.fmuladd.f32(float %291, float 3.000000e+01, float -6.000000e+01)
  %293 = load float, ptr %19, align 4
  %294 = call float @llvm.fmuladd.f32(float %292, float %293, float 3.000000e+01)
  %295 = load float, ptr %19, align 4
  %296 = fmul float %294, %295
  %297 = load float, ptr %19, align 4
  %298 = fmul float %296, %297
  store float %298, ptr %74, align 4
  %299 = load float, ptr %74, align 4
  %300 = fneg float %299
  store float %300, ptr %71, align 4
  br label %301

301:                                              ; preds = %290, %287
  %302 = load i32, ptr %47, align 4
  %303 = icmp eq i32 %302, 1
  br i1 %303, label %304, label %315

304:                                              ; preds = %301
  %305 = load float, ptr %20, align 4
  %306 = call float @llvm.fmuladd.f32(float %305, float 3.000000e+01, float -6.000000e+01)
  %307 = load float, ptr %20, align 4
  %308 = call float @llvm.fmuladd.f32(float %306, float %307, float 3.000000e+01)
  %309 = load float, ptr %20, align 4
  %310 = fmul float %308, %309
  %311 = load float, ptr %20, align 4
  %312 = fmul float %310, %311
  store float %312, ptr %75, align 4
  %313 = load float, ptr %75, align 4
  %314 = fneg float %313
  store float %314, ptr %72, align 4
  br label %315

315:                                              ; preds = %304, %301
  %316 = load i32, ptr %47, align 4
  %317 = icmp eq i32 %316, 2
  br i1 %317, label %318, label %329

318:                                              ; preds = %315
  %319 = load float, ptr %21, align 4
  %320 = call float @llvm.fmuladd.f32(float %319, float 3.000000e+01, float -6.000000e+01)
  %321 = load float, ptr %21, align 4
  %322 = call float @llvm.fmuladd.f32(float %320, float %321, float 3.000000e+01)
  %323 = load float, ptr %21, align 4
  %324 = fmul float %322, %323
  %325 = load float, ptr %21, align 4
  %326 = fmul float %324, %325
  store float %326, ptr %76, align 4
  %327 = load float, ptr %76, align 4
  %328 = fneg float %327
  store float %328, ptr %73, align 4
  br label %329

329:                                              ; preds = %318, %315
  %330 = load i32, ptr %43, align 4
  %331 = load i32, ptr %14, align 4
  %332 = add nsw i32 %330, %331
  %333 = sext i32 %332 to i64
  %334 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %333
  %335 = load i8, ptr %334, align 1
  %336 = zext i8 %335 to i64
  %337 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %336
  %338 = load i32, ptr %47, align 4
  %339 = sext i32 %338 to i64
  %340 = getelementptr inbounds [4 x float], ptr %337, i64 0, i64 %339
  %341 = load float, ptr %340, align 4
  store float %341, ptr %49, align 4
  %342 = load i32, ptr %43, align 4
  %343 = load i32, ptr %16, align 4
  %344 = add nsw i32 %342, %343
  %345 = sext i32 %344 to i64
  %346 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %345
  %347 = load i8, ptr %346, align 1
  %348 = zext i8 %347 to i64
  %349 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %348
  %350 = load i32, ptr %47, align 4
  %351 = sext i32 %350 to i64
  %352 = getelementptr inbounds [4 x float], ptr %349, i64 0, i64 %351
  %353 = load float, ptr %352, align 4
  store float %353, ptr %50, align 4
  %354 = load i32, ptr %44, align 4
  %355 = load i32, ptr %14, align 4
  %356 = add nsw i32 %354, %355
  %357 = sext i32 %356 to i64
  %358 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %357
  %359 = load i8, ptr %358, align 1
  %360 = zext i8 %359 to i64
  %361 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %360
  %362 = load i32, ptr %47, align 4
  %363 = sext i32 %362 to i64
  %364 = getelementptr inbounds [4 x float], ptr %361, i64 0, i64 %363
  %365 = load float, ptr %364, align 4
  store float %365, ptr %51, align 4
  %366 = load i32, ptr %44, align 4
  %367 = load i32, ptr %16, align 4
  %368 = add nsw i32 %366, %367
  %369 = sext i32 %368 to i64
  %370 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %369
  %371 = load i8, ptr %370, align 1
  %372 = zext i8 %371 to i64
  %373 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %372
  %374 = load i32, ptr %47, align 4
  %375 = sext i32 %374 to i64
  %376 = getelementptr inbounds [4 x float], ptr %373, i64 0, i64 %375
  %377 = load float, ptr %376, align 4
  store float %377, ptr %52, align 4
  %378 = load i32, ptr %45, align 4
  %379 = load i32, ptr %14, align 4
  %380 = add nsw i32 %378, %379
  %381 = sext i32 %380 to i64
  %382 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %381
  %383 = load i8, ptr %382, align 1
  %384 = zext i8 %383 to i64
  %385 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %384
  %386 = load i32, ptr %47, align 4
  %387 = sext i32 %386 to i64
  %388 = getelementptr inbounds [4 x float], ptr %385, i64 0, i64 %387
  %389 = load float, ptr %388, align 4
  store float %389, ptr %53, align 4
  %390 = load i32, ptr %45, align 4
  %391 = load i32, ptr %16, align 4
  %392 = add nsw i32 %390, %391
  %393 = sext i32 %392 to i64
  %394 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %393
  %395 = load i8, ptr %394, align 1
  %396 = zext i8 %395 to i64
  %397 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %396
  %398 = load i32, ptr %47, align 4
  %399 = sext i32 %398 to i64
  %400 = getelementptr inbounds [4 x float], ptr %397, i64 0, i64 %399
  %401 = load float, ptr %400, align 4
  store float %401, ptr %54, align 4
  %402 = load i32, ptr %46, align 4
  %403 = load i32, ptr %14, align 4
  %404 = add nsw i32 %402, %403
  %405 = sext i32 %404 to i64
  %406 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %405
  %407 = load i8, ptr %406, align 1
  %408 = zext i8 %407 to i64
  %409 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %408
  %410 = load i32, ptr %47, align 4
  %411 = sext i32 %410 to i64
  %412 = getelementptr inbounds [4 x float], ptr %409, i64 0, i64 %411
  %413 = load float, ptr %412, align 4
  store float %413, ptr %55, align 4
  %414 = load i32, ptr %46, align 4
  %415 = load i32, ptr %16, align 4
  %416 = add nsw i32 %414, %415
  %417 = sext i32 %416 to i64
  %418 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab_grad_idx, i64 0, i64 %417
  %419 = load i8, ptr %418, align 1
  %420 = zext i8 %419 to i64
  %421 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %420
  %422 = load i32, ptr %47, align 4
  %423 = sext i32 %422 to i64
  %424 = getelementptr inbounds [4 x float], ptr %421, i64 0, i64 %423
  %425 = load float, ptr %424, align 4
  store float %425, ptr %56, align 4
  %426 = load float, ptr %49, align 4
  %427 = load float, ptr %50, align 4
  %428 = load float, ptr %27, align 4
  %429 = call float @stb__perlin_lerp(float noundef %426, float noundef %427, float noundef %428) #3
  store float %429, ptr %57, align 4
  %430 = load float, ptr %51, align 4
  %431 = load float, ptr %52, align 4
  %432 = load float, ptr %27, align 4
  %433 = call float @stb__perlin_lerp(float noundef %430, float noundef %431, float noundef %432) #3
  store float %433, ptr %58, align 4
  %434 = load float, ptr %53, align 4
  %435 = load float, ptr %54, align 4
  %436 = load float, ptr %27, align 4
  %437 = call float @stb__perlin_lerp(float noundef %434, float noundef %435, float noundef %436) #3
  store float %437, ptr %59, align 4
  %438 = load float, ptr %55, align 4
  %439 = load float, ptr %56, align 4
  %440 = load float, ptr %27, align 4
  %441 = call float @stb__perlin_lerp(float noundef %438, float noundef %439, float noundef %440) #3
  store float %441, ptr %60, align 4
  %442 = load float, ptr %57, align 4
  %443 = load float, ptr %58, align 4
  %444 = load float, ptr %26, align 4
  %445 = call float @stb__perlin_lerp(float noundef %442, float noundef %443, float noundef %444) #3
  store float %445, ptr %61, align 4
  %446 = load float, ptr %59, align 4
  %447 = load float, ptr %60, align 4
  %448 = load float, ptr %26, align 4
  %449 = call float @stb__perlin_lerp(float noundef %446, float noundef %447, float noundef %448) #3
  store float %449, ptr %62, align 4
  %450 = load float, ptr %61, align 4
  %451 = load float, ptr %62, align 4
  %452 = load float, ptr %25, align 4
  %453 = call float @stb__perlin_lerp(float noundef %450, float noundef %451, float noundef %452) #3
  store float %453, ptr %63, align 4
  %454 = load float, ptr %28, align 4
  %455 = load float, ptr %73, align 4
  %456 = load float, ptr %29, align 4
  %457 = load float, ptr %76, align 4
  %458 = fmul float %456, %457
  %459 = call float @llvm.fmuladd.f32(float %454, float %455, float %458)
  store float %459, ptr %64, align 4
  %460 = load float, ptr %30, align 4
  %461 = load float, ptr %73, align 4
  %462 = load float, ptr %31, align 4
  %463 = load float, ptr %76, align 4
  %464 = fmul float %462, %463
  %465 = call float @llvm.fmuladd.f32(float %460, float %461, float %464)
  store float %465, ptr %65, align 4
  %466 = load float, ptr %32, align 4
  %467 = load float, ptr %73, align 4
  %468 = load float, ptr %33, align 4
  %469 = load float, ptr %76, align 4
  %470 = fmul float %468, %469
  %471 = call float @llvm.fmuladd.f32(float %466, float %467, float %470)
  store float %471, ptr %66, align 4
  %472 = load float, ptr %34, align 4
  %473 = load float, ptr %73, align 4
  %474 = load float, ptr %35, align 4
  %475 = load float, ptr %76, align 4
  %476 = fmul float %474, %475
  %477 = call float @llvm.fmuladd.f32(float %472, float %473, float %476)
  store float %477, ptr %67, align 4
  %478 = load float, ptr %64, align 4
  %479 = load float, ptr %72, align 4
  %480 = load float, ptr %65, align 4
  %481 = load float, ptr %75, align 4
  %482 = fmul float %480, %481
  %483 = call float @llvm.fmuladd.f32(float %478, float %479, float %482)
  store float %483, ptr %68, align 4
  %484 = load float, ptr %66, align 4
  %485 = load float, ptr %72, align 4
  %486 = load float, ptr %67, align 4
  %487 = load float, ptr %75, align 4
  %488 = fmul float %486, %487
  %489 = call float @llvm.fmuladd.f32(float %484, float %485, float %488)
  store float %489, ptr %69, align 4
  %490 = load float, ptr %68, align 4
  %491 = load float, ptr %71, align 4
  %492 = load float, ptr %69, align 4
  %493 = load float, ptr %74, align 4
  %494 = fmul float %492, %493
  %495 = call float @llvm.fmuladd.f32(float %490, float %491, float %494)
  store float %495, ptr %70, align 4
  %496 = load float, ptr %63, align 4
  %497 = load float, ptr %70, align 4
  %498 = fadd float %496, %497
  %499 = load i32, ptr %47, align 4
  %500 = sext i32 %499 to i64
  %501 = getelementptr inbounds [3 x ptr], ptr %48, i64 0, i64 %500
  %502 = load ptr, ptr %501, align 8
  store float %498, ptr %502, align 4
  br label %503

503:                                              ; preds = %329, %286
  %504 = load i32, ptr %47, align 4
  %505 = add nsw i32 %504, 1
  store i32 %505, ptr %47, align 4
  br label %268, !llvm.loop !5

506:                                              ; preds = %268
  %507 = load float, ptr %42, align 4
  ret float %507
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_perlin_noise3(float noundef %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store float %0, ptr %7, align 4
  store float %1, ptr %8, align 4
  store float %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store i32 %5, ptr %12, align 4
  %13 = load float, ptr %7, align 4
  %14 = load float, ptr %8, align 4
  %15 = load float, ptr %9, align 4
  %16 = load i32, ptr %10, align 4
  %17 = load i32, ptr %11, align 4
  %18 = load i32, ptr %12, align 4
  %19 = call float @stb_perlin_noise3_internal(float noundef %13, float noundef %14, float noundef %15, i32 noundef %16, i32 noundef %17, i32 noundef %18, i8 noundef zeroext 0) #3
  ret float %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stb_perlin_noise3_internal(float noundef %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i8 noundef zeroext %6) #0 {
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i8, align 1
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
  store float %0, ptr %8, align 4
  store float %1, ptr %9, align 4
  store float %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  store i8 %6, ptr %14, align 1
  %29 = load i32, ptr %11, align 4
  %30 = sub nsw i32 %29, 1
  %31 = and i32 %30, 255
  store i32 %31, ptr %15, align 4
  %32 = load i32, ptr %12, align 4
  %33 = sub nsw i32 %32, 1
  %34 = and i32 %33, 255
  store i32 %34, ptr %16, align 4
  %35 = load i32, ptr %13, align 4
  %36 = sub nsw i32 %35, 1
  %37 = and i32 %36, 255
  store i32 %37, ptr %17, align 4
  %38 = load float, ptr %8, align 4
  %39 = call i32 @stb__perlin_fastfloor(float noundef %38) #3
  store i32 %39, ptr %18, align 4
  %40 = load float, ptr %9, align 4
  %41 = call i32 @stb__perlin_fastfloor(float noundef %40) #3
  store i32 %41, ptr %19, align 4
  %42 = load float, ptr %10, align 4
  %43 = call i32 @stb__perlin_fastfloor(float noundef %42) #3
  store i32 %43, ptr %20, align 4
  %44 = load i32, ptr %18, align 4
  %45 = load i32, ptr %15, align 4
  %46 = and i32 %44, %45
  store i32 %46, ptr %21, align 4
  %47 = load i32, ptr %18, align 4
  %48 = add nsw i32 %47, 1
  %49 = load i32, ptr %15, align 4
  %50 = and i32 %48, %49
  store i32 %50, ptr %22, align 4
  %51 = load i32, ptr %19, align 4
  %52 = load i32, ptr %16, align 4
  %53 = and i32 %51, %52
  store i32 %53, ptr %23, align 4
  %54 = load i32, ptr %19, align 4
  %55 = add nsw i32 %54, 1
  %56 = load i32, ptr %16, align 4
  %57 = and i32 %55, %56
  store i32 %57, ptr %24, align 4
  %58 = load i32, ptr %20, align 4
  %59 = load i32, ptr %17, align 4
  %60 = and i32 %58, %59
  store i32 %60, ptr %25, align 4
  %61 = load i32, ptr %20, align 4
  %62 = add nsw i32 %61, 1
  %63 = load i32, ptr %17, align 4
  %64 = and i32 %62, %63
  store i32 %64, ptr %26, align 4
  %65 = load i8, ptr %14, align 1
  %66 = zext i8 %65 to i32
  %67 = and i32 %66, 255
  %68 = trunc i32 %67 to i8
  store i8 %68, ptr %14, align 1
  %69 = load i32, ptr %21, align 4
  %70 = load i8, ptr %14, align 1
  %71 = zext i8 %70 to i32
  %72 = add nsw i32 %69, %71
  %73 = sext i32 %72 to i64
  %74 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %73
  %75 = load i8, ptr %74, align 1
  %76 = zext i8 %75 to i32
  store i32 %76, ptr %27, align 4
  %77 = load i32, ptr %22, align 4
  %78 = load i8, ptr %14, align 1
  %79 = zext i8 %78 to i32
  %80 = add nsw i32 %77, %79
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds [512 x i8], ptr @stb__perlin_randtab, i64 0, i64 %81
  %83 = load i8, ptr %82, align 1
  %84 = zext i8 %83 to i32
  store i32 %84, ptr %28, align 4
  %85 = load i32, ptr %18, align 4
  %86 = sitofp i32 %85 to float
  %87 = load float, ptr %8, align 4
  %88 = fsub float %87, %86
  store float %88, ptr %8, align 4
  %89 = load i32, ptr %19, align 4
  %90 = sitofp i32 %89 to float
  %91 = load float, ptr %9, align 4
  %92 = fsub float %91, %90
  store float %92, ptr %9, align 4
  %93 = load i32, ptr %20, align 4
  %94 = sitofp i32 %93 to float
  %95 = load float, ptr %10, align 4
  %96 = fsub float %95, %94
  store float %96, ptr %10, align 4
  %97 = load i32, ptr %23, align 4
  %98 = load i32, ptr %25, align 4
  %99 = load i32, ptr %24, align 4
  %100 = load i32, ptr %26, align 4
  %101 = load i32, ptr %27, align 4
  %102 = load i32, ptr %28, align 4
  %103 = load float, ptr %8, align 4
  %104 = load float, ptr %9, align 4
  %105 = load float, ptr %10, align 4
  %106 = call float @stb__perlin_noise3_impl(i32 noundef %97, i32 noundef %98, i32 noundef %99, i32 noundef %100, i32 noundef %101, i32 noundef %102, float noundef %103, float noundef %104, float noundef %105, ptr noundef null, ptr noundef null, ptr noundef null) #3
  ret float %106
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_perlin_noise3_seed(float noundef %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) #0 {
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  store float %0, ptr %8, align 4
  store float %1, ptr %9, align 4
  store float %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  store i32 %6, ptr %14, align 4
  %15 = load float, ptr %8, align 4
  %16 = load float, ptr %9, align 4
  %17 = load float, ptr %10, align 4
  %18 = load i32, ptr %11, align 4
  %19 = load i32, ptr %12, align 4
  %20 = load i32, ptr %13, align 4
  %21 = load i32, ptr %14, align 4
  %22 = trunc i32 %21 to i8
  %23 = call float @stb_perlin_noise3_internal(float noundef %15, float noundef %16, float noundef %17, i32 noundef %18, i32 noundef %19, i32 noundef %20, i8 noundef zeroext %22) #3
  ret float %23
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_perlin_noise3_wrap_nonpow2(float noundef %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i8 noundef zeroext %6) #0 {
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i8, align 1
  store float %0, ptr %8, align 4
  store float %1, ptr %9, align 4
  store float %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  store i8 %6, ptr %14, align 1
  %15 = load float, ptr %8, align 4
  %16 = load float, ptr %9, align 4
  %17 = load float, ptr %10, align 4
  %18 = load i32, ptr %11, align 4
  %19 = load i32, ptr %12, align 4
  %20 = load i32, ptr %13, align 4
  %21 = load i8, ptr %14, align 1
  %22 = zext i8 %21 to i32
  %23 = call float @stb_perlin_noise3_derivatives(float noundef %15, float noundef %16, float noundef %17, i32 noundef %18, i32 noundef %19, i32 noundef %20, i32 noundef %22, ptr noundef null, ptr noundef null, ptr noundef null) #3
  ret float %23
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_perlin_ridge_noise3(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, i32 noundef %6) #0 {
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  store float %0, ptr %8, align 4
  store float %1, ptr %9, align 4
  store float %2, ptr %10, align 4
  store float %3, ptr %11, align 4
  store float %4, ptr %12, align 4
  store float %5, ptr %13, align 4
  store i32 %6, ptr %14, align 4
  store float 1.000000e+00, ptr %16, align 4
  store float 1.000000e+00, ptr %17, align 4
  store float 5.000000e-01, ptr %18, align 4
  store float 0.000000e+00, ptr %19, align 4
  store i32 0, ptr %15, align 4
  br label %21

21:                                               ; preds = %60, %7
  %22 = load i32, ptr %15, align 4
  %23 = load i32, ptr %14, align 4
  %24 = icmp slt i32 %22, %23
  br i1 %24, label %25, label %63

25:                                               ; preds = %21
  %26 = load float, ptr %8, align 4
  %27 = load float, ptr %16, align 4
  %28 = fmul float %26, %27
  %29 = load float, ptr %9, align 4
  %30 = load float, ptr %16, align 4
  %31 = fmul float %29, %30
  %32 = load float, ptr %10, align 4
  %33 = load float, ptr %16, align 4
  %34 = fmul float %32, %33
  %35 = load i32, ptr %15, align 4
  %36 = trunc i32 %35 to i8
  %37 = call float @stb_perlin_noise3_internal(float noundef %28, float noundef %31, float noundef %34, i32 noundef 0, i32 noundef 0, i32 noundef 0, i8 noundef zeroext %36) #3
  store float %37, ptr %20, align 4
  %38 = load float, ptr %13, align 4
  %39 = load float, ptr %20, align 4
  %40 = fpext float %39 to double
  %41 = call double @fabs(double noundef %40) #3
  %42 = fptrunc double %41 to float
  %43 = fsub float %38, %42
  store float %43, ptr %20, align 4
  %44 = load float, ptr %20, align 4
  %45 = load float, ptr %20, align 4
  %46 = fmul float %44, %45
  store float %46, ptr %20, align 4
  %47 = load float, ptr %20, align 4
  %48 = load float, ptr %18, align 4
  %49 = fmul float %47, %48
  %50 = load float, ptr %17, align 4
  %51 = load float, ptr %19, align 4
  %52 = call float @llvm.fmuladd.f32(float %49, float %50, float %51)
  store float %52, ptr %19, align 4
  %53 = load float, ptr %20, align 4
  store float %53, ptr %17, align 4
  %54 = load float, ptr %11, align 4
  %55 = load float, ptr %16, align 4
  %56 = fmul float %55, %54
  store float %56, ptr %16, align 4
  %57 = load float, ptr %12, align 4
  %58 = load float, ptr %18, align 4
  %59 = fmul float %58, %57
  store float %59, ptr %18, align 4
  br label %60

60:                                               ; preds = %25
  %61 = load i32, ptr %15, align 4
  %62 = add nsw i32 %61, 1
  store i32 %62, ptr %15, align 4
  br label %21, !llvm.loop !7

63:                                               ; preds = %21
  %64 = load float, ptr %19, align 4
  ret float %64
}

declare dso_local double @fabs(double noundef) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_perlin_fbm_noise3(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, i32 noundef %5) #0 {
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  store float %0, ptr %7, align 4
  store float %1, ptr %8, align 4
  store float %2, ptr %9, align 4
  store float %3, ptr %10, align 4
  store float %4, ptr %11, align 4
  store i32 %5, ptr %12, align 4
  store float 1.000000e+00, ptr %14, align 4
  store float 1.000000e+00, ptr %15, align 4
  store float 0.000000e+00, ptr %16, align 4
  store i32 0, ptr %13, align 4
  br label %17

17:                                               ; preds = %43, %6
  %18 = load i32, ptr %13, align 4
  %19 = load i32, ptr %12, align 4
  %20 = icmp slt i32 %18, %19
  br i1 %20, label %21, label %46

21:                                               ; preds = %17
  %22 = load float, ptr %7, align 4
  %23 = load float, ptr %14, align 4
  %24 = fmul float %22, %23
  %25 = load float, ptr %8, align 4
  %26 = load float, ptr %14, align 4
  %27 = fmul float %25, %26
  %28 = load float, ptr %9, align 4
  %29 = load float, ptr %14, align 4
  %30 = fmul float %28, %29
  %31 = load i32, ptr %13, align 4
  %32 = trunc i32 %31 to i8
  %33 = call float @stb_perlin_noise3_internal(float noundef %24, float noundef %27, float noundef %30, i32 noundef 0, i32 noundef 0, i32 noundef 0, i8 noundef zeroext %32) #3
  %34 = load float, ptr %15, align 4
  %35 = load float, ptr %16, align 4
  %36 = call float @llvm.fmuladd.f32(float %33, float %34, float %35)
  store float %36, ptr %16, align 4
  %37 = load float, ptr %10, align 4
  %38 = load float, ptr %14, align 4
  %39 = fmul float %38, %37
  store float %39, ptr %14, align 4
  %40 = load float, ptr %11, align 4
  %41 = load float, ptr %15, align 4
  %42 = fmul float %41, %40
  store float %42, ptr %15, align 4
  br label %43

43:                                               ; preds = %21
  %44 = load i32, ptr %13, align 4
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %13, align 4
  br label %17, !llvm.loop !8

46:                                               ; preds = %17
  %47 = load float, ptr %16, align 4
  ret float %47
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stb_perlin_turbulence_noise3(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, i32 noundef %5) #0 {
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  store float %0, ptr %7, align 4
  store float %1, ptr %8, align 4
  store float %2, ptr %9, align 4
  store float %3, ptr %10, align 4
  store float %4, ptr %11, align 4
  store i32 %5, ptr %12, align 4
  store float 1.000000e+00, ptr %14, align 4
  store float 1.000000e+00, ptr %15, align 4
  store float 0.000000e+00, ptr %16, align 4
  store i32 0, ptr %13, align 4
  br label %18

18:                                               ; preds = %49, %6
  %19 = load i32, ptr %13, align 4
  %20 = load i32, ptr %12, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %22, label %52

22:                                               ; preds = %18
  %23 = load float, ptr %7, align 4
  %24 = load float, ptr %14, align 4
  %25 = fmul float %23, %24
  %26 = load float, ptr %8, align 4
  %27 = load float, ptr %14, align 4
  %28 = fmul float %26, %27
  %29 = load float, ptr %9, align 4
  %30 = load float, ptr %14, align 4
  %31 = fmul float %29, %30
  %32 = load i32, ptr %13, align 4
  %33 = trunc i32 %32 to i8
  %34 = call float @stb_perlin_noise3_internal(float noundef %25, float noundef %28, float noundef %31, i32 noundef 0, i32 noundef 0, i32 noundef 0, i8 noundef zeroext %33) #3
  %35 = load float, ptr %15, align 4
  %36 = fmul float %34, %35
  store float %36, ptr %17, align 4
  %37 = load float, ptr %17, align 4
  %38 = fpext float %37 to double
  %39 = call double @fabs(double noundef %38) #3
  %40 = fptrunc double %39 to float
  %41 = load float, ptr %16, align 4
  %42 = fadd float %41, %40
  store float %42, ptr %16, align 4
  %43 = load float, ptr %10, align 4
  %44 = load float, ptr %14, align 4
  %45 = fmul float %44, %43
  store float %45, ptr %14, align 4
  %46 = load float, ptr %11, align 4
  %47 = load float, ptr %15, align 4
  %48 = fmul float %47, %46
  store float %48, ptr %15, align 4
  br label %49

49:                                               ; preds = %22
  %50 = load i32, ptr %13, align 4
  %51 = add nsw i32 %50, 1
  store i32 %51, ptr %13, align 4
  br label %18, !llvm.loop !9

52:                                               ; preds = %18
  %53 = load float, ptr %16, align 4
  ret float %53
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stb__perlin_grad(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca ptr, align 8
  store i32 %0, ptr %5, align 4
  store float %1, ptr %6, align 4
  store float %2, ptr %7, align 4
  store float %3, ptr %8, align 4
  %10 = load i32, ptr %5, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds [12 x [4 x float]], ptr @stb__perlin_basistab, i64 0, i64 %11
  %13 = getelementptr inbounds [4 x float], ptr %12, i64 0, i64 0
  store ptr %13, ptr %9, align 8
  %14 = load ptr, ptr %9, align 8
  %15 = getelementptr inbounds float, ptr %14, i64 0
  %16 = load float, ptr %15, align 4
  %17 = load float, ptr %6, align 4
  %18 = load ptr, ptr %9, align 8
  %19 = getelementptr inbounds float, ptr %18, i64 1
  %20 = load float, ptr %19, align 4
  %21 = load float, ptr %7, align 4
  %22 = fmul float %20, %21
  %23 = call float @llvm.fmuladd.f32(float %16, float %17, float %22)
  %24 = load ptr, ptr %9, align 8
  %25 = getelementptr inbounds float, ptr %24, i64 2
  %26 = load float, ptr %25, align 4
  %27 = load float, ptr %8, align 4
  %28 = call float @llvm.fmuladd.f32(float %26, float %27, float %23)
  ret float %28
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stb__perlin_lerp(float noundef %0, float noundef %1, float noundef %2) #0 {
  %4 = alloca float, align 4
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  store float %0, ptr %4, align 4
  store float %1, ptr %5, align 4
  store float %2, ptr %6, align 4
  %7 = load float, ptr %4, align 4
  %8 = load float, ptr %5, align 4
  %9 = load float, ptr %4, align 4
  %10 = fsub float %8, %9
  %11 = load float, ptr %6, align 4
  %12 = call float @llvm.fmuladd.f32(float %10, float %11, float %7)
  ret float %12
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
