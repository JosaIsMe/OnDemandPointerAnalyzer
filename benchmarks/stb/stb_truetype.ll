; ModuleID = 'stb_truetype.h'
source_filename = "stb_truetype.h"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux4.19.0-musl"

%struct.stbtt_fontinfo = type { ptr, ptr, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, %struct.stbtt__buf, %struct.stbtt__buf, %struct.stbtt__buf, %struct.stbtt__buf, %struct.stbtt__buf, %struct.stbtt__buf }
%struct.stbtt__buf = type { ptr, i32, i32 }
%struct.stbtt__csctx = type { i32, i32, float, float, float, float, i32, i32, i32, i32, ptr, i32 }
%struct.stbtt_vertex = type { i16, i16, i16, i16, i16, i16, i8, i8 }
%struct.stbtt_kerningentry = type { i32, i32, i32 }
%struct.stbtt__point = type { float, float }
%struct.stbtt__edge = type { float, float, float, float, i32 }
%struct.stbtt__bitmap = type { i32, i32, i32, ptr }
%struct.stbtt_bakedchar = type { i16, i16, i16, i16, float, float, float }
%struct.stbtt_aligned_quad = type { float, float, float, float, float, float, float, float }
%struct.stbtt_pack_context = type { ptr, ptr, i32, i32, i32, i32, i32, i32, i32, ptr, ptr }
%struct.stbrp_context = type { i32, i32, i32, i32, i32 }
%struct.stbtt_pack_range = type { float, i32, ptr, i32, ptr, i8, i8 }
%struct.stbrp_rect = type { i32, i32, i32, i32, i32, i32 }
%struct.stbtt_packedchar = type { i16, i16, i16, i16, float, float, float, float, float }
%struct.stbtt__hheap = type { ptr, ptr, i32 }
%struct.stbtt__active_edge = type { ptr, float, float, float, float, float, float }
%struct.stbtt__hheap_chunk = type { ptr }

@.str = private unnamed_addr constant [5 x i8] c"OS/2\00", align 1
@.str.1 = private unnamed_addr constant [5 x i8] c"post\00", align 1
@.str.2 = private unnamed_addr constant [5 x i8] c"name\00", align 1
@__const.stbtt__GetGlyphShapeTT.mtx = private unnamed_addr constant [6 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], align 16
@.str.3 = private unnamed_addr constant [5 x i8] c"SVG \00", align 1
@__const.stbtt__compute_crossings_x.ray = private unnamed_addr constant [2 x float] [float 1.000000e+00, float 0.000000e+00], align 4
@.str.4 = private unnamed_addr constant [5 x i8] c"ttcf\00", align 1
@.str.5 = private unnamed_addr constant [5 x i8] c"typ1\00", align 1
@.str.6 = private unnamed_addr constant [5 x i8] c"OTTO\00", align 1
@.str.7 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.8 = private unnamed_addr constant [5 x i8] c"cmap\00", align 1
@.str.9 = private unnamed_addr constant [5 x i8] c"loca\00", align 1
@.str.10 = private unnamed_addr constant [5 x i8] c"head\00", align 1
@.str.11 = private unnamed_addr constant [5 x i8] c"glyf\00", align 1
@.str.12 = private unnamed_addr constant [5 x i8] c"hhea\00", align 1
@.str.13 = private unnamed_addr constant [5 x i8] c"hmtx\00", align 1
@.str.14 = private unnamed_addr constant [5 x i8] c"vhea\00", align 1
@.str.15 = private unnamed_addr constant [5 x i8] c"vmtx\00", align 1
@.str.16 = private unnamed_addr constant [5 x i8] c"kern\00", align 1
@.str.17 = private unnamed_addr constant [5 x i8] c"GPOS\00", align 1
@.str.18 = private unnamed_addr constant [5 x i8] c"CFF \00", align 1
@.str.19 = private unnamed_addr constant [5 x i8] c"maxp\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_FindGlyphIndex(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i16, align 2
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i16, align 2
  %13 = alloca i16, align 2
  %14 = alloca i16, align 2
  %15 = alloca i16, align 2
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i16, align 2
  %19 = alloca i16, align 2
  %20 = alloca i16, align 2
  %21 = alloca i16, align 2
  %22 = alloca i16, align 2
  %23 = alloca i16, align 2
  %24 = alloca i16, align 2
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %32, i32 0, i32 1
  %34 = load ptr, ptr %33, align 8
  store ptr %34, ptr %6, align 8
  %35 = load ptr, ptr %4, align 8
  %36 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %35, i32 0, i32 14
  %37 = load i32, ptr %36, align 8
  store i32 %37, ptr %7, align 4
  %38 = load ptr, ptr %6, align 8
  %39 = load i32, ptr %7, align 4
  %40 = zext i32 %39 to i64
  %41 = getelementptr inbounds i8, ptr %38, i64 %40
  %42 = getelementptr inbounds i8, ptr %41, i64 0
  %43 = call zeroext i16 @ttUSHORT(ptr noundef %42) #5
  store i16 %43, ptr %8, align 2
  %44 = load i16, ptr %8, align 2
  %45 = zext i16 %44 to i32
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %47, label %71

47:                                               ; preds = %2
  %48 = load ptr, ptr %6, align 8
  %49 = load i32, ptr %7, align 4
  %50 = zext i32 %49 to i64
  %51 = getelementptr inbounds i8, ptr %48, i64 %50
  %52 = getelementptr inbounds i8, ptr %51, i64 2
  %53 = call zeroext i16 @ttUSHORT(ptr noundef %52) #5
  %54 = zext i16 %53 to i32
  store i32 %54, ptr %9, align 4
  %55 = load i32, ptr %5, align 4
  %56 = load i32, ptr %9, align 4
  %57 = sub nsw i32 %56, 6
  %58 = icmp slt i32 %55, %57
  br i1 %58, label %59, label %70

59:                                               ; preds = %47
  %60 = load ptr, ptr %6, align 8
  %61 = load i32, ptr %7, align 4
  %62 = zext i32 %61 to i64
  %63 = getelementptr inbounds i8, ptr %60, i64 %62
  %64 = getelementptr inbounds i8, ptr %63, i64 6
  %65 = load i32, ptr %5, align 4
  %66 = sext i32 %65 to i64
  %67 = getelementptr inbounds i8, ptr %64, i64 %66
  %68 = load i8, ptr %67, align 1
  %69 = zext i8 %68 to i32
  store i32 %69, ptr %3, align 4
  br label %440

70:                                               ; preds = %47
  store i32 0, ptr %3, align 4
  br label %440

71:                                               ; preds = %2
  %72 = load i16, ptr %8, align 2
  %73 = zext i16 %72 to i32
  %74 = icmp eq i32 %73, 6
  br i1 %74, label %75, label %114

75:                                               ; preds = %71
  %76 = load ptr, ptr %6, align 8
  %77 = load i32, ptr %7, align 4
  %78 = zext i32 %77 to i64
  %79 = getelementptr inbounds i8, ptr %76, i64 %78
  %80 = getelementptr inbounds i8, ptr %79, i64 6
  %81 = call zeroext i16 @ttUSHORT(ptr noundef %80) #5
  %82 = zext i16 %81 to i32
  store i32 %82, ptr %10, align 4
  %83 = load ptr, ptr %6, align 8
  %84 = load i32, ptr %7, align 4
  %85 = zext i32 %84 to i64
  %86 = getelementptr inbounds i8, ptr %83, i64 %85
  %87 = getelementptr inbounds i8, ptr %86, i64 8
  %88 = call zeroext i16 @ttUSHORT(ptr noundef %87) #5
  %89 = zext i16 %88 to i32
  store i32 %89, ptr %11, align 4
  %90 = load i32, ptr %5, align 4
  %91 = load i32, ptr %10, align 4
  %92 = icmp uge i32 %90, %91
  br i1 %92, label %93, label %113

93:                                               ; preds = %75
  %94 = load i32, ptr %5, align 4
  %95 = load i32, ptr %10, align 4
  %96 = load i32, ptr %11, align 4
  %97 = add i32 %95, %96
  %98 = icmp ult i32 %94, %97
  br i1 %98, label %99, label %113

99:                                               ; preds = %93
  %100 = load ptr, ptr %6, align 8
  %101 = load i32, ptr %7, align 4
  %102 = zext i32 %101 to i64
  %103 = getelementptr inbounds i8, ptr %100, i64 %102
  %104 = getelementptr inbounds i8, ptr %103, i64 10
  %105 = load i32, ptr %5, align 4
  %106 = load i32, ptr %10, align 4
  %107 = sub i32 %105, %106
  %108 = mul i32 %107, 2
  %109 = zext i32 %108 to i64
  %110 = getelementptr inbounds i8, ptr %104, i64 %109
  %111 = call zeroext i16 @ttUSHORT(ptr noundef %110) #5
  %112 = zext i16 %111 to i32
  store i32 %112, ptr %3, align 4
  br label %440

113:                                              ; preds = %93, %75
  store i32 0, ptr %3, align 4
  br label %440

114:                                              ; preds = %71
  %115 = load i16, ptr %8, align 2
  %116 = zext i16 %115 to i32
  %117 = icmp eq i32 %116, 2
  br i1 %117, label %118, label %119

118:                                              ; preds = %114
  store i32 0, ptr %3, align 4
  br label %440

119:                                              ; preds = %114
  %120 = load i16, ptr %8, align 2
  %121 = zext i16 %120 to i32
  %122 = icmp eq i32 %121, 4
  br i1 %122, label %123, label %349

123:                                              ; preds = %119
  %124 = load ptr, ptr %6, align 8
  %125 = load i32, ptr %7, align 4
  %126 = zext i32 %125 to i64
  %127 = getelementptr inbounds i8, ptr %124, i64 %126
  %128 = getelementptr inbounds i8, ptr %127, i64 6
  %129 = call zeroext i16 @ttUSHORT(ptr noundef %128) #5
  %130 = zext i16 %129 to i32
  %131 = ashr i32 %130, 1
  %132 = trunc i32 %131 to i16
  store i16 %132, ptr %12, align 2
  %133 = load ptr, ptr %6, align 8
  %134 = load i32, ptr %7, align 4
  %135 = zext i32 %134 to i64
  %136 = getelementptr inbounds i8, ptr %133, i64 %135
  %137 = getelementptr inbounds i8, ptr %136, i64 8
  %138 = call zeroext i16 @ttUSHORT(ptr noundef %137) #5
  %139 = zext i16 %138 to i32
  %140 = ashr i32 %139, 1
  %141 = trunc i32 %140 to i16
  store i16 %141, ptr %13, align 2
  %142 = load ptr, ptr %6, align 8
  %143 = load i32, ptr %7, align 4
  %144 = zext i32 %143 to i64
  %145 = getelementptr inbounds i8, ptr %142, i64 %144
  %146 = getelementptr inbounds i8, ptr %145, i64 10
  %147 = call zeroext i16 @ttUSHORT(ptr noundef %146) #5
  store i16 %147, ptr %14, align 2
  %148 = load ptr, ptr %6, align 8
  %149 = load i32, ptr %7, align 4
  %150 = zext i32 %149 to i64
  %151 = getelementptr inbounds i8, ptr %148, i64 %150
  %152 = getelementptr inbounds i8, ptr %151, i64 12
  %153 = call zeroext i16 @ttUSHORT(ptr noundef %152) #5
  %154 = zext i16 %153 to i32
  %155 = ashr i32 %154, 1
  %156 = trunc i32 %155 to i16
  store i16 %156, ptr %15, align 2
  %157 = load i32, ptr %7, align 4
  %158 = add i32 %157, 14
  store i32 %158, ptr %16, align 4
  %159 = load i32, ptr %16, align 4
  store i32 %159, ptr %17, align 4
  %160 = load i32, ptr %5, align 4
  %161 = icmp sgt i32 %160, 65535
  br i1 %161, label %162, label %163

162:                                              ; preds = %123
  store i32 0, ptr %3, align 4
  br label %440

163:                                              ; preds = %123
  %164 = load i32, ptr %5, align 4
  %165 = load ptr, ptr %6, align 8
  %166 = load i32, ptr %17, align 4
  %167 = zext i32 %166 to i64
  %168 = getelementptr inbounds i8, ptr %165, i64 %167
  %169 = load i16, ptr %15, align 2
  %170 = zext i16 %169 to i32
  %171 = mul nsw i32 %170, 2
  %172 = sext i32 %171 to i64
  %173 = getelementptr inbounds i8, ptr %168, i64 %172
  %174 = call zeroext i16 @ttUSHORT(ptr noundef %173) #5
  %175 = zext i16 %174 to i32
  %176 = icmp sge i32 %164, %175
  br i1 %176, label %177, label %183

177:                                              ; preds = %163
  %178 = load i16, ptr %15, align 2
  %179 = zext i16 %178 to i32
  %180 = mul nsw i32 %179, 2
  %181 = load i32, ptr %17, align 4
  %182 = add i32 %181, %180
  store i32 %182, ptr %17, align 4
  br label %183

183:                                              ; preds = %177, %163
  %184 = load i32, ptr %17, align 4
  %185 = sub i32 %184, 2
  store i32 %185, ptr %17, align 4
  br label %186

186:                                              ; preds = %214, %183
  %187 = load i16, ptr %14, align 2
  %188 = icmp ne i16 %187, 0
  br i1 %188, label %189, label %217

189:                                              ; preds = %186
  %190 = load i16, ptr %13, align 2
  %191 = zext i16 %190 to i32
  %192 = ashr i32 %191, 1
  %193 = trunc i32 %192 to i16
  store i16 %193, ptr %13, align 2
  %194 = load ptr, ptr %6, align 8
  %195 = load i32, ptr %17, align 4
  %196 = zext i32 %195 to i64
  %197 = getelementptr inbounds i8, ptr %194, i64 %196
  %198 = load i16, ptr %13, align 2
  %199 = zext i16 %198 to i32
  %200 = mul nsw i32 %199, 2
  %201 = sext i32 %200 to i64
  %202 = getelementptr inbounds i8, ptr %197, i64 %201
  %203 = call zeroext i16 @ttUSHORT(ptr noundef %202) #5
  store i16 %203, ptr %18, align 2
  %204 = load i32, ptr %5, align 4
  %205 = load i16, ptr %18, align 2
  %206 = zext i16 %205 to i32
  %207 = icmp sgt i32 %204, %206
  br i1 %207, label %208, label %214

208:                                              ; preds = %189
  %209 = load i16, ptr %13, align 2
  %210 = zext i16 %209 to i32
  %211 = mul nsw i32 %210, 2
  %212 = load i32, ptr %17, align 4
  %213 = add i32 %212, %211
  store i32 %213, ptr %17, align 4
  br label %214

214:                                              ; preds = %208, %189
  %215 = load i16, ptr %14, align 2
  %216 = add i16 %215, -1
  store i16 %216, ptr %14, align 2
  br label %186, !llvm.loop !5

217:                                              ; preds = %186
  %218 = load i32, ptr %17, align 4
  %219 = add i32 %218, 2
  store i32 %219, ptr %17, align 4
  %220 = load i32, ptr %17, align 4
  %221 = load i32, ptr %16, align 4
  %222 = sub i32 %220, %221
  %223 = lshr i32 %222, 1
  %224 = trunc i32 %223 to i16
  store i16 %224, ptr %24, align 2
  %225 = load ptr, ptr %6, align 8
  %226 = load i32, ptr %7, align 4
  %227 = zext i32 %226 to i64
  %228 = getelementptr inbounds i8, ptr %225, i64 %227
  %229 = getelementptr inbounds i8, ptr %228, i64 14
  %230 = load i16, ptr %12, align 2
  %231 = zext i16 %230 to i32
  %232 = mul nsw i32 %231, 2
  %233 = sext i32 %232 to i64
  %234 = getelementptr inbounds i8, ptr %229, i64 %233
  %235 = getelementptr inbounds i8, ptr %234, i64 2
  %236 = load i16, ptr %24, align 2
  %237 = zext i16 %236 to i32
  %238 = mul nsw i32 2, %237
  %239 = sext i32 %238 to i64
  %240 = getelementptr inbounds i8, ptr %235, i64 %239
  %241 = call zeroext i16 @ttUSHORT(ptr noundef %240) #5
  store i16 %241, ptr %20, align 2
  %242 = load ptr, ptr %6, align 8
  %243 = load i32, ptr %16, align 4
  %244 = zext i32 %243 to i64
  %245 = getelementptr inbounds i8, ptr %242, i64 %244
  %246 = load i16, ptr %24, align 2
  %247 = zext i16 %246 to i32
  %248 = mul nsw i32 2, %247
  %249 = sext i32 %248 to i64
  %250 = getelementptr inbounds i8, ptr %245, i64 %249
  %251 = call zeroext i16 @ttUSHORT(ptr noundef %250) #5
  store i16 %251, ptr %21, align 2
  %252 = load i32, ptr %5, align 4
  %253 = load i16, ptr %20, align 2
  %254 = zext i16 %253 to i32
  %255 = icmp slt i32 %252, %254
  br i1 %255, label %261, label %256

256:                                              ; preds = %217
  %257 = load i32, ptr %5, align 4
  %258 = load i16, ptr %21, align 2
  %259 = zext i16 %258 to i32
  %260 = icmp sgt i32 %257, %259
  br i1 %260, label %261, label %262

261:                                              ; preds = %256, %217
  store i32 0, ptr %3, align 4
  br label %440

262:                                              ; preds = %256
  %263 = load ptr, ptr %6, align 8
  %264 = load i32, ptr %7, align 4
  %265 = zext i32 %264 to i64
  %266 = getelementptr inbounds i8, ptr %263, i64 %265
  %267 = getelementptr inbounds i8, ptr %266, i64 14
  %268 = load i16, ptr %12, align 2
  %269 = zext i16 %268 to i32
  %270 = mul nsw i32 %269, 6
  %271 = sext i32 %270 to i64
  %272 = getelementptr inbounds i8, ptr %267, i64 %271
  %273 = getelementptr inbounds i8, ptr %272, i64 2
  %274 = load i16, ptr %24, align 2
  %275 = zext i16 %274 to i32
  %276 = mul nsw i32 2, %275
  %277 = sext i32 %276 to i64
  %278 = getelementptr inbounds i8, ptr %273, i64 %277
  %279 = call zeroext i16 @ttUSHORT(ptr noundef %278) #5
  store i16 %279, ptr %19, align 2
  %280 = load ptr, ptr %6, align 8
  %281 = load i32, ptr %7, align 4
  %282 = zext i32 %281 to i64
  %283 = getelementptr inbounds i8, ptr %280, i64 %282
  %284 = getelementptr inbounds i8, ptr %283, i64 14
  %285 = load i16, ptr %12, align 2
  %286 = zext i16 %285 to i32
  %287 = mul nsw i32 %286, 4
  %288 = sext i32 %287 to i64
  %289 = getelementptr inbounds i8, ptr %284, i64 %288
  %290 = getelementptr inbounds i8, ptr %289, i64 2
  %291 = load i16, ptr %24, align 2
  %292 = zext i16 %291 to i32
  %293 = mul nsw i32 2, %292
  %294 = sext i32 %293 to i64
  %295 = getelementptr inbounds i8, ptr %290, i64 %294
  %296 = call signext i16 @ttSHORT(ptr noundef %295) #5
  store i16 %296, ptr %23, align 2
  %297 = load i16, ptr %19, align 2
  %298 = zext i16 %297 to i32
  %299 = icmp eq i32 %298, 0
  br i1 %299, label %300, label %307

300:                                              ; preds = %262
  %301 = load i32, ptr %5, align 4
  %302 = load i16, ptr %23, align 2
  %303 = sext i16 %302 to i32
  %304 = add nsw i32 %301, %303
  %305 = trunc i32 %304 to i16
  %306 = zext i16 %305 to i32
  store i32 %306, ptr %3, align 4
  br label %440

307:                                              ; preds = %262
  %308 = load ptr, ptr %6, align 8
  %309 = load i16, ptr %19, align 2
  %310 = zext i16 %309 to i32
  %311 = sext i32 %310 to i64
  %312 = getelementptr inbounds i8, ptr %308, i64 %311
  %313 = load i32, ptr %5, align 4
  %314 = load i16, ptr %20, align 2
  %315 = zext i16 %314 to i32
  %316 = sub nsw i32 %313, %315
  %317 = mul nsw i32 %316, 2
  %318 = sext i32 %317 to i64
  %319 = getelementptr inbounds i8, ptr %312, i64 %318
  %320 = load i32, ptr %7, align 4
  %321 = zext i32 %320 to i64
  %322 = getelementptr inbounds i8, ptr %319, i64 %321
  %323 = getelementptr inbounds i8, ptr %322, i64 14
  %324 = load i16, ptr %12, align 2
  %325 = zext i16 %324 to i32
  %326 = mul nsw i32 %325, 6
  %327 = sext i32 %326 to i64
  %328 = getelementptr inbounds i8, ptr %323, i64 %327
  %329 = getelementptr inbounds i8, ptr %328, i64 2
  %330 = load i16, ptr %24, align 2
  %331 = zext i16 %330 to i32
  %332 = mul nsw i32 2, %331
  %333 = sext i32 %332 to i64
  %334 = getelementptr inbounds i8, ptr %329, i64 %333
  %335 = call zeroext i16 @ttUSHORT(ptr noundef %334) #5
  store i16 %335, ptr %22, align 2
  %336 = load i16, ptr %22, align 2
  %337 = zext i16 %336 to i32
  %338 = icmp ne i32 %337, 0
  br i1 %338, label %339, label %346

339:                                              ; preds = %307
  %340 = load i16, ptr %22, align 2
  %341 = zext i16 %340 to i32
  %342 = load i16, ptr %23, align 2
  %343 = sext i16 %342 to i32
  %344 = add nsw i32 %341, %343
  %345 = trunc i32 %344 to i16
  store i16 %345, ptr %22, align 2
  br label %346

346:                                              ; preds = %339, %307
  %347 = load i16, ptr %22, align 2
  %348 = zext i16 %347 to i32
  store i32 %348, ptr %3, align 4
  br label %440

349:                                              ; preds = %119
  %350 = load i16, ptr %8, align 2
  %351 = zext i16 %350 to i32
  %352 = icmp eq i32 %351, 12
  br i1 %352, label %357, label %353

353:                                              ; preds = %349
  %354 = load i16, ptr %8, align 2
  %355 = zext i16 %354 to i32
  %356 = icmp eq i32 %355, 13
  br i1 %356, label %357, label %435

357:                                              ; preds = %353, %349
  %358 = load ptr, ptr %6, align 8
  %359 = load i32, ptr %7, align 4
  %360 = zext i32 %359 to i64
  %361 = getelementptr inbounds i8, ptr %358, i64 %360
  %362 = getelementptr inbounds i8, ptr %361, i64 12
  %363 = call i32 @ttULONG(ptr noundef %362) #5
  store i32 %363, ptr %25, align 4
  store i32 0, ptr %26, align 4
  %364 = load i32, ptr %25, align 4
  store i32 %364, ptr %27, align 4
  br label %365

365:                                              ; preds = %433, %357
  %366 = load i32, ptr %26, align 4
  %367 = load i32, ptr %27, align 4
  %368 = icmp slt i32 %366, %367
  br i1 %368, label %369, label %434

369:                                              ; preds = %365
  %370 = load i32, ptr %26, align 4
  %371 = load i32, ptr %27, align 4
  %372 = load i32, ptr %26, align 4
  %373 = sub nsw i32 %371, %372
  %374 = ashr i32 %373, 1
  %375 = add nsw i32 %370, %374
  store i32 %375, ptr %28, align 4
  %376 = load ptr, ptr %6, align 8
  %377 = load i32, ptr %7, align 4
  %378 = zext i32 %377 to i64
  %379 = getelementptr inbounds i8, ptr %376, i64 %378
  %380 = getelementptr inbounds i8, ptr %379, i64 16
  %381 = load i32, ptr %28, align 4
  %382 = mul nsw i32 %381, 12
  %383 = sext i32 %382 to i64
  %384 = getelementptr inbounds i8, ptr %380, i64 %383
  %385 = call i32 @ttULONG(ptr noundef %384) #5
  store i32 %385, ptr %29, align 4
  %386 = load ptr, ptr %6, align 8
  %387 = load i32, ptr %7, align 4
  %388 = zext i32 %387 to i64
  %389 = getelementptr inbounds i8, ptr %386, i64 %388
  %390 = getelementptr inbounds i8, ptr %389, i64 16
  %391 = load i32, ptr %28, align 4
  %392 = mul nsw i32 %391, 12
  %393 = sext i32 %392 to i64
  %394 = getelementptr inbounds i8, ptr %390, i64 %393
  %395 = getelementptr inbounds i8, ptr %394, i64 4
  %396 = call i32 @ttULONG(ptr noundef %395) #5
  store i32 %396, ptr %30, align 4
  %397 = load i32, ptr %5, align 4
  %398 = load i32, ptr %29, align 4
  %399 = icmp ult i32 %397, %398
  br i1 %399, label %400, label %402

400:                                              ; preds = %369
  %401 = load i32, ptr %28, align 4
  store i32 %401, ptr %27, align 4
  br label %433

402:                                              ; preds = %369
  %403 = load i32, ptr %5, align 4
  %404 = load i32, ptr %30, align 4
  %405 = icmp ugt i32 %403, %404
  br i1 %405, label %406, label %409

406:                                              ; preds = %402
  %407 = load i32, ptr %28, align 4
  %408 = add nsw i32 %407, 1
  store i32 %408, ptr %26, align 4
  br label %432

409:                                              ; preds = %402
  %410 = load ptr, ptr %6, align 8
  %411 = load i32, ptr %7, align 4
  %412 = zext i32 %411 to i64
  %413 = getelementptr inbounds i8, ptr %410, i64 %412
  %414 = getelementptr inbounds i8, ptr %413, i64 16
  %415 = load i32, ptr %28, align 4
  %416 = mul nsw i32 %415, 12
  %417 = sext i32 %416 to i64
  %418 = getelementptr inbounds i8, ptr %414, i64 %417
  %419 = getelementptr inbounds i8, ptr %418, i64 8
  %420 = call i32 @ttULONG(ptr noundef %419) #5
  store i32 %420, ptr %31, align 4
  %421 = load i16, ptr %8, align 2
  %422 = zext i16 %421 to i32
  %423 = icmp eq i32 %422, 12
  br i1 %423, label %424, label %430

424:                                              ; preds = %409
  %425 = load i32, ptr %31, align 4
  %426 = load i32, ptr %5, align 4
  %427 = add i32 %425, %426
  %428 = load i32, ptr %29, align 4
  %429 = sub i32 %427, %428
  store i32 %429, ptr %3, align 4
  br label %440

430:                                              ; preds = %409
  %431 = load i32, ptr %31, align 4
  store i32 %431, ptr %3, align 4
  br label %440

432:                                              ; preds = %406
  br label %433

433:                                              ; preds = %432, %400
  br label %365, !llvm.loop !7

434:                                              ; preds = %365
  store i32 0, ptr %3, align 4
  br label %440

435:                                              ; preds = %353
  br label %436

436:                                              ; preds = %435
  br label %437

437:                                              ; preds = %436
  br label %438

438:                                              ; preds = %437
  br label %439

439:                                              ; preds = %438
  store i32 0, ptr %3, align 4
  br label %440

440:                                              ; preds = %439, %434, %430, %424, %346, %300, %261, %162, %118, %113, %99, %70, %59
  %441 = load i32, ptr %3, align 4
  ret i32 %441
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @ttUSHORT(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 0
  %5 = load i8, ptr %4, align 1
  %6 = zext i8 %5 to i32
  %7 = mul nsw i32 %6, 256
  %8 = load ptr, ptr %2, align 8
  %9 = getelementptr inbounds i8, ptr %8, i64 1
  %10 = load i8, ptr %9, align 1
  %11 = zext i8 %10 to i32
  %12 = add nsw i32 %7, %11
  %13 = trunc i32 %12 to i16
  ret i16 %13
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @ttSHORT(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 0
  %5 = load i8, ptr %4, align 1
  %6 = zext i8 %5 to i32
  %7 = mul nsw i32 %6, 256
  %8 = load ptr, ptr %2, align 8
  %9 = getelementptr inbounds i8, ptr %8, i64 1
  %10 = load i8, ptr %9, align 1
  %11 = zext i8 %10 to i32
  %12 = add nsw i32 %7, %11
  %13 = trunc i32 %12 to i16
  ret i16 %13
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ttULONG(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 0
  %5 = load i8, ptr %4, align 1
  %6 = zext i8 %5 to i32
  %7 = shl i32 %6, 24
  %8 = load ptr, ptr %2, align 8
  %9 = getelementptr inbounds i8, ptr %8, i64 1
  %10 = load i8, ptr %9, align 1
  %11 = zext i8 %10 to i32
  %12 = shl i32 %11, 16
  %13 = add nsw i32 %7, %12
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds i8, ptr %14, i64 2
  %16 = load i8, ptr %15, align 1
  %17 = zext i8 %16 to i32
  %18 = shl i32 %17, 8
  %19 = add nsw i32 %13, %18
  %20 = load ptr, ptr %2, align 8
  %21 = getelementptr inbounds i8, ptr %20, i64 3
  %22 = load i8, ptr %21, align 1
  %23 = zext i8 %22 to i32
  %24 = add nsw i32 %19, %23
  ret i32 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetCodepointShape(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr %5, align 4
  %10 = call i32 @stbtt_FindGlyphIndex(ptr noundef %8, i32 noundef %9) #5
  %11 = load ptr, ptr %6, align 8
  %12 = call i32 @stbtt_GetGlyphShape(ptr noundef %7, i32 noundef %10, ptr noundef %11) #5
  ret i32 %12
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetGlyphShape(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %8, i32 0, i32 16
  %10 = getelementptr inbounds %struct.stbtt__buf, ptr %9, i32 0, i32 2
  %11 = load i32, ptr %10, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %18, label %13

13:                                               ; preds = %3
  %14 = load ptr, ptr %5, align 8
  %15 = load i32, ptr %6, align 4
  %16 = load ptr, ptr %7, align 8
  %17 = call i32 @stbtt__GetGlyphShapeTT(ptr noundef %14, i32 noundef %15, ptr noundef %16) #5
  store i32 %17, ptr %4, align 4
  br label %23

18:                                               ; preds = %3
  %19 = load ptr, ptr %5, align 8
  %20 = load i32, ptr %6, align 4
  %21 = load ptr, ptr %7, align 8
  %22 = call i32 @stbtt__GetGlyphShapeT2(ptr noundef %19, i32 noundef %20, ptr noundef %21) #5
  store i32 %22, ptr %4, align 4
  br label %23

23:                                               ; preds = %18, %13
  %24 = load i32, ptr %4, align 4
  ret i32 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetGlyphBox(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store ptr %2, ptr %10, align 8
  store ptr %3, ptr %11, align 8
  store ptr %4, ptr %12, align 8
  store ptr %5, ptr %13, align 8
  %15 = load ptr, ptr %8, align 8
  %16 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %15, i32 0, i32 16
  %17 = getelementptr inbounds %struct.stbtt__buf, ptr %16, i32 0, i32 2
  %18 = load i32, ptr %17, align 4
  %19 = icmp ne i32 %18, 0
  br i1 %19, label %20, label %28

20:                                               ; preds = %6
  %21 = load ptr, ptr %8, align 8
  %22 = load i32, ptr %9, align 4
  %23 = load ptr, ptr %10, align 8
  %24 = load ptr, ptr %11, align 8
  %25 = load ptr, ptr %12, align 8
  %26 = load ptr, ptr %13, align 8
  %27 = call i32 @stbtt__GetGlyphInfoT2(ptr noundef %21, i32 noundef %22, ptr noundef %23, ptr noundef %24, ptr noundef %25, ptr noundef %26) #5
  store i32 %27, ptr %7, align 4
  br label %93

28:                                               ; preds = %6
  %29 = load ptr, ptr %8, align 8
  %30 = load i32, ptr %9, align 4
  %31 = call i32 @stbtt__GetGlyfOffset(ptr noundef %29, i32 noundef %30) #5
  store i32 %31, ptr %14, align 4
  %32 = load i32, ptr %14, align 4
  %33 = icmp slt i32 %32, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %28
  store i32 0, ptr %7, align 4
  br label %93

35:                                               ; preds = %28
  %36 = load ptr, ptr %10, align 8
  %37 = icmp ne ptr %36, null
  br i1 %37, label %38, label %49

38:                                               ; preds = %35
  %39 = load ptr, ptr %8, align 8
  %40 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %39, i32 0, i32 1
  %41 = load ptr, ptr %40, align 8
  %42 = load i32, ptr %14, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds i8, ptr %41, i64 %43
  %45 = getelementptr inbounds i8, ptr %44, i64 2
  %46 = call signext i16 @ttSHORT(ptr noundef %45) #5
  %47 = sext i16 %46 to i32
  %48 = load ptr, ptr %10, align 8
  store i32 %47, ptr %48, align 4
  br label %49

49:                                               ; preds = %38, %35
  %50 = load ptr, ptr %11, align 8
  %51 = icmp ne ptr %50, null
  br i1 %51, label %52, label %63

52:                                               ; preds = %49
  %53 = load ptr, ptr %8, align 8
  %54 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %53, i32 0, i32 1
  %55 = load ptr, ptr %54, align 8
  %56 = load i32, ptr %14, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds i8, ptr %55, i64 %57
  %59 = getelementptr inbounds i8, ptr %58, i64 4
  %60 = call signext i16 @ttSHORT(ptr noundef %59) #5
  %61 = sext i16 %60 to i32
  %62 = load ptr, ptr %11, align 8
  store i32 %61, ptr %62, align 4
  br label %63

63:                                               ; preds = %52, %49
  %64 = load ptr, ptr %12, align 8
  %65 = icmp ne ptr %64, null
  br i1 %65, label %66, label %77

66:                                               ; preds = %63
  %67 = load ptr, ptr %8, align 8
  %68 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %67, i32 0, i32 1
  %69 = load ptr, ptr %68, align 8
  %70 = load i32, ptr %14, align 4
  %71 = sext i32 %70 to i64
  %72 = getelementptr inbounds i8, ptr %69, i64 %71
  %73 = getelementptr inbounds i8, ptr %72, i64 6
  %74 = call signext i16 @ttSHORT(ptr noundef %73) #5
  %75 = sext i16 %74 to i32
  %76 = load ptr, ptr %12, align 8
  store i32 %75, ptr %76, align 4
  br label %77

77:                                               ; preds = %66, %63
  %78 = load ptr, ptr %13, align 8
  %79 = icmp ne ptr %78, null
  br i1 %79, label %80, label %91

80:                                               ; preds = %77
  %81 = load ptr, ptr %8, align 8
  %82 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %81, i32 0, i32 1
  %83 = load ptr, ptr %82, align 8
  %84 = load i32, ptr %14, align 4
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds i8, ptr %83, i64 %85
  %87 = getelementptr inbounds i8, ptr %86, i64 8
  %88 = call signext i16 @ttSHORT(ptr noundef %87) #5
  %89 = sext i16 %88 to i32
  %90 = load ptr, ptr %13, align 8
  store i32 %89, ptr %90, align 4
  br label %91

91:                                               ; preds = %80, %77
  br label %92

92:                                               ; preds = %91
  store i32 1, ptr %7, align 4
  br label %93

93:                                               ; preds = %92, %34, %20
  %94 = load i32, ptr %7, align 4
  ret i32 %94
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetGlyphInfoT2(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca %struct.stbtt__csctx, align 8
  %14 = alloca i32, align 4
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store ptr %2, ptr %9, align 8
  store ptr %3, ptr %10, align 8
  store ptr %4, ptr %11, align 8
  store ptr %5, ptr %12, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %13, i8 0, i64 56, i1 false)
  %15 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 0
  store i32 1, ptr %15, align 8
  %16 = load ptr, ptr %7, align 8
  %17 = load i32, ptr %8, align 4
  %18 = call i32 @stbtt__run_charstring(ptr noundef %16, i32 noundef %17, ptr noundef %13) #5
  store i32 %18, ptr %14, align 4
  %19 = load ptr, ptr %9, align 8
  %20 = icmp ne ptr %19, null
  br i1 %20, label %21, label %31

21:                                               ; preds = %6
  %22 = load i32, ptr %14, align 4
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %24, label %27

24:                                               ; preds = %21
  %25 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 6
  %26 = load i32, ptr %25, align 8
  br label %28

27:                                               ; preds = %21
  br label %28

28:                                               ; preds = %27, %24
  %29 = phi i32 [ %26, %24 ], [ 0, %27 ]
  %30 = load ptr, ptr %9, align 8
  store i32 %29, ptr %30, align 4
  br label %31

31:                                               ; preds = %28, %6
  %32 = load ptr, ptr %10, align 8
  %33 = icmp ne ptr %32, null
  br i1 %33, label %34, label %44

34:                                               ; preds = %31
  %35 = load i32, ptr %14, align 4
  %36 = icmp ne i32 %35, 0
  br i1 %36, label %37, label %40

37:                                               ; preds = %34
  %38 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 8
  %39 = load i32, ptr %38, align 8
  br label %41

40:                                               ; preds = %34
  br label %41

41:                                               ; preds = %40, %37
  %42 = phi i32 [ %39, %37 ], [ 0, %40 ]
  %43 = load ptr, ptr %10, align 8
  store i32 %42, ptr %43, align 4
  br label %44

44:                                               ; preds = %41, %31
  %45 = load ptr, ptr %11, align 8
  %46 = icmp ne ptr %45, null
  br i1 %46, label %47, label %57

47:                                               ; preds = %44
  %48 = load i32, ptr %14, align 4
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %50, label %53

50:                                               ; preds = %47
  %51 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 7
  %52 = load i32, ptr %51, align 4
  br label %54

53:                                               ; preds = %47
  br label %54

54:                                               ; preds = %53, %50
  %55 = phi i32 [ %52, %50 ], [ 0, %53 ]
  %56 = load ptr, ptr %11, align 8
  store i32 %55, ptr %56, align 4
  br label %57

57:                                               ; preds = %54, %44
  %58 = load ptr, ptr %12, align 8
  %59 = icmp ne ptr %58, null
  br i1 %59, label %60, label %70

60:                                               ; preds = %57
  %61 = load i32, ptr %14, align 4
  %62 = icmp ne i32 %61, 0
  br i1 %62, label %63, label %66

63:                                               ; preds = %60
  %64 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 9
  %65 = load i32, ptr %64, align 4
  br label %67

66:                                               ; preds = %60
  br label %67

67:                                               ; preds = %66, %63
  %68 = phi i32 [ %65, %63 ], [ 0, %66 ]
  %69 = load ptr, ptr %12, align 8
  store i32 %68, ptr %69, align 4
  br label %70

70:                                               ; preds = %67, %57
  %71 = load i32, ptr %14, align 4
  %72 = icmp ne i32 %71, 0
  br i1 %72, label %73, label %76

73:                                               ; preds = %70
  %74 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 11
  %75 = load i32, ptr %74, align 8
  br label %77

76:                                               ; preds = %70
  br label %77

77:                                               ; preds = %76, %73
  %78 = phi i32 [ %75, %73 ], [ 0, %76 ]
  ret i32 %78
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetGlyfOffset(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %8 = load i32, ptr %5, align 4
  %9 = load ptr, ptr %4, align 8
  %10 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %9, i32 0, i32 3
  %11 = load i32, ptr %10, align 4
  %12 = icmp sge i32 %8, %11
  br i1 %12, label %13, label %14

13:                                               ; preds = %2
  store i32 -1, ptr %3, align 4
  br label %110

14:                                               ; preds = %2
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %15, i32 0, i32 15
  %17 = load i32, ptr %16, align 4
  %18 = icmp sge i32 %17, 2
  br i1 %18, label %19, label %20

19:                                               ; preds = %14
  store i32 -1, ptr %3, align 4
  br label %110

20:                                               ; preds = %14
  %21 = load ptr, ptr %4, align 8
  %22 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %21, i32 0, i32 15
  %23 = load i32, ptr %22, align 4
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %25, label %65

25:                                               ; preds = %20
  %26 = load ptr, ptr %4, align 8
  %27 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %26, i32 0, i32 6
  %28 = load i32, ptr %27, align 8
  %29 = load ptr, ptr %4, align 8
  %30 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %29, i32 0, i32 1
  %31 = load ptr, ptr %30, align 8
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %32, i32 0, i32 4
  %34 = load i32, ptr %33, align 8
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds i8, ptr %31, i64 %35
  %37 = load i32, ptr %5, align 4
  %38 = mul nsw i32 %37, 2
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i8, ptr %36, i64 %39
  %41 = call zeroext i16 @ttUSHORT(ptr noundef %40) #5
  %42 = zext i16 %41 to i32
  %43 = mul nsw i32 %42, 2
  %44 = add nsw i32 %28, %43
  store i32 %44, ptr %6, align 4
  %45 = load ptr, ptr %4, align 8
  %46 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %45, i32 0, i32 6
  %47 = load i32, ptr %46, align 8
  %48 = load ptr, ptr %4, align 8
  %49 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %48, i32 0, i32 1
  %50 = load ptr, ptr %49, align 8
  %51 = load ptr, ptr %4, align 8
  %52 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %51, i32 0, i32 4
  %53 = load i32, ptr %52, align 8
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds i8, ptr %50, i64 %54
  %56 = load i32, ptr %5, align 4
  %57 = mul nsw i32 %56, 2
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds i8, ptr %55, i64 %58
  %60 = getelementptr inbounds i8, ptr %59, i64 2
  %61 = call zeroext i16 @ttUSHORT(ptr noundef %60) #5
  %62 = zext i16 %61 to i32
  %63 = mul nsw i32 %62, 2
  %64 = add nsw i32 %47, %63
  store i32 %64, ptr %7, align 4
  br label %101

65:                                               ; preds = %20
  %66 = load ptr, ptr %4, align 8
  %67 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %66, i32 0, i32 6
  %68 = load i32, ptr %67, align 8
  %69 = load ptr, ptr %4, align 8
  %70 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %69, i32 0, i32 1
  %71 = load ptr, ptr %70, align 8
  %72 = load ptr, ptr %4, align 8
  %73 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %72, i32 0, i32 4
  %74 = load i32, ptr %73, align 8
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds i8, ptr %71, i64 %75
  %77 = load i32, ptr %5, align 4
  %78 = mul nsw i32 %77, 4
  %79 = sext i32 %78 to i64
  %80 = getelementptr inbounds i8, ptr %76, i64 %79
  %81 = call i32 @ttULONG(ptr noundef %80) #5
  %82 = add i32 %68, %81
  store i32 %82, ptr %6, align 4
  %83 = load ptr, ptr %4, align 8
  %84 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %83, i32 0, i32 6
  %85 = load i32, ptr %84, align 8
  %86 = load ptr, ptr %4, align 8
  %87 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %86, i32 0, i32 1
  %88 = load ptr, ptr %87, align 8
  %89 = load ptr, ptr %4, align 8
  %90 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %89, i32 0, i32 4
  %91 = load i32, ptr %90, align 8
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds i8, ptr %88, i64 %92
  %94 = load i32, ptr %5, align 4
  %95 = mul nsw i32 %94, 4
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds i8, ptr %93, i64 %96
  %98 = getelementptr inbounds i8, ptr %97, i64 4
  %99 = call i32 @ttULONG(ptr noundef %98) #5
  %100 = add i32 %85, %99
  store i32 %100, ptr %7, align 4
  br label %101

101:                                              ; preds = %65, %25
  %102 = load i32, ptr %6, align 4
  %103 = load i32, ptr %7, align 4
  %104 = icmp eq i32 %102, %103
  br i1 %104, label %105, label %106

105:                                              ; preds = %101
  br label %108

106:                                              ; preds = %101
  %107 = load i32, ptr %6, align 4
  br label %108

108:                                              ; preds = %106, %105
  %109 = phi i32 [ -1, %105 ], [ %107, %106 ]
  store i32 %109, ptr %3, align 4
  br label %110

110:                                              ; preds = %108, %19, %13
  %111 = load i32, ptr %3, align 4
  ret i32 %111
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetCodepointBox(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store ptr %2, ptr %9, align 8
  store ptr %3, ptr %10, align 8
  store ptr %4, ptr %11, align 8
  store ptr %5, ptr %12, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %7, align 8
  %15 = load i32, ptr %8, align 4
  %16 = call i32 @stbtt_FindGlyphIndex(ptr noundef %14, i32 noundef %15) #5
  %17 = load ptr, ptr %9, align 8
  %18 = load ptr, ptr %10, align 8
  %19 = load ptr, ptr %11, align 8
  %20 = load ptr, ptr %12, align 8
  %21 = call i32 @stbtt_GetGlyphBox(ptr noundef %13, i32 noundef %16, ptr noundef %17, ptr noundef %18, ptr noundef %19, ptr noundef %20) #5
  ret i32 %21
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_IsGlyphEmpty(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i16, align 2
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %8, i32 0, i32 16
  %10 = getelementptr inbounds %struct.stbtt__buf, ptr %9, i32 0, i32 2
  %11 = load i32, ptr %10, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %19

13:                                               ; preds = %2
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %5, align 4
  %16 = call i32 @stbtt__GetGlyphInfoT2(ptr noundef %14, i32 noundef %15, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef null) #5
  %17 = icmp eq i32 %16, 0
  %18 = zext i1 %17 to i32
  store i32 %18, ptr %3, align 4
  br label %38

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 8
  %21 = load i32, ptr %5, align 4
  %22 = call i32 @stbtt__GetGlyfOffset(ptr noundef %20, i32 noundef %21) #5
  store i32 %22, ptr %7, align 4
  %23 = load i32, ptr %7, align 4
  %24 = icmp slt i32 %23, 0
  br i1 %24, label %25, label %26

25:                                               ; preds = %19
  store i32 1, ptr %3, align 4
  br label %38

26:                                               ; preds = %19
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %27, i32 0, i32 1
  %29 = load ptr, ptr %28, align 8
  %30 = load i32, ptr %7, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds i8, ptr %29, i64 %31
  %33 = call signext i16 @ttSHORT(ptr noundef %32) #5
  store i16 %33, ptr %6, align 2
  %34 = load i16, ptr %6, align 2
  %35 = sext i16 %34 to i32
  %36 = icmp eq i32 %35, 0
  %37 = zext i1 %36 to i32
  store i32 %37, ptr %3, align 4
  br label %38

38:                                               ; preds = %26, %25, %13
  %39 = load i32, ptr %3, align 4
  ret i32 %39
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetGlyphShapeTT(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i16, align 2
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i8, align 1
  %15 = alloca i8, align 1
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
  %33 = alloca ptr, align 8
  %34 = alloca i16, align 2
  %35 = alloca i16, align 2
  %36 = alloca i32, align 4
  %37 = alloca ptr, align 8
  %38 = alloca i16, align 2
  %39 = alloca i16, align 2
  %40 = alloca i32, align 4
  %41 = alloca i32, align 4
  %42 = alloca ptr, align 8
  %43 = alloca ptr, align 8
  %44 = alloca [6 x float], align 16
  %45 = alloca float, align 4
  %46 = alloca float, align 4
  %47 = alloca ptr, align 8
  %48 = alloca i16, align 2
  %49 = alloca i16, align 2
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  %50 = load ptr, ptr %5, align 8
  %51 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %50, i32 0, i32 1
  %52 = load ptr, ptr %51, align 8
  store ptr %52, ptr %10, align 8
  store ptr null, ptr %11, align 8
  store i32 0, ptr %12, align 4
  %53 = load ptr, ptr %5, align 8
  %54 = load i32, ptr %6, align 4
  %55 = call i32 @stbtt__GetGlyfOffset(ptr noundef %53, i32 noundef %54) #5
  store i32 %55, ptr %13, align 4
  %56 = load ptr, ptr %7, align 8
  store ptr null, ptr %56, align 8
  %57 = load i32, ptr %13, align 4
  %58 = icmp slt i32 %57, 0
  br i1 %58, label %59, label %60

59:                                               ; preds = %3
  store i32 0, ptr %4, align 4
  br label %905

60:                                               ; preds = %3
  %61 = load ptr, ptr %10, align 8
  %62 = load i32, ptr %13, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds i8, ptr %61, i64 %63
  %65 = call signext i16 @ttSHORT(ptr noundef %64) #5
  store i16 %65, ptr %8, align 2
  %66 = load i16, ptr %8, align 2
  %67 = sext i16 %66 to i32
  %68 = icmp sgt i32 %67, 0
  br i1 %68, label %69, label %537

69:                                               ; preds = %60
  store i8 0, ptr %14, align 1
  store i32 0, ptr %18, align 4
  store i32 0, ptr %22, align 4
  store i32 0, ptr %24, align 4
  %70 = load ptr, ptr %10, align 8
  %71 = load i32, ptr %13, align 4
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds i8, ptr %70, i64 %72
  %74 = getelementptr inbounds i8, ptr %73, i64 10
  store ptr %74, ptr %9, align 8
  %75 = load ptr, ptr %10, align 8
  %76 = load i32, ptr %13, align 4
  %77 = sext i32 %76 to i64
  %78 = getelementptr inbounds i8, ptr %75, i64 %77
  %79 = getelementptr inbounds i8, ptr %78, i64 10
  %80 = load i16, ptr %8, align 2
  %81 = sext i16 %80 to i32
  %82 = mul nsw i32 %81, 2
  %83 = sext i32 %82 to i64
  %84 = getelementptr inbounds i8, ptr %79, i64 %83
  %85 = call zeroext i16 @ttUSHORT(ptr noundef %84) #5
  %86 = zext i16 %85 to i32
  store i32 %86, ptr %16, align 4
  %87 = load ptr, ptr %10, align 8
  %88 = load i32, ptr %13, align 4
  %89 = sext i32 %88 to i64
  %90 = getelementptr inbounds i8, ptr %87, i64 %89
  %91 = getelementptr inbounds i8, ptr %90, i64 10
  %92 = load i16, ptr %8, align 2
  %93 = sext i16 %92 to i32
  %94 = mul nsw i32 %93, 2
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds i8, ptr %91, i64 %95
  %97 = getelementptr inbounds i8, ptr %96, i64 2
  %98 = load i32, ptr %16, align 4
  %99 = sext i32 %98 to i64
  %100 = getelementptr inbounds i8, ptr %97, i64 %99
  store ptr %100, ptr %33, align 8
  %101 = load ptr, ptr %9, align 8
  %102 = load i16, ptr %8, align 2
  %103 = sext i16 %102 to i32
  %104 = mul nsw i32 %103, 2
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds i8, ptr %101, i64 %105
  %107 = getelementptr inbounds i8, ptr %106, i64 -2
  %108 = call zeroext i16 @ttUSHORT(ptr noundef %107) #5
  %109 = zext i16 %108 to i32
  %110 = add nsw i32 1, %109
  store i32 %110, ptr %20, align 4
  %111 = load i32, ptr %20, align 4
  %112 = load i16, ptr %8, align 2
  %113 = sext i16 %112 to i32
  %114 = mul nsw i32 2, %113
  %115 = add nsw i32 %111, %114
  store i32 %115, ptr %19, align 4
  %116 = load ptr, ptr %5, align 8
  %117 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %116, i32 0, i32 0
  %118 = load ptr, ptr %117, align 8
  %119 = load i32, ptr %19, align 4
  %120 = sext i32 %119 to i64
  %121 = mul i64 %120, 14
  %122 = call ptr @malloc(i64 noundef %121) #5
  store ptr %122, ptr %11, align 8
  %123 = load ptr, ptr %11, align 8
  %124 = icmp eq ptr %123, null
  br i1 %124, label %125, label %126

125:                                              ; preds = %69
  store i32 0, ptr %4, align 4
  br label %905

126:                                              ; preds = %69
  store i32 0, ptr %21, align 4
  store i8 0, ptr %15, align 1
  %127 = load i32, ptr %19, align 4
  %128 = load i32, ptr %20, align 4
  %129 = sub nsw i32 %127, %128
  store i32 %129, ptr %23, align 4
  store i32 0, ptr %17, align 4
  br label %130

130:                                              ; preds = %163, %126
  %131 = load i32, ptr %17, align 4
  %132 = load i32, ptr %20, align 4
  %133 = icmp slt i32 %131, %132
  br i1 %133, label %134, label %166

134:                                              ; preds = %130
  %135 = load i8, ptr %15, align 1
  %136 = zext i8 %135 to i32
  %137 = icmp eq i32 %136, 0
  br i1 %137, label %138, label %151

138:                                              ; preds = %134
  %139 = load ptr, ptr %33, align 8
  %140 = getelementptr inbounds i8, ptr %139, i32 1
  store ptr %140, ptr %33, align 8
  %141 = load i8, ptr %139, align 1
  store i8 %141, ptr %14, align 1
  %142 = load i8, ptr %14, align 1
  %143 = zext i8 %142 to i32
  %144 = and i32 %143, 8
  %145 = icmp ne i32 %144, 0
  br i1 %145, label %146, label %150

146:                                              ; preds = %138
  %147 = load ptr, ptr %33, align 8
  %148 = getelementptr inbounds i8, ptr %147, i32 1
  store ptr %148, ptr %33, align 8
  %149 = load i8, ptr %147, align 1
  store i8 %149, ptr %15, align 1
  br label %150

150:                                              ; preds = %146, %138
  br label %154

151:                                              ; preds = %134
  %152 = load i8, ptr %15, align 1
  %153 = add i8 %152, -1
  store i8 %153, ptr %15, align 1
  br label %154

154:                                              ; preds = %151, %150
  %155 = load i8, ptr %14, align 1
  %156 = load ptr, ptr %11, align 8
  %157 = load i32, ptr %23, align 4
  %158 = load i32, ptr %17, align 4
  %159 = add nsw i32 %157, %158
  %160 = sext i32 %159 to i64
  %161 = getelementptr inbounds %struct.stbtt_vertex, ptr %156, i64 %160
  %162 = getelementptr inbounds %struct.stbtt_vertex, ptr %161, i32 0, i32 6
  store i8 %155, ptr %162, align 2
  br label %163

163:                                              ; preds = %154
  %164 = load i32, ptr %17, align 4
  %165 = add nsw i32 %164, 1
  store i32 %165, ptr %17, align 4
  br label %130, !llvm.loop !8

166:                                              ; preds = %130
  store i32 0, ptr %25, align 4
  store i32 0, ptr %17, align 4
  br label %167

167:                                              ; preds = %237, %166
  %168 = load i32, ptr %17, align 4
  %169 = load i32, ptr %20, align 4
  %170 = icmp slt i32 %168, %169
  br i1 %170, label %171, label %240

171:                                              ; preds = %167
  %172 = load ptr, ptr %11, align 8
  %173 = load i32, ptr %23, align 4
  %174 = load i32, ptr %17, align 4
  %175 = add nsw i32 %173, %174
  %176 = sext i32 %175 to i64
  %177 = getelementptr inbounds %struct.stbtt_vertex, ptr %172, i64 %176
  %178 = getelementptr inbounds %struct.stbtt_vertex, ptr %177, i32 0, i32 6
  %179 = load i8, ptr %178, align 2
  store i8 %179, ptr %14, align 1
  %180 = load i8, ptr %14, align 1
  %181 = zext i8 %180 to i32
  %182 = and i32 %181, 2
  %183 = icmp ne i32 %182, 0
  br i1 %183, label %184, label %204

184:                                              ; preds = %171
  %185 = load ptr, ptr %33, align 8
  %186 = getelementptr inbounds i8, ptr %185, i32 1
  store ptr %186, ptr %33, align 8
  %187 = load i8, ptr %185, align 1
  %188 = zext i8 %187 to i16
  store i16 %188, ptr %34, align 2
  %189 = load i8, ptr %14, align 1
  %190 = zext i8 %189 to i32
  %191 = and i32 %190, 16
  %192 = icmp ne i32 %191, 0
  br i1 %192, label %193, label %196

193:                                              ; preds = %184
  %194 = load i16, ptr %34, align 2
  %195 = sext i16 %194 to i32
  br label %200

196:                                              ; preds = %184
  %197 = load i16, ptr %34, align 2
  %198 = sext i16 %197 to i32
  %199 = sub nsw i32 0, %198
  br label %200

200:                                              ; preds = %196, %193
  %201 = phi i32 [ %195, %193 ], [ %199, %196 ]
  %202 = load i32, ptr %25, align 4
  %203 = add nsw i32 %202, %201
  store i32 %203, ptr %25, align 4
  br label %227

204:                                              ; preds = %171
  %205 = load i8, ptr %14, align 1
  %206 = zext i8 %205 to i32
  %207 = and i32 %206, 16
  %208 = icmp ne i32 %207, 0
  br i1 %208, label %226, label %209

209:                                              ; preds = %204
  %210 = load i32, ptr %25, align 4
  %211 = load ptr, ptr %33, align 8
  %212 = getelementptr inbounds i8, ptr %211, i64 0
  %213 = load i8, ptr %212, align 1
  %214 = zext i8 %213 to i32
  %215 = mul nsw i32 %214, 256
  %216 = load ptr, ptr %33, align 8
  %217 = getelementptr inbounds i8, ptr %216, i64 1
  %218 = load i8, ptr %217, align 1
  %219 = zext i8 %218 to i32
  %220 = add nsw i32 %215, %219
  %221 = trunc i32 %220 to i16
  %222 = sext i16 %221 to i32
  %223 = add nsw i32 %210, %222
  store i32 %223, ptr %25, align 4
  %224 = load ptr, ptr %33, align 8
  %225 = getelementptr inbounds i8, ptr %224, i64 2
  store ptr %225, ptr %33, align 8
  br label %226

226:                                              ; preds = %209, %204
  br label %227

227:                                              ; preds = %226, %200
  %228 = load i32, ptr %25, align 4
  %229 = trunc i32 %228 to i16
  %230 = load ptr, ptr %11, align 8
  %231 = load i32, ptr %23, align 4
  %232 = load i32, ptr %17, align 4
  %233 = add nsw i32 %231, %232
  %234 = sext i32 %233 to i64
  %235 = getelementptr inbounds %struct.stbtt_vertex, ptr %230, i64 %234
  %236 = getelementptr inbounds %struct.stbtt_vertex, ptr %235, i32 0, i32 0
  store i16 %229, ptr %236, align 2
  br label %237

237:                                              ; preds = %227
  %238 = load i32, ptr %17, align 4
  %239 = add nsw i32 %238, 1
  store i32 %239, ptr %17, align 4
  br label %167, !llvm.loop !9

240:                                              ; preds = %167
  store i32 0, ptr %26, align 4
  store i32 0, ptr %17, align 4
  br label %241

241:                                              ; preds = %311, %240
  %242 = load i32, ptr %17, align 4
  %243 = load i32, ptr %20, align 4
  %244 = icmp slt i32 %242, %243
  br i1 %244, label %245, label %314

245:                                              ; preds = %241
  %246 = load ptr, ptr %11, align 8
  %247 = load i32, ptr %23, align 4
  %248 = load i32, ptr %17, align 4
  %249 = add nsw i32 %247, %248
  %250 = sext i32 %249 to i64
  %251 = getelementptr inbounds %struct.stbtt_vertex, ptr %246, i64 %250
  %252 = getelementptr inbounds %struct.stbtt_vertex, ptr %251, i32 0, i32 6
  %253 = load i8, ptr %252, align 2
  store i8 %253, ptr %14, align 1
  %254 = load i8, ptr %14, align 1
  %255 = zext i8 %254 to i32
  %256 = and i32 %255, 4
  %257 = icmp ne i32 %256, 0
  br i1 %257, label %258, label %278

258:                                              ; preds = %245
  %259 = load ptr, ptr %33, align 8
  %260 = getelementptr inbounds i8, ptr %259, i32 1
  store ptr %260, ptr %33, align 8
  %261 = load i8, ptr %259, align 1
  %262 = zext i8 %261 to i16
  store i16 %262, ptr %35, align 2
  %263 = load i8, ptr %14, align 1
  %264 = zext i8 %263 to i32
  %265 = and i32 %264, 32
  %266 = icmp ne i32 %265, 0
  br i1 %266, label %267, label %270

267:                                              ; preds = %258
  %268 = load i16, ptr %35, align 2
  %269 = sext i16 %268 to i32
  br label %274

270:                                              ; preds = %258
  %271 = load i16, ptr %35, align 2
  %272 = sext i16 %271 to i32
  %273 = sub nsw i32 0, %272
  br label %274

274:                                              ; preds = %270, %267
  %275 = phi i32 [ %269, %267 ], [ %273, %270 ]
  %276 = load i32, ptr %26, align 4
  %277 = add nsw i32 %276, %275
  store i32 %277, ptr %26, align 4
  br label %301

278:                                              ; preds = %245
  %279 = load i8, ptr %14, align 1
  %280 = zext i8 %279 to i32
  %281 = and i32 %280, 32
  %282 = icmp ne i32 %281, 0
  br i1 %282, label %300, label %283

283:                                              ; preds = %278
  %284 = load i32, ptr %26, align 4
  %285 = load ptr, ptr %33, align 8
  %286 = getelementptr inbounds i8, ptr %285, i64 0
  %287 = load i8, ptr %286, align 1
  %288 = zext i8 %287 to i32
  %289 = mul nsw i32 %288, 256
  %290 = load ptr, ptr %33, align 8
  %291 = getelementptr inbounds i8, ptr %290, i64 1
  %292 = load i8, ptr %291, align 1
  %293 = zext i8 %292 to i32
  %294 = add nsw i32 %289, %293
  %295 = trunc i32 %294 to i16
  %296 = sext i16 %295 to i32
  %297 = add nsw i32 %284, %296
  store i32 %297, ptr %26, align 4
  %298 = load ptr, ptr %33, align 8
  %299 = getelementptr inbounds i8, ptr %298, i64 2
  store ptr %299, ptr %33, align 8
  br label %300

300:                                              ; preds = %283, %278
  br label %301

301:                                              ; preds = %300, %274
  %302 = load i32, ptr %26, align 4
  %303 = trunc i32 %302 to i16
  %304 = load ptr, ptr %11, align 8
  %305 = load i32, ptr %23, align 4
  %306 = load i32, ptr %17, align 4
  %307 = add nsw i32 %305, %306
  %308 = sext i32 %307 to i64
  %309 = getelementptr inbounds %struct.stbtt_vertex, ptr %304, i64 %308
  %310 = getelementptr inbounds %struct.stbtt_vertex, ptr %309, i32 0, i32 1
  store i16 %303, ptr %310, align 2
  br label %311

311:                                              ; preds = %301
  %312 = load i32, ptr %17, align 4
  %313 = add nsw i32 %312, 1
  store i32 %313, ptr %17, align 4
  br label %241, !llvm.loop !10

314:                                              ; preds = %241
  store i32 0, ptr %12, align 4
  store i32 0, ptr %32, align 4
  store i32 0, ptr %31, align 4
  store i32 0, ptr %28, align 4
  store i32 0, ptr %27, align 4
  store i32 0, ptr %30, align 4
  store i32 0, ptr %29, align 4
  store i32 0, ptr %17, align 4
  br label %315

315:                                              ; preds = %522, %314
  %316 = load i32, ptr %17, align 4
  %317 = load i32, ptr %20, align 4
  %318 = icmp slt i32 %316, %317
  br i1 %318, label %319, label %525

319:                                              ; preds = %315
  %320 = load ptr, ptr %11, align 8
  %321 = load i32, ptr %23, align 4
  %322 = load i32, ptr %17, align 4
  %323 = add nsw i32 %321, %322
  %324 = sext i32 %323 to i64
  %325 = getelementptr inbounds %struct.stbtt_vertex, ptr %320, i64 %324
  %326 = getelementptr inbounds %struct.stbtt_vertex, ptr %325, i32 0, i32 6
  %327 = load i8, ptr %326, align 2
  store i8 %327, ptr %14, align 1
  %328 = load ptr, ptr %11, align 8
  %329 = load i32, ptr %23, align 4
  %330 = load i32, ptr %17, align 4
  %331 = add nsw i32 %329, %330
  %332 = sext i32 %331 to i64
  %333 = getelementptr inbounds %struct.stbtt_vertex, ptr %328, i64 %332
  %334 = getelementptr inbounds %struct.stbtt_vertex, ptr %333, i32 0, i32 0
  %335 = load i16, ptr %334, align 2
  %336 = sext i16 %335 to i32
  store i32 %336, ptr %25, align 4
  %337 = load ptr, ptr %11, align 8
  %338 = load i32, ptr %23, align 4
  %339 = load i32, ptr %17, align 4
  %340 = add nsw i32 %338, %339
  %341 = sext i32 %340 to i64
  %342 = getelementptr inbounds %struct.stbtt_vertex, ptr %337, i64 %341
  %343 = getelementptr inbounds %struct.stbtt_vertex, ptr %342, i32 0, i32 1
  %344 = load i16, ptr %343, align 2
  %345 = sext i16 %344 to i32
  store i32 %345, ptr %26, align 4
  %346 = load i32, ptr %21, align 4
  %347 = load i32, ptr %17, align 4
  %348 = icmp eq i32 %346, %347
  br i1 %348, label %349, label %471

349:                                              ; preds = %319
  %350 = load i32, ptr %17, align 4
  %351 = icmp ne i32 %350, 0
  br i1 %351, label %352, label %364

352:                                              ; preds = %349
  %353 = load ptr, ptr %11, align 8
  %354 = load i32, ptr %12, align 4
  %355 = load i32, ptr %22, align 4
  %356 = load i32, ptr %24, align 4
  %357 = load i32, ptr %29, align 4
  %358 = load i32, ptr %30, align 4
  %359 = load i32, ptr %31, align 4
  %360 = load i32, ptr %32, align 4
  %361 = load i32, ptr %27, align 4
  %362 = load i32, ptr %28, align 4
  %363 = call i32 @stbtt__close_shape(ptr noundef %353, i32 noundef %354, i32 noundef %355, i32 noundef %356, i32 noundef %357, i32 noundef %358, i32 noundef %359, i32 noundef %360, i32 noundef %361, i32 noundef %362) #5
  store i32 %363, ptr %12, align 4
  br label %364

364:                                              ; preds = %352, %349
  %365 = load i8, ptr %14, align 1
  %366 = zext i8 %365 to i32
  %367 = and i32 %366, 1
  %368 = icmp ne i32 %367, 0
  br i1 %368, label %379, label %369

369:                                              ; preds = %364
  %370 = load i32, ptr %17, align 4
  %371 = load ptr, ptr %9, align 8
  %372 = load i32, ptr %18, align 4
  %373 = mul nsw i32 %372, 2
  %374 = sext i32 %373 to i64
  %375 = getelementptr inbounds i8, ptr %371, i64 %374
  %376 = call zeroext i16 @ttUSHORT(ptr noundef %375) #5
  %377 = zext i16 %376 to i32
  %378 = icmp slt i32 %370, %377
  br label %379

379:                                              ; preds = %369, %364
  %380 = phi i1 [ false, %364 ], [ %378, %369 ]
  %381 = zext i1 %380 to i32
  store i32 %381, ptr %24, align 4
  %382 = load i32, ptr %24, align 4
  %383 = icmp ne i32 %382, 0
  br i1 %383, label %384, label %450

384:                                              ; preds = %379
  %385 = load i32, ptr %25, align 4
  store i32 %385, ptr %31, align 4
  %386 = load i32, ptr %26, align 4
  store i32 %386, ptr %32, align 4
  %387 = load ptr, ptr %11, align 8
  %388 = load i32, ptr %23, align 4
  %389 = load i32, ptr %17, align 4
  %390 = add nsw i32 %388, %389
  %391 = add nsw i32 %390, 1
  %392 = sext i32 %391 to i64
  %393 = getelementptr inbounds %struct.stbtt_vertex, ptr %387, i64 %392
  %394 = getelementptr inbounds %struct.stbtt_vertex, ptr %393, i32 0, i32 6
  %395 = load i8, ptr %394, align 2
  %396 = zext i8 %395 to i32
  %397 = and i32 %396, 1
  %398 = icmp ne i32 %397, 0
  br i1 %398, label %426, label %399

399:                                              ; preds = %384
  %400 = load i32, ptr %25, align 4
  %401 = load ptr, ptr %11, align 8
  %402 = load i32, ptr %23, align 4
  %403 = load i32, ptr %17, align 4
  %404 = add nsw i32 %402, %403
  %405 = add nsw i32 %404, 1
  %406 = sext i32 %405 to i64
  %407 = getelementptr inbounds %struct.stbtt_vertex, ptr %401, i64 %406
  %408 = getelementptr inbounds %struct.stbtt_vertex, ptr %407, i32 0, i32 0
  %409 = load i16, ptr %408, align 2
  %410 = sext i16 %409 to i32
  %411 = add nsw i32 %400, %410
  %412 = ashr i32 %411, 1
  store i32 %412, ptr %29, align 4
  %413 = load i32, ptr %26, align 4
  %414 = load ptr, ptr %11, align 8
  %415 = load i32, ptr %23, align 4
  %416 = load i32, ptr %17, align 4
  %417 = add nsw i32 %415, %416
  %418 = add nsw i32 %417, 1
  %419 = sext i32 %418 to i64
  %420 = getelementptr inbounds %struct.stbtt_vertex, ptr %414, i64 %419
  %421 = getelementptr inbounds %struct.stbtt_vertex, ptr %420, i32 0, i32 1
  %422 = load i16, ptr %421, align 2
  %423 = sext i16 %422 to i32
  %424 = add nsw i32 %413, %423
  %425 = ashr i32 %424, 1
  store i32 %425, ptr %30, align 4
  br label %449

426:                                              ; preds = %384
  %427 = load ptr, ptr %11, align 8
  %428 = load i32, ptr %23, align 4
  %429 = load i32, ptr %17, align 4
  %430 = add nsw i32 %428, %429
  %431 = add nsw i32 %430, 1
  %432 = sext i32 %431 to i64
  %433 = getelementptr inbounds %struct.stbtt_vertex, ptr %427, i64 %432
  %434 = getelementptr inbounds %struct.stbtt_vertex, ptr %433, i32 0, i32 0
  %435 = load i16, ptr %434, align 2
  %436 = sext i16 %435 to i32
  store i32 %436, ptr %29, align 4
  %437 = load ptr, ptr %11, align 8
  %438 = load i32, ptr %23, align 4
  %439 = load i32, ptr %17, align 4
  %440 = add nsw i32 %438, %439
  %441 = add nsw i32 %440, 1
  %442 = sext i32 %441 to i64
  %443 = getelementptr inbounds %struct.stbtt_vertex, ptr %437, i64 %442
  %444 = getelementptr inbounds %struct.stbtt_vertex, ptr %443, i32 0, i32 1
  %445 = load i16, ptr %444, align 2
  %446 = sext i16 %445 to i32
  store i32 %446, ptr %30, align 4
  %447 = load i32, ptr %17, align 4
  %448 = add nsw i32 %447, 1
  store i32 %448, ptr %17, align 4
  br label %449

449:                                              ; preds = %426, %399
  br label %453

450:                                              ; preds = %379
  %451 = load i32, ptr %25, align 4
  store i32 %451, ptr %29, align 4
  %452 = load i32, ptr %26, align 4
  store i32 %452, ptr %30, align 4
  br label %453

453:                                              ; preds = %450, %449
  %454 = load ptr, ptr %11, align 8
  %455 = load i32, ptr %12, align 4
  %456 = add nsw i32 %455, 1
  store i32 %456, ptr %12, align 4
  %457 = sext i32 %455 to i64
  %458 = getelementptr inbounds %struct.stbtt_vertex, ptr %454, i64 %457
  %459 = load i32, ptr %29, align 4
  %460 = load i32, ptr %30, align 4
  call void @stbtt_setvertex(ptr noundef %458, i8 noundef zeroext 1, i32 noundef %459, i32 noundef %460, i32 noundef 0, i32 noundef 0) #5
  store i32 0, ptr %22, align 4
  %461 = load ptr, ptr %9, align 8
  %462 = load i32, ptr %18, align 4
  %463 = mul nsw i32 %462, 2
  %464 = sext i32 %463 to i64
  %465 = getelementptr inbounds i8, ptr %461, i64 %464
  %466 = call zeroext i16 @ttUSHORT(ptr noundef %465) #5
  %467 = zext i16 %466 to i32
  %468 = add nsw i32 1, %467
  store i32 %468, ptr %21, align 4
  %469 = load i32, ptr %18, align 4
  %470 = add nsw i32 %469, 1
  store i32 %470, ptr %18, align 4
  br label %521

471:                                              ; preds = %319
  %472 = load i8, ptr %14, align 1
  %473 = zext i8 %472 to i32
  %474 = and i32 %473, 1
  %475 = icmp ne i32 %474, 0
  br i1 %475, label %498, label %476

476:                                              ; preds = %471
  %477 = load i32, ptr %22, align 4
  %478 = icmp ne i32 %477, 0
  br i1 %478, label %479, label %495

479:                                              ; preds = %476
  %480 = load ptr, ptr %11, align 8
  %481 = load i32, ptr %12, align 4
  %482 = add nsw i32 %481, 1
  store i32 %482, ptr %12, align 4
  %483 = sext i32 %481 to i64
  %484 = getelementptr inbounds %struct.stbtt_vertex, ptr %480, i64 %483
  %485 = load i32, ptr %27, align 4
  %486 = load i32, ptr %25, align 4
  %487 = add nsw i32 %485, %486
  %488 = ashr i32 %487, 1
  %489 = load i32, ptr %28, align 4
  %490 = load i32, ptr %26, align 4
  %491 = add nsw i32 %489, %490
  %492 = ashr i32 %491, 1
  %493 = load i32, ptr %27, align 4
  %494 = load i32, ptr %28, align 4
  call void @stbtt_setvertex(ptr noundef %484, i8 noundef zeroext 3, i32 noundef %488, i32 noundef %492, i32 noundef %493, i32 noundef %494) #5
  br label %495

495:                                              ; preds = %479, %476
  %496 = load i32, ptr %25, align 4
  store i32 %496, ptr %27, align 4
  %497 = load i32, ptr %26, align 4
  store i32 %497, ptr %28, align 4
  store i32 1, ptr %22, align 4
  br label %520

498:                                              ; preds = %471
  %499 = load i32, ptr %22, align 4
  %500 = icmp ne i32 %499, 0
  br i1 %500, label %501, label %511

501:                                              ; preds = %498
  %502 = load ptr, ptr %11, align 8
  %503 = load i32, ptr %12, align 4
  %504 = add nsw i32 %503, 1
  store i32 %504, ptr %12, align 4
  %505 = sext i32 %503 to i64
  %506 = getelementptr inbounds %struct.stbtt_vertex, ptr %502, i64 %505
  %507 = load i32, ptr %25, align 4
  %508 = load i32, ptr %26, align 4
  %509 = load i32, ptr %27, align 4
  %510 = load i32, ptr %28, align 4
  call void @stbtt_setvertex(ptr noundef %506, i8 noundef zeroext 3, i32 noundef %507, i32 noundef %508, i32 noundef %509, i32 noundef %510) #5
  br label %519

511:                                              ; preds = %498
  %512 = load ptr, ptr %11, align 8
  %513 = load i32, ptr %12, align 4
  %514 = add nsw i32 %513, 1
  store i32 %514, ptr %12, align 4
  %515 = sext i32 %513 to i64
  %516 = getelementptr inbounds %struct.stbtt_vertex, ptr %512, i64 %515
  %517 = load i32, ptr %25, align 4
  %518 = load i32, ptr %26, align 4
  call void @stbtt_setvertex(ptr noundef %516, i8 noundef zeroext 2, i32 noundef %517, i32 noundef %518, i32 noundef 0, i32 noundef 0) #5
  br label %519

519:                                              ; preds = %511, %501
  store i32 0, ptr %22, align 4
  br label %520

520:                                              ; preds = %519, %495
  br label %521

521:                                              ; preds = %520, %453
  br label %522

522:                                              ; preds = %521
  %523 = load i32, ptr %17, align 4
  %524 = add nsw i32 %523, 1
  store i32 %524, ptr %17, align 4
  br label %315, !llvm.loop !11

525:                                              ; preds = %315
  %526 = load ptr, ptr %11, align 8
  %527 = load i32, ptr %12, align 4
  %528 = load i32, ptr %22, align 4
  %529 = load i32, ptr %24, align 4
  %530 = load i32, ptr %29, align 4
  %531 = load i32, ptr %30, align 4
  %532 = load i32, ptr %31, align 4
  %533 = load i32, ptr %32, align 4
  %534 = load i32, ptr %27, align 4
  %535 = load i32, ptr %28, align 4
  %536 = call i32 @stbtt__close_shape(ptr noundef %526, i32 noundef %527, i32 noundef %528, i32 noundef %529, i32 noundef %530, i32 noundef %531, i32 noundef %532, i32 noundef %533, i32 noundef %534, i32 noundef %535) #5
  store i32 %536, ptr %12, align 4
  br label %901

537:                                              ; preds = %60
  %538 = load i16, ptr %8, align 2
  %539 = sext i16 %538 to i32
  %540 = icmp slt i32 %539, 0
  br i1 %540, label %541, label %899

541:                                              ; preds = %537
  store i32 1, ptr %36, align 4
  %542 = load ptr, ptr %10, align 8
  %543 = load i32, ptr %13, align 4
  %544 = sext i32 %543 to i64
  %545 = getelementptr inbounds i8, ptr %542, i64 %544
  %546 = getelementptr inbounds i8, ptr %545, i64 10
  store ptr %546, ptr %37, align 8
  store i32 0, ptr %12, align 4
  store ptr null, ptr %11, align 8
  br label %547

547:                                              ; preds = %894, %541
  %548 = load i32, ptr %36, align 4
  %549 = icmp ne i32 %548, 0
  br i1 %549, label %550, label %898

550:                                              ; preds = %547
  store i32 0, ptr %40, align 4
  store ptr null, ptr %42, align 8
  store ptr null, ptr %43, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %44, ptr align 16 @__const.stbtt__GetGlyphShapeTT.mtx, i64 24, i1 false)
  %551 = load ptr, ptr %37, align 8
  %552 = call signext i16 @ttSHORT(ptr noundef %551) #5
  store i16 %552, ptr %38, align 2
  %553 = load ptr, ptr %37, align 8
  %554 = getelementptr inbounds i8, ptr %553, i64 2
  store ptr %554, ptr %37, align 8
  %555 = load ptr, ptr %37, align 8
  %556 = call signext i16 @ttSHORT(ptr noundef %555) #5
  store i16 %556, ptr %39, align 2
  %557 = load ptr, ptr %37, align 8
  %558 = getelementptr inbounds i8, ptr %557, i64 2
  store ptr %558, ptr %37, align 8
  %559 = load i16, ptr %38, align 2
  %560 = zext i16 %559 to i32
  %561 = and i32 %560, 2
  %562 = icmp ne i32 %561, 0
  br i1 %562, label %563, label %595

563:                                              ; preds = %550
  %564 = load i16, ptr %38, align 2
  %565 = zext i16 %564 to i32
  %566 = and i32 %565, 1
  %567 = icmp ne i32 %566, 0
  br i1 %567, label %568, label %581

568:                                              ; preds = %563
  %569 = load ptr, ptr %37, align 8
  %570 = call signext i16 @ttSHORT(ptr noundef %569) #5
  %571 = sitofp i16 %570 to float
  %572 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 4
  store float %571, ptr %572, align 16
  %573 = load ptr, ptr %37, align 8
  %574 = getelementptr inbounds i8, ptr %573, i64 2
  store ptr %574, ptr %37, align 8
  %575 = load ptr, ptr %37, align 8
  %576 = call signext i16 @ttSHORT(ptr noundef %575) #5
  %577 = sitofp i16 %576 to float
  %578 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 5
  store float %577, ptr %578, align 4
  %579 = load ptr, ptr %37, align 8
  %580 = getelementptr inbounds i8, ptr %579, i64 2
  store ptr %580, ptr %37, align 8
  br label %594

581:                                              ; preds = %563
  %582 = load ptr, ptr %37, align 8
  %583 = load i8, ptr %582, align 1
  %584 = sitofp i8 %583 to float
  %585 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 4
  store float %584, ptr %585, align 16
  %586 = load ptr, ptr %37, align 8
  %587 = getelementptr inbounds i8, ptr %586, i64 1
  store ptr %587, ptr %37, align 8
  %588 = load ptr, ptr %37, align 8
  %589 = load i8, ptr %588, align 1
  %590 = sitofp i8 %589 to float
  %591 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 5
  store float %590, ptr %591, align 4
  %592 = load ptr, ptr %37, align 8
  %593 = getelementptr inbounds i8, ptr %592, i64 1
  store ptr %593, ptr %37, align 8
  br label %594

594:                                              ; preds = %581, %568
  br label %596

595:                                              ; preds = %550
  br label %596

596:                                              ; preds = %595, %594
  %597 = load i16, ptr %38, align 2
  %598 = zext i16 %597 to i32
  %599 = and i32 %598, 8
  %600 = icmp ne i32 %599, 0
  br i1 %600, label %601, label %613

601:                                              ; preds = %596
  %602 = load ptr, ptr %37, align 8
  %603 = call signext i16 @ttSHORT(ptr noundef %602) #5
  %604 = sext i16 %603 to i32
  %605 = sitofp i32 %604 to float
  %606 = fdiv float %605, 1.638400e+04
  %607 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 3
  store float %606, ptr %607, align 4
  %608 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 0
  store float %606, ptr %608, align 16
  %609 = load ptr, ptr %37, align 8
  %610 = getelementptr inbounds i8, ptr %609, i64 2
  store ptr %610, ptr %37, align 8
  %611 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 2
  store float 0.000000e+00, ptr %611, align 8
  %612 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 1
  store float 0.000000e+00, ptr %612, align 4
  br label %677

613:                                              ; preds = %596
  %614 = load i16, ptr %38, align 2
  %615 = zext i16 %614 to i32
  %616 = and i32 %615, 64
  %617 = icmp ne i32 %616, 0
  br i1 %617, label %618, label %637

618:                                              ; preds = %613
  %619 = load ptr, ptr %37, align 8
  %620 = call signext i16 @ttSHORT(ptr noundef %619) #5
  %621 = sext i16 %620 to i32
  %622 = sitofp i32 %621 to float
  %623 = fdiv float %622, 1.638400e+04
  %624 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 0
  store float %623, ptr %624, align 16
  %625 = load ptr, ptr %37, align 8
  %626 = getelementptr inbounds i8, ptr %625, i64 2
  store ptr %626, ptr %37, align 8
  %627 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 2
  store float 0.000000e+00, ptr %627, align 8
  %628 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 1
  store float 0.000000e+00, ptr %628, align 4
  %629 = load ptr, ptr %37, align 8
  %630 = call signext i16 @ttSHORT(ptr noundef %629) #5
  %631 = sext i16 %630 to i32
  %632 = sitofp i32 %631 to float
  %633 = fdiv float %632, 1.638400e+04
  %634 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 3
  store float %633, ptr %634, align 4
  %635 = load ptr, ptr %37, align 8
  %636 = getelementptr inbounds i8, ptr %635, i64 2
  store ptr %636, ptr %37, align 8
  br label %676

637:                                              ; preds = %613
  %638 = load i16, ptr %38, align 2
  %639 = zext i16 %638 to i32
  %640 = and i32 %639, 128
  %641 = icmp ne i32 %640, 0
  br i1 %641, label %642, label %675

642:                                              ; preds = %637
  %643 = load ptr, ptr %37, align 8
  %644 = call signext i16 @ttSHORT(ptr noundef %643) #5
  %645 = sext i16 %644 to i32
  %646 = sitofp i32 %645 to float
  %647 = fdiv float %646, 1.638400e+04
  %648 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 0
  store float %647, ptr %648, align 16
  %649 = load ptr, ptr %37, align 8
  %650 = getelementptr inbounds i8, ptr %649, i64 2
  store ptr %650, ptr %37, align 8
  %651 = load ptr, ptr %37, align 8
  %652 = call signext i16 @ttSHORT(ptr noundef %651) #5
  %653 = sext i16 %652 to i32
  %654 = sitofp i32 %653 to float
  %655 = fdiv float %654, 1.638400e+04
  %656 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 1
  store float %655, ptr %656, align 4
  %657 = load ptr, ptr %37, align 8
  %658 = getelementptr inbounds i8, ptr %657, i64 2
  store ptr %658, ptr %37, align 8
  %659 = load ptr, ptr %37, align 8
  %660 = call signext i16 @ttSHORT(ptr noundef %659) #5
  %661 = sext i16 %660 to i32
  %662 = sitofp i32 %661 to float
  %663 = fdiv float %662, 1.638400e+04
  %664 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 2
  store float %663, ptr %664, align 8
  %665 = load ptr, ptr %37, align 8
  %666 = getelementptr inbounds i8, ptr %665, i64 2
  store ptr %666, ptr %37, align 8
  %667 = load ptr, ptr %37, align 8
  %668 = call signext i16 @ttSHORT(ptr noundef %667) #5
  %669 = sext i16 %668 to i32
  %670 = sitofp i32 %669 to float
  %671 = fdiv float %670, 1.638400e+04
  %672 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 3
  store float %671, ptr %672, align 4
  %673 = load ptr, ptr %37, align 8
  %674 = getelementptr inbounds i8, ptr %673, i64 2
  store ptr %674, ptr %37, align 8
  br label %675

675:                                              ; preds = %642, %637
  br label %676

676:                                              ; preds = %675, %618
  br label %677

677:                                              ; preds = %676, %601
  %678 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 0
  %679 = load float, ptr %678, align 16
  %680 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 0
  %681 = load float, ptr %680, align 16
  %682 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 1
  %683 = load float, ptr %682, align 4
  %684 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 1
  %685 = load float, ptr %684, align 4
  %686 = fmul float %683, %685
  %687 = call float @llvm.fmuladd.f32(float %679, float %681, float %686)
  %688 = fpext float %687 to double
  %689 = call double @sqrt(double noundef %688) #5
  %690 = fptrunc double %689 to float
  store float %690, ptr %45, align 4
  %691 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 2
  %692 = load float, ptr %691, align 8
  %693 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 2
  %694 = load float, ptr %693, align 8
  %695 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 3
  %696 = load float, ptr %695, align 4
  %697 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 3
  %698 = load float, ptr %697, align 4
  %699 = fmul float %696, %698
  %700 = call float @llvm.fmuladd.f32(float %692, float %694, float %699)
  %701 = fpext float %700 to double
  %702 = call double @sqrt(double noundef %701) #5
  %703 = fptrunc double %702 to float
  store float %703, ptr %46, align 4
  %704 = load i16, ptr %38, align 2
  %705 = zext i16 %704 to i32
  %706 = and i32 %705, 2048
  %707 = icmp ne i32 %706, 0
  br i1 %707, label %708, label %722

708:                                              ; preds = %677
  %709 = load i16, ptr %38, align 2
  %710 = zext i16 %709 to i32
  %711 = and i32 %710, 4096
  %712 = icmp ne i32 %711, 0
  br i1 %712, label %722, label %713

713:                                              ; preds = %708
  %714 = load float, ptr %45, align 4
  %715 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 4
  %716 = load float, ptr %715, align 16
  %717 = fmul float %716, %714
  store float %717, ptr %715, align 16
  %718 = load float, ptr %46, align 4
  %719 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 5
  %720 = load float, ptr %719, align 4
  %721 = fmul float %720, %718
  store float %721, ptr %719, align 4
  br label %722

722:                                              ; preds = %713, %708, %677
  %723 = load ptr, ptr %5, align 8
  %724 = load i16, ptr %39, align 2
  %725 = zext i16 %724 to i32
  %726 = call i32 @stbtt_GetGlyphShape(ptr noundef %723, i32 noundef %725, ptr noundef %42) #5
  store i32 %726, ptr %40, align 4
  %727 = load i32, ptr %40, align 4
  %728 = icmp sgt i32 %727, 0
  br i1 %728, label %729, label %894

729:                                              ; preds = %722
  store i32 0, ptr %41, align 4
  br label %730

730:                                              ; preds = %823, %729
  %731 = load i32, ptr %41, align 4
  %732 = load i32, ptr %40, align 4
  %733 = icmp slt i32 %731, %732
  br i1 %733, label %734, label %826

734:                                              ; preds = %730
  %735 = load ptr, ptr %42, align 8
  %736 = load i32, ptr %41, align 4
  %737 = sext i32 %736 to i64
  %738 = getelementptr inbounds %struct.stbtt_vertex, ptr %735, i64 %737
  store ptr %738, ptr %47, align 8
  %739 = load ptr, ptr %47, align 8
  %740 = getelementptr inbounds %struct.stbtt_vertex, ptr %739, i32 0, i32 0
  %741 = load i16, ptr %740, align 2
  store i16 %741, ptr %48, align 2
  %742 = load ptr, ptr %47, align 8
  %743 = getelementptr inbounds %struct.stbtt_vertex, ptr %742, i32 0, i32 1
  %744 = load i16, ptr %743, align 2
  store i16 %744, ptr %49, align 2
  %745 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 0
  %746 = load float, ptr %745, align 16
  %747 = load i16, ptr %48, align 2
  %748 = sext i16 %747 to i32
  %749 = sitofp i32 %748 to float
  %750 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 2
  %751 = load float, ptr %750, align 8
  %752 = load i16, ptr %49, align 2
  %753 = sext i16 %752 to i32
  %754 = sitofp i32 %753 to float
  %755 = fmul float %751, %754
  %756 = call float @llvm.fmuladd.f32(float %746, float %749, float %755)
  %757 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 4
  %758 = load float, ptr %757, align 16
  %759 = fadd float %756, %758
  %760 = fptosi float %759 to i16
  %761 = load ptr, ptr %47, align 8
  %762 = getelementptr inbounds %struct.stbtt_vertex, ptr %761, i32 0, i32 0
  store i16 %760, ptr %762, align 2
  %763 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 1
  %764 = load float, ptr %763, align 4
  %765 = load i16, ptr %48, align 2
  %766 = sext i16 %765 to i32
  %767 = sitofp i32 %766 to float
  %768 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 3
  %769 = load float, ptr %768, align 4
  %770 = load i16, ptr %49, align 2
  %771 = sext i16 %770 to i32
  %772 = sitofp i32 %771 to float
  %773 = fmul float %769, %772
  %774 = call float @llvm.fmuladd.f32(float %764, float %767, float %773)
  %775 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 5
  %776 = load float, ptr %775, align 4
  %777 = fadd float %774, %776
  %778 = fptosi float %777 to i16
  %779 = load ptr, ptr %47, align 8
  %780 = getelementptr inbounds %struct.stbtt_vertex, ptr %779, i32 0, i32 1
  store i16 %778, ptr %780, align 2
  %781 = load ptr, ptr %47, align 8
  %782 = getelementptr inbounds %struct.stbtt_vertex, ptr %781, i32 0, i32 2
  %783 = load i16, ptr %782, align 2
  store i16 %783, ptr %48, align 2
  %784 = load ptr, ptr %47, align 8
  %785 = getelementptr inbounds %struct.stbtt_vertex, ptr %784, i32 0, i32 3
  %786 = load i16, ptr %785, align 2
  store i16 %786, ptr %49, align 2
  %787 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 0
  %788 = load float, ptr %787, align 16
  %789 = load i16, ptr %48, align 2
  %790 = sext i16 %789 to i32
  %791 = sitofp i32 %790 to float
  %792 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 2
  %793 = load float, ptr %792, align 8
  %794 = load i16, ptr %49, align 2
  %795 = sext i16 %794 to i32
  %796 = sitofp i32 %795 to float
  %797 = fmul float %793, %796
  %798 = call float @llvm.fmuladd.f32(float %788, float %791, float %797)
  %799 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 4
  %800 = load float, ptr %799, align 16
  %801 = fadd float %798, %800
  %802 = fptosi float %801 to i16
  %803 = load ptr, ptr %47, align 8
  %804 = getelementptr inbounds %struct.stbtt_vertex, ptr %803, i32 0, i32 2
  store i16 %802, ptr %804, align 2
  %805 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 1
  %806 = load float, ptr %805, align 4
  %807 = load i16, ptr %48, align 2
  %808 = sext i16 %807 to i32
  %809 = sitofp i32 %808 to float
  %810 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 3
  %811 = load float, ptr %810, align 4
  %812 = load i16, ptr %49, align 2
  %813 = sext i16 %812 to i32
  %814 = sitofp i32 %813 to float
  %815 = fmul float %811, %814
  %816 = call float @llvm.fmuladd.f32(float %806, float %809, float %815)
  %817 = getelementptr inbounds [6 x float], ptr %44, i64 0, i64 5
  %818 = load float, ptr %817, align 4
  %819 = fadd float %816, %818
  %820 = fptosi float %819 to i16
  %821 = load ptr, ptr %47, align 8
  %822 = getelementptr inbounds %struct.stbtt_vertex, ptr %821, i32 0, i32 3
  store i16 %820, ptr %822, align 2
  br label %823

823:                                              ; preds = %734
  %824 = load i32, ptr %41, align 4
  %825 = add nsw i32 %824, 1
  store i32 %825, ptr %41, align 4
  br label %730, !llvm.loop !12

826:                                              ; preds = %730
  %827 = load ptr, ptr %5, align 8
  %828 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %827, i32 0, i32 0
  %829 = load ptr, ptr %828, align 8
  %830 = load i32, ptr %12, align 4
  %831 = load i32, ptr %40, align 4
  %832 = add nsw i32 %830, %831
  %833 = sext i32 %832 to i64
  %834 = mul i64 %833, 14
  %835 = call ptr @malloc(i64 noundef %834) #5
  store ptr %835, ptr %43, align 8
  %836 = load ptr, ptr %43, align 8
  %837 = icmp ne ptr %836, null
  br i1 %837, label %855, label %838

838:                                              ; preds = %826
  %839 = load ptr, ptr %11, align 8
  %840 = icmp ne ptr %839, null
  br i1 %840, label %841, label %846

841:                                              ; preds = %838
  %842 = load ptr, ptr %5, align 8
  %843 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %842, i32 0, i32 0
  %844 = load ptr, ptr %843, align 8
  %845 = load ptr, ptr %11, align 8
  call void @free(ptr noundef %845) #5
  br label %846

846:                                              ; preds = %841, %838
  %847 = load ptr, ptr %42, align 8
  %848 = icmp ne ptr %847, null
  br i1 %848, label %849, label %854

849:                                              ; preds = %846
  %850 = load ptr, ptr %5, align 8
  %851 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %850, i32 0, i32 0
  %852 = load ptr, ptr %851, align 8
  %853 = load ptr, ptr %42, align 8
  call void @free(ptr noundef %853) #5
  br label %854

854:                                              ; preds = %849, %846
  store i32 0, ptr %4, align 4
  br label %905

855:                                              ; preds = %826
  %856 = load i32, ptr %12, align 4
  %857 = icmp sgt i32 %856, 0
  br i1 %857, label %858, label %868

858:                                              ; preds = %855
  %859 = load ptr, ptr %11, align 8
  %860 = icmp ne ptr %859, null
  br i1 %860, label %861, label %868

861:                                              ; preds = %858
  %862 = load ptr, ptr %43, align 8
  %863 = load ptr, ptr %11, align 8
  %864 = load i32, ptr %12, align 4
  %865 = sext i32 %864 to i64
  %866 = mul i64 %865, 14
  %867 = call ptr @memcpy(ptr noundef %862, ptr noundef %863, i64 noundef %866) #5
  br label %868

868:                                              ; preds = %861, %858, %855
  %869 = load ptr, ptr %43, align 8
  %870 = load i32, ptr %12, align 4
  %871 = sext i32 %870 to i64
  %872 = getelementptr inbounds %struct.stbtt_vertex, ptr %869, i64 %871
  %873 = load ptr, ptr %42, align 8
  %874 = load i32, ptr %40, align 4
  %875 = sext i32 %874 to i64
  %876 = mul i64 %875, 14
  %877 = call ptr @memcpy(ptr noundef %872, ptr noundef %873, i64 noundef %876) #5
  %878 = load ptr, ptr %11, align 8
  %879 = icmp ne ptr %878, null
  br i1 %879, label %880, label %885

880:                                              ; preds = %868
  %881 = load ptr, ptr %5, align 8
  %882 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %881, i32 0, i32 0
  %883 = load ptr, ptr %882, align 8
  %884 = load ptr, ptr %11, align 8
  call void @free(ptr noundef %884) #5
  br label %885

885:                                              ; preds = %880, %868
  %886 = load ptr, ptr %43, align 8
  store ptr %886, ptr %11, align 8
  %887 = load ptr, ptr %5, align 8
  %888 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %887, i32 0, i32 0
  %889 = load ptr, ptr %888, align 8
  %890 = load ptr, ptr %42, align 8
  call void @free(ptr noundef %890) #5
  %891 = load i32, ptr %40, align 4
  %892 = load i32, ptr %12, align 4
  %893 = add nsw i32 %892, %891
  store i32 %893, ptr %12, align 4
  br label %894

894:                                              ; preds = %885, %722
  %895 = load i16, ptr %38, align 2
  %896 = zext i16 %895 to i32
  %897 = and i32 %896, 32
  store i32 %897, ptr %36, align 4
  br label %547, !llvm.loop !13

898:                                              ; preds = %547
  br label %900

899:                                              ; preds = %537
  br label %900

900:                                              ; preds = %899, %898
  br label %901

901:                                              ; preds = %900, %525
  %902 = load ptr, ptr %11, align 8
  %903 = load ptr, ptr %7, align 8
  store ptr %902, ptr %903, align 8
  %904 = load i32, ptr %12, align 4
  store i32 %904, ptr %4, align 4
  br label %905

905:                                              ; preds = %901, %854, %125, %59
  %906 = load i32, ptr %4, align 4
  ret i32 %906
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetGlyphShapeT2(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca %struct.stbtt__csctx, align 8
  %9 = alloca %struct.stbtt__csctx, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %8, i8 0, i64 56, i1 false)
  %10 = getelementptr inbounds %struct.stbtt__csctx, ptr %8, i32 0, i32 0
  store i32 1, ptr %10, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %9, i8 0, i64 56, i1 false)
  %11 = load ptr, ptr %5, align 8
  %12 = load i32, ptr %6, align 4
  %13 = call i32 @stbtt__run_charstring(ptr noundef %11, i32 noundef %12, ptr noundef %8) #5
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %36

15:                                               ; preds = %3
  %16 = load ptr, ptr %5, align 8
  %17 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %16, i32 0, i32 0
  %18 = load ptr, ptr %17, align 8
  %19 = getelementptr inbounds %struct.stbtt__csctx, ptr %8, i32 0, i32 11
  %20 = load i32, ptr %19, align 8
  %21 = sext i32 %20 to i64
  %22 = mul i64 %21, 14
  %23 = call ptr @malloc(i64 noundef %22) #5
  %24 = load ptr, ptr %7, align 8
  store ptr %23, ptr %24, align 8
  %25 = load ptr, ptr %7, align 8
  %26 = load ptr, ptr %25, align 8
  %27 = getelementptr inbounds %struct.stbtt__csctx, ptr %9, i32 0, i32 10
  store ptr %26, ptr %27, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = load i32, ptr %6, align 4
  %30 = call i32 @stbtt__run_charstring(ptr noundef %28, i32 noundef %29, ptr noundef %9) #5
  %31 = icmp ne i32 %30, 0
  br i1 %31, label %32, label %35

32:                                               ; preds = %15
  %33 = getelementptr inbounds %struct.stbtt__csctx, ptr %9, i32 0, i32 11
  %34 = load i32, ptr %33, align 8
  store i32 %34, ptr %4, align 4
  br label %38

35:                                               ; preds = %15
  br label %36

36:                                               ; preds = %35, %3
  %37 = load ptr, ptr %7, align 8
  store ptr null, ptr %37, align 8
  store i32 0, ptr %4, align 4
  br label %38

38:                                               ; preds = %36, %32
  %39 = load i32, ptr %4, align 4
  ret i32 %39
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetGlyphHMetrics(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i16, align 2
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %13, i32 0, i32 7
  %15 = load i32, ptr %14, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds i8, ptr %12, i64 %16
  %18 = getelementptr inbounds i8, ptr %17, i64 34
  %19 = call zeroext i16 @ttUSHORT(ptr noundef %18) #5
  store i16 %19, ptr %9, align 2
  %20 = load i32, ptr %6, align 4
  %21 = load i16, ptr %9, align 2
  %22 = zext i16 %21 to i32
  %23 = icmp slt i32 %20, %22
  br i1 %23, label %24, label %64

24:                                               ; preds = %4
  %25 = load ptr, ptr %7, align 8
  %26 = icmp ne ptr %25, null
  br i1 %26, label %27, label %43

27:                                               ; preds = %24
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %28, i32 0, i32 1
  %30 = load ptr, ptr %29, align 8
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %31, i32 0, i32 8
  %33 = load i32, ptr %32, align 8
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds i8, ptr %30, i64 %34
  %36 = load i32, ptr %6, align 4
  %37 = mul nsw i32 4, %36
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds i8, ptr %35, i64 %38
  %40 = call signext i16 @ttSHORT(ptr noundef %39) #5
  %41 = sext i16 %40 to i32
  %42 = load ptr, ptr %7, align 8
  store i32 %41, ptr %42, align 4
  br label %43

43:                                               ; preds = %27, %24
  %44 = load ptr, ptr %8, align 8
  %45 = icmp ne ptr %44, null
  br i1 %45, label %46, label %63

46:                                               ; preds = %43
  %47 = load ptr, ptr %5, align 8
  %48 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %47, i32 0, i32 1
  %49 = load ptr, ptr %48, align 8
  %50 = load ptr, ptr %5, align 8
  %51 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %50, i32 0, i32 8
  %52 = load i32, ptr %51, align 8
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds i8, ptr %49, i64 %53
  %55 = load i32, ptr %6, align 4
  %56 = mul nsw i32 4, %55
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds i8, ptr %54, i64 %57
  %59 = getelementptr inbounds i8, ptr %58, i64 2
  %60 = call signext i16 @ttSHORT(ptr noundef %59) #5
  %61 = sext i16 %60 to i32
  %62 = load ptr, ptr %8, align 8
  store i32 %61, ptr %62, align 4
  br label %63

63:                                               ; preds = %46, %43
  br label %113

64:                                               ; preds = %4
  %65 = load ptr, ptr %7, align 8
  %66 = icmp ne ptr %65, null
  br i1 %66, label %67, label %85

67:                                               ; preds = %64
  %68 = load ptr, ptr %5, align 8
  %69 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %68, i32 0, i32 1
  %70 = load ptr, ptr %69, align 8
  %71 = load ptr, ptr %5, align 8
  %72 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %71, i32 0, i32 8
  %73 = load i32, ptr %72, align 8
  %74 = sext i32 %73 to i64
  %75 = getelementptr inbounds i8, ptr %70, i64 %74
  %76 = load i16, ptr %9, align 2
  %77 = zext i16 %76 to i32
  %78 = sub nsw i32 %77, 1
  %79 = mul nsw i32 4, %78
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds i8, ptr %75, i64 %80
  %82 = call signext i16 @ttSHORT(ptr noundef %81) #5
  %83 = sext i16 %82 to i32
  %84 = load ptr, ptr %7, align 8
  store i32 %83, ptr %84, align 4
  br label %85

85:                                               ; preds = %67, %64
  %86 = load ptr, ptr %8, align 8
  %87 = icmp ne ptr %86, null
  br i1 %87, label %88, label %112

88:                                               ; preds = %85
  %89 = load ptr, ptr %5, align 8
  %90 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %89, i32 0, i32 1
  %91 = load ptr, ptr %90, align 8
  %92 = load ptr, ptr %5, align 8
  %93 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %92, i32 0, i32 8
  %94 = load i32, ptr %93, align 8
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds i8, ptr %91, i64 %95
  %97 = load i16, ptr %9, align 2
  %98 = zext i16 %97 to i32
  %99 = mul nsw i32 4, %98
  %100 = sext i32 %99 to i64
  %101 = getelementptr inbounds i8, ptr %96, i64 %100
  %102 = load i32, ptr %6, align 4
  %103 = load i16, ptr %9, align 2
  %104 = zext i16 %103 to i32
  %105 = sub nsw i32 %102, %104
  %106 = mul nsw i32 2, %105
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds i8, ptr %101, i64 %107
  %109 = call signext i16 @ttSHORT(ptr noundef %108) #5
  %110 = sext i16 %109 to i32
  %111 = load ptr, ptr %8, align 8
  store i32 %110, ptr %111, align 4
  br label %112

112:                                              ; preds = %88, %85
  br label %113

113:                                              ; preds = %112, %63
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetGlyphVMetrics(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %7, align 8
  %10 = icmp ne ptr %9, null
  br i1 %10, label %11, label %27

11:                                               ; preds = %4
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %12, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %15, i32 0, i32 10
  %17 = load i32, ptr %16, align 8
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds i8, ptr %14, i64 %18
  %20 = load i32, ptr %6, align 4
  %21 = mul nsw i32 4, %20
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds i8, ptr %19, i64 %22
  %24 = call signext i16 @ttSHORT(ptr noundef %23) #5
  %25 = sext i16 %24 to i32
  %26 = load ptr, ptr %7, align 8
  store i32 %25, ptr %26, align 4
  br label %27

27:                                               ; preds = %11, %4
  %28 = load ptr, ptr %8, align 8
  %29 = icmp ne ptr %28, null
  br i1 %29, label %30, label %47

30:                                               ; preds = %27
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %31, i32 0, i32 1
  %33 = load ptr, ptr %32, align 8
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %34, i32 0, i32 10
  %36 = load i32, ptr %35, align 8
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds i8, ptr %33, i64 %37
  %39 = load i32, ptr %6, align 4
  %40 = mul nsw i32 4, %39
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds i8, ptr %38, i64 %41
  %43 = getelementptr inbounds i8, ptr %42, i64 2
  %44 = call signext i16 @ttSHORT(ptr noundef %43) #5
  %45 = sext i16 %44 to i32
  %46 = load ptr, ptr %8, align 8
  store i32 %45, ptr %46, align 4
  br label %47

47:                                               ; preds = %30, %27
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetKerningTableLength(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %5, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %8, i32 0, i32 11
  %10 = load i32, ptr %9, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds i8, ptr %7, i64 %11
  store ptr %12, ptr %4, align 8
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %13, i32 0, i32 11
  %15 = load i32, ptr %14, align 4
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %18, label %17

17:                                               ; preds = %1
  store i32 0, ptr %2, align 4
  br label %37

18:                                               ; preds = %1
  %19 = load ptr, ptr %4, align 8
  %20 = getelementptr inbounds i8, ptr %19, i64 2
  %21 = call zeroext i16 @ttUSHORT(ptr noundef %20) #5
  %22 = zext i16 %21 to i32
  %23 = icmp slt i32 %22, 1
  br i1 %23, label %24, label %25

24:                                               ; preds = %18
  store i32 0, ptr %2, align 4
  br label %37

25:                                               ; preds = %18
  %26 = load ptr, ptr %4, align 8
  %27 = getelementptr inbounds i8, ptr %26, i64 8
  %28 = call zeroext i16 @ttUSHORT(ptr noundef %27) #5
  %29 = zext i16 %28 to i32
  %30 = icmp ne i32 %29, 1
  br i1 %30, label %31, label %32

31:                                               ; preds = %25
  store i32 0, ptr %2, align 4
  br label %37

32:                                               ; preds = %25
  %33 = load ptr, ptr %4, align 8
  %34 = getelementptr inbounds i8, ptr %33, i64 10
  %35 = call zeroext i16 @ttUSHORT(ptr noundef %34) #5
  %36 = zext i16 %35 to i32
  store i32 %36, ptr %2, align 4
  br label %37

37:                                               ; preds = %32, %31, %24, %17
  %38 = load i32, ptr %2, align 4
  ret i32 %38
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetKerningTable(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %14, i32 0, i32 11
  %16 = load i32, ptr %15, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i8, ptr %13, i64 %17
  store ptr %18, ptr %8, align 8
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %19, i32 0, i32 11
  %21 = load i32, ptr %20, align 4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %24, label %23

23:                                               ; preds = %3
  store i32 0, ptr %4, align 4
  br label %98

24:                                               ; preds = %3
  %25 = load ptr, ptr %8, align 8
  %26 = getelementptr inbounds i8, ptr %25, i64 2
  %27 = call zeroext i16 @ttUSHORT(ptr noundef %26) #5
  %28 = zext i16 %27 to i32
  %29 = icmp slt i32 %28, 1
  br i1 %29, label %30, label %31

30:                                               ; preds = %24
  store i32 0, ptr %4, align 4
  br label %98

31:                                               ; preds = %24
  %32 = load ptr, ptr %8, align 8
  %33 = getelementptr inbounds i8, ptr %32, i64 8
  %34 = call zeroext i16 @ttUSHORT(ptr noundef %33) #5
  %35 = zext i16 %34 to i32
  %36 = icmp ne i32 %35, 1
  br i1 %36, label %37, label %38

37:                                               ; preds = %31
  store i32 0, ptr %4, align 4
  br label %98

38:                                               ; preds = %31
  %39 = load ptr, ptr %8, align 8
  %40 = getelementptr inbounds i8, ptr %39, i64 10
  %41 = call zeroext i16 @ttUSHORT(ptr noundef %40) #5
  %42 = zext i16 %41 to i32
  store i32 %42, ptr %10, align 4
  %43 = load i32, ptr %7, align 4
  %44 = load i32, ptr %10, align 4
  %45 = icmp slt i32 %43, %44
  br i1 %45, label %46, label %48

46:                                               ; preds = %38
  %47 = load i32, ptr %7, align 4
  store i32 %47, ptr %10, align 4
  br label %48

48:                                               ; preds = %46, %38
  store i32 0, ptr %9, align 4
  br label %49

49:                                               ; preds = %93, %48
  %50 = load i32, ptr %9, align 4
  %51 = load i32, ptr %10, align 4
  %52 = icmp slt i32 %50, %51
  br i1 %52, label %53, label %96

53:                                               ; preds = %49
  %54 = load ptr, ptr %8, align 8
  %55 = getelementptr inbounds i8, ptr %54, i64 18
  %56 = load i32, ptr %9, align 4
  %57 = mul nsw i32 %56, 6
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds i8, ptr %55, i64 %58
  %60 = call zeroext i16 @ttUSHORT(ptr noundef %59) #5
  %61 = zext i16 %60 to i32
  %62 = load ptr, ptr %6, align 8
  %63 = load i32, ptr %9, align 4
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds %struct.stbtt_kerningentry, ptr %62, i64 %64
  %66 = getelementptr inbounds %struct.stbtt_kerningentry, ptr %65, i32 0, i32 0
  store i32 %61, ptr %66, align 4
  %67 = load ptr, ptr %8, align 8
  %68 = getelementptr inbounds i8, ptr %67, i64 20
  %69 = load i32, ptr %9, align 4
  %70 = mul nsw i32 %69, 6
  %71 = sext i32 %70 to i64
  %72 = getelementptr inbounds i8, ptr %68, i64 %71
  %73 = call zeroext i16 @ttUSHORT(ptr noundef %72) #5
  %74 = zext i16 %73 to i32
  %75 = load ptr, ptr %6, align 8
  %76 = load i32, ptr %9, align 4
  %77 = sext i32 %76 to i64
  %78 = getelementptr inbounds %struct.stbtt_kerningentry, ptr %75, i64 %77
  %79 = getelementptr inbounds %struct.stbtt_kerningentry, ptr %78, i32 0, i32 1
  store i32 %74, ptr %79, align 4
  %80 = load ptr, ptr %8, align 8
  %81 = getelementptr inbounds i8, ptr %80, i64 22
  %82 = load i32, ptr %9, align 4
  %83 = mul nsw i32 %82, 6
  %84 = sext i32 %83 to i64
  %85 = getelementptr inbounds i8, ptr %81, i64 %84
  %86 = call signext i16 @ttSHORT(ptr noundef %85) #5
  %87 = sext i16 %86 to i32
  %88 = load ptr, ptr %6, align 8
  %89 = load i32, ptr %9, align 4
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds %struct.stbtt_kerningentry, ptr %88, i64 %90
  %92 = getelementptr inbounds %struct.stbtt_kerningentry, ptr %91, i32 0, i32 2
  store i32 %87, ptr %92, align 4
  br label %93

93:                                               ; preds = %53
  %94 = load i32, ptr %9, align 4
  %95 = add nsw i32 %94, 1
  store i32 %95, ptr %9, align 4
  br label %49, !llvm.loop !14

96:                                               ; preds = %49
  %97 = load i32, ptr %10, align 4
  store i32 %97, ptr %4, align 4
  br label %98

98:                                               ; preds = %96, %37, %30, %23
  %99 = load i32, ptr %4, align 4
  ret i32 %99
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetGlyphKernAdvance(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  store i32 0, ptr %7, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %8, i32 0, i32 12
  %10 = load i32, ptr %9, align 8
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %12, label %17

12:                                               ; preds = %3
  %13 = load ptr, ptr %4, align 8
  %14 = load i32, ptr %5, align 4
  %15 = load i32, ptr %6, align 4
  %16 = call i32 @stbtt__GetGlyphGPOSInfoAdvance(ptr noundef %13, i32 noundef %14, i32 noundef %15) #5
  store i32 %16, ptr %7, align 4
  br label %17

17:                                               ; preds = %12, %3
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %18, i32 0, i32 11
  %20 = load i32, ptr %19, align 4
  %21 = icmp ne i32 %20, 0
  br i1 %21, label %22, label %30

22:                                               ; preds = %17
  %23 = load i32, ptr %7, align 4
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %25, label %30

25:                                               ; preds = %22
  %26 = load ptr, ptr %4, align 8
  %27 = load i32, ptr %5, align 4
  %28 = load i32, ptr %6, align 4
  %29 = call i32 @stbtt__GetGlyphKernInfoAdvance(ptr noundef %26, i32 noundef %27, i32 noundef %28) #5
  store i32 %29, ptr %7, align 4
  br label %30

30:                                               ; preds = %25, %22, %17
  %31 = load i32, ptr %7, align 4
  ret i32 %31
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetGlyphGPOSInfoAdvance(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i16, align 2
  %9 = alloca ptr, align 8
  %10 = alloca i16, align 2
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i16, align 2
  %15 = alloca ptr, align 8
  %16 = alloca i16, align 2
  %17 = alloca i16, align 2
  %18 = alloca ptr, align 8
  %19 = alloca i16, align 2
  %20 = alloca ptr, align 8
  %21 = alloca i16, align 2
  %22 = alloca i16, align 2
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i16, align 2
  %31 = alloca i16, align 2
  %32 = alloca i32, align 4
  %33 = alloca i16, align 2
  %34 = alloca i16, align 2
  %35 = alloca ptr, align 8
  %36 = alloca i16, align 2
  %37 = alloca ptr, align 8
  %38 = alloca i16, align 2
  %39 = alloca ptr, align 8
  %40 = alloca i16, align 2
  %41 = alloca i16, align 2
  %42 = alloca i16, align 2
  %43 = alloca i16, align 2
  %44 = alloca i16, align 2
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i16, align 2
  %48 = alloca i16, align 2
  %49 = alloca ptr, align 8
  %50 = alloca ptr, align 8
  %51 = alloca i16, align 2
  %52 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %53 = load ptr, ptr %5, align 8
  %54 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %53, i32 0, i32 12
  %55 = load i32, ptr %54, align 8
  %56 = icmp ne i32 %55, 0
  br i1 %56, label %58, label %57

57:                                               ; preds = %3
  store i32 0, ptr %4, align 4
  br label %382

58:                                               ; preds = %3
  %59 = load ptr, ptr %5, align 8
  %60 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %59, i32 0, i32 1
  %61 = load ptr, ptr %60, align 8
  %62 = load ptr, ptr %5, align 8
  %63 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %62, i32 0, i32 12
  %64 = load i32, ptr %63, align 8
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds i8, ptr %61, i64 %65
  store ptr %66, ptr %11, align 8
  %67 = load ptr, ptr %11, align 8
  %68 = getelementptr inbounds i8, ptr %67, i64 0
  %69 = call zeroext i16 @ttUSHORT(ptr noundef %68) #5
  %70 = zext i16 %69 to i32
  %71 = icmp ne i32 %70, 1
  br i1 %71, label %72, label %73

72:                                               ; preds = %58
  store i32 0, ptr %4, align 4
  br label %382

73:                                               ; preds = %58
  %74 = load ptr, ptr %11, align 8
  %75 = getelementptr inbounds i8, ptr %74, i64 2
  %76 = call zeroext i16 @ttUSHORT(ptr noundef %75) #5
  %77 = zext i16 %76 to i32
  %78 = icmp sgt i32 %77, 1
  br i1 %78, label %79, label %80

79:                                               ; preds = %73
  store i32 0, ptr %4, align 4
  br label %382

80:                                               ; preds = %73
  %81 = load ptr, ptr %11, align 8
  %82 = getelementptr inbounds i8, ptr %81, i64 8
  %83 = call zeroext i16 @ttUSHORT(ptr noundef %82) #5
  store i16 %83, ptr %8, align 2
  %84 = load ptr, ptr %11, align 8
  %85 = load i16, ptr %8, align 2
  %86 = zext i16 %85 to i32
  %87 = sext i32 %86 to i64
  %88 = getelementptr inbounds i8, ptr %84, i64 %87
  store ptr %88, ptr %9, align 8
  %89 = load ptr, ptr %9, align 8
  %90 = call zeroext i16 @ttUSHORT(ptr noundef %89) #5
  store i16 %90, ptr %10, align 2
  store i32 0, ptr %12, align 4
  br label %91

91:                                               ; preds = %378, %80
  %92 = load i32, ptr %12, align 4
  %93 = load i16, ptr %10, align 2
  %94 = zext i16 %93 to i32
  %95 = icmp slt i32 %92, %94
  br i1 %95, label %96, label %381

96:                                               ; preds = %91
  %97 = load ptr, ptr %9, align 8
  %98 = getelementptr inbounds i8, ptr %97, i64 2
  %99 = load i32, ptr %12, align 4
  %100 = mul nsw i32 2, %99
  %101 = sext i32 %100 to i64
  %102 = getelementptr inbounds i8, ptr %98, i64 %101
  %103 = call zeroext i16 @ttUSHORT(ptr noundef %102) #5
  store i16 %103, ptr %14, align 2
  %104 = load ptr, ptr %9, align 8
  %105 = load i16, ptr %14, align 2
  %106 = zext i16 %105 to i32
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds i8, ptr %104, i64 %107
  store ptr %108, ptr %15, align 8
  %109 = load ptr, ptr %15, align 8
  %110 = call zeroext i16 @ttUSHORT(ptr noundef %109) #5
  store i16 %110, ptr %16, align 2
  %111 = load ptr, ptr %15, align 8
  %112 = getelementptr inbounds i8, ptr %111, i64 4
  %113 = call zeroext i16 @ttUSHORT(ptr noundef %112) #5
  store i16 %113, ptr %17, align 2
  %114 = load ptr, ptr %15, align 8
  %115 = getelementptr inbounds i8, ptr %114, i64 6
  store ptr %115, ptr %18, align 8
  %116 = load i16, ptr %16, align 2
  %117 = zext i16 %116 to i32
  %118 = icmp ne i32 %117, 2
  br i1 %118, label %119, label %124

119:                                              ; preds = %96
  %120 = load i16, ptr %16, align 2
  %121 = zext i16 %120 to i32
  %122 = icmp ne i32 %121, 9
  br i1 %122, label %123, label %124

123:                                              ; preds = %119
  br label %378

124:                                              ; preds = %119, %96
  store i32 0, ptr %13, align 4
  br label %125

125:                                              ; preds = %374, %124
  %126 = load i32, ptr %13, align 4
  %127 = load i16, ptr %17, align 2
  %128 = zext i16 %127 to i32
  %129 = icmp slt i32 %126, %128
  br i1 %129, label %130, label %377

130:                                              ; preds = %125
  %131 = load ptr, ptr %18, align 8
  %132 = load i32, ptr %13, align 4
  %133 = mul nsw i32 2, %132
  %134 = sext i32 %133 to i64
  %135 = getelementptr inbounds i8, ptr %131, i64 %134
  %136 = call zeroext i16 @ttUSHORT(ptr noundef %135) #5
  store i16 %136, ptr %19, align 2
  %137 = load ptr, ptr %15, align 8
  %138 = load i16, ptr %19, align 2
  %139 = zext i16 %138 to i32
  %140 = sext i32 %139 to i64
  %141 = getelementptr inbounds i8, ptr %137, i64 %140
  store ptr %141, ptr %20, align 8
  %142 = load i16, ptr %16, align 2
  %143 = zext i16 %142 to i32
  %144 = icmp eq i32 %143, 9
  br i1 %144, label %145, label %167

145:                                              ; preds = %130
  %146 = load ptr, ptr %20, align 8
  %147 = getelementptr inbounds i8, ptr %146, i64 0
  %148 = call zeroext i16 @ttUSHORT(ptr noundef %147) #5
  %149 = zext i16 %148 to i32
  %150 = icmp ne i32 %149, 1
  br i1 %150, label %151, label %152

151:                                              ; preds = %145
  br label %374

152:                                              ; preds = %145
  %153 = load ptr, ptr %20, align 8
  %154 = getelementptr inbounds i8, ptr %153, i64 2
  %155 = call zeroext i16 @ttUSHORT(ptr noundef %154) #5
  %156 = zext i16 %155 to i32
  %157 = icmp ne i32 %156, 2
  br i1 %157, label %158, label %159

158:                                              ; preds = %152
  br label %374

159:                                              ; preds = %152
  %160 = load ptr, ptr %20, align 8
  %161 = getelementptr inbounds i8, ptr %160, i64 4
  %162 = call i32 @ttULONG(ptr noundef %161) #5
  store i32 %162, ptr %24, align 4
  %163 = load i32, ptr %24, align 4
  %164 = load ptr, ptr %20, align 8
  %165 = zext i32 %163 to i64
  %166 = getelementptr inbounds i8, ptr %164, i64 %165
  store ptr %166, ptr %20, align 8
  br label %167

167:                                              ; preds = %159, %130
  %168 = load ptr, ptr %20, align 8
  %169 = call zeroext i16 @ttUSHORT(ptr noundef %168) #5
  store i16 %169, ptr %21, align 2
  %170 = load ptr, ptr %20, align 8
  %171 = getelementptr inbounds i8, ptr %170, i64 2
  %172 = call zeroext i16 @ttUSHORT(ptr noundef %171) #5
  store i16 %172, ptr %22, align 2
  %173 = load ptr, ptr %20, align 8
  %174 = load i16, ptr %22, align 2
  %175 = zext i16 %174 to i32
  %176 = sext i32 %175 to i64
  %177 = getelementptr inbounds i8, ptr %173, i64 %176
  %178 = load i32, ptr %6, align 4
  %179 = call i32 @stbtt__GetCoverageIndex(ptr noundef %177, i32 noundef %178) #5
  store i32 %179, ptr %23, align 4
  %180 = load i32, ptr %23, align 4
  %181 = icmp eq i32 %180, -1
  br i1 %181, label %182, label %183

182:                                              ; preds = %167
  br label %374

183:                                              ; preds = %167
  %184 = load i16, ptr %21, align 2
  %185 = zext i16 %184 to i32
  switch i32 %185, label %372 [
    i32 1, label %186
    i32 2, label %283
  ]

186:                                              ; preds = %183
  %187 = load ptr, ptr %20, align 8
  %188 = getelementptr inbounds i8, ptr %187, i64 4
  %189 = call zeroext i16 @ttUSHORT(ptr noundef %188) #5
  store i16 %189, ptr %30, align 2
  %190 = load ptr, ptr %20, align 8
  %191 = getelementptr inbounds i8, ptr %190, i64 6
  %192 = call zeroext i16 @ttUSHORT(ptr noundef %191) #5
  store i16 %192, ptr %31, align 2
  %193 = load i16, ptr %30, align 2
  %194 = zext i16 %193 to i32
  %195 = icmp eq i32 %194, 4
  br i1 %195, label %200, label %196

196:                                              ; preds = %186
  %197 = load i16, ptr %30, align 2
  %198 = zext i16 %197 to i32
  %199 = icmp eq i32 %198, 68
  br i1 %199, label %200, label %281

200:                                              ; preds = %196, %186
  %201 = load i16, ptr %31, align 2
  %202 = zext i16 %201 to i32
  %203 = icmp eq i32 %202, 0
  br i1 %203, label %204, label %281

204:                                              ; preds = %200
  %205 = load i16, ptr %30, align 2
  %206 = zext i16 %205 to i32
  %207 = icmp eq i32 %206, 68
  %208 = zext i1 %207 to i64
  %209 = select i1 %207, i32 4, i32 2
  store i32 %209, ptr %32, align 4
  %210 = load ptr, ptr %20, align 8
  %211 = getelementptr inbounds i8, ptr %210, i64 8
  %212 = call zeroext i16 @ttUSHORT(ptr noundef %211) #5
  store i16 %212, ptr %33, align 2
  %213 = load ptr, ptr %20, align 8
  %214 = getelementptr inbounds i8, ptr %213, i64 10
  %215 = load i32, ptr %23, align 4
  %216 = mul nsw i32 2, %215
  %217 = sext i32 %216 to i64
  %218 = getelementptr inbounds i8, ptr %214, i64 %217
  %219 = call zeroext i16 @ttUSHORT(ptr noundef %218) #5
  store i16 %219, ptr %34, align 2
  %220 = load ptr, ptr %20, align 8
  %221 = load i16, ptr %34, align 2
  %222 = zext i16 %221 to i32
  %223 = sext i32 %222 to i64
  %224 = getelementptr inbounds i8, ptr %220, i64 %223
  store ptr %224, ptr %35, align 8
  %225 = load ptr, ptr %35, align 8
  %226 = call zeroext i16 @ttUSHORT(ptr noundef %225) #5
  store i16 %226, ptr %36, align 2
  %227 = load ptr, ptr %35, align 8
  %228 = getelementptr inbounds i8, ptr %227, i64 2
  store ptr %228, ptr %37, align 8
  %229 = load i32, ptr %23, align 4
  %230 = load i16, ptr %33, align 2
  %231 = zext i16 %230 to i32
  %232 = icmp sge i32 %229, %231
  br i1 %232, label %233, label %234

233:                                              ; preds = %204
  store i32 0, ptr %4, align 4
  br label %382

234:                                              ; preds = %204
  %235 = load i32, ptr %7, align 4
  store i32 %235, ptr %29, align 4
  %236 = load i16, ptr %36, align 2
  %237 = zext i16 %236 to i32
  %238 = sub nsw i32 %237, 1
  store i32 %238, ptr %26, align 4
  store i32 0, ptr %25, align 4
  br label %239

239:                                              ; preds = %279, %234
  %240 = load i32, ptr %25, align 4
  %241 = load i32, ptr %26, align 4
  %242 = icmp sle i32 %240, %241
  br i1 %242, label %243, label %280

243:                                              ; preds = %239
  %244 = load i32, ptr %25, align 4
  %245 = load i32, ptr %26, align 4
  %246 = add nsw i32 %244, %245
  %247 = ashr i32 %246, 1
  store i32 %247, ptr %27, align 4
  %248 = load ptr, ptr %37, align 8
  %249 = load i32, ptr %32, align 4
  %250 = add nsw i32 2, %249
  %251 = load i32, ptr %27, align 4
  %252 = mul nsw i32 %250, %251
  %253 = sext i32 %252 to i64
  %254 = getelementptr inbounds i8, ptr %248, i64 %253
  store ptr %254, ptr %39, align 8
  %255 = load ptr, ptr %39, align 8
  %256 = call zeroext i16 @ttUSHORT(ptr noundef %255) #5
  store i16 %256, ptr %38, align 2
  %257 = load i16, ptr %38, align 2
  %258 = zext i16 %257 to i32
  store i32 %258, ptr %28, align 4
  %259 = load i32, ptr %29, align 4
  %260 = load i32, ptr %28, align 4
  %261 = icmp slt i32 %259, %260
  br i1 %261, label %262, label %265

262:                                              ; preds = %243
  %263 = load i32, ptr %27, align 4
  %264 = sub nsw i32 %263, 1
  store i32 %264, ptr %26, align 4
  br label %279

265:                                              ; preds = %243
  %266 = load i32, ptr %29, align 4
  %267 = load i32, ptr %28, align 4
  %268 = icmp sgt i32 %266, %267
  br i1 %268, label %269, label %272

269:                                              ; preds = %265
  %270 = load i32, ptr %27, align 4
  %271 = add nsw i32 %270, 1
  store i32 %271, ptr %25, align 4
  br label %278

272:                                              ; preds = %265
  %273 = load ptr, ptr %39, align 8
  %274 = getelementptr inbounds i8, ptr %273, i64 2
  %275 = call signext i16 @ttSHORT(ptr noundef %274) #5
  store i16 %275, ptr %40, align 2
  %276 = load i16, ptr %40, align 2
  %277 = sext i16 %276 to i32
  store i32 %277, ptr %4, align 4
  br label %382

278:                                              ; preds = %269
  br label %279

279:                                              ; preds = %278, %262
  br label %239, !llvm.loop !15

280:                                              ; preds = %239
  br label %282

281:                                              ; preds = %200, %196
  store i32 0, ptr %4, align 4
  br label %382

282:                                              ; preds = %280
  br label %373

283:                                              ; preds = %183
  %284 = load ptr, ptr %20, align 8
  %285 = getelementptr inbounds i8, ptr %284, i64 4
  %286 = call zeroext i16 @ttUSHORT(ptr noundef %285) #5
  store i16 %286, ptr %41, align 2
  %287 = load ptr, ptr %20, align 8
  %288 = getelementptr inbounds i8, ptr %287, i64 6
  %289 = call zeroext i16 @ttUSHORT(ptr noundef %288) #5
  store i16 %289, ptr %42, align 2
  %290 = load i16, ptr %41, align 2
  %291 = zext i16 %290 to i32
  %292 = icmp eq i32 %291, 4
  br i1 %292, label %297, label %293

293:                                              ; preds = %283
  %294 = load i16, ptr %41, align 2
  %295 = zext i16 %294 to i32
  %296 = icmp eq i32 %295, 68
  br i1 %296, label %297, label %371

297:                                              ; preds = %293, %283
  %298 = load i16, ptr %42, align 2
  %299 = zext i16 %298 to i32
  %300 = icmp eq i32 %299, 0
  br i1 %300, label %301, label %371

301:                                              ; preds = %297
  %302 = load ptr, ptr %20, align 8
  %303 = getelementptr inbounds i8, ptr %302, i64 8
  %304 = call zeroext i16 @ttUSHORT(ptr noundef %303) #5
  store i16 %304, ptr %43, align 2
  %305 = load ptr, ptr %20, align 8
  %306 = getelementptr inbounds i8, ptr %305, i64 10
  %307 = call zeroext i16 @ttUSHORT(ptr noundef %306) #5
  store i16 %307, ptr %44, align 2
  %308 = load ptr, ptr %20, align 8
  %309 = load i16, ptr %43, align 2
  %310 = zext i16 %309 to i32
  %311 = sext i32 %310 to i64
  %312 = getelementptr inbounds i8, ptr %308, i64 %311
  %313 = load i32, ptr %6, align 4
  %314 = call i32 @stbtt__GetGlyphClass(ptr noundef %312, i32 noundef %313) #5
  store i32 %314, ptr %45, align 4
  %315 = load ptr, ptr %20, align 8
  %316 = load i16, ptr %44, align 2
  %317 = zext i16 %316 to i32
  %318 = sext i32 %317 to i64
  %319 = getelementptr inbounds i8, ptr %315, i64 %318
  %320 = load i32, ptr %7, align 4
  %321 = call i32 @stbtt__GetGlyphClass(ptr noundef %319, i32 noundef %320) #5
  store i32 %321, ptr %46, align 4
  %322 = load ptr, ptr %20, align 8
  %323 = getelementptr inbounds i8, ptr %322, i64 12
  %324 = call zeroext i16 @ttUSHORT(ptr noundef %323) #5
  store i16 %324, ptr %47, align 2
  %325 = load ptr, ptr %20, align 8
  %326 = getelementptr inbounds i8, ptr %325, i64 14
  %327 = call zeroext i16 @ttUSHORT(ptr noundef %326) #5
  store i16 %327, ptr %48, align 2
  %328 = load i32, ptr %45, align 4
  %329 = icmp slt i32 %328, 0
  br i1 %329, label %335, label %330

330:                                              ; preds = %301
  %331 = load i32, ptr %45, align 4
  %332 = load i16, ptr %47, align 2
  %333 = zext i16 %332 to i32
  %334 = icmp sge i32 %331, %333
  br i1 %334, label %335, label %336

335:                                              ; preds = %330, %301
  store i32 0, ptr %4, align 4
  br label %382

336:                                              ; preds = %330
  %337 = load i32, ptr %46, align 4
  %338 = icmp slt i32 %337, 0
  br i1 %338, label %344, label %339

339:                                              ; preds = %336
  %340 = load i32, ptr %46, align 4
  %341 = load i16, ptr %48, align 2
  %342 = zext i16 %341 to i32
  %343 = icmp sge i32 %340, %342
  br i1 %343, label %344, label %345

344:                                              ; preds = %339, %336
  store i32 0, ptr %4, align 4
  br label %382

345:                                              ; preds = %339
  %346 = load i16, ptr %41, align 2
  %347 = zext i16 %346 to i32
  %348 = icmp eq i32 %347, 68
  %349 = zext i1 %348 to i64
  %350 = select i1 %348, i32 4, i32 2
  store i32 %350, ptr %52, align 4
  %351 = load ptr, ptr %20, align 8
  %352 = getelementptr inbounds i8, ptr %351, i64 16
  store ptr %352, ptr %49, align 8
  %353 = load ptr, ptr %49, align 8
  %354 = load i32, ptr %52, align 4
  %355 = load i32, ptr %45, align 4
  %356 = load i16, ptr %48, align 2
  %357 = zext i16 %356 to i32
  %358 = mul nsw i32 %355, %357
  %359 = mul nsw i32 %354, %358
  %360 = sext i32 %359 to i64
  %361 = getelementptr inbounds i8, ptr %353, i64 %360
  store ptr %361, ptr %50, align 8
  %362 = load ptr, ptr %50, align 8
  %363 = load i32, ptr %52, align 4
  %364 = load i32, ptr %46, align 4
  %365 = mul nsw i32 %363, %364
  %366 = sext i32 %365 to i64
  %367 = getelementptr inbounds i8, ptr %362, i64 %366
  %368 = call signext i16 @ttSHORT(ptr noundef %367) #5
  store i16 %368, ptr %51, align 2
  %369 = load i16, ptr %51, align 2
  %370 = sext i16 %369 to i32
  store i32 %370, ptr %4, align 4
  br label %382

371:                                              ; preds = %297, %293
  store i32 0, ptr %4, align 4
  br label %382

372:                                              ; preds = %183
  store i32 0, ptr %4, align 4
  br label %382

373:                                              ; preds = %282
  br label %374

374:                                              ; preds = %373, %182, %158, %151
  %375 = load i32, ptr %13, align 4
  %376 = add nsw i32 %375, 1
  store i32 %376, ptr %13, align 4
  br label %125, !llvm.loop !16

377:                                              ; preds = %125
  br label %378

378:                                              ; preds = %377, %123
  %379 = load i32, ptr %12, align 4
  %380 = add nsw i32 %379, 1
  store i32 %380, ptr %12, align 4
  br label %91, !llvm.loop !17

381:                                              ; preds = %91
  store i32 0, ptr %4, align 4
  br label %382

382:                                              ; preds = %381, %372, %371, %345, %344, %335, %281, %272, %233, %79, %72, %57
  %383 = load i32, ptr %4, align 4
  ret i32 %383
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetGlyphKernInfoAdvance(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %14, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %17, i32 0, i32 11
  %19 = load i32, ptr %18, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds i8, ptr %16, i64 %20
  store ptr %21, ptr %8, align 8
  %22 = load ptr, ptr %5, align 8
  %23 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %22, i32 0, i32 11
  %24 = load i32, ptr %23, align 4
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %27, label %26

26:                                               ; preds = %3
  store i32 0, ptr %4, align 4
  br label %92

27:                                               ; preds = %3
  %28 = load ptr, ptr %8, align 8
  %29 = getelementptr inbounds i8, ptr %28, i64 2
  %30 = call zeroext i16 @ttUSHORT(ptr noundef %29) #5
  %31 = zext i16 %30 to i32
  %32 = icmp slt i32 %31, 1
  br i1 %32, label %33, label %34

33:                                               ; preds = %27
  store i32 0, ptr %4, align 4
  br label %92

34:                                               ; preds = %27
  %35 = load ptr, ptr %8, align 8
  %36 = getelementptr inbounds i8, ptr %35, i64 8
  %37 = call zeroext i16 @ttUSHORT(ptr noundef %36) #5
  %38 = zext i16 %37 to i32
  %39 = icmp ne i32 %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %34
  store i32 0, ptr %4, align 4
  br label %92

41:                                               ; preds = %34
  store i32 0, ptr %11, align 4
  %42 = load ptr, ptr %8, align 8
  %43 = getelementptr inbounds i8, ptr %42, i64 10
  %44 = call zeroext i16 @ttUSHORT(ptr noundef %43) #5
  %45 = zext i16 %44 to i32
  %46 = sub nsw i32 %45, 1
  store i32 %46, ptr %12, align 4
  %47 = load i32, ptr %6, align 4
  %48 = shl i32 %47, 16
  %49 = load i32, ptr %7, align 4
  %50 = or i32 %48, %49
  store i32 %50, ptr %9, align 4
  br label %51

51:                                               ; preds = %90, %41
  %52 = load i32, ptr %11, align 4
  %53 = load i32, ptr %12, align 4
  %54 = icmp sle i32 %52, %53
  br i1 %54, label %55, label %91

55:                                               ; preds = %51
  %56 = load i32, ptr %11, align 4
  %57 = load i32, ptr %12, align 4
  %58 = add nsw i32 %56, %57
  %59 = ashr i32 %58, 1
  store i32 %59, ptr %13, align 4
  %60 = load ptr, ptr %8, align 8
  %61 = getelementptr inbounds i8, ptr %60, i64 18
  %62 = load i32, ptr %13, align 4
  %63 = mul nsw i32 %62, 6
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds i8, ptr %61, i64 %64
  %66 = call i32 @ttULONG(ptr noundef %65) #5
  store i32 %66, ptr %10, align 4
  %67 = load i32, ptr %9, align 4
  %68 = load i32, ptr %10, align 4
  %69 = icmp ult i32 %67, %68
  br i1 %69, label %70, label %73

70:                                               ; preds = %55
  %71 = load i32, ptr %13, align 4
  %72 = sub nsw i32 %71, 1
  store i32 %72, ptr %12, align 4
  br label %90

73:                                               ; preds = %55
  %74 = load i32, ptr %9, align 4
  %75 = load i32, ptr %10, align 4
  %76 = icmp ugt i32 %74, %75
  br i1 %76, label %77, label %80

77:                                               ; preds = %73
  %78 = load i32, ptr %13, align 4
  %79 = add nsw i32 %78, 1
  store i32 %79, ptr %11, align 4
  br label %89

80:                                               ; preds = %73
  %81 = load ptr, ptr %8, align 8
  %82 = getelementptr inbounds i8, ptr %81, i64 22
  %83 = load i32, ptr %13, align 4
  %84 = mul nsw i32 %83, 6
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds i8, ptr %82, i64 %85
  %87 = call signext i16 @ttSHORT(ptr noundef %86) #5
  %88 = sext i16 %87 to i32
  store i32 %88, ptr %4, align 4
  br label %92

89:                                               ; preds = %77
  br label %90

90:                                               ; preds = %89, %70
  br label %51, !llvm.loop !18

91:                                               ; preds = %51
  store i32 0, ptr %4, align 4
  br label %92

92:                                               ; preds = %91, %80, %40, %33, %26
  %93 = load i32, ptr %4, align 4
  ret i32 %93
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetCodepointKernAdvance(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %8, i32 0, i32 11
  %10 = load i32, ptr %9, align 4
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %18, label %12

12:                                               ; preds = %3
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %13, i32 0, i32 12
  %15 = load i32, ptr %14, align 8
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %18, label %17

17:                                               ; preds = %12
  store i32 0, ptr %4, align 4
  br label %27

18:                                               ; preds = %12, %3
  %19 = load ptr, ptr %5, align 8
  %20 = load ptr, ptr %5, align 8
  %21 = load i32, ptr %6, align 4
  %22 = call i32 @stbtt_FindGlyphIndex(ptr noundef %20, i32 noundef %21) #5
  %23 = load ptr, ptr %5, align 8
  %24 = load i32, ptr %7, align 4
  %25 = call i32 @stbtt_FindGlyphIndex(ptr noundef %23, i32 noundef %24) #5
  %26 = call i32 @stbtt_GetGlyphKernAdvance(ptr noundef %19, i32 noundef %22, i32 noundef %25) #5
  store i32 %26, ptr %4, align 4
  br label %27

27:                                               ; preds = %18, %17
  %28 = load i32, ptr %4, align 4
  ret i32 %28
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetCodepointHMetrics(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load i32, ptr %6, align 4
  %12 = call i32 @stbtt_FindGlyphIndex(ptr noundef %10, i32 noundef %11) #5
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  call void @stbtt_GetGlyphHMetrics(ptr noundef %9, i32 noundef %12, ptr noundef %13, ptr noundef %14) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetCodepointVMetrics(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load i32, ptr %6, align 4
  %12 = call i32 @stbtt_FindGlyphIndex(ptr noundef %10, i32 noundef %11) #5
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  call void @stbtt_GetGlyphVMetrics(ptr noundef %9, i32 noundef %12, ptr noundef %13, ptr noundef %14) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetFontVMetrics(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = icmp ne ptr %9, null
  br i1 %10, label %11, label %24

11:                                               ; preds = %4
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %12, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %15, i32 0, i32 7
  %17 = load i32, ptr %16, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds i8, ptr %14, i64 %18
  %20 = getelementptr inbounds i8, ptr %19, i64 4
  %21 = call signext i16 @ttSHORT(ptr noundef %20) #5
  %22 = sext i16 %21 to i32
  %23 = load ptr, ptr %6, align 8
  store i32 %22, ptr %23, align 4
  br label %24

24:                                               ; preds = %11, %4
  %25 = load ptr, ptr %7, align 8
  %26 = icmp ne ptr %25, null
  br i1 %26, label %27, label %40

27:                                               ; preds = %24
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %28, i32 0, i32 1
  %30 = load ptr, ptr %29, align 8
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %31, i32 0, i32 7
  %33 = load i32, ptr %32, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds i8, ptr %30, i64 %34
  %36 = getelementptr inbounds i8, ptr %35, i64 6
  %37 = call signext i16 @ttSHORT(ptr noundef %36) #5
  %38 = sext i16 %37 to i32
  %39 = load ptr, ptr %7, align 8
  store i32 %38, ptr %39, align 4
  br label %40

40:                                               ; preds = %27, %24
  %41 = load ptr, ptr %8, align 8
  %42 = icmp ne ptr %41, null
  br i1 %42, label %43, label %56

43:                                               ; preds = %40
  %44 = load ptr, ptr %5, align 8
  %45 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %44, i32 0, i32 1
  %46 = load ptr, ptr %45, align 8
  %47 = load ptr, ptr %5, align 8
  %48 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %47, i32 0, i32 7
  %49 = load i32, ptr %48, align 4
  %50 = sext i32 %49 to i64
  %51 = getelementptr inbounds i8, ptr %46, i64 %50
  %52 = getelementptr inbounds i8, ptr %51, i64 8
  %53 = call signext i16 @ttSHORT(ptr noundef %52) #5
  %54 = sext i16 %53 to i32
  %55 = load ptr, ptr %8, align 8
  store i32 %54, ptr %55, align 4
  br label %56

56:                                               ; preds = %43, %40
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetFontHMetrics(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = icmp ne ptr %9, null
  br i1 %10, label %11, label %24

11:                                               ; preds = %4
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %12, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  %15 = load ptr, ptr %5, align 8
  %16 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %15, i32 0, i32 9
  %17 = load i32, ptr %16, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds i8, ptr %14, i64 %18
  %20 = getelementptr inbounds i8, ptr %19, i64 4
  %21 = call signext i16 @ttSHORT(ptr noundef %20) #5
  %22 = sext i16 %21 to i32
  %23 = load ptr, ptr %6, align 8
  store i32 %22, ptr %23, align 4
  br label %24

24:                                               ; preds = %11, %4
  %25 = load ptr, ptr %7, align 8
  %26 = icmp ne ptr %25, null
  br i1 %26, label %27, label %40

27:                                               ; preds = %24
  %28 = load ptr, ptr %5, align 8
  %29 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %28, i32 0, i32 1
  %30 = load ptr, ptr %29, align 8
  %31 = load ptr, ptr %5, align 8
  %32 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %31, i32 0, i32 9
  %33 = load i32, ptr %32, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds i8, ptr %30, i64 %34
  %36 = getelementptr inbounds i8, ptr %35, i64 6
  %37 = call signext i16 @ttSHORT(ptr noundef %36) #5
  %38 = sext i16 %37 to i32
  %39 = load ptr, ptr %7, align 8
  store i32 %38, ptr %39, align 4
  br label %40

40:                                               ; preds = %27, %24
  %41 = load ptr, ptr %8, align 8
  %42 = icmp ne ptr %41, null
  br i1 %42, label %43, label %56

43:                                               ; preds = %40
  %44 = load ptr, ptr %5, align 8
  %45 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %44, i32 0, i32 1
  %46 = load ptr, ptr %45, align 8
  %47 = load ptr, ptr %5, align 8
  %48 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %47, i32 0, i32 9
  %49 = load i32, ptr %48, align 4
  %50 = sext i32 %49 to i64
  %51 = getelementptr inbounds i8, ptr %46, i64 %50
  %52 = getelementptr inbounds i8, ptr %51, i64 8
  %53 = call signext i16 @ttSHORT(ptr noundef %52) #5
  %54 = sext i16 %53 to i32
  %55 = load ptr, ptr %8, align 8
  store i32 %54, ptr %55, align 4
  br label %56

56:                                               ; preds = %43, %40
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetFontVMetricsOS2(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = load ptr, ptr %6, align 8
  %15 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %14, i32 0, i32 2
  %16 = load i32, ptr %15, align 8
  %17 = call i32 @stbtt__find_table(ptr noundef %13, i32 noundef %16, ptr noundef @.str) #5
  store i32 %17, ptr %10, align 4
  %18 = load i32, ptr %10, align 4
  %19 = icmp ne i32 %18, 0
  br i1 %19, label %21, label %20

20:                                               ; preds = %4
  store i32 0, ptr %5, align 4
  br label %64

21:                                               ; preds = %4
  %22 = load ptr, ptr %7, align 8
  %23 = icmp ne ptr %22, null
  br i1 %23, label %24, label %35

24:                                               ; preds = %21
  %25 = load ptr, ptr %6, align 8
  %26 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %25, i32 0, i32 1
  %27 = load ptr, ptr %26, align 8
  %28 = load i32, ptr %10, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds i8, ptr %27, i64 %29
  %31 = getelementptr inbounds i8, ptr %30, i64 68
  %32 = call signext i16 @ttSHORT(ptr noundef %31) #5
  %33 = sext i16 %32 to i32
  %34 = load ptr, ptr %7, align 8
  store i32 %33, ptr %34, align 4
  br label %35

35:                                               ; preds = %24, %21
  %36 = load ptr, ptr %8, align 8
  %37 = icmp ne ptr %36, null
  br i1 %37, label %38, label %49

38:                                               ; preds = %35
  %39 = load ptr, ptr %6, align 8
  %40 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %39, i32 0, i32 1
  %41 = load ptr, ptr %40, align 8
  %42 = load i32, ptr %10, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds i8, ptr %41, i64 %43
  %45 = getelementptr inbounds i8, ptr %44, i64 70
  %46 = call signext i16 @ttSHORT(ptr noundef %45) #5
  %47 = sext i16 %46 to i32
  %48 = load ptr, ptr %8, align 8
  store i32 %47, ptr %48, align 4
  br label %49

49:                                               ; preds = %38, %35
  %50 = load ptr, ptr %9, align 8
  %51 = icmp ne ptr %50, null
  br i1 %51, label %52, label %63

52:                                               ; preds = %49
  %53 = load ptr, ptr %6, align 8
  %54 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %53, i32 0, i32 1
  %55 = load ptr, ptr %54, align 8
  %56 = load i32, ptr %10, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds i8, ptr %55, i64 %57
  %59 = getelementptr inbounds i8, ptr %58, i64 72
  %60 = call signext i16 @ttSHORT(ptr noundef %59) #5
  %61 = sext i16 %60 to i32
  %62 = load ptr, ptr %9, align 8
  store i32 %61, ptr %62, align 4
  br label %63

63:                                               ; preds = %52, %49
  store i32 1, ptr %5, align 4
  br label %64

64:                                               ; preds = %63, %20
  %65 = load i32, ptr %5, align 4
  ret i32 %65
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__find_table(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  %12 = load ptr, ptr %5, align 8
  %13 = load i32, ptr %6, align 4
  %14 = zext i32 %13 to i64
  %15 = getelementptr inbounds i8, ptr %12, i64 %14
  %16 = getelementptr inbounds i8, ptr %15, i64 4
  %17 = call zeroext i16 @ttUSHORT(ptr noundef %16) #5
  %18 = zext i16 %17 to i32
  store i32 %18, ptr %8, align 4
  %19 = load i32, ptr %6, align 4
  %20 = add i32 %19, 12
  store i32 %20, ptr %9, align 4
  store i32 0, ptr %10, align 4
  br label %21

21:                                               ; preds = %93, %3
  %22 = load i32, ptr %10, align 4
  %23 = load i32, ptr %8, align 4
  %24 = icmp slt i32 %22, %23
  br i1 %24, label %25, label %96

25:                                               ; preds = %21
  %26 = load i32, ptr %9, align 4
  %27 = load i32, ptr %10, align 4
  %28 = mul nsw i32 16, %27
  %29 = add i32 %26, %28
  store i32 %29, ptr %11, align 4
  %30 = load ptr, ptr %5, align 8
  %31 = load i32, ptr %11, align 4
  %32 = zext i32 %31 to i64
  %33 = getelementptr inbounds i8, ptr %30, i64 %32
  %34 = getelementptr inbounds i8, ptr %33, i64 0
  %35 = getelementptr inbounds i8, ptr %34, i64 0
  %36 = load i8, ptr %35, align 1
  %37 = zext i8 %36 to i32
  %38 = load ptr, ptr %7, align 8
  %39 = getelementptr inbounds i8, ptr %38, i64 0
  %40 = load i8, ptr %39, align 1
  %41 = sext i8 %40 to i32
  %42 = icmp eq i32 %37, %41
  br i1 %42, label %43, label %92

43:                                               ; preds = %25
  %44 = load ptr, ptr %5, align 8
  %45 = load i32, ptr %11, align 4
  %46 = zext i32 %45 to i64
  %47 = getelementptr inbounds i8, ptr %44, i64 %46
  %48 = getelementptr inbounds i8, ptr %47, i64 0
  %49 = getelementptr inbounds i8, ptr %48, i64 1
  %50 = load i8, ptr %49, align 1
  %51 = zext i8 %50 to i32
  %52 = load ptr, ptr %7, align 8
  %53 = getelementptr inbounds i8, ptr %52, i64 1
  %54 = load i8, ptr %53, align 1
  %55 = sext i8 %54 to i32
  %56 = icmp eq i32 %51, %55
  br i1 %56, label %57, label %92

57:                                               ; preds = %43
  %58 = load ptr, ptr %5, align 8
  %59 = load i32, ptr %11, align 4
  %60 = zext i32 %59 to i64
  %61 = getelementptr inbounds i8, ptr %58, i64 %60
  %62 = getelementptr inbounds i8, ptr %61, i64 0
  %63 = getelementptr inbounds i8, ptr %62, i64 2
  %64 = load i8, ptr %63, align 1
  %65 = zext i8 %64 to i32
  %66 = load ptr, ptr %7, align 8
  %67 = getelementptr inbounds i8, ptr %66, i64 2
  %68 = load i8, ptr %67, align 1
  %69 = sext i8 %68 to i32
  %70 = icmp eq i32 %65, %69
  br i1 %70, label %71, label %92

71:                                               ; preds = %57
  %72 = load ptr, ptr %5, align 8
  %73 = load i32, ptr %11, align 4
  %74 = zext i32 %73 to i64
  %75 = getelementptr inbounds i8, ptr %72, i64 %74
  %76 = getelementptr inbounds i8, ptr %75, i64 0
  %77 = getelementptr inbounds i8, ptr %76, i64 3
  %78 = load i8, ptr %77, align 1
  %79 = zext i8 %78 to i32
  %80 = load ptr, ptr %7, align 8
  %81 = getelementptr inbounds i8, ptr %80, i64 3
  %82 = load i8, ptr %81, align 1
  %83 = sext i8 %82 to i32
  %84 = icmp eq i32 %79, %83
  br i1 %84, label %85, label %92

85:                                               ; preds = %71
  %86 = load ptr, ptr %5, align 8
  %87 = load i32, ptr %11, align 4
  %88 = zext i32 %87 to i64
  %89 = getelementptr inbounds i8, ptr %86, i64 %88
  %90 = getelementptr inbounds i8, ptr %89, i64 8
  %91 = call i32 @ttULONG(ptr noundef %90) #5
  store i32 %91, ptr %4, align 4
  br label %97

92:                                               ; preds = %71, %57, %43, %25
  br label %93

93:                                               ; preds = %92
  %94 = load i32, ptr %10, align 4
  %95 = add nsw i32 %94, 1
  store i32 %95, ptr %10, align 4
  br label %21, !llvm.loop !19

96:                                               ; preds = %21
  store i32 0, ptr %4, align 4
  br label %97

97:                                               ; preds = %96, %85
  %98 = load i32, ptr %4, align 4
  ret i32 %98
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetFontBoundingBox(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  store ptr %4, ptr %10, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = load ptr, ptr %6, align 8
  %15 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %14, i32 0, i32 5
  %16 = load i32, ptr %15, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i8, ptr %13, i64 %17
  %19 = getelementptr inbounds i8, ptr %18, i64 36
  %20 = call signext i16 @ttSHORT(ptr noundef %19) #5
  %21 = sext i16 %20 to i32
  %22 = load ptr, ptr %7, align 8
  store i32 %21, ptr %22, align 4
  %23 = load ptr, ptr %6, align 8
  %24 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %23, i32 0, i32 1
  %25 = load ptr, ptr %24, align 8
  %26 = load ptr, ptr %6, align 8
  %27 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %26, i32 0, i32 5
  %28 = load i32, ptr %27, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds i8, ptr %25, i64 %29
  %31 = getelementptr inbounds i8, ptr %30, i64 38
  %32 = call signext i16 @ttSHORT(ptr noundef %31) #5
  %33 = sext i16 %32 to i32
  %34 = load ptr, ptr %8, align 8
  store i32 %33, ptr %34, align 4
  %35 = load ptr, ptr %6, align 8
  %36 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %35, i32 0, i32 1
  %37 = load ptr, ptr %36, align 8
  %38 = load ptr, ptr %6, align 8
  %39 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %38, i32 0, i32 5
  %40 = load i32, ptr %39, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds i8, ptr %37, i64 %41
  %43 = getelementptr inbounds i8, ptr %42, i64 40
  %44 = call signext i16 @ttSHORT(ptr noundef %43) #5
  %45 = sext i16 %44 to i32
  %46 = load ptr, ptr %9, align 8
  store i32 %45, ptr %46, align 4
  %47 = load ptr, ptr %6, align 8
  %48 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %47, i32 0, i32 1
  %49 = load ptr, ptr %48, align 8
  %50 = load ptr, ptr %6, align 8
  %51 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %50, i32 0, i32 5
  %52 = load i32, ptr %51, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds i8, ptr %49, i64 %53
  %55 = getelementptr inbounds i8, ptr %54, i64 42
  %56 = call signext i16 @ttSHORT(ptr noundef %55) #5
  %57 = sext i16 %56 to i32
  %58 = load ptr, ptr %10, align 8
  store i32 %57, ptr %58, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetFontUnderlineMetrics(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %9, i32 0, i32 1
  %11 = load ptr, ptr %10, align 8
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %12, i32 0, i32 2
  %14 = load i32, ptr %13, align 8
  %15 = call i32 @stbtt__find_table(ptr noundef %11, i32 noundef %14, ptr noundef @.str.1) #5
  store i32 %15, ptr %8, align 4
  %16 = load i32, ptr %8, align 4
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %19, label %18

18:                                               ; preds = %3
  store i32 0, ptr %4, align 4
  br label %40

19:                                               ; preds = %3
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %20, i32 0, i32 1
  %22 = load ptr, ptr %21, align 8
  %23 = load i32, ptr %8, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds i8, ptr %22, i64 %24
  %26 = getelementptr inbounds i8, ptr %25, i64 8
  %27 = call signext i16 @ttSHORT(ptr noundef %26) #5
  %28 = sext i16 %27 to i32
  %29 = load ptr, ptr %6, align 8
  store i32 %28, ptr %29, align 4
  %30 = load ptr, ptr %5, align 8
  %31 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %30, i32 0, i32 1
  %32 = load ptr, ptr %31, align 8
  %33 = load i32, ptr %8, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds i8, ptr %32, i64 %34
  %36 = getelementptr inbounds i8, ptr %35, i64 10
  %37 = call signext i16 @ttSHORT(ptr noundef %36) #5
  %38 = sext i16 %37 to i32
  %39 = load ptr, ptr %7, align 8
  store i32 %38, ptr %39, align 4
  store i32 1, ptr %4, align 4
  br label %40

40:                                               ; preds = %19, %18
  %41 = load i32, ptr %4, align 4
  ret i32 %41
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stbtt_ScaleForPixelHeight(ptr noundef %0, float noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca float, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store float %1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %9, i32 0, i32 7
  %11 = load i32, ptr %10, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds i8, ptr %8, i64 %12
  %14 = getelementptr inbounds i8, ptr %13, i64 4
  %15 = call signext i16 @ttSHORT(ptr noundef %14) #5
  %16 = sext i16 %15 to i32
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %17, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %20, i32 0, i32 7
  %22 = load i32, ptr %21, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds i8, ptr %19, i64 %23
  %25 = getelementptr inbounds i8, ptr %24, i64 6
  %26 = call signext i16 @ttSHORT(ptr noundef %25) #5
  %27 = sext i16 %26 to i32
  %28 = sub nsw i32 %16, %27
  store i32 %28, ptr %5, align 4
  %29 = load float, ptr %4, align 4
  %30 = load i32, ptr %5, align 4
  %31 = sitofp i32 %30 to float
  %32 = fdiv float %29, %31
  ret float %32
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stbtt_ScaleForPixelWidth(ptr noundef %0, float noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca float, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store float %1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %9, i32 0, i32 7
  %11 = load i32, ptr %10, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds i8, ptr %8, i64 %12
  %14 = getelementptr inbounds i8, ptr %13, i64 10
  %15 = call signext i16 @ttSHORT(ptr noundef %14) #5
  %16 = sext i16 %15 to i32
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %17, i32 0, i32 1
  %19 = load ptr, ptr %18, align 8
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %20, i32 0, i32 7
  %22 = load i32, ptr %21, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds i8, ptr %19, i64 %23
  %25 = getelementptr inbounds i8, ptr %24, i64 12
  %26 = call signext i16 @ttSHORT(ptr noundef %25) #5
  %27 = sext i16 %26 to i32
  %28 = sub nsw i32 %16, %27
  store i32 %28, ptr %5, align 4
  %29 = load float, ptr %4, align 4
  %30 = load i32, ptr %5, align 4
  %31 = sitofp i32 %30 to float
  %32 = fdiv float %29, %31
  ret float %32
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local float @stbtt_ScaleForMappingEmToPixels(ptr noundef %0, float noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca float, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store float %1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %9, i32 0, i32 5
  %11 = load i32, ptr %10, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds i8, ptr %8, i64 %12
  %14 = getelementptr inbounds i8, ptr %13, i64 18
  %15 = call zeroext i16 @ttUSHORT(ptr noundef %14) #5
  %16 = zext i16 %15 to i32
  store i32 %16, ptr %5, align 4
  %17 = load float, ptr %4, align 4
  %18 = load i32, ptr %5, align 4
  %19 = sitofp i32 %18 to float
  %20 = fdiv float %17, %19
  ret float %20
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_FreeShape(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %5, i32 0, i32 0
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  call void @free(ptr noundef %8) #5
  ret void
}

declare dso_local void @free(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_FindSVGDoc(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %12, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  store ptr %14, ptr %7, align 8
  %15 = load ptr, ptr %7, align 8
  %16 = load ptr, ptr %4, align 8
  %17 = call i32 @stbtt__get_svg(ptr noundef %16) #5
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds i8, ptr %15, i64 %18
  store ptr %19, ptr %8, align 8
  %20 = load ptr, ptr %8, align 8
  %21 = call zeroext i16 @ttUSHORT(ptr noundef %20) #5
  %22 = zext i16 %21 to i32
  store i32 %22, ptr %9, align 4
  %23 = load ptr, ptr %8, align 8
  %24 = getelementptr inbounds i8, ptr %23, i64 2
  store ptr %24, ptr %10, align 8
  store i32 0, ptr %6, align 4
  br label %25

25:                                               ; preds = %50, %2
  %26 = load i32, ptr %6, align 4
  %27 = load i32, ptr %9, align 4
  %28 = icmp slt i32 %26, %27
  br i1 %28, label %29, label %53

29:                                               ; preds = %25
  %30 = load ptr, ptr %10, align 8
  %31 = load i32, ptr %6, align 4
  %32 = mul nsw i32 12, %31
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds i8, ptr %30, i64 %33
  store ptr %34, ptr %11, align 8
  %35 = load i32, ptr %5, align 4
  %36 = load ptr, ptr %11, align 8
  %37 = call zeroext i16 @ttUSHORT(ptr noundef %36) #5
  %38 = zext i16 %37 to i32
  %39 = icmp sge i32 %35, %38
  br i1 %39, label %40, label %49

40:                                               ; preds = %29
  %41 = load i32, ptr %5, align 4
  %42 = load ptr, ptr %11, align 8
  %43 = getelementptr inbounds i8, ptr %42, i64 2
  %44 = call zeroext i16 @ttUSHORT(ptr noundef %43) #5
  %45 = zext i16 %44 to i32
  %46 = icmp sle i32 %41, %45
  br i1 %46, label %47, label %49

47:                                               ; preds = %40
  %48 = load ptr, ptr %11, align 8
  store ptr %48, ptr %3, align 8
  br label %54

49:                                               ; preds = %40, %29
  br label %50

50:                                               ; preds = %49
  %51 = load i32, ptr %6, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, ptr %6, align 4
  br label %25, !llvm.loop !20

53:                                               ; preds = %25
  store ptr null, ptr %3, align 8
  br label %54

54:                                               ; preds = %53, %47
  %55 = load ptr, ptr %3, align 8
  ret ptr %55
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__get_svg(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %5, i32 0, i32 13
  %7 = load i32, ptr %6, align 4
  %8 = icmp slt i32 %7, 0
  br i1 %8, label %9, label %37

9:                                                ; preds = %1
  %10 = load ptr, ptr %2, align 8
  %11 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = load ptr, ptr %2, align 8
  %14 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %13, i32 0, i32 2
  %15 = load i32, ptr %14, align 8
  %16 = call i32 @stbtt__find_table(ptr noundef %12, i32 noundef %15, ptr noundef @.str.3) #5
  store i32 %16, ptr %3, align 4
  %17 = load i32, ptr %3, align 4
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %19, label %33

19:                                               ; preds = %9
  %20 = load ptr, ptr %2, align 8
  %21 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %20, i32 0, i32 1
  %22 = load ptr, ptr %21, align 8
  %23 = load i32, ptr %3, align 4
  %24 = zext i32 %23 to i64
  %25 = getelementptr inbounds i8, ptr %22, i64 %24
  %26 = getelementptr inbounds i8, ptr %25, i64 2
  %27 = call i32 @ttULONG(ptr noundef %26) #5
  store i32 %27, ptr %4, align 4
  %28 = load i32, ptr %3, align 4
  %29 = load i32, ptr %4, align 4
  %30 = add i32 %28, %29
  %31 = load ptr, ptr %2, align 8
  %32 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %31, i32 0, i32 13
  store i32 %30, ptr %32, align 4
  br label %36

33:                                               ; preds = %9
  %34 = load ptr, ptr %2, align 8
  %35 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %34, i32 0, i32 13
  store i32 0, ptr %35, align 4
  br label %36

36:                                               ; preds = %33, %19
  br label %37

37:                                               ; preds = %36, %1
  %38 = load ptr, ptr %2, align 8
  %39 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %38, i32 0, i32 13
  %40 = load i32, ptr %39, align 4
  ret i32 %40
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetGlyphSVG(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %10, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  store ptr %12, ptr %8, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %13, i32 0, i32 13
  %15 = load i32, ptr %14, align 4
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %3
  store i32 0, ptr %4, align 4
  br label %41

18:                                               ; preds = %3
  %19 = load ptr, ptr %5, align 8
  %20 = load i32, ptr %6, align 4
  %21 = call ptr @stbtt_FindSVGDoc(ptr noundef %19, i32 noundef %20) #5
  store ptr %21, ptr %9, align 8
  %22 = load ptr, ptr %9, align 8
  %23 = icmp ne ptr %22, null
  br i1 %23, label %24, label %40

24:                                               ; preds = %18
  %25 = load ptr, ptr %8, align 8
  %26 = load ptr, ptr %5, align 8
  %27 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %26, i32 0, i32 13
  %28 = load i32, ptr %27, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds i8, ptr %25, i64 %29
  %31 = load ptr, ptr %9, align 8
  %32 = getelementptr inbounds i8, ptr %31, i64 4
  %33 = call i32 @ttULONG(ptr noundef %32) #5
  %34 = zext i32 %33 to i64
  %35 = getelementptr inbounds i8, ptr %30, i64 %34
  %36 = load ptr, ptr %7, align 8
  store ptr %35, ptr %36, align 8
  %37 = load ptr, ptr %9, align 8
  %38 = getelementptr inbounds i8, ptr %37, i64 8
  %39 = call i32 @ttULONG(ptr noundef %38) #5
  store i32 %39, ptr %4, align 4
  br label %41

40:                                               ; preds = %18
  store i32 0, ptr %4, align 4
  br label %41

41:                                               ; preds = %40, %24, %17
  %42 = load i32, ptr %4, align 4
  ret i32 %42
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetCodepointSVG(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr %5, align 4
  %10 = call i32 @stbtt_FindGlyphIndex(ptr noundef %8, i32 noundef %9) #5
  %11 = load ptr, ptr %6, align 8
  %12 = call i32 @stbtt_GetGlyphSVG(ptr noundef %7, i32 noundef %10, ptr noundef %11) #5
  ret i32 %12
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetGlyphBitmapBoxSubpixel(ptr noundef %0, i32 noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  store ptr %0, ptr %11, align 8
  store i32 %1, ptr %12, align 4
  store float %2, ptr %13, align 4
  store float %3, ptr %14, align 4
  store float %4, ptr %15, align 4
  store float %5, ptr %16, align 4
  store ptr %6, ptr %17, align 8
  store ptr %7, ptr %18, align 8
  store ptr %8, ptr %19, align 8
  store ptr %9, ptr %20, align 8
  store i32 0, ptr %21, align 4
  store i32 0, ptr %22, align 4
  %25 = load ptr, ptr %11, align 8
  %26 = load i32, ptr %12, align 4
  %27 = call i32 @stbtt_GetGlyphBox(ptr noundef %25, i32 noundef %26, ptr noundef %21, ptr noundef %22, ptr noundef %23, ptr noundef %24) #5
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %50, label %29

29:                                               ; preds = %10
  %30 = load ptr, ptr %17, align 8
  %31 = icmp ne ptr %30, null
  br i1 %31, label %32, label %34

32:                                               ; preds = %29
  %33 = load ptr, ptr %17, align 8
  store i32 0, ptr %33, align 4
  br label %34

34:                                               ; preds = %32, %29
  %35 = load ptr, ptr %18, align 8
  %36 = icmp ne ptr %35, null
  br i1 %36, label %37, label %39

37:                                               ; preds = %34
  %38 = load ptr, ptr %18, align 8
  store i32 0, ptr %38, align 4
  br label %39

39:                                               ; preds = %37, %34
  %40 = load ptr, ptr %19, align 8
  %41 = icmp ne ptr %40, null
  br i1 %41, label %42, label %44

42:                                               ; preds = %39
  %43 = load ptr, ptr %19, align 8
  store i32 0, ptr %43, align 4
  br label %44

44:                                               ; preds = %42, %39
  %45 = load ptr, ptr %20, align 8
  %46 = icmp ne ptr %45, null
  br i1 %46, label %47, label %49

47:                                               ; preds = %44
  %48 = load ptr, ptr %20, align 8
  store i32 0, ptr %48, align 4
  br label %49

49:                                               ; preds = %47, %44
  br label %105

50:                                               ; preds = %10
  %51 = load ptr, ptr %17, align 8
  %52 = icmp ne ptr %51, null
  br i1 %52, label %53, label %63

53:                                               ; preds = %50
  %54 = load i32, ptr %21, align 4
  %55 = sitofp i32 %54 to float
  %56 = load float, ptr %13, align 4
  %57 = load float, ptr %15, align 4
  %58 = call float @llvm.fmuladd.f32(float %55, float %56, float %57)
  %59 = fpext float %58 to double
  %60 = call double @floor(double noundef %59) #5
  %61 = fptosi double %60 to i32
  %62 = load ptr, ptr %17, align 8
  store i32 %61, ptr %62, align 4
  br label %63

63:                                               ; preds = %53, %50
  %64 = load ptr, ptr %18, align 8
  %65 = icmp ne ptr %64, null
  br i1 %65, label %66, label %77

66:                                               ; preds = %63
  %67 = load i32, ptr %24, align 4
  %68 = sub nsw i32 0, %67
  %69 = sitofp i32 %68 to float
  %70 = load float, ptr %14, align 4
  %71 = load float, ptr %16, align 4
  %72 = call float @llvm.fmuladd.f32(float %69, float %70, float %71)
  %73 = fpext float %72 to double
  %74 = call double @floor(double noundef %73) #5
  %75 = fptosi double %74 to i32
  %76 = load ptr, ptr %18, align 8
  store i32 %75, ptr %76, align 4
  br label %77

77:                                               ; preds = %66, %63
  %78 = load ptr, ptr %19, align 8
  %79 = icmp ne ptr %78, null
  br i1 %79, label %80, label %90

80:                                               ; preds = %77
  %81 = load i32, ptr %23, align 4
  %82 = sitofp i32 %81 to float
  %83 = load float, ptr %13, align 4
  %84 = load float, ptr %15, align 4
  %85 = call float @llvm.fmuladd.f32(float %82, float %83, float %84)
  %86 = fpext float %85 to double
  %87 = call double @ceil(double noundef %86) #5
  %88 = fptosi double %87 to i32
  %89 = load ptr, ptr %19, align 8
  store i32 %88, ptr %89, align 4
  br label %90

90:                                               ; preds = %80, %77
  %91 = load ptr, ptr %20, align 8
  %92 = icmp ne ptr %91, null
  br i1 %92, label %93, label %104

93:                                               ; preds = %90
  %94 = load i32, ptr %22, align 4
  %95 = sub nsw i32 0, %94
  %96 = sitofp i32 %95 to float
  %97 = load float, ptr %14, align 4
  %98 = load float, ptr %16, align 4
  %99 = call float @llvm.fmuladd.f32(float %96, float %97, float %98)
  %100 = fpext float %99 to double
  %101 = call double @ceil(double noundef %100) #5
  %102 = fptosi double %101 to i32
  %103 = load ptr, ptr %20, align 8
  store i32 %102, ptr %103, align 4
  br label %104

104:                                              ; preds = %93, %90
  br label %105

105:                                              ; preds = %104, %49
  ret void
}

declare dso_local double @floor(double noundef) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #2

declare dso_local double @ceil(double noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetGlyphBitmapBox(ptr noundef %0, i32 noundef %1, float noundef %2, float noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  store ptr %0, ptr %9, align 8
  store i32 %1, ptr %10, align 4
  store float %2, ptr %11, align 4
  store float %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  store ptr %7, ptr %16, align 8
  %17 = load ptr, ptr %9, align 8
  %18 = load i32, ptr %10, align 4
  %19 = load float, ptr %11, align 4
  %20 = load float, ptr %12, align 4
  %21 = load ptr, ptr %13, align 8
  %22 = load ptr, ptr %14, align 8
  %23 = load ptr, ptr %15, align 8
  %24 = load ptr, ptr %16, align 8
  call void @stbtt_GetGlyphBitmapBoxSubpixel(ptr noundef %17, i32 noundef %18, float noundef %19, float noundef %20, float noundef 0.000000e+00, float noundef 0.000000e+00, ptr noundef %21, ptr noundef %22, ptr noundef %23, ptr noundef %24) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetCodepointBitmapBoxSubpixel(ptr noundef %0, i32 noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  store ptr %0, ptr %11, align 8
  store i32 %1, ptr %12, align 4
  store float %2, ptr %13, align 4
  store float %3, ptr %14, align 4
  store float %4, ptr %15, align 4
  store float %5, ptr %16, align 4
  store ptr %6, ptr %17, align 8
  store ptr %7, ptr %18, align 8
  store ptr %8, ptr %19, align 8
  store ptr %9, ptr %20, align 8
  %21 = load ptr, ptr %11, align 8
  %22 = load ptr, ptr %11, align 8
  %23 = load i32, ptr %12, align 4
  %24 = call i32 @stbtt_FindGlyphIndex(ptr noundef %22, i32 noundef %23) #5
  %25 = load float, ptr %13, align 4
  %26 = load float, ptr %14, align 4
  %27 = load float, ptr %15, align 4
  %28 = load float, ptr %16, align 4
  %29 = load ptr, ptr %17, align 8
  %30 = load ptr, ptr %18, align 8
  %31 = load ptr, ptr %19, align 8
  %32 = load ptr, ptr %20, align 8
  call void @stbtt_GetGlyphBitmapBoxSubpixel(ptr noundef %21, i32 noundef %24, float noundef %25, float noundef %26, float noundef %27, float noundef %28, ptr noundef %29, ptr noundef %30, ptr noundef %31, ptr noundef %32) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetCodepointBitmapBox(ptr noundef %0, i32 noundef %1, float noundef %2, float noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  store ptr %0, ptr %9, align 8
  store i32 %1, ptr %10, align 4
  store float %2, ptr %11, align 4
  store float %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  store ptr %7, ptr %16, align 8
  %17 = load ptr, ptr %9, align 8
  %18 = load i32, ptr %10, align 4
  %19 = load float, ptr %11, align 4
  %20 = load float, ptr %12, align 4
  %21 = load ptr, ptr %13, align 8
  %22 = load ptr, ptr %14, align 8
  %23 = load ptr, ptr %15, align 8
  %24 = load ptr, ptr %16, align 8
  call void @stbtt_GetCodepointBitmapBoxSubpixel(ptr noundef %17, i32 noundef %18, float noundef %19, float noundef %20, float noundef 0.000000e+00, float noundef 0.000000e+00, ptr noundef %21, ptr noundef %22, ptr noundef %23, ptr noundef %24) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_Rasterize(ptr noundef %0, float noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, ptr noundef %11) #0 {
  %13 = alloca ptr, align 8
  %14 = alloca float, align 4
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca ptr, align 8
  %25 = alloca float, align 4
  %26 = alloca i32, align 4
  %27 = alloca ptr, align 8
  %28 = alloca ptr, align 8
  store ptr %0, ptr %13, align 8
  store float %1, ptr %14, align 4
  store ptr %2, ptr %15, align 8
  store i32 %3, ptr %16, align 4
  store float %4, ptr %17, align 4
  store float %5, ptr %18, align 4
  store float %6, ptr %19, align 4
  store float %7, ptr %20, align 4
  store i32 %8, ptr %21, align 4
  store i32 %9, ptr %22, align 4
  store i32 %10, ptr %23, align 4
  store ptr %11, ptr %24, align 8
  %29 = load float, ptr %17, align 4
  %30 = load float, ptr %18, align 4
  %31 = fcmp ogt float %29, %30
  br i1 %31, label %32, label %34

32:                                               ; preds = %12
  %33 = load float, ptr %18, align 4
  br label %36

34:                                               ; preds = %12
  %35 = load float, ptr %17, align 4
  br label %36

36:                                               ; preds = %34, %32
  %37 = phi float [ %33, %32 ], [ %35, %34 ]
  store float %37, ptr %25, align 4
  store i32 0, ptr %26, align 4
  store ptr null, ptr %27, align 8
  %38 = load ptr, ptr %15, align 8
  %39 = load i32, ptr %16, align 4
  %40 = load float, ptr %14, align 4
  %41 = load float, ptr %25, align 4
  %42 = fdiv float %40, %41
  %43 = load ptr, ptr %24, align 8
  %44 = call ptr @stbtt_FlattenCurves(ptr noundef %38, i32 noundef %39, float noundef %42, ptr noundef %27, ptr noundef %26, ptr noundef %43) #5
  store ptr %44, ptr %28, align 8
  %45 = load ptr, ptr %28, align 8
  %46 = icmp ne ptr %45, null
  br i1 %46, label %47, label %64

47:                                               ; preds = %36
  %48 = load ptr, ptr %13, align 8
  %49 = load ptr, ptr %28, align 8
  %50 = load ptr, ptr %27, align 8
  %51 = load i32, ptr %26, align 4
  %52 = load float, ptr %17, align 4
  %53 = load float, ptr %18, align 4
  %54 = load float, ptr %19, align 4
  %55 = load float, ptr %20, align 4
  %56 = load i32, ptr %21, align 4
  %57 = load i32, ptr %22, align 4
  %58 = load i32, ptr %23, align 4
  %59 = load ptr, ptr %24, align 8
  call void @stbtt__rasterize(ptr noundef %48, ptr noundef %49, ptr noundef %50, i32 noundef %51, float noundef %52, float noundef %53, float noundef %54, float noundef %55, i32 noundef %56, i32 noundef %57, i32 noundef %58, ptr noundef %59) #5
  %60 = load ptr, ptr %24, align 8
  %61 = load ptr, ptr %27, align 8
  call void @free(ptr noundef %61) #5
  %62 = load ptr, ptr %24, align 8
  %63 = load ptr, ptr %28, align 8
  call void @free(ptr noundef %63) #5
  br label %64

64:                                               ; preds = %47, %36
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @stbtt_FlattenCurves(ptr noundef %0, i32 noundef %1, float noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca float, align 4
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca float, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store float %2, ptr %10, align 4
  store ptr %3, ptr %11, align 8
  store ptr %4, ptr %12, align 8
  store ptr %5, ptr %13, align 8
  store ptr null, ptr %14, align 8
  store i32 0, ptr %15, align 4
  %23 = load float, ptr %10, align 4
  %24 = load float, ptr %10, align 4
  %25 = fmul float %23, %24
  store float %25, ptr %16, align 4
  store i32 0, ptr %18, align 4
  store i32 0, ptr %19, align 4
  store i32 0, ptr %17, align 4
  br label %26

26:                                               ; preds = %43, %6
  %27 = load i32, ptr %17, align 4
  %28 = load i32, ptr %9, align 4
  %29 = icmp slt i32 %27, %28
  br i1 %29, label %30, label %46

30:                                               ; preds = %26
  %31 = load ptr, ptr %8, align 8
  %32 = load i32, ptr %17, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds %struct.stbtt_vertex, ptr %31, i64 %33
  %35 = getelementptr inbounds %struct.stbtt_vertex, ptr %34, i32 0, i32 6
  %36 = load i8, ptr %35, align 2
  %37 = zext i8 %36 to i32
  %38 = icmp eq i32 %37, 1
  br i1 %38, label %39, label %42

39:                                               ; preds = %30
  %40 = load i32, ptr %18, align 4
  %41 = add nsw i32 %40, 1
  store i32 %41, ptr %18, align 4
  br label %42

42:                                               ; preds = %39, %30
  br label %43

43:                                               ; preds = %42
  %44 = load i32, ptr %17, align 4
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %17, align 4
  br label %26, !llvm.loop !21

46:                                               ; preds = %26
  %47 = load i32, ptr %18, align 4
  %48 = load ptr, ptr %12, align 8
  store i32 %47, ptr %48, align 4
  %49 = load i32, ptr %18, align 4
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %52

51:                                               ; preds = %46
  store ptr null, ptr %7, align 8
  br label %284

52:                                               ; preds = %46
  %53 = load ptr, ptr %13, align 8
  %54 = load i32, ptr %18, align 4
  %55 = sext i32 %54 to i64
  %56 = mul i64 4, %55
  %57 = call ptr @malloc(i64 noundef %56) #5
  %58 = load ptr, ptr %11, align 8
  store ptr %57, ptr %58, align 8
  %59 = load ptr, ptr %11, align 8
  %60 = load ptr, ptr %59, align 8
  %61 = icmp eq ptr %60, null
  br i1 %61, label %62, label %64

62:                                               ; preds = %52
  %63 = load ptr, ptr %12, align 8
  store i32 0, ptr %63, align 4
  store ptr null, ptr %7, align 8
  br label %284

64:                                               ; preds = %52
  store i32 0, ptr %20, align 4
  br label %65

65:                                               ; preds = %271, %64
  %66 = load i32, ptr %20, align 4
  %67 = icmp slt i32 %66, 2
  br i1 %67, label %68, label %274

68:                                               ; preds = %65
  store float 0.000000e+00, ptr %21, align 4
  store float 0.000000e+00, ptr %22, align 4
  %69 = load i32, ptr %20, align 4
  %70 = icmp eq i32 %69, 1
  br i1 %70, label %71, label %81

71:                                               ; preds = %68
  %72 = load ptr, ptr %13, align 8
  %73 = load i32, ptr %15, align 4
  %74 = sext i32 %73 to i64
  %75 = mul i64 %74, 8
  %76 = call ptr @malloc(i64 noundef %75) #5
  store ptr %76, ptr %14, align 8
  %77 = load ptr, ptr %14, align 8
  %78 = icmp eq ptr %77, null
  br i1 %78, label %79, label %80

79:                                               ; preds = %71
  br label %276

80:                                               ; preds = %71
  br label %81

81:                                               ; preds = %80, %68
  store i32 0, ptr %15, align 4
  store i32 -1, ptr %18, align 4
  store i32 0, ptr %17, align 4
  br label %82

82:                                               ; preds = %259, %81
  %83 = load i32, ptr %17, align 4
  %84 = load i32, ptr %9, align 4
  %85 = icmp slt i32 %83, %84
  br i1 %85, label %86, label %262

86:                                               ; preds = %82
  %87 = load ptr, ptr %8, align 8
  %88 = load i32, ptr %17, align 4
  %89 = sext i32 %88 to i64
  %90 = getelementptr inbounds %struct.stbtt_vertex, ptr %87, i64 %89
  %91 = getelementptr inbounds %struct.stbtt_vertex, ptr %90, i32 0, i32 6
  %92 = load i8, ptr %91, align 2
  %93 = zext i8 %92 to i32
  switch i32 %93, label %258 [
    i32 1, label %94
    i32 2, label %129
    i32 3, label %149
    i32 4, label %197
  ]

94:                                               ; preds = %86
  %95 = load i32, ptr %18, align 4
  %96 = icmp sge i32 %95, 0
  br i1 %96, label %97, label %106

97:                                               ; preds = %94
  %98 = load i32, ptr %15, align 4
  %99 = load i32, ptr %19, align 4
  %100 = sub nsw i32 %98, %99
  %101 = load ptr, ptr %11, align 8
  %102 = load ptr, ptr %101, align 8
  %103 = load i32, ptr %18, align 4
  %104 = sext i32 %103 to i64
  %105 = getelementptr inbounds i32, ptr %102, i64 %104
  store i32 %100, ptr %105, align 4
  br label %106

106:                                              ; preds = %97, %94
  %107 = load i32, ptr %18, align 4
  %108 = add nsw i32 %107, 1
  store i32 %108, ptr %18, align 4
  %109 = load i32, ptr %15, align 4
  store i32 %109, ptr %19, align 4
  %110 = load ptr, ptr %8, align 8
  %111 = load i32, ptr %17, align 4
  %112 = sext i32 %111 to i64
  %113 = getelementptr inbounds %struct.stbtt_vertex, ptr %110, i64 %112
  %114 = getelementptr inbounds %struct.stbtt_vertex, ptr %113, i32 0, i32 0
  %115 = load i16, ptr %114, align 2
  %116 = sitofp i16 %115 to float
  store float %116, ptr %21, align 4
  %117 = load ptr, ptr %8, align 8
  %118 = load i32, ptr %17, align 4
  %119 = sext i32 %118 to i64
  %120 = getelementptr inbounds %struct.stbtt_vertex, ptr %117, i64 %119
  %121 = getelementptr inbounds %struct.stbtt_vertex, ptr %120, i32 0, i32 1
  %122 = load i16, ptr %121, align 2
  %123 = sitofp i16 %122 to float
  store float %123, ptr %22, align 4
  %124 = load ptr, ptr %14, align 8
  %125 = load i32, ptr %15, align 4
  %126 = add nsw i32 %125, 1
  store i32 %126, ptr %15, align 4
  %127 = load float, ptr %21, align 4
  %128 = load float, ptr %22, align 4
  call void @stbtt__add_point(ptr noundef %124, i32 noundef %125, float noundef %127, float noundef %128) #5
  br label %258

129:                                              ; preds = %86
  %130 = load ptr, ptr %8, align 8
  %131 = load i32, ptr %17, align 4
  %132 = sext i32 %131 to i64
  %133 = getelementptr inbounds %struct.stbtt_vertex, ptr %130, i64 %132
  %134 = getelementptr inbounds %struct.stbtt_vertex, ptr %133, i32 0, i32 0
  %135 = load i16, ptr %134, align 2
  %136 = sitofp i16 %135 to float
  store float %136, ptr %21, align 4
  %137 = load ptr, ptr %8, align 8
  %138 = load i32, ptr %17, align 4
  %139 = sext i32 %138 to i64
  %140 = getelementptr inbounds %struct.stbtt_vertex, ptr %137, i64 %139
  %141 = getelementptr inbounds %struct.stbtt_vertex, ptr %140, i32 0, i32 1
  %142 = load i16, ptr %141, align 2
  %143 = sitofp i16 %142 to float
  store float %143, ptr %22, align 4
  %144 = load ptr, ptr %14, align 8
  %145 = load i32, ptr %15, align 4
  %146 = add nsw i32 %145, 1
  store i32 %146, ptr %15, align 4
  %147 = load float, ptr %21, align 4
  %148 = load float, ptr %22, align 4
  call void @stbtt__add_point(ptr noundef %144, i32 noundef %145, float noundef %147, float noundef %148) #5
  br label %258

149:                                              ; preds = %86
  %150 = load ptr, ptr %14, align 8
  %151 = load float, ptr %21, align 4
  %152 = load float, ptr %22, align 4
  %153 = load ptr, ptr %8, align 8
  %154 = load i32, ptr %17, align 4
  %155 = sext i32 %154 to i64
  %156 = getelementptr inbounds %struct.stbtt_vertex, ptr %153, i64 %155
  %157 = getelementptr inbounds %struct.stbtt_vertex, ptr %156, i32 0, i32 2
  %158 = load i16, ptr %157, align 2
  %159 = sitofp i16 %158 to float
  %160 = load ptr, ptr %8, align 8
  %161 = load i32, ptr %17, align 4
  %162 = sext i32 %161 to i64
  %163 = getelementptr inbounds %struct.stbtt_vertex, ptr %160, i64 %162
  %164 = getelementptr inbounds %struct.stbtt_vertex, ptr %163, i32 0, i32 3
  %165 = load i16, ptr %164, align 2
  %166 = sitofp i16 %165 to float
  %167 = load ptr, ptr %8, align 8
  %168 = load i32, ptr %17, align 4
  %169 = sext i32 %168 to i64
  %170 = getelementptr inbounds %struct.stbtt_vertex, ptr %167, i64 %169
  %171 = getelementptr inbounds %struct.stbtt_vertex, ptr %170, i32 0, i32 0
  %172 = load i16, ptr %171, align 2
  %173 = sitofp i16 %172 to float
  %174 = load ptr, ptr %8, align 8
  %175 = load i32, ptr %17, align 4
  %176 = sext i32 %175 to i64
  %177 = getelementptr inbounds %struct.stbtt_vertex, ptr %174, i64 %176
  %178 = getelementptr inbounds %struct.stbtt_vertex, ptr %177, i32 0, i32 1
  %179 = load i16, ptr %178, align 2
  %180 = sitofp i16 %179 to float
  %181 = load float, ptr %16, align 4
  %182 = call i32 @stbtt__tesselate_curve(ptr noundef %150, ptr noundef %15, float noundef %151, float noundef %152, float noundef %159, float noundef %166, float noundef %173, float noundef %180, float noundef %181, i32 noundef 0) #5
  %183 = load ptr, ptr %8, align 8
  %184 = load i32, ptr %17, align 4
  %185 = sext i32 %184 to i64
  %186 = getelementptr inbounds %struct.stbtt_vertex, ptr %183, i64 %185
  %187 = getelementptr inbounds %struct.stbtt_vertex, ptr %186, i32 0, i32 0
  %188 = load i16, ptr %187, align 2
  %189 = sitofp i16 %188 to float
  store float %189, ptr %21, align 4
  %190 = load ptr, ptr %8, align 8
  %191 = load i32, ptr %17, align 4
  %192 = sext i32 %191 to i64
  %193 = getelementptr inbounds %struct.stbtt_vertex, ptr %190, i64 %192
  %194 = getelementptr inbounds %struct.stbtt_vertex, ptr %193, i32 0, i32 1
  %195 = load i16, ptr %194, align 2
  %196 = sitofp i16 %195 to float
  store float %196, ptr %22, align 4
  br label %258

197:                                              ; preds = %86
  %198 = load ptr, ptr %14, align 8
  %199 = load float, ptr %21, align 4
  %200 = load float, ptr %22, align 4
  %201 = load ptr, ptr %8, align 8
  %202 = load i32, ptr %17, align 4
  %203 = sext i32 %202 to i64
  %204 = getelementptr inbounds %struct.stbtt_vertex, ptr %201, i64 %203
  %205 = getelementptr inbounds %struct.stbtt_vertex, ptr %204, i32 0, i32 2
  %206 = load i16, ptr %205, align 2
  %207 = sitofp i16 %206 to float
  %208 = load ptr, ptr %8, align 8
  %209 = load i32, ptr %17, align 4
  %210 = sext i32 %209 to i64
  %211 = getelementptr inbounds %struct.stbtt_vertex, ptr %208, i64 %210
  %212 = getelementptr inbounds %struct.stbtt_vertex, ptr %211, i32 0, i32 3
  %213 = load i16, ptr %212, align 2
  %214 = sitofp i16 %213 to float
  %215 = load ptr, ptr %8, align 8
  %216 = load i32, ptr %17, align 4
  %217 = sext i32 %216 to i64
  %218 = getelementptr inbounds %struct.stbtt_vertex, ptr %215, i64 %217
  %219 = getelementptr inbounds %struct.stbtt_vertex, ptr %218, i32 0, i32 4
  %220 = load i16, ptr %219, align 2
  %221 = sitofp i16 %220 to float
  %222 = load ptr, ptr %8, align 8
  %223 = load i32, ptr %17, align 4
  %224 = sext i32 %223 to i64
  %225 = getelementptr inbounds %struct.stbtt_vertex, ptr %222, i64 %224
  %226 = getelementptr inbounds %struct.stbtt_vertex, ptr %225, i32 0, i32 5
  %227 = load i16, ptr %226, align 2
  %228 = sitofp i16 %227 to float
  %229 = load ptr, ptr %8, align 8
  %230 = load i32, ptr %17, align 4
  %231 = sext i32 %230 to i64
  %232 = getelementptr inbounds %struct.stbtt_vertex, ptr %229, i64 %231
  %233 = getelementptr inbounds %struct.stbtt_vertex, ptr %232, i32 0, i32 0
  %234 = load i16, ptr %233, align 2
  %235 = sitofp i16 %234 to float
  %236 = load ptr, ptr %8, align 8
  %237 = load i32, ptr %17, align 4
  %238 = sext i32 %237 to i64
  %239 = getelementptr inbounds %struct.stbtt_vertex, ptr %236, i64 %238
  %240 = getelementptr inbounds %struct.stbtt_vertex, ptr %239, i32 0, i32 1
  %241 = load i16, ptr %240, align 2
  %242 = sitofp i16 %241 to float
  %243 = load float, ptr %16, align 4
  call void @stbtt__tesselate_cubic(ptr noundef %198, ptr noundef %15, float noundef %199, float noundef %200, float noundef %207, float noundef %214, float noundef %221, float noundef %228, float noundef %235, float noundef %242, float noundef %243, i32 noundef 0) #5
  %244 = load ptr, ptr %8, align 8
  %245 = load i32, ptr %17, align 4
  %246 = sext i32 %245 to i64
  %247 = getelementptr inbounds %struct.stbtt_vertex, ptr %244, i64 %246
  %248 = getelementptr inbounds %struct.stbtt_vertex, ptr %247, i32 0, i32 0
  %249 = load i16, ptr %248, align 2
  %250 = sitofp i16 %249 to float
  store float %250, ptr %21, align 4
  %251 = load ptr, ptr %8, align 8
  %252 = load i32, ptr %17, align 4
  %253 = sext i32 %252 to i64
  %254 = getelementptr inbounds %struct.stbtt_vertex, ptr %251, i64 %253
  %255 = getelementptr inbounds %struct.stbtt_vertex, ptr %254, i32 0, i32 1
  %256 = load i16, ptr %255, align 2
  %257 = sitofp i16 %256 to float
  store float %257, ptr %22, align 4
  br label %258

258:                                              ; preds = %86, %197, %149, %129, %106
  br label %259

259:                                              ; preds = %258
  %260 = load i32, ptr %17, align 4
  %261 = add nsw i32 %260, 1
  store i32 %261, ptr %17, align 4
  br label %82, !llvm.loop !22

262:                                              ; preds = %82
  %263 = load i32, ptr %15, align 4
  %264 = load i32, ptr %19, align 4
  %265 = sub nsw i32 %263, %264
  %266 = load ptr, ptr %11, align 8
  %267 = load ptr, ptr %266, align 8
  %268 = load i32, ptr %18, align 4
  %269 = sext i32 %268 to i64
  %270 = getelementptr inbounds i32, ptr %267, i64 %269
  store i32 %265, ptr %270, align 4
  br label %271

271:                                              ; preds = %262
  %272 = load i32, ptr %20, align 4
  %273 = add nsw i32 %272, 1
  store i32 %273, ptr %20, align 4
  br label %65, !llvm.loop !23

274:                                              ; preds = %65
  %275 = load ptr, ptr %14, align 8
  store ptr %275, ptr %7, align 8
  br label %284

276:                                              ; preds = %79
  %277 = load ptr, ptr %13, align 8
  %278 = load ptr, ptr %14, align 8
  call void @free(ptr noundef %278) #5
  %279 = load ptr, ptr %13, align 8
  %280 = load ptr, ptr %11, align 8
  %281 = load ptr, ptr %280, align 8
  call void @free(ptr noundef %281) #5
  %282 = load ptr, ptr %11, align 8
  store ptr null, ptr %282, align 8
  %283 = load ptr, ptr %12, align 8
  store i32 0, ptr %283, align 4
  store ptr null, ptr %7, align 8
  br label %284

284:                                              ; preds = %276, %274, %62, %51
  %285 = load ptr, ptr %7, align 8
  ret ptr %285
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__rasterize(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, ptr noundef %11) #0 {
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca ptr, align 8
  %25 = alloca float, align 4
  %26 = alloca ptr, align 8
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca ptr, align 8
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  store ptr %0, ptr %13, align 8
  store ptr %1, ptr %14, align 8
  store ptr %2, ptr %15, align 8
  store i32 %3, ptr %16, align 4
  store float %4, ptr %17, align 4
  store float %5, ptr %18, align 4
  store float %6, ptr %19, align 4
  store float %7, ptr %20, align 4
  store i32 %8, ptr %21, align 4
  store i32 %9, ptr %22, align 4
  store i32 %10, ptr %23, align 4
  store ptr %11, ptr %24, align 8
  %36 = load i32, ptr %23, align 4
  %37 = icmp ne i32 %36, 0
  br i1 %37, label %38, label %41

38:                                               ; preds = %12
  %39 = load float, ptr %18, align 4
  %40 = fneg float %39
  br label %43

41:                                               ; preds = %12
  %42 = load float, ptr %18, align 4
  br label %43

43:                                               ; preds = %41, %38
  %44 = phi float [ %40, %38 ], [ %42, %41 ]
  store float %44, ptr %25, align 4
  store i32 1, ptr %32, align 4
  store i32 0, ptr %27, align 4
  store i32 0, ptr %28, align 4
  br label %45

45:                                               ; preds = %57, %43
  %46 = load i32, ptr %28, align 4
  %47 = load i32, ptr %16, align 4
  %48 = icmp slt i32 %46, %47
  br i1 %48, label %49, label %60

49:                                               ; preds = %45
  %50 = load ptr, ptr %15, align 8
  %51 = load i32, ptr %28, align 4
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds i32, ptr %50, i64 %52
  %54 = load i32, ptr %53, align 4
  %55 = load i32, ptr %27, align 4
  %56 = add nsw i32 %55, %54
  store i32 %56, ptr %27, align 4
  br label %57

57:                                               ; preds = %49
  %58 = load i32, ptr %28, align 4
  %59 = add nsw i32 %58, 1
  store i32 %59, ptr %28, align 4
  br label %45, !llvm.loop !24

60:                                               ; preds = %45
  %61 = load ptr, ptr %24, align 8
  %62 = load i32, ptr %27, align 4
  %63 = add nsw i32 %62, 1
  %64 = sext i32 %63 to i64
  %65 = mul i64 20, %64
  %66 = call ptr @malloc(i64 noundef %65) #5
  store ptr %66, ptr %26, align 8
  %67 = load ptr, ptr %26, align 8
  %68 = icmp eq ptr %67, null
  br i1 %68, label %69, label %70

69:                                               ; preds = %60
  br label %246

70:                                               ; preds = %60
  store i32 0, ptr %27, align 4
  store i32 0, ptr %31, align 4
  store i32 0, ptr %28, align 4
  br label %71

71:                                               ; preds = %231, %70
  %72 = load i32, ptr %28, align 4
  %73 = load i32, ptr %16, align 4
  %74 = icmp slt i32 %72, %73
  br i1 %74, label %75, label %234

75:                                               ; preds = %71
  %76 = load ptr, ptr %14, align 8
  %77 = load i32, ptr %31, align 4
  %78 = sext i32 %77 to i64
  %79 = getelementptr inbounds %struct.stbtt__point, ptr %76, i64 %78
  store ptr %79, ptr %33, align 8
  %80 = load ptr, ptr %15, align 8
  %81 = load i32, ptr %28, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds i32, ptr %80, i64 %82
  %84 = load i32, ptr %83, align 4
  %85 = load i32, ptr %31, align 4
  %86 = add nsw i32 %85, %84
  store i32 %86, ptr %31, align 4
  %87 = load ptr, ptr %15, align 8
  %88 = load i32, ptr %28, align 4
  %89 = sext i32 %88 to i64
  %90 = getelementptr inbounds i32, ptr %87, i64 %89
  %91 = load i32, ptr %90, align 4
  %92 = sub nsw i32 %91, 1
  store i32 %92, ptr %29, align 4
  store i32 0, ptr %30, align 4
  br label %93

93:                                               ; preds = %227, %75
  %94 = load i32, ptr %30, align 4
  %95 = load ptr, ptr %15, align 8
  %96 = load i32, ptr %28, align 4
  %97 = sext i32 %96 to i64
  %98 = getelementptr inbounds i32, ptr %95, i64 %97
  %99 = load i32, ptr %98, align 4
  %100 = icmp slt i32 %94, %99
  br i1 %100, label %101, label %230

101:                                              ; preds = %93
  %102 = load i32, ptr %30, align 4
  store i32 %102, ptr %34, align 4
  %103 = load i32, ptr %29, align 4
  store i32 %103, ptr %35, align 4
  %104 = load ptr, ptr %33, align 8
  %105 = load i32, ptr %29, align 4
  %106 = sext i32 %105 to i64
  %107 = getelementptr inbounds %struct.stbtt__point, ptr %104, i64 %106
  %108 = getelementptr inbounds %struct.stbtt__point, ptr %107, i32 0, i32 1
  %109 = load float, ptr %108, align 4
  %110 = load ptr, ptr %33, align 8
  %111 = load i32, ptr %30, align 4
  %112 = sext i32 %111 to i64
  %113 = getelementptr inbounds %struct.stbtt__point, ptr %110, i64 %112
  %114 = getelementptr inbounds %struct.stbtt__point, ptr %113, i32 0, i32 1
  %115 = load float, ptr %114, align 4
  %116 = fcmp oeq float %109, %115
  br i1 %116, label %117, label %118

117:                                              ; preds = %101
  br label %227

118:                                              ; preds = %101
  %119 = load ptr, ptr %26, align 8
  %120 = load i32, ptr %27, align 4
  %121 = sext i32 %120 to i64
  %122 = getelementptr inbounds %struct.stbtt__edge, ptr %119, i64 %121
  %123 = getelementptr inbounds %struct.stbtt__edge, ptr %122, i32 0, i32 4
  store i32 0, ptr %123, align 4
  %124 = load i32, ptr %23, align 4
  %125 = icmp ne i32 %124, 0
  br i1 %125, label %126, label %140

126:                                              ; preds = %118
  %127 = load ptr, ptr %33, align 8
  %128 = load i32, ptr %29, align 4
  %129 = sext i32 %128 to i64
  %130 = getelementptr inbounds %struct.stbtt__point, ptr %127, i64 %129
  %131 = getelementptr inbounds %struct.stbtt__point, ptr %130, i32 0, i32 1
  %132 = load float, ptr %131, align 4
  %133 = load ptr, ptr %33, align 8
  %134 = load i32, ptr %30, align 4
  %135 = sext i32 %134 to i64
  %136 = getelementptr inbounds %struct.stbtt__point, ptr %133, i64 %135
  %137 = getelementptr inbounds %struct.stbtt__point, ptr %136, i32 0, i32 1
  %138 = load float, ptr %137, align 4
  %139 = fcmp ogt float %132, %138
  br i1 %139, label %154, label %162

140:                                              ; preds = %118
  %141 = load ptr, ptr %33, align 8
  %142 = load i32, ptr %29, align 4
  %143 = sext i32 %142 to i64
  %144 = getelementptr inbounds %struct.stbtt__point, ptr %141, i64 %143
  %145 = getelementptr inbounds %struct.stbtt__point, ptr %144, i32 0, i32 1
  %146 = load float, ptr %145, align 4
  %147 = load ptr, ptr %33, align 8
  %148 = load i32, ptr %30, align 4
  %149 = sext i32 %148 to i64
  %150 = getelementptr inbounds %struct.stbtt__point, ptr %147, i64 %149
  %151 = getelementptr inbounds %struct.stbtt__point, ptr %150, i32 0, i32 1
  %152 = load float, ptr %151, align 4
  %153 = fcmp olt float %146, %152
  br i1 %153, label %154, label %162

154:                                              ; preds = %140, %126
  %155 = load ptr, ptr %26, align 8
  %156 = load i32, ptr %27, align 4
  %157 = sext i32 %156 to i64
  %158 = getelementptr inbounds %struct.stbtt__edge, ptr %155, i64 %157
  %159 = getelementptr inbounds %struct.stbtt__edge, ptr %158, i32 0, i32 4
  store i32 1, ptr %159, align 4
  %160 = load i32, ptr %29, align 4
  store i32 %160, ptr %34, align 4
  %161 = load i32, ptr %30, align 4
  store i32 %161, ptr %35, align 4
  br label %162

162:                                              ; preds = %154, %140, %126
  %163 = load ptr, ptr %33, align 8
  %164 = load i32, ptr %34, align 4
  %165 = sext i32 %164 to i64
  %166 = getelementptr inbounds %struct.stbtt__point, ptr %163, i64 %165
  %167 = getelementptr inbounds %struct.stbtt__point, ptr %166, i32 0, i32 0
  %168 = load float, ptr %167, align 4
  %169 = load float, ptr %17, align 4
  %170 = load float, ptr %19, align 4
  %171 = call float @llvm.fmuladd.f32(float %168, float %169, float %170)
  %172 = load ptr, ptr %26, align 8
  %173 = load i32, ptr %27, align 4
  %174 = sext i32 %173 to i64
  %175 = getelementptr inbounds %struct.stbtt__edge, ptr %172, i64 %174
  %176 = getelementptr inbounds %struct.stbtt__edge, ptr %175, i32 0, i32 0
  store float %171, ptr %176, align 4
  %177 = load ptr, ptr %33, align 8
  %178 = load i32, ptr %34, align 4
  %179 = sext i32 %178 to i64
  %180 = getelementptr inbounds %struct.stbtt__point, ptr %177, i64 %179
  %181 = getelementptr inbounds %struct.stbtt__point, ptr %180, i32 0, i32 1
  %182 = load float, ptr %181, align 4
  %183 = load float, ptr %25, align 4
  %184 = load float, ptr %20, align 4
  %185 = call float @llvm.fmuladd.f32(float %182, float %183, float %184)
  %186 = load i32, ptr %32, align 4
  %187 = sitofp i32 %186 to float
  %188 = fmul float %185, %187
  %189 = load ptr, ptr %26, align 8
  %190 = load i32, ptr %27, align 4
  %191 = sext i32 %190 to i64
  %192 = getelementptr inbounds %struct.stbtt__edge, ptr %189, i64 %191
  %193 = getelementptr inbounds %struct.stbtt__edge, ptr %192, i32 0, i32 1
  store float %188, ptr %193, align 4
  %194 = load ptr, ptr %33, align 8
  %195 = load i32, ptr %35, align 4
  %196 = sext i32 %195 to i64
  %197 = getelementptr inbounds %struct.stbtt__point, ptr %194, i64 %196
  %198 = getelementptr inbounds %struct.stbtt__point, ptr %197, i32 0, i32 0
  %199 = load float, ptr %198, align 4
  %200 = load float, ptr %17, align 4
  %201 = load float, ptr %19, align 4
  %202 = call float @llvm.fmuladd.f32(float %199, float %200, float %201)
  %203 = load ptr, ptr %26, align 8
  %204 = load i32, ptr %27, align 4
  %205 = sext i32 %204 to i64
  %206 = getelementptr inbounds %struct.stbtt__edge, ptr %203, i64 %205
  %207 = getelementptr inbounds %struct.stbtt__edge, ptr %206, i32 0, i32 2
  store float %202, ptr %207, align 4
  %208 = load ptr, ptr %33, align 8
  %209 = load i32, ptr %35, align 4
  %210 = sext i32 %209 to i64
  %211 = getelementptr inbounds %struct.stbtt__point, ptr %208, i64 %210
  %212 = getelementptr inbounds %struct.stbtt__point, ptr %211, i32 0, i32 1
  %213 = load float, ptr %212, align 4
  %214 = load float, ptr %25, align 4
  %215 = load float, ptr %20, align 4
  %216 = call float @llvm.fmuladd.f32(float %213, float %214, float %215)
  %217 = load i32, ptr %32, align 4
  %218 = sitofp i32 %217 to float
  %219 = fmul float %216, %218
  %220 = load ptr, ptr %26, align 8
  %221 = load i32, ptr %27, align 4
  %222 = sext i32 %221 to i64
  %223 = getelementptr inbounds %struct.stbtt__edge, ptr %220, i64 %222
  %224 = getelementptr inbounds %struct.stbtt__edge, ptr %223, i32 0, i32 3
  store float %219, ptr %224, align 4
  %225 = load i32, ptr %27, align 4
  %226 = add nsw i32 %225, 1
  store i32 %226, ptr %27, align 4
  br label %227

227:                                              ; preds = %162, %117
  %228 = load i32, ptr %30, align 4
  %229 = add nsw i32 %228, 1
  store i32 %229, ptr %30, align 4
  store i32 %228, ptr %29, align 4
  br label %93, !llvm.loop !25

230:                                              ; preds = %93
  br label %231

231:                                              ; preds = %230
  %232 = load i32, ptr %28, align 4
  %233 = add nsw i32 %232, 1
  store i32 %233, ptr %28, align 4
  br label %71, !llvm.loop !26

234:                                              ; preds = %71
  %235 = load ptr, ptr %26, align 8
  %236 = load i32, ptr %27, align 4
  call void @stbtt__sort_edges(ptr noundef %235, i32 noundef %236) #5
  %237 = load ptr, ptr %13, align 8
  %238 = load ptr, ptr %26, align 8
  %239 = load i32, ptr %27, align 4
  %240 = load i32, ptr %32, align 4
  %241 = load i32, ptr %21, align 4
  %242 = load i32, ptr %22, align 4
  %243 = load ptr, ptr %24, align 8
  call void @stbtt__rasterize_sorted_edges(ptr noundef %237, ptr noundef %238, i32 noundef %239, i32 noundef %240, i32 noundef %241, i32 noundef %242, ptr noundef %243) #5
  %244 = load ptr, ptr %24, align 8
  %245 = load ptr, ptr %26, align 8
  call void @free(ptr noundef %245) #5
  br label %246

246:                                              ; preds = %234, %69
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_FreeBitmap(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  call void @free(ptr noundef %6) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_GetGlyphBitmapSubpixel(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, i32 noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca %struct.stbtt__bitmap, align 8
  %27 = alloca ptr, align 8
  %28 = alloca i32, align 4
  store ptr %0, ptr %12, align 8
  store float %1, ptr %13, align 4
  store float %2, ptr %14, align 4
  store float %3, ptr %15, align 4
  store float %4, ptr %16, align 4
  store i32 %5, ptr %17, align 4
  store ptr %6, ptr %18, align 8
  store ptr %7, ptr %19, align 8
  store ptr %8, ptr %20, align 8
  store ptr %9, ptr %21, align 8
  %29 = load ptr, ptr %12, align 8
  %30 = load i32, ptr %17, align 4
  %31 = call i32 @stbtt_GetGlyphShape(ptr noundef %29, i32 noundef %30, ptr noundef %27) #5
  store i32 %31, ptr %28, align 4
  %32 = load float, ptr %13, align 4
  %33 = fcmp oeq float %32, 0.000000e+00
  br i1 %33, label %34, label %36

34:                                               ; preds = %10
  %35 = load float, ptr %14, align 4
  store float %35, ptr %13, align 4
  br label %36

36:                                               ; preds = %34, %10
  %37 = load float, ptr %14, align 4
  %38 = fcmp oeq float %37, 0.000000e+00
  br i1 %38, label %39, label %49

39:                                               ; preds = %36
  %40 = load float, ptr %13, align 4
  %41 = fcmp oeq float %40, 0.000000e+00
  br i1 %41, label %42, label %47

42:                                               ; preds = %39
  %43 = load ptr, ptr %12, align 8
  %44 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %43, i32 0, i32 0
  %45 = load ptr, ptr %44, align 8
  %46 = load ptr, ptr %27, align 8
  call void @free(ptr noundef %46) #5
  store ptr null, ptr %11, align 8
  br label %136

47:                                               ; preds = %39
  %48 = load float, ptr %13, align 4
  store float %48, ptr %14, align 4
  br label %49

49:                                               ; preds = %47, %36
  %50 = load ptr, ptr %12, align 8
  %51 = load i32, ptr %17, align 4
  %52 = load float, ptr %13, align 4
  %53 = load float, ptr %14, align 4
  %54 = load float, ptr %15, align 4
  %55 = load float, ptr %16, align 4
  call void @stbtt_GetGlyphBitmapBoxSubpixel(ptr noundef %50, i32 noundef %51, float noundef %52, float noundef %53, float noundef %54, float noundef %55, ptr noundef %22, ptr noundef %23, ptr noundef %24, ptr noundef %25) #5
  %56 = load i32, ptr %24, align 4
  %57 = load i32, ptr %22, align 4
  %58 = sub nsw i32 %56, %57
  %59 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 0
  store i32 %58, ptr %59, align 8
  %60 = load i32, ptr %25, align 4
  %61 = load i32, ptr %23, align 4
  %62 = sub nsw i32 %60, %61
  %63 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 1
  store i32 %62, ptr %63, align 4
  %64 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 3
  store ptr null, ptr %64, align 8
  %65 = load ptr, ptr %18, align 8
  %66 = icmp ne ptr %65, null
  br i1 %66, label %67, label %71

67:                                               ; preds = %49
  %68 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 0
  %69 = load i32, ptr %68, align 8
  %70 = load ptr, ptr %18, align 8
  store i32 %69, ptr %70, align 4
  br label %71

71:                                               ; preds = %67, %49
  %72 = load ptr, ptr %19, align 8
  %73 = icmp ne ptr %72, null
  br i1 %73, label %74, label %78

74:                                               ; preds = %71
  %75 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 1
  %76 = load i32, ptr %75, align 4
  %77 = load ptr, ptr %19, align 8
  store i32 %76, ptr %77, align 4
  br label %78

78:                                               ; preds = %74, %71
  %79 = load ptr, ptr %20, align 8
  %80 = icmp ne ptr %79, null
  br i1 %80, label %81, label %84

81:                                               ; preds = %78
  %82 = load i32, ptr %22, align 4
  %83 = load ptr, ptr %20, align 8
  store i32 %82, ptr %83, align 4
  br label %84

84:                                               ; preds = %81, %78
  %85 = load ptr, ptr %21, align 8
  %86 = icmp ne ptr %85, null
  br i1 %86, label %87, label %90

87:                                               ; preds = %84
  %88 = load i32, ptr %23, align 4
  %89 = load ptr, ptr %21, align 8
  store i32 %88, ptr %89, align 4
  br label %90

90:                                               ; preds = %87, %84
  %91 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 0
  %92 = load i32, ptr %91, align 8
  %93 = icmp ne i32 %92, 0
  br i1 %93, label %94, label %129

94:                                               ; preds = %90
  %95 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 1
  %96 = load i32, ptr %95, align 4
  %97 = icmp ne i32 %96, 0
  br i1 %97, label %98, label %129

98:                                               ; preds = %94
  %99 = load ptr, ptr %12, align 8
  %100 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %99, i32 0, i32 0
  %101 = load ptr, ptr %100, align 8
  %102 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 0
  %103 = load i32, ptr %102, align 8
  %104 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 1
  %105 = load i32, ptr %104, align 4
  %106 = mul nsw i32 %103, %105
  %107 = sext i32 %106 to i64
  %108 = call ptr @malloc(i64 noundef %107) #5
  %109 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 3
  store ptr %108, ptr %109, align 8
  %110 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 3
  %111 = load ptr, ptr %110, align 8
  %112 = icmp ne ptr %111, null
  br i1 %112, label %113, label %128

113:                                              ; preds = %98
  %114 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 0
  %115 = load i32, ptr %114, align 8
  %116 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 2
  store i32 %115, ptr %116, align 8
  %117 = load ptr, ptr %27, align 8
  %118 = load i32, ptr %28, align 4
  %119 = load float, ptr %13, align 4
  %120 = load float, ptr %14, align 4
  %121 = load float, ptr %15, align 4
  %122 = load float, ptr %16, align 4
  %123 = load i32, ptr %22, align 4
  %124 = load i32, ptr %23, align 4
  %125 = load ptr, ptr %12, align 8
  %126 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %125, i32 0, i32 0
  %127 = load ptr, ptr %126, align 8
  call void @stbtt_Rasterize(ptr noundef %26, float noundef 0x3FD6666660000000, ptr noundef %117, i32 noundef %118, float noundef %119, float noundef %120, float noundef %121, float noundef %122, i32 noundef %123, i32 noundef %124, i32 noundef 1, ptr noundef %127) #5
  br label %128

128:                                              ; preds = %113, %98
  br label %129

129:                                              ; preds = %128, %94, %90
  %130 = load ptr, ptr %12, align 8
  %131 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %130, i32 0, i32 0
  %132 = load ptr, ptr %131, align 8
  %133 = load ptr, ptr %27, align 8
  call void @free(ptr noundef %133) #5
  %134 = getelementptr inbounds %struct.stbtt__bitmap, ptr %26, i32 0, i32 3
  %135 = load ptr, ptr %134, align 8
  store ptr %135, ptr %11, align 8
  br label %136

136:                                              ; preds = %129, %42
  %137 = load ptr, ptr %11, align 8
  ret ptr %137
}

declare dso_local ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_GetGlyphBitmap(ptr noundef %0, float noundef %1, float noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  store ptr %0, ptr %9, align 8
  store float %1, ptr %10, align 4
  store float %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  store ptr %7, ptr %16, align 8
  %17 = load ptr, ptr %9, align 8
  %18 = load float, ptr %10, align 4
  %19 = load float, ptr %11, align 4
  %20 = load i32, ptr %12, align 4
  %21 = load ptr, ptr %13, align 8
  %22 = load ptr, ptr %14, align 8
  %23 = load ptr, ptr %15, align 8
  %24 = load ptr, ptr %16, align 8
  %25 = call ptr @stbtt_GetGlyphBitmapSubpixel(ptr noundef %17, float noundef %18, float noundef %19, float noundef 0.000000e+00, float noundef 0.000000e+00, i32 noundef %20, ptr noundef %21, ptr noundef %22, ptr noundef %23, ptr noundef %24) #5
  ret ptr %25
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_MakeGlyphBitmapSubpixel(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca ptr, align 8
  %24 = alloca i32, align 4
  %25 = alloca %struct.stbtt__bitmap, align 8
  store ptr %0, ptr %11, align 8
  store ptr %1, ptr %12, align 8
  store i32 %2, ptr %13, align 4
  store i32 %3, ptr %14, align 4
  store i32 %4, ptr %15, align 4
  store float %5, ptr %16, align 4
  store float %6, ptr %17, align 4
  store float %7, ptr %18, align 4
  store float %8, ptr %19, align 4
  store i32 %9, ptr %20, align 4
  %26 = load ptr, ptr %11, align 8
  %27 = load i32, ptr %20, align 4
  %28 = call i32 @stbtt_GetGlyphShape(ptr noundef %26, i32 noundef %27, ptr noundef %23) #5
  store i32 %28, ptr %24, align 4
  %29 = load ptr, ptr %11, align 8
  %30 = load i32, ptr %20, align 4
  %31 = load float, ptr %16, align 4
  %32 = load float, ptr %17, align 4
  %33 = load float, ptr %18, align 4
  %34 = load float, ptr %19, align 4
  call void @stbtt_GetGlyphBitmapBoxSubpixel(ptr noundef %29, i32 noundef %30, float noundef %31, float noundef %32, float noundef %33, float noundef %34, ptr noundef %21, ptr noundef %22, ptr noundef null, ptr noundef null) #5
  %35 = load ptr, ptr %12, align 8
  %36 = getelementptr inbounds %struct.stbtt__bitmap, ptr %25, i32 0, i32 3
  store ptr %35, ptr %36, align 8
  %37 = load i32, ptr %13, align 4
  %38 = getelementptr inbounds %struct.stbtt__bitmap, ptr %25, i32 0, i32 0
  store i32 %37, ptr %38, align 8
  %39 = load i32, ptr %14, align 4
  %40 = getelementptr inbounds %struct.stbtt__bitmap, ptr %25, i32 0, i32 1
  store i32 %39, ptr %40, align 4
  %41 = load i32, ptr %15, align 4
  %42 = getelementptr inbounds %struct.stbtt__bitmap, ptr %25, i32 0, i32 2
  store i32 %41, ptr %42, align 8
  %43 = getelementptr inbounds %struct.stbtt__bitmap, ptr %25, i32 0, i32 0
  %44 = load i32, ptr %43, align 8
  %45 = icmp ne i32 %44, 0
  br i1 %45, label %46, label %62

46:                                               ; preds = %10
  %47 = getelementptr inbounds %struct.stbtt__bitmap, ptr %25, i32 0, i32 1
  %48 = load i32, ptr %47, align 4
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %50, label %62

50:                                               ; preds = %46
  %51 = load ptr, ptr %23, align 8
  %52 = load i32, ptr %24, align 4
  %53 = load float, ptr %16, align 4
  %54 = load float, ptr %17, align 4
  %55 = load float, ptr %18, align 4
  %56 = load float, ptr %19, align 4
  %57 = load i32, ptr %21, align 4
  %58 = load i32, ptr %22, align 4
  %59 = load ptr, ptr %11, align 8
  %60 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %59, i32 0, i32 0
  %61 = load ptr, ptr %60, align 8
  call void @stbtt_Rasterize(ptr noundef %25, float noundef 0x3FD6666660000000, ptr noundef %51, i32 noundef %52, float noundef %53, float noundef %54, float noundef %55, float noundef %56, i32 noundef %57, i32 noundef %58, i32 noundef 1, ptr noundef %61) #5
  br label %62

62:                                               ; preds = %50, %46, %10
  %63 = load ptr, ptr %11, align 8
  %64 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %63, i32 0, i32 0
  %65 = load ptr, ptr %64, align 8
  %66 = load ptr, ptr %23, align 8
  call void @free(ptr noundef %66) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_MakeGlyphBitmap(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6, i32 noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca i32, align 4
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store i32 %4, ptr %13, align 4
  store float %5, ptr %14, align 4
  store float %6, ptr %15, align 4
  store i32 %7, ptr %16, align 4
  %17 = load ptr, ptr %9, align 8
  %18 = load ptr, ptr %10, align 8
  %19 = load i32, ptr %11, align 4
  %20 = load i32, ptr %12, align 4
  %21 = load i32, ptr %13, align 4
  %22 = load float, ptr %14, align 4
  %23 = load float, ptr %15, align 4
  %24 = load i32, ptr %16, align 4
  call void @stbtt_MakeGlyphBitmapSubpixel(ptr noundef %17, ptr noundef %18, i32 noundef %19, i32 noundef %20, i32 noundef %21, float noundef %22, float noundef %23, float noundef 0.000000e+00, float noundef 0.000000e+00, i32 noundef %24) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_GetCodepointBitmapSubpixel(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, i32 noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca i32, align 4
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  store ptr %0, ptr %11, align 8
  store float %1, ptr %12, align 4
  store float %2, ptr %13, align 4
  store float %3, ptr %14, align 4
  store float %4, ptr %15, align 4
  store i32 %5, ptr %16, align 4
  store ptr %6, ptr %17, align 8
  store ptr %7, ptr %18, align 8
  store ptr %8, ptr %19, align 8
  store ptr %9, ptr %20, align 8
  %21 = load ptr, ptr %11, align 8
  %22 = load float, ptr %12, align 4
  %23 = load float, ptr %13, align 4
  %24 = load float, ptr %14, align 4
  %25 = load float, ptr %15, align 4
  %26 = load ptr, ptr %11, align 8
  %27 = load i32, ptr %16, align 4
  %28 = call i32 @stbtt_FindGlyphIndex(ptr noundef %26, i32 noundef %27) #5
  %29 = load ptr, ptr %17, align 8
  %30 = load ptr, ptr %18, align 8
  %31 = load ptr, ptr %19, align 8
  %32 = load ptr, ptr %20, align 8
  %33 = call ptr @stbtt_GetGlyphBitmapSubpixel(ptr noundef %21, float noundef %22, float noundef %23, float noundef %24, float noundef %25, i32 noundef %28, ptr noundef %29, ptr noundef %30, ptr noundef %31, ptr noundef %32) #5
  ret ptr %33
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_MakeCodepointBitmapSubpixelPrefilter(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9, i32 noundef %10, ptr noundef %11, ptr noundef %12, i32 noundef %13) #0 {
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca ptr, align 8
  %27 = alloca ptr, align 8
  %28 = alloca i32, align 4
  store ptr %0, ptr %15, align 8
  store ptr %1, ptr %16, align 8
  store i32 %2, ptr %17, align 4
  store i32 %3, ptr %18, align 4
  store i32 %4, ptr %19, align 4
  store float %5, ptr %20, align 4
  store float %6, ptr %21, align 4
  store float %7, ptr %22, align 4
  store float %8, ptr %23, align 4
  store i32 %9, ptr %24, align 4
  store i32 %10, ptr %25, align 4
  store ptr %11, ptr %26, align 8
  store ptr %12, ptr %27, align 8
  store i32 %13, ptr %28, align 4
  %29 = load ptr, ptr %15, align 8
  %30 = load ptr, ptr %16, align 8
  %31 = load i32, ptr %17, align 4
  %32 = load i32, ptr %18, align 4
  %33 = load i32, ptr %19, align 4
  %34 = load float, ptr %20, align 4
  %35 = load float, ptr %21, align 4
  %36 = load float, ptr %22, align 4
  %37 = load float, ptr %23, align 4
  %38 = load i32, ptr %24, align 4
  %39 = load i32, ptr %25, align 4
  %40 = load ptr, ptr %26, align 8
  %41 = load ptr, ptr %27, align 8
  %42 = load ptr, ptr %15, align 8
  %43 = load i32, ptr %28, align 4
  %44 = call i32 @stbtt_FindGlyphIndex(ptr noundef %42, i32 noundef %43) #5
  call void @stbtt_MakeGlyphBitmapSubpixelPrefilter(ptr noundef %29, ptr noundef %30, i32 noundef %31, i32 noundef %32, i32 noundef %33, float noundef %34, float noundef %35, float noundef %36, float noundef %37, i32 noundef %38, i32 noundef %39, ptr noundef %40, ptr noundef %41, i32 noundef %44) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_MakeGlyphBitmapSubpixelPrefilter(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9, i32 noundef %10, ptr noundef %11, ptr noundef %12, i32 noundef %13) #0 {
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca ptr, align 8
  %27 = alloca ptr, align 8
  %28 = alloca i32, align 4
  store ptr %0, ptr %15, align 8
  store ptr %1, ptr %16, align 8
  store i32 %2, ptr %17, align 4
  store i32 %3, ptr %18, align 4
  store i32 %4, ptr %19, align 4
  store float %5, ptr %20, align 4
  store float %6, ptr %21, align 4
  store float %7, ptr %22, align 4
  store float %8, ptr %23, align 4
  store i32 %9, ptr %24, align 4
  store i32 %10, ptr %25, align 4
  store ptr %11, ptr %26, align 8
  store ptr %12, ptr %27, align 8
  store i32 %13, ptr %28, align 4
  %29 = load ptr, ptr %15, align 8
  %30 = load ptr, ptr %16, align 8
  %31 = load i32, ptr %17, align 4
  %32 = load i32, ptr %24, align 4
  %33 = sub nsw i32 %32, 1
  %34 = sub nsw i32 %31, %33
  %35 = load i32, ptr %18, align 4
  %36 = load i32, ptr %25, align 4
  %37 = sub nsw i32 %36, 1
  %38 = sub nsw i32 %35, %37
  %39 = load i32, ptr %19, align 4
  %40 = load float, ptr %20, align 4
  %41 = load float, ptr %21, align 4
  %42 = load float, ptr %22, align 4
  %43 = load float, ptr %23, align 4
  %44 = load i32, ptr %28, align 4
  call void @stbtt_MakeGlyphBitmapSubpixel(ptr noundef %29, ptr noundef %30, i32 noundef %34, i32 noundef %38, i32 noundef %39, float noundef %40, float noundef %41, float noundef %42, float noundef %43, i32 noundef %44) #5
  %45 = load i32, ptr %24, align 4
  %46 = icmp sgt i32 %45, 1
  br i1 %46, label %47, label %53

47:                                               ; preds = %14
  %48 = load ptr, ptr %16, align 8
  %49 = load i32, ptr %17, align 4
  %50 = load i32, ptr %18, align 4
  %51 = load i32, ptr %19, align 4
  %52 = load i32, ptr %24, align 4
  call void @stbtt__h_prefilter(ptr noundef %48, i32 noundef %49, i32 noundef %50, i32 noundef %51, i32 noundef %52) #5
  br label %53

53:                                               ; preds = %47, %14
  %54 = load i32, ptr %25, align 4
  %55 = icmp sgt i32 %54, 1
  br i1 %55, label %56, label %62

56:                                               ; preds = %53
  %57 = load ptr, ptr %16, align 8
  %58 = load i32, ptr %17, align 4
  %59 = load i32, ptr %18, align 4
  %60 = load i32, ptr %19, align 4
  %61 = load i32, ptr %25, align 4
  call void @stbtt__v_prefilter(ptr noundef %57, i32 noundef %58, i32 noundef %59, i32 noundef %60, i32 noundef %61) #5
  br label %62

62:                                               ; preds = %56, %53
  %63 = load i32, ptr %24, align 4
  %64 = call float @stbtt__oversample_shift(i32 noundef %63) #5
  %65 = load ptr, ptr %26, align 8
  store float %64, ptr %65, align 4
  %66 = load i32, ptr %25, align 4
  %67 = call float @stbtt__oversample_shift(i32 noundef %66) #5
  %68 = load ptr, ptr %27, align 8
  store float %67, ptr %68, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_MakeCodepointBitmapSubpixel(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca i32, align 4
  store ptr %0, ptr %11, align 8
  store ptr %1, ptr %12, align 8
  store i32 %2, ptr %13, align 4
  store i32 %3, ptr %14, align 4
  store i32 %4, ptr %15, align 4
  store float %5, ptr %16, align 4
  store float %6, ptr %17, align 4
  store float %7, ptr %18, align 4
  store float %8, ptr %19, align 4
  store i32 %9, ptr %20, align 4
  %21 = load ptr, ptr %11, align 8
  %22 = load ptr, ptr %12, align 8
  %23 = load i32, ptr %13, align 4
  %24 = load i32, ptr %14, align 4
  %25 = load i32, ptr %15, align 4
  %26 = load float, ptr %16, align 4
  %27 = load float, ptr %17, align 4
  %28 = load float, ptr %18, align 4
  %29 = load float, ptr %19, align 4
  %30 = load ptr, ptr %11, align 8
  %31 = load i32, ptr %20, align 4
  %32 = call i32 @stbtt_FindGlyphIndex(ptr noundef %30, i32 noundef %31) #5
  call void @stbtt_MakeGlyphBitmapSubpixel(ptr noundef %21, ptr noundef %22, i32 noundef %23, i32 noundef %24, i32 noundef %25, float noundef %26, float noundef %27, float noundef %28, float noundef %29, i32 noundef %32) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_GetCodepointBitmap(ptr noundef %0, float noundef %1, float noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  store ptr %0, ptr %9, align 8
  store float %1, ptr %10, align 4
  store float %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  store ptr %7, ptr %16, align 8
  %17 = load ptr, ptr %9, align 8
  %18 = load float, ptr %10, align 4
  %19 = load float, ptr %11, align 4
  %20 = load i32, ptr %12, align 4
  %21 = load ptr, ptr %13, align 8
  %22 = load ptr, ptr %14, align 8
  %23 = load ptr, ptr %15, align 8
  %24 = load ptr, ptr %16, align 8
  %25 = call ptr @stbtt_GetCodepointBitmapSubpixel(ptr noundef %17, float noundef %18, float noundef %19, float noundef 0.000000e+00, float noundef 0.000000e+00, i32 noundef %20, ptr noundef %21, ptr noundef %22, ptr noundef %23, ptr noundef %24) #5
  ret ptr %25
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_MakeCodepointBitmap(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5, float noundef %6, i32 noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca i32, align 4
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store i32 %4, ptr %13, align 4
  store float %5, ptr %14, align 4
  store float %6, ptr %15, align 4
  store i32 %7, ptr %16, align 4
  %17 = load ptr, ptr %9, align 8
  %18 = load ptr, ptr %10, align 8
  %19 = load i32, ptr %11, align 4
  %20 = load i32, ptr %12, align 4
  %21 = load i32, ptr %13, align 4
  %22 = load float, ptr %14, align 4
  %23 = load float, ptr %15, align 4
  %24 = load i32, ptr %16, align 4
  call void @stbtt_MakeCodepointBitmapSubpixel(ptr noundef %17, ptr noundef %18, i32 noundef %19, i32 noundef %20, i32 noundef %21, float noundef %22, float noundef %23, float noundef 0.000000e+00, float noundef 0.000000e+00, i32 noundef %24) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetBakedQuad(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, i32 noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca ptr, align 8
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  store ptr %0, ptr %9, align 8
  store i32 %1, ptr %10, align 4
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  store i32 %7, ptr %16, align 4
  %23 = load i32, ptr %16, align 4
  %24 = icmp ne i32 %23, 0
  %25 = zext i1 %24 to i64
  %26 = select i1 %24, float 0.000000e+00, float -5.000000e-01
  store float %26, ptr %17, align 4
  %27 = load i32, ptr %10, align 4
  %28 = sitofp i32 %27 to float
  %29 = fdiv float 1.000000e+00, %28
  store float %29, ptr %18, align 4
  %30 = load i32, ptr %11, align 4
  %31 = sitofp i32 %30 to float
  %32 = fdiv float 1.000000e+00, %31
  store float %32, ptr %19, align 4
  %33 = load ptr, ptr %9, align 8
  %34 = load i32, ptr %12, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %33, i64 %35
  store ptr %36, ptr %20, align 8
  %37 = load ptr, ptr %13, align 8
  %38 = load float, ptr %37, align 4
  %39 = load ptr, ptr %20, align 8
  %40 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %39, i32 0, i32 4
  %41 = load float, ptr %40, align 4
  %42 = fadd float %38, %41
  %43 = fadd float %42, 5.000000e-01
  %44 = fpext float %43 to double
  %45 = call double @floor(double noundef %44) #5
  %46 = fptosi double %45 to i32
  store i32 %46, ptr %21, align 4
  %47 = load ptr, ptr %14, align 8
  %48 = load float, ptr %47, align 4
  %49 = load ptr, ptr %20, align 8
  %50 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %49, i32 0, i32 5
  %51 = load float, ptr %50, align 4
  %52 = fadd float %48, %51
  %53 = fadd float %52, 5.000000e-01
  %54 = fpext float %53 to double
  %55 = call double @floor(double noundef %54) #5
  %56 = fptosi double %55 to i32
  store i32 %56, ptr %22, align 4
  %57 = load i32, ptr %21, align 4
  %58 = sitofp i32 %57 to float
  %59 = load float, ptr %17, align 4
  %60 = fadd float %58, %59
  %61 = load ptr, ptr %15, align 8
  %62 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %61, i32 0, i32 0
  store float %60, ptr %62, align 4
  %63 = load i32, ptr %22, align 4
  %64 = sitofp i32 %63 to float
  %65 = load float, ptr %17, align 4
  %66 = fadd float %64, %65
  %67 = load ptr, ptr %15, align 8
  %68 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %67, i32 0, i32 1
  store float %66, ptr %68, align 4
  %69 = load i32, ptr %21, align 4
  %70 = load ptr, ptr %20, align 8
  %71 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %70, i32 0, i32 2
  %72 = load i16, ptr %71, align 4
  %73 = zext i16 %72 to i32
  %74 = add nsw i32 %69, %73
  %75 = load ptr, ptr %20, align 8
  %76 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %75, i32 0, i32 0
  %77 = load i16, ptr %76, align 4
  %78 = zext i16 %77 to i32
  %79 = sub nsw i32 %74, %78
  %80 = sitofp i32 %79 to float
  %81 = load float, ptr %17, align 4
  %82 = fadd float %80, %81
  %83 = load ptr, ptr %15, align 8
  %84 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %83, i32 0, i32 4
  store float %82, ptr %84, align 4
  %85 = load i32, ptr %22, align 4
  %86 = load ptr, ptr %20, align 8
  %87 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %86, i32 0, i32 3
  %88 = load i16, ptr %87, align 2
  %89 = zext i16 %88 to i32
  %90 = add nsw i32 %85, %89
  %91 = load ptr, ptr %20, align 8
  %92 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %91, i32 0, i32 1
  %93 = load i16, ptr %92, align 2
  %94 = zext i16 %93 to i32
  %95 = sub nsw i32 %90, %94
  %96 = sitofp i32 %95 to float
  %97 = load float, ptr %17, align 4
  %98 = fadd float %96, %97
  %99 = load ptr, ptr %15, align 8
  %100 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %99, i32 0, i32 5
  store float %98, ptr %100, align 4
  %101 = load ptr, ptr %20, align 8
  %102 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %101, i32 0, i32 0
  %103 = load i16, ptr %102, align 4
  %104 = zext i16 %103 to i32
  %105 = sitofp i32 %104 to float
  %106 = load float, ptr %18, align 4
  %107 = fmul float %105, %106
  %108 = load ptr, ptr %15, align 8
  %109 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %108, i32 0, i32 2
  store float %107, ptr %109, align 4
  %110 = load ptr, ptr %20, align 8
  %111 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %110, i32 0, i32 1
  %112 = load i16, ptr %111, align 2
  %113 = zext i16 %112 to i32
  %114 = sitofp i32 %113 to float
  %115 = load float, ptr %19, align 4
  %116 = fmul float %114, %115
  %117 = load ptr, ptr %15, align 8
  %118 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %117, i32 0, i32 3
  store float %116, ptr %118, align 4
  %119 = load ptr, ptr %20, align 8
  %120 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %119, i32 0, i32 2
  %121 = load i16, ptr %120, align 4
  %122 = zext i16 %121 to i32
  %123 = sitofp i32 %122 to float
  %124 = load float, ptr %18, align 4
  %125 = fmul float %123, %124
  %126 = load ptr, ptr %15, align 8
  %127 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %126, i32 0, i32 6
  store float %125, ptr %127, align 4
  %128 = load ptr, ptr %20, align 8
  %129 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %128, i32 0, i32 3
  %130 = load i16, ptr %129, align 2
  %131 = zext i16 %130 to i32
  %132 = sitofp i32 %131 to float
  %133 = load float, ptr %19, align 4
  %134 = fmul float %132, %133
  %135 = load ptr, ptr %15, align 8
  %136 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %135, i32 0, i32 7
  store float %134, ptr %136, align 4
  %137 = load ptr, ptr %20, align 8
  %138 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %137, i32 0, i32 6
  %139 = load float, ptr %138, align 4
  %140 = load ptr, ptr %13, align 8
  %141 = load float, ptr %140, align 4
  %142 = fadd float %141, %139
  store float %142, ptr %140, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_PackBegin(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store i32 %4, ptr %13, align 4
  store i32 %5, ptr %14, align 4
  store ptr %6, ptr %15, align 8
  %19 = load ptr, ptr %15, align 8
  %20 = call ptr @malloc(i64 noundef 20) #5
  store ptr %20, ptr %16, align 8
  %21 = load i32, ptr %11, align 4
  %22 = load i32, ptr %14, align 4
  %23 = sub nsw i32 %21, %22
  store i32 %23, ptr %17, align 4
  %24 = load ptr, ptr %15, align 8
  %25 = load i32, ptr %17, align 4
  %26 = sext i32 %25 to i64
  %27 = mul i64 1, %26
  %28 = call ptr @malloc(i64 noundef %27) #5
  store ptr %28, ptr %18, align 8
  %29 = load ptr, ptr %16, align 8
  %30 = icmp eq ptr %29, null
  br i1 %30, label %34, label %31

31:                                               ; preds = %7
  %32 = load ptr, ptr %18, align 8
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %47

34:                                               ; preds = %31, %7
  %35 = load ptr, ptr %16, align 8
  %36 = icmp ne ptr %35, null
  br i1 %36, label %37, label %40

37:                                               ; preds = %34
  %38 = load ptr, ptr %15, align 8
  %39 = load ptr, ptr %16, align 8
  call void @free(ptr noundef %39) #5
  br label %40

40:                                               ; preds = %37, %34
  %41 = load ptr, ptr %18, align 8
  %42 = icmp ne ptr %41, null
  br i1 %42, label %43, label %46

43:                                               ; preds = %40
  %44 = load ptr, ptr %15, align 8
  %45 = load ptr, ptr %18, align 8
  call void @free(ptr noundef %45) #5
  br label %46

46:                                               ; preds = %43, %40
  store i32 0, ptr %8, align 4
  br label %104

47:                                               ; preds = %31
  %48 = load ptr, ptr %15, align 8
  %49 = load ptr, ptr %9, align 8
  %50 = getelementptr inbounds %struct.stbtt_pack_context, ptr %49, i32 0, i32 0
  store ptr %48, ptr %50, align 8
  %51 = load i32, ptr %11, align 4
  %52 = load ptr, ptr %9, align 8
  %53 = getelementptr inbounds %struct.stbtt_pack_context, ptr %52, i32 0, i32 2
  store i32 %51, ptr %53, align 8
  %54 = load i32, ptr %12, align 4
  %55 = load ptr, ptr %9, align 8
  %56 = getelementptr inbounds %struct.stbtt_pack_context, ptr %55, i32 0, i32 3
  store i32 %54, ptr %56, align 4
  %57 = load ptr, ptr %10, align 8
  %58 = load ptr, ptr %9, align 8
  %59 = getelementptr inbounds %struct.stbtt_pack_context, ptr %58, i32 0, i32 9
  store ptr %57, ptr %59, align 8
  %60 = load ptr, ptr %16, align 8
  %61 = load ptr, ptr %9, align 8
  %62 = getelementptr inbounds %struct.stbtt_pack_context, ptr %61, i32 0, i32 1
  store ptr %60, ptr %62, align 8
  %63 = load ptr, ptr %18, align 8
  %64 = load ptr, ptr %9, align 8
  %65 = getelementptr inbounds %struct.stbtt_pack_context, ptr %64, i32 0, i32 10
  store ptr %63, ptr %65, align 8
  %66 = load i32, ptr %14, align 4
  %67 = load ptr, ptr %9, align 8
  %68 = getelementptr inbounds %struct.stbtt_pack_context, ptr %67, i32 0, i32 5
  store i32 %66, ptr %68, align 4
  %69 = load i32, ptr %13, align 4
  %70 = icmp ne i32 %69, 0
  br i1 %70, label %71, label %73

71:                                               ; preds = %47
  %72 = load i32, ptr %13, align 4
  br label %75

73:                                               ; preds = %47
  %74 = load i32, ptr %11, align 4
  br label %75

75:                                               ; preds = %73, %71
  %76 = phi i32 [ %72, %71 ], [ %74, %73 ]
  %77 = load ptr, ptr %9, align 8
  %78 = getelementptr inbounds %struct.stbtt_pack_context, ptr %77, i32 0, i32 4
  store i32 %76, ptr %78, align 8
  %79 = load ptr, ptr %9, align 8
  %80 = getelementptr inbounds %struct.stbtt_pack_context, ptr %79, i32 0, i32 7
  store i32 1, ptr %80, align 4
  %81 = load ptr, ptr %9, align 8
  %82 = getelementptr inbounds %struct.stbtt_pack_context, ptr %81, i32 0, i32 8
  store i32 1, ptr %82, align 8
  %83 = load ptr, ptr %9, align 8
  %84 = getelementptr inbounds %struct.stbtt_pack_context, ptr %83, i32 0, i32 6
  store i32 0, ptr %84, align 8
  %85 = load ptr, ptr %16, align 8
  %86 = load i32, ptr %11, align 4
  %87 = load i32, ptr %14, align 4
  %88 = sub nsw i32 %86, %87
  %89 = load i32, ptr %12, align 4
  %90 = load i32, ptr %14, align 4
  %91 = sub nsw i32 %89, %90
  %92 = load ptr, ptr %18, align 8
  %93 = load i32, ptr %17, align 4
  call void @stbrp_init_target(ptr noundef %85, i32 noundef %88, i32 noundef %91, ptr noundef %92, i32 noundef %93) #5
  %94 = load ptr, ptr %10, align 8
  %95 = icmp ne ptr %94, null
  br i1 %95, label %96, label %103

96:                                               ; preds = %75
  %97 = load ptr, ptr %10, align 8
  %98 = load i32, ptr %11, align 4
  %99 = load i32, ptr %12, align 4
  %100 = mul nsw i32 %98, %99
  %101 = sext i32 %100 to i64
  %102 = call ptr @memset(ptr noundef %97, i32 noundef 0, i64 noundef %101) #5
  br label %103

103:                                              ; preds = %96, %75
  store i32 1, ptr %8, align 4
  br label %104

104:                                              ; preds = %103, %46
  %105 = load i32, ptr %8, align 4
  ret i32 %105
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbrp_init_target(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3, i32 noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store ptr %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  %11 = load i32, ptr %7, align 4
  %12 = load ptr, ptr %6, align 8
  %13 = getelementptr inbounds %struct.stbrp_context, ptr %12, i32 0, i32 0
  store i32 %11, ptr %13, align 4
  %14 = load i32, ptr %8, align 4
  %15 = load ptr, ptr %6, align 8
  %16 = getelementptr inbounds %struct.stbrp_context, ptr %15, i32 0, i32 1
  store i32 %14, ptr %16, align 4
  %17 = load ptr, ptr %6, align 8
  %18 = getelementptr inbounds %struct.stbrp_context, ptr %17, i32 0, i32 2
  store i32 0, ptr %18, align 4
  %19 = load ptr, ptr %6, align 8
  %20 = getelementptr inbounds %struct.stbrp_context, ptr %19, i32 0, i32 3
  store i32 0, ptr %20, align 4
  %21 = load ptr, ptr %6, align 8
  %22 = getelementptr inbounds %struct.stbrp_context, ptr %21, i32 0, i32 4
  store i32 0, ptr %22, align 4
  ret void
}

declare dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_PackEnd(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds %struct.stbtt_pack_context, ptr %3, i32 0, i32 0
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = getelementptr inbounds %struct.stbtt_pack_context, ptr %6, i32 0, i32 10
  %8 = load ptr, ptr %7, align 8
  call void @free(ptr noundef %8) #5
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds %struct.stbtt_pack_context, ptr %9, i32 0, i32 0
  %11 = load ptr, ptr %10, align 8
  %12 = load ptr, ptr %2, align 8
  %13 = getelementptr inbounds %struct.stbtt_pack_context, ptr %12, i32 0, i32 1
  %14 = load ptr, ptr %13, align 8
  call void @free(ptr noundef %14) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_PackSetOversampling(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %5, align 4
  %8 = icmp ule i32 %7, 8
  br i1 %8, label %9, label %13

9:                                                ; preds = %3
  %10 = load i32, ptr %5, align 4
  %11 = load ptr, ptr %4, align 8
  %12 = getelementptr inbounds %struct.stbtt_pack_context, ptr %11, i32 0, i32 7
  store i32 %10, ptr %12, align 4
  br label %13

13:                                               ; preds = %9, %3
  %14 = load i32, ptr %6, align 4
  %15 = icmp ule i32 %14, 8
  br i1 %15, label %16, label %20

16:                                               ; preds = %13
  %17 = load i32, ptr %6, align 4
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds %struct.stbtt_pack_context, ptr %18, i32 0, i32 8
  store i32 %17, ptr %19, align 8
  br label %20

20:                                               ; preds = %16, %13
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_PackSetSkipMissingCodepoints(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stbtt_pack_context, ptr %6, i32 0, i32 6
  store i32 %5, ptr %7, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_PackFontRangesGatherRects(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  store i32 0, ptr %14, align 4
  store i32 0, ptr %13, align 4
  store i32 0, ptr %11, align 4
  br label %23

23:                                               ; preds = %188, %5
  %24 = load i32, ptr %11, align 4
  %25 = load i32, ptr %9, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %27, label %191

27:                                               ; preds = %23
  %28 = load ptr, ptr %8, align 8
  %29 = load i32, ptr %11, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds %struct.stbtt_pack_range, ptr %28, i64 %30
  %32 = getelementptr inbounds %struct.stbtt_pack_range, ptr %31, i32 0, i32 0
  %33 = load float, ptr %32, align 8
  store float %33, ptr %15, align 4
  %34 = load float, ptr %15, align 4
  %35 = fcmp ogt float %34, 0.000000e+00
  br i1 %35, label %36, label %40

36:                                               ; preds = %27
  %37 = load ptr, ptr %7, align 8
  %38 = load float, ptr %15, align 4
  %39 = call float @stbtt_ScaleForPixelHeight(ptr noundef %37, float noundef %38) #5
  br label %45

40:                                               ; preds = %27
  %41 = load ptr, ptr %7, align 8
  %42 = load float, ptr %15, align 4
  %43 = fneg float %42
  %44 = call float @stbtt_ScaleForMappingEmToPixels(ptr noundef %41, float noundef %43) #5
  br label %45

45:                                               ; preds = %40, %36
  %46 = phi float [ %39, %36 ], [ %44, %40 ]
  store float %46, ptr %16, align 4
  %47 = load ptr, ptr %6, align 8
  %48 = getelementptr inbounds %struct.stbtt_pack_context, ptr %47, i32 0, i32 7
  %49 = load i32, ptr %48, align 4
  %50 = trunc i32 %49 to i8
  %51 = load ptr, ptr %8, align 8
  %52 = load i32, ptr %11, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds %struct.stbtt_pack_range, ptr %51, i64 %53
  %55 = getelementptr inbounds %struct.stbtt_pack_range, ptr %54, i32 0, i32 5
  store i8 %50, ptr %55, align 8
  %56 = load ptr, ptr %6, align 8
  %57 = getelementptr inbounds %struct.stbtt_pack_context, ptr %56, i32 0, i32 8
  %58 = load i32, ptr %57, align 8
  %59 = trunc i32 %58 to i8
  %60 = load ptr, ptr %8, align 8
  %61 = load i32, ptr %11, align 4
  %62 = sext i32 %61 to i64
  %63 = getelementptr inbounds %struct.stbtt_pack_range, ptr %60, i64 %62
  %64 = getelementptr inbounds %struct.stbtt_pack_range, ptr %63, i32 0, i32 6
  store i8 %59, ptr %64, align 1
  store i32 0, ptr %12, align 4
  br label %65

65:                                               ; preds = %184, %45
  %66 = load i32, ptr %12, align 4
  %67 = load ptr, ptr %8, align 8
  %68 = load i32, ptr %11, align 4
  %69 = sext i32 %68 to i64
  %70 = getelementptr inbounds %struct.stbtt_pack_range, ptr %67, i64 %69
  %71 = getelementptr inbounds %struct.stbtt_pack_range, ptr %70, i32 0, i32 3
  %72 = load i32, ptr %71, align 8
  %73 = icmp slt i32 %66, %72
  br i1 %73, label %74, label %187

74:                                               ; preds = %65
  %75 = load ptr, ptr %8, align 8
  %76 = load i32, ptr %11, align 4
  %77 = sext i32 %76 to i64
  %78 = getelementptr inbounds %struct.stbtt_pack_range, ptr %75, i64 %77
  %79 = getelementptr inbounds %struct.stbtt_pack_range, ptr %78, i32 0, i32 2
  %80 = load ptr, ptr %79, align 8
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %91

82:                                               ; preds = %74
  %83 = load ptr, ptr %8, align 8
  %84 = load i32, ptr %11, align 4
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds %struct.stbtt_pack_range, ptr %83, i64 %85
  %87 = getelementptr inbounds %struct.stbtt_pack_range, ptr %86, i32 0, i32 1
  %88 = load i32, ptr %87, align 4
  %89 = load i32, ptr %12, align 4
  %90 = add nsw i32 %88, %89
  br label %102

91:                                               ; preds = %74
  %92 = load ptr, ptr %8, align 8
  %93 = load i32, ptr %11, align 4
  %94 = sext i32 %93 to i64
  %95 = getelementptr inbounds %struct.stbtt_pack_range, ptr %92, i64 %94
  %96 = getelementptr inbounds %struct.stbtt_pack_range, ptr %95, i32 0, i32 2
  %97 = load ptr, ptr %96, align 8
  %98 = load i32, ptr %12, align 4
  %99 = sext i32 %98 to i64
  %100 = getelementptr inbounds i32, ptr %97, i64 %99
  %101 = load i32, ptr %100, align 4
  br label %102

102:                                              ; preds = %91, %82
  %103 = phi i32 [ %90, %82 ], [ %101, %91 ]
  store i32 %103, ptr %21, align 4
  %104 = load ptr, ptr %7, align 8
  %105 = load i32, ptr %21, align 4
  %106 = call i32 @stbtt_FindGlyphIndex(ptr noundef %104, i32 noundef %105) #5
  store i32 %106, ptr %22, align 4
  %107 = load i32, ptr %22, align 4
  %108 = icmp eq i32 %107, 0
  br i1 %108, label %109, label %128

109:                                              ; preds = %102
  %110 = load ptr, ptr %6, align 8
  %111 = getelementptr inbounds %struct.stbtt_pack_context, ptr %110, i32 0, i32 6
  %112 = load i32, ptr %111, align 8
  %113 = icmp ne i32 %112, 0
  br i1 %113, label %117, label %114

114:                                              ; preds = %109
  %115 = load i32, ptr %14, align 4
  %116 = icmp ne i32 %115, 0
  br i1 %116, label %117, label %128

117:                                              ; preds = %114, %109
  %118 = load ptr, ptr %10, align 8
  %119 = load i32, ptr %13, align 4
  %120 = sext i32 %119 to i64
  %121 = getelementptr inbounds %struct.stbrp_rect, ptr %118, i64 %120
  %122 = getelementptr inbounds %struct.stbrp_rect, ptr %121, i32 0, i32 4
  store i32 0, ptr %122, align 4
  %123 = load ptr, ptr %10, align 8
  %124 = load i32, ptr %13, align 4
  %125 = sext i32 %124 to i64
  %126 = getelementptr inbounds %struct.stbrp_rect, ptr %123, i64 %125
  %127 = getelementptr inbounds %struct.stbrp_rect, ptr %126, i32 0, i32 3
  store i32 0, ptr %127, align 4
  br label %181

128:                                              ; preds = %114, %102
  %129 = load ptr, ptr %7, align 8
  %130 = load i32, ptr %22, align 4
  %131 = load float, ptr %16, align 4
  %132 = load ptr, ptr %6, align 8
  %133 = getelementptr inbounds %struct.stbtt_pack_context, ptr %132, i32 0, i32 7
  %134 = load i32, ptr %133, align 4
  %135 = uitofp i32 %134 to float
  %136 = fmul float %131, %135
  %137 = load float, ptr %16, align 4
  %138 = load ptr, ptr %6, align 8
  %139 = getelementptr inbounds %struct.stbtt_pack_context, ptr %138, i32 0, i32 8
  %140 = load i32, ptr %139, align 8
  %141 = uitofp i32 %140 to float
  %142 = fmul float %137, %141
  call void @stbtt_GetGlyphBitmapBoxSubpixel(ptr noundef %129, i32 noundef %130, float noundef %136, float noundef %142, float noundef 0.000000e+00, float noundef 0.000000e+00, ptr noundef %17, ptr noundef %18, ptr noundef %19, ptr noundef %20) #5
  %143 = load i32, ptr %19, align 4
  %144 = load i32, ptr %17, align 4
  %145 = sub nsw i32 %143, %144
  %146 = load ptr, ptr %6, align 8
  %147 = getelementptr inbounds %struct.stbtt_pack_context, ptr %146, i32 0, i32 5
  %148 = load i32, ptr %147, align 4
  %149 = add nsw i32 %145, %148
  %150 = load ptr, ptr %6, align 8
  %151 = getelementptr inbounds %struct.stbtt_pack_context, ptr %150, i32 0, i32 7
  %152 = load i32, ptr %151, align 4
  %153 = add i32 %149, %152
  %154 = sub i32 %153, 1
  %155 = load ptr, ptr %10, align 8
  %156 = load i32, ptr %13, align 4
  %157 = sext i32 %156 to i64
  %158 = getelementptr inbounds %struct.stbrp_rect, ptr %155, i64 %157
  %159 = getelementptr inbounds %struct.stbrp_rect, ptr %158, i32 0, i32 3
  store i32 %154, ptr %159, align 4
  %160 = load i32, ptr %20, align 4
  %161 = load i32, ptr %18, align 4
  %162 = sub nsw i32 %160, %161
  %163 = load ptr, ptr %6, align 8
  %164 = getelementptr inbounds %struct.stbtt_pack_context, ptr %163, i32 0, i32 5
  %165 = load i32, ptr %164, align 4
  %166 = add nsw i32 %162, %165
  %167 = load ptr, ptr %6, align 8
  %168 = getelementptr inbounds %struct.stbtt_pack_context, ptr %167, i32 0, i32 8
  %169 = load i32, ptr %168, align 8
  %170 = add i32 %166, %169
  %171 = sub i32 %170, 1
  %172 = load ptr, ptr %10, align 8
  %173 = load i32, ptr %13, align 4
  %174 = sext i32 %173 to i64
  %175 = getelementptr inbounds %struct.stbrp_rect, ptr %172, i64 %174
  %176 = getelementptr inbounds %struct.stbrp_rect, ptr %175, i32 0, i32 4
  store i32 %171, ptr %176, align 4
  %177 = load i32, ptr %22, align 4
  %178 = icmp eq i32 %177, 0
  br i1 %178, label %179, label %180

179:                                              ; preds = %128
  store i32 1, ptr %14, align 4
  br label %180

180:                                              ; preds = %179, %128
  br label %181

181:                                              ; preds = %180, %117
  %182 = load i32, ptr %13, align 4
  %183 = add nsw i32 %182, 1
  store i32 %183, ptr %13, align 4
  br label %184

184:                                              ; preds = %181
  %185 = load i32, ptr %12, align 4
  %186 = add nsw i32 %185, 1
  store i32 %186, ptr %12, align 4
  br label %65, !llvm.loop !27

187:                                              ; preds = %65
  br label %188

188:                                              ; preds = %187
  %189 = load i32, ptr %11, align 4
  %190 = add nsw i32 %189, 1
  store i32 %190, ptr %11, align 4
  br label %23, !llvm.loop !28

191:                                              ; preds = %23
  %192 = load i32, ptr %13, align 4
  ret i32 %192
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__h_prefilter(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca [8 x i8], align 1
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store i32 %4, ptr %10, align 4
  %16 = load i32, ptr %7, align 4
  %17 = load i32, ptr %10, align 4
  %18 = sub i32 %16, %17
  store i32 %18, ptr %12, align 4
  %19 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 0
  %20 = call ptr @memset(ptr noundef %19, i32 noundef 0, i64 noundef 8) #5
  store i32 0, ptr %13, align 4
  br label %21

21:                                               ; preds = %277, %5
  %22 = load i32, ptr %13, align 4
  %23 = load i32, ptr %8, align 4
  %24 = icmp slt i32 %22, %23
  br i1 %24, label %25, label %280

25:                                               ; preds = %21
  %26 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 0
  %27 = load i32, ptr %10, align 4
  %28 = zext i32 %27 to i64
  %29 = call ptr @memset(ptr noundef %26, i32 noundef 0, i64 noundef %28) #5
  store i32 0, ptr %15, align 4
  %30 = load i32, ptr %10, align 4
  switch i32 %30, label %203 [
    i32 2, label %31
    i32 3, label %74
    i32 4, label %117
    i32 5, label %160
  ]

31:                                               ; preds = %25
  store i32 0, ptr %14, align 4
  br label %32

32:                                               ; preds = %70, %31
  %33 = load i32, ptr %14, align 4
  %34 = load i32, ptr %12, align 4
  %35 = icmp sle i32 %33, %34
  br i1 %35, label %36, label %73

36:                                               ; preds = %32
  %37 = load ptr, ptr %6, align 8
  %38 = load i32, ptr %14, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds i8, ptr %37, i64 %39
  %41 = load i8, ptr %40, align 1
  %42 = zext i8 %41 to i32
  %43 = load i32, ptr %14, align 4
  %44 = and i32 %43, 7
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %45
  %47 = load i8, ptr %46, align 1
  %48 = zext i8 %47 to i32
  %49 = sub nsw i32 %42, %48
  %50 = load i32, ptr %15, align 4
  %51 = add i32 %50, %49
  store i32 %51, ptr %15, align 4
  %52 = load ptr, ptr %6, align 8
  %53 = load i32, ptr %14, align 4
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds i8, ptr %52, i64 %54
  %56 = load i8, ptr %55, align 1
  %57 = load i32, ptr %14, align 4
  %58 = load i32, ptr %10, align 4
  %59 = add i32 %57, %58
  %60 = and i32 %59, 7
  %61 = zext i32 %60 to i64
  %62 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %61
  store i8 %56, ptr %62, align 1
  %63 = load i32, ptr %15, align 4
  %64 = udiv i32 %63, 2
  %65 = trunc i32 %64 to i8
  %66 = load ptr, ptr %6, align 8
  %67 = load i32, ptr %14, align 4
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds i8, ptr %66, i64 %68
  store i8 %65, ptr %69, align 1
  br label %70

70:                                               ; preds = %36
  %71 = load i32, ptr %14, align 4
  %72 = add nsw i32 %71, 1
  store i32 %72, ptr %14, align 4
  br label %32, !llvm.loop !29

73:                                               ; preds = %32
  br label %247

74:                                               ; preds = %25
  store i32 0, ptr %14, align 4
  br label %75

75:                                               ; preds = %113, %74
  %76 = load i32, ptr %14, align 4
  %77 = load i32, ptr %12, align 4
  %78 = icmp sle i32 %76, %77
  br i1 %78, label %79, label %116

79:                                               ; preds = %75
  %80 = load ptr, ptr %6, align 8
  %81 = load i32, ptr %14, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds i8, ptr %80, i64 %82
  %84 = load i8, ptr %83, align 1
  %85 = zext i8 %84 to i32
  %86 = load i32, ptr %14, align 4
  %87 = and i32 %86, 7
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %88
  %90 = load i8, ptr %89, align 1
  %91 = zext i8 %90 to i32
  %92 = sub nsw i32 %85, %91
  %93 = load i32, ptr %15, align 4
  %94 = add i32 %93, %92
  store i32 %94, ptr %15, align 4
  %95 = load ptr, ptr %6, align 8
  %96 = load i32, ptr %14, align 4
  %97 = sext i32 %96 to i64
  %98 = getelementptr inbounds i8, ptr %95, i64 %97
  %99 = load i8, ptr %98, align 1
  %100 = load i32, ptr %14, align 4
  %101 = load i32, ptr %10, align 4
  %102 = add i32 %100, %101
  %103 = and i32 %102, 7
  %104 = zext i32 %103 to i64
  %105 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %104
  store i8 %99, ptr %105, align 1
  %106 = load i32, ptr %15, align 4
  %107 = udiv i32 %106, 3
  %108 = trunc i32 %107 to i8
  %109 = load ptr, ptr %6, align 8
  %110 = load i32, ptr %14, align 4
  %111 = sext i32 %110 to i64
  %112 = getelementptr inbounds i8, ptr %109, i64 %111
  store i8 %108, ptr %112, align 1
  br label %113

113:                                              ; preds = %79
  %114 = load i32, ptr %14, align 4
  %115 = add nsw i32 %114, 1
  store i32 %115, ptr %14, align 4
  br label %75, !llvm.loop !30

116:                                              ; preds = %75
  br label %247

117:                                              ; preds = %25
  store i32 0, ptr %14, align 4
  br label %118

118:                                              ; preds = %156, %117
  %119 = load i32, ptr %14, align 4
  %120 = load i32, ptr %12, align 4
  %121 = icmp sle i32 %119, %120
  br i1 %121, label %122, label %159

122:                                              ; preds = %118
  %123 = load ptr, ptr %6, align 8
  %124 = load i32, ptr %14, align 4
  %125 = sext i32 %124 to i64
  %126 = getelementptr inbounds i8, ptr %123, i64 %125
  %127 = load i8, ptr %126, align 1
  %128 = zext i8 %127 to i32
  %129 = load i32, ptr %14, align 4
  %130 = and i32 %129, 7
  %131 = sext i32 %130 to i64
  %132 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %131
  %133 = load i8, ptr %132, align 1
  %134 = zext i8 %133 to i32
  %135 = sub nsw i32 %128, %134
  %136 = load i32, ptr %15, align 4
  %137 = add i32 %136, %135
  store i32 %137, ptr %15, align 4
  %138 = load ptr, ptr %6, align 8
  %139 = load i32, ptr %14, align 4
  %140 = sext i32 %139 to i64
  %141 = getelementptr inbounds i8, ptr %138, i64 %140
  %142 = load i8, ptr %141, align 1
  %143 = load i32, ptr %14, align 4
  %144 = load i32, ptr %10, align 4
  %145 = add i32 %143, %144
  %146 = and i32 %145, 7
  %147 = zext i32 %146 to i64
  %148 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %147
  store i8 %142, ptr %148, align 1
  %149 = load i32, ptr %15, align 4
  %150 = udiv i32 %149, 4
  %151 = trunc i32 %150 to i8
  %152 = load ptr, ptr %6, align 8
  %153 = load i32, ptr %14, align 4
  %154 = sext i32 %153 to i64
  %155 = getelementptr inbounds i8, ptr %152, i64 %154
  store i8 %151, ptr %155, align 1
  br label %156

156:                                              ; preds = %122
  %157 = load i32, ptr %14, align 4
  %158 = add nsw i32 %157, 1
  store i32 %158, ptr %14, align 4
  br label %118, !llvm.loop !31

159:                                              ; preds = %118
  br label %247

160:                                              ; preds = %25
  store i32 0, ptr %14, align 4
  br label %161

161:                                              ; preds = %199, %160
  %162 = load i32, ptr %14, align 4
  %163 = load i32, ptr %12, align 4
  %164 = icmp sle i32 %162, %163
  br i1 %164, label %165, label %202

165:                                              ; preds = %161
  %166 = load ptr, ptr %6, align 8
  %167 = load i32, ptr %14, align 4
  %168 = sext i32 %167 to i64
  %169 = getelementptr inbounds i8, ptr %166, i64 %168
  %170 = load i8, ptr %169, align 1
  %171 = zext i8 %170 to i32
  %172 = load i32, ptr %14, align 4
  %173 = and i32 %172, 7
  %174 = sext i32 %173 to i64
  %175 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %174
  %176 = load i8, ptr %175, align 1
  %177 = zext i8 %176 to i32
  %178 = sub nsw i32 %171, %177
  %179 = load i32, ptr %15, align 4
  %180 = add i32 %179, %178
  store i32 %180, ptr %15, align 4
  %181 = load ptr, ptr %6, align 8
  %182 = load i32, ptr %14, align 4
  %183 = sext i32 %182 to i64
  %184 = getelementptr inbounds i8, ptr %181, i64 %183
  %185 = load i8, ptr %184, align 1
  %186 = load i32, ptr %14, align 4
  %187 = load i32, ptr %10, align 4
  %188 = add i32 %186, %187
  %189 = and i32 %188, 7
  %190 = zext i32 %189 to i64
  %191 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %190
  store i8 %185, ptr %191, align 1
  %192 = load i32, ptr %15, align 4
  %193 = udiv i32 %192, 5
  %194 = trunc i32 %193 to i8
  %195 = load ptr, ptr %6, align 8
  %196 = load i32, ptr %14, align 4
  %197 = sext i32 %196 to i64
  %198 = getelementptr inbounds i8, ptr %195, i64 %197
  store i8 %194, ptr %198, align 1
  br label %199

199:                                              ; preds = %165
  %200 = load i32, ptr %14, align 4
  %201 = add nsw i32 %200, 1
  store i32 %201, ptr %14, align 4
  br label %161, !llvm.loop !32

202:                                              ; preds = %161
  br label %247

203:                                              ; preds = %25
  store i32 0, ptr %14, align 4
  br label %204

204:                                              ; preds = %243, %203
  %205 = load i32, ptr %14, align 4
  %206 = load i32, ptr %12, align 4
  %207 = icmp sle i32 %205, %206
  br i1 %207, label %208, label %246

208:                                              ; preds = %204
  %209 = load ptr, ptr %6, align 8
  %210 = load i32, ptr %14, align 4
  %211 = sext i32 %210 to i64
  %212 = getelementptr inbounds i8, ptr %209, i64 %211
  %213 = load i8, ptr %212, align 1
  %214 = zext i8 %213 to i32
  %215 = load i32, ptr %14, align 4
  %216 = and i32 %215, 7
  %217 = sext i32 %216 to i64
  %218 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %217
  %219 = load i8, ptr %218, align 1
  %220 = zext i8 %219 to i32
  %221 = sub nsw i32 %214, %220
  %222 = load i32, ptr %15, align 4
  %223 = add i32 %222, %221
  store i32 %223, ptr %15, align 4
  %224 = load ptr, ptr %6, align 8
  %225 = load i32, ptr %14, align 4
  %226 = sext i32 %225 to i64
  %227 = getelementptr inbounds i8, ptr %224, i64 %226
  %228 = load i8, ptr %227, align 1
  %229 = load i32, ptr %14, align 4
  %230 = load i32, ptr %10, align 4
  %231 = add i32 %229, %230
  %232 = and i32 %231, 7
  %233 = zext i32 %232 to i64
  %234 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %233
  store i8 %228, ptr %234, align 1
  %235 = load i32, ptr %15, align 4
  %236 = load i32, ptr %10, align 4
  %237 = udiv i32 %235, %236
  %238 = trunc i32 %237 to i8
  %239 = load ptr, ptr %6, align 8
  %240 = load i32, ptr %14, align 4
  %241 = sext i32 %240 to i64
  %242 = getelementptr inbounds i8, ptr %239, i64 %241
  store i8 %238, ptr %242, align 1
  br label %243

243:                                              ; preds = %208
  %244 = load i32, ptr %14, align 4
  %245 = add nsw i32 %244, 1
  store i32 %245, ptr %14, align 4
  br label %204, !llvm.loop !33

246:                                              ; preds = %204
  br label %247

247:                                              ; preds = %246, %202, %159, %116, %73
  br label %248

248:                                              ; preds = %269, %247
  %249 = load i32, ptr %14, align 4
  %250 = load i32, ptr %7, align 4
  %251 = icmp slt i32 %249, %250
  br i1 %251, label %252, label %272

252:                                              ; preds = %248
  %253 = load i32, ptr %14, align 4
  %254 = and i32 %253, 7
  %255 = sext i32 %254 to i64
  %256 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %255
  %257 = load i8, ptr %256, align 1
  %258 = zext i8 %257 to i32
  %259 = load i32, ptr %15, align 4
  %260 = sub i32 %259, %258
  store i32 %260, ptr %15, align 4
  %261 = load i32, ptr %15, align 4
  %262 = load i32, ptr %10, align 4
  %263 = udiv i32 %261, %262
  %264 = trunc i32 %263 to i8
  %265 = load ptr, ptr %6, align 8
  %266 = load i32, ptr %14, align 4
  %267 = sext i32 %266 to i64
  %268 = getelementptr inbounds i8, ptr %265, i64 %267
  store i8 %264, ptr %268, align 1
  br label %269

269:                                              ; preds = %252
  %270 = load i32, ptr %14, align 4
  %271 = add nsw i32 %270, 1
  store i32 %271, ptr %14, align 4
  br label %248, !llvm.loop !34

272:                                              ; preds = %248
  %273 = load i32, ptr %9, align 4
  %274 = load ptr, ptr %6, align 8
  %275 = sext i32 %273 to i64
  %276 = getelementptr inbounds i8, ptr %274, i64 %275
  store ptr %276, ptr %6, align 8
  br label %277

277:                                              ; preds = %272
  %278 = load i32, ptr %13, align 4
  %279 = add nsw i32 %278, 1
  store i32 %279, ptr %13, align 4
  br label %21, !llvm.loop !35

280:                                              ; preds = %21
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__v_prefilter(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca [8 x i8], align 1
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store i32 %4, ptr %10, align 4
  %16 = load i32, ptr %8, align 4
  %17 = load i32, ptr %10, align 4
  %18 = sub i32 %16, %17
  store i32 %18, ptr %12, align 4
  %19 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 0
  %20 = call ptr @memset(ptr noundef %19, i32 noundef 0, i64 noundef 8) #5
  store i32 0, ptr %13, align 4
  br label %21

21:                                               ; preds = %307, %5
  %22 = load i32, ptr %13, align 4
  %23 = load i32, ptr %7, align 4
  %24 = icmp slt i32 %22, %23
  br i1 %24, label %25, label %310

25:                                               ; preds = %21
  %26 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 0
  %27 = load i32, ptr %10, align 4
  %28 = zext i32 %27 to i64
  %29 = call ptr @memset(ptr noundef %26, i32 noundef 0, i64 noundef %28) #5
  store i32 0, ptr %15, align 4
  %30 = load i32, ptr %10, align 4
  switch i32 %30, label %227 [
    i32 2, label %31
    i32 3, label %80
    i32 4, label %129
    i32 5, label %178
  ]

31:                                               ; preds = %25
  store i32 0, ptr %14, align 4
  br label %32

32:                                               ; preds = %76, %31
  %33 = load i32, ptr %14, align 4
  %34 = load i32, ptr %12, align 4
  %35 = icmp sle i32 %33, %34
  br i1 %35, label %36, label %79

36:                                               ; preds = %32
  %37 = load ptr, ptr %6, align 8
  %38 = load i32, ptr %14, align 4
  %39 = load i32, ptr %9, align 4
  %40 = mul nsw i32 %38, %39
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds i8, ptr %37, i64 %41
  %43 = load i8, ptr %42, align 1
  %44 = zext i8 %43 to i32
  %45 = load i32, ptr %14, align 4
  %46 = and i32 %45, 7
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %47
  %49 = load i8, ptr %48, align 1
  %50 = zext i8 %49 to i32
  %51 = sub nsw i32 %44, %50
  %52 = load i32, ptr %15, align 4
  %53 = add i32 %52, %51
  store i32 %53, ptr %15, align 4
  %54 = load ptr, ptr %6, align 8
  %55 = load i32, ptr %14, align 4
  %56 = load i32, ptr %9, align 4
  %57 = mul nsw i32 %55, %56
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds i8, ptr %54, i64 %58
  %60 = load i8, ptr %59, align 1
  %61 = load i32, ptr %14, align 4
  %62 = load i32, ptr %10, align 4
  %63 = add i32 %61, %62
  %64 = and i32 %63, 7
  %65 = zext i32 %64 to i64
  %66 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %65
  store i8 %60, ptr %66, align 1
  %67 = load i32, ptr %15, align 4
  %68 = udiv i32 %67, 2
  %69 = trunc i32 %68 to i8
  %70 = load ptr, ptr %6, align 8
  %71 = load i32, ptr %14, align 4
  %72 = load i32, ptr %9, align 4
  %73 = mul nsw i32 %71, %72
  %74 = sext i32 %73 to i64
  %75 = getelementptr inbounds i8, ptr %70, i64 %74
  store i8 %69, ptr %75, align 1
  br label %76

76:                                               ; preds = %36
  %77 = load i32, ptr %14, align 4
  %78 = add nsw i32 %77, 1
  store i32 %78, ptr %14, align 4
  br label %32, !llvm.loop !36

79:                                               ; preds = %32
  br label %277

80:                                               ; preds = %25
  store i32 0, ptr %14, align 4
  br label %81

81:                                               ; preds = %125, %80
  %82 = load i32, ptr %14, align 4
  %83 = load i32, ptr %12, align 4
  %84 = icmp sle i32 %82, %83
  br i1 %84, label %85, label %128

85:                                               ; preds = %81
  %86 = load ptr, ptr %6, align 8
  %87 = load i32, ptr %14, align 4
  %88 = load i32, ptr %9, align 4
  %89 = mul nsw i32 %87, %88
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds i8, ptr %86, i64 %90
  %92 = load i8, ptr %91, align 1
  %93 = zext i8 %92 to i32
  %94 = load i32, ptr %14, align 4
  %95 = and i32 %94, 7
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %96
  %98 = load i8, ptr %97, align 1
  %99 = zext i8 %98 to i32
  %100 = sub nsw i32 %93, %99
  %101 = load i32, ptr %15, align 4
  %102 = add i32 %101, %100
  store i32 %102, ptr %15, align 4
  %103 = load ptr, ptr %6, align 8
  %104 = load i32, ptr %14, align 4
  %105 = load i32, ptr %9, align 4
  %106 = mul nsw i32 %104, %105
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds i8, ptr %103, i64 %107
  %109 = load i8, ptr %108, align 1
  %110 = load i32, ptr %14, align 4
  %111 = load i32, ptr %10, align 4
  %112 = add i32 %110, %111
  %113 = and i32 %112, 7
  %114 = zext i32 %113 to i64
  %115 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %114
  store i8 %109, ptr %115, align 1
  %116 = load i32, ptr %15, align 4
  %117 = udiv i32 %116, 3
  %118 = trunc i32 %117 to i8
  %119 = load ptr, ptr %6, align 8
  %120 = load i32, ptr %14, align 4
  %121 = load i32, ptr %9, align 4
  %122 = mul nsw i32 %120, %121
  %123 = sext i32 %122 to i64
  %124 = getelementptr inbounds i8, ptr %119, i64 %123
  store i8 %118, ptr %124, align 1
  br label %125

125:                                              ; preds = %85
  %126 = load i32, ptr %14, align 4
  %127 = add nsw i32 %126, 1
  store i32 %127, ptr %14, align 4
  br label %81, !llvm.loop !37

128:                                              ; preds = %81
  br label %277

129:                                              ; preds = %25
  store i32 0, ptr %14, align 4
  br label %130

130:                                              ; preds = %174, %129
  %131 = load i32, ptr %14, align 4
  %132 = load i32, ptr %12, align 4
  %133 = icmp sle i32 %131, %132
  br i1 %133, label %134, label %177

134:                                              ; preds = %130
  %135 = load ptr, ptr %6, align 8
  %136 = load i32, ptr %14, align 4
  %137 = load i32, ptr %9, align 4
  %138 = mul nsw i32 %136, %137
  %139 = sext i32 %138 to i64
  %140 = getelementptr inbounds i8, ptr %135, i64 %139
  %141 = load i8, ptr %140, align 1
  %142 = zext i8 %141 to i32
  %143 = load i32, ptr %14, align 4
  %144 = and i32 %143, 7
  %145 = sext i32 %144 to i64
  %146 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %145
  %147 = load i8, ptr %146, align 1
  %148 = zext i8 %147 to i32
  %149 = sub nsw i32 %142, %148
  %150 = load i32, ptr %15, align 4
  %151 = add i32 %150, %149
  store i32 %151, ptr %15, align 4
  %152 = load ptr, ptr %6, align 8
  %153 = load i32, ptr %14, align 4
  %154 = load i32, ptr %9, align 4
  %155 = mul nsw i32 %153, %154
  %156 = sext i32 %155 to i64
  %157 = getelementptr inbounds i8, ptr %152, i64 %156
  %158 = load i8, ptr %157, align 1
  %159 = load i32, ptr %14, align 4
  %160 = load i32, ptr %10, align 4
  %161 = add i32 %159, %160
  %162 = and i32 %161, 7
  %163 = zext i32 %162 to i64
  %164 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %163
  store i8 %158, ptr %164, align 1
  %165 = load i32, ptr %15, align 4
  %166 = udiv i32 %165, 4
  %167 = trunc i32 %166 to i8
  %168 = load ptr, ptr %6, align 8
  %169 = load i32, ptr %14, align 4
  %170 = load i32, ptr %9, align 4
  %171 = mul nsw i32 %169, %170
  %172 = sext i32 %171 to i64
  %173 = getelementptr inbounds i8, ptr %168, i64 %172
  store i8 %167, ptr %173, align 1
  br label %174

174:                                              ; preds = %134
  %175 = load i32, ptr %14, align 4
  %176 = add nsw i32 %175, 1
  store i32 %176, ptr %14, align 4
  br label %130, !llvm.loop !38

177:                                              ; preds = %130
  br label %277

178:                                              ; preds = %25
  store i32 0, ptr %14, align 4
  br label %179

179:                                              ; preds = %223, %178
  %180 = load i32, ptr %14, align 4
  %181 = load i32, ptr %12, align 4
  %182 = icmp sle i32 %180, %181
  br i1 %182, label %183, label %226

183:                                              ; preds = %179
  %184 = load ptr, ptr %6, align 8
  %185 = load i32, ptr %14, align 4
  %186 = load i32, ptr %9, align 4
  %187 = mul nsw i32 %185, %186
  %188 = sext i32 %187 to i64
  %189 = getelementptr inbounds i8, ptr %184, i64 %188
  %190 = load i8, ptr %189, align 1
  %191 = zext i8 %190 to i32
  %192 = load i32, ptr %14, align 4
  %193 = and i32 %192, 7
  %194 = sext i32 %193 to i64
  %195 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %194
  %196 = load i8, ptr %195, align 1
  %197 = zext i8 %196 to i32
  %198 = sub nsw i32 %191, %197
  %199 = load i32, ptr %15, align 4
  %200 = add i32 %199, %198
  store i32 %200, ptr %15, align 4
  %201 = load ptr, ptr %6, align 8
  %202 = load i32, ptr %14, align 4
  %203 = load i32, ptr %9, align 4
  %204 = mul nsw i32 %202, %203
  %205 = sext i32 %204 to i64
  %206 = getelementptr inbounds i8, ptr %201, i64 %205
  %207 = load i8, ptr %206, align 1
  %208 = load i32, ptr %14, align 4
  %209 = load i32, ptr %10, align 4
  %210 = add i32 %208, %209
  %211 = and i32 %210, 7
  %212 = zext i32 %211 to i64
  %213 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %212
  store i8 %207, ptr %213, align 1
  %214 = load i32, ptr %15, align 4
  %215 = udiv i32 %214, 5
  %216 = trunc i32 %215 to i8
  %217 = load ptr, ptr %6, align 8
  %218 = load i32, ptr %14, align 4
  %219 = load i32, ptr %9, align 4
  %220 = mul nsw i32 %218, %219
  %221 = sext i32 %220 to i64
  %222 = getelementptr inbounds i8, ptr %217, i64 %221
  store i8 %216, ptr %222, align 1
  br label %223

223:                                              ; preds = %183
  %224 = load i32, ptr %14, align 4
  %225 = add nsw i32 %224, 1
  store i32 %225, ptr %14, align 4
  br label %179, !llvm.loop !39

226:                                              ; preds = %179
  br label %277

227:                                              ; preds = %25
  store i32 0, ptr %14, align 4
  br label %228

228:                                              ; preds = %273, %227
  %229 = load i32, ptr %14, align 4
  %230 = load i32, ptr %12, align 4
  %231 = icmp sle i32 %229, %230
  br i1 %231, label %232, label %276

232:                                              ; preds = %228
  %233 = load ptr, ptr %6, align 8
  %234 = load i32, ptr %14, align 4
  %235 = load i32, ptr %9, align 4
  %236 = mul nsw i32 %234, %235
  %237 = sext i32 %236 to i64
  %238 = getelementptr inbounds i8, ptr %233, i64 %237
  %239 = load i8, ptr %238, align 1
  %240 = zext i8 %239 to i32
  %241 = load i32, ptr %14, align 4
  %242 = and i32 %241, 7
  %243 = sext i32 %242 to i64
  %244 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %243
  %245 = load i8, ptr %244, align 1
  %246 = zext i8 %245 to i32
  %247 = sub nsw i32 %240, %246
  %248 = load i32, ptr %15, align 4
  %249 = add i32 %248, %247
  store i32 %249, ptr %15, align 4
  %250 = load ptr, ptr %6, align 8
  %251 = load i32, ptr %14, align 4
  %252 = load i32, ptr %9, align 4
  %253 = mul nsw i32 %251, %252
  %254 = sext i32 %253 to i64
  %255 = getelementptr inbounds i8, ptr %250, i64 %254
  %256 = load i8, ptr %255, align 1
  %257 = load i32, ptr %14, align 4
  %258 = load i32, ptr %10, align 4
  %259 = add i32 %257, %258
  %260 = and i32 %259, 7
  %261 = zext i32 %260 to i64
  %262 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %261
  store i8 %256, ptr %262, align 1
  %263 = load i32, ptr %15, align 4
  %264 = load i32, ptr %10, align 4
  %265 = udiv i32 %263, %264
  %266 = trunc i32 %265 to i8
  %267 = load ptr, ptr %6, align 8
  %268 = load i32, ptr %14, align 4
  %269 = load i32, ptr %9, align 4
  %270 = mul nsw i32 %268, %269
  %271 = sext i32 %270 to i64
  %272 = getelementptr inbounds i8, ptr %267, i64 %271
  store i8 %266, ptr %272, align 1
  br label %273

273:                                              ; preds = %232
  %274 = load i32, ptr %14, align 4
  %275 = add nsw i32 %274, 1
  store i32 %275, ptr %14, align 4
  br label %228, !llvm.loop !40

276:                                              ; preds = %228
  br label %277

277:                                              ; preds = %276, %226, %177, %128, %79
  br label %278

278:                                              ; preds = %301, %277
  %279 = load i32, ptr %14, align 4
  %280 = load i32, ptr %8, align 4
  %281 = icmp slt i32 %279, %280
  br i1 %281, label %282, label %304

282:                                              ; preds = %278
  %283 = load i32, ptr %14, align 4
  %284 = and i32 %283, 7
  %285 = sext i32 %284 to i64
  %286 = getelementptr inbounds [8 x i8], ptr %11, i64 0, i64 %285
  %287 = load i8, ptr %286, align 1
  %288 = zext i8 %287 to i32
  %289 = load i32, ptr %15, align 4
  %290 = sub i32 %289, %288
  store i32 %290, ptr %15, align 4
  %291 = load i32, ptr %15, align 4
  %292 = load i32, ptr %10, align 4
  %293 = udiv i32 %291, %292
  %294 = trunc i32 %293 to i8
  %295 = load ptr, ptr %6, align 8
  %296 = load i32, ptr %14, align 4
  %297 = load i32, ptr %9, align 4
  %298 = mul nsw i32 %296, %297
  %299 = sext i32 %298 to i64
  %300 = getelementptr inbounds i8, ptr %295, i64 %299
  store i8 %294, ptr %300, align 1
  br label %301

301:                                              ; preds = %282
  %302 = load i32, ptr %14, align 4
  %303 = add nsw i32 %302, 1
  store i32 %303, ptr %14, align 4
  br label %278, !llvm.loop !41

304:                                              ; preds = %278
  %305 = load ptr, ptr %6, align 8
  %306 = getelementptr inbounds i8, ptr %305, i64 1
  store ptr %306, ptr %6, align 8
  br label %307

307:                                              ; preds = %304
  %308 = load i32, ptr %13, align 4
  %309 = add nsw i32 %308, 1
  store i32 %309, ptr %13, align 4
  br label %21, !llvm.loop !42

310:                                              ; preds = %21
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stbtt__oversample_shift(i32 noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  %4 = load i32, ptr %3, align 4
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  store float 0.000000e+00, ptr %2, align 4
  br label %16

7:                                                ; preds = %1
  %8 = load i32, ptr %3, align 4
  %9 = sub nsw i32 %8, 1
  %10 = sub nsw i32 0, %9
  %11 = sitofp i32 %10 to float
  %12 = load i32, ptr %3, align 4
  %13 = sitofp i32 %12 to float
  %14 = fmul float 2.000000e+00, %13
  %15 = fdiv float %11, %14
  store float %15, ptr %2, align 4
  br label %16

16:                                               ; preds = %7, %6
  %17 = load float, ptr %2, align 4
  ret float %17
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_PackFontRangesRenderIntoRects(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca float, align 4
  %25 = alloca ptr, align 8
  %26 = alloca ptr, align 8
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  store i32 -1, ptr %14, align 4
  store i32 -1, ptr %15, align 4
  store i32 1, ptr %16, align 4
  %36 = load ptr, ptr %6, align 8
  %37 = getelementptr inbounds %struct.stbtt_pack_context, ptr %36, i32 0, i32 7
  %38 = load i32, ptr %37, align 4
  store i32 %38, ptr %17, align 4
  %39 = load ptr, ptr %6, align 8
  %40 = getelementptr inbounds %struct.stbtt_pack_context, ptr %39, i32 0, i32 8
  %41 = load i32, ptr %40, align 8
  store i32 %41, ptr %18, align 4
  store i32 0, ptr %13, align 4
  store i32 0, ptr %11, align 4
  br label %42

42:                                               ; preds = %464, %5
  %43 = load i32, ptr %11, align 4
  %44 = load i32, ptr %9, align 4
  %45 = icmp slt i32 %43, %44
  br i1 %45, label %46, label %467

46:                                               ; preds = %42
  %47 = load ptr, ptr %8, align 8
  %48 = load i32, ptr %11, align 4
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds %struct.stbtt_pack_range, ptr %47, i64 %49
  %51 = getelementptr inbounds %struct.stbtt_pack_range, ptr %50, i32 0, i32 0
  %52 = load float, ptr %51, align 8
  store float %52, ptr %19, align 4
  %53 = load float, ptr %19, align 4
  %54 = fcmp ogt float %53, 0.000000e+00
  br i1 %54, label %55, label %59

55:                                               ; preds = %46
  %56 = load ptr, ptr %7, align 8
  %57 = load float, ptr %19, align 4
  %58 = call float @stbtt_ScaleForPixelHeight(ptr noundef %56, float noundef %57) #5
  br label %64

59:                                               ; preds = %46
  %60 = load ptr, ptr %7, align 8
  %61 = load float, ptr %19, align 4
  %62 = fneg float %61
  %63 = call float @stbtt_ScaleForMappingEmToPixels(ptr noundef %60, float noundef %62) #5
  br label %64

64:                                               ; preds = %59, %55
  %65 = phi float [ %58, %55 ], [ %63, %59 ]
  store float %65, ptr %20, align 4
  %66 = load ptr, ptr %8, align 8
  %67 = load i32, ptr %11, align 4
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds %struct.stbtt_pack_range, ptr %66, i64 %68
  %70 = getelementptr inbounds %struct.stbtt_pack_range, ptr %69, i32 0, i32 5
  %71 = load i8, ptr %70, align 8
  %72 = zext i8 %71 to i32
  %73 = load ptr, ptr %6, align 8
  %74 = getelementptr inbounds %struct.stbtt_pack_context, ptr %73, i32 0, i32 7
  store i32 %72, ptr %74, align 4
  %75 = load ptr, ptr %8, align 8
  %76 = load i32, ptr %11, align 4
  %77 = sext i32 %76 to i64
  %78 = getelementptr inbounds %struct.stbtt_pack_range, ptr %75, i64 %77
  %79 = getelementptr inbounds %struct.stbtt_pack_range, ptr %78, i32 0, i32 6
  %80 = load i8, ptr %79, align 1
  %81 = zext i8 %80 to i32
  %82 = load ptr, ptr %6, align 8
  %83 = getelementptr inbounds %struct.stbtt_pack_context, ptr %82, i32 0, i32 8
  store i32 %81, ptr %83, align 8
  %84 = load ptr, ptr %6, align 8
  %85 = getelementptr inbounds %struct.stbtt_pack_context, ptr %84, i32 0, i32 7
  %86 = load i32, ptr %85, align 4
  %87 = uitofp i32 %86 to float
  %88 = fdiv float 1.000000e+00, %87
  store float %88, ptr %21, align 4
  %89 = load ptr, ptr %6, align 8
  %90 = getelementptr inbounds %struct.stbtt_pack_context, ptr %89, i32 0, i32 8
  %91 = load i32, ptr %90, align 8
  %92 = uitofp i32 %91 to float
  %93 = fdiv float 1.000000e+00, %92
  store float %93, ptr %22, align 4
  %94 = load ptr, ptr %6, align 8
  %95 = getelementptr inbounds %struct.stbtt_pack_context, ptr %94, i32 0, i32 7
  %96 = load i32, ptr %95, align 4
  %97 = call float @stbtt__oversample_shift(i32 noundef %96) #5
  store float %97, ptr %23, align 4
  %98 = load ptr, ptr %6, align 8
  %99 = getelementptr inbounds %struct.stbtt_pack_context, ptr %98, i32 0, i32 8
  %100 = load i32, ptr %99, align 8
  %101 = call float @stbtt__oversample_shift(i32 noundef %100) #5
  store float %101, ptr %24, align 4
  store i32 0, ptr %12, align 4
  br label %102

102:                                              ; preds = %460, %64
  %103 = load i32, ptr %12, align 4
  %104 = load ptr, ptr %8, align 8
  %105 = load i32, ptr %11, align 4
  %106 = sext i32 %105 to i64
  %107 = getelementptr inbounds %struct.stbtt_pack_range, ptr %104, i64 %106
  %108 = getelementptr inbounds %struct.stbtt_pack_range, ptr %107, i32 0, i32 3
  %109 = load i32, ptr %108, align 8
  %110 = icmp slt i32 %103, %109
  br i1 %110, label %111, label %463

111:                                              ; preds = %102
  %112 = load ptr, ptr %10, align 8
  %113 = load i32, ptr %13, align 4
  %114 = sext i32 %113 to i64
  %115 = getelementptr inbounds %struct.stbrp_rect, ptr %112, i64 %114
  store ptr %115, ptr %25, align 8
  %116 = load ptr, ptr %25, align 8
  %117 = getelementptr inbounds %struct.stbrp_rect, ptr %116, i32 0, i32 5
  %118 = load i32, ptr %117, align 4
  %119 = icmp ne i32 %118, 0
  br i1 %119, label %120, label %411

120:                                              ; preds = %111
  %121 = load ptr, ptr %25, align 8
  %122 = getelementptr inbounds %struct.stbrp_rect, ptr %121, i32 0, i32 3
  %123 = load i32, ptr %122, align 4
  %124 = icmp ne i32 %123, 0
  br i1 %124, label %125, label %411

125:                                              ; preds = %120
  %126 = load ptr, ptr %25, align 8
  %127 = getelementptr inbounds %struct.stbrp_rect, ptr %126, i32 0, i32 4
  %128 = load i32, ptr %127, align 4
  %129 = icmp ne i32 %128, 0
  br i1 %129, label %130, label %411

130:                                              ; preds = %125
  %131 = load ptr, ptr %8, align 8
  %132 = load i32, ptr %11, align 4
  %133 = sext i32 %132 to i64
  %134 = getelementptr inbounds %struct.stbtt_pack_range, ptr %131, i64 %133
  %135 = getelementptr inbounds %struct.stbtt_pack_range, ptr %134, i32 0, i32 4
  %136 = load ptr, ptr %135, align 8
  %137 = load i32, ptr %12, align 4
  %138 = sext i32 %137 to i64
  %139 = getelementptr inbounds %struct.stbtt_packedchar, ptr %136, i64 %138
  store ptr %139, ptr %26, align 8
  %140 = load ptr, ptr %8, align 8
  %141 = load i32, ptr %11, align 4
  %142 = sext i32 %141 to i64
  %143 = getelementptr inbounds %struct.stbtt_pack_range, ptr %140, i64 %142
  %144 = getelementptr inbounds %struct.stbtt_pack_range, ptr %143, i32 0, i32 2
  %145 = load ptr, ptr %144, align 8
  %146 = icmp eq ptr %145, null
  br i1 %146, label %147, label %156

147:                                              ; preds = %130
  %148 = load ptr, ptr %8, align 8
  %149 = load i32, ptr %11, align 4
  %150 = sext i32 %149 to i64
  %151 = getelementptr inbounds %struct.stbtt_pack_range, ptr %148, i64 %150
  %152 = getelementptr inbounds %struct.stbtt_pack_range, ptr %151, i32 0, i32 1
  %153 = load i32, ptr %152, align 4
  %154 = load i32, ptr %12, align 4
  %155 = add nsw i32 %153, %154
  br label %167

156:                                              ; preds = %130
  %157 = load ptr, ptr %8, align 8
  %158 = load i32, ptr %11, align 4
  %159 = sext i32 %158 to i64
  %160 = getelementptr inbounds %struct.stbtt_pack_range, ptr %157, i64 %159
  %161 = getelementptr inbounds %struct.stbtt_pack_range, ptr %160, i32 0, i32 2
  %162 = load ptr, ptr %161, align 8
  %163 = load i32, ptr %12, align 4
  %164 = sext i32 %163 to i64
  %165 = getelementptr inbounds i32, ptr %162, i64 %164
  %166 = load i32, ptr %165, align 4
  br label %167

167:                                              ; preds = %156, %147
  %168 = phi i32 [ %155, %147 ], [ %166, %156 ]
  store i32 %168, ptr %33, align 4
  %169 = load ptr, ptr %7, align 8
  %170 = load i32, ptr %33, align 4
  %171 = call i32 @stbtt_FindGlyphIndex(ptr noundef %169, i32 noundef %170) #5
  store i32 %171, ptr %34, align 4
  %172 = load ptr, ptr %6, align 8
  %173 = getelementptr inbounds %struct.stbtt_pack_context, ptr %172, i32 0, i32 5
  %174 = load i32, ptr %173, align 4
  store i32 %174, ptr %35, align 4
  %175 = load i32, ptr %35, align 4
  %176 = load ptr, ptr %25, align 8
  %177 = getelementptr inbounds %struct.stbrp_rect, ptr %176, i32 0, i32 0
  %178 = load i32, ptr %177, align 4
  %179 = add nsw i32 %178, %175
  store i32 %179, ptr %177, align 4
  %180 = load i32, ptr %35, align 4
  %181 = load ptr, ptr %25, align 8
  %182 = getelementptr inbounds %struct.stbrp_rect, ptr %181, i32 0, i32 1
  %183 = load i32, ptr %182, align 4
  %184 = add nsw i32 %183, %180
  store i32 %184, ptr %182, align 4
  %185 = load i32, ptr %35, align 4
  %186 = load ptr, ptr %25, align 8
  %187 = getelementptr inbounds %struct.stbrp_rect, ptr %186, i32 0, i32 3
  %188 = load i32, ptr %187, align 4
  %189 = sub nsw i32 %188, %185
  store i32 %189, ptr %187, align 4
  %190 = load i32, ptr %35, align 4
  %191 = load ptr, ptr %25, align 8
  %192 = getelementptr inbounds %struct.stbrp_rect, ptr %191, i32 0, i32 4
  %193 = load i32, ptr %192, align 4
  %194 = sub nsw i32 %193, %190
  store i32 %194, ptr %192, align 4
  %195 = load ptr, ptr %7, align 8
  %196 = load i32, ptr %34, align 4
  call void @stbtt_GetGlyphHMetrics(ptr noundef %195, i32 noundef %196, ptr noundef %27, ptr noundef %28) #5
  %197 = load ptr, ptr %7, align 8
  %198 = load i32, ptr %34, align 4
  %199 = load float, ptr %20, align 4
  %200 = load ptr, ptr %6, align 8
  %201 = getelementptr inbounds %struct.stbtt_pack_context, ptr %200, i32 0, i32 7
  %202 = load i32, ptr %201, align 4
  %203 = uitofp i32 %202 to float
  %204 = fmul float %199, %203
  %205 = load float, ptr %20, align 4
  %206 = load ptr, ptr %6, align 8
  %207 = getelementptr inbounds %struct.stbtt_pack_context, ptr %206, i32 0, i32 8
  %208 = load i32, ptr %207, align 8
  %209 = uitofp i32 %208 to float
  %210 = fmul float %205, %209
  call void @stbtt_GetGlyphBitmapBox(ptr noundef %197, i32 noundef %198, float noundef %204, float noundef %210, ptr noundef %29, ptr noundef %30, ptr noundef %31, ptr noundef %32) #5
  %211 = load ptr, ptr %7, align 8
  %212 = load ptr, ptr %6, align 8
  %213 = getelementptr inbounds %struct.stbtt_pack_context, ptr %212, i32 0, i32 9
  %214 = load ptr, ptr %213, align 8
  %215 = load ptr, ptr %25, align 8
  %216 = getelementptr inbounds %struct.stbrp_rect, ptr %215, i32 0, i32 0
  %217 = load i32, ptr %216, align 4
  %218 = sext i32 %217 to i64
  %219 = getelementptr inbounds i8, ptr %214, i64 %218
  %220 = load ptr, ptr %25, align 8
  %221 = getelementptr inbounds %struct.stbrp_rect, ptr %220, i32 0, i32 1
  %222 = load i32, ptr %221, align 4
  %223 = load ptr, ptr %6, align 8
  %224 = getelementptr inbounds %struct.stbtt_pack_context, ptr %223, i32 0, i32 4
  %225 = load i32, ptr %224, align 8
  %226 = mul nsw i32 %222, %225
  %227 = sext i32 %226 to i64
  %228 = getelementptr inbounds i8, ptr %219, i64 %227
  %229 = load ptr, ptr %25, align 8
  %230 = getelementptr inbounds %struct.stbrp_rect, ptr %229, i32 0, i32 3
  %231 = load i32, ptr %230, align 4
  %232 = load ptr, ptr %6, align 8
  %233 = getelementptr inbounds %struct.stbtt_pack_context, ptr %232, i32 0, i32 7
  %234 = load i32, ptr %233, align 4
  %235 = sub i32 %231, %234
  %236 = add i32 %235, 1
  %237 = load ptr, ptr %25, align 8
  %238 = getelementptr inbounds %struct.stbrp_rect, ptr %237, i32 0, i32 4
  %239 = load i32, ptr %238, align 4
  %240 = load ptr, ptr %6, align 8
  %241 = getelementptr inbounds %struct.stbtt_pack_context, ptr %240, i32 0, i32 8
  %242 = load i32, ptr %241, align 8
  %243 = sub i32 %239, %242
  %244 = add i32 %243, 1
  %245 = load ptr, ptr %6, align 8
  %246 = getelementptr inbounds %struct.stbtt_pack_context, ptr %245, i32 0, i32 4
  %247 = load i32, ptr %246, align 8
  %248 = load float, ptr %20, align 4
  %249 = load ptr, ptr %6, align 8
  %250 = getelementptr inbounds %struct.stbtt_pack_context, ptr %249, i32 0, i32 7
  %251 = load i32, ptr %250, align 4
  %252 = uitofp i32 %251 to float
  %253 = fmul float %248, %252
  %254 = load float, ptr %20, align 4
  %255 = load ptr, ptr %6, align 8
  %256 = getelementptr inbounds %struct.stbtt_pack_context, ptr %255, i32 0, i32 8
  %257 = load i32, ptr %256, align 8
  %258 = uitofp i32 %257 to float
  %259 = fmul float %254, %258
  %260 = load i32, ptr %34, align 4
  call void @stbtt_MakeGlyphBitmapSubpixel(ptr noundef %211, ptr noundef %228, i32 noundef %236, i32 noundef %244, i32 noundef %247, float noundef %253, float noundef %259, float noundef 0.000000e+00, float noundef 0.000000e+00, i32 noundef %260) #5
  %261 = load ptr, ptr %6, align 8
  %262 = getelementptr inbounds %struct.stbtt_pack_context, ptr %261, i32 0, i32 7
  %263 = load i32, ptr %262, align 4
  %264 = icmp ugt i32 %263, 1
  br i1 %264, label %265, label %295

265:                                              ; preds = %167
  %266 = load ptr, ptr %6, align 8
  %267 = getelementptr inbounds %struct.stbtt_pack_context, ptr %266, i32 0, i32 9
  %268 = load ptr, ptr %267, align 8
  %269 = load ptr, ptr %25, align 8
  %270 = getelementptr inbounds %struct.stbrp_rect, ptr %269, i32 0, i32 0
  %271 = load i32, ptr %270, align 4
  %272 = sext i32 %271 to i64
  %273 = getelementptr inbounds i8, ptr %268, i64 %272
  %274 = load ptr, ptr %25, align 8
  %275 = getelementptr inbounds %struct.stbrp_rect, ptr %274, i32 0, i32 1
  %276 = load i32, ptr %275, align 4
  %277 = load ptr, ptr %6, align 8
  %278 = getelementptr inbounds %struct.stbtt_pack_context, ptr %277, i32 0, i32 4
  %279 = load i32, ptr %278, align 8
  %280 = mul nsw i32 %276, %279
  %281 = sext i32 %280 to i64
  %282 = getelementptr inbounds i8, ptr %273, i64 %281
  %283 = load ptr, ptr %25, align 8
  %284 = getelementptr inbounds %struct.stbrp_rect, ptr %283, i32 0, i32 3
  %285 = load i32, ptr %284, align 4
  %286 = load ptr, ptr %25, align 8
  %287 = getelementptr inbounds %struct.stbrp_rect, ptr %286, i32 0, i32 4
  %288 = load i32, ptr %287, align 4
  %289 = load ptr, ptr %6, align 8
  %290 = getelementptr inbounds %struct.stbtt_pack_context, ptr %289, i32 0, i32 4
  %291 = load i32, ptr %290, align 8
  %292 = load ptr, ptr %6, align 8
  %293 = getelementptr inbounds %struct.stbtt_pack_context, ptr %292, i32 0, i32 7
  %294 = load i32, ptr %293, align 4
  call void @stbtt__h_prefilter(ptr noundef %282, i32 noundef %285, i32 noundef %288, i32 noundef %291, i32 noundef %294) #5
  br label %295

295:                                              ; preds = %265, %167
  %296 = load ptr, ptr %6, align 8
  %297 = getelementptr inbounds %struct.stbtt_pack_context, ptr %296, i32 0, i32 8
  %298 = load i32, ptr %297, align 8
  %299 = icmp ugt i32 %298, 1
  br i1 %299, label %300, label %330

300:                                              ; preds = %295
  %301 = load ptr, ptr %6, align 8
  %302 = getelementptr inbounds %struct.stbtt_pack_context, ptr %301, i32 0, i32 9
  %303 = load ptr, ptr %302, align 8
  %304 = load ptr, ptr %25, align 8
  %305 = getelementptr inbounds %struct.stbrp_rect, ptr %304, i32 0, i32 0
  %306 = load i32, ptr %305, align 4
  %307 = sext i32 %306 to i64
  %308 = getelementptr inbounds i8, ptr %303, i64 %307
  %309 = load ptr, ptr %25, align 8
  %310 = getelementptr inbounds %struct.stbrp_rect, ptr %309, i32 0, i32 1
  %311 = load i32, ptr %310, align 4
  %312 = load ptr, ptr %6, align 8
  %313 = getelementptr inbounds %struct.stbtt_pack_context, ptr %312, i32 0, i32 4
  %314 = load i32, ptr %313, align 8
  %315 = mul nsw i32 %311, %314
  %316 = sext i32 %315 to i64
  %317 = getelementptr inbounds i8, ptr %308, i64 %316
  %318 = load ptr, ptr %25, align 8
  %319 = getelementptr inbounds %struct.stbrp_rect, ptr %318, i32 0, i32 3
  %320 = load i32, ptr %319, align 4
  %321 = load ptr, ptr %25, align 8
  %322 = getelementptr inbounds %struct.stbrp_rect, ptr %321, i32 0, i32 4
  %323 = load i32, ptr %322, align 4
  %324 = load ptr, ptr %6, align 8
  %325 = getelementptr inbounds %struct.stbtt_pack_context, ptr %324, i32 0, i32 4
  %326 = load i32, ptr %325, align 8
  %327 = load ptr, ptr %6, align 8
  %328 = getelementptr inbounds %struct.stbtt_pack_context, ptr %327, i32 0, i32 8
  %329 = load i32, ptr %328, align 8
  call void @stbtt__v_prefilter(ptr noundef %317, i32 noundef %320, i32 noundef %323, i32 noundef %326, i32 noundef %329) #5
  br label %330

330:                                              ; preds = %300, %295
  %331 = load ptr, ptr %25, align 8
  %332 = getelementptr inbounds %struct.stbrp_rect, ptr %331, i32 0, i32 0
  %333 = load i32, ptr %332, align 4
  %334 = trunc i32 %333 to i16
  %335 = load ptr, ptr %26, align 8
  %336 = getelementptr inbounds %struct.stbtt_packedchar, ptr %335, i32 0, i32 0
  store i16 %334, ptr %336, align 4
  %337 = load ptr, ptr %25, align 8
  %338 = getelementptr inbounds %struct.stbrp_rect, ptr %337, i32 0, i32 1
  %339 = load i32, ptr %338, align 4
  %340 = trunc i32 %339 to i16
  %341 = load ptr, ptr %26, align 8
  %342 = getelementptr inbounds %struct.stbtt_packedchar, ptr %341, i32 0, i32 1
  store i16 %340, ptr %342, align 2
  %343 = load ptr, ptr %25, align 8
  %344 = getelementptr inbounds %struct.stbrp_rect, ptr %343, i32 0, i32 0
  %345 = load i32, ptr %344, align 4
  %346 = load ptr, ptr %25, align 8
  %347 = getelementptr inbounds %struct.stbrp_rect, ptr %346, i32 0, i32 3
  %348 = load i32, ptr %347, align 4
  %349 = add nsw i32 %345, %348
  %350 = trunc i32 %349 to i16
  %351 = load ptr, ptr %26, align 8
  %352 = getelementptr inbounds %struct.stbtt_packedchar, ptr %351, i32 0, i32 2
  store i16 %350, ptr %352, align 4
  %353 = load ptr, ptr %25, align 8
  %354 = getelementptr inbounds %struct.stbrp_rect, ptr %353, i32 0, i32 1
  %355 = load i32, ptr %354, align 4
  %356 = load ptr, ptr %25, align 8
  %357 = getelementptr inbounds %struct.stbrp_rect, ptr %356, i32 0, i32 4
  %358 = load i32, ptr %357, align 4
  %359 = add nsw i32 %355, %358
  %360 = trunc i32 %359 to i16
  %361 = load ptr, ptr %26, align 8
  %362 = getelementptr inbounds %struct.stbtt_packedchar, ptr %361, i32 0, i32 3
  store i16 %360, ptr %362, align 2
  %363 = load float, ptr %20, align 4
  %364 = load i32, ptr %27, align 4
  %365 = sitofp i32 %364 to float
  %366 = fmul float %363, %365
  %367 = load ptr, ptr %26, align 8
  %368 = getelementptr inbounds %struct.stbtt_packedchar, ptr %367, i32 0, i32 6
  store float %366, ptr %368, align 4
  %369 = load i32, ptr %29, align 4
  %370 = sitofp i32 %369 to float
  %371 = load float, ptr %21, align 4
  %372 = load float, ptr %23, align 4
  %373 = call float @llvm.fmuladd.f32(float %370, float %371, float %372)
  %374 = load ptr, ptr %26, align 8
  %375 = getelementptr inbounds %struct.stbtt_packedchar, ptr %374, i32 0, i32 4
  store float %373, ptr %375, align 4
  %376 = load i32, ptr %30, align 4
  %377 = sitofp i32 %376 to float
  %378 = load float, ptr %22, align 4
  %379 = load float, ptr %24, align 4
  %380 = call float @llvm.fmuladd.f32(float %377, float %378, float %379)
  %381 = load ptr, ptr %26, align 8
  %382 = getelementptr inbounds %struct.stbtt_packedchar, ptr %381, i32 0, i32 5
  store float %380, ptr %382, align 4
  %383 = load i32, ptr %29, align 4
  %384 = load ptr, ptr %25, align 8
  %385 = getelementptr inbounds %struct.stbrp_rect, ptr %384, i32 0, i32 3
  %386 = load i32, ptr %385, align 4
  %387 = add nsw i32 %383, %386
  %388 = sitofp i32 %387 to float
  %389 = load float, ptr %21, align 4
  %390 = load float, ptr %23, align 4
  %391 = call float @llvm.fmuladd.f32(float %388, float %389, float %390)
  %392 = load ptr, ptr %26, align 8
  %393 = getelementptr inbounds %struct.stbtt_packedchar, ptr %392, i32 0, i32 7
  store float %391, ptr %393, align 4
  %394 = load i32, ptr %30, align 4
  %395 = load ptr, ptr %25, align 8
  %396 = getelementptr inbounds %struct.stbrp_rect, ptr %395, i32 0, i32 4
  %397 = load i32, ptr %396, align 4
  %398 = add nsw i32 %394, %397
  %399 = sitofp i32 %398 to float
  %400 = load float, ptr %22, align 4
  %401 = load float, ptr %24, align 4
  %402 = call float @llvm.fmuladd.f32(float %399, float %400, float %401)
  %403 = load ptr, ptr %26, align 8
  %404 = getelementptr inbounds %struct.stbtt_packedchar, ptr %403, i32 0, i32 8
  store float %402, ptr %404, align 4
  %405 = load i32, ptr %34, align 4
  %406 = icmp eq i32 %405, 0
  br i1 %406, label %407, label %410

407:                                              ; preds = %330
  %408 = load i32, ptr %11, align 4
  store i32 %408, ptr %14, align 4
  %409 = load i32, ptr %12, align 4
  store i32 %409, ptr %15, align 4
  br label %410

410:                                              ; preds = %407, %330
  br label %457

411:                                              ; preds = %125, %120, %111
  %412 = load ptr, ptr %6, align 8
  %413 = getelementptr inbounds %struct.stbtt_pack_context, ptr %412, i32 0, i32 6
  %414 = load i32, ptr %413, align 8
  %415 = icmp ne i32 %414, 0
  br i1 %415, label %416, label %417

416:                                              ; preds = %411
  store i32 0, ptr %16, align 4
  br label %456

417:                                              ; preds = %411
  %418 = load ptr, ptr %25, align 8
  %419 = getelementptr inbounds %struct.stbrp_rect, ptr %418, i32 0, i32 5
  %420 = load i32, ptr %419, align 4
  %421 = icmp ne i32 %420, 0
  br i1 %421, label %422, label %454

422:                                              ; preds = %417
  %423 = load ptr, ptr %25, align 8
  %424 = getelementptr inbounds %struct.stbrp_rect, ptr %423, i32 0, i32 3
  %425 = load i32, ptr %424, align 4
  %426 = icmp eq i32 %425, 0
  br i1 %426, label %427, label %454

427:                                              ; preds = %422
  %428 = load ptr, ptr %25, align 8
  %429 = getelementptr inbounds %struct.stbrp_rect, ptr %428, i32 0, i32 4
  %430 = load i32, ptr %429, align 4
  %431 = icmp eq i32 %430, 0
  br i1 %431, label %432, label %454

432:                                              ; preds = %427
  %433 = load i32, ptr %15, align 4
  %434 = icmp sge i32 %433, 0
  br i1 %434, label %435, label %454

435:                                              ; preds = %432
  %436 = load ptr, ptr %8, align 8
  %437 = load i32, ptr %11, align 4
  %438 = sext i32 %437 to i64
  %439 = getelementptr inbounds %struct.stbtt_pack_range, ptr %436, i64 %438
  %440 = getelementptr inbounds %struct.stbtt_pack_range, ptr %439, i32 0, i32 4
  %441 = load ptr, ptr %440, align 8
  %442 = load i32, ptr %12, align 4
  %443 = sext i32 %442 to i64
  %444 = getelementptr inbounds %struct.stbtt_packedchar, ptr %441, i64 %443
  %445 = load ptr, ptr %8, align 8
  %446 = load i32, ptr %14, align 4
  %447 = sext i32 %446 to i64
  %448 = getelementptr inbounds %struct.stbtt_pack_range, ptr %445, i64 %447
  %449 = getelementptr inbounds %struct.stbtt_pack_range, ptr %448, i32 0, i32 4
  %450 = load ptr, ptr %449, align 8
  %451 = load i32, ptr %15, align 4
  %452 = sext i32 %451 to i64
  %453 = getelementptr inbounds %struct.stbtt_packedchar, ptr %450, i64 %452
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %444, ptr align 4 %453, i64 28, i1 false)
  br label %455

454:                                              ; preds = %432, %427, %422, %417
  store i32 0, ptr %16, align 4
  br label %455

455:                                              ; preds = %454, %435
  br label %456

456:                                              ; preds = %455, %416
  br label %457

457:                                              ; preds = %456, %410
  %458 = load i32, ptr %13, align 4
  %459 = add nsw i32 %458, 1
  store i32 %459, ptr %13, align 4
  br label %460

460:                                              ; preds = %457
  %461 = load i32, ptr %12, align 4
  %462 = add nsw i32 %461, 1
  store i32 %462, ptr %12, align 4
  br label %102, !llvm.loop !43

463:                                              ; preds = %102
  br label %464

464:                                              ; preds = %463
  %465 = load i32, ptr %11, align 4
  %466 = add nsw i32 %465, 1
  store i32 %466, ptr %11, align 4
  br label %42, !llvm.loop !44

467:                                              ; preds = %42
  %468 = load i32, ptr %17, align 4
  %469 = load ptr, ptr %6, align 8
  %470 = getelementptr inbounds %struct.stbtt_pack_context, ptr %469, i32 0, i32 7
  store i32 %468, ptr %470, align 4
  %471 = load i32, ptr %18, align 4
  %472 = load ptr, ptr %6, align 8
  %473 = getelementptr inbounds %struct.stbtt_pack_context, ptr %472, i32 0, i32 8
  store i32 %471, ptr %473, align 8
  %474 = load i32, ptr %16, align 4
  ret i32 %474
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_PackFontRangesPackRects(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  %8 = getelementptr inbounds %struct.stbtt_pack_context, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load i32, ptr %6, align 4
  call void @stbrp_pack_rects(ptr noundef %9, ptr noundef %10, i32 noundef %11) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbrp_pack_rects(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  store i32 0, ptr %7, align 4
  br label %8

8:                                                ; preds = %111, %3
  %9 = load i32, ptr %7, align 4
  %10 = load i32, ptr %6, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %12, label %114

12:                                               ; preds = %8
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stbrp_context, ptr %13, i32 0, i32 2
  %15 = load i32, ptr %14, align 4
  %16 = load ptr, ptr %5, align 8
  %17 = load i32, ptr %7, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds %struct.stbrp_rect, ptr %16, i64 %18
  %20 = getelementptr inbounds %struct.stbrp_rect, ptr %19, i32 0, i32 3
  %21 = load i32, ptr %20, align 4
  %22 = add nsw i32 %15, %21
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds %struct.stbrp_context, ptr %23, i32 0, i32 0
  %25 = load i32, ptr %24, align 4
  %26 = icmp sgt i32 %22, %25
  br i1 %26, label %27, label %35

27:                                               ; preds = %12
  %28 = load ptr, ptr %4, align 8
  %29 = getelementptr inbounds %struct.stbrp_context, ptr %28, i32 0, i32 2
  store i32 0, ptr %29, align 4
  %30 = load ptr, ptr %4, align 8
  %31 = getelementptr inbounds %struct.stbrp_context, ptr %30, i32 0, i32 4
  %32 = load i32, ptr %31, align 4
  %33 = load ptr, ptr %4, align 8
  %34 = getelementptr inbounds %struct.stbrp_context, ptr %33, i32 0, i32 3
  store i32 %32, ptr %34, align 4
  br label %35

35:                                               ; preds = %27, %12
  %36 = load ptr, ptr %4, align 8
  %37 = getelementptr inbounds %struct.stbrp_context, ptr %36, i32 0, i32 3
  %38 = load i32, ptr %37, align 4
  %39 = load ptr, ptr %5, align 8
  %40 = load i32, ptr %7, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds %struct.stbrp_rect, ptr %39, i64 %41
  %43 = getelementptr inbounds %struct.stbrp_rect, ptr %42, i32 0, i32 4
  %44 = load i32, ptr %43, align 4
  %45 = add nsw i32 %38, %44
  %46 = load ptr, ptr %4, align 8
  %47 = getelementptr inbounds %struct.stbrp_context, ptr %46, i32 0, i32 1
  %48 = load i32, ptr %47, align 4
  %49 = icmp sgt i32 %45, %48
  br i1 %49, label %50, label %51

50:                                               ; preds = %35
  br label %114

51:                                               ; preds = %35
  %52 = load ptr, ptr %4, align 8
  %53 = getelementptr inbounds %struct.stbrp_context, ptr %52, i32 0, i32 2
  %54 = load i32, ptr %53, align 4
  %55 = load ptr, ptr %5, align 8
  %56 = load i32, ptr %7, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds %struct.stbrp_rect, ptr %55, i64 %57
  %59 = getelementptr inbounds %struct.stbrp_rect, ptr %58, i32 0, i32 0
  store i32 %54, ptr %59, align 4
  %60 = load ptr, ptr %4, align 8
  %61 = getelementptr inbounds %struct.stbrp_context, ptr %60, i32 0, i32 3
  %62 = load i32, ptr %61, align 4
  %63 = load ptr, ptr %5, align 8
  %64 = load i32, ptr %7, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds %struct.stbrp_rect, ptr %63, i64 %65
  %67 = getelementptr inbounds %struct.stbrp_rect, ptr %66, i32 0, i32 1
  store i32 %62, ptr %67, align 4
  %68 = load ptr, ptr %5, align 8
  %69 = load i32, ptr %7, align 4
  %70 = sext i32 %69 to i64
  %71 = getelementptr inbounds %struct.stbrp_rect, ptr %68, i64 %70
  %72 = getelementptr inbounds %struct.stbrp_rect, ptr %71, i32 0, i32 5
  store i32 1, ptr %72, align 4
  %73 = load ptr, ptr %5, align 8
  %74 = load i32, ptr %7, align 4
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds %struct.stbrp_rect, ptr %73, i64 %75
  %77 = getelementptr inbounds %struct.stbrp_rect, ptr %76, i32 0, i32 3
  %78 = load i32, ptr %77, align 4
  %79 = load ptr, ptr %4, align 8
  %80 = getelementptr inbounds %struct.stbrp_context, ptr %79, i32 0, i32 2
  %81 = load i32, ptr %80, align 4
  %82 = add nsw i32 %81, %78
  store i32 %82, ptr %80, align 4
  %83 = load ptr, ptr %4, align 8
  %84 = getelementptr inbounds %struct.stbrp_context, ptr %83, i32 0, i32 3
  %85 = load i32, ptr %84, align 4
  %86 = load ptr, ptr %5, align 8
  %87 = load i32, ptr %7, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds %struct.stbrp_rect, ptr %86, i64 %88
  %90 = getelementptr inbounds %struct.stbrp_rect, ptr %89, i32 0, i32 4
  %91 = load i32, ptr %90, align 4
  %92 = add nsw i32 %85, %91
  %93 = load ptr, ptr %4, align 8
  %94 = getelementptr inbounds %struct.stbrp_context, ptr %93, i32 0, i32 4
  %95 = load i32, ptr %94, align 4
  %96 = icmp sgt i32 %92, %95
  br i1 %96, label %97, label %110

97:                                               ; preds = %51
  %98 = load ptr, ptr %4, align 8
  %99 = getelementptr inbounds %struct.stbrp_context, ptr %98, i32 0, i32 3
  %100 = load i32, ptr %99, align 4
  %101 = load ptr, ptr %5, align 8
  %102 = load i32, ptr %7, align 4
  %103 = sext i32 %102 to i64
  %104 = getelementptr inbounds %struct.stbrp_rect, ptr %101, i64 %103
  %105 = getelementptr inbounds %struct.stbrp_rect, ptr %104, i32 0, i32 4
  %106 = load i32, ptr %105, align 4
  %107 = add nsw i32 %100, %106
  %108 = load ptr, ptr %4, align 8
  %109 = getelementptr inbounds %struct.stbrp_context, ptr %108, i32 0, i32 4
  store i32 %107, ptr %109, align 4
  br label %110

110:                                              ; preds = %97, %51
  br label %111

111:                                              ; preds = %110
  %112 = load i32, ptr %7, align 4
  %113 = add nsw i32 %112, 1
  store i32 %113, ptr %7, align 4
  br label %8, !llvm.loop !45

114:                                              ; preds = %50, %8
  br label %115

115:                                              ; preds = %125, %114
  %116 = load i32, ptr %7, align 4
  %117 = load i32, ptr %6, align 4
  %118 = icmp slt i32 %116, %117
  br i1 %118, label %119, label %128

119:                                              ; preds = %115
  %120 = load ptr, ptr %5, align 8
  %121 = load i32, ptr %7, align 4
  %122 = sext i32 %121 to i64
  %123 = getelementptr inbounds %struct.stbrp_rect, ptr %120, i64 %122
  %124 = getelementptr inbounds %struct.stbrp_rect, ptr %123, i32 0, i32 5
  store i32 0, ptr %124, align 4
  br label %125

125:                                              ; preds = %119
  %126 = load i32, ptr %7, align 4
  %127 = add nsw i32 %126, 1
  store i32 %127, ptr %7, align 4
  br label %115, !llvm.loop !46

128:                                              ; preds = %115
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_PackFontRanges(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, i32 noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca %struct.stbtt_fontinfo, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store ptr %3, ptr %10, align 8
  store i32 %4, ptr %11, align 4
  store i32 0, ptr %13, align 4
  br label %18

18:                                               ; preds = %77, %5
  %19 = load i32, ptr %13, align 4
  %20 = load i32, ptr %11, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %22, label %80

22:                                               ; preds = %18
  store i32 0, ptr %14, align 4
  br label %23

23:                                               ; preds = %73, %22
  %24 = load i32, ptr %14, align 4
  %25 = load ptr, ptr %10, align 8
  %26 = load i32, ptr %13, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds %struct.stbtt_pack_range, ptr %25, i64 %27
  %29 = getelementptr inbounds %struct.stbtt_pack_range, ptr %28, i32 0, i32 3
  %30 = load i32, ptr %29, align 8
  %31 = icmp slt i32 %24, %30
  br i1 %31, label %32, label %76

32:                                               ; preds = %23
  %33 = load ptr, ptr %10, align 8
  %34 = load i32, ptr %13, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds %struct.stbtt_pack_range, ptr %33, i64 %35
  %37 = getelementptr inbounds %struct.stbtt_pack_range, ptr %36, i32 0, i32 4
  %38 = load ptr, ptr %37, align 8
  %39 = load i32, ptr %14, align 4
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds %struct.stbtt_packedchar, ptr %38, i64 %40
  %42 = getelementptr inbounds %struct.stbtt_packedchar, ptr %41, i32 0, i32 3
  store i16 0, ptr %42, align 2
  %43 = load ptr, ptr %10, align 8
  %44 = load i32, ptr %13, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds %struct.stbtt_pack_range, ptr %43, i64 %45
  %47 = getelementptr inbounds %struct.stbtt_pack_range, ptr %46, i32 0, i32 4
  %48 = load ptr, ptr %47, align 8
  %49 = load i32, ptr %14, align 4
  %50 = sext i32 %49 to i64
  %51 = getelementptr inbounds %struct.stbtt_packedchar, ptr %48, i64 %50
  %52 = getelementptr inbounds %struct.stbtt_packedchar, ptr %51, i32 0, i32 2
  store i16 0, ptr %52, align 4
  %53 = load ptr, ptr %10, align 8
  %54 = load i32, ptr %13, align 4
  %55 = sext i32 %54 to i64
  %56 = getelementptr inbounds %struct.stbtt_pack_range, ptr %53, i64 %55
  %57 = getelementptr inbounds %struct.stbtt_pack_range, ptr %56, i32 0, i32 4
  %58 = load ptr, ptr %57, align 8
  %59 = load i32, ptr %14, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds %struct.stbtt_packedchar, ptr %58, i64 %60
  %62 = getelementptr inbounds %struct.stbtt_packedchar, ptr %61, i32 0, i32 1
  store i16 0, ptr %62, align 2
  %63 = load ptr, ptr %10, align 8
  %64 = load i32, ptr %13, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds %struct.stbtt_pack_range, ptr %63, i64 %65
  %67 = getelementptr inbounds %struct.stbtt_pack_range, ptr %66, i32 0, i32 4
  %68 = load ptr, ptr %67, align 8
  %69 = load i32, ptr %14, align 4
  %70 = sext i32 %69 to i64
  %71 = getelementptr inbounds %struct.stbtt_packedchar, ptr %68, i64 %70
  %72 = getelementptr inbounds %struct.stbtt_packedchar, ptr %71, i32 0, i32 0
  store i16 0, ptr %72, align 4
  br label %73

73:                                               ; preds = %32
  %74 = load i32, ptr %14, align 4
  %75 = add nsw i32 %74, 1
  store i32 %75, ptr %14, align 4
  br label %23, !llvm.loop !47

76:                                               ; preds = %23
  br label %77

77:                                               ; preds = %76
  %78 = load i32, ptr %13, align 4
  %79 = add nsw i32 %78, 1
  store i32 %79, ptr %13, align 4
  br label %18, !llvm.loop !48

80:                                               ; preds = %18
  store i32 0, ptr %15, align 4
  store i32 0, ptr %13, align 4
  br label %81

81:                                               ; preds = %94, %80
  %82 = load i32, ptr %13, align 4
  %83 = load i32, ptr %11, align 4
  %84 = icmp slt i32 %82, %83
  br i1 %84, label %85, label %97

85:                                               ; preds = %81
  %86 = load ptr, ptr %10, align 8
  %87 = load i32, ptr %13, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds %struct.stbtt_pack_range, ptr %86, i64 %88
  %90 = getelementptr inbounds %struct.stbtt_pack_range, ptr %89, i32 0, i32 3
  %91 = load i32, ptr %90, align 8
  %92 = load i32, ptr %15, align 4
  %93 = add nsw i32 %92, %91
  store i32 %93, ptr %15, align 4
  br label %94

94:                                               ; preds = %85
  %95 = load i32, ptr %13, align 4
  %96 = add nsw i32 %95, 1
  store i32 %96, ptr %13, align 4
  br label %81, !llvm.loop !49

97:                                               ; preds = %81
  %98 = load ptr, ptr %7, align 8
  %99 = getelementptr inbounds %struct.stbtt_pack_context, ptr %98, i32 0, i32 0
  %100 = load ptr, ptr %99, align 8
  %101 = load i32, ptr %15, align 4
  %102 = sext i32 %101 to i64
  %103 = mul i64 24, %102
  %104 = call ptr @malloc(i64 noundef %103) #5
  store ptr %104, ptr %17, align 8
  %105 = load ptr, ptr %17, align 8
  %106 = icmp eq ptr %105, null
  br i1 %106, label %107, label %108

107:                                              ; preds = %97
  store i32 0, ptr %6, align 4
  br label %136

108:                                              ; preds = %97
  %109 = load ptr, ptr %7, align 8
  %110 = getelementptr inbounds %struct.stbtt_pack_context, ptr %109, i32 0, i32 0
  %111 = load ptr, ptr %110, align 8
  %112 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %12, i32 0, i32 0
  store ptr %111, ptr %112, align 8
  %113 = load ptr, ptr %8, align 8
  %114 = load ptr, ptr %8, align 8
  %115 = load i32, ptr %9, align 4
  %116 = call i32 @stbtt_GetFontOffsetForIndex(ptr noundef %114, i32 noundef %115) #5
  %117 = call i32 @stbtt_InitFont(ptr noundef %12, ptr noundef %113, i32 noundef %116) #5
  %118 = load ptr, ptr %7, align 8
  %119 = load ptr, ptr %10, align 8
  %120 = load i32, ptr %11, align 4
  %121 = load ptr, ptr %17, align 8
  %122 = call i32 @stbtt_PackFontRangesGatherRects(ptr noundef %118, ptr noundef %12, ptr noundef %119, i32 noundef %120, ptr noundef %121) #5
  store i32 %122, ptr %15, align 4
  %123 = load ptr, ptr %7, align 8
  %124 = load ptr, ptr %17, align 8
  %125 = load i32, ptr %15, align 4
  call void @stbtt_PackFontRangesPackRects(ptr noundef %123, ptr noundef %124, i32 noundef %125) #5
  %126 = load ptr, ptr %7, align 8
  %127 = load ptr, ptr %10, align 8
  %128 = load i32, ptr %11, align 4
  %129 = load ptr, ptr %17, align 8
  %130 = call i32 @stbtt_PackFontRangesRenderIntoRects(ptr noundef %126, ptr noundef %12, ptr noundef %127, i32 noundef %128, ptr noundef %129) #5
  store i32 %130, ptr %16, align 4
  %131 = load ptr, ptr %7, align 8
  %132 = getelementptr inbounds %struct.stbtt_pack_context, ptr %131, i32 0, i32 0
  %133 = load ptr, ptr %132, align 8
  %134 = load ptr, ptr %17, align 8
  call void @free(ptr noundef %134) #5
  %135 = load i32, ptr %16, align 4
  store i32 %135, ptr %6, align 4
  br label %136

136:                                              ; preds = %108, %107
  %137 = load i32, ptr %6, align 4
  ret i32 %137
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_InitFont(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i32, ptr %6, align 4
  %10 = call i32 @stbtt_InitFont_internal(ptr noundef %7, ptr noundef %8, i32 noundef %9) #5
  ret i32 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetFontOffsetForIndex(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr %4, align 4
  %7 = call i32 @stbtt_GetFontOffsetForIndex_internal(ptr noundef %5, i32 noundef %6) #5
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_PackFontRange(ptr noundef %0, ptr noundef %1, i32 noundef %2, float noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca float, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca %struct.stbtt_pack_range, align 8
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store float %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  store ptr %6, ptr %14, align 8
  %16 = load i32, ptr %12, align 4
  %17 = getelementptr inbounds %struct.stbtt_pack_range, ptr %15, i32 0, i32 1
  store i32 %16, ptr %17, align 4
  %18 = getelementptr inbounds %struct.stbtt_pack_range, ptr %15, i32 0, i32 2
  store ptr null, ptr %18, align 8
  %19 = load i32, ptr %13, align 4
  %20 = getelementptr inbounds %struct.stbtt_pack_range, ptr %15, i32 0, i32 3
  store i32 %19, ptr %20, align 8
  %21 = load ptr, ptr %14, align 8
  %22 = getelementptr inbounds %struct.stbtt_pack_range, ptr %15, i32 0, i32 4
  store ptr %21, ptr %22, align 8
  %23 = load float, ptr %11, align 4
  %24 = getelementptr inbounds %struct.stbtt_pack_range, ptr %15, i32 0, i32 0
  store float %23, ptr %24, align 8
  %25 = load ptr, ptr %8, align 8
  %26 = load ptr, ptr %9, align 8
  %27 = load i32, ptr %10, align 4
  %28 = call i32 @stbtt_PackFontRanges(ptr noundef %25, ptr noundef %26, i32 noundef %27, ptr noundef %15, i32 noundef 1) #5
  ret i32 %28
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetScaledFontVMetrics(ptr noundef %0, i32 noundef %1, float noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca float, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca float, align 4
  %17 = alloca %struct.stbtt_fontinfo, align 8
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store float %2, ptr %9, align 4
  store ptr %3, ptr %10, align 8
  store ptr %4, ptr %11, align 8
  store ptr %5, ptr %12, align 8
  %18 = load ptr, ptr %7, align 8
  %19 = load ptr, ptr %7, align 8
  %20 = load i32, ptr %8, align 4
  %21 = call i32 @stbtt_GetFontOffsetForIndex(ptr noundef %19, i32 noundef %20) #5
  %22 = call i32 @stbtt_InitFont(ptr noundef %17, ptr noundef %18, i32 noundef %21) #5
  %23 = load float, ptr %9, align 4
  %24 = fcmp ogt float %23, 0.000000e+00
  br i1 %24, label %25, label %28

25:                                               ; preds = %6
  %26 = load float, ptr %9, align 4
  %27 = call float @stbtt_ScaleForPixelHeight(ptr noundef %17, float noundef %26) #5
  br label %32

28:                                               ; preds = %6
  %29 = load float, ptr %9, align 4
  %30 = fneg float %29
  %31 = call float @stbtt_ScaleForMappingEmToPixels(ptr noundef %17, float noundef %30) #5
  br label %32

32:                                               ; preds = %28, %25
  %33 = phi float [ %27, %25 ], [ %31, %28 ]
  store float %33, ptr %16, align 4
  call void @stbtt_GetFontVMetrics(ptr noundef %17, ptr noundef %13, ptr noundef %14, ptr noundef %15) #5
  %34 = load i32, ptr %13, align 4
  %35 = sitofp i32 %34 to float
  %36 = load float, ptr %16, align 4
  %37 = fmul float %35, %36
  %38 = load ptr, ptr %10, align 8
  store float %37, ptr %38, align 4
  %39 = load i32, ptr %14, align 4
  %40 = sitofp i32 %39 to float
  %41 = load float, ptr %16, align 4
  %42 = fmul float %40, %41
  %43 = load ptr, ptr %11, align 8
  store float %42, ptr %43, align 4
  %44 = load i32, ptr %15, align 4
  %45 = sitofp i32 %44 to float
  %46 = load float, ptr %16, align 4
  %47 = fmul float %45, %46
  %48 = load ptr, ptr %12, align 8
  store float %47, ptr %48, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_GetPackedQuad(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, i32 noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca ptr, align 8
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  store ptr %0, ptr %9, align 8
  store i32 %1, ptr %10, align 4
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  store i32 %7, ptr %16, align 4
  %22 = load i32, ptr %10, align 4
  %23 = sitofp i32 %22 to float
  %24 = fdiv float 1.000000e+00, %23
  store float %24, ptr %17, align 4
  %25 = load i32, ptr %11, align 4
  %26 = sitofp i32 %25 to float
  %27 = fdiv float 1.000000e+00, %26
  store float %27, ptr %18, align 4
  %28 = load ptr, ptr %9, align 8
  %29 = load i32, ptr %12, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds %struct.stbtt_packedchar, ptr %28, i64 %30
  store ptr %31, ptr %19, align 8
  %32 = load i32, ptr %16, align 4
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %34, label %85

34:                                               ; preds = %8
  %35 = load ptr, ptr %13, align 8
  %36 = load float, ptr %35, align 4
  %37 = load ptr, ptr %19, align 8
  %38 = getelementptr inbounds %struct.stbtt_packedchar, ptr %37, i32 0, i32 4
  %39 = load float, ptr %38, align 4
  %40 = fadd float %36, %39
  %41 = fadd float %40, 5.000000e-01
  %42 = fpext float %41 to double
  %43 = call double @floor(double noundef %42) #5
  %44 = fptosi double %43 to i32
  %45 = sitofp i32 %44 to float
  store float %45, ptr %20, align 4
  %46 = load ptr, ptr %14, align 8
  %47 = load float, ptr %46, align 4
  %48 = load ptr, ptr %19, align 8
  %49 = getelementptr inbounds %struct.stbtt_packedchar, ptr %48, i32 0, i32 5
  %50 = load float, ptr %49, align 4
  %51 = fadd float %47, %50
  %52 = fadd float %51, 5.000000e-01
  %53 = fpext float %52 to double
  %54 = call double @floor(double noundef %53) #5
  %55 = fptosi double %54 to i32
  %56 = sitofp i32 %55 to float
  store float %56, ptr %21, align 4
  %57 = load float, ptr %20, align 4
  %58 = load ptr, ptr %15, align 8
  %59 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %58, i32 0, i32 0
  store float %57, ptr %59, align 4
  %60 = load float, ptr %21, align 4
  %61 = load ptr, ptr %15, align 8
  %62 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %61, i32 0, i32 1
  store float %60, ptr %62, align 4
  %63 = load float, ptr %20, align 4
  %64 = load ptr, ptr %19, align 8
  %65 = getelementptr inbounds %struct.stbtt_packedchar, ptr %64, i32 0, i32 7
  %66 = load float, ptr %65, align 4
  %67 = fadd float %63, %66
  %68 = load ptr, ptr %19, align 8
  %69 = getelementptr inbounds %struct.stbtt_packedchar, ptr %68, i32 0, i32 4
  %70 = load float, ptr %69, align 4
  %71 = fsub float %67, %70
  %72 = load ptr, ptr %15, align 8
  %73 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %72, i32 0, i32 4
  store float %71, ptr %73, align 4
  %74 = load float, ptr %21, align 4
  %75 = load ptr, ptr %19, align 8
  %76 = getelementptr inbounds %struct.stbtt_packedchar, ptr %75, i32 0, i32 8
  %77 = load float, ptr %76, align 4
  %78 = fadd float %74, %77
  %79 = load ptr, ptr %19, align 8
  %80 = getelementptr inbounds %struct.stbtt_packedchar, ptr %79, i32 0, i32 5
  %81 = load float, ptr %80, align 4
  %82 = fsub float %78, %81
  %83 = load ptr, ptr %15, align 8
  %84 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %83, i32 0, i32 5
  store float %82, ptr %84, align 4
  br label %118

85:                                               ; preds = %8
  %86 = load ptr, ptr %13, align 8
  %87 = load float, ptr %86, align 4
  %88 = load ptr, ptr %19, align 8
  %89 = getelementptr inbounds %struct.stbtt_packedchar, ptr %88, i32 0, i32 4
  %90 = load float, ptr %89, align 4
  %91 = fadd float %87, %90
  %92 = load ptr, ptr %15, align 8
  %93 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %92, i32 0, i32 0
  store float %91, ptr %93, align 4
  %94 = load ptr, ptr %14, align 8
  %95 = load float, ptr %94, align 4
  %96 = load ptr, ptr %19, align 8
  %97 = getelementptr inbounds %struct.stbtt_packedchar, ptr %96, i32 0, i32 5
  %98 = load float, ptr %97, align 4
  %99 = fadd float %95, %98
  %100 = load ptr, ptr %15, align 8
  %101 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %100, i32 0, i32 1
  store float %99, ptr %101, align 4
  %102 = load ptr, ptr %13, align 8
  %103 = load float, ptr %102, align 4
  %104 = load ptr, ptr %19, align 8
  %105 = getelementptr inbounds %struct.stbtt_packedchar, ptr %104, i32 0, i32 7
  %106 = load float, ptr %105, align 4
  %107 = fadd float %103, %106
  %108 = load ptr, ptr %15, align 8
  %109 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %108, i32 0, i32 4
  store float %107, ptr %109, align 4
  %110 = load ptr, ptr %14, align 8
  %111 = load float, ptr %110, align 4
  %112 = load ptr, ptr %19, align 8
  %113 = getelementptr inbounds %struct.stbtt_packedchar, ptr %112, i32 0, i32 8
  %114 = load float, ptr %113, align 4
  %115 = fadd float %111, %114
  %116 = load ptr, ptr %15, align 8
  %117 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %116, i32 0, i32 5
  store float %115, ptr %117, align 4
  br label %118

118:                                              ; preds = %85, %34
  %119 = load ptr, ptr %19, align 8
  %120 = getelementptr inbounds %struct.stbtt_packedchar, ptr %119, i32 0, i32 0
  %121 = load i16, ptr %120, align 4
  %122 = zext i16 %121 to i32
  %123 = sitofp i32 %122 to float
  %124 = load float, ptr %17, align 4
  %125 = fmul float %123, %124
  %126 = load ptr, ptr %15, align 8
  %127 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %126, i32 0, i32 2
  store float %125, ptr %127, align 4
  %128 = load ptr, ptr %19, align 8
  %129 = getelementptr inbounds %struct.stbtt_packedchar, ptr %128, i32 0, i32 1
  %130 = load i16, ptr %129, align 2
  %131 = zext i16 %130 to i32
  %132 = sitofp i32 %131 to float
  %133 = load float, ptr %18, align 4
  %134 = fmul float %132, %133
  %135 = load ptr, ptr %15, align 8
  %136 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %135, i32 0, i32 3
  store float %134, ptr %136, align 4
  %137 = load ptr, ptr %19, align 8
  %138 = getelementptr inbounds %struct.stbtt_packedchar, ptr %137, i32 0, i32 2
  %139 = load i16, ptr %138, align 4
  %140 = zext i16 %139 to i32
  %141 = sitofp i32 %140 to float
  %142 = load float, ptr %17, align 4
  %143 = fmul float %141, %142
  %144 = load ptr, ptr %15, align 8
  %145 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %144, i32 0, i32 6
  store float %143, ptr %145, align 4
  %146 = load ptr, ptr %19, align 8
  %147 = getelementptr inbounds %struct.stbtt_packedchar, ptr %146, i32 0, i32 3
  %148 = load i16, ptr %147, align 2
  %149 = zext i16 %148 to i32
  %150 = sitofp i32 %149 to float
  %151 = load float, ptr %18, align 4
  %152 = fmul float %150, %151
  %153 = load ptr, ptr %15, align 8
  %154 = getelementptr inbounds %struct.stbtt_aligned_quad, ptr %153, i32 0, i32 7
  store float %152, ptr %154, align 4
  %155 = load ptr, ptr %19, align 8
  %156 = getelementptr inbounds %struct.stbtt_packedchar, ptr %155, i32 0, i32 6
  %157 = load float, ptr %156, align 4
  %158 = load ptr, ptr %13, align 8
  %159 = load float, ptr %158, align 4
  %160 = fadd float %159, %157
  store float %160, ptr %158, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_GetGlyphSDF(ptr noundef %0, float noundef %1, i32 noundef %2, i32 noundef %3, i8 noundef zeroext %4, float noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca float, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i8, align 1
  %17 = alloca float, align 4
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca ptr, align 8
  %31 = alloca float, align 4
  %32 = alloca float, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca ptr, align 8
  %38 = alloca ptr, align 8
  %39 = alloca i32, align 4
  %40 = alloca float, align 4
  %41 = alloca float, align 4
  %42 = alloca float, align 4
  %43 = alloca float, align 4
  %44 = alloca float, align 4
  %45 = alloca float, align 4
  %46 = alloca float, align 4
  %47 = alloca float, align 4
  %48 = alloca float, align 4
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
  %60 = alloca i32, align 4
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
  %77 = alloca float, align 4
  %78 = alloca float, align 4
  %79 = alloca float, align 4
  %80 = alloca i32, align 4
  %81 = alloca float, align 4
  %82 = alloca float, align 4
  %83 = alloca float, align 4
  %84 = alloca float, align 4
  %85 = alloca float, align 4
  %86 = alloca float, align 4
  %87 = alloca [3 x float], align 4
  %88 = alloca float, align 4
  %89 = alloca float, align 4
  %90 = alloca float, align 4
  %91 = alloca float, align 4
  %92 = alloca float, align 4
  %93 = alloca float, align 4
  %94 = alloca float, align 4
  %95 = alloca float, align 4
  %96 = alloca float, align 4
  %97 = alloca float, align 4
  %98 = alloca float, align 4
  %99 = alloca float, align 4
  %100 = alloca float, align 4
  %101 = alloca float, align 4
  store ptr %0, ptr %12, align 8
  store float %1, ptr %13, align 4
  store i32 %2, ptr %14, align 4
  store i32 %3, ptr %15, align 4
  store i8 %4, ptr %16, align 1
  store float %5, ptr %17, align 4
  store ptr %6, ptr %18, align 8
  store ptr %7, ptr %19, align 8
  store ptr %8, ptr %20, align 8
  store ptr %9, ptr %21, align 8
  %102 = load float, ptr %13, align 4
  store float %102, ptr %22, align 4
  %103 = load float, ptr %13, align 4
  store float %103, ptr %23, align 4
  %104 = load float, ptr %13, align 4
  %105 = fcmp oeq float %104, 0.000000e+00
  br i1 %105, label %106, label %107

106:                                              ; preds = %10
  store ptr null, ptr %11, align 8
  br label %1209

107:                                              ; preds = %10
  %108 = load ptr, ptr %12, align 8
  %109 = load i32, ptr %14, align 4
  %110 = load float, ptr %13, align 4
  %111 = load float, ptr %13, align 4
  call void @stbtt_GetGlyphBitmapBoxSubpixel(ptr noundef %108, i32 noundef %109, float noundef %110, float noundef %111, float noundef 0.000000e+00, float noundef 0.000000e+00, ptr noundef %24, ptr noundef %25, ptr noundef %26, ptr noundef %27) #5
  %112 = load i32, ptr %24, align 4
  %113 = load i32, ptr %26, align 4
  %114 = icmp eq i32 %112, %113
  br i1 %114, label %119, label %115

115:                                              ; preds = %107
  %116 = load i32, ptr %25, align 4
  %117 = load i32, ptr %27, align 4
  %118 = icmp eq i32 %116, %117
  br i1 %118, label %119, label %140

119:                                              ; preds = %115, %107
  %120 = load ptr, ptr %18, align 8
  %121 = icmp ne ptr %120, null
  br i1 %121, label %122, label %124

122:                                              ; preds = %119
  %123 = load ptr, ptr %18, align 8
  store i32 0, ptr %123, align 4
  br label %124

124:                                              ; preds = %122, %119
  %125 = load ptr, ptr %19, align 8
  %126 = icmp ne ptr %125, null
  br i1 %126, label %127, label %129

127:                                              ; preds = %124
  %128 = load ptr, ptr %19, align 8
  store i32 0, ptr %128, align 4
  br label %129

129:                                              ; preds = %127, %124
  %130 = load ptr, ptr %20, align 8
  %131 = icmp ne ptr %130, null
  br i1 %131, label %132, label %134

132:                                              ; preds = %129
  %133 = load ptr, ptr %20, align 8
  store i32 0, ptr %133, align 4
  br label %134

134:                                              ; preds = %132, %129
  %135 = load ptr, ptr %21, align 8
  %136 = icmp ne ptr %135, null
  br i1 %136, label %137, label %139

137:                                              ; preds = %134
  %138 = load ptr, ptr %21, align 8
  store i32 0, ptr %138, align 4
  br label %139

139:                                              ; preds = %137, %134
  store ptr null, ptr %11, align 8
  br label %1209

140:                                              ; preds = %115
  %141 = load i32, ptr %15, align 4
  %142 = load i32, ptr %24, align 4
  %143 = sub nsw i32 %142, %141
  store i32 %143, ptr %24, align 4
  %144 = load i32, ptr %15, align 4
  %145 = load i32, ptr %25, align 4
  %146 = sub nsw i32 %145, %144
  store i32 %146, ptr %25, align 4
  %147 = load i32, ptr %15, align 4
  %148 = load i32, ptr %26, align 4
  %149 = add nsw i32 %148, %147
  store i32 %149, ptr %26, align 4
  %150 = load i32, ptr %15, align 4
  %151 = load i32, ptr %27, align 4
  %152 = add nsw i32 %151, %150
  store i32 %152, ptr %27, align 4
  %153 = load i32, ptr %26, align 4
  %154 = load i32, ptr %24, align 4
  %155 = sub nsw i32 %153, %154
  store i32 %155, ptr %28, align 4
  %156 = load i32, ptr %27, align 4
  %157 = load i32, ptr %25, align 4
  %158 = sub nsw i32 %156, %157
  store i32 %158, ptr %29, align 4
  %159 = load ptr, ptr %18, align 8
  %160 = icmp ne ptr %159, null
  br i1 %160, label %161, label %164

161:                                              ; preds = %140
  %162 = load i32, ptr %28, align 4
  %163 = load ptr, ptr %18, align 8
  store i32 %162, ptr %163, align 4
  br label %164

164:                                              ; preds = %161, %140
  %165 = load ptr, ptr %19, align 8
  %166 = icmp ne ptr %165, null
  br i1 %166, label %167, label %170

167:                                              ; preds = %164
  %168 = load i32, ptr %29, align 4
  %169 = load ptr, ptr %19, align 8
  store i32 %168, ptr %169, align 4
  br label %170

170:                                              ; preds = %167, %164
  %171 = load ptr, ptr %20, align 8
  %172 = icmp ne ptr %171, null
  br i1 %172, label %173, label %176

173:                                              ; preds = %170
  %174 = load i32, ptr %24, align 4
  %175 = load ptr, ptr %20, align 8
  store i32 %174, ptr %175, align 4
  br label %176

176:                                              ; preds = %173, %170
  %177 = load ptr, ptr %21, align 8
  %178 = icmp ne ptr %177, null
  br i1 %178, label %179, label %182

179:                                              ; preds = %176
  %180 = load i32, ptr %25, align 4
  %181 = load ptr, ptr %21, align 8
  store i32 %180, ptr %181, align 4
  br label %182

182:                                              ; preds = %179, %176
  %183 = load float, ptr %23, align 4
  %184 = fneg float %183
  store float %184, ptr %23, align 4
  store float 0x3F50000000000000, ptr %31, align 4
  store float 0x3EB0000000000000, ptr %32, align 4
  %185 = load ptr, ptr %12, align 8
  %186 = load i32, ptr %14, align 4
  %187 = call i32 @stbtt_GetGlyphShape(ptr noundef %185, i32 noundef %186, ptr noundef %38) #5
  store i32 %187, ptr %39, align 4
  %188 = load ptr, ptr %12, align 8
  %189 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %188, i32 0, i32 0
  %190 = load ptr, ptr %189, align 8
  %191 = load i32, ptr %28, align 4
  %192 = load i32, ptr %29, align 4
  %193 = mul nsw i32 %191, %192
  %194 = sext i32 %193 to i64
  %195 = call ptr @malloc(i64 noundef %194) #5
  store ptr %195, ptr %30, align 8
  %196 = load ptr, ptr %12, align 8
  %197 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %196, i32 0, i32 0
  %198 = load ptr, ptr %197, align 8
  %199 = load i32, ptr %39, align 4
  %200 = sext i32 %199 to i64
  %201 = mul i64 %200, 4
  %202 = call ptr @malloc(i64 noundef %201) #5
  store ptr %202, ptr %37, align 8
  store i32 0, ptr %35, align 4
  %203 = load i32, ptr %39, align 4
  %204 = sub nsw i32 %203, 1
  store i32 %204, ptr %36, align 4
  br label %205

205:                                              ; preds = %396, %182
  %206 = load i32, ptr %35, align 4
  %207 = load i32, ptr %39, align 4
  %208 = icmp slt i32 %206, %207
  br i1 %208, label %209, label %399

209:                                              ; preds = %205
  %210 = load ptr, ptr %38, align 8
  %211 = load i32, ptr %35, align 4
  %212 = sext i32 %211 to i64
  %213 = getelementptr inbounds %struct.stbtt_vertex, ptr %210, i64 %212
  %214 = getelementptr inbounds %struct.stbtt_vertex, ptr %213, i32 0, i32 6
  %215 = load i8, ptr %214, align 2
  %216 = zext i8 %215 to i32
  %217 = icmp eq i32 %216, 2
  br i1 %217, label %218, label %288

218:                                              ; preds = %209
  %219 = load ptr, ptr %38, align 8
  %220 = load i32, ptr %35, align 4
  %221 = sext i32 %220 to i64
  %222 = getelementptr inbounds %struct.stbtt_vertex, ptr %219, i64 %221
  %223 = getelementptr inbounds %struct.stbtt_vertex, ptr %222, i32 0, i32 0
  %224 = load i16, ptr %223, align 2
  %225 = sext i16 %224 to i32
  %226 = sitofp i32 %225 to float
  %227 = load float, ptr %22, align 4
  %228 = fmul float %226, %227
  store float %228, ptr %40, align 4
  %229 = load ptr, ptr %38, align 8
  %230 = load i32, ptr %35, align 4
  %231 = sext i32 %230 to i64
  %232 = getelementptr inbounds %struct.stbtt_vertex, ptr %229, i64 %231
  %233 = getelementptr inbounds %struct.stbtt_vertex, ptr %232, i32 0, i32 1
  %234 = load i16, ptr %233, align 2
  %235 = sext i16 %234 to i32
  %236 = sitofp i32 %235 to float
  %237 = load float, ptr %23, align 4
  %238 = fmul float %236, %237
  store float %238, ptr %41, align 4
  %239 = load ptr, ptr %38, align 8
  %240 = load i32, ptr %36, align 4
  %241 = sext i32 %240 to i64
  %242 = getelementptr inbounds %struct.stbtt_vertex, ptr %239, i64 %241
  %243 = getelementptr inbounds %struct.stbtt_vertex, ptr %242, i32 0, i32 0
  %244 = load i16, ptr %243, align 2
  %245 = sext i16 %244 to i32
  %246 = sitofp i32 %245 to float
  %247 = load float, ptr %22, align 4
  %248 = fmul float %246, %247
  store float %248, ptr %42, align 4
  %249 = load ptr, ptr %38, align 8
  %250 = load i32, ptr %36, align 4
  %251 = sext i32 %250 to i64
  %252 = getelementptr inbounds %struct.stbtt_vertex, ptr %249, i64 %251
  %253 = getelementptr inbounds %struct.stbtt_vertex, ptr %252, i32 0, i32 1
  %254 = load i16, ptr %253, align 2
  %255 = sext i16 %254 to i32
  %256 = sitofp i32 %255 to float
  %257 = load float, ptr %23, align 4
  %258 = fmul float %256, %257
  store float %258, ptr %43, align 4
  %259 = load float, ptr %42, align 4
  %260 = load float, ptr %40, align 4
  %261 = fsub float %259, %260
  %262 = load float, ptr %42, align 4
  %263 = load float, ptr %40, align 4
  %264 = fsub float %262, %263
  %265 = load float, ptr %43, align 4
  %266 = load float, ptr %41, align 4
  %267 = fsub float %265, %266
  %268 = load float, ptr %43, align 4
  %269 = load float, ptr %41, align 4
  %270 = fsub float %268, %269
  %271 = fmul float %267, %270
  %272 = call float @llvm.fmuladd.f32(float %261, float %264, float %271)
  %273 = fpext float %272 to double
  %274 = call double @sqrt(double noundef %273) #5
  %275 = fptrunc double %274 to float
  store float %275, ptr %44, align 4
  %276 = load float, ptr %44, align 4
  %277 = fcmp olt float %276, 0x3F50000000000000
  br i1 %277, label %278, label %279

278:                                              ; preds = %218
  br label %282

279:                                              ; preds = %218
  %280 = load float, ptr %44, align 4
  %281 = fdiv float 1.000000e+00, %280
  br label %282

282:                                              ; preds = %279, %278
  %283 = phi float [ 0.000000e+00, %278 ], [ %281, %279 ]
  %284 = load ptr, ptr %37, align 8
  %285 = load i32, ptr %35, align 4
  %286 = sext i32 %285 to i64
  %287 = getelementptr inbounds float, ptr %284, i64 %286
  store float %283, ptr %287, align 4
  br label %395

288:                                              ; preds = %209
  %289 = load ptr, ptr %38, align 8
  %290 = load i32, ptr %35, align 4
  %291 = sext i32 %290 to i64
  %292 = getelementptr inbounds %struct.stbtt_vertex, ptr %289, i64 %291
  %293 = getelementptr inbounds %struct.stbtt_vertex, ptr %292, i32 0, i32 6
  %294 = load i8, ptr %293, align 2
  %295 = zext i8 %294 to i32
  %296 = icmp eq i32 %295, 3
  br i1 %296, label %297, label %389

297:                                              ; preds = %288
  %298 = load ptr, ptr %38, align 8
  %299 = load i32, ptr %36, align 4
  %300 = sext i32 %299 to i64
  %301 = getelementptr inbounds %struct.stbtt_vertex, ptr %298, i64 %300
  %302 = getelementptr inbounds %struct.stbtt_vertex, ptr %301, i32 0, i32 0
  %303 = load i16, ptr %302, align 2
  %304 = sext i16 %303 to i32
  %305 = sitofp i32 %304 to float
  %306 = load float, ptr %22, align 4
  %307 = fmul float %305, %306
  store float %307, ptr %45, align 4
  %308 = load ptr, ptr %38, align 8
  %309 = load i32, ptr %36, align 4
  %310 = sext i32 %309 to i64
  %311 = getelementptr inbounds %struct.stbtt_vertex, ptr %308, i64 %310
  %312 = getelementptr inbounds %struct.stbtt_vertex, ptr %311, i32 0, i32 1
  %313 = load i16, ptr %312, align 2
  %314 = sext i16 %313 to i32
  %315 = sitofp i32 %314 to float
  %316 = load float, ptr %23, align 4
  %317 = fmul float %315, %316
  store float %317, ptr %46, align 4
  %318 = load ptr, ptr %38, align 8
  %319 = load i32, ptr %35, align 4
  %320 = sext i32 %319 to i64
  %321 = getelementptr inbounds %struct.stbtt_vertex, ptr %318, i64 %320
  %322 = getelementptr inbounds %struct.stbtt_vertex, ptr %321, i32 0, i32 2
  %323 = load i16, ptr %322, align 2
  %324 = sext i16 %323 to i32
  %325 = sitofp i32 %324 to float
  %326 = load float, ptr %22, align 4
  %327 = fmul float %325, %326
  store float %327, ptr %47, align 4
  %328 = load ptr, ptr %38, align 8
  %329 = load i32, ptr %35, align 4
  %330 = sext i32 %329 to i64
  %331 = getelementptr inbounds %struct.stbtt_vertex, ptr %328, i64 %330
  %332 = getelementptr inbounds %struct.stbtt_vertex, ptr %331, i32 0, i32 3
  %333 = load i16, ptr %332, align 2
  %334 = sext i16 %333 to i32
  %335 = sitofp i32 %334 to float
  %336 = load float, ptr %23, align 4
  %337 = fmul float %335, %336
  store float %337, ptr %48, align 4
  %338 = load ptr, ptr %38, align 8
  %339 = load i32, ptr %35, align 4
  %340 = sext i32 %339 to i64
  %341 = getelementptr inbounds %struct.stbtt_vertex, ptr %338, i64 %340
  %342 = getelementptr inbounds %struct.stbtt_vertex, ptr %341, i32 0, i32 0
  %343 = load i16, ptr %342, align 2
  %344 = sext i16 %343 to i32
  %345 = sitofp i32 %344 to float
  %346 = load float, ptr %22, align 4
  %347 = fmul float %345, %346
  store float %347, ptr %49, align 4
  %348 = load ptr, ptr %38, align 8
  %349 = load i32, ptr %35, align 4
  %350 = sext i32 %349 to i64
  %351 = getelementptr inbounds %struct.stbtt_vertex, ptr %348, i64 %350
  %352 = getelementptr inbounds %struct.stbtt_vertex, ptr %351, i32 0, i32 1
  %353 = load i16, ptr %352, align 2
  %354 = sext i16 %353 to i32
  %355 = sitofp i32 %354 to float
  %356 = load float, ptr %23, align 4
  %357 = fmul float %355, %356
  store float %357, ptr %50, align 4
  %358 = load float, ptr %49, align 4
  %359 = load float, ptr %47, align 4
  %360 = call float @llvm.fmuladd.f32(float -2.000000e+00, float %359, float %358)
  %361 = load float, ptr %45, align 4
  %362 = fadd float %360, %361
  store float %362, ptr %51, align 4
  %363 = load float, ptr %50, align 4
  %364 = load float, ptr %48, align 4
  %365 = call float @llvm.fmuladd.f32(float -2.000000e+00, float %364, float %363)
  %366 = load float, ptr %46, align 4
  %367 = fadd float %365, %366
  store float %367, ptr %52, align 4
  %368 = load float, ptr %51, align 4
  %369 = load float, ptr %51, align 4
  %370 = load float, ptr %52, align 4
  %371 = load float, ptr %52, align 4
  %372 = fmul float %370, %371
  %373 = call float @llvm.fmuladd.f32(float %368, float %369, float %372)
  store float %373, ptr %53, align 4
  %374 = load float, ptr %53, align 4
  %375 = fcmp oge float %374, 0x3EB0000000000000
  br i1 %375, label %376, label %383

376:                                              ; preds = %297
  %377 = load float, ptr %53, align 4
  %378 = fdiv float 1.000000e+00, %377
  %379 = load ptr, ptr %37, align 8
  %380 = load i32, ptr %35, align 4
  %381 = sext i32 %380 to i64
  %382 = getelementptr inbounds float, ptr %379, i64 %381
  store float %378, ptr %382, align 4
  br label %388

383:                                              ; preds = %297
  %384 = load ptr, ptr %37, align 8
  %385 = load i32, ptr %35, align 4
  %386 = sext i32 %385 to i64
  %387 = getelementptr inbounds float, ptr %384, i64 %386
  store float 0.000000e+00, ptr %387, align 4
  br label %388

388:                                              ; preds = %383, %376
  br label %394

389:                                              ; preds = %288
  %390 = load ptr, ptr %37, align 8
  %391 = load i32, ptr %35, align 4
  %392 = sext i32 %391 to i64
  %393 = getelementptr inbounds float, ptr %390, i64 %392
  store float 0.000000e+00, ptr %393, align 4
  br label %394

394:                                              ; preds = %389, %388
  br label %395

395:                                              ; preds = %394, %282
  br label %396

396:                                              ; preds = %395
  %397 = load i32, ptr %35, align 4
  %398 = add nsw i32 %397, 1
  store i32 %398, ptr %35, align 4
  store i32 %397, ptr %36, align 4
  br label %205, !llvm.loop !50

399:                                              ; preds = %205
  %400 = load i32, ptr %25, align 4
  store i32 %400, ptr %34, align 4
  br label %401

401:                                              ; preds = %1196, %399
  %402 = load i32, ptr %34, align 4
  %403 = load i32, ptr %27, align 4
  %404 = icmp slt i32 %402, %403
  br i1 %404, label %405, label %1199

405:                                              ; preds = %401
  %406 = load i32, ptr %24, align 4
  store i32 %406, ptr %33, align 4
  br label %407

407:                                              ; preds = %1192, %405
  %408 = load i32, ptr %33, align 4
  %409 = load i32, ptr %26, align 4
  %410 = icmp slt i32 %408, %409
  br i1 %410, label %411, label %1195

411:                                              ; preds = %407
  store float 9.999990e+05, ptr %55, align 4
  %412 = load i32, ptr %33, align 4
  %413 = sitofp i32 %412 to float
  %414 = fadd float %413, 5.000000e-01
  store float %414, ptr %56, align 4
  %415 = load i32, ptr %34, align 4
  %416 = sitofp i32 %415 to float
  %417 = fadd float %416, 5.000000e-01
  store float %417, ptr %57, align 4
  %418 = load float, ptr %56, align 4
  %419 = load float, ptr %22, align 4
  %420 = fdiv float %418, %419
  store float %420, ptr %58, align 4
  %421 = load float, ptr %57, align 4
  %422 = load float, ptr %23, align 4
  %423 = fdiv float %421, %422
  store float %423, ptr %59, align 4
  %424 = load float, ptr %58, align 4
  %425 = load float, ptr %59, align 4
  %426 = load i32, ptr %39, align 4
  %427 = load ptr, ptr %38, align 8
  %428 = call i32 @stbtt__compute_crossings_x(float noundef %424, float noundef %425, i32 noundef %426, ptr noundef %427) #5
  store i32 %428, ptr %60, align 4
  store i32 0, ptr %35, align 4
  br label %429

429:                                              ; preds = %1153, %411
  %430 = load i32, ptr %35, align 4
  %431 = load i32, ptr %39, align 4
  %432 = icmp slt i32 %430, %431
  br i1 %432, label %433, label %1156

433:                                              ; preds = %429
  %434 = load ptr, ptr %38, align 8
  %435 = load i32, ptr %35, align 4
  %436 = sext i32 %435 to i64
  %437 = getelementptr inbounds %struct.stbtt_vertex, ptr %434, i64 %436
  %438 = getelementptr inbounds %struct.stbtt_vertex, ptr %437, i32 0, i32 0
  %439 = load i16, ptr %438, align 2
  %440 = sext i16 %439 to i32
  %441 = sitofp i32 %440 to float
  %442 = load float, ptr %22, align 4
  %443 = fmul float %441, %442
  store float %443, ptr %61, align 4
  %444 = load ptr, ptr %38, align 8
  %445 = load i32, ptr %35, align 4
  %446 = sext i32 %445 to i64
  %447 = getelementptr inbounds %struct.stbtt_vertex, ptr %444, i64 %446
  %448 = getelementptr inbounds %struct.stbtt_vertex, ptr %447, i32 0, i32 1
  %449 = load i16, ptr %448, align 2
  %450 = sext i16 %449 to i32
  %451 = sitofp i32 %450 to float
  %452 = load float, ptr %23, align 4
  %453 = fmul float %451, %452
  store float %453, ptr %62, align 4
  %454 = load ptr, ptr %38, align 8
  %455 = load i32, ptr %35, align 4
  %456 = sext i32 %455 to i64
  %457 = getelementptr inbounds %struct.stbtt_vertex, ptr %454, i64 %456
  %458 = getelementptr inbounds %struct.stbtt_vertex, ptr %457, i32 0, i32 6
  %459 = load i8, ptr %458, align 2
  %460 = zext i8 %459 to i32
  %461 = icmp eq i32 %460, 2
  br i1 %461, label %462, label %580

462:                                              ; preds = %433
  %463 = load ptr, ptr %37, align 8
  %464 = load i32, ptr %35, align 4
  %465 = sext i32 %464 to i64
  %466 = getelementptr inbounds float, ptr %463, i64 %465
  %467 = load float, ptr %466, align 4
  %468 = fcmp une float %467, 0.000000e+00
  br i1 %468, label %469, label %580

469:                                              ; preds = %462
  %470 = load ptr, ptr %38, align 8
  %471 = load i32, ptr %35, align 4
  %472 = sub nsw i32 %471, 1
  %473 = sext i32 %472 to i64
  %474 = getelementptr inbounds %struct.stbtt_vertex, ptr %470, i64 %473
  %475 = getelementptr inbounds %struct.stbtt_vertex, ptr %474, i32 0, i32 0
  %476 = load i16, ptr %475, align 2
  %477 = sext i16 %476 to i32
  %478 = sitofp i32 %477 to float
  %479 = load float, ptr %22, align 4
  %480 = fmul float %478, %479
  store float %480, ptr %63, align 4
  %481 = load ptr, ptr %38, align 8
  %482 = load i32, ptr %35, align 4
  %483 = sub nsw i32 %482, 1
  %484 = sext i32 %483 to i64
  %485 = getelementptr inbounds %struct.stbtt_vertex, ptr %481, i64 %484
  %486 = getelementptr inbounds %struct.stbtt_vertex, ptr %485, i32 0, i32 1
  %487 = load i16, ptr %486, align 2
  %488 = sext i16 %487 to i32
  %489 = sitofp i32 %488 to float
  %490 = load float, ptr %23, align 4
  %491 = fmul float %489, %490
  store float %491, ptr %64, align 4
  %492 = load float, ptr %61, align 4
  %493 = load float, ptr %56, align 4
  %494 = fsub float %492, %493
  %495 = load float, ptr %61, align 4
  %496 = load float, ptr %56, align 4
  %497 = fsub float %495, %496
  %498 = load float, ptr %62, align 4
  %499 = load float, ptr %57, align 4
  %500 = fsub float %498, %499
  %501 = load float, ptr %62, align 4
  %502 = load float, ptr %57, align 4
  %503 = fsub float %501, %502
  %504 = fmul float %500, %503
  %505 = call float @llvm.fmuladd.f32(float %494, float %497, float %504)
  store float %505, ptr %66, align 4
  %506 = load float, ptr %66, align 4
  %507 = load float, ptr %55, align 4
  %508 = load float, ptr %55, align 4
  %509 = fmul float %507, %508
  %510 = fcmp olt float %506, %509
  br i1 %510, label %511, label %516

511:                                              ; preds = %469
  %512 = load float, ptr %66, align 4
  %513 = fpext float %512 to double
  %514 = call double @sqrt(double noundef %513) #5
  %515 = fptrunc double %514 to float
  store float %515, ptr %55, align 4
  br label %516

516:                                              ; preds = %511, %469
  %517 = load float, ptr %63, align 4
  %518 = load float, ptr %61, align 4
  %519 = fsub float %517, %518
  %520 = load float, ptr %62, align 4
  %521 = load float, ptr %57, align 4
  %522 = fsub float %520, %521
  %523 = load float, ptr %64, align 4
  %524 = load float, ptr %62, align 4
  %525 = fsub float %523, %524
  %526 = load float, ptr %61, align 4
  %527 = load float, ptr %56, align 4
  %528 = fsub float %526, %527
  %529 = fmul float %525, %528
  %530 = fneg float %529
  %531 = call float @llvm.fmuladd.f32(float %519, float %522, float %530)
  %532 = fpext float %531 to double
  %533 = call double @fabs(double noundef %532) #5
  %534 = fptrunc double %533 to float
  %535 = load ptr, ptr %37, align 8
  %536 = load i32, ptr %35, align 4
  %537 = sext i32 %536 to i64
  %538 = getelementptr inbounds float, ptr %535, i64 %537
  %539 = load float, ptr %538, align 4
  %540 = fmul float %534, %539
  store float %540, ptr %65, align 4
  %541 = load float, ptr %65, align 4
  %542 = load float, ptr %55, align 4
  %543 = fcmp olt float %541, %542
  br i1 %543, label %544, label %579

544:                                              ; preds = %516
  %545 = load float, ptr %63, align 4
  %546 = load float, ptr %61, align 4
  %547 = fsub float %545, %546
  store float %547, ptr %67, align 4
  %548 = load float, ptr %64, align 4
  %549 = load float, ptr %62, align 4
  %550 = fsub float %548, %549
  store float %550, ptr %68, align 4
  %551 = load float, ptr %61, align 4
  %552 = load float, ptr %56, align 4
  %553 = fsub float %551, %552
  store float %553, ptr %69, align 4
  %554 = load float, ptr %62, align 4
  %555 = load float, ptr %57, align 4
  %556 = fsub float %554, %555
  store float %556, ptr %70, align 4
  %557 = load float, ptr %69, align 4
  %558 = load float, ptr %67, align 4
  %559 = load float, ptr %70, align 4
  %560 = load float, ptr %68, align 4
  %561 = fmul float %559, %560
  %562 = call float @llvm.fmuladd.f32(float %557, float %558, float %561)
  %563 = fneg float %562
  %564 = load float, ptr %67, align 4
  %565 = load float, ptr %67, align 4
  %566 = load float, ptr %68, align 4
  %567 = load float, ptr %68, align 4
  %568 = fmul float %566, %567
  %569 = call float @llvm.fmuladd.f32(float %564, float %565, float %568)
  %570 = fdiv float %563, %569
  store float %570, ptr %71, align 4
  %571 = load float, ptr %71, align 4
  %572 = fcmp oge float %571, 0.000000e+00
  br i1 %572, label %573, label %578

573:                                              ; preds = %544
  %574 = load float, ptr %71, align 4
  %575 = fcmp ole float %574, 1.000000e+00
  br i1 %575, label %576, label %578

576:                                              ; preds = %573
  %577 = load float, ptr %65, align 4
  store float %577, ptr %55, align 4
  br label %578

578:                                              ; preds = %576, %573, %544
  br label %579

579:                                              ; preds = %578, %516
  br label %1152

580:                                              ; preds = %462, %433
  %581 = load ptr, ptr %38, align 8
  %582 = load i32, ptr %35, align 4
  %583 = sext i32 %582 to i64
  %584 = getelementptr inbounds %struct.stbtt_vertex, ptr %581, i64 %583
  %585 = getelementptr inbounds %struct.stbtt_vertex, ptr %584, i32 0, i32 6
  %586 = load i8, ptr %585, align 2
  %587 = zext i8 %586 to i32
  %588 = icmp eq i32 %587, 3
  br i1 %588, label %589, label %1151

589:                                              ; preds = %580
  %590 = load ptr, ptr %38, align 8
  %591 = load i32, ptr %35, align 4
  %592 = sub nsw i32 %591, 1
  %593 = sext i32 %592 to i64
  %594 = getelementptr inbounds %struct.stbtt_vertex, ptr %590, i64 %593
  %595 = getelementptr inbounds %struct.stbtt_vertex, ptr %594, i32 0, i32 0
  %596 = load i16, ptr %595, align 2
  %597 = sext i16 %596 to i32
  %598 = sitofp i32 %597 to float
  %599 = load float, ptr %22, align 4
  %600 = fmul float %598, %599
  store float %600, ptr %72, align 4
  %601 = load ptr, ptr %38, align 8
  %602 = load i32, ptr %35, align 4
  %603 = sub nsw i32 %602, 1
  %604 = sext i32 %603 to i64
  %605 = getelementptr inbounds %struct.stbtt_vertex, ptr %601, i64 %604
  %606 = getelementptr inbounds %struct.stbtt_vertex, ptr %605, i32 0, i32 1
  %607 = load i16, ptr %606, align 2
  %608 = sext i16 %607 to i32
  %609 = sitofp i32 %608 to float
  %610 = load float, ptr %23, align 4
  %611 = fmul float %609, %610
  store float %611, ptr %73, align 4
  %612 = load ptr, ptr %38, align 8
  %613 = load i32, ptr %35, align 4
  %614 = sext i32 %613 to i64
  %615 = getelementptr inbounds %struct.stbtt_vertex, ptr %612, i64 %614
  %616 = getelementptr inbounds %struct.stbtt_vertex, ptr %615, i32 0, i32 2
  %617 = load i16, ptr %616, align 2
  %618 = sext i16 %617 to i32
  %619 = sitofp i32 %618 to float
  %620 = load float, ptr %22, align 4
  %621 = fmul float %619, %620
  store float %621, ptr %74, align 4
  %622 = load ptr, ptr %38, align 8
  %623 = load i32, ptr %35, align 4
  %624 = sext i32 %623 to i64
  %625 = getelementptr inbounds %struct.stbtt_vertex, ptr %622, i64 %624
  %626 = getelementptr inbounds %struct.stbtt_vertex, ptr %625, i32 0, i32 3
  %627 = load i16, ptr %626, align 2
  %628 = sext i16 %627 to i32
  %629 = sitofp i32 %628 to float
  %630 = load float, ptr %23, align 4
  %631 = fmul float %629, %630
  store float %631, ptr %75, align 4
  %632 = load float, ptr %61, align 4
  %633 = load float, ptr %74, align 4
  %634 = fcmp olt float %632, %633
  br i1 %634, label %635, label %637

635:                                              ; preds = %589
  %636 = load float, ptr %61, align 4
  br label %639

637:                                              ; preds = %589
  %638 = load float, ptr %74, align 4
  br label %639

639:                                              ; preds = %637, %635
  %640 = phi float [ %636, %635 ], [ %638, %637 ]
  %641 = load float, ptr %72, align 4
  %642 = fcmp olt float %640, %641
  br i1 %642, label %643, label %653

643:                                              ; preds = %639
  %644 = load float, ptr %61, align 4
  %645 = load float, ptr %74, align 4
  %646 = fcmp olt float %644, %645
  br i1 %646, label %647, label %649

647:                                              ; preds = %643
  %648 = load float, ptr %61, align 4
  br label %651

649:                                              ; preds = %643
  %650 = load float, ptr %74, align 4
  br label %651

651:                                              ; preds = %649, %647
  %652 = phi float [ %648, %647 ], [ %650, %649 ]
  br label %655

653:                                              ; preds = %639
  %654 = load float, ptr %72, align 4
  br label %655

655:                                              ; preds = %653, %651
  %656 = phi float [ %652, %651 ], [ %654, %653 ]
  store float %656, ptr %76, align 4
  %657 = load float, ptr %62, align 4
  %658 = load float, ptr %75, align 4
  %659 = fcmp olt float %657, %658
  br i1 %659, label %660, label %662

660:                                              ; preds = %655
  %661 = load float, ptr %62, align 4
  br label %664

662:                                              ; preds = %655
  %663 = load float, ptr %75, align 4
  br label %664

664:                                              ; preds = %662, %660
  %665 = phi float [ %661, %660 ], [ %663, %662 ]
  %666 = load float, ptr %73, align 4
  %667 = fcmp olt float %665, %666
  br i1 %667, label %668, label %678

668:                                              ; preds = %664
  %669 = load float, ptr %62, align 4
  %670 = load float, ptr %75, align 4
  %671 = fcmp olt float %669, %670
  br i1 %671, label %672, label %674

672:                                              ; preds = %668
  %673 = load float, ptr %62, align 4
  br label %676

674:                                              ; preds = %668
  %675 = load float, ptr %75, align 4
  br label %676

676:                                              ; preds = %674, %672
  %677 = phi float [ %673, %672 ], [ %675, %674 ]
  br label %680

678:                                              ; preds = %664
  %679 = load float, ptr %73, align 4
  br label %680

680:                                              ; preds = %678, %676
  %681 = phi float [ %677, %676 ], [ %679, %678 ]
  store float %681, ptr %77, align 4
  %682 = load float, ptr %61, align 4
  %683 = load float, ptr %74, align 4
  %684 = fcmp olt float %682, %683
  br i1 %684, label %685, label %687

685:                                              ; preds = %680
  %686 = load float, ptr %74, align 4
  br label %689

687:                                              ; preds = %680
  %688 = load float, ptr %61, align 4
  br label %689

689:                                              ; preds = %687, %685
  %690 = phi float [ %686, %685 ], [ %688, %687 ]
  %691 = load float, ptr %72, align 4
  %692 = fcmp olt float %690, %691
  br i1 %692, label %693, label %695

693:                                              ; preds = %689
  %694 = load float, ptr %72, align 4
  br label %705

695:                                              ; preds = %689
  %696 = load float, ptr %61, align 4
  %697 = load float, ptr %74, align 4
  %698 = fcmp olt float %696, %697
  br i1 %698, label %699, label %701

699:                                              ; preds = %695
  %700 = load float, ptr %74, align 4
  br label %703

701:                                              ; preds = %695
  %702 = load float, ptr %61, align 4
  br label %703

703:                                              ; preds = %701, %699
  %704 = phi float [ %700, %699 ], [ %702, %701 ]
  br label %705

705:                                              ; preds = %703, %693
  %706 = phi float [ %694, %693 ], [ %704, %703 ]
  store float %706, ptr %78, align 4
  %707 = load float, ptr %62, align 4
  %708 = load float, ptr %75, align 4
  %709 = fcmp olt float %707, %708
  br i1 %709, label %710, label %712

710:                                              ; preds = %705
  %711 = load float, ptr %75, align 4
  br label %714

712:                                              ; preds = %705
  %713 = load float, ptr %62, align 4
  br label %714

714:                                              ; preds = %712, %710
  %715 = phi float [ %711, %710 ], [ %713, %712 ]
  %716 = load float, ptr %73, align 4
  %717 = fcmp olt float %715, %716
  br i1 %717, label %718, label %720

718:                                              ; preds = %714
  %719 = load float, ptr %73, align 4
  br label %730

720:                                              ; preds = %714
  %721 = load float, ptr %62, align 4
  %722 = load float, ptr %75, align 4
  %723 = fcmp olt float %721, %722
  br i1 %723, label %724, label %726

724:                                              ; preds = %720
  %725 = load float, ptr %75, align 4
  br label %728

726:                                              ; preds = %720
  %727 = load float, ptr %62, align 4
  br label %728

728:                                              ; preds = %726, %724
  %729 = phi float [ %725, %724 ], [ %727, %726 ]
  br label %730

730:                                              ; preds = %728, %718
  %731 = phi float [ %719, %718 ], [ %729, %728 ]
  store float %731, ptr %79, align 4
  %732 = load float, ptr %56, align 4
  %733 = load float, ptr %76, align 4
  %734 = load float, ptr %55, align 4
  %735 = fsub float %733, %734
  %736 = fcmp ogt float %732, %735
  br i1 %736, label %737, label %1150

737:                                              ; preds = %730
  %738 = load float, ptr %56, align 4
  %739 = load float, ptr %78, align 4
  %740 = load float, ptr %55, align 4
  %741 = fadd float %739, %740
  %742 = fcmp olt float %738, %741
  br i1 %742, label %743, label %1150

743:                                              ; preds = %737
  %744 = load float, ptr %57, align 4
  %745 = load float, ptr %77, align 4
  %746 = load float, ptr %55, align 4
  %747 = fsub float %745, %746
  %748 = fcmp ogt float %744, %747
  br i1 %748, label %749, label %1150

749:                                              ; preds = %743
  %750 = load float, ptr %57, align 4
  %751 = load float, ptr %79, align 4
  %752 = load float, ptr %55, align 4
  %753 = fadd float %751, %752
  %754 = fcmp olt float %750, %753
  br i1 %754, label %755, label %1150

755:                                              ; preds = %749
  store i32 0, ptr %80, align 4
  %756 = load float, ptr %74, align 4
  %757 = load float, ptr %61, align 4
  %758 = fsub float %756, %757
  store float %758, ptr %81, align 4
  %759 = load float, ptr %75, align 4
  %760 = load float, ptr %62, align 4
  %761 = fsub float %759, %760
  store float %761, ptr %82, align 4
  %762 = load float, ptr %61, align 4
  %763 = load float, ptr %74, align 4
  %764 = call float @llvm.fmuladd.f32(float -2.000000e+00, float %763, float %762)
  %765 = load float, ptr %72, align 4
  %766 = fadd float %764, %765
  store float %766, ptr %83, align 4
  %767 = load float, ptr %62, align 4
  %768 = load float, ptr %75, align 4
  %769 = call float @llvm.fmuladd.f32(float -2.000000e+00, float %768, float %767)
  %770 = load float, ptr %73, align 4
  %771 = fadd float %769, %770
  store float %771, ptr %84, align 4
  %772 = load float, ptr %61, align 4
  %773 = load float, ptr %56, align 4
  %774 = fsub float %772, %773
  store float %774, ptr %85, align 4
  %775 = load float, ptr %62, align 4
  %776 = load float, ptr %57, align 4
  %777 = fsub float %775, %776
  store float %777, ptr %86, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %87, i8 0, i64 12, i1 false)
  %778 = load ptr, ptr %37, align 8
  %779 = load i32, ptr %35, align 4
  %780 = sext i32 %779 to i64
  %781 = getelementptr inbounds float, ptr %778, i64 %780
  %782 = load float, ptr %781, align 4
  store float %782, ptr %93, align 4
  %783 = load float, ptr %93, align 4
  %784 = fpext float %783 to double
  %785 = fcmp oeq double %784, 0.000000e+00
  br i1 %785, label %786, label %867

786:                                              ; preds = %755
  %787 = load float, ptr %81, align 4
  %788 = load float, ptr %83, align 4
  %789 = load float, ptr %82, align 4
  %790 = load float, ptr %84, align 4
  %791 = fmul float %789, %790
  %792 = call float @llvm.fmuladd.f32(float %787, float %788, float %791)
  %793 = fmul float 3.000000e+00, %792
  store float %793, ptr %94, align 4
  %794 = load float, ptr %81, align 4
  %795 = load float, ptr %81, align 4
  %796 = load float, ptr %82, align 4
  %797 = load float, ptr %82, align 4
  %798 = fmul float %796, %797
  %799 = call float @llvm.fmuladd.f32(float %794, float %795, float %798)
  %800 = load float, ptr %85, align 4
  %801 = load float, ptr %83, align 4
  %802 = load float, ptr %86, align 4
  %803 = load float, ptr %84, align 4
  %804 = fmul float %802, %803
  %805 = call float @llvm.fmuladd.f32(float %800, float %801, float %804)
  %806 = call float @llvm.fmuladd.f32(float 2.000000e+00, float %799, float %805)
  store float %806, ptr %95, align 4
  %807 = load float, ptr %85, align 4
  %808 = load float, ptr %81, align 4
  %809 = load float, ptr %86, align 4
  %810 = load float, ptr %82, align 4
  %811 = fmul float %809, %810
  %812 = call float @llvm.fmuladd.f32(float %807, float %808, float %811)
  store float %812, ptr %96, align 4
  %813 = load float, ptr %94, align 4
  %814 = fpext float %813 to double
  %815 = call double @fabs(double noundef %814) #5
  %816 = fcmp olt double %815, 0x3EB0000000000000
  br i1 %816, label %817, label %832

817:                                              ; preds = %786
  %818 = load float, ptr %95, align 4
  %819 = fpext float %818 to double
  %820 = call double @fabs(double noundef %819) #5
  %821 = fcmp oge double %820, 0x3EB0000000000000
  br i1 %821, label %822, label %831

822:                                              ; preds = %817
  %823 = load float, ptr %96, align 4
  %824 = fneg float %823
  %825 = load float, ptr %95, align 4
  %826 = fdiv float %824, %825
  %827 = load i32, ptr %80, align 4
  %828 = add nsw i32 %827, 1
  store i32 %828, ptr %80, align 4
  %829 = sext i32 %827 to i64
  %830 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 %829
  store float %826, ptr %830, align 4
  br label %831

831:                                              ; preds = %822, %817
  br label %866

832:                                              ; preds = %786
  %833 = load float, ptr %95, align 4
  %834 = load float, ptr %95, align 4
  %835 = load float, ptr %94, align 4
  %836 = fmul float 4.000000e+00, %835
  %837 = load float, ptr %96, align 4
  %838 = fmul float %836, %837
  %839 = fneg float %838
  %840 = call float @llvm.fmuladd.f32(float %833, float %834, float %839)
  store float %840, ptr %97, align 4
  %841 = load float, ptr %97, align 4
  %842 = fcmp olt float %841, 0.000000e+00
  br i1 %842, label %843, label %844

843:                                              ; preds = %832
  store i32 0, ptr %80, align 4
  br label %865

844:                                              ; preds = %832
  %845 = load float, ptr %97, align 4
  %846 = fpext float %845 to double
  %847 = call double @sqrt(double noundef %846) #5
  %848 = fptrunc double %847 to float
  store float %848, ptr %98, align 4
  %849 = load float, ptr %95, align 4
  %850 = fneg float %849
  %851 = load float, ptr %98, align 4
  %852 = fsub float %850, %851
  %853 = load float, ptr %94, align 4
  %854 = fmul float 2.000000e+00, %853
  %855 = fdiv float %852, %854
  %856 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 0
  store float %855, ptr %856, align 4
  %857 = load float, ptr %95, align 4
  %858 = fneg float %857
  %859 = load float, ptr %98, align 4
  %860 = fadd float %858, %859
  %861 = load float, ptr %94, align 4
  %862 = fmul float 2.000000e+00, %861
  %863 = fdiv float %860, %862
  %864 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 1
  store float %863, ptr %864, align 4
  store i32 2, ptr %80, align 4
  br label %865

865:                                              ; preds = %844, %843
  br label %866

866:                                              ; preds = %865, %831
  br label %905

867:                                              ; preds = %755
  %868 = load float, ptr %81, align 4
  %869 = load float, ptr %83, align 4
  %870 = load float, ptr %82, align 4
  %871 = load float, ptr %84, align 4
  %872 = fmul float %870, %871
  %873 = call float @llvm.fmuladd.f32(float %868, float %869, float %872)
  %874 = fmul float 3.000000e+00, %873
  %875 = load float, ptr %93, align 4
  %876 = fmul float %874, %875
  store float %876, ptr %99, align 4
  %877 = load float, ptr %81, align 4
  %878 = load float, ptr %81, align 4
  %879 = load float, ptr %82, align 4
  %880 = load float, ptr %82, align 4
  %881 = fmul float %879, %880
  %882 = call float @llvm.fmuladd.f32(float %877, float %878, float %881)
  %883 = load float, ptr %85, align 4
  %884 = load float, ptr %83, align 4
  %885 = load float, ptr %86, align 4
  %886 = load float, ptr %84, align 4
  %887 = fmul float %885, %886
  %888 = call float @llvm.fmuladd.f32(float %883, float %884, float %887)
  %889 = call float @llvm.fmuladd.f32(float 2.000000e+00, float %882, float %888)
  %890 = load float, ptr %93, align 4
  %891 = fmul float %889, %890
  store float %891, ptr %100, align 4
  %892 = load float, ptr %85, align 4
  %893 = load float, ptr %81, align 4
  %894 = load float, ptr %86, align 4
  %895 = load float, ptr %82, align 4
  %896 = fmul float %894, %895
  %897 = call float @llvm.fmuladd.f32(float %892, float %893, float %896)
  %898 = load float, ptr %93, align 4
  %899 = fmul float %897, %898
  store float %899, ptr %101, align 4
  %900 = load float, ptr %99, align 4
  %901 = load float, ptr %100, align 4
  %902 = load float, ptr %101, align 4
  %903 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 0
  %904 = call i32 @stbtt__solve_cubic(float noundef %900, float noundef %901, float noundef %902, ptr noundef %903) #5
  store i32 %904, ptr %80, align 4
  br label %905

905:                                              ; preds = %867, %866
  %906 = load float, ptr %61, align 4
  %907 = load float, ptr %56, align 4
  %908 = fsub float %906, %907
  %909 = load float, ptr %61, align 4
  %910 = load float, ptr %56, align 4
  %911 = fsub float %909, %910
  %912 = load float, ptr %62, align 4
  %913 = load float, ptr %57, align 4
  %914 = fsub float %912, %913
  %915 = load float, ptr %62, align 4
  %916 = load float, ptr %57, align 4
  %917 = fsub float %915, %916
  %918 = fmul float %914, %917
  %919 = call float @llvm.fmuladd.f32(float %908, float %911, float %918)
  store float %919, ptr %92, align 4
  %920 = load float, ptr %92, align 4
  %921 = load float, ptr %55, align 4
  %922 = load float, ptr %55, align 4
  %923 = fmul float %921, %922
  %924 = fcmp olt float %920, %923
  br i1 %924, label %925, label %930

925:                                              ; preds = %905
  %926 = load float, ptr %92, align 4
  %927 = fpext float %926 to double
  %928 = call double @sqrt(double noundef %927) #5
  %929 = fptrunc double %928 to float
  store float %929, ptr %55, align 4
  br label %930

930:                                              ; preds = %925, %905
  %931 = load i32, ptr %80, align 4
  %932 = icmp sge i32 %931, 1
  br i1 %932, label %933, label %1003

933:                                              ; preds = %930
  %934 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 0
  %935 = load float, ptr %934, align 4
  %936 = fcmp oge float %935, 0.000000e+00
  br i1 %936, label %937, label %1003

937:                                              ; preds = %933
  %938 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 0
  %939 = load float, ptr %938, align 4
  %940 = fcmp ole float %939, 1.000000e+00
  br i1 %940, label %941, label %1003

941:                                              ; preds = %937
  %942 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 0
  %943 = load float, ptr %942, align 4
  store float %943, ptr %90, align 4
  %944 = load float, ptr %90, align 4
  %945 = fsub float 1.000000e+00, %944
  store float %945, ptr %91, align 4
  %946 = load float, ptr %91, align 4
  %947 = load float, ptr %91, align 4
  %948 = fmul float %946, %947
  %949 = load float, ptr %61, align 4
  %950 = load float, ptr %90, align 4
  %951 = fmul float 2.000000e+00, %950
  %952 = load float, ptr %91, align 4
  %953 = fmul float %951, %952
  %954 = load float, ptr %74, align 4
  %955 = fmul float %953, %954
  %956 = call float @llvm.fmuladd.f32(float %948, float %949, float %955)
  %957 = load float, ptr %90, align 4
  %958 = load float, ptr %90, align 4
  %959 = fmul float %957, %958
  %960 = load float, ptr %72, align 4
  %961 = call float @llvm.fmuladd.f32(float %959, float %960, float %956)
  store float %961, ptr %88, align 4
  %962 = load float, ptr %91, align 4
  %963 = load float, ptr %91, align 4
  %964 = fmul float %962, %963
  %965 = load float, ptr %62, align 4
  %966 = load float, ptr %90, align 4
  %967 = fmul float 2.000000e+00, %966
  %968 = load float, ptr %91, align 4
  %969 = fmul float %967, %968
  %970 = load float, ptr %75, align 4
  %971 = fmul float %969, %970
  %972 = call float @llvm.fmuladd.f32(float %964, float %965, float %971)
  %973 = load float, ptr %90, align 4
  %974 = load float, ptr %90, align 4
  %975 = fmul float %973, %974
  %976 = load float, ptr %73, align 4
  %977 = call float @llvm.fmuladd.f32(float %975, float %976, float %972)
  store float %977, ptr %89, align 4
  %978 = load float, ptr %88, align 4
  %979 = load float, ptr %56, align 4
  %980 = fsub float %978, %979
  %981 = load float, ptr %88, align 4
  %982 = load float, ptr %56, align 4
  %983 = fsub float %981, %982
  %984 = load float, ptr %89, align 4
  %985 = load float, ptr %57, align 4
  %986 = fsub float %984, %985
  %987 = load float, ptr %89, align 4
  %988 = load float, ptr %57, align 4
  %989 = fsub float %987, %988
  %990 = fmul float %986, %989
  %991 = call float @llvm.fmuladd.f32(float %980, float %983, float %990)
  store float %991, ptr %92, align 4
  %992 = load float, ptr %92, align 4
  %993 = load float, ptr %55, align 4
  %994 = load float, ptr %55, align 4
  %995 = fmul float %993, %994
  %996 = fcmp olt float %992, %995
  br i1 %996, label %997, label %1002

997:                                              ; preds = %941
  %998 = load float, ptr %92, align 4
  %999 = fpext float %998 to double
  %1000 = call double @sqrt(double noundef %999) #5
  %1001 = fptrunc double %1000 to float
  store float %1001, ptr %55, align 4
  br label %1002

1002:                                             ; preds = %997, %941
  br label %1003

1003:                                             ; preds = %1002, %937, %933, %930
  %1004 = load i32, ptr %80, align 4
  %1005 = icmp sge i32 %1004, 2
  br i1 %1005, label %1006, label %1076

1006:                                             ; preds = %1003
  %1007 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 1
  %1008 = load float, ptr %1007, align 4
  %1009 = fcmp oge float %1008, 0.000000e+00
  br i1 %1009, label %1010, label %1076

1010:                                             ; preds = %1006
  %1011 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 1
  %1012 = load float, ptr %1011, align 4
  %1013 = fcmp ole float %1012, 1.000000e+00
  br i1 %1013, label %1014, label %1076

1014:                                             ; preds = %1010
  %1015 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 1
  %1016 = load float, ptr %1015, align 4
  store float %1016, ptr %90, align 4
  %1017 = load float, ptr %90, align 4
  %1018 = fsub float 1.000000e+00, %1017
  store float %1018, ptr %91, align 4
  %1019 = load float, ptr %91, align 4
  %1020 = load float, ptr %91, align 4
  %1021 = fmul float %1019, %1020
  %1022 = load float, ptr %61, align 4
  %1023 = load float, ptr %90, align 4
  %1024 = fmul float 2.000000e+00, %1023
  %1025 = load float, ptr %91, align 4
  %1026 = fmul float %1024, %1025
  %1027 = load float, ptr %74, align 4
  %1028 = fmul float %1026, %1027
  %1029 = call float @llvm.fmuladd.f32(float %1021, float %1022, float %1028)
  %1030 = load float, ptr %90, align 4
  %1031 = load float, ptr %90, align 4
  %1032 = fmul float %1030, %1031
  %1033 = load float, ptr %72, align 4
  %1034 = call float @llvm.fmuladd.f32(float %1032, float %1033, float %1029)
  store float %1034, ptr %88, align 4
  %1035 = load float, ptr %91, align 4
  %1036 = load float, ptr %91, align 4
  %1037 = fmul float %1035, %1036
  %1038 = load float, ptr %62, align 4
  %1039 = load float, ptr %90, align 4
  %1040 = fmul float 2.000000e+00, %1039
  %1041 = load float, ptr %91, align 4
  %1042 = fmul float %1040, %1041
  %1043 = load float, ptr %75, align 4
  %1044 = fmul float %1042, %1043
  %1045 = call float @llvm.fmuladd.f32(float %1037, float %1038, float %1044)
  %1046 = load float, ptr %90, align 4
  %1047 = load float, ptr %90, align 4
  %1048 = fmul float %1046, %1047
  %1049 = load float, ptr %73, align 4
  %1050 = call float @llvm.fmuladd.f32(float %1048, float %1049, float %1045)
  store float %1050, ptr %89, align 4
  %1051 = load float, ptr %88, align 4
  %1052 = load float, ptr %56, align 4
  %1053 = fsub float %1051, %1052
  %1054 = load float, ptr %88, align 4
  %1055 = load float, ptr %56, align 4
  %1056 = fsub float %1054, %1055
  %1057 = load float, ptr %89, align 4
  %1058 = load float, ptr %57, align 4
  %1059 = fsub float %1057, %1058
  %1060 = load float, ptr %89, align 4
  %1061 = load float, ptr %57, align 4
  %1062 = fsub float %1060, %1061
  %1063 = fmul float %1059, %1062
  %1064 = call float @llvm.fmuladd.f32(float %1053, float %1056, float %1063)
  store float %1064, ptr %92, align 4
  %1065 = load float, ptr %92, align 4
  %1066 = load float, ptr %55, align 4
  %1067 = load float, ptr %55, align 4
  %1068 = fmul float %1066, %1067
  %1069 = fcmp olt float %1065, %1068
  br i1 %1069, label %1070, label %1075

1070:                                             ; preds = %1014
  %1071 = load float, ptr %92, align 4
  %1072 = fpext float %1071 to double
  %1073 = call double @sqrt(double noundef %1072) #5
  %1074 = fptrunc double %1073 to float
  store float %1074, ptr %55, align 4
  br label %1075

1075:                                             ; preds = %1070, %1014
  br label %1076

1076:                                             ; preds = %1075, %1010, %1006, %1003
  %1077 = load i32, ptr %80, align 4
  %1078 = icmp sge i32 %1077, 3
  br i1 %1078, label %1079, label %1149

1079:                                             ; preds = %1076
  %1080 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 2
  %1081 = load float, ptr %1080, align 4
  %1082 = fcmp oge float %1081, 0.000000e+00
  br i1 %1082, label %1083, label %1149

1083:                                             ; preds = %1079
  %1084 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 2
  %1085 = load float, ptr %1084, align 4
  %1086 = fcmp ole float %1085, 1.000000e+00
  br i1 %1086, label %1087, label %1149

1087:                                             ; preds = %1083
  %1088 = getelementptr inbounds [3 x float], ptr %87, i64 0, i64 2
  %1089 = load float, ptr %1088, align 4
  store float %1089, ptr %90, align 4
  %1090 = load float, ptr %90, align 4
  %1091 = fsub float 1.000000e+00, %1090
  store float %1091, ptr %91, align 4
  %1092 = load float, ptr %91, align 4
  %1093 = load float, ptr %91, align 4
  %1094 = fmul float %1092, %1093
  %1095 = load float, ptr %61, align 4
  %1096 = load float, ptr %90, align 4
  %1097 = fmul float 2.000000e+00, %1096
  %1098 = load float, ptr %91, align 4
  %1099 = fmul float %1097, %1098
  %1100 = load float, ptr %74, align 4
  %1101 = fmul float %1099, %1100
  %1102 = call float @llvm.fmuladd.f32(float %1094, float %1095, float %1101)
  %1103 = load float, ptr %90, align 4
  %1104 = load float, ptr %90, align 4
  %1105 = fmul float %1103, %1104
  %1106 = load float, ptr %72, align 4
  %1107 = call float @llvm.fmuladd.f32(float %1105, float %1106, float %1102)
  store float %1107, ptr %88, align 4
  %1108 = load float, ptr %91, align 4
  %1109 = load float, ptr %91, align 4
  %1110 = fmul float %1108, %1109
  %1111 = load float, ptr %62, align 4
  %1112 = load float, ptr %90, align 4
  %1113 = fmul float 2.000000e+00, %1112
  %1114 = load float, ptr %91, align 4
  %1115 = fmul float %1113, %1114
  %1116 = load float, ptr %75, align 4
  %1117 = fmul float %1115, %1116
  %1118 = call float @llvm.fmuladd.f32(float %1110, float %1111, float %1117)
  %1119 = load float, ptr %90, align 4
  %1120 = load float, ptr %90, align 4
  %1121 = fmul float %1119, %1120
  %1122 = load float, ptr %73, align 4
  %1123 = call float @llvm.fmuladd.f32(float %1121, float %1122, float %1118)
  store float %1123, ptr %89, align 4
  %1124 = load float, ptr %88, align 4
  %1125 = load float, ptr %56, align 4
  %1126 = fsub float %1124, %1125
  %1127 = load float, ptr %88, align 4
  %1128 = load float, ptr %56, align 4
  %1129 = fsub float %1127, %1128
  %1130 = load float, ptr %89, align 4
  %1131 = load float, ptr %57, align 4
  %1132 = fsub float %1130, %1131
  %1133 = load float, ptr %89, align 4
  %1134 = load float, ptr %57, align 4
  %1135 = fsub float %1133, %1134
  %1136 = fmul float %1132, %1135
  %1137 = call float @llvm.fmuladd.f32(float %1126, float %1129, float %1136)
  store float %1137, ptr %92, align 4
  %1138 = load float, ptr %92, align 4
  %1139 = load float, ptr %55, align 4
  %1140 = load float, ptr %55, align 4
  %1141 = fmul float %1139, %1140
  %1142 = fcmp olt float %1138, %1141
  br i1 %1142, label %1143, label %1148

1143:                                             ; preds = %1087
  %1144 = load float, ptr %92, align 4
  %1145 = fpext float %1144 to double
  %1146 = call double @sqrt(double noundef %1145) #5
  %1147 = fptrunc double %1146 to float
  store float %1147, ptr %55, align 4
  br label %1148

1148:                                             ; preds = %1143, %1087
  br label %1149

1149:                                             ; preds = %1148, %1083, %1079, %1076
  br label %1150

1150:                                             ; preds = %1149, %749, %743, %737, %730
  br label %1151

1151:                                             ; preds = %1150, %580
  br label %1152

1152:                                             ; preds = %1151, %579
  br label %1153

1153:                                             ; preds = %1152
  %1154 = load i32, ptr %35, align 4
  %1155 = add nsw i32 %1154, 1
  store i32 %1155, ptr %35, align 4
  br label %429, !llvm.loop !51

1156:                                             ; preds = %429
  %1157 = load i32, ptr %60, align 4
  %1158 = icmp eq i32 %1157, 0
  br i1 %1158, label %1159, label %1162

1159:                                             ; preds = %1156
  %1160 = load float, ptr %55, align 4
  %1161 = fneg float %1160
  store float %1161, ptr %55, align 4
  br label %1162

1162:                                             ; preds = %1159, %1156
  %1163 = load i8, ptr %16, align 1
  %1164 = zext i8 %1163 to i32
  %1165 = sitofp i32 %1164 to float
  %1166 = load float, ptr %17, align 4
  %1167 = load float, ptr %55, align 4
  %1168 = call float @llvm.fmuladd.f32(float %1166, float %1167, float %1165)
  store float %1168, ptr %54, align 4
  %1169 = load float, ptr %54, align 4
  %1170 = fcmp olt float %1169, 0.000000e+00
  br i1 %1170, label %1171, label %1172

1171:                                             ; preds = %1162
  store float 0.000000e+00, ptr %54, align 4
  br label %1177

1172:                                             ; preds = %1162
  %1173 = load float, ptr %54, align 4
  %1174 = fcmp ogt float %1173, 2.550000e+02
  br i1 %1174, label %1175, label %1176

1175:                                             ; preds = %1172
  store float 2.550000e+02, ptr %54, align 4
  br label %1176

1176:                                             ; preds = %1175, %1172
  br label %1177

1177:                                             ; preds = %1176, %1171
  %1178 = load float, ptr %54, align 4
  %1179 = fptoui float %1178 to i8
  %1180 = load ptr, ptr %30, align 8
  %1181 = load i32, ptr %34, align 4
  %1182 = load i32, ptr %25, align 4
  %1183 = sub nsw i32 %1181, %1182
  %1184 = load i32, ptr %28, align 4
  %1185 = mul nsw i32 %1183, %1184
  %1186 = load i32, ptr %33, align 4
  %1187 = load i32, ptr %24, align 4
  %1188 = sub nsw i32 %1186, %1187
  %1189 = add nsw i32 %1185, %1188
  %1190 = sext i32 %1189 to i64
  %1191 = getelementptr inbounds i8, ptr %1180, i64 %1190
  store i8 %1179, ptr %1191, align 1
  br label %1192

1192:                                             ; preds = %1177
  %1193 = load i32, ptr %33, align 4
  %1194 = add nsw i32 %1193, 1
  store i32 %1194, ptr %33, align 4
  br label %407, !llvm.loop !52

1195:                                             ; preds = %407
  br label %1196

1196:                                             ; preds = %1195
  %1197 = load i32, ptr %34, align 4
  %1198 = add nsw i32 %1197, 1
  store i32 %1198, ptr %34, align 4
  br label %401, !llvm.loop !53

1199:                                             ; preds = %401
  %1200 = load ptr, ptr %12, align 8
  %1201 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %1200, i32 0, i32 0
  %1202 = load ptr, ptr %1201, align 8
  %1203 = load ptr, ptr %37, align 8
  call void @free(ptr noundef %1203) #5
  %1204 = load ptr, ptr %12, align 8
  %1205 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %1204, i32 0, i32 0
  %1206 = load ptr, ptr %1205, align 8
  %1207 = load ptr, ptr %38, align 8
  call void @free(ptr noundef %1207) #5
  %1208 = load ptr, ptr %30, align 8
  store ptr %1208, ptr %11, align 8
  br label %1209

1209:                                             ; preds = %1199, %139, %106
  %1210 = load ptr, ptr %11, align 8
  ret ptr %1210
}

declare dso_local double @sqrt(double noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__compute_crossings_x(float noundef %0, float noundef %1, i32 noundef %2, ptr noundef %3) #0 {
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca [2 x float], align 4
  %11 = alloca [2 x float], align 4
  %12 = alloca float, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca float, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca [2 x float], align 4
  %29 = alloca [2 x float], align 4
  %30 = alloca [2 x float], align 4
  %31 = alloca [2 x [2 x float]], align 16
  %32 = alloca float, align 4
  %33 = alloca i32, align 4
  store float %0, ptr %5, align 4
  store float %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store ptr %3, ptr %8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %11, ptr align 4 @__const.stbtt__compute_crossings_x.ray, i64 8, i1 false)
  store i32 0, ptr %13, align 4
  %34 = load float, ptr %6, align 4
  %35 = fpext float %34 to double
  %36 = call double @fmod(double noundef %35, double noundef 1.000000e+00) #5
  %37 = fptrunc double %36 to float
  store float %37, ptr %12, align 4
  %38 = load float, ptr %12, align 4
  %39 = fcmp olt float %38, 0x3F847AE140000000
  br i1 %39, label %40, label %43

40:                                               ; preds = %4
  %41 = load float, ptr %6, align 4
  %42 = fadd float %41, 0x3F847AE140000000
  store float %42, ptr %6, align 4
  br label %50

43:                                               ; preds = %4
  %44 = load float, ptr %12, align 4
  %45 = fcmp ogt float %44, 0x3FEFAE1480000000
  br i1 %45, label %46, label %49

46:                                               ; preds = %43
  %47 = load float, ptr %6, align 4
  %48 = fsub float %47, 0x3F847AE140000000
  store float %48, ptr %6, align 4
  br label %49

49:                                               ; preds = %46, %43
  br label %50

50:                                               ; preds = %49, %40
  %51 = load float, ptr %5, align 4
  %52 = getelementptr inbounds [2 x float], ptr %10, i64 0, i64 0
  store float %51, ptr %52, align 4
  %53 = load float, ptr %6, align 4
  %54 = getelementptr inbounds [2 x float], ptr %10, i64 0, i64 1
  store float %53, ptr %54, align 4
  store i32 0, ptr %9, align 4
  br label %55

55:                                               ; preds = %484, %50
  %56 = load i32, ptr %9, align 4
  %57 = load i32, ptr %7, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %487

59:                                               ; preds = %55
  %60 = load ptr, ptr %8, align 8
  %61 = load i32, ptr %9, align 4
  %62 = sext i32 %61 to i64
  %63 = getelementptr inbounds %struct.stbtt_vertex, ptr %60, i64 %62
  %64 = getelementptr inbounds %struct.stbtt_vertex, ptr %63, i32 0, i32 6
  %65 = load i8, ptr %64, align 2
  %66 = zext i8 %65 to i32
  %67 = icmp eq i32 %66, 2
  br i1 %67, label %68, label %167

68:                                               ; preds = %59
  %69 = load ptr, ptr %8, align 8
  %70 = load i32, ptr %9, align 4
  %71 = sub nsw i32 %70, 1
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds %struct.stbtt_vertex, ptr %69, i64 %72
  %74 = getelementptr inbounds %struct.stbtt_vertex, ptr %73, i32 0, i32 0
  %75 = load i16, ptr %74, align 2
  %76 = sext i16 %75 to i32
  store i32 %76, ptr %14, align 4
  %77 = load ptr, ptr %8, align 8
  %78 = load i32, ptr %9, align 4
  %79 = sub nsw i32 %78, 1
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds %struct.stbtt_vertex, ptr %77, i64 %80
  %82 = getelementptr inbounds %struct.stbtt_vertex, ptr %81, i32 0, i32 1
  %83 = load i16, ptr %82, align 2
  %84 = sext i16 %83 to i32
  store i32 %84, ptr %15, align 4
  %85 = load ptr, ptr %8, align 8
  %86 = load i32, ptr %9, align 4
  %87 = sext i32 %86 to i64
  %88 = getelementptr inbounds %struct.stbtt_vertex, ptr %85, i64 %87
  %89 = getelementptr inbounds %struct.stbtt_vertex, ptr %88, i32 0, i32 0
  %90 = load i16, ptr %89, align 2
  %91 = sext i16 %90 to i32
  store i32 %91, ptr %16, align 4
  %92 = load ptr, ptr %8, align 8
  %93 = load i32, ptr %9, align 4
  %94 = sext i32 %93 to i64
  %95 = getelementptr inbounds %struct.stbtt_vertex, ptr %92, i64 %94
  %96 = getelementptr inbounds %struct.stbtt_vertex, ptr %95, i32 0, i32 1
  %97 = load i16, ptr %96, align 2
  %98 = sext i16 %97 to i32
  store i32 %98, ptr %17, align 4
  %99 = load float, ptr %6, align 4
  %100 = load i32, ptr %15, align 4
  %101 = load i32, ptr %17, align 4
  %102 = icmp slt i32 %100, %101
  br i1 %102, label %103, label %105

103:                                              ; preds = %68
  %104 = load i32, ptr %15, align 4
  br label %107

105:                                              ; preds = %68
  %106 = load i32, ptr %17, align 4
  br label %107

107:                                              ; preds = %105, %103
  %108 = phi i32 [ %104, %103 ], [ %106, %105 ]
  %109 = sitofp i32 %108 to float
  %110 = fcmp ogt float %99, %109
  br i1 %110, label %111, label %166

111:                                              ; preds = %107
  %112 = load float, ptr %6, align 4
  %113 = load i32, ptr %15, align 4
  %114 = load i32, ptr %17, align 4
  %115 = icmp slt i32 %113, %114
  br i1 %115, label %116, label %118

116:                                              ; preds = %111
  %117 = load i32, ptr %17, align 4
  br label %120

118:                                              ; preds = %111
  %119 = load i32, ptr %15, align 4
  br label %120

120:                                              ; preds = %118, %116
  %121 = phi i32 [ %117, %116 ], [ %119, %118 ]
  %122 = sitofp i32 %121 to float
  %123 = fcmp olt float %112, %122
  br i1 %123, label %124, label %166

124:                                              ; preds = %120
  %125 = load float, ptr %5, align 4
  %126 = load i32, ptr %14, align 4
  %127 = load i32, ptr %16, align 4
  %128 = icmp slt i32 %126, %127
  br i1 %128, label %129, label %131

129:                                              ; preds = %124
  %130 = load i32, ptr %14, align 4
  br label %133

131:                                              ; preds = %124
  %132 = load i32, ptr %16, align 4
  br label %133

133:                                              ; preds = %131, %129
  %134 = phi i32 [ %130, %129 ], [ %132, %131 ]
  %135 = sitofp i32 %134 to float
  %136 = fcmp ogt float %125, %135
  br i1 %136, label %137, label %166

137:                                              ; preds = %133
  %138 = load float, ptr %6, align 4
  %139 = load i32, ptr %15, align 4
  %140 = sitofp i32 %139 to float
  %141 = fsub float %138, %140
  %142 = load i32, ptr %17, align 4
  %143 = load i32, ptr %15, align 4
  %144 = sub nsw i32 %142, %143
  %145 = sitofp i32 %144 to float
  %146 = fdiv float %141, %145
  %147 = load i32, ptr %16, align 4
  %148 = load i32, ptr %14, align 4
  %149 = sub nsw i32 %147, %148
  %150 = sitofp i32 %149 to float
  %151 = load i32, ptr %14, align 4
  %152 = sitofp i32 %151 to float
  %153 = call float @llvm.fmuladd.f32(float %146, float %150, float %152)
  store float %153, ptr %18, align 4
  %154 = load float, ptr %18, align 4
  %155 = load float, ptr %5, align 4
  %156 = fcmp olt float %154, %155
  br i1 %156, label %157, label %165

157:                                              ; preds = %137
  %158 = load i32, ptr %15, align 4
  %159 = load i32, ptr %17, align 4
  %160 = icmp slt i32 %158, %159
  %161 = zext i1 %160 to i64
  %162 = select i1 %160, i32 1, i32 -1
  %163 = load i32, ptr %13, align 4
  %164 = add nsw i32 %163, %162
  store i32 %164, ptr %13, align 4
  br label %165

165:                                              ; preds = %157, %137
  br label %166

166:                                              ; preds = %165, %133, %120, %107
  br label %167

167:                                              ; preds = %166, %59
  %168 = load ptr, ptr %8, align 8
  %169 = load i32, ptr %9, align 4
  %170 = sext i32 %169 to i64
  %171 = getelementptr inbounds %struct.stbtt_vertex, ptr %168, i64 %170
  %172 = getelementptr inbounds %struct.stbtt_vertex, ptr %171, i32 0, i32 6
  %173 = load i8, ptr %172, align 2
  %174 = zext i8 %173 to i32
  %175 = icmp eq i32 %174, 3
  br i1 %175, label %176, label %483

176:                                              ; preds = %167
  %177 = load ptr, ptr %8, align 8
  %178 = load i32, ptr %9, align 4
  %179 = sub nsw i32 %178, 1
  %180 = sext i32 %179 to i64
  %181 = getelementptr inbounds %struct.stbtt_vertex, ptr %177, i64 %180
  %182 = getelementptr inbounds %struct.stbtt_vertex, ptr %181, i32 0, i32 0
  %183 = load i16, ptr %182, align 2
  %184 = sext i16 %183 to i32
  store i32 %184, ptr %19, align 4
  %185 = load ptr, ptr %8, align 8
  %186 = load i32, ptr %9, align 4
  %187 = sub nsw i32 %186, 1
  %188 = sext i32 %187 to i64
  %189 = getelementptr inbounds %struct.stbtt_vertex, ptr %185, i64 %188
  %190 = getelementptr inbounds %struct.stbtt_vertex, ptr %189, i32 0, i32 1
  %191 = load i16, ptr %190, align 2
  %192 = sext i16 %191 to i32
  store i32 %192, ptr %20, align 4
  %193 = load ptr, ptr %8, align 8
  %194 = load i32, ptr %9, align 4
  %195 = sext i32 %194 to i64
  %196 = getelementptr inbounds %struct.stbtt_vertex, ptr %193, i64 %195
  %197 = getelementptr inbounds %struct.stbtt_vertex, ptr %196, i32 0, i32 2
  %198 = load i16, ptr %197, align 2
  %199 = sext i16 %198 to i32
  store i32 %199, ptr %21, align 4
  %200 = load ptr, ptr %8, align 8
  %201 = load i32, ptr %9, align 4
  %202 = sext i32 %201 to i64
  %203 = getelementptr inbounds %struct.stbtt_vertex, ptr %200, i64 %202
  %204 = getelementptr inbounds %struct.stbtt_vertex, ptr %203, i32 0, i32 3
  %205 = load i16, ptr %204, align 2
  %206 = sext i16 %205 to i32
  store i32 %206, ptr %22, align 4
  %207 = load ptr, ptr %8, align 8
  %208 = load i32, ptr %9, align 4
  %209 = sext i32 %208 to i64
  %210 = getelementptr inbounds %struct.stbtt_vertex, ptr %207, i64 %209
  %211 = getelementptr inbounds %struct.stbtt_vertex, ptr %210, i32 0, i32 0
  %212 = load i16, ptr %211, align 2
  %213 = sext i16 %212 to i32
  store i32 %213, ptr %23, align 4
  %214 = load ptr, ptr %8, align 8
  %215 = load i32, ptr %9, align 4
  %216 = sext i32 %215 to i64
  %217 = getelementptr inbounds %struct.stbtt_vertex, ptr %214, i64 %216
  %218 = getelementptr inbounds %struct.stbtt_vertex, ptr %217, i32 0, i32 1
  %219 = load i16, ptr %218, align 2
  %220 = sext i16 %219 to i32
  store i32 %220, ptr %24, align 4
  %221 = load i32, ptr %19, align 4
  %222 = load i32, ptr %21, align 4
  %223 = load i32, ptr %23, align 4
  %224 = icmp slt i32 %222, %223
  br i1 %224, label %225, label %227

225:                                              ; preds = %176
  %226 = load i32, ptr %21, align 4
  br label %229

227:                                              ; preds = %176
  %228 = load i32, ptr %23, align 4
  br label %229

229:                                              ; preds = %227, %225
  %230 = phi i32 [ %226, %225 ], [ %228, %227 ]
  %231 = icmp slt i32 %221, %230
  br i1 %231, label %232, label %234

232:                                              ; preds = %229
  %233 = load i32, ptr %19, align 4
  br label %244

234:                                              ; preds = %229
  %235 = load i32, ptr %21, align 4
  %236 = load i32, ptr %23, align 4
  %237 = icmp slt i32 %235, %236
  br i1 %237, label %238, label %240

238:                                              ; preds = %234
  %239 = load i32, ptr %21, align 4
  br label %242

240:                                              ; preds = %234
  %241 = load i32, ptr %23, align 4
  br label %242

242:                                              ; preds = %240, %238
  %243 = phi i32 [ %239, %238 ], [ %241, %240 ]
  br label %244

244:                                              ; preds = %242, %232
  %245 = phi i32 [ %233, %232 ], [ %243, %242 ]
  store i32 %245, ptr %25, align 4
  %246 = load i32, ptr %20, align 4
  %247 = load i32, ptr %22, align 4
  %248 = load i32, ptr %24, align 4
  %249 = icmp slt i32 %247, %248
  br i1 %249, label %250, label %252

250:                                              ; preds = %244
  %251 = load i32, ptr %22, align 4
  br label %254

252:                                              ; preds = %244
  %253 = load i32, ptr %24, align 4
  br label %254

254:                                              ; preds = %252, %250
  %255 = phi i32 [ %251, %250 ], [ %253, %252 ]
  %256 = icmp slt i32 %246, %255
  br i1 %256, label %257, label %259

257:                                              ; preds = %254
  %258 = load i32, ptr %20, align 4
  br label %269

259:                                              ; preds = %254
  %260 = load i32, ptr %22, align 4
  %261 = load i32, ptr %24, align 4
  %262 = icmp slt i32 %260, %261
  br i1 %262, label %263, label %265

263:                                              ; preds = %259
  %264 = load i32, ptr %22, align 4
  br label %267

265:                                              ; preds = %259
  %266 = load i32, ptr %24, align 4
  br label %267

267:                                              ; preds = %265, %263
  %268 = phi i32 [ %264, %263 ], [ %266, %265 ]
  br label %269

269:                                              ; preds = %267, %257
  %270 = phi i32 [ %258, %257 ], [ %268, %267 ]
  store i32 %270, ptr %26, align 4
  %271 = load i32, ptr %20, align 4
  %272 = load i32, ptr %22, align 4
  %273 = load i32, ptr %24, align 4
  %274 = icmp slt i32 %272, %273
  br i1 %274, label %275, label %277

275:                                              ; preds = %269
  %276 = load i32, ptr %24, align 4
  br label %279

277:                                              ; preds = %269
  %278 = load i32, ptr %22, align 4
  br label %279

279:                                              ; preds = %277, %275
  %280 = phi i32 [ %276, %275 ], [ %278, %277 ]
  %281 = icmp slt i32 %271, %280
  br i1 %281, label %282, label %292

282:                                              ; preds = %279
  %283 = load i32, ptr %22, align 4
  %284 = load i32, ptr %24, align 4
  %285 = icmp slt i32 %283, %284
  br i1 %285, label %286, label %288

286:                                              ; preds = %282
  %287 = load i32, ptr %24, align 4
  br label %290

288:                                              ; preds = %282
  %289 = load i32, ptr %22, align 4
  br label %290

290:                                              ; preds = %288, %286
  %291 = phi i32 [ %287, %286 ], [ %289, %288 ]
  br label %294

292:                                              ; preds = %279
  %293 = load i32, ptr %20, align 4
  br label %294

294:                                              ; preds = %292, %290
  %295 = phi i32 [ %291, %290 ], [ %293, %292 ]
  store i32 %295, ptr %27, align 4
  %296 = load float, ptr %6, align 4
  %297 = load i32, ptr %26, align 4
  %298 = sitofp i32 %297 to float
  %299 = fcmp ogt float %296, %298
  br i1 %299, label %300, label %482

300:                                              ; preds = %294
  %301 = load float, ptr %6, align 4
  %302 = load i32, ptr %27, align 4
  %303 = sitofp i32 %302 to float
  %304 = fcmp olt float %301, %303
  br i1 %304, label %305, label %482

305:                                              ; preds = %300
  %306 = load float, ptr %5, align 4
  %307 = load i32, ptr %25, align 4
  %308 = sitofp i32 %307 to float
  %309 = fcmp ogt float %306, %308
  br i1 %309, label %310, label %482

310:                                              ; preds = %305
  %311 = load i32, ptr %19, align 4
  %312 = sitofp i32 %311 to float
  %313 = getelementptr inbounds [2 x float], ptr %28, i64 0, i64 0
  store float %312, ptr %313, align 4
  %314 = load i32, ptr %20, align 4
  %315 = sitofp i32 %314 to float
  %316 = getelementptr inbounds [2 x float], ptr %28, i64 0, i64 1
  store float %315, ptr %316, align 4
  %317 = load i32, ptr %21, align 4
  %318 = sitofp i32 %317 to float
  %319 = getelementptr inbounds [2 x float], ptr %29, i64 0, i64 0
  store float %318, ptr %319, align 4
  %320 = load i32, ptr %22, align 4
  %321 = sitofp i32 %320 to float
  %322 = getelementptr inbounds [2 x float], ptr %29, i64 0, i64 1
  store float %321, ptr %322, align 4
  %323 = load i32, ptr %23, align 4
  %324 = sitofp i32 %323 to float
  %325 = getelementptr inbounds [2 x float], ptr %30, i64 0, i64 0
  store float %324, ptr %325, align 4
  %326 = load i32, ptr %24, align 4
  %327 = sitofp i32 %326 to float
  %328 = getelementptr inbounds [2 x float], ptr %30, i64 0, i64 1
  store float %327, ptr %328, align 4
  %329 = getelementptr inbounds [2 x float], ptr %28, i64 0, i64 0
  %330 = getelementptr inbounds [2 x float], ptr %29, i64 0, i64 0
  %331 = call i32 @stbtt__equal(ptr noundef %329, ptr noundef %330) #5
  %332 = icmp ne i32 %331, 0
  br i1 %332, label %338, label %333

333:                                              ; preds = %310
  %334 = getelementptr inbounds [2 x float], ptr %29, i64 0, i64 0
  %335 = getelementptr inbounds [2 x float], ptr %30, i64 0, i64 0
  %336 = call i32 @stbtt__equal(ptr noundef %334, ptr noundef %335) #5
  %337 = icmp ne i32 %336, 0
  br i1 %337, label %338, label %437

338:                                              ; preds = %333, %310
  %339 = load ptr, ptr %8, align 8
  %340 = load i32, ptr %9, align 4
  %341 = sub nsw i32 %340, 1
  %342 = sext i32 %341 to i64
  %343 = getelementptr inbounds %struct.stbtt_vertex, ptr %339, i64 %342
  %344 = getelementptr inbounds %struct.stbtt_vertex, ptr %343, i32 0, i32 0
  %345 = load i16, ptr %344, align 2
  %346 = sext i16 %345 to i32
  store i32 %346, ptr %19, align 4
  %347 = load ptr, ptr %8, align 8
  %348 = load i32, ptr %9, align 4
  %349 = sub nsw i32 %348, 1
  %350 = sext i32 %349 to i64
  %351 = getelementptr inbounds %struct.stbtt_vertex, ptr %347, i64 %350
  %352 = getelementptr inbounds %struct.stbtt_vertex, ptr %351, i32 0, i32 1
  %353 = load i16, ptr %352, align 2
  %354 = sext i16 %353 to i32
  store i32 %354, ptr %20, align 4
  %355 = load ptr, ptr %8, align 8
  %356 = load i32, ptr %9, align 4
  %357 = sext i32 %356 to i64
  %358 = getelementptr inbounds %struct.stbtt_vertex, ptr %355, i64 %357
  %359 = getelementptr inbounds %struct.stbtt_vertex, ptr %358, i32 0, i32 0
  %360 = load i16, ptr %359, align 2
  %361 = sext i16 %360 to i32
  store i32 %361, ptr %21, align 4
  %362 = load ptr, ptr %8, align 8
  %363 = load i32, ptr %9, align 4
  %364 = sext i32 %363 to i64
  %365 = getelementptr inbounds %struct.stbtt_vertex, ptr %362, i64 %364
  %366 = getelementptr inbounds %struct.stbtt_vertex, ptr %365, i32 0, i32 1
  %367 = load i16, ptr %366, align 2
  %368 = sext i16 %367 to i32
  store i32 %368, ptr %22, align 4
  %369 = load float, ptr %6, align 4
  %370 = load i32, ptr %20, align 4
  %371 = load i32, ptr %22, align 4
  %372 = icmp slt i32 %370, %371
  br i1 %372, label %373, label %375

373:                                              ; preds = %338
  %374 = load i32, ptr %20, align 4
  br label %377

375:                                              ; preds = %338
  %376 = load i32, ptr %22, align 4
  br label %377

377:                                              ; preds = %375, %373
  %378 = phi i32 [ %374, %373 ], [ %376, %375 ]
  %379 = sitofp i32 %378 to float
  %380 = fcmp ogt float %369, %379
  br i1 %380, label %381, label %436

381:                                              ; preds = %377
  %382 = load float, ptr %6, align 4
  %383 = load i32, ptr %20, align 4
  %384 = load i32, ptr %22, align 4
  %385 = icmp slt i32 %383, %384
  br i1 %385, label %386, label %388

386:                                              ; preds = %381
  %387 = load i32, ptr %22, align 4
  br label %390

388:                                              ; preds = %381
  %389 = load i32, ptr %20, align 4
  br label %390

390:                                              ; preds = %388, %386
  %391 = phi i32 [ %387, %386 ], [ %389, %388 ]
  %392 = sitofp i32 %391 to float
  %393 = fcmp olt float %382, %392
  br i1 %393, label %394, label %436

394:                                              ; preds = %390
  %395 = load float, ptr %5, align 4
  %396 = load i32, ptr %19, align 4
  %397 = load i32, ptr %21, align 4
  %398 = icmp slt i32 %396, %397
  br i1 %398, label %399, label %401

399:                                              ; preds = %394
  %400 = load i32, ptr %19, align 4
  br label %403

401:                                              ; preds = %394
  %402 = load i32, ptr %21, align 4
  br label %403

403:                                              ; preds = %401, %399
  %404 = phi i32 [ %400, %399 ], [ %402, %401 ]
  %405 = sitofp i32 %404 to float
  %406 = fcmp ogt float %395, %405
  br i1 %406, label %407, label %436

407:                                              ; preds = %403
  %408 = load float, ptr %6, align 4
  %409 = load i32, ptr %20, align 4
  %410 = sitofp i32 %409 to float
  %411 = fsub float %408, %410
  %412 = load i32, ptr %22, align 4
  %413 = load i32, ptr %20, align 4
  %414 = sub nsw i32 %412, %413
  %415 = sitofp i32 %414 to float
  %416 = fdiv float %411, %415
  %417 = load i32, ptr %21, align 4
  %418 = load i32, ptr %19, align 4
  %419 = sub nsw i32 %417, %418
  %420 = sitofp i32 %419 to float
  %421 = load i32, ptr %19, align 4
  %422 = sitofp i32 %421 to float
  %423 = call float @llvm.fmuladd.f32(float %416, float %420, float %422)
  store float %423, ptr %32, align 4
  %424 = load float, ptr %32, align 4
  %425 = load float, ptr %5, align 4
  %426 = fcmp olt float %424, %425
  br i1 %426, label %427, label %435

427:                                              ; preds = %407
  %428 = load i32, ptr %20, align 4
  %429 = load i32, ptr %22, align 4
  %430 = icmp slt i32 %428, %429
  %431 = zext i1 %430 to i64
  %432 = select i1 %430, i32 1, i32 -1
  %433 = load i32, ptr %13, align 4
  %434 = add nsw i32 %433, %432
  store i32 %434, ptr %13, align 4
  br label %435

435:                                              ; preds = %427, %407
  br label %436

436:                                              ; preds = %435, %403, %390, %377
  br label %481

437:                                              ; preds = %333
  %438 = getelementptr inbounds [2 x float], ptr %10, i64 0, i64 0
  %439 = getelementptr inbounds [2 x float], ptr %11, i64 0, i64 0
  %440 = getelementptr inbounds [2 x float], ptr %28, i64 0, i64 0
  %441 = getelementptr inbounds [2 x float], ptr %29, i64 0, i64 0
  %442 = getelementptr inbounds [2 x float], ptr %30, i64 0, i64 0
  %443 = getelementptr inbounds [2 x [2 x float]], ptr %31, i64 0, i64 0
  %444 = call i32 @stbtt__ray_intersect_bezier(ptr noundef %438, ptr noundef %439, ptr noundef %440, ptr noundef %441, ptr noundef %442, ptr noundef %443) #5
  store i32 %444, ptr %33, align 4
  %445 = load i32, ptr %33, align 4
  %446 = icmp sge i32 %445, 1
  br i1 %446, label %447, label %462

447:                                              ; preds = %437
  %448 = getelementptr inbounds [2 x [2 x float]], ptr %31, i64 0, i64 0
  %449 = getelementptr inbounds [2 x float], ptr %448, i64 0, i64 0
  %450 = load float, ptr %449, align 16
  %451 = fcmp olt float %450, 0.000000e+00
  br i1 %451, label %452, label %461

452:                                              ; preds = %447
  %453 = getelementptr inbounds [2 x [2 x float]], ptr %31, i64 0, i64 0
  %454 = getelementptr inbounds [2 x float], ptr %453, i64 0, i64 1
  %455 = load float, ptr %454, align 4
  %456 = fcmp olt float %455, 0.000000e+00
  %457 = zext i1 %456 to i64
  %458 = select i1 %456, i32 -1, i32 1
  %459 = load i32, ptr %13, align 4
  %460 = add nsw i32 %459, %458
  store i32 %460, ptr %13, align 4
  br label %461

461:                                              ; preds = %452, %447
  br label %462

462:                                              ; preds = %461, %437
  %463 = load i32, ptr %33, align 4
  %464 = icmp sge i32 %463, 2
  br i1 %464, label %465, label %480

465:                                              ; preds = %462
  %466 = getelementptr inbounds [2 x [2 x float]], ptr %31, i64 0, i64 1
  %467 = getelementptr inbounds [2 x float], ptr %466, i64 0, i64 0
  %468 = load float, ptr %467, align 8
  %469 = fcmp olt float %468, 0.000000e+00
  br i1 %469, label %470, label %479

470:                                              ; preds = %465
  %471 = getelementptr inbounds [2 x [2 x float]], ptr %31, i64 0, i64 1
  %472 = getelementptr inbounds [2 x float], ptr %471, i64 0, i64 1
  %473 = load float, ptr %472, align 4
  %474 = fcmp olt float %473, 0.000000e+00
  %475 = zext i1 %474 to i64
  %476 = select i1 %474, i32 -1, i32 1
  %477 = load i32, ptr %13, align 4
  %478 = add nsw i32 %477, %476
  store i32 %478, ptr %13, align 4
  br label %479

479:                                              ; preds = %470, %465
  br label %480

480:                                              ; preds = %479, %462
  br label %481

481:                                              ; preds = %480, %436
  br label %482

482:                                              ; preds = %481, %305, %300, %294
  br label %483

483:                                              ; preds = %482, %167
  br label %484

484:                                              ; preds = %483
  %485 = load i32, ptr %9, align 4
  %486 = add nsw i32 %485, 1
  store i32 %486, ptr %9, align 4
  br label %55, !llvm.loop !54

487:                                              ; preds = %55
  %488 = load i32, ptr %13, align 4
  ret i32 %488
}

declare dso_local double @fabs(double noundef) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__solve_cubic(float noundef %0, float noundef %1, float noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca ptr, align 8
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  store float %0, ptr %6, align 4
  store float %1, ptr %7, align 4
  store float %2, ptr %8, align 4
  store ptr %3, ptr %9, align 8
  %22 = load float, ptr %6, align 4
  %23 = fneg float %22
  %24 = fdiv float %23, 3.000000e+00
  store float %24, ptr %10, align 4
  %25 = load float, ptr %7, align 4
  %26 = load float, ptr %6, align 4
  %27 = load float, ptr %6, align 4
  %28 = fmul float %26, %27
  %29 = fdiv float %28, 3.000000e+00
  %30 = fsub float %25, %29
  store float %30, ptr %11, align 4
  %31 = load float, ptr %6, align 4
  %32 = load float, ptr %6, align 4
  %33 = fmul float 2.000000e+00, %32
  %34 = load float, ptr %6, align 4
  %35 = load float, ptr %7, align 4
  %36 = fmul float 9.000000e+00, %35
  %37 = fneg float %36
  %38 = call float @llvm.fmuladd.f32(float %33, float %34, float %37)
  %39 = fmul float %31, %38
  %40 = fdiv float %39, 2.700000e+01
  %41 = load float, ptr %8, align 4
  %42 = fadd float %40, %41
  store float %42, ptr %12, align 4
  %43 = load float, ptr %11, align 4
  %44 = load float, ptr %11, align 4
  %45 = fmul float %43, %44
  %46 = load float, ptr %11, align 4
  %47 = fmul float %45, %46
  store float %47, ptr %13, align 4
  %48 = load float, ptr %12, align 4
  %49 = load float, ptr %12, align 4
  %50 = load float, ptr %13, align 4
  %51 = fmul float 4.000000e+00, %50
  %52 = fdiv float %51, 2.700000e+01
  %53 = call float @llvm.fmuladd.f32(float %48, float %49, float %52)
  store float %53, ptr %14, align 4
  %54 = load float, ptr %14, align 4
  %55 = fcmp oge float %54, 0.000000e+00
  br i1 %55, label %56, label %82

56:                                               ; preds = %4
  %57 = load float, ptr %14, align 4
  %58 = fpext float %57 to double
  %59 = call double @sqrt(double noundef %58) #5
  %60 = fptrunc double %59 to float
  store float %60, ptr %15, align 4
  %61 = load float, ptr %12, align 4
  %62 = fneg float %61
  %63 = load float, ptr %15, align 4
  %64 = fadd float %62, %63
  %65 = fdiv float %64, 2.000000e+00
  store float %65, ptr %16, align 4
  %66 = load float, ptr %12, align 4
  %67 = fneg float %66
  %68 = load float, ptr %15, align 4
  %69 = fsub float %67, %68
  %70 = fdiv float %69, 2.000000e+00
  store float %70, ptr %17, align 4
  %71 = load float, ptr %16, align 4
  %72 = call float @stbtt__cuberoot(float noundef %71) #5
  store float %72, ptr %16, align 4
  %73 = load float, ptr %17, align 4
  %74 = call float @stbtt__cuberoot(float noundef %73) #5
  store float %74, ptr %17, align 4
  %75 = load float, ptr %10, align 4
  %76 = load float, ptr %16, align 4
  %77 = fadd float %75, %76
  %78 = load float, ptr %17, align 4
  %79 = fadd float %77, %78
  %80 = load ptr, ptr %9, align 8
  %81 = getelementptr inbounds float, ptr %80, i64 0
  store float %79, ptr %81, align 4
  store i32 1, ptr %5, align 4
  br label %136

82:                                               ; preds = %4
  %83 = load float, ptr %11, align 4
  %84 = fneg float %83
  %85 = fdiv float %84, 3.000000e+00
  %86 = fpext float %85 to double
  %87 = call double @sqrt(double noundef %86) #5
  %88 = fptrunc double %87 to float
  store float %88, ptr %18, align 4
  %89 = load float, ptr %13, align 4
  %90 = fdiv float -2.700000e+01, %89
  %91 = fpext float %90 to double
  %92 = call double @sqrt(double noundef %91) #5
  %93 = fneg double %92
  %94 = load float, ptr %12, align 4
  %95 = fpext float %94 to double
  %96 = fmul double %93, %95
  %97 = fdiv double %96, 2.000000e+00
  %98 = call double @acos(double noundef %97) #5
  %99 = fptrunc double %98 to float
  %100 = fdiv float %99, 3.000000e+00
  store float %100, ptr %19, align 4
  %101 = load float, ptr %19, align 4
  %102 = fpext float %101 to double
  %103 = call double @cos(double noundef %102) #5
  %104 = fptrunc double %103 to float
  store float %104, ptr %20, align 4
  %105 = load float, ptr %19, align 4
  %106 = fpext float %105 to double
  %107 = fsub double %106, 0x3FF921FAFC8B007A
  %108 = call double @cos(double noundef %107) #5
  %109 = fptrunc double %108 to float
  %110 = fmul float %109, 0x3FFBB67AE0000000
  store float %110, ptr %21, align 4
  %111 = load float, ptr %10, align 4
  %112 = load float, ptr %18, align 4
  %113 = fmul float %112, 2.000000e+00
  %114 = load float, ptr %20, align 4
  %115 = call float @llvm.fmuladd.f32(float %113, float %114, float %111)
  %116 = load ptr, ptr %9, align 8
  %117 = getelementptr inbounds float, ptr %116, i64 0
  store float %115, ptr %117, align 4
  %118 = load float, ptr %10, align 4
  %119 = load float, ptr %18, align 4
  %120 = load float, ptr %20, align 4
  %121 = load float, ptr %21, align 4
  %122 = fadd float %120, %121
  %123 = fneg float %119
  %124 = call float @llvm.fmuladd.f32(float %123, float %122, float %118)
  %125 = load ptr, ptr %9, align 8
  %126 = getelementptr inbounds float, ptr %125, i64 1
  store float %124, ptr %126, align 4
  %127 = load float, ptr %10, align 4
  %128 = load float, ptr %18, align 4
  %129 = load float, ptr %20, align 4
  %130 = load float, ptr %21, align 4
  %131 = fsub float %129, %130
  %132 = fneg float %128
  %133 = call float @llvm.fmuladd.f32(float %132, float %131, float %127)
  %134 = load ptr, ptr %9, align 8
  %135 = getelementptr inbounds float, ptr %134, i64 2
  store float %133, ptr %135, align 4
  store i32 3, ptr %5, align 4
  br label %136

136:                                              ; preds = %82, %56
  %137 = load i32, ptr %5, align 4
  ret i32 %137
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_GetCodepointSDF(ptr noundef %0, float noundef %1, i32 noundef %2, i32 noundef %3, i8 noundef zeroext %4, float noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca float, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i8, align 1
  %16 = alloca float, align 4
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  store ptr %0, ptr %11, align 8
  store float %1, ptr %12, align 4
  store i32 %2, ptr %13, align 4
  store i32 %3, ptr %14, align 4
  store i8 %4, ptr %15, align 1
  store float %5, ptr %16, align 4
  store ptr %6, ptr %17, align 8
  store ptr %7, ptr %18, align 8
  store ptr %8, ptr %19, align 8
  store ptr %9, ptr %20, align 8
  %21 = load ptr, ptr %11, align 8
  %22 = load float, ptr %12, align 4
  %23 = load ptr, ptr %11, align 8
  %24 = load i32, ptr %13, align 4
  %25 = call i32 @stbtt_FindGlyphIndex(ptr noundef %23, i32 noundef %24) #5
  %26 = load i32, ptr %14, align 4
  %27 = load i8, ptr %15, align 1
  %28 = load float, ptr %16, align 4
  %29 = load ptr, ptr %17, align 8
  %30 = load ptr, ptr %18, align 8
  %31 = load ptr, ptr %19, align 8
  %32 = load ptr, ptr %20, align 8
  %33 = call ptr @stbtt_GetGlyphSDF(ptr noundef %21, float noundef %22, i32 noundef %25, i32 noundef %26, i8 noundef zeroext %27, float noundef %28, ptr noundef %29, ptr noundef %30, ptr noundef %31, ptr noundef %32) #5
  ret ptr %33
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbtt_FreeSDF(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  call void @free(ptr noundef %6) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbtt_GetFontNameString(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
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
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  %21 = load ptr, ptr %8, align 8
  %22 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %21, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  store ptr %23, ptr %17, align 8
  %24 = load ptr, ptr %8, align 8
  %25 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %24, i32 0, i32 2
  %26 = load i32, ptr %25, align 8
  store i32 %26, ptr %18, align 4
  %27 = load ptr, ptr %17, align 8
  %28 = load i32, ptr %18, align 4
  %29 = call i32 @stbtt__find_table(ptr noundef %27, i32 noundef %28, ptr noundef @.str.2) #5
  store i32 %29, ptr %19, align 4
  %30 = load i32, ptr %19, align 4
  %31 = icmp ne i32 %30, 0
  br i1 %31, label %33, label %32

32:                                               ; preds = %6
  store ptr null, ptr %7, align 8
  br label %126

33:                                               ; preds = %6
  %34 = load ptr, ptr %17, align 8
  %35 = load i32, ptr %19, align 4
  %36 = zext i32 %35 to i64
  %37 = getelementptr inbounds i8, ptr %34, i64 %36
  %38 = getelementptr inbounds i8, ptr %37, i64 2
  %39 = call zeroext i16 @ttUSHORT(ptr noundef %38) #5
  %40 = zext i16 %39 to i32
  store i32 %40, ptr %15, align 4
  %41 = load i32, ptr %19, align 4
  %42 = load ptr, ptr %17, align 8
  %43 = load i32, ptr %19, align 4
  %44 = zext i32 %43 to i64
  %45 = getelementptr inbounds i8, ptr %42, i64 %44
  %46 = getelementptr inbounds i8, ptr %45, i64 4
  %47 = call zeroext i16 @ttUSHORT(ptr noundef %46) #5
  %48 = zext i16 %47 to i32
  %49 = add i32 %41, %48
  store i32 %49, ptr %16, align 4
  store i32 0, ptr %14, align 4
  br label %50

50:                                               ; preds = %122, %33
  %51 = load i32, ptr %14, align 4
  %52 = load i32, ptr %15, align 4
  %53 = icmp slt i32 %51, %52
  br i1 %53, label %54, label %125

54:                                               ; preds = %50
  %55 = load i32, ptr %19, align 4
  %56 = add i32 %55, 6
  %57 = load i32, ptr %14, align 4
  %58 = mul nsw i32 12, %57
  %59 = add i32 %56, %58
  store i32 %59, ptr %20, align 4
  %60 = load i32, ptr %10, align 4
  %61 = load ptr, ptr %17, align 8
  %62 = load i32, ptr %20, align 4
  %63 = zext i32 %62 to i64
  %64 = getelementptr inbounds i8, ptr %61, i64 %63
  %65 = getelementptr inbounds i8, ptr %64, i64 0
  %66 = call zeroext i16 @ttUSHORT(ptr noundef %65) #5
  %67 = zext i16 %66 to i32
  %68 = icmp eq i32 %60, %67
  br i1 %68, label %69, label %121

69:                                               ; preds = %54
  %70 = load i32, ptr %11, align 4
  %71 = load ptr, ptr %17, align 8
  %72 = load i32, ptr %20, align 4
  %73 = zext i32 %72 to i64
  %74 = getelementptr inbounds i8, ptr %71, i64 %73
  %75 = getelementptr inbounds i8, ptr %74, i64 2
  %76 = call zeroext i16 @ttUSHORT(ptr noundef %75) #5
  %77 = zext i16 %76 to i32
  %78 = icmp eq i32 %70, %77
  br i1 %78, label %79, label %121

79:                                               ; preds = %69
  %80 = load i32, ptr %12, align 4
  %81 = load ptr, ptr %17, align 8
  %82 = load i32, ptr %20, align 4
  %83 = zext i32 %82 to i64
  %84 = getelementptr inbounds i8, ptr %81, i64 %83
  %85 = getelementptr inbounds i8, ptr %84, i64 4
  %86 = call zeroext i16 @ttUSHORT(ptr noundef %85) #5
  %87 = zext i16 %86 to i32
  %88 = icmp eq i32 %80, %87
  br i1 %88, label %89, label %121

89:                                               ; preds = %79
  %90 = load i32, ptr %13, align 4
  %91 = load ptr, ptr %17, align 8
  %92 = load i32, ptr %20, align 4
  %93 = zext i32 %92 to i64
  %94 = getelementptr inbounds i8, ptr %91, i64 %93
  %95 = getelementptr inbounds i8, ptr %94, i64 6
  %96 = call zeroext i16 @ttUSHORT(ptr noundef %95) #5
  %97 = zext i16 %96 to i32
  %98 = icmp eq i32 %90, %97
  br i1 %98, label %99, label %121

99:                                               ; preds = %89
  %100 = load ptr, ptr %17, align 8
  %101 = load i32, ptr %20, align 4
  %102 = zext i32 %101 to i64
  %103 = getelementptr inbounds i8, ptr %100, i64 %102
  %104 = getelementptr inbounds i8, ptr %103, i64 8
  %105 = call zeroext i16 @ttUSHORT(ptr noundef %104) #5
  %106 = zext i16 %105 to i32
  %107 = load ptr, ptr %9, align 8
  store i32 %106, ptr %107, align 4
  %108 = load ptr, ptr %17, align 8
  %109 = load i32, ptr %16, align 4
  %110 = sext i32 %109 to i64
  %111 = getelementptr inbounds i8, ptr %108, i64 %110
  %112 = load ptr, ptr %17, align 8
  %113 = load i32, ptr %20, align 4
  %114 = zext i32 %113 to i64
  %115 = getelementptr inbounds i8, ptr %112, i64 %114
  %116 = getelementptr inbounds i8, ptr %115, i64 10
  %117 = call zeroext i16 @ttUSHORT(ptr noundef %116) #5
  %118 = zext i16 %117 to i32
  %119 = sext i32 %118 to i64
  %120 = getelementptr inbounds i8, ptr %111, i64 %119
  store ptr %120, ptr %7, align 8
  br label %126

121:                                              ; preds = %89, %79, %69, %54
  br label %122

122:                                              ; preds = %121
  %123 = load i32, ptr %14, align 4
  %124 = add nsw i32 %123, 1
  store i32 %124, ptr %14, align 4
  br label %50, !llvm.loop !55

125:                                              ; preds = %50
  store ptr null, ptr %7, align 8
  br label %126

126:                                              ; preds = %125, %99, %32
  %127 = load ptr, ptr %7, align 8
  ret ptr %127
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt__ConvertUTF16BEtoUTF8(ptr noundef %0, i64 noundef %1, ptr noundef %2, i64 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i16, align 2
  %16 = alloca i32, align 4
  %17 = alloca i16, align 2
  store ptr %0, ptr %6, align 8
  store i64 %1, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store i64 %3, ptr %9, align 8
  %18 = load i64, ptr %9, align 8
  %19 = trunc i64 %18 to i32
  store i32 %19, ptr %10, align 4
  store i32 0, ptr %11, align 4
  store i32 0, ptr %12, align 4
  store i32 0, ptr %14, align 4
  %20 = load i64, ptr %7, align 8
  %21 = icmp ne i64 %20, 0
  %22 = zext i1 %21 to i32
  store i32 %22, ptr %13, align 4
  %23 = load i64, ptr %7, align 8
  %24 = sub i64 %23, 1
  %25 = trunc i64 %24 to i32
  store i32 %25, ptr %11, align 4
  %26 = load i32, ptr %10, align 4
  %27 = sext i32 %26 to i64
  %28 = load i64, ptr %9, align 8
  %29 = icmp ne i64 %27, %28
  br i1 %29, label %30, label %31

30:                                               ; preds = %4
  store i32 -1, ptr %5, align 4
  br label %324

31:                                               ; preds = %4
  %32 = load i32, ptr %13, align 4
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %34, label %48

34:                                               ; preds = %31
  %35 = load i32, ptr %11, align 4
  %36 = icmp slt i32 %35, 0
  br i1 %36, label %46, label %37

37:                                               ; preds = %34
  %38 = load i32, ptr %11, align 4
  %39 = sext i32 %38 to i64
  %40 = add i64 %39, 1
  %41 = load i64, ptr %7, align 8
  %42 = icmp ne i64 %40, %41
  br i1 %42, label %43, label %47

43:                                               ; preds = %37
  %44 = load i32, ptr %11, align 4
  %45 = icmp ne i32 %44, 0
  br i1 %45, label %46, label %47

46:                                               ; preds = %43, %34
  store i32 -1, ptr %5, align 4
  br label %324

47:                                               ; preds = %43, %37
  br label %48

48:                                               ; preds = %47, %31
  %49 = load i64, ptr %7, align 8
  %50 = icmp eq i64 %49, 1
  br i1 %50, label %51, label %54

51:                                               ; preds = %48
  %52 = load ptr, ptr %6, align 8
  %53 = getelementptr inbounds i8, ptr %52, i64 0
  store i8 0, ptr %53, align 1
  store i32 1, ptr %5, align 4
  br label %324

54:                                               ; preds = %48
  br label %55

55:                                               ; preds = %312, %54
  %56 = load i32, ptr %14, align 4
  %57 = load i32, ptr %10, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %313

59:                                               ; preds = %55
  %60 = load ptr, ptr %8, align 8
  %61 = load i32, ptr %14, align 4
  %62 = add nsw i32 %61, 0
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds i8, ptr %60, i64 %63
  %65 = load i8, ptr %64, align 1
  %66 = zext i8 %65 to i32
  %67 = mul nsw i32 %66, 256
  %68 = load ptr, ptr %8, align 8
  %69 = load i32, ptr %14, align 4
  %70 = add nsw i32 %69, 1
  %71 = sext i32 %70 to i64
  %72 = getelementptr inbounds i8, ptr %68, i64 %71
  %73 = load i8, ptr %72, align 1
  %74 = zext i8 %73 to i32
  %75 = add nsw i32 %67, %74
  %76 = trunc i32 %75 to i16
  store i16 %76, ptr %15, align 2
  %77 = load i32, ptr %14, align 4
  %78 = add nsw i32 %77, 2
  store i32 %78, ptr %14, align 4
  %79 = load i16, ptr %15, align 2
  %80 = zext i16 %79 to i32
  %81 = icmp slt i32 %80, 128
  br i1 %81, label %82, label %106

82:                                               ; preds = %59
  %83 = load i32, ptr %13, align 4
  %84 = icmp ne i32 %83, 0
  br i1 %84, label %85, label %103

85:                                               ; preds = %82
  %86 = load i32, ptr %12, align 4
  %87 = load i32, ptr %11, align 4
  %88 = icmp sge i32 %86, %87
  br i1 %88, label %89, label %96

89:                                               ; preds = %85
  %90 = load ptr, ptr %6, align 8
  %91 = load i32, ptr %12, align 4
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds i8, ptr %90, i64 %92
  store i8 0, ptr %93, align 1
  %94 = load i32, ptr %12, align 4
  %95 = add nsw i32 %94, 1
  store i32 %95, ptr %5, align 4
  br label %324

96:                                               ; preds = %85
  %97 = load i16, ptr %15, align 2
  %98 = trunc i16 %97 to i8
  %99 = load ptr, ptr %6, align 8
  %100 = load i32, ptr %12, align 4
  %101 = sext i32 %100 to i64
  %102 = getelementptr inbounds i8, ptr %99, i64 %101
  store i8 %98, ptr %102, align 1
  br label %103

103:                                              ; preds = %96, %82
  %104 = load i32, ptr %12, align 4
  %105 = add nsw i32 %104, 1
  store i32 %105, ptr %12, align 4
  br label %312

106:                                              ; preds = %59
  %107 = load i16, ptr %15, align 2
  %108 = zext i16 %107 to i32
  %109 = icmp slt i32 %108, 2048
  br i1 %109, label %110, label %149

110:                                              ; preds = %106
  %111 = load i32, ptr %13, align 4
  %112 = icmp ne i32 %111, 0
  br i1 %112, label %113, label %146

113:                                              ; preds = %110
  %114 = load i32, ptr %12, align 4
  %115 = add nsw i32 %114, 1
  %116 = load i32, ptr %11, align 4
  %117 = icmp sge i32 %115, %116
  br i1 %117, label %118, label %125

118:                                              ; preds = %113
  %119 = load ptr, ptr %6, align 8
  %120 = load i32, ptr %12, align 4
  %121 = sext i32 %120 to i64
  %122 = getelementptr inbounds i8, ptr %119, i64 %121
  store i8 0, ptr %122, align 1
  %123 = load i32, ptr %12, align 4
  %124 = add nsw i32 %123, 1
  store i32 %124, ptr %5, align 4
  br label %324

125:                                              ; preds = %113
  %126 = load i16, ptr %15, align 2
  %127 = zext i16 %126 to i32
  %128 = ashr i32 %127, 6
  %129 = add nsw i32 192, %128
  %130 = trunc i32 %129 to i8
  %131 = load ptr, ptr %6, align 8
  %132 = load i32, ptr %12, align 4
  %133 = add nsw i32 %132, 0
  %134 = sext i32 %133 to i64
  %135 = getelementptr inbounds i8, ptr %131, i64 %134
  store i8 %130, ptr %135, align 1
  %136 = load i16, ptr %15, align 2
  %137 = zext i16 %136 to i32
  %138 = and i32 %137, 63
  %139 = add nsw i32 128, %138
  %140 = trunc i32 %139 to i8
  %141 = load ptr, ptr %6, align 8
  %142 = load i32, ptr %12, align 4
  %143 = add nsw i32 %142, 1
  %144 = sext i32 %143 to i64
  %145 = getelementptr inbounds i8, ptr %141, i64 %144
  store i8 %140, ptr %145, align 1
  br label %146

146:                                              ; preds = %125, %110
  %147 = load i32, ptr %12, align 4
  %148 = add nsw i32 %147, 2
  store i32 %148, ptr %12, align 4
  br label %311

149:                                              ; preds = %106
  %150 = load i16, ptr %15, align 2
  %151 = zext i16 %150 to i32
  %152 = icmp sge i32 %151, 55296
  br i1 %152, label %153, label %242

153:                                              ; preds = %149
  %154 = load i16, ptr %15, align 2
  %155 = zext i16 %154 to i32
  %156 = icmp slt i32 %155, 56320
  br i1 %156, label %157, label %242

157:                                              ; preds = %153
  %158 = load ptr, ptr %8, align 8
  %159 = load i32, ptr %14, align 4
  %160 = add nsw i32 %159, 0
  %161 = sext i32 %160 to i64
  %162 = getelementptr inbounds i8, ptr %158, i64 %161
  %163 = load i8, ptr %162, align 1
  %164 = zext i8 %163 to i32
  %165 = mul nsw i32 %164, 256
  %166 = load ptr, ptr %8, align 8
  %167 = load i32, ptr %14, align 4
  %168 = add nsw i32 %167, 1
  %169 = sext i32 %168 to i64
  %170 = getelementptr inbounds i8, ptr %166, i64 %169
  %171 = load i8, ptr %170, align 1
  %172 = zext i8 %171 to i32
  %173 = add nsw i32 %165, %172
  %174 = trunc i32 %173 to i16
  store i16 %174, ptr %17, align 2
  %175 = load i32, ptr %14, align 4
  %176 = add nsw i32 %175, 2
  store i32 %176, ptr %14, align 4
  %177 = load i32, ptr %13, align 4
  %178 = icmp ne i32 %177, 0
  br i1 %178, label %179, label %239

179:                                              ; preds = %157
  %180 = load i32, ptr %12, align 4
  %181 = add nsw i32 %180, 3
  %182 = load i32, ptr %11, align 4
  %183 = icmp sge i32 %181, %182
  br i1 %183, label %184, label %191

184:                                              ; preds = %179
  %185 = load ptr, ptr %6, align 8
  %186 = load i32, ptr %12, align 4
  %187 = sext i32 %186 to i64
  %188 = getelementptr inbounds i8, ptr %185, i64 %187
  store i8 0, ptr %188, align 1
  %189 = load i32, ptr %12, align 4
  %190 = add nsw i32 %189, 1
  store i32 %190, ptr %5, align 4
  br label %324

191:                                              ; preds = %179
  %192 = load i16, ptr %15, align 2
  %193 = zext i16 %192 to i32
  %194 = sub nsw i32 %193, 55296
  %195 = shl i32 %194, 10
  %196 = load i16, ptr %17, align 2
  %197 = zext i16 %196 to i32
  %198 = sub nsw i32 %197, 56320
  %199 = add nsw i32 %195, %198
  %200 = add nsw i32 %199, 65536
  store i32 %200, ptr %16, align 4
  %201 = load i32, ptr %16, align 4
  %202 = lshr i32 %201, 18
  %203 = add i32 240, %202
  %204 = trunc i32 %203 to i8
  %205 = load ptr, ptr %6, align 8
  %206 = load i32, ptr %12, align 4
  %207 = add nsw i32 %206, 0
  %208 = sext i32 %207 to i64
  %209 = getelementptr inbounds i8, ptr %205, i64 %208
  store i8 %204, ptr %209, align 1
  %210 = load i32, ptr %16, align 4
  %211 = lshr i32 %210, 12
  %212 = and i32 %211, 63
  %213 = add i32 128, %212
  %214 = trunc i32 %213 to i8
  %215 = load ptr, ptr %6, align 8
  %216 = load i32, ptr %12, align 4
  %217 = add nsw i32 %216, 1
  %218 = sext i32 %217 to i64
  %219 = getelementptr inbounds i8, ptr %215, i64 %218
  store i8 %214, ptr %219, align 1
  %220 = load i32, ptr %16, align 4
  %221 = lshr i32 %220, 6
  %222 = and i32 %221, 63
  %223 = add i32 128, %222
  %224 = trunc i32 %223 to i8
  %225 = load ptr, ptr %6, align 8
  %226 = load i32, ptr %12, align 4
  %227 = add nsw i32 %226, 2
  %228 = sext i32 %227 to i64
  %229 = getelementptr inbounds i8, ptr %225, i64 %228
  store i8 %224, ptr %229, align 1
  %230 = load i32, ptr %16, align 4
  %231 = and i32 %230, 63
  %232 = add i32 128, %231
  %233 = trunc i32 %232 to i8
  %234 = load ptr, ptr %6, align 8
  %235 = load i32, ptr %12, align 4
  %236 = add nsw i32 %235, 3
  %237 = sext i32 %236 to i64
  %238 = getelementptr inbounds i8, ptr %234, i64 %237
  store i8 %233, ptr %238, align 1
  br label %239

239:                                              ; preds = %191, %157
  %240 = load i32, ptr %12, align 4
  %241 = add nsw i32 %240, 4
  store i32 %241, ptr %12, align 4
  br label %310

242:                                              ; preds = %153, %149
  %243 = load i16, ptr %15, align 2
  %244 = zext i16 %243 to i32
  %245 = icmp sge i32 %244, 56320
  br i1 %245, label %246, label %259

246:                                              ; preds = %242
  %247 = load i16, ptr %15, align 2
  %248 = zext i16 %247 to i32
  %249 = icmp slt i32 %248, 57344
  br i1 %249, label %250, label %259

250:                                              ; preds = %246
  %251 = load i32, ptr %13, align 4
  %252 = icmp ne i32 %251, 0
  br i1 %252, label %253, label %258

253:                                              ; preds = %250
  %254 = load ptr, ptr %6, align 8
  %255 = load i32, ptr %12, align 4
  %256 = sext i32 %255 to i64
  %257 = getelementptr inbounds i8, ptr %254, i64 %256
  store i8 0, ptr %257, align 1
  br label %258

258:                                              ; preds = %253, %250
  store i32 -1, ptr %5, align 4
  br label %324

259:                                              ; preds = %246, %242
  %260 = load i32, ptr %13, align 4
  %261 = icmp ne i32 %260, 0
  br i1 %261, label %262, label %306

262:                                              ; preds = %259
  %263 = load i32, ptr %12, align 4
  %264 = add nsw i32 %263, 2
  %265 = load i32, ptr %11, align 4
  %266 = icmp sge i32 %264, %265
  br i1 %266, label %267, label %274

267:                                              ; preds = %262
  %268 = load ptr, ptr %6, align 8
  %269 = load i32, ptr %12, align 4
  %270 = sext i32 %269 to i64
  %271 = getelementptr inbounds i8, ptr %268, i64 %270
  store i8 0, ptr %271, align 1
  %272 = load i32, ptr %12, align 4
  %273 = add nsw i32 %272, 1
  store i32 %273, ptr %5, align 4
  br label %324

274:                                              ; preds = %262
  %275 = load i16, ptr %15, align 2
  %276 = zext i16 %275 to i32
  %277 = ashr i32 %276, 12
  %278 = add nsw i32 224, %277
  %279 = trunc i32 %278 to i8
  %280 = load ptr, ptr %6, align 8
  %281 = load i32, ptr %12, align 4
  %282 = add nsw i32 %281, 0
  %283 = sext i32 %282 to i64
  %284 = getelementptr inbounds i8, ptr %280, i64 %283
  store i8 %279, ptr %284, align 1
  %285 = load i16, ptr %15, align 2
  %286 = zext i16 %285 to i32
  %287 = ashr i32 %286, 6
  %288 = and i32 %287, 63
  %289 = add nsw i32 128, %288
  %290 = trunc i32 %289 to i8
  %291 = load ptr, ptr %6, align 8
  %292 = load i32, ptr %12, align 4
  %293 = add nsw i32 %292, 1
  %294 = sext i32 %293 to i64
  %295 = getelementptr inbounds i8, ptr %291, i64 %294
  store i8 %290, ptr %295, align 1
  %296 = load i16, ptr %15, align 2
  %297 = zext i16 %296 to i32
  %298 = and i32 %297, 63
  %299 = add nsw i32 128, %298
  %300 = trunc i32 %299 to i8
  %301 = load ptr, ptr %6, align 8
  %302 = load i32, ptr %12, align 4
  %303 = add nsw i32 %302, 2
  %304 = sext i32 %303 to i64
  %305 = getelementptr inbounds i8, ptr %301, i64 %304
  store i8 %300, ptr %305, align 1
  br label %306

306:                                              ; preds = %274, %259
  %307 = load i32, ptr %12, align 4
  %308 = add nsw i32 %307, 3
  store i32 %308, ptr %12, align 4
  br label %309

309:                                              ; preds = %306
  br label %310

310:                                              ; preds = %309, %239
  br label %311

311:                                              ; preds = %310, %146
  br label %312

312:                                              ; preds = %311, %103
  br label %55, !llvm.loop !56

313:                                              ; preds = %55
  %314 = load i32, ptr %13, align 4
  %315 = icmp ne i32 %314, 0
  br i1 %315, label %316, label %321

316:                                              ; preds = %313
  %317 = load ptr, ptr %6, align 8
  %318 = load i32, ptr %12, align 4
  %319 = sext i32 %318 to i64
  %320 = getelementptr inbounds i8, ptr %317, i64 %319
  store i8 0, ptr %320, align 1
  br label %321

321:                                              ; preds = %316, %313
  %322 = load i32, ptr %12, align 4
  %323 = add nsw i32 %322, 1
  store i32 %323, ptr %5, align 4
  br label %324

324:                                              ; preds = %321, %267, %258, %184, %118, %89, %51, %46, %30
  %325 = load i32, ptr %5, align 4
  ret i32 %325
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetFontNameDefault(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca i16, align 2
  %16 = alloca i16, align 2
  %17 = alloca i16, align 2
  %18 = alloca i64, align 8
  %19 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i64 %2, ptr %7, align 8
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %20, i32 0, i32 1
  %22 = load ptr, ptr %21, align 8
  store ptr %22, ptr %11, align 8
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %23, i32 0, i32 2
  %25 = load i32, ptr %24, align 8
  store i32 %25, ptr %12, align 4
  %26 = load ptr, ptr %11, align 8
  %27 = load i32, ptr %12, align 4
  %28 = call i32 @stbtt__find_table(ptr noundef %26, i32 noundef %27, ptr noundef @.str.2) #5
  store i32 %28, ptr %13, align 4
  %29 = load i32, ptr %13, align 4
  %30 = icmp ne i32 %29, 0
  br i1 %30, label %32, label %31

31:                                               ; preds = %3
  store i32 -1, ptr %4, align 4
  br label %181

32:                                               ; preds = %3
  %33 = load ptr, ptr %11, align 8
  %34 = load i32, ptr %13, align 4
  %35 = zext i32 %34 to i64
  %36 = getelementptr inbounds i8, ptr %33, i64 %35
  %37 = getelementptr inbounds i8, ptr %36, i64 2
  %38 = call zeroext i16 @ttUSHORT(ptr noundef %37) #5
  %39 = zext i16 %38 to i32
  store i32 %39, ptr %9, align 4
  %40 = load i32, ptr %13, align 4
  %41 = load ptr, ptr %11, align 8
  %42 = load i32, ptr %13, align 4
  %43 = zext i32 %42 to i64
  %44 = getelementptr inbounds i8, ptr %41, i64 %43
  %45 = getelementptr inbounds i8, ptr %44, i64 4
  %46 = call zeroext i16 @ttUSHORT(ptr noundef %45) #5
  %47 = zext i16 %46 to i32
  %48 = add i32 %40, %47
  store i32 %48, ptr %10, align 4
  store i32 0, ptr %8, align 4
  br label %49

49:                                               ; preds = %177, %32
  %50 = load i32, ptr %8, align 4
  %51 = load i32, ptr %9, align 4
  %52 = icmp slt i32 %50, %51
  br i1 %52, label %53, label %180

53:                                               ; preds = %49
  %54 = load i32, ptr %13, align 4
  %55 = add i32 %54, 6
  %56 = load i32, ptr %8, align 4
  %57 = mul nsw i32 12, %56
  %58 = add i32 %55, %57
  store i32 %58, ptr %19, align 4
  %59 = load ptr, ptr %11, align 8
  %60 = load i32, ptr %19, align 4
  %61 = zext i32 %60 to i64
  %62 = getelementptr inbounds i8, ptr %59, i64 %61
  %63 = getelementptr inbounds i8, ptr %62, i64 6
  %64 = call zeroext i16 @ttUSHORT(ptr noundef %63) #5
  %65 = zext i16 %64 to i32
  %66 = icmp ne i32 %65, 4
  br i1 %66, label %67, label %68

67:                                               ; preds = %53
  br label %177

68:                                               ; preds = %53
  %69 = load ptr, ptr %11, align 8
  %70 = load i32, ptr %19, align 4
  %71 = zext i32 %70 to i64
  %72 = getelementptr inbounds i8, ptr %69, i64 %71
  %73 = getelementptr inbounds i8, ptr %72, i64 0
  %74 = call zeroext i16 @ttUSHORT(ptr noundef %73) #5
  store i16 %74, ptr %15, align 2
  %75 = load ptr, ptr %11, align 8
  %76 = load i32, ptr %19, align 4
  %77 = zext i32 %76 to i64
  %78 = getelementptr inbounds i8, ptr %75, i64 %77
  %79 = getelementptr inbounds i8, ptr %78, i64 2
  %80 = call zeroext i16 @ttUSHORT(ptr noundef %79) #5
  store i16 %80, ptr %16, align 2
  %81 = load ptr, ptr %11, align 8
  %82 = load i32, ptr %19, align 4
  %83 = zext i32 %82 to i64
  %84 = getelementptr inbounds i8, ptr %81, i64 %83
  %85 = getelementptr inbounds i8, ptr %84, i64 4
  %86 = call zeroext i16 @ttUSHORT(ptr noundef %85) #5
  store i16 %86, ptr %17, align 2
  %87 = load i16, ptr %15, align 2
  %88 = zext i16 %87 to i32
  %89 = icmp eq i32 %88, 1
  br i1 %89, label %90, label %94

90:                                               ; preds = %68
  %91 = load i16, ptr %17, align 2
  %92 = zext i16 %91 to i32
  %93 = icmp eq i32 %92, 0
  br i1 %93, label %103, label %94

94:                                               ; preds = %90, %68
  %95 = load i16, ptr %15, align 2
  %96 = zext i16 %95 to i32
  %97 = icmp eq i32 %96, 3
  br i1 %97, label %98, label %102

98:                                               ; preds = %94
  %99 = load i16, ptr %17, align 2
  %100 = zext i16 %99 to i32
  %101 = icmp eq i32 %100, 1033
  br i1 %101, label %103, label %102

102:                                              ; preds = %98, %94
  br label %177

103:                                              ; preds = %98, %90
  %104 = load ptr, ptr %11, align 8
  %105 = load i32, ptr %19, align 4
  %106 = zext i32 %105 to i64
  %107 = getelementptr inbounds i8, ptr %104, i64 %106
  %108 = getelementptr inbounds i8, ptr %107, i64 8
  %109 = call zeroext i16 @ttUSHORT(ptr noundef %108) #5
  %110 = zext i16 %109 to i64
  store i64 %110, ptr %18, align 8
  %111 = load ptr, ptr %11, align 8
  %112 = load i32, ptr %10, align 4
  %113 = sext i32 %112 to i64
  %114 = getelementptr inbounds i8, ptr %111, i64 %113
  %115 = load ptr, ptr %11, align 8
  %116 = load i32, ptr %19, align 4
  %117 = zext i32 %116 to i64
  %118 = getelementptr inbounds i8, ptr %115, i64 %117
  %119 = getelementptr inbounds i8, ptr %118, i64 10
  %120 = call zeroext i16 @ttUSHORT(ptr noundef %119) #5
  %121 = zext i16 %120 to i32
  %122 = sext i32 %121 to i64
  %123 = getelementptr inbounds i8, ptr %114, i64 %122
  store ptr %123, ptr %14, align 8
  %124 = load i16, ptr %15, align 2
  %125 = zext i16 %124 to i32
  %126 = icmp eq i32 %125, 0
  br i1 %126, label %139, label %127

127:                                              ; preds = %103
  %128 = load i16, ptr %15, align 2
  %129 = zext i16 %128 to i32
  %130 = icmp eq i32 %129, 3
  br i1 %130, label %131, label %145

131:                                              ; preds = %127
  %132 = load i16, ptr %16, align 2
  %133 = zext i16 %132 to i32
  %134 = icmp eq i32 %133, 1
  br i1 %134, label %139, label %135

135:                                              ; preds = %131
  %136 = load i16, ptr %16, align 2
  %137 = zext i16 %136 to i32
  %138 = icmp eq i32 %137, 10
  br i1 %138, label %139, label %145

139:                                              ; preds = %135, %131, %103
  %140 = load ptr, ptr %6, align 8
  %141 = load i64, ptr %7, align 8
  %142 = load ptr, ptr %14, align 8
  %143 = load i64, ptr %18, align 8
  %144 = call i32 @stbtt__ConvertUTF16BEtoUTF8(ptr noundef %140, i64 noundef %141, ptr noundef %142, i64 noundef %143) #5
  store i32 %144, ptr %4, align 4
  br label %181

145:                                              ; preds = %135, %127
  %146 = load ptr, ptr %6, align 8
  %147 = icmp eq ptr %146, null
  br i1 %147, label %148, label %151

148:                                              ; preds = %145
  %149 = load i64, ptr %18, align 8
  %150 = trunc i64 %149 to i32
  store i32 %150, ptr %4, align 4
  br label %181

151:                                              ; preds = %145
  %152 = load i64, ptr %18, align 8
  %153 = load i64, ptr %7, align 8
  %154 = icmp ult i64 %152, %153
  br i1 %154, label %155, label %165

155:                                              ; preds = %151
  %156 = load ptr, ptr %6, align 8
  %157 = load ptr, ptr %14, align 8
  %158 = load i64, ptr %18, align 8
  %159 = call ptr @memcpy(ptr noundef %156, ptr noundef %157, i64 noundef %158) #5
  %160 = load ptr, ptr %6, align 8
  %161 = load i64, ptr %18, align 8
  %162 = getelementptr inbounds i8, ptr %160, i64 %161
  store i8 0, ptr %162, align 1
  %163 = load i64, ptr %18, align 8
  %164 = trunc i64 %163 to i32
  store i32 %164, ptr %4, align 4
  br label %181

165:                                              ; preds = %151
  %166 = load ptr, ptr %6, align 8
  %167 = load ptr, ptr %14, align 8
  %168 = load i64, ptr %7, align 8
  %169 = sub i64 %168, 1
  %170 = call ptr @memcpy(ptr noundef %166, ptr noundef %167, i64 noundef %169) #5
  %171 = load ptr, ptr %6, align 8
  %172 = load i64, ptr %7, align 8
  %173 = sub i64 %172, 1
  %174 = getelementptr inbounds i8, ptr %171, i64 %173
  store i8 0, ptr %174, align 1
  %175 = load i64, ptr %18, align 8
  %176 = trunc i64 %175 to i32
  store i32 %176, ptr %4, align 4
  br label %181

177:                                              ; preds = %102, %67
  %178 = load i32, ptr %8, align 4
  %179 = add nsw i32 %178, 1
  store i32 %179, ptr %8, align 4
  br label %49, !llvm.loop !57

180:                                              ; preds = %49
  store i32 -1, ptr %4, align 4
  br label %181

181:                                              ; preds = %180, %165, %155, %148, %139, %31
  %182 = load i32, ptr %4, align 4
  ret i32 %182
}

declare dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_BakeFontBitmap(ptr noundef %0, i32 noundef %1, float noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, ptr noundef %8) #0 {
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca float, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  store ptr %0, ptr %10, align 8
  store i32 %1, ptr %11, align 4
  store float %2, ptr %12, align 4
  store ptr %3, ptr %13, align 8
  store i32 %4, ptr %14, align 4
  store i32 %5, ptr %15, align 4
  store i32 %6, ptr %16, align 4
  store i32 %7, ptr %17, align 4
  store ptr %8, ptr %18, align 8
  %19 = load ptr, ptr %10, align 8
  %20 = load i32, ptr %11, align 4
  %21 = load float, ptr %12, align 4
  %22 = load ptr, ptr %13, align 8
  %23 = load i32, ptr %14, align 4
  %24 = load i32, ptr %15, align 4
  %25 = load i32, ptr %16, align 4
  %26 = load i32, ptr %17, align 4
  %27 = load ptr, ptr %18, align 8
  %28 = call i32 @stbtt_BakeFontBitmap_internal(ptr noundef %19, i32 noundef %20, float noundef %21, ptr noundef %22, i32 noundef %23, i32 noundef %24, i32 noundef %25, i32 noundef %26, ptr noundef %27) #5
  ret i32 %28
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt_BakeFontBitmap_internal(ptr noundef %0, i32 noundef %1, float noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, ptr noundef %8) #0 {
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca float, align 4
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca ptr, align 8
  %20 = alloca float, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca %struct.stbtt_fontinfo, align 8
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  store ptr %0, ptr %11, align 8
  store i32 %1, ptr %12, align 4
  store float %2, ptr %13, align 4
  store ptr %3, ptr %14, align 8
  store i32 %4, ptr %15, align 4
  store i32 %5, ptr %16, align 4
  store i32 %6, ptr %17, align 4
  store i32 %7, ptr %18, align 4
  store ptr %8, ptr %19, align 8
  %35 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %25, i32 0, i32 0
  store ptr null, ptr %35, align 8
  %36 = load ptr, ptr %11, align 8
  %37 = load i32, ptr %12, align 4
  %38 = call i32 @stbtt_InitFont(ptr noundef %25, ptr noundef %36, i32 noundef %37) #5
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %41, label %40

40:                                               ; preds = %9
  store i32 -1, ptr %10, align 4
  br label %179

41:                                               ; preds = %9
  %42 = load ptr, ptr %14, align 8
  %43 = load i32, ptr %15, align 4
  %44 = load i32, ptr %16, align 4
  %45 = mul nsw i32 %43, %44
  %46 = sext i32 %45 to i64
  %47 = call ptr @memset(ptr noundef %42, i32 noundef 0, i64 noundef %46) #5
  store i32 1, ptr %22, align 4
  store i32 1, ptr %21, align 4
  store i32 1, ptr %23, align 4
  %48 = load float, ptr %13, align 4
  %49 = call float @stbtt_ScaleForPixelHeight(ptr noundef %25, float noundef %48) #5
  store float %49, ptr %20, align 4
  store i32 0, ptr %24, align 4
  br label %50

50:                                               ; preds = %174, %41
  %51 = load i32, ptr %24, align 4
  %52 = load i32, ptr %18, align 4
  %53 = icmp slt i32 %51, %52
  br i1 %53, label %54, label %177

54:                                               ; preds = %50
  %55 = load i32, ptr %17, align 4
  %56 = load i32, ptr %24, align 4
  %57 = add nsw i32 %55, %56
  %58 = call i32 @stbtt_FindGlyphIndex(ptr noundef %25, i32 noundef %57) #5
  store i32 %58, ptr %34, align 4
  %59 = load i32, ptr %34, align 4
  call void @stbtt_GetGlyphHMetrics(ptr noundef %25, i32 noundef %59, ptr noundef %26, ptr noundef %27) #5
  %60 = load i32, ptr %34, align 4
  %61 = load float, ptr %20, align 4
  %62 = load float, ptr %20, align 4
  call void @stbtt_GetGlyphBitmapBox(ptr noundef %25, i32 noundef %60, float noundef %61, float noundef %62, ptr noundef %28, ptr noundef %29, ptr noundef %30, ptr noundef %31) #5
  %63 = load i32, ptr %30, align 4
  %64 = load i32, ptr %28, align 4
  %65 = sub nsw i32 %63, %64
  store i32 %65, ptr %32, align 4
  %66 = load i32, ptr %31, align 4
  %67 = load i32, ptr %29, align 4
  %68 = sub nsw i32 %66, %67
  store i32 %68, ptr %33, align 4
  %69 = load i32, ptr %21, align 4
  %70 = load i32, ptr %32, align 4
  %71 = add nsw i32 %69, %70
  %72 = add nsw i32 %71, 1
  %73 = load i32, ptr %15, align 4
  %74 = icmp sge i32 %72, %73
  br i1 %74, label %75, label %77

75:                                               ; preds = %54
  %76 = load i32, ptr %23, align 4
  store i32 %76, ptr %22, align 4
  store i32 1, ptr %21, align 4
  br label %77

77:                                               ; preds = %75, %54
  %78 = load i32, ptr %22, align 4
  %79 = load i32, ptr %33, align 4
  %80 = add nsw i32 %78, %79
  %81 = add nsw i32 %80, 1
  %82 = load i32, ptr %16, align 4
  %83 = icmp sge i32 %81, %82
  br i1 %83, label %84, label %87

84:                                               ; preds = %77
  %85 = load i32, ptr %24, align 4
  %86 = sub nsw i32 0, %85
  store i32 %86, ptr %10, align 4
  br label %179

87:                                               ; preds = %77
  %88 = load ptr, ptr %14, align 8
  %89 = load i32, ptr %21, align 4
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds i8, ptr %88, i64 %90
  %92 = load i32, ptr %22, align 4
  %93 = load i32, ptr %15, align 4
  %94 = mul nsw i32 %92, %93
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds i8, ptr %91, i64 %95
  %97 = load i32, ptr %32, align 4
  %98 = load i32, ptr %33, align 4
  %99 = load i32, ptr %15, align 4
  %100 = load float, ptr %20, align 4
  %101 = load float, ptr %20, align 4
  %102 = load i32, ptr %34, align 4
  call void @stbtt_MakeGlyphBitmap(ptr noundef %25, ptr noundef %96, i32 noundef %97, i32 noundef %98, i32 noundef %99, float noundef %100, float noundef %101, i32 noundef %102) #5
  %103 = load i32, ptr %21, align 4
  %104 = trunc i32 %103 to i16
  %105 = load ptr, ptr %19, align 8
  %106 = load i32, ptr %24, align 4
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %105, i64 %107
  %109 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %108, i32 0, i32 0
  store i16 %104, ptr %109, align 4
  %110 = load i32, ptr %22, align 4
  %111 = trunc i32 %110 to i16
  %112 = load ptr, ptr %19, align 8
  %113 = load i32, ptr %24, align 4
  %114 = sext i32 %113 to i64
  %115 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %112, i64 %114
  %116 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %115, i32 0, i32 1
  store i16 %111, ptr %116, align 2
  %117 = load i32, ptr %21, align 4
  %118 = load i32, ptr %32, align 4
  %119 = add nsw i32 %117, %118
  %120 = trunc i32 %119 to i16
  %121 = load ptr, ptr %19, align 8
  %122 = load i32, ptr %24, align 4
  %123 = sext i32 %122 to i64
  %124 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %121, i64 %123
  %125 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %124, i32 0, i32 2
  store i16 %120, ptr %125, align 4
  %126 = load i32, ptr %22, align 4
  %127 = load i32, ptr %33, align 4
  %128 = add nsw i32 %126, %127
  %129 = trunc i32 %128 to i16
  %130 = load ptr, ptr %19, align 8
  %131 = load i32, ptr %24, align 4
  %132 = sext i32 %131 to i64
  %133 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %130, i64 %132
  %134 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %133, i32 0, i32 3
  store i16 %129, ptr %134, align 2
  %135 = load float, ptr %20, align 4
  %136 = load i32, ptr %26, align 4
  %137 = sitofp i32 %136 to float
  %138 = fmul float %135, %137
  %139 = load ptr, ptr %19, align 8
  %140 = load i32, ptr %24, align 4
  %141 = sext i32 %140 to i64
  %142 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %139, i64 %141
  %143 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %142, i32 0, i32 6
  store float %138, ptr %143, align 4
  %144 = load i32, ptr %28, align 4
  %145 = sitofp i32 %144 to float
  %146 = load ptr, ptr %19, align 8
  %147 = load i32, ptr %24, align 4
  %148 = sext i32 %147 to i64
  %149 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %146, i64 %148
  %150 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %149, i32 0, i32 4
  store float %145, ptr %150, align 4
  %151 = load i32, ptr %29, align 4
  %152 = sitofp i32 %151 to float
  %153 = load ptr, ptr %19, align 8
  %154 = load i32, ptr %24, align 4
  %155 = sext i32 %154 to i64
  %156 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %153, i64 %155
  %157 = getelementptr inbounds %struct.stbtt_bakedchar, ptr %156, i32 0, i32 5
  store float %152, ptr %157, align 4
  %158 = load i32, ptr %21, align 4
  %159 = load i32, ptr %32, align 4
  %160 = add nsw i32 %158, %159
  %161 = add nsw i32 %160, 1
  store i32 %161, ptr %21, align 4
  %162 = load i32, ptr %22, align 4
  %163 = load i32, ptr %33, align 4
  %164 = add nsw i32 %162, %163
  %165 = add nsw i32 %164, 1
  %166 = load i32, ptr %23, align 4
  %167 = icmp sgt i32 %165, %166
  br i1 %167, label %168, label %173

168:                                              ; preds = %87
  %169 = load i32, ptr %22, align 4
  %170 = load i32, ptr %33, align 4
  %171 = add nsw i32 %169, %170
  %172 = add nsw i32 %171, 1
  store i32 %172, ptr %23, align 4
  br label %173

173:                                              ; preds = %168, %87
  br label %174

174:                                              ; preds = %173
  %175 = load i32, ptr %24, align 4
  %176 = add nsw i32 %175, 1
  store i32 %176, ptr %24, align 4
  br label %50, !llvm.loop !58

177:                                              ; preds = %50
  %178 = load i32, ptr %23, align 4
  store i32 %178, ptr %10, align 4
  br label %179

179:                                              ; preds = %177, %84, %40
  %180 = load i32, ptr %10, align 4
  ret i32 %180
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt_GetFontOffsetForIndex_internal(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %7 = load ptr, ptr %4, align 8
  %8 = call i32 @stbtt__isfont(ptr noundef %7) #5
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %10, label %15

10:                                               ; preds = %2
  %11 = load i32, ptr %5, align 4
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  %14 = select i1 %12, i32 0, i32 -1
  store i32 %14, ptr %3, align 4
  br label %75

15:                                               ; preds = %2
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds i8, ptr %16, i64 0
  %18 = load i8, ptr %17, align 1
  %19 = zext i8 %18 to i32
  %20 = load i8, ptr @.str.4, align 1
  %21 = sext i8 %20 to i32
  %22 = icmp eq i32 %19, %21
  br i1 %22, label %23, label %74

23:                                               ; preds = %15
  %24 = load ptr, ptr %4, align 8
  %25 = getelementptr inbounds i8, ptr %24, i64 1
  %26 = load i8, ptr %25, align 1
  %27 = zext i8 %26 to i32
  %28 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.4, i64 0, i64 1), align 1
  %29 = sext i8 %28 to i32
  %30 = icmp eq i32 %27, %29
  br i1 %30, label %31, label %74

31:                                               ; preds = %23
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds i8, ptr %32, i64 2
  %34 = load i8, ptr %33, align 1
  %35 = zext i8 %34 to i32
  %36 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.4, i64 0, i64 2), align 1
  %37 = sext i8 %36 to i32
  %38 = icmp eq i32 %35, %37
  br i1 %38, label %39, label %74

39:                                               ; preds = %31
  %40 = load ptr, ptr %4, align 8
  %41 = getelementptr inbounds i8, ptr %40, i64 3
  %42 = load i8, ptr %41, align 1
  %43 = zext i8 %42 to i32
  %44 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.4, i64 0, i64 3), align 1
  %45 = sext i8 %44 to i32
  %46 = icmp eq i32 %43, %45
  br i1 %46, label %47, label %74

47:                                               ; preds = %39
  %48 = load ptr, ptr %4, align 8
  %49 = getelementptr inbounds i8, ptr %48, i64 4
  %50 = call i32 @ttULONG(ptr noundef %49) #5
  %51 = icmp eq i32 %50, 65536
  br i1 %51, label %57, label %52

52:                                               ; preds = %47
  %53 = load ptr, ptr %4, align 8
  %54 = getelementptr inbounds i8, ptr %53, i64 4
  %55 = call i32 @ttULONG(ptr noundef %54) #5
  %56 = icmp eq i32 %55, 131072
  br i1 %56, label %57, label %73

57:                                               ; preds = %52, %47
  %58 = load ptr, ptr %4, align 8
  %59 = getelementptr inbounds i8, ptr %58, i64 8
  %60 = call i32 @ttLONG(ptr noundef %59) #5
  store i32 %60, ptr %6, align 4
  %61 = load i32, ptr %5, align 4
  %62 = load i32, ptr %6, align 4
  %63 = icmp sge i32 %61, %62
  br i1 %63, label %64, label %65

64:                                               ; preds = %57
  store i32 -1, ptr %3, align 4
  br label %75

65:                                               ; preds = %57
  %66 = load ptr, ptr %4, align 8
  %67 = getelementptr inbounds i8, ptr %66, i64 12
  %68 = load i32, ptr %5, align 4
  %69 = mul nsw i32 %68, 4
  %70 = sext i32 %69 to i64
  %71 = getelementptr inbounds i8, ptr %67, i64 %70
  %72 = call i32 @ttULONG(ptr noundef %71) #5
  store i32 %72, ptr %3, align 4
  br label %75

73:                                               ; preds = %52
  br label %74

74:                                               ; preds = %73, %39, %31, %23, %15
  store i32 -1, ptr %3, align 4
  br label %75

75:                                               ; preds = %74, %65, %64, %10
  %76 = load i32, ptr %3, align 4
  ret i32 %76
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_GetNumberOfFonts(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call i32 @stbtt_GetNumberOfFonts_internal(ptr noundef %3) #5
  ret i32 %4
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt_GetNumberOfFonts_internal(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = call i32 @stbtt__isfont(ptr noundef %4) #5
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %1
  store i32 1, ptr %2, align 4
  br label %56

8:                                                ; preds = %1
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds i8, ptr %9, i64 0
  %11 = load i8, ptr %10, align 1
  %12 = zext i8 %11 to i32
  %13 = load i8, ptr @.str.4, align 1
  %14 = sext i8 %13 to i32
  %15 = icmp eq i32 %12, %14
  br i1 %15, label %16, label %55

16:                                               ; preds = %8
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds i8, ptr %17, i64 1
  %19 = load i8, ptr %18, align 1
  %20 = zext i8 %19 to i32
  %21 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.4, i64 0, i64 1), align 1
  %22 = sext i8 %21 to i32
  %23 = icmp eq i32 %20, %22
  br i1 %23, label %24, label %55

24:                                               ; preds = %16
  %25 = load ptr, ptr %3, align 8
  %26 = getelementptr inbounds i8, ptr %25, i64 2
  %27 = load i8, ptr %26, align 1
  %28 = zext i8 %27 to i32
  %29 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.4, i64 0, i64 2), align 1
  %30 = sext i8 %29 to i32
  %31 = icmp eq i32 %28, %30
  br i1 %31, label %32, label %55

32:                                               ; preds = %24
  %33 = load ptr, ptr %3, align 8
  %34 = getelementptr inbounds i8, ptr %33, i64 3
  %35 = load i8, ptr %34, align 1
  %36 = zext i8 %35 to i32
  %37 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.4, i64 0, i64 3), align 1
  %38 = sext i8 %37 to i32
  %39 = icmp eq i32 %36, %38
  br i1 %39, label %40, label %55

40:                                               ; preds = %32
  %41 = load ptr, ptr %3, align 8
  %42 = getelementptr inbounds i8, ptr %41, i64 4
  %43 = call i32 @ttULONG(ptr noundef %42) #5
  %44 = icmp eq i32 %43, 65536
  br i1 %44, label %50, label %45

45:                                               ; preds = %40
  %46 = load ptr, ptr %3, align 8
  %47 = getelementptr inbounds i8, ptr %46, i64 4
  %48 = call i32 @ttULONG(ptr noundef %47) #5
  %49 = icmp eq i32 %48, 131072
  br i1 %49, label %50, label %54

50:                                               ; preds = %45, %40
  %51 = load ptr, ptr %3, align 8
  %52 = getelementptr inbounds i8, ptr %51, i64 8
  %53 = call i32 @ttLONG(ptr noundef %52) #5
  store i32 %53, ptr %2, align 4
  br label %56

54:                                               ; preds = %45
  br label %55

55:                                               ; preds = %54, %32, %24, %16, %8
  store i32 0, ptr %2, align 4
  br label %56

56:                                               ; preds = %55, %50, %7
  %57 = load i32, ptr %2, align 4
  ret i32 %57
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt_InitFont_internal(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca %struct.stbtt__buf, align 8
  %14 = alloca %struct.stbtt__buf, align 8
  %15 = alloca %struct.stbtt__buf, align 8
  %16 = alloca %struct.stbtt__buf, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca %struct.stbtt__buf, align 8
  %23 = alloca %struct.stbtt__buf, align 8
  %24 = alloca %struct.stbtt__buf, align 8
  %25 = alloca %struct.stbtt__buf, align 8
  %26 = alloca %struct.stbtt__buf, align 8
  %27 = alloca %struct.stbtt__buf, align 8
  %28 = alloca %struct.stbtt__buf, align 8
  %29 = alloca %struct.stbtt__buf, align 8
  %30 = alloca %struct.stbtt__buf, align 8
  %31 = alloca %struct.stbtt__buf, align 8
  %32 = alloca %struct.stbtt__buf, align 8
  %33 = alloca %struct.stbtt__buf, align 8
  %34 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  store i32 0, ptr %12, align 4
  %35 = load ptr, ptr %6, align 8
  %36 = load ptr, ptr %5, align 8
  %37 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %36, i32 0, i32 1
  store ptr %35, ptr %37, align 8
  %38 = load i32, ptr %7, align 4
  %39 = load ptr, ptr %5, align 8
  %40 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %39, i32 0, i32 2
  store i32 %38, ptr %40, align 8
  %41 = load ptr, ptr %5, align 8
  %42 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %41, i32 0, i32 16
  %43 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %44 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0
  %45 = extractvalue { ptr, i64 } %43, 0
  store ptr %45, ptr %44, align 8
  %46 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1
  %47 = extractvalue { ptr, i64 } %43, 1
  store i64 %47, ptr %46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %42, ptr align 8 %13, i64 16, i1 false)
  %48 = load ptr, ptr %6, align 8
  %49 = load i32, ptr %7, align 4
  %50 = call i32 @stbtt__find_table(ptr noundef %48, i32 noundef %49, ptr noundef @.str.8) #5
  store i32 %50, ptr %8, align 4
  %51 = load ptr, ptr %6, align 8
  %52 = load i32, ptr %7, align 4
  %53 = call i32 @stbtt__find_table(ptr noundef %51, i32 noundef %52, ptr noundef @.str.9) #5
  %54 = load ptr, ptr %5, align 8
  %55 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %54, i32 0, i32 4
  store i32 %53, ptr %55, align 8
  %56 = load ptr, ptr %6, align 8
  %57 = load i32, ptr %7, align 4
  %58 = call i32 @stbtt__find_table(ptr noundef %56, i32 noundef %57, ptr noundef @.str.10) #5
  %59 = load ptr, ptr %5, align 8
  %60 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %59, i32 0, i32 5
  store i32 %58, ptr %60, align 4
  %61 = load ptr, ptr %6, align 8
  %62 = load i32, ptr %7, align 4
  %63 = call i32 @stbtt__find_table(ptr noundef %61, i32 noundef %62, ptr noundef @.str.11) #5
  %64 = load ptr, ptr %5, align 8
  %65 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %64, i32 0, i32 6
  store i32 %63, ptr %65, align 8
  %66 = load ptr, ptr %6, align 8
  %67 = load i32, ptr %7, align 4
  %68 = call i32 @stbtt__find_table(ptr noundef %66, i32 noundef %67, ptr noundef @.str.12) #5
  %69 = load ptr, ptr %5, align 8
  %70 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %69, i32 0, i32 7
  store i32 %68, ptr %70, align 4
  %71 = load ptr, ptr %6, align 8
  %72 = load i32, ptr %7, align 4
  %73 = call i32 @stbtt__find_table(ptr noundef %71, i32 noundef %72, ptr noundef @.str.13) #5
  %74 = load ptr, ptr %5, align 8
  %75 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %74, i32 0, i32 8
  store i32 %73, ptr %75, align 8
  %76 = load ptr, ptr %6, align 8
  %77 = load i32, ptr %7, align 4
  %78 = call i32 @stbtt__find_table(ptr noundef %76, i32 noundef %77, ptr noundef @.str.14) #5
  %79 = load ptr, ptr %5, align 8
  %80 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %79, i32 0, i32 9
  store i32 %78, ptr %80, align 4
  %81 = load ptr, ptr %6, align 8
  %82 = load i32, ptr %7, align 4
  %83 = call i32 @stbtt__find_table(ptr noundef %81, i32 noundef %82, ptr noundef @.str.15) #5
  %84 = load ptr, ptr %5, align 8
  %85 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %84, i32 0, i32 10
  store i32 %83, ptr %85, align 8
  %86 = load ptr, ptr %6, align 8
  %87 = load i32, ptr %7, align 4
  %88 = call i32 @stbtt__find_table(ptr noundef %86, i32 noundef %87, ptr noundef @.str.16) #5
  %89 = load ptr, ptr %5, align 8
  %90 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %89, i32 0, i32 11
  store i32 %88, ptr %90, align 4
  %91 = load ptr, ptr %6, align 8
  %92 = load i32, ptr %7, align 4
  %93 = call i32 @stbtt__find_table(ptr noundef %91, i32 noundef %92, ptr noundef @.str.17) #5
  %94 = load ptr, ptr %5, align 8
  %95 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %94, i32 0, i32 12
  store i32 %93, ptr %95, align 8
  %96 = load i32, ptr %8, align 4
  %97 = icmp ne i32 %96, 0
  br i1 %97, label %98, label %113

98:                                               ; preds = %3
  %99 = load ptr, ptr %5, align 8
  %100 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %99, i32 0, i32 5
  %101 = load i32, ptr %100, align 4
  %102 = icmp ne i32 %101, 0
  br i1 %102, label %103, label %113

103:                                              ; preds = %98
  %104 = load ptr, ptr %5, align 8
  %105 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %104, i32 0, i32 7
  %106 = load i32, ptr %105, align 4
  %107 = icmp ne i32 %106, 0
  br i1 %107, label %108, label %113

108:                                              ; preds = %103
  %109 = load ptr, ptr %5, align 8
  %110 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %109, i32 0, i32 8
  %111 = load i32, ptr %110, align 8
  %112 = icmp ne i32 %111, 0
  br i1 %112, label %114, label %113

113:                                              ; preds = %108, %103, %98, %3
  store i32 0, ptr %4, align 4
  br label %371

114:                                              ; preds = %108
  %115 = load ptr, ptr %5, align 8
  %116 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %115, i32 0, i32 6
  %117 = load i32, ptr %116, align 8
  %118 = icmp ne i32 %117, 0
  br i1 %118, label %119, label %126

119:                                              ; preds = %114
  %120 = load ptr, ptr %5, align 8
  %121 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %120, i32 0, i32 4
  %122 = load i32, ptr %121, align 8
  %123 = icmp ne i32 %122, 0
  br i1 %123, label %125, label %124

124:                                              ; preds = %119
  store i32 0, ptr %4, align 4
  br label %371

125:                                              ; preds = %119
  br label %253

126:                                              ; preds = %114
  store i32 2, ptr %17, align 4
  store i32 0, ptr %18, align 4
  store i32 0, ptr %19, align 4
  store i32 0, ptr %20, align 4
  %127 = load ptr, ptr %6, align 8
  %128 = load i32, ptr %7, align 4
  %129 = call i32 @stbtt__find_table(ptr noundef %127, i32 noundef %128, ptr noundef @.str.18) #5
  store i32 %129, ptr %21, align 4
  %130 = load i32, ptr %21, align 4
  %131 = icmp ne i32 %130, 0
  br i1 %131, label %133, label %132

132:                                              ; preds = %126
  store i32 0, ptr %4, align 4
  br label %371

133:                                              ; preds = %126
  %134 = load ptr, ptr %5, align 8
  %135 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %134, i32 0, i32 20
  %136 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %137 = getelementptr inbounds { ptr, i64 }, ptr %22, i32 0, i32 0
  %138 = extractvalue { ptr, i64 } %136, 0
  store ptr %138, ptr %137, align 8
  %139 = getelementptr inbounds { ptr, i64 }, ptr %22, i32 0, i32 1
  %140 = extractvalue { ptr, i64 } %136, 1
  store i64 %140, ptr %139, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %135, ptr align 8 %22, i64 16, i1 false)
  %141 = load ptr, ptr %5, align 8
  %142 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %141, i32 0, i32 21
  %143 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %144 = getelementptr inbounds { ptr, i64 }, ptr %23, i32 0, i32 0
  %145 = extractvalue { ptr, i64 } %143, 0
  store ptr %145, ptr %144, align 8
  %146 = getelementptr inbounds { ptr, i64 }, ptr %23, i32 0, i32 1
  %147 = extractvalue { ptr, i64 } %143, 1
  store i64 %147, ptr %146, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %142, ptr align 8 %23, i64 16, i1 false)
  %148 = load ptr, ptr %5, align 8
  %149 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %148, i32 0, i32 16
  %150 = load ptr, ptr %6, align 8
  %151 = load i32, ptr %21, align 4
  %152 = zext i32 %151 to i64
  %153 = getelementptr inbounds i8, ptr %150, i64 %152
  %154 = call { ptr, i64 } @stbtt__new_buf(ptr noundef %153, i64 noundef 536870912) #5
  %155 = getelementptr inbounds { ptr, i64 }, ptr %24, i32 0, i32 0
  %156 = extractvalue { ptr, i64 } %154, 0
  store ptr %156, ptr %155, align 8
  %157 = getelementptr inbounds { ptr, i64 }, ptr %24, i32 0, i32 1
  %158 = extractvalue { ptr, i64 } %154, 1
  store i64 %158, ptr %157, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %149, ptr align 8 %24, i64 16, i1 false)
  %159 = load ptr, ptr %5, align 8
  %160 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %159, i32 0, i32 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %14, ptr align 8 %160, i64 16, i1 false)
  call void @stbtt__buf_skip(ptr noundef %14, i32 noundef 2) #5
  %161 = call zeroext i8 @stbtt__buf_get8(ptr noundef %14) #5
  %162 = zext i8 %161 to i32
  call void @stbtt__buf_seek(ptr noundef %14, i32 noundef %162) #5
  %163 = call { ptr, i64 } @stbtt__cff_get_index(ptr noundef %14) #5
  %164 = getelementptr inbounds { ptr, i64 }, ptr %25, i32 0, i32 0
  %165 = extractvalue { ptr, i64 } %163, 0
  store ptr %165, ptr %164, align 8
  %166 = getelementptr inbounds { ptr, i64 }, ptr %25, i32 0, i32 1
  %167 = extractvalue { ptr, i64 } %163, 1
  store i64 %167, ptr %166, align 8
  %168 = call { ptr, i64 } @stbtt__cff_get_index(ptr noundef %14) #5
  %169 = getelementptr inbounds { ptr, i64 }, ptr %26, i32 0, i32 0
  %170 = extractvalue { ptr, i64 } %168, 0
  store ptr %170, ptr %169, align 8
  %171 = getelementptr inbounds { ptr, i64 }, ptr %26, i32 0, i32 1
  %172 = extractvalue { ptr, i64 } %168, 1
  store i64 %172, ptr %171, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %16, ptr align 8 %26, i64 16, i1 false)
  %173 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0
  %174 = load ptr, ptr %173, align 8
  %175 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1
  %176 = load i64, ptr %175, align 8
  %177 = call { ptr, i64 } @stbtt__cff_index_get(ptr %174, i64 %176, i32 noundef 0) #5
  %178 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0
  %179 = extractvalue { ptr, i64 } %177, 0
  store ptr %179, ptr %178, align 8
  %180 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1
  %181 = extractvalue { ptr, i64 } %177, 1
  store i64 %181, ptr %180, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %15, ptr align 8 %27, i64 16, i1 false)
  %182 = call { ptr, i64 } @stbtt__cff_get_index(ptr noundef %14) #5
  %183 = getelementptr inbounds { ptr, i64 }, ptr %28, i32 0, i32 0
  %184 = extractvalue { ptr, i64 } %182, 0
  store ptr %184, ptr %183, align 8
  %185 = getelementptr inbounds { ptr, i64 }, ptr %28, i32 0, i32 1
  %186 = extractvalue { ptr, i64 } %182, 1
  store i64 %186, ptr %185, align 8
  %187 = load ptr, ptr %5, align 8
  %188 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %187, i32 0, i32 18
  %189 = call { ptr, i64 } @stbtt__cff_get_index(ptr noundef %14) #5
  %190 = getelementptr inbounds { ptr, i64 }, ptr %29, i32 0, i32 0
  %191 = extractvalue { ptr, i64 } %189, 0
  store ptr %191, ptr %190, align 8
  %192 = getelementptr inbounds { ptr, i64 }, ptr %29, i32 0, i32 1
  %193 = extractvalue { ptr, i64 } %189, 1
  store i64 %193, ptr %192, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %188, ptr align 8 %29, i64 16, i1 false)
  call void @stbtt__dict_get_ints(ptr noundef %15, i32 noundef 17, i32 noundef 1, ptr noundef %18) #5
  call void @stbtt__dict_get_ints(ptr noundef %15, i32 noundef 262, i32 noundef 1, ptr noundef %17) #5
  call void @stbtt__dict_get_ints(ptr noundef %15, i32 noundef 292, i32 noundef 1, ptr noundef %19) #5
  call void @stbtt__dict_get_ints(ptr noundef %15, i32 noundef 293, i32 noundef 1, ptr noundef %20) #5
  %194 = load ptr, ptr %5, align 8
  %195 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %194, i32 0, i32 19
  %196 = getelementptr inbounds { ptr, i64 }, ptr %14, i32 0, i32 0
  %197 = load ptr, ptr %196, align 8
  %198 = getelementptr inbounds { ptr, i64 }, ptr %14, i32 0, i32 1
  %199 = load i64, ptr %198, align 8
  %200 = getelementptr inbounds { ptr, i64 }, ptr %15, i32 0, i32 0
  %201 = load ptr, ptr %200, align 8
  %202 = getelementptr inbounds { ptr, i64 }, ptr %15, i32 0, i32 1
  %203 = load i64, ptr %202, align 8
  %204 = call { ptr, i64 } @stbtt__get_subrs(ptr %197, i64 %199, ptr %201, i64 %203) #5
  %205 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0
  %206 = extractvalue { ptr, i64 } %204, 0
  store ptr %206, ptr %205, align 8
  %207 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1
  %208 = extractvalue { ptr, i64 } %204, 1
  store i64 %208, ptr %207, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %195, ptr align 8 %30, i64 16, i1 false)
  %209 = load i32, ptr %17, align 4
  %210 = icmp ne i32 %209, 2
  br i1 %210, label %211, label %212

211:                                              ; preds = %133
  store i32 0, ptr %4, align 4
  br label %371

212:                                              ; preds = %133
  %213 = load i32, ptr %18, align 4
  %214 = icmp eq i32 %213, 0
  br i1 %214, label %215, label %216

215:                                              ; preds = %212
  store i32 0, ptr %4, align 4
  br label %371

216:                                              ; preds = %212
  %217 = load i32, ptr %19, align 4
  %218 = icmp ne i32 %217, 0
  br i1 %218, label %219, label %244

219:                                              ; preds = %216
  %220 = load i32, ptr %20, align 4
  %221 = icmp ne i32 %220, 0
  br i1 %221, label %223, label %222

222:                                              ; preds = %219
  store i32 0, ptr %4, align 4
  br label %371

223:                                              ; preds = %219
  %224 = load i32, ptr %19, align 4
  call void @stbtt__buf_seek(ptr noundef %14, i32 noundef %224) #5
  %225 = load ptr, ptr %5, align 8
  %226 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %225, i32 0, i32 20
  %227 = call { ptr, i64 } @stbtt__cff_get_index(ptr noundef %14) #5
  %228 = getelementptr inbounds { ptr, i64 }, ptr %31, i32 0, i32 0
  %229 = extractvalue { ptr, i64 } %227, 0
  store ptr %229, ptr %228, align 8
  %230 = getelementptr inbounds { ptr, i64 }, ptr %31, i32 0, i32 1
  %231 = extractvalue { ptr, i64 } %227, 1
  store i64 %231, ptr %230, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %226, ptr align 8 %31, i64 16, i1 false)
  %232 = load ptr, ptr %5, align 8
  %233 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %232, i32 0, i32 21
  %234 = load i32, ptr %20, align 4
  %235 = getelementptr inbounds %struct.stbtt__buf, ptr %14, i32 0, i32 2
  %236 = load i32, ptr %235, align 4
  %237 = load i32, ptr %20, align 4
  %238 = sub i32 %236, %237
  %239 = call { ptr, i64 } @stbtt__buf_range(ptr noundef %14, i32 noundef %234, i32 noundef %238) #5
  %240 = getelementptr inbounds { ptr, i64 }, ptr %32, i32 0, i32 0
  %241 = extractvalue { ptr, i64 } %239, 0
  store ptr %241, ptr %240, align 8
  %242 = getelementptr inbounds { ptr, i64 }, ptr %32, i32 0, i32 1
  %243 = extractvalue { ptr, i64 } %239, 1
  store i64 %243, ptr %242, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %233, ptr align 8 %32, i64 16, i1 false)
  br label %244

244:                                              ; preds = %223, %216
  %245 = load i32, ptr %18, align 4
  call void @stbtt__buf_seek(ptr noundef %14, i32 noundef %245) #5
  %246 = load ptr, ptr %5, align 8
  %247 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %246, i32 0, i32 17
  %248 = call { ptr, i64 } @stbtt__cff_get_index(ptr noundef %14) #5
  %249 = getelementptr inbounds { ptr, i64 }, ptr %33, i32 0, i32 0
  %250 = extractvalue { ptr, i64 } %248, 0
  store ptr %250, ptr %249, align 8
  %251 = getelementptr inbounds { ptr, i64 }, ptr %33, i32 0, i32 1
  %252 = extractvalue { ptr, i64 } %248, 1
  store i64 %252, ptr %251, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %247, ptr align 8 %33, i64 16, i1 false)
  br label %253

253:                                              ; preds = %244, %125
  %254 = load ptr, ptr %6, align 8
  %255 = load i32, ptr %7, align 4
  %256 = call i32 @stbtt__find_table(ptr noundef %254, i32 noundef %255, ptr noundef @.str.19) #5
  store i32 %256, ptr %9, align 4
  %257 = load i32, ptr %9, align 4
  %258 = icmp ne i32 %257, 0
  br i1 %258, label %259, label %269

259:                                              ; preds = %253
  %260 = load ptr, ptr %6, align 8
  %261 = load i32, ptr %9, align 4
  %262 = zext i32 %261 to i64
  %263 = getelementptr inbounds i8, ptr %260, i64 %262
  %264 = getelementptr inbounds i8, ptr %263, i64 4
  %265 = call zeroext i16 @ttUSHORT(ptr noundef %264) #5
  %266 = zext i16 %265 to i32
  %267 = load ptr, ptr %5, align 8
  %268 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %267, i32 0, i32 3
  store i32 %266, ptr %268, align 4
  br label %272

269:                                              ; preds = %253
  %270 = load ptr, ptr %5, align 8
  %271 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %270, i32 0, i32 3
  store i32 65535, ptr %271, align 4
  br label %272

272:                                              ; preds = %269, %259
  %273 = load ptr, ptr %5, align 8
  %274 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %273, i32 0, i32 13
  store i32 -1, ptr %274, align 4
  %275 = load ptr, ptr %6, align 8
  %276 = load i32, ptr %8, align 4
  %277 = zext i32 %276 to i64
  %278 = getelementptr inbounds i8, ptr %275, i64 %277
  %279 = getelementptr inbounds i8, ptr %278, i64 2
  %280 = call zeroext i16 @ttUSHORT(ptr noundef %279) #5
  %281 = zext i16 %280 to i32
  store i32 %281, ptr %11, align 4
  %282 = load ptr, ptr %5, align 8
  %283 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %282, i32 0, i32 14
  store i32 0, ptr %283, align 8
  store i32 0, ptr %10, align 4
  br label %284

284:                                              ; preds = %341, %272
  %285 = load i32, ptr %10, align 4
  %286 = load i32, ptr %11, align 4
  %287 = icmp slt i32 %285, %286
  br i1 %287, label %288, label %344

288:                                              ; preds = %284
  %289 = load i32, ptr %8, align 4
  %290 = add i32 %289, 4
  %291 = load i32, ptr %10, align 4
  %292 = mul nsw i32 8, %291
  %293 = add i32 %290, %292
  store i32 %293, ptr %34, align 4
  %294 = load ptr, ptr %6, align 8
  %295 = load i32, ptr %34, align 4
  %296 = zext i32 %295 to i64
  %297 = getelementptr inbounds i8, ptr %294, i64 %296
  %298 = call zeroext i16 @ttUSHORT(ptr noundef %297) #5
  %299 = zext i16 %298 to i32
  switch i32 %299, label %340 [
    i32 3, label %300
    i32 0, label %329
  ]

300:                                              ; preds = %288
  %301 = load ptr, ptr %6, align 8
  %302 = load i32, ptr %34, align 4
  %303 = zext i32 %302 to i64
  %304 = getelementptr inbounds i8, ptr %301, i64 %303
  %305 = getelementptr inbounds i8, ptr %304, i64 2
  %306 = call zeroext i16 @ttUSHORT(ptr noundef %305) #5
  %307 = zext i16 %306 to i32
  switch i32 %307, label %328 [
    i32 1, label %308
    i32 10, label %308
    i32 0, label %319
  ]

308:                                              ; preds = %300, %300
  %309 = load i32, ptr %8, align 4
  %310 = load ptr, ptr %6, align 8
  %311 = load i32, ptr %34, align 4
  %312 = zext i32 %311 to i64
  %313 = getelementptr inbounds i8, ptr %310, i64 %312
  %314 = getelementptr inbounds i8, ptr %313, i64 4
  %315 = call i32 @ttULONG(ptr noundef %314) #5
  %316 = add i32 %309, %315
  %317 = load ptr, ptr %5, align 8
  %318 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %317, i32 0, i32 14
  store i32 %316, ptr %318, align 8
  br label %328

319:                                              ; preds = %300
  %320 = load i32, ptr %8, align 4
  %321 = load ptr, ptr %6, align 8
  %322 = load i32, ptr %34, align 4
  %323 = zext i32 %322 to i64
  %324 = getelementptr inbounds i8, ptr %321, i64 %323
  %325 = getelementptr inbounds i8, ptr %324, i64 4
  %326 = call i32 @ttULONG(ptr noundef %325) #5
  %327 = add i32 %320, %326
  store i32 %327, ptr %12, align 4
  br label %328

328:                                              ; preds = %300, %319, %308
  br label %340

329:                                              ; preds = %288
  %330 = load i32, ptr %8, align 4
  %331 = load ptr, ptr %6, align 8
  %332 = load i32, ptr %34, align 4
  %333 = zext i32 %332 to i64
  %334 = getelementptr inbounds i8, ptr %331, i64 %333
  %335 = getelementptr inbounds i8, ptr %334, i64 4
  %336 = call i32 @ttULONG(ptr noundef %335) #5
  %337 = add i32 %330, %336
  %338 = load ptr, ptr %5, align 8
  %339 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %338, i32 0, i32 14
  store i32 %337, ptr %339, align 8
  br label %340

340:                                              ; preds = %288, %329, %328
  br label %341

341:                                              ; preds = %340
  %342 = load i32, ptr %10, align 4
  %343 = add nsw i32 %342, 1
  store i32 %343, ptr %10, align 4
  br label %284, !llvm.loop !59

344:                                              ; preds = %284
  %345 = load ptr, ptr %5, align 8
  %346 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %345, i32 0, i32 14
  %347 = load i32, ptr %346, align 8
  %348 = icmp eq i32 %347, 0
  br i1 %348, label %349, label %353

349:                                              ; preds = %344
  %350 = load i32, ptr %12, align 4
  %351 = load ptr, ptr %5, align 8
  %352 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %351, i32 0, i32 14
  store i32 %350, ptr %352, align 8
  br label %353

353:                                              ; preds = %349, %344
  %354 = load ptr, ptr %5, align 8
  %355 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %354, i32 0, i32 14
  %356 = load i32, ptr %355, align 8
  %357 = icmp eq i32 %356, 0
  br i1 %357, label %358, label %359

358:                                              ; preds = %353
  store i32 0, ptr %4, align 4
  br label %371

359:                                              ; preds = %353
  %360 = load ptr, ptr %6, align 8
  %361 = load ptr, ptr %5, align 8
  %362 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %361, i32 0, i32 5
  %363 = load i32, ptr %362, align 4
  %364 = sext i32 %363 to i64
  %365 = getelementptr inbounds i8, ptr %360, i64 %364
  %366 = getelementptr inbounds i8, ptr %365, i64 50
  %367 = call zeroext i16 @ttUSHORT(ptr noundef %366) #5
  %368 = zext i16 %367 to i32
  %369 = load ptr, ptr %5, align 8
  %370 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %369, i32 0, i32 15
  store i32 %368, ptr %370, align 4
  store i32 1, ptr %4, align 4
  br label %371

371:                                              ; preds = %359, %358, %222, %215, %211, %132, %124, %113
  %372 = load i32, ptr %4, align 4
  ret i32 %372
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_FindMatchingFont(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i32, ptr %6, align 4
  %10 = call i32 @stbtt_FindMatchingFont_internal(ptr noundef %7, ptr noundef %8, i32 noundef %9) #5
  ret i32 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt_FindMatchingFont_internal(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  store i32 0, ptr %8, align 4
  br label %10

10:                                               ; preds = %28, %3
  %11 = load ptr, ptr %5, align 8
  %12 = load i32, ptr %8, align 4
  %13 = call i32 @stbtt_GetFontOffsetForIndex(ptr noundef %11, i32 noundef %12) #5
  store i32 %13, ptr %9, align 4
  %14 = load i32, ptr %9, align 4
  %15 = icmp slt i32 %14, 0
  br i1 %15, label %16, label %18

16:                                               ; preds = %10
  %17 = load i32, ptr %9, align 4
  store i32 %17, ptr %4, align 4
  br label %31

18:                                               ; preds = %10
  %19 = load ptr, ptr %5, align 8
  %20 = load i32, ptr %9, align 4
  %21 = load ptr, ptr %6, align 8
  %22 = load i32, ptr %7, align 4
  %23 = call i32 @stbtt__matches(ptr noundef %19, i32 noundef %20, ptr noundef %21, i32 noundef %22) #5
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %25, label %27

25:                                               ; preds = %18
  %26 = load i32, ptr %9, align 4
  store i32 %26, ptr %4, align 4
  br label %31

27:                                               ; preds = %18
  br label %28

28:                                               ; preds = %27
  %29 = load i32, ptr %8, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, ptr %8, align 4
  br label %10

31:                                               ; preds = %25, %16
  %32 = load i32, ptr %4, align 4
  ret i32 %32
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbtt_CompareUTF8toUTF16_bigendian(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  %9 = load ptr, ptr %5, align 8
  %10 = load i32, ptr %6, align 4
  %11 = load ptr, ptr %7, align 8
  %12 = load i32, ptr %8, align 4
  %13 = call i32 @stbtt_CompareUTF8toUTF16_bigendian_internal(ptr noundef %9, i32 noundef %10, ptr noundef %11, i32 noundef %12) #5
  ret i32 %13
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt_CompareUTF8toUTF16_bigendian_internal(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 %3, ptr %8, align 4
  %9 = load i32, ptr %6, align 4
  %10 = load ptr, ptr %5, align 8
  %11 = load i32, ptr %6, align 4
  %12 = load ptr, ptr %7, align 8
  %13 = load i32, ptr %8, align 4
  %14 = call i32 @stbtt__CompareUTF8toUTF16_bigendian_prefix(ptr noundef %10, i32 noundef %11, ptr noundef %12, i32 noundef %13) #5
  %15 = icmp eq i32 %9, %14
  %16 = zext i1 %15 to i32
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__run_charstring(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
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
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca [48 x float], align 16
  %18 = alloca [10 x %struct.stbtt__buf], align 16
  %19 = alloca %struct.stbtt__buf, align 8
  %20 = alloca %struct.stbtt__buf, align 8
  %21 = alloca float, align 4
  %22 = alloca %struct.stbtt__buf, align 8
  %23 = alloca %struct.stbtt__buf, align 8
  %24 = alloca %struct.stbtt__buf, align 8
  %25 = alloca %struct.stbtt__buf, align 8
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
  %40 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store i32 1, ptr %8, align 4
  store i32 0, ptr %9, align 4
  store i32 0, ptr %10, align 4
  store i32 0, ptr %11, align 4
  store i32 0, ptr %15, align 4
  %41 = load ptr, ptr %5, align 8
  %42 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %41, i32 0, i32 19
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %19, ptr align 8 %42, i64 16, i1 false)
  %43 = load ptr, ptr %5, align 8
  %44 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %43, i32 0, i32 17
  %45 = load i32, ptr %6, align 4
  %46 = getelementptr inbounds { ptr, i64 }, ptr %44, i32 0, i32 0
  %47 = load ptr, ptr %46, align 8
  %48 = getelementptr inbounds { ptr, i64 }, ptr %44, i32 0, i32 1
  %49 = load i64, ptr %48, align 8
  %50 = call { ptr, i64 } @stbtt__cff_index_get(ptr %47, i64 %49, i32 noundef %45) #5
  %51 = getelementptr inbounds { ptr, i64 }, ptr %22, i32 0, i32 0
  %52 = extractvalue { ptr, i64 } %50, 0
  store ptr %52, ptr %51, align 8
  %53 = getelementptr inbounds { ptr, i64 }, ptr %22, i32 0, i32 1
  %54 = extractvalue { ptr, i64 } %50, 1
  store i64 %54, ptr %53, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %20, ptr align 8 %22, i64 16, i1 false)
  br label %55

55:                                               ; preds = %818, %3
  %56 = getelementptr inbounds %struct.stbtt__buf, ptr %20, i32 0, i32 1
  %57 = load i32, ptr %56, align 8
  %58 = getelementptr inbounds %struct.stbtt__buf, ptr %20, i32 0, i32 2
  %59 = load i32, ptr %58, align 4
  %60 = icmp slt i32 %57, %59
  br i1 %60, label %61, label %819

61:                                               ; preds = %55
  store i32 0, ptr %13, align 4
  store i32 1, ptr %16, align 4
  %62 = call zeroext i8 @stbtt__buf_get8(ptr noundef %20) #5
  %63 = zext i8 %62 to i32
  store i32 %63, ptr %14, align 4
  %64 = load i32, ptr %14, align 4
  switch i32 %64, label %783 [
    i32 19, label %65
    i32 20, label %65
    i32 1, label %77
    i32 3, label %77
    i32 18, label %77
    i32 23, label %77
    i32 21, label %82
    i32 4, label %98
    i32 22, label %109
    i32 5, label %120
    i32 7, label %145
    i32 6, label %150
    i32 31, label %182
    i32 30, label %187
    i32 8, label %277
    i32 24, label %322
    i32 25, label %384
    i32 26, label %446
    i32 27, label %446
    i32 10, label %519
    i32 29, label %538
    i32 11, label %580
    i32 14, label %589
    i32 12, label %591
  ]

65:                                               ; preds = %61, %61
  %66 = load i32, ptr %8, align 4
  %67 = icmp ne i32 %66, 0
  br i1 %67, label %68, label %73

68:                                               ; preds = %65
  %69 = load i32, ptr %11, align 4
  %70 = sdiv i32 %69, 2
  %71 = load i32, ptr %9, align 4
  %72 = add nsw i32 %71, %70
  store i32 %72, ptr %9, align 4
  br label %73

73:                                               ; preds = %68, %65
  store i32 0, ptr %8, align 4
  %74 = load i32, ptr %9, align 4
  %75 = add nsw i32 %74, 7
  %76 = sdiv i32 %75, 8
  call void @stbtt__buf_skip(ptr noundef %20, i32 noundef %76) #5
  br label %814

77:                                               ; preds = %61, %61, %61, %61
  %78 = load i32, ptr %11, align 4
  %79 = sdiv i32 %78, 2
  %80 = load i32, ptr %9, align 4
  %81 = add nsw i32 %80, %79
  store i32 %81, ptr %9, align 4
  br label %814

82:                                               ; preds = %61
  store i32 0, ptr %8, align 4
  %83 = load i32, ptr %11, align 4
  %84 = icmp slt i32 %83, 2
  br i1 %84, label %85, label %86

85:                                               ; preds = %82
  store i32 0, ptr %4, align 4
  br label %820

86:                                               ; preds = %82
  %87 = load ptr, ptr %7, align 8
  %88 = load i32, ptr %11, align 4
  %89 = sub nsw i32 %88, 2
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %90
  %92 = load float, ptr %91, align 4
  %93 = load i32, ptr %11, align 4
  %94 = sub nsw i32 %93, 1
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %95
  %97 = load float, ptr %96, align 4
  call void @stbtt__csctx_rmove_to(ptr noundef %87, float noundef %92, float noundef %97) #5
  br label %814

98:                                               ; preds = %61
  store i32 0, ptr %8, align 4
  %99 = load i32, ptr %11, align 4
  %100 = icmp slt i32 %99, 1
  br i1 %100, label %101, label %102

101:                                              ; preds = %98
  store i32 0, ptr %4, align 4
  br label %820

102:                                              ; preds = %98
  %103 = load ptr, ptr %7, align 8
  %104 = load i32, ptr %11, align 4
  %105 = sub nsw i32 %104, 1
  %106 = sext i32 %105 to i64
  %107 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %106
  %108 = load float, ptr %107, align 4
  call void @stbtt__csctx_rmove_to(ptr noundef %103, float noundef 0.000000e+00, float noundef %108) #5
  br label %814

109:                                              ; preds = %61
  store i32 0, ptr %8, align 4
  %110 = load i32, ptr %11, align 4
  %111 = icmp slt i32 %110, 1
  br i1 %111, label %112, label %113

112:                                              ; preds = %109
  store i32 0, ptr %4, align 4
  br label %820

113:                                              ; preds = %109
  %114 = load ptr, ptr %7, align 8
  %115 = load i32, ptr %11, align 4
  %116 = sub nsw i32 %115, 1
  %117 = sext i32 %116 to i64
  %118 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %117
  %119 = load float, ptr %118, align 4
  call void @stbtt__csctx_rmove_to(ptr noundef %114, float noundef %119, float noundef 0.000000e+00) #5
  br label %814

120:                                              ; preds = %61
  %121 = load i32, ptr %11, align 4
  %122 = icmp slt i32 %121, 2
  br i1 %122, label %123, label %124

123:                                              ; preds = %120
  store i32 0, ptr %4, align 4
  br label %820

124:                                              ; preds = %120
  br label %125

125:                                              ; preds = %141, %124
  %126 = load i32, ptr %13, align 4
  %127 = add nsw i32 %126, 1
  %128 = load i32, ptr %11, align 4
  %129 = icmp slt i32 %127, %128
  br i1 %129, label %130, label %144

130:                                              ; preds = %125
  %131 = load ptr, ptr %7, align 8
  %132 = load i32, ptr %13, align 4
  %133 = sext i32 %132 to i64
  %134 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %133
  %135 = load float, ptr %134, align 4
  %136 = load i32, ptr %13, align 4
  %137 = add nsw i32 %136, 1
  %138 = sext i32 %137 to i64
  %139 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %138
  %140 = load float, ptr %139, align 4
  call void @stbtt__csctx_rline_to(ptr noundef %131, float noundef %135, float noundef %140) #5
  br label %141

141:                                              ; preds = %130
  %142 = load i32, ptr %13, align 4
  %143 = add nsw i32 %142, 2
  store i32 %143, ptr %13, align 4
  br label %125, !llvm.loop !60

144:                                              ; preds = %125
  br label %814

145:                                              ; preds = %61
  %146 = load i32, ptr %11, align 4
  %147 = icmp slt i32 %146, 1
  br i1 %147, label %148, label %149

148:                                              ; preds = %145
  store i32 0, ptr %4, align 4
  br label %820

149:                                              ; preds = %145
  br label %168

150:                                              ; preds = %61
  %151 = load i32, ptr %11, align 4
  %152 = icmp slt i32 %151, 1
  br i1 %152, label %153, label %154

153:                                              ; preds = %150
  store i32 0, ptr %4, align 4
  br label %820

154:                                              ; preds = %150
  br label %155

155:                                              ; preds = %173, %154
  %156 = load i32, ptr %13, align 4
  %157 = load i32, ptr %11, align 4
  %158 = icmp sge i32 %156, %157
  br i1 %158, label %159, label %160

159:                                              ; preds = %155
  br label %181

160:                                              ; preds = %155
  %161 = load ptr, ptr %7, align 8
  %162 = load i32, ptr %13, align 4
  %163 = sext i32 %162 to i64
  %164 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %163
  %165 = load float, ptr %164, align 4
  call void @stbtt__csctx_rline_to(ptr noundef %161, float noundef %165, float noundef 0.000000e+00) #5
  %166 = load i32, ptr %13, align 4
  %167 = add nsw i32 %166, 1
  store i32 %167, ptr %13, align 4
  br label %168

168:                                              ; preds = %160, %149
  %169 = load i32, ptr %13, align 4
  %170 = load i32, ptr %11, align 4
  %171 = icmp sge i32 %169, %170
  br i1 %171, label %172, label %173

172:                                              ; preds = %168
  br label %181

173:                                              ; preds = %168
  %174 = load ptr, ptr %7, align 8
  %175 = load i32, ptr %13, align 4
  %176 = sext i32 %175 to i64
  %177 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %176
  %178 = load float, ptr %177, align 4
  call void @stbtt__csctx_rline_to(ptr noundef %174, float noundef 0.000000e+00, float noundef %178) #5
  %179 = load i32, ptr %13, align 4
  %180 = add nsw i32 %179, 1
  store i32 %180, ptr %13, align 4
  br label %155

181:                                              ; preds = %172, %159
  br label %814

182:                                              ; preds = %61
  %183 = load i32, ptr %11, align 4
  %184 = icmp slt i32 %183, 4
  br i1 %184, label %185, label %186

185:                                              ; preds = %182
  store i32 0, ptr %4, align 4
  br label %820

186:                                              ; preds = %182
  br label %234

187:                                              ; preds = %61
  %188 = load i32, ptr %11, align 4
  %189 = icmp slt i32 %188, 4
  br i1 %189, label %190, label %191

190:                                              ; preds = %187
  store i32 0, ptr %4, align 4
  br label %820

191:                                              ; preds = %187
  br label %192

192:                                              ; preds = %267, %191
  %193 = load i32, ptr %13, align 4
  %194 = add nsw i32 %193, 3
  %195 = load i32, ptr %11, align 4
  %196 = icmp sge i32 %194, %195
  br i1 %196, label %197, label %198

197:                                              ; preds = %192
  br label %276

198:                                              ; preds = %192
  %199 = load ptr, ptr %7, align 8
  %200 = load i32, ptr %13, align 4
  %201 = sext i32 %200 to i64
  %202 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %201
  %203 = load float, ptr %202, align 4
  %204 = load i32, ptr %13, align 4
  %205 = add nsw i32 %204, 1
  %206 = sext i32 %205 to i64
  %207 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %206
  %208 = load float, ptr %207, align 4
  %209 = load i32, ptr %13, align 4
  %210 = add nsw i32 %209, 2
  %211 = sext i32 %210 to i64
  %212 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %211
  %213 = load float, ptr %212, align 4
  %214 = load i32, ptr %13, align 4
  %215 = add nsw i32 %214, 3
  %216 = sext i32 %215 to i64
  %217 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %216
  %218 = load float, ptr %217, align 4
  %219 = load i32, ptr %11, align 4
  %220 = load i32, ptr %13, align 4
  %221 = sub nsw i32 %219, %220
  %222 = icmp eq i32 %221, 5
  br i1 %222, label %223, label %229

223:                                              ; preds = %198
  %224 = load i32, ptr %13, align 4
  %225 = add nsw i32 %224, 4
  %226 = sext i32 %225 to i64
  %227 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %226
  %228 = load float, ptr %227, align 4
  br label %230

229:                                              ; preds = %198
  br label %230

230:                                              ; preds = %229, %223
  %231 = phi float [ %228, %223 ], [ 0.000000e+00, %229 ]
  call void @stbtt__csctx_rccurve_to(ptr noundef %199, float noundef 0.000000e+00, float noundef %203, float noundef %208, float noundef %213, float noundef %218, float noundef %231) #5
  %232 = load i32, ptr %13, align 4
  %233 = add nsw i32 %232, 4
  store i32 %233, ptr %13, align 4
  br label %234

234:                                              ; preds = %230, %186
  %235 = load i32, ptr %13, align 4
  %236 = add nsw i32 %235, 3
  %237 = load i32, ptr %11, align 4
  %238 = icmp sge i32 %236, %237
  br i1 %238, label %239, label %240

239:                                              ; preds = %234
  br label %276

240:                                              ; preds = %234
  %241 = load ptr, ptr %7, align 8
  %242 = load i32, ptr %13, align 4
  %243 = sext i32 %242 to i64
  %244 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %243
  %245 = load float, ptr %244, align 4
  %246 = load i32, ptr %13, align 4
  %247 = add nsw i32 %246, 1
  %248 = sext i32 %247 to i64
  %249 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %248
  %250 = load float, ptr %249, align 4
  %251 = load i32, ptr %13, align 4
  %252 = add nsw i32 %251, 2
  %253 = sext i32 %252 to i64
  %254 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %253
  %255 = load float, ptr %254, align 4
  %256 = load i32, ptr %11, align 4
  %257 = load i32, ptr %13, align 4
  %258 = sub nsw i32 %256, %257
  %259 = icmp eq i32 %258, 5
  br i1 %259, label %260, label %266

260:                                              ; preds = %240
  %261 = load i32, ptr %13, align 4
  %262 = add nsw i32 %261, 4
  %263 = sext i32 %262 to i64
  %264 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %263
  %265 = load float, ptr %264, align 4
  br label %267

266:                                              ; preds = %240
  br label %267

267:                                              ; preds = %266, %260
  %268 = phi float [ %265, %260 ], [ 0.000000e+00, %266 ]
  %269 = load i32, ptr %13, align 4
  %270 = add nsw i32 %269, 3
  %271 = sext i32 %270 to i64
  %272 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %271
  %273 = load float, ptr %272, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %241, float noundef %245, float noundef 0.000000e+00, float noundef %250, float noundef %255, float noundef %268, float noundef %273) #5
  %274 = load i32, ptr %13, align 4
  %275 = add nsw i32 %274, 4
  store i32 %275, ptr %13, align 4
  br label %192

276:                                              ; preds = %239, %197
  br label %814

277:                                              ; preds = %61
  %278 = load i32, ptr %11, align 4
  %279 = icmp slt i32 %278, 6
  br i1 %279, label %280, label %281

280:                                              ; preds = %277
  store i32 0, ptr %4, align 4
  br label %820

281:                                              ; preds = %277
  br label %282

282:                                              ; preds = %318, %281
  %283 = load i32, ptr %13, align 4
  %284 = add nsw i32 %283, 5
  %285 = load i32, ptr %11, align 4
  %286 = icmp slt i32 %284, %285
  br i1 %286, label %287, label %321

287:                                              ; preds = %282
  %288 = load ptr, ptr %7, align 8
  %289 = load i32, ptr %13, align 4
  %290 = sext i32 %289 to i64
  %291 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %290
  %292 = load float, ptr %291, align 4
  %293 = load i32, ptr %13, align 4
  %294 = add nsw i32 %293, 1
  %295 = sext i32 %294 to i64
  %296 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %295
  %297 = load float, ptr %296, align 4
  %298 = load i32, ptr %13, align 4
  %299 = add nsw i32 %298, 2
  %300 = sext i32 %299 to i64
  %301 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %300
  %302 = load float, ptr %301, align 4
  %303 = load i32, ptr %13, align 4
  %304 = add nsw i32 %303, 3
  %305 = sext i32 %304 to i64
  %306 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %305
  %307 = load float, ptr %306, align 4
  %308 = load i32, ptr %13, align 4
  %309 = add nsw i32 %308, 4
  %310 = sext i32 %309 to i64
  %311 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %310
  %312 = load float, ptr %311, align 4
  %313 = load i32, ptr %13, align 4
  %314 = add nsw i32 %313, 5
  %315 = sext i32 %314 to i64
  %316 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %315
  %317 = load float, ptr %316, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %288, float noundef %292, float noundef %297, float noundef %302, float noundef %307, float noundef %312, float noundef %317) #5
  br label %318

318:                                              ; preds = %287
  %319 = load i32, ptr %13, align 4
  %320 = add nsw i32 %319, 6
  store i32 %320, ptr %13, align 4
  br label %282, !llvm.loop !61

321:                                              ; preds = %282
  br label %814

322:                                              ; preds = %61
  %323 = load i32, ptr %11, align 4
  %324 = icmp slt i32 %323, 8
  br i1 %324, label %325, label %326

325:                                              ; preds = %322
  store i32 0, ptr %4, align 4
  br label %820

326:                                              ; preds = %322
  br label %327

327:                                              ; preds = %364, %326
  %328 = load i32, ptr %13, align 4
  %329 = add nsw i32 %328, 5
  %330 = load i32, ptr %11, align 4
  %331 = sub nsw i32 %330, 2
  %332 = icmp slt i32 %329, %331
  br i1 %332, label %333, label %367

333:                                              ; preds = %327
  %334 = load ptr, ptr %7, align 8
  %335 = load i32, ptr %13, align 4
  %336 = sext i32 %335 to i64
  %337 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %336
  %338 = load float, ptr %337, align 4
  %339 = load i32, ptr %13, align 4
  %340 = add nsw i32 %339, 1
  %341 = sext i32 %340 to i64
  %342 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %341
  %343 = load float, ptr %342, align 4
  %344 = load i32, ptr %13, align 4
  %345 = add nsw i32 %344, 2
  %346 = sext i32 %345 to i64
  %347 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %346
  %348 = load float, ptr %347, align 4
  %349 = load i32, ptr %13, align 4
  %350 = add nsw i32 %349, 3
  %351 = sext i32 %350 to i64
  %352 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %351
  %353 = load float, ptr %352, align 4
  %354 = load i32, ptr %13, align 4
  %355 = add nsw i32 %354, 4
  %356 = sext i32 %355 to i64
  %357 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %356
  %358 = load float, ptr %357, align 4
  %359 = load i32, ptr %13, align 4
  %360 = add nsw i32 %359, 5
  %361 = sext i32 %360 to i64
  %362 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %361
  %363 = load float, ptr %362, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %334, float noundef %338, float noundef %343, float noundef %348, float noundef %353, float noundef %358, float noundef %363) #5
  br label %364

364:                                              ; preds = %333
  %365 = load i32, ptr %13, align 4
  %366 = add nsw i32 %365, 6
  store i32 %366, ptr %13, align 4
  br label %327, !llvm.loop !62

367:                                              ; preds = %327
  %368 = load i32, ptr %13, align 4
  %369 = add nsw i32 %368, 1
  %370 = load i32, ptr %11, align 4
  %371 = icmp sge i32 %369, %370
  br i1 %371, label %372, label %373

372:                                              ; preds = %367
  store i32 0, ptr %4, align 4
  br label %820

373:                                              ; preds = %367
  %374 = load ptr, ptr %7, align 8
  %375 = load i32, ptr %13, align 4
  %376 = sext i32 %375 to i64
  %377 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %376
  %378 = load float, ptr %377, align 4
  %379 = load i32, ptr %13, align 4
  %380 = add nsw i32 %379, 1
  %381 = sext i32 %380 to i64
  %382 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %381
  %383 = load float, ptr %382, align 4
  call void @stbtt__csctx_rline_to(ptr noundef %374, float noundef %378, float noundef %383) #5
  br label %814

384:                                              ; preds = %61
  %385 = load i32, ptr %11, align 4
  %386 = icmp slt i32 %385, 8
  br i1 %386, label %387, label %388

387:                                              ; preds = %384
  store i32 0, ptr %4, align 4
  br label %820

388:                                              ; preds = %384
  br label %389

389:                                              ; preds = %406, %388
  %390 = load i32, ptr %13, align 4
  %391 = add nsw i32 %390, 1
  %392 = load i32, ptr %11, align 4
  %393 = sub nsw i32 %392, 6
  %394 = icmp slt i32 %391, %393
  br i1 %394, label %395, label %409

395:                                              ; preds = %389
  %396 = load ptr, ptr %7, align 8
  %397 = load i32, ptr %13, align 4
  %398 = sext i32 %397 to i64
  %399 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %398
  %400 = load float, ptr %399, align 4
  %401 = load i32, ptr %13, align 4
  %402 = add nsw i32 %401, 1
  %403 = sext i32 %402 to i64
  %404 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %403
  %405 = load float, ptr %404, align 4
  call void @stbtt__csctx_rline_to(ptr noundef %396, float noundef %400, float noundef %405) #5
  br label %406

406:                                              ; preds = %395
  %407 = load i32, ptr %13, align 4
  %408 = add nsw i32 %407, 2
  store i32 %408, ptr %13, align 4
  br label %389, !llvm.loop !63

409:                                              ; preds = %389
  %410 = load i32, ptr %13, align 4
  %411 = add nsw i32 %410, 5
  %412 = load i32, ptr %11, align 4
  %413 = icmp sge i32 %411, %412
  br i1 %413, label %414, label %415

414:                                              ; preds = %409
  store i32 0, ptr %4, align 4
  br label %820

415:                                              ; preds = %409
  %416 = load ptr, ptr %7, align 8
  %417 = load i32, ptr %13, align 4
  %418 = sext i32 %417 to i64
  %419 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %418
  %420 = load float, ptr %419, align 4
  %421 = load i32, ptr %13, align 4
  %422 = add nsw i32 %421, 1
  %423 = sext i32 %422 to i64
  %424 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %423
  %425 = load float, ptr %424, align 4
  %426 = load i32, ptr %13, align 4
  %427 = add nsw i32 %426, 2
  %428 = sext i32 %427 to i64
  %429 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %428
  %430 = load float, ptr %429, align 4
  %431 = load i32, ptr %13, align 4
  %432 = add nsw i32 %431, 3
  %433 = sext i32 %432 to i64
  %434 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %433
  %435 = load float, ptr %434, align 4
  %436 = load i32, ptr %13, align 4
  %437 = add nsw i32 %436, 4
  %438 = sext i32 %437 to i64
  %439 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %438
  %440 = load float, ptr %439, align 4
  %441 = load i32, ptr %13, align 4
  %442 = add nsw i32 %441, 5
  %443 = sext i32 %442 to i64
  %444 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %443
  %445 = load float, ptr %444, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %416, float noundef %420, float noundef %425, float noundef %430, float noundef %435, float noundef %440, float noundef %445) #5
  br label %814

446:                                              ; preds = %61, %61
  %447 = load i32, ptr %11, align 4
  %448 = icmp slt i32 %447, 4
  br i1 %448, label %449, label %450

449:                                              ; preds = %446
  store i32 0, ptr %4, align 4
  br label %820

450:                                              ; preds = %446
  store float 0.000000e+00, ptr %21, align 4
  %451 = load i32, ptr %11, align 4
  %452 = and i32 %451, 1
  %453 = icmp ne i32 %452, 0
  br i1 %453, label %454, label %461

454:                                              ; preds = %450
  %455 = load i32, ptr %13, align 4
  %456 = sext i32 %455 to i64
  %457 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %456
  %458 = load float, ptr %457, align 4
  store float %458, ptr %21, align 4
  %459 = load i32, ptr %13, align 4
  %460 = add nsw i32 %459, 1
  store i32 %460, ptr %13, align 4
  br label %461

461:                                              ; preds = %454, %450
  br label %462

462:                                              ; preds = %515, %461
  %463 = load i32, ptr %13, align 4
  %464 = add nsw i32 %463, 3
  %465 = load i32, ptr %11, align 4
  %466 = icmp slt i32 %464, %465
  br i1 %466, label %467, label %518

467:                                              ; preds = %462
  %468 = load i32, ptr %14, align 4
  %469 = icmp eq i32 %468, 27
  br i1 %469, label %470, label %492

470:                                              ; preds = %467
  %471 = load ptr, ptr %7, align 8
  %472 = load i32, ptr %13, align 4
  %473 = sext i32 %472 to i64
  %474 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %473
  %475 = load float, ptr %474, align 4
  %476 = load float, ptr %21, align 4
  %477 = load i32, ptr %13, align 4
  %478 = add nsw i32 %477, 1
  %479 = sext i32 %478 to i64
  %480 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %479
  %481 = load float, ptr %480, align 4
  %482 = load i32, ptr %13, align 4
  %483 = add nsw i32 %482, 2
  %484 = sext i32 %483 to i64
  %485 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %484
  %486 = load float, ptr %485, align 4
  %487 = load i32, ptr %13, align 4
  %488 = add nsw i32 %487, 3
  %489 = sext i32 %488 to i64
  %490 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %489
  %491 = load float, ptr %490, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %471, float noundef %475, float noundef %476, float noundef %481, float noundef %486, float noundef %491, float noundef 0.000000e+00) #5
  br label %514

492:                                              ; preds = %467
  %493 = load ptr, ptr %7, align 8
  %494 = load float, ptr %21, align 4
  %495 = load i32, ptr %13, align 4
  %496 = sext i32 %495 to i64
  %497 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %496
  %498 = load float, ptr %497, align 4
  %499 = load i32, ptr %13, align 4
  %500 = add nsw i32 %499, 1
  %501 = sext i32 %500 to i64
  %502 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %501
  %503 = load float, ptr %502, align 4
  %504 = load i32, ptr %13, align 4
  %505 = add nsw i32 %504, 2
  %506 = sext i32 %505 to i64
  %507 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %506
  %508 = load float, ptr %507, align 4
  %509 = load i32, ptr %13, align 4
  %510 = add nsw i32 %509, 3
  %511 = sext i32 %510 to i64
  %512 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %511
  %513 = load float, ptr %512, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %493, float noundef %494, float noundef %498, float noundef %503, float noundef %508, float noundef 0.000000e+00, float noundef %513) #5
  br label %514

514:                                              ; preds = %492, %470
  store float 0.000000e+00, ptr %21, align 4
  br label %515

515:                                              ; preds = %514
  %516 = load i32, ptr %13, align 4
  %517 = add nsw i32 %516, 4
  store i32 %517, ptr %13, align 4
  br label %462, !llvm.loop !64

518:                                              ; preds = %462
  br label %814

519:                                              ; preds = %61
  %520 = load i32, ptr %15, align 4
  %521 = icmp ne i32 %520, 0
  br i1 %521, label %537, label %522

522:                                              ; preds = %519
  %523 = load ptr, ptr %5, align 8
  %524 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %523, i32 0, i32 21
  %525 = getelementptr inbounds %struct.stbtt__buf, ptr %524, i32 0, i32 2
  %526 = load i32, ptr %525, align 4
  %527 = icmp ne i32 %526, 0
  br i1 %527, label %528, label %536

528:                                              ; preds = %522
  %529 = load ptr, ptr %5, align 8
  %530 = load i32, ptr %6, align 4
  %531 = call { ptr, i64 } @stbtt__cid_get_glyph_subrs(ptr noundef %529, i32 noundef %530) #5
  %532 = getelementptr inbounds { ptr, i64 }, ptr %23, i32 0, i32 0
  %533 = extractvalue { ptr, i64 } %531, 0
  store ptr %533, ptr %532, align 8
  %534 = getelementptr inbounds { ptr, i64 }, ptr %23, i32 0, i32 1
  %535 = extractvalue { ptr, i64 } %531, 1
  store i64 %535, ptr %534, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %19, ptr align 8 %23, i64 16, i1 false)
  br label %536

536:                                              ; preds = %528, %522
  store i32 1, ptr %15, align 4
  br label %537

537:                                              ; preds = %536, %519
  br label %538

538:                                              ; preds = %61, %537
  %539 = load i32, ptr %11, align 4
  %540 = icmp slt i32 %539, 1
  br i1 %540, label %541, label %542

541:                                              ; preds = %538
  store i32 0, ptr %4, align 4
  br label %820

542:                                              ; preds = %538
  %543 = load i32, ptr %11, align 4
  %544 = add nsw i32 %543, -1
  store i32 %544, ptr %11, align 4
  %545 = sext i32 %544 to i64
  %546 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %545
  %547 = load float, ptr %546, align 4
  %548 = fptosi float %547 to i32
  store i32 %548, ptr %12, align 4
  %549 = load i32, ptr %10, align 4
  %550 = icmp sge i32 %549, 10
  br i1 %550, label %551, label %552

551:                                              ; preds = %542
  store i32 0, ptr %4, align 4
  br label %820

552:                                              ; preds = %542
  %553 = load i32, ptr %10, align 4
  %554 = add nsw i32 %553, 1
  store i32 %554, ptr %10, align 4
  %555 = sext i32 %553 to i64
  %556 = getelementptr inbounds [10 x %struct.stbtt__buf], ptr %18, i64 0, i64 %555
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %556, ptr align 8 %20, i64 16, i1 false)
  %557 = load i32, ptr %14, align 4
  %558 = icmp eq i32 %557, 10
  br i1 %558, label %559, label %560

559:                                              ; preds = %552
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %25, ptr align 8 %19, i64 16, i1 false)
  br label %563

560:                                              ; preds = %552
  %561 = load ptr, ptr %5, align 8
  %562 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %561, i32 0, i32 18
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %25, ptr align 8 %562, i64 16, i1 false)
  br label %563

563:                                              ; preds = %560, %559
  %564 = load i32, ptr %12, align 4
  %565 = getelementptr inbounds { ptr, i64 }, ptr %25, i32 0, i32 0
  %566 = load ptr, ptr %565, align 8
  %567 = getelementptr inbounds { ptr, i64 }, ptr %25, i32 0, i32 1
  %568 = load i64, ptr %567, align 8
  %569 = call { ptr, i64 } @stbtt__get_subr(ptr %566, i64 %568, i32 noundef %564) #5
  %570 = getelementptr inbounds { ptr, i64 }, ptr %24, i32 0, i32 0
  %571 = extractvalue { ptr, i64 } %569, 0
  store ptr %571, ptr %570, align 8
  %572 = getelementptr inbounds { ptr, i64 }, ptr %24, i32 0, i32 1
  %573 = extractvalue { ptr, i64 } %569, 1
  store i64 %573, ptr %572, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %20, ptr align 8 %24, i64 16, i1 false)
  %574 = getelementptr inbounds %struct.stbtt__buf, ptr %20, i32 0, i32 2
  %575 = load i32, ptr %574, align 4
  %576 = icmp eq i32 %575, 0
  br i1 %576, label %577, label %578

577:                                              ; preds = %563
  store i32 0, ptr %4, align 4
  br label %820

578:                                              ; preds = %563
  %579 = getelementptr inbounds %struct.stbtt__buf, ptr %20, i32 0, i32 1
  store i32 0, ptr %579, align 8
  store i32 0, ptr %16, align 4
  br label %814

580:                                              ; preds = %61
  %581 = load i32, ptr %10, align 4
  %582 = icmp sle i32 %581, 0
  br i1 %582, label %583, label %584

583:                                              ; preds = %580
  store i32 0, ptr %4, align 4
  br label %820

584:                                              ; preds = %580
  %585 = load i32, ptr %10, align 4
  %586 = add nsw i32 %585, -1
  store i32 %586, ptr %10, align 4
  %587 = sext i32 %586 to i64
  %588 = getelementptr inbounds [10 x %struct.stbtt__buf], ptr %18, i64 0, i64 %587
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %20, ptr align 16 %588, i64 16, i1 false)
  store i32 0, ptr %16, align 4
  br label %814

589:                                              ; preds = %61
  %590 = load ptr, ptr %7, align 8
  call void @stbtt__csctx_close_shape(ptr noundef %590) #5
  store i32 1, ptr %4, align 4
  br label %820

591:                                              ; preds = %61
  %592 = call zeroext i8 @stbtt__buf_get8(ptr noundef %20) #5
  %593 = zext i8 %592 to i32
  store i32 %593, ptr %40, align 4
  %594 = load i32, ptr %40, align 4
  switch i32 %594, label %781 [
    i32 34, label %595
    i32 35, label %625
    i32 36, label %668
    i32 37, label %708
  ]

595:                                              ; preds = %591
  %596 = load i32, ptr %11, align 4
  %597 = icmp slt i32 %596, 7
  br i1 %597, label %598, label %599

598:                                              ; preds = %595
  store i32 0, ptr %4, align 4
  br label %820

599:                                              ; preds = %595
  %600 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 0
  %601 = load float, ptr %600, align 16
  store float %601, ptr %26, align 4
  %602 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 1
  %603 = load float, ptr %602, align 4
  store float %603, ptr %27, align 4
  %604 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 2
  %605 = load float, ptr %604, align 8
  store float %605, ptr %33, align 4
  %606 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 3
  %607 = load float, ptr %606, align 4
  store float %607, ptr %28, align 4
  %608 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 4
  %609 = load float, ptr %608, align 16
  store float %609, ptr %29, align 4
  %610 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 5
  %611 = load float, ptr %610, align 4
  store float %611, ptr %30, align 4
  %612 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 6
  %613 = load float, ptr %612, align 8
  store float %613, ptr %31, align 4
  %614 = load ptr, ptr %7, align 8
  %615 = load float, ptr %26, align 4
  %616 = load float, ptr %27, align 4
  %617 = load float, ptr %33, align 4
  %618 = load float, ptr %28, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %614, float noundef %615, float noundef 0.000000e+00, float noundef %616, float noundef %617, float noundef %618, float noundef 0.000000e+00) #5
  %619 = load ptr, ptr %7, align 8
  %620 = load float, ptr %29, align 4
  %621 = load float, ptr %30, align 4
  %622 = load float, ptr %33, align 4
  %623 = fneg float %622
  %624 = load float, ptr %31, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %619, float noundef %620, float noundef 0.000000e+00, float noundef %621, float noundef %623, float noundef %624, float noundef 0.000000e+00) #5
  br label %782

625:                                              ; preds = %591
  %626 = load i32, ptr %11, align 4
  %627 = icmp slt i32 %626, 13
  br i1 %627, label %628, label %629

628:                                              ; preds = %625
  store i32 0, ptr %4, align 4
  br label %820

629:                                              ; preds = %625
  %630 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 0
  %631 = load float, ptr %630, align 16
  store float %631, ptr %26, align 4
  %632 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 1
  %633 = load float, ptr %632, align 4
  store float %633, ptr %32, align 4
  %634 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 2
  %635 = load float, ptr %634, align 8
  store float %635, ptr %27, align 4
  %636 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 3
  %637 = load float, ptr %636, align 4
  store float %637, ptr %33, align 4
  %638 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 4
  %639 = load float, ptr %638, align 16
  store float %639, ptr %28, align 4
  %640 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 5
  %641 = load float, ptr %640, align 4
  store float %641, ptr %34, align 4
  %642 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 6
  %643 = load float, ptr %642, align 8
  store float %643, ptr %29, align 4
  %644 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 7
  %645 = load float, ptr %644, align 4
  store float %645, ptr %35, align 4
  %646 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 8
  %647 = load float, ptr %646, align 16
  store float %647, ptr %30, align 4
  %648 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 9
  %649 = load float, ptr %648, align 4
  store float %649, ptr %36, align 4
  %650 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 10
  %651 = load float, ptr %650, align 8
  store float %651, ptr %31, align 4
  %652 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 11
  %653 = load float, ptr %652, align 4
  store float %653, ptr %37, align 4
  %654 = load ptr, ptr %7, align 8
  %655 = load float, ptr %26, align 4
  %656 = load float, ptr %32, align 4
  %657 = load float, ptr %27, align 4
  %658 = load float, ptr %33, align 4
  %659 = load float, ptr %28, align 4
  %660 = load float, ptr %34, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %654, float noundef %655, float noundef %656, float noundef %657, float noundef %658, float noundef %659, float noundef %660) #5
  %661 = load ptr, ptr %7, align 8
  %662 = load float, ptr %29, align 4
  %663 = load float, ptr %35, align 4
  %664 = load float, ptr %30, align 4
  %665 = load float, ptr %36, align 4
  %666 = load float, ptr %31, align 4
  %667 = load float, ptr %37, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %661, float noundef %662, float noundef %663, float noundef %664, float noundef %665, float noundef %666, float noundef %667) #5
  br label %782

668:                                              ; preds = %591
  %669 = load i32, ptr %11, align 4
  %670 = icmp slt i32 %669, 9
  br i1 %670, label %671, label %672

671:                                              ; preds = %668
  store i32 0, ptr %4, align 4
  br label %820

672:                                              ; preds = %668
  %673 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 0
  %674 = load float, ptr %673, align 16
  store float %674, ptr %26, align 4
  %675 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 1
  %676 = load float, ptr %675, align 4
  store float %676, ptr %32, align 4
  %677 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 2
  %678 = load float, ptr %677, align 8
  store float %678, ptr %27, align 4
  %679 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 3
  %680 = load float, ptr %679, align 4
  store float %680, ptr %33, align 4
  %681 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 4
  %682 = load float, ptr %681, align 16
  store float %682, ptr %28, align 4
  %683 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 5
  %684 = load float, ptr %683, align 4
  store float %684, ptr %29, align 4
  %685 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 6
  %686 = load float, ptr %685, align 8
  store float %686, ptr %30, align 4
  %687 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 7
  %688 = load float, ptr %687, align 4
  store float %688, ptr %36, align 4
  %689 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 8
  %690 = load float, ptr %689, align 16
  store float %690, ptr %31, align 4
  %691 = load ptr, ptr %7, align 8
  %692 = load float, ptr %26, align 4
  %693 = load float, ptr %32, align 4
  %694 = load float, ptr %27, align 4
  %695 = load float, ptr %33, align 4
  %696 = load float, ptr %28, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %691, float noundef %692, float noundef %693, float noundef %694, float noundef %695, float noundef %696, float noundef 0.000000e+00) #5
  %697 = load ptr, ptr %7, align 8
  %698 = load float, ptr %29, align 4
  %699 = load float, ptr %30, align 4
  %700 = load float, ptr %36, align 4
  %701 = load float, ptr %31, align 4
  %702 = load float, ptr %32, align 4
  %703 = load float, ptr %33, align 4
  %704 = fadd float %702, %703
  %705 = load float, ptr %36, align 4
  %706 = fadd float %704, %705
  %707 = fneg float %706
  call void @stbtt__csctx_rccurve_to(ptr noundef %697, float noundef %698, float noundef 0.000000e+00, float noundef %699, float noundef %700, float noundef %701, float noundef %707) #5
  br label %782

708:                                              ; preds = %591
  %709 = load i32, ptr %11, align 4
  %710 = icmp slt i32 %709, 11
  br i1 %710, label %711, label %712

711:                                              ; preds = %708
  store i32 0, ptr %4, align 4
  br label %820

712:                                              ; preds = %708
  %713 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 0
  %714 = load float, ptr %713, align 16
  store float %714, ptr %26, align 4
  %715 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 1
  %716 = load float, ptr %715, align 4
  store float %716, ptr %32, align 4
  %717 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 2
  %718 = load float, ptr %717, align 8
  store float %718, ptr %27, align 4
  %719 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 3
  %720 = load float, ptr %719, align 4
  store float %720, ptr %33, align 4
  %721 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 4
  %722 = load float, ptr %721, align 16
  store float %722, ptr %28, align 4
  %723 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 5
  %724 = load float, ptr %723, align 4
  store float %724, ptr %34, align 4
  %725 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 6
  %726 = load float, ptr %725, align 8
  store float %726, ptr %29, align 4
  %727 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 7
  %728 = load float, ptr %727, align 4
  store float %728, ptr %35, align 4
  %729 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 8
  %730 = load float, ptr %729, align 16
  store float %730, ptr %30, align 4
  %731 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 9
  %732 = load float, ptr %731, align 4
  store float %732, ptr %36, align 4
  %733 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 10
  %734 = load float, ptr %733, align 8
  store float %734, ptr %37, align 4
  store float %734, ptr %31, align 4
  %735 = load float, ptr %26, align 4
  %736 = load float, ptr %27, align 4
  %737 = fadd float %735, %736
  %738 = load float, ptr %28, align 4
  %739 = fadd float %737, %738
  %740 = load float, ptr %29, align 4
  %741 = fadd float %739, %740
  %742 = load float, ptr %30, align 4
  %743 = fadd float %741, %742
  store float %743, ptr %38, align 4
  %744 = load float, ptr %32, align 4
  %745 = load float, ptr %33, align 4
  %746 = fadd float %744, %745
  %747 = load float, ptr %34, align 4
  %748 = fadd float %746, %747
  %749 = load float, ptr %35, align 4
  %750 = fadd float %748, %749
  %751 = load float, ptr %36, align 4
  %752 = fadd float %750, %751
  store float %752, ptr %39, align 4
  %753 = load float, ptr %38, align 4
  %754 = fpext float %753 to double
  %755 = call double @fabs(double noundef %754) #5
  %756 = load float, ptr %39, align 4
  %757 = fpext float %756 to double
  %758 = call double @fabs(double noundef %757) #5
  %759 = fcmp ogt double %755, %758
  br i1 %759, label %760, label %763

760:                                              ; preds = %712
  %761 = load float, ptr %39, align 4
  %762 = fneg float %761
  store float %762, ptr %37, align 4
  br label %766

763:                                              ; preds = %712
  %764 = load float, ptr %38, align 4
  %765 = fneg float %764
  store float %765, ptr %31, align 4
  br label %766

766:                                              ; preds = %763, %760
  %767 = load ptr, ptr %7, align 8
  %768 = load float, ptr %26, align 4
  %769 = load float, ptr %32, align 4
  %770 = load float, ptr %27, align 4
  %771 = load float, ptr %33, align 4
  %772 = load float, ptr %28, align 4
  %773 = load float, ptr %34, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %767, float noundef %768, float noundef %769, float noundef %770, float noundef %771, float noundef %772, float noundef %773) #5
  %774 = load ptr, ptr %7, align 8
  %775 = load float, ptr %29, align 4
  %776 = load float, ptr %35, align 4
  %777 = load float, ptr %30, align 4
  %778 = load float, ptr %36, align 4
  %779 = load float, ptr %31, align 4
  %780 = load float, ptr %37, align 4
  call void @stbtt__csctx_rccurve_to(ptr noundef %774, float noundef %775, float noundef %776, float noundef %777, float noundef %778, float noundef %779, float noundef %780) #5
  br label %782

781:                                              ; preds = %591
  store i32 0, ptr %4, align 4
  br label %820

782:                                              ; preds = %766, %672, %629, %599
  br label %814

783:                                              ; preds = %61
  %784 = load i32, ptr %14, align 4
  %785 = icmp ne i32 %784, 255
  br i1 %785, label %786, label %793

786:                                              ; preds = %783
  %787 = load i32, ptr %14, align 4
  %788 = icmp ne i32 %787, 28
  br i1 %788, label %789, label %793

789:                                              ; preds = %786
  %790 = load i32, ptr %14, align 4
  %791 = icmp slt i32 %790, 32
  br i1 %791, label %792, label %793

792:                                              ; preds = %789
  store i32 0, ptr %4, align 4
  br label %820

793:                                              ; preds = %789, %786, %783
  %794 = load i32, ptr %14, align 4
  %795 = icmp eq i32 %794, 255
  br i1 %795, label %796, label %800

796:                                              ; preds = %793
  %797 = call i32 @stbtt__buf_get(ptr noundef %20, i32 noundef 4) #5
  %798 = sitofp i32 %797 to float
  %799 = fdiv float %798, 6.553600e+04
  store float %799, ptr %21, align 4
  br label %804

800:                                              ; preds = %793
  call void @stbtt__buf_skip(ptr noundef %20, i32 noundef -1) #5
  %801 = call i32 @stbtt__cff_int(ptr noundef %20) #5
  %802 = trunc i32 %801 to i16
  %803 = sitofp i16 %802 to float
  store float %803, ptr %21, align 4
  br label %804

804:                                              ; preds = %800, %796
  %805 = load i32, ptr %11, align 4
  %806 = icmp sge i32 %805, 48
  br i1 %806, label %807, label %808

807:                                              ; preds = %804
  store i32 0, ptr %4, align 4
  br label %820

808:                                              ; preds = %804
  %809 = load float, ptr %21, align 4
  %810 = load i32, ptr %11, align 4
  %811 = add nsw i32 %810, 1
  store i32 %811, ptr %11, align 4
  %812 = sext i32 %810 to i64
  %813 = getelementptr inbounds [48 x float], ptr %17, i64 0, i64 %812
  store float %809, ptr %813, align 4
  store i32 0, ptr %16, align 4
  br label %814

814:                                              ; preds = %808, %782, %584, %578, %518, %415, %373, %321, %276, %181, %144, %113, %102, %86, %77, %73
  %815 = load i32, ptr %16, align 4
  %816 = icmp ne i32 %815, 0
  br i1 %816, label %817, label %818

817:                                              ; preds = %814
  store i32 0, ptr %11, align 4
  br label %818

818:                                              ; preds = %817, %814
  br label %55, !llvm.loop !65

819:                                              ; preds = %55
  store i32 0, ptr %4, align 4
  br label %820

820:                                              ; preds = %819, %807, %792, %781, %711, %671, %628, %598, %589, %583, %577, %551, %541, %449, %414, %387, %372, %325, %280, %190, %185, %153, %148, %123, %112, %101, %85
  %821 = load i32, ptr %4, align 4
  ret i32 %821
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__cff_index_get(ptr %0, i64 %1, i32 noundef %2) #0 {
  %4 = alloca %struct.stbtt__buf, align 8
  %5 = alloca %struct.stbtt__buf, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0
  store ptr %0, ptr %11, align 8
  %12 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1
  store i64 %1, ptr %12, align 8
  store i32 %2, ptr %6, align 4
  call void @stbtt__buf_seek(ptr noundef %5, i32 noundef 0) #5
  %13 = call i32 @stbtt__buf_get(ptr noundef %5, i32 noundef 2) #5
  store i32 %13, ptr %7, align 4
  %14 = call zeroext i8 @stbtt__buf_get8(ptr noundef %5) #5
  %15 = zext i8 %14 to i32
  store i32 %15, ptr %8, align 4
  %16 = load i32, ptr %6, align 4
  %17 = load i32, ptr %8, align 4
  %18 = mul nsw i32 %16, %17
  call void @stbtt__buf_skip(ptr noundef %5, i32 noundef %18) #5
  %19 = load i32, ptr %8, align 4
  %20 = call i32 @stbtt__buf_get(ptr noundef %5, i32 noundef %19) #5
  store i32 %20, ptr %9, align 4
  %21 = load i32, ptr %8, align 4
  %22 = call i32 @stbtt__buf_get(ptr noundef %5, i32 noundef %21) #5
  store i32 %22, ptr %10, align 4
  %23 = load i32, ptr %7, align 4
  %24 = add nsw i32 %23, 1
  %25 = load i32, ptr %8, align 4
  %26 = mul nsw i32 %24, %25
  %27 = add nsw i32 2, %26
  %28 = load i32, ptr %9, align 4
  %29 = add nsw i32 %27, %28
  %30 = load i32, ptr %10, align 4
  %31 = load i32, ptr %9, align 4
  %32 = sub nsw i32 %30, %31
  %33 = call { ptr, i64 } @stbtt__buf_range(ptr noundef %5, i32 noundef %29, i32 noundef %32) #5
  %34 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 0
  %35 = extractvalue { ptr, i64 } %33, 0
  store ptr %35, ptr %34, align 8
  %36 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 1
  %37 = extractvalue { ptr, i64 } %33, 1
  store i64 %37, ptr %36, align 8
  %38 = load { ptr, i64 }, ptr %4, align 8
  ret { ptr, i64 } %38
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @stbtt__buf_get8(ptr noundef %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stbtt__buf, ptr %4, i32 0, i32 1
  %6 = load i32, ptr %5, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = getelementptr inbounds %struct.stbtt__buf, ptr %7, i32 0, i32 2
  %9 = load i32, ptr %8, align 4
  %10 = icmp sge i32 %6, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %1
  store i8 0, ptr %2, align 1
  br label %23

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds %struct.stbtt__buf, ptr %13, i32 0, i32 0
  %15 = load ptr, ptr %14, align 8
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds %struct.stbtt__buf, ptr %16, i32 0, i32 1
  %18 = load i32, ptr %17, align 8
  %19 = add nsw i32 %18, 1
  store i32 %19, ptr %17, align 8
  %20 = sext i32 %18 to i64
  %21 = getelementptr inbounds i8, ptr %15, i64 %20
  %22 = load i8, ptr %21, align 1
  store i8 %22, ptr %2, align 1
  br label %23

23:                                               ; preds = %12, %11
  %24 = load i8, ptr %2, align 1
  ret i8 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__buf_skip(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stbtt__buf, ptr %6, i32 0, i32 1
  %8 = load i32, ptr %7, align 8
  %9 = load i32, ptr %4, align 4
  %10 = add nsw i32 %8, %9
  call void @stbtt__buf_seek(ptr noundef %5, i32 noundef %10) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__csctx_rmove_to(ptr noundef %0, float noundef %1, float noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  store ptr %0, ptr %4, align 8
  store float %1, ptr %5, align 4
  store float %2, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  call void @stbtt__csctx_close_shape(ptr noundef %7) #5
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds %struct.stbtt__csctx, ptr %8, i32 0, i32 4
  %10 = load float, ptr %9, align 8
  %11 = load float, ptr %5, align 4
  %12 = fadd float %10, %11
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 4
  store float %12, ptr %14, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds %struct.stbtt__csctx, ptr %15, i32 0, i32 2
  store float %12, ptr %16, align 8
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds %struct.stbtt__csctx, ptr %17, i32 0, i32 5
  %19 = load float, ptr %18, align 4
  %20 = load float, ptr %6, align 4
  %21 = fadd float %19, %20
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.stbtt__csctx, ptr %22, i32 0, i32 5
  store float %21, ptr %23, align 4
  %24 = load ptr, ptr %4, align 8
  %25 = getelementptr inbounds %struct.stbtt__csctx, ptr %24, i32 0, i32 3
  store float %21, ptr %25, align 4
  %26 = load ptr, ptr %4, align 8
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds %struct.stbtt__csctx, ptr %27, i32 0, i32 4
  %29 = load float, ptr %28, align 8
  %30 = fptosi float %29 to i32
  %31 = load ptr, ptr %4, align 8
  %32 = getelementptr inbounds %struct.stbtt__csctx, ptr %31, i32 0, i32 5
  %33 = load float, ptr %32, align 4
  %34 = fptosi float %33 to i32
  call void @stbtt__csctx_v(ptr noundef %26, i8 noundef zeroext 1, i32 noundef %30, i32 noundef %34, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__csctx_rline_to(ptr noundef %0, float noundef %1, float noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  store ptr %0, ptr %4, align 8
  store float %1, ptr %5, align 4
  store float %2, ptr %6, align 4
  %7 = load float, ptr %5, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds %struct.stbtt__csctx, ptr %8, i32 0, i32 4
  %10 = load float, ptr %9, align 8
  %11 = fadd float %10, %7
  store float %11, ptr %9, align 8
  %12 = load float, ptr %6, align 4
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 5
  %15 = load float, ptr %14, align 4
  %16 = fadd float %15, %12
  store float %16, ptr %14, align 4
  %17 = load ptr, ptr %4, align 8
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds %struct.stbtt__csctx, ptr %18, i32 0, i32 4
  %20 = load float, ptr %19, align 8
  %21 = fptosi float %20 to i32
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds %struct.stbtt__csctx, ptr %22, i32 0, i32 5
  %24 = load float, ptr %23, align 4
  %25 = fptosi float %24 to i32
  call void @stbtt__csctx_v(ptr noundef %17, i8 noundef zeroext 2, i32 noundef %21, i32 noundef %25, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__csctx_rccurve_to(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  store ptr %0, ptr %8, align 8
  store float %1, ptr %9, align 4
  store float %2, ptr %10, align 4
  store float %3, ptr %11, align 4
  store float %4, ptr %12, align 4
  store float %5, ptr %13, align 4
  store float %6, ptr %14, align 4
  %19 = load ptr, ptr %8, align 8
  %20 = getelementptr inbounds %struct.stbtt__csctx, ptr %19, i32 0, i32 4
  %21 = load float, ptr %20, align 8
  %22 = load float, ptr %9, align 4
  %23 = fadd float %21, %22
  store float %23, ptr %15, align 4
  %24 = load ptr, ptr %8, align 8
  %25 = getelementptr inbounds %struct.stbtt__csctx, ptr %24, i32 0, i32 5
  %26 = load float, ptr %25, align 4
  %27 = load float, ptr %10, align 4
  %28 = fadd float %26, %27
  store float %28, ptr %16, align 4
  %29 = load float, ptr %15, align 4
  %30 = load float, ptr %11, align 4
  %31 = fadd float %29, %30
  store float %31, ptr %17, align 4
  %32 = load float, ptr %16, align 4
  %33 = load float, ptr %12, align 4
  %34 = fadd float %32, %33
  store float %34, ptr %18, align 4
  %35 = load float, ptr %17, align 4
  %36 = load float, ptr %13, align 4
  %37 = fadd float %35, %36
  %38 = load ptr, ptr %8, align 8
  %39 = getelementptr inbounds %struct.stbtt__csctx, ptr %38, i32 0, i32 4
  store float %37, ptr %39, align 8
  %40 = load float, ptr %18, align 4
  %41 = load float, ptr %14, align 4
  %42 = fadd float %40, %41
  %43 = load ptr, ptr %8, align 8
  %44 = getelementptr inbounds %struct.stbtt__csctx, ptr %43, i32 0, i32 5
  store float %42, ptr %44, align 4
  %45 = load ptr, ptr %8, align 8
  %46 = load ptr, ptr %8, align 8
  %47 = getelementptr inbounds %struct.stbtt__csctx, ptr %46, i32 0, i32 4
  %48 = load float, ptr %47, align 8
  %49 = fptosi float %48 to i32
  %50 = load ptr, ptr %8, align 8
  %51 = getelementptr inbounds %struct.stbtt__csctx, ptr %50, i32 0, i32 5
  %52 = load float, ptr %51, align 4
  %53 = fptosi float %52 to i32
  %54 = load float, ptr %15, align 4
  %55 = fptosi float %54 to i32
  %56 = load float, ptr %16, align 4
  %57 = fptosi float %56 to i32
  %58 = load float, ptr %17, align 4
  %59 = fptosi float %58 to i32
  %60 = load float, ptr %18, align 4
  %61 = fptosi float %60 to i32
  call void @stbtt__csctx_v(ptr noundef %45, i8 noundef zeroext 4, i32 noundef %49, i32 noundef %53, i32 noundef %55, i32 noundef %57, i32 noundef %59, i32 noundef %61) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__cid_get_glyph_subrs(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca %struct.stbtt__buf, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca %struct.stbtt__buf, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca %struct.stbtt__buf, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %15, i32 0, i32 21
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %6, ptr align 8 %16, i64 16, i1 false)
  store i32 -1, ptr %12, align 4
  call void @stbtt__buf_seek(ptr noundef %6, i32 noundef 0) #5
  %17 = call zeroext i8 @stbtt__buf_get8(ptr noundef %6) #5
  %18 = zext i8 %17 to i32
  store i32 %18, ptr %11, align 4
  %19 = load i32, ptr %11, align 4
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %21, label %25

21:                                               ; preds = %2
  %22 = load i32, ptr %5, align 4
  call void @stbtt__buf_skip(ptr noundef %6, i32 noundef %22) #5
  %23 = call zeroext i8 @stbtt__buf_get8(ptr noundef %6) #5
  %24 = zext i8 %23 to i32
  store i32 %24, ptr %12, align 4
  br label %55

25:                                               ; preds = %2
  %26 = load i32, ptr %11, align 4
  %27 = icmp eq i32 %26, 3
  br i1 %27, label %28, label %54

28:                                               ; preds = %25
  %29 = call i32 @stbtt__buf_get(ptr noundef %6, i32 noundef 2) #5
  store i32 %29, ptr %7, align 4
  %30 = call i32 @stbtt__buf_get(ptr noundef %6, i32 noundef 2) #5
  store i32 %30, ptr %8, align 4
  store i32 0, ptr %13, align 4
  br label %31

31:                                               ; preds = %50, %28
  %32 = load i32, ptr %13, align 4
  %33 = load i32, ptr %7, align 4
  %34 = icmp slt i32 %32, %33
  br i1 %34, label %35, label %53

35:                                               ; preds = %31
  %36 = call zeroext i8 @stbtt__buf_get8(ptr noundef %6) #5
  %37 = zext i8 %36 to i32
  store i32 %37, ptr %10, align 4
  %38 = call i32 @stbtt__buf_get(ptr noundef %6, i32 noundef 2) #5
  store i32 %38, ptr %9, align 4
  %39 = load i32, ptr %5, align 4
  %40 = load i32, ptr %8, align 4
  %41 = icmp sge i32 %39, %40
  br i1 %41, label %42, label %48

42:                                               ; preds = %35
  %43 = load i32, ptr %5, align 4
  %44 = load i32, ptr %9, align 4
  %45 = icmp slt i32 %43, %44
  br i1 %45, label %46, label %48

46:                                               ; preds = %42
  %47 = load i32, ptr %10, align 4
  store i32 %47, ptr %12, align 4
  br label %53

48:                                               ; preds = %42, %35
  %49 = load i32, ptr %9, align 4
  store i32 %49, ptr %8, align 4
  br label %50

50:                                               ; preds = %48
  %51 = load i32, ptr %13, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, ptr %13, align 4
  br label %31, !llvm.loop !66

53:                                               ; preds = %46, %31
  br label %54

54:                                               ; preds = %53, %25
  br label %55

55:                                               ; preds = %54, %21
  %56 = load i32, ptr %12, align 4
  %57 = icmp eq i32 %56, -1
  br i1 %57, label %58, label %64

58:                                               ; preds = %55
  %59 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %60 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 0
  %61 = extractvalue { ptr, i64 } %59, 0
  store ptr %61, ptr %60, align 8
  %62 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 1
  %63 = extractvalue { ptr, i64 } %59, 1
  store i64 %63, ptr %62, align 8
  br label %92

64:                                               ; preds = %55
  %65 = load ptr, ptr %4, align 8
  %66 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %65, i32 0, i32 16
  %67 = load ptr, ptr %4, align 8
  %68 = getelementptr inbounds %struct.stbtt_fontinfo, ptr %67, i32 0, i32 20
  %69 = load i32, ptr %12, align 4
  %70 = getelementptr inbounds { ptr, i64 }, ptr %68, i32 0, i32 0
  %71 = load ptr, ptr %70, align 8
  %72 = getelementptr inbounds { ptr, i64 }, ptr %68, i32 0, i32 1
  %73 = load i64, ptr %72, align 8
  %74 = call { ptr, i64 } @stbtt__cff_index_get(ptr %71, i64 %73, i32 noundef %69) #5
  %75 = getelementptr inbounds { ptr, i64 }, ptr %14, i32 0, i32 0
  %76 = extractvalue { ptr, i64 } %74, 0
  store ptr %76, ptr %75, align 8
  %77 = getelementptr inbounds { ptr, i64 }, ptr %14, i32 0, i32 1
  %78 = extractvalue { ptr, i64 } %74, 1
  store i64 %78, ptr %77, align 8
  %79 = getelementptr inbounds { ptr, i64 }, ptr %66, i32 0, i32 0
  %80 = load ptr, ptr %79, align 8
  %81 = getelementptr inbounds { ptr, i64 }, ptr %66, i32 0, i32 1
  %82 = load i64, ptr %81, align 8
  %83 = getelementptr inbounds { ptr, i64 }, ptr %14, i32 0, i32 0
  %84 = load ptr, ptr %83, align 8
  %85 = getelementptr inbounds { ptr, i64 }, ptr %14, i32 0, i32 1
  %86 = load i64, ptr %85, align 8
  %87 = call { ptr, i64 } @stbtt__get_subrs(ptr %80, i64 %82, ptr %84, i64 %86) #5
  %88 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 0
  %89 = extractvalue { ptr, i64 } %87, 0
  store ptr %89, ptr %88, align 8
  %90 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 1
  %91 = extractvalue { ptr, i64 } %87, 1
  store i64 %91, ptr %90, align 8
  br label %92

92:                                               ; preds = %64, %58
  %93 = load { ptr, i64 }, ptr %3, align 8
  ret { ptr, i64 } %93
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__get_subr(ptr %0, i64 %1, i32 noundef %2) #0 {
  %4 = alloca %struct.stbtt__buf, align 8
  %5 = alloca %struct.stbtt__buf, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0
  store ptr %0, ptr %9, align 8
  %10 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1
  store i64 %1, ptr %10, align 8
  store i32 %2, ptr %6, align 4
  %11 = call i32 @stbtt__cff_index_count(ptr noundef %5) #5
  store i32 %11, ptr %7, align 4
  store i32 107, ptr %8, align 4
  %12 = load i32, ptr %7, align 4
  %13 = icmp sge i32 %12, 33900
  br i1 %13, label %14, label %15

14:                                               ; preds = %3
  store i32 32768, ptr %8, align 4
  br label %20

15:                                               ; preds = %3
  %16 = load i32, ptr %7, align 4
  %17 = icmp sge i32 %16, 1240
  br i1 %17, label %18, label %19

18:                                               ; preds = %15
  store i32 1131, ptr %8, align 4
  br label %19

19:                                               ; preds = %18, %15
  br label %20

20:                                               ; preds = %19, %14
  %21 = load i32, ptr %8, align 4
  %22 = load i32, ptr %6, align 4
  %23 = add nsw i32 %22, %21
  store i32 %23, ptr %6, align 4
  %24 = load i32, ptr %6, align 4
  %25 = icmp slt i32 %24, 0
  br i1 %25, label %30, label %26

26:                                               ; preds = %20
  %27 = load i32, ptr %6, align 4
  %28 = load i32, ptr %7, align 4
  %29 = icmp sge i32 %27, %28
  br i1 %29, label %30, label %36

30:                                               ; preds = %26, %20
  %31 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %32 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 0
  %33 = extractvalue { ptr, i64 } %31, 0
  store ptr %33, ptr %32, align 8
  %34 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 1
  %35 = extractvalue { ptr, i64 } %31, 1
  store i64 %35, ptr %34, align 8
  br label %47

36:                                               ; preds = %26
  %37 = load i32, ptr %6, align 4
  %38 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0
  %39 = load ptr, ptr %38, align 8
  %40 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1
  %41 = load i64, ptr %40, align 8
  %42 = call { ptr, i64 } @stbtt__cff_index_get(ptr %39, i64 %41, i32 noundef %37) #5
  %43 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 0
  %44 = extractvalue { ptr, i64 } %42, 0
  store ptr %44, ptr %43, align 8
  %45 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 1
  %46 = extractvalue { ptr, i64 } %42, 1
  store i64 %46, ptr %45, align 8
  br label %47

47:                                               ; preds = %36, %30
  %48 = load { ptr, i64 }, ptr %4, align 8
  ret { ptr, i64 } %48
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__csctx_close_shape(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds %struct.stbtt__csctx, ptr %3, i32 0, i32 2
  %5 = load float, ptr %4, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = getelementptr inbounds %struct.stbtt__csctx, ptr %6, i32 0, i32 4
  %8 = load float, ptr %7, align 8
  %9 = fcmp une float %5, %8
  br i1 %9, label %18, label %10

10:                                               ; preds = %1
  %11 = load ptr, ptr %2, align 8
  %12 = getelementptr inbounds %struct.stbtt__csctx, ptr %11, i32 0, i32 3
  %13 = load float, ptr %12, align 4
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds %struct.stbtt__csctx, ptr %14, i32 0, i32 5
  %16 = load float, ptr %15, align 4
  %17 = fcmp une float %13, %16
  br i1 %17, label %18, label %28

18:                                               ; preds = %10, %1
  %19 = load ptr, ptr %2, align 8
  %20 = load ptr, ptr %2, align 8
  %21 = getelementptr inbounds %struct.stbtt__csctx, ptr %20, i32 0, i32 2
  %22 = load float, ptr %21, align 8
  %23 = fptosi float %22 to i32
  %24 = load ptr, ptr %2, align 8
  %25 = getelementptr inbounds %struct.stbtt__csctx, ptr %24, i32 0, i32 3
  %26 = load float, ptr %25, align 4
  %27 = fptosi float %26 to i32
  call void @stbtt__csctx_v(ptr noundef %19, i8 noundef zeroext 2, i32 noundef %23, i32 noundef %27, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5
  br label %28

28:                                               ; preds = %18, %10
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__buf_get(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store i32 0, ptr %5, align 4
  store i32 0, ptr %6, align 4
  br label %7

7:                                                ; preds = %18, %2
  %8 = load i32, ptr %6, align 4
  %9 = load i32, ptr %4, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %21

11:                                               ; preds = %7
  %12 = load i32, ptr %5, align 4
  %13 = shl i32 %12, 8
  %14 = load ptr, ptr %3, align 8
  %15 = call zeroext i8 @stbtt__buf_get8(ptr noundef %14) #5
  %16 = zext i8 %15 to i32
  %17 = or i32 %13, %16
  store i32 %17, ptr %5, align 4
  br label %18

18:                                               ; preds = %11
  %19 = load i32, ptr %6, align 4
  %20 = add nsw i32 %19, 1
  store i32 %20, ptr %6, align 4
  br label %7, !llvm.loop !67

21:                                               ; preds = %7
  %22 = load i32, ptr %5, align 4
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__cff_int(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = call zeroext i8 @stbtt__buf_get8(ptr noundef %5) #5
  %7 = zext i8 %6 to i32
  store i32 %7, ptr %4, align 4
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %10, label %16

10:                                               ; preds = %1
  %11 = load i32, ptr %4, align 4
  %12 = icmp sle i32 %11, 246
  br i1 %12, label %13, label %16

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4
  %15 = sub nsw i32 %14, 139
  store i32 %15, ptr %2, align 4
  br label %64

16:                                               ; preds = %10, %1
  %17 = load i32, ptr %4, align 4
  %18 = icmp sge i32 %17, 247
  br i1 %18, label %19, label %31

19:                                               ; preds = %16
  %20 = load i32, ptr %4, align 4
  %21 = icmp sle i32 %20, 250
  br i1 %21, label %22, label %31

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4
  %24 = sub nsw i32 %23, 247
  %25 = mul nsw i32 %24, 256
  %26 = load ptr, ptr %3, align 8
  %27 = call zeroext i8 @stbtt__buf_get8(ptr noundef %26) #5
  %28 = zext i8 %27 to i32
  %29 = add nsw i32 %25, %28
  %30 = add nsw i32 %29, 108
  store i32 %30, ptr %2, align 4
  br label %64

31:                                               ; preds = %19, %16
  %32 = load i32, ptr %4, align 4
  %33 = icmp sge i32 %32, 251
  br i1 %33, label %34, label %47

34:                                               ; preds = %31
  %35 = load i32, ptr %4, align 4
  %36 = icmp sle i32 %35, 254
  br i1 %36, label %37, label %47

37:                                               ; preds = %34
  %38 = load i32, ptr %4, align 4
  %39 = sub nsw i32 %38, 251
  %40 = sub nsw i32 0, %39
  %41 = mul nsw i32 %40, 256
  %42 = load ptr, ptr %3, align 8
  %43 = call zeroext i8 @stbtt__buf_get8(ptr noundef %42) #5
  %44 = zext i8 %43 to i32
  %45 = sub nsw i32 %41, %44
  %46 = sub nsw i32 %45, 108
  store i32 %46, ptr %2, align 4
  br label %64

47:                                               ; preds = %34, %31
  %48 = load i32, ptr %4, align 4
  %49 = icmp eq i32 %48, 28
  br i1 %49, label %50, label %53

50:                                               ; preds = %47
  %51 = load ptr, ptr %3, align 8
  %52 = call i32 @stbtt__buf_get(ptr noundef %51, i32 noundef 2) #5
  store i32 %52, ptr %2, align 4
  br label %64

53:                                               ; preds = %47
  %54 = load i32, ptr %4, align 4
  %55 = icmp eq i32 %54, 29
  br i1 %55, label %56, label %59

56:                                               ; preds = %53
  %57 = load ptr, ptr %3, align 8
  %58 = call i32 @stbtt__buf_get(ptr noundef %57, i32 noundef 4) #5
  store i32 %58, ptr %2, align 4
  br label %64

59:                                               ; preds = %53
  br label %60

60:                                               ; preds = %59
  br label %61

61:                                               ; preds = %60
  br label %62

62:                                               ; preds = %61
  br label %63

63:                                               ; preds = %62
  store i32 0, ptr %2, align 4
  br label %64

64:                                               ; preds = %63, %56, %50, %37, %22, %13
  %65 = load i32, ptr %2, align 4
  ret i32 %65
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__buf_seek(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.stbtt__buf, ptr %6, i32 0, i32 2
  %8 = load i32, ptr %7, align 4
  %9 = icmp sgt i32 %5, %8
  br i1 %9, label %13, label %10

10:                                               ; preds = %2
  %11 = load i32, ptr %4, align 4
  %12 = icmp slt i32 %11, 0
  br i1 %12, label %13, label %17

13:                                               ; preds = %10, %2
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds %struct.stbtt__buf, ptr %14, i32 0, i32 2
  %16 = load i32, ptr %15, align 4
  br label %19

17:                                               ; preds = %10
  %18 = load i32, ptr %4, align 4
  br label %19

19:                                               ; preds = %17, %13
  %20 = phi i32 [ %16, %13 ], [ %18, %17 ]
  %21 = load ptr, ptr %3, align 8
  %22 = getelementptr inbounds %struct.stbtt__buf, ptr %21, i32 0, i32 1
  store i32 %20, ptr %22, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__buf_range(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca %struct.stbtt__buf, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %8 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %9 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 0
  %10 = extractvalue { ptr, i64 } %8, 0
  store ptr %10, ptr %9, align 8
  %11 = getelementptr inbounds { ptr, i64 }, ptr %4, i32 0, i32 1
  %12 = extractvalue { ptr, i64 } %8, 1
  store i64 %12, ptr %11, align 8
  %13 = load i32, ptr %6, align 4
  %14 = icmp slt i32 %13, 0
  br i1 %14, label %32, label %15

15:                                               ; preds = %3
  %16 = load i32, ptr %7, align 4
  %17 = icmp slt i32 %16, 0
  br i1 %17, label %32, label %18

18:                                               ; preds = %15
  %19 = load i32, ptr %6, align 4
  %20 = load ptr, ptr %5, align 8
  %21 = getelementptr inbounds %struct.stbtt__buf, ptr %20, i32 0, i32 2
  %22 = load i32, ptr %21, align 4
  %23 = icmp sgt i32 %19, %22
  br i1 %23, label %32, label %24

24:                                               ; preds = %18
  %25 = load i32, ptr %7, align 4
  %26 = load ptr, ptr %5, align 8
  %27 = getelementptr inbounds %struct.stbtt__buf, ptr %26, i32 0, i32 2
  %28 = load i32, ptr %27, align 4
  %29 = load i32, ptr %6, align 4
  %30 = sub nsw i32 %28, %29
  %31 = icmp sgt i32 %25, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %24, %18, %15, %3
  br label %43

33:                                               ; preds = %24
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds %struct.stbtt__buf, ptr %34, i32 0, i32 0
  %36 = load ptr, ptr %35, align 8
  %37 = load i32, ptr %6, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds i8, ptr %36, i64 %38
  %40 = getelementptr inbounds %struct.stbtt__buf, ptr %4, i32 0, i32 0
  store ptr %39, ptr %40, align 8
  %41 = load i32, ptr %7, align 4
  %42 = getelementptr inbounds %struct.stbtt__buf, ptr %4, i32 0, i32 2
  store i32 %41, ptr %42, align 4
  br label %43

43:                                               ; preds = %33, %32
  %44 = load { ptr, i64 }, ptr %4, align 8
  ret { ptr, i64 } %44
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__new_buf(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca %struct.stbtt__buf, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds %struct.stbtt__buf, ptr %3, i32 0, i32 0
  store ptr %6, ptr %7, align 8
  %8 = load i64, ptr %5, align 8
  %9 = trunc i64 %8 to i32
  %10 = getelementptr inbounds %struct.stbtt__buf, ptr %3, i32 0, i32 2
  store i32 %9, ptr %10, align 4
  %11 = getelementptr inbounds %struct.stbtt__buf, ptr %3, i32 0, i32 1
  store i32 0, ptr %11, align 8
  %12 = load { ptr, i64 }, ptr %3, align 8
  ret { ptr, i64 } %12
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__csctx_v(ptr noundef %0, i8 noundef zeroext %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca i8, align 1
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  store ptr %0, ptr %9, align 8
  store i8 %1, ptr %10, align 1
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store i32 %4, ptr %13, align 4
  store i32 %5, ptr %14, align 4
  store i32 %6, ptr %15, align 4
  store i32 %7, ptr %16, align 4
  %17 = load ptr, ptr %9, align 8
  %18 = getelementptr inbounds %struct.stbtt__csctx, ptr %17, i32 0, i32 0
  %19 = load i32, ptr %18, align 8
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %21, label %36

21:                                               ; preds = %8
  %22 = load ptr, ptr %9, align 8
  %23 = load i32, ptr %11, align 4
  %24 = load i32, ptr %12, align 4
  call void @stbtt__track_vertex(ptr noundef %22, i32 noundef %23, i32 noundef %24) #5
  %25 = load i8, ptr %10, align 1
  %26 = zext i8 %25 to i32
  %27 = icmp eq i32 %26, 4
  br i1 %27, label %28, label %35

28:                                               ; preds = %21
  %29 = load ptr, ptr %9, align 8
  %30 = load i32, ptr %13, align 4
  %31 = load i32, ptr %14, align 4
  call void @stbtt__track_vertex(ptr noundef %29, i32 noundef %30, i32 noundef %31) #5
  %32 = load ptr, ptr %9, align 8
  %33 = load i32, ptr %15, align 4
  %34 = load i32, ptr %16, align 4
  call void @stbtt__track_vertex(ptr noundef %32, i32 noundef %33, i32 noundef %34) #5
  br label %35

35:                                               ; preds = %28, %21
  br label %72

36:                                               ; preds = %8
  %37 = load ptr, ptr %9, align 8
  %38 = getelementptr inbounds %struct.stbtt__csctx, ptr %37, i32 0, i32 10
  %39 = load ptr, ptr %38, align 8
  %40 = load ptr, ptr %9, align 8
  %41 = getelementptr inbounds %struct.stbtt__csctx, ptr %40, i32 0, i32 11
  %42 = load i32, ptr %41, align 8
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds %struct.stbtt_vertex, ptr %39, i64 %43
  %45 = load i8, ptr %10, align 1
  %46 = load i32, ptr %11, align 4
  %47 = load i32, ptr %12, align 4
  %48 = load i32, ptr %13, align 4
  %49 = load i32, ptr %14, align 4
  call void @stbtt_setvertex(ptr noundef %44, i8 noundef zeroext %45, i32 noundef %46, i32 noundef %47, i32 noundef %48, i32 noundef %49) #5
  %50 = load i32, ptr %15, align 4
  %51 = trunc i32 %50 to i16
  %52 = load ptr, ptr %9, align 8
  %53 = getelementptr inbounds %struct.stbtt__csctx, ptr %52, i32 0, i32 10
  %54 = load ptr, ptr %53, align 8
  %55 = load ptr, ptr %9, align 8
  %56 = getelementptr inbounds %struct.stbtt__csctx, ptr %55, i32 0, i32 11
  %57 = load i32, ptr %56, align 8
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds %struct.stbtt_vertex, ptr %54, i64 %58
  %60 = getelementptr inbounds %struct.stbtt_vertex, ptr %59, i32 0, i32 4
  store i16 %51, ptr %60, align 2
  %61 = load i32, ptr %16, align 4
  %62 = trunc i32 %61 to i16
  %63 = load ptr, ptr %9, align 8
  %64 = getelementptr inbounds %struct.stbtt__csctx, ptr %63, i32 0, i32 10
  %65 = load ptr, ptr %64, align 8
  %66 = load ptr, ptr %9, align 8
  %67 = getelementptr inbounds %struct.stbtt__csctx, ptr %66, i32 0, i32 11
  %68 = load i32, ptr %67, align 8
  %69 = sext i32 %68 to i64
  %70 = getelementptr inbounds %struct.stbtt_vertex, ptr %65, i64 %69
  %71 = getelementptr inbounds %struct.stbtt_vertex, ptr %70, i32 0, i32 5
  store i16 %62, ptr %71, align 2
  br label %72

72:                                               ; preds = %36, %35
  %73 = load ptr, ptr %9, align 8
  %74 = getelementptr inbounds %struct.stbtt__csctx, ptr %73, i32 0, i32 11
  %75 = load i32, ptr %74, align 8
  %76 = add nsw i32 %75, 1
  store i32 %76, ptr %74, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__track_vertex(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %5, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds %struct.stbtt__csctx, ptr %8, i32 0, i32 7
  %10 = load i32, ptr %9, align 4
  %11 = icmp sgt i32 %7, %10
  br i1 %11, label %17, label %12

12:                                               ; preds = %3
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stbtt__csctx, ptr %13, i32 0, i32 1
  %15 = load i32, ptr %14, align 4
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %12, %3
  %18 = load i32, ptr %5, align 4
  %19 = load ptr, ptr %4, align 8
  %20 = getelementptr inbounds %struct.stbtt__csctx, ptr %19, i32 0, i32 7
  store i32 %18, ptr %20, align 4
  br label %21

21:                                               ; preds = %17, %12
  %22 = load i32, ptr %6, align 4
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds %struct.stbtt__csctx, ptr %23, i32 0, i32 9
  %25 = load i32, ptr %24, align 4
  %26 = icmp sgt i32 %22, %25
  br i1 %26, label %32, label %27

27:                                               ; preds = %21
  %28 = load ptr, ptr %4, align 8
  %29 = getelementptr inbounds %struct.stbtt__csctx, ptr %28, i32 0, i32 1
  %30 = load i32, ptr %29, align 4
  %31 = icmp ne i32 %30, 0
  br i1 %31, label %36, label %32

32:                                               ; preds = %27, %21
  %33 = load i32, ptr %6, align 4
  %34 = load ptr, ptr %4, align 8
  %35 = getelementptr inbounds %struct.stbtt__csctx, ptr %34, i32 0, i32 9
  store i32 %33, ptr %35, align 4
  br label %36

36:                                               ; preds = %32, %27
  %37 = load i32, ptr %5, align 4
  %38 = load ptr, ptr %4, align 8
  %39 = getelementptr inbounds %struct.stbtt__csctx, ptr %38, i32 0, i32 6
  %40 = load i32, ptr %39, align 8
  %41 = icmp slt i32 %37, %40
  br i1 %41, label %47, label %42

42:                                               ; preds = %36
  %43 = load ptr, ptr %4, align 8
  %44 = getelementptr inbounds %struct.stbtt__csctx, ptr %43, i32 0, i32 1
  %45 = load i32, ptr %44, align 4
  %46 = icmp ne i32 %45, 0
  br i1 %46, label %51, label %47

47:                                               ; preds = %42, %36
  %48 = load i32, ptr %5, align 4
  %49 = load ptr, ptr %4, align 8
  %50 = getelementptr inbounds %struct.stbtt__csctx, ptr %49, i32 0, i32 6
  store i32 %48, ptr %50, align 8
  br label %51

51:                                               ; preds = %47, %42
  %52 = load i32, ptr %6, align 4
  %53 = load ptr, ptr %4, align 8
  %54 = getelementptr inbounds %struct.stbtt__csctx, ptr %53, i32 0, i32 8
  %55 = load i32, ptr %54, align 8
  %56 = icmp slt i32 %52, %55
  br i1 %56, label %62, label %57

57:                                               ; preds = %51
  %58 = load ptr, ptr %4, align 8
  %59 = getelementptr inbounds %struct.stbtt__csctx, ptr %58, i32 0, i32 1
  %60 = load i32, ptr %59, align 4
  %61 = icmp ne i32 %60, 0
  br i1 %61, label %66, label %62

62:                                               ; preds = %57, %51
  %63 = load i32, ptr %6, align 4
  %64 = load ptr, ptr %4, align 8
  %65 = getelementptr inbounds %struct.stbtt__csctx, ptr %64, i32 0, i32 8
  store i32 %63, ptr %65, align 8
  br label %66

66:                                               ; preds = %62, %57
  %67 = load ptr, ptr %4, align 8
  %68 = getelementptr inbounds %struct.stbtt__csctx, ptr %67, i32 0, i32 1
  store i32 1, ptr %68, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt_setvertex(ptr noundef %0, i8 noundef zeroext %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %7, align 8
  store i8 %1, ptr %8, align 1
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store i32 %5, ptr %12, align 4
  %13 = load i8, ptr %8, align 1
  %14 = load ptr, ptr %7, align 8
  %15 = getelementptr inbounds %struct.stbtt_vertex, ptr %14, i32 0, i32 6
  store i8 %13, ptr %15, align 2
  %16 = load i32, ptr %9, align 4
  %17 = trunc i32 %16 to i16
  %18 = load ptr, ptr %7, align 8
  %19 = getelementptr inbounds %struct.stbtt_vertex, ptr %18, i32 0, i32 0
  store i16 %17, ptr %19, align 2
  %20 = load i32, ptr %10, align 4
  %21 = trunc i32 %20 to i16
  %22 = load ptr, ptr %7, align 8
  %23 = getelementptr inbounds %struct.stbtt_vertex, ptr %22, i32 0, i32 1
  store i16 %21, ptr %23, align 2
  %24 = load i32, ptr %11, align 4
  %25 = trunc i32 %24 to i16
  %26 = load ptr, ptr %7, align 8
  %27 = getelementptr inbounds %struct.stbtt_vertex, ptr %26, i32 0, i32 2
  store i16 %25, ptr %27, align 2
  %28 = load i32, ptr %12, align 4
  %29 = trunc i32 %28 to i16
  %30 = load ptr, ptr %7, align 8
  %31 = getelementptr inbounds %struct.stbtt_vertex, ptr %30, i32 0, i32 3
  store i16 %29, ptr %31, align 2
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__get_subrs(ptr %0, i64 %1, ptr %2, i64 %3) #0 {
  %5 = alloca %struct.stbtt__buf, align 8
  %6 = alloca %struct.stbtt__buf, align 8
  %7 = alloca %struct.stbtt__buf, align 8
  %8 = alloca i32, align 4
  %9 = alloca [2 x i32], align 4
  %10 = alloca %struct.stbtt__buf, align 8
  %11 = alloca %struct.stbtt__buf, align 8
  %12 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 0
  store ptr %0, ptr %12, align 8
  %13 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 1
  store i64 %1, ptr %13, align 8
  %14 = getelementptr inbounds { ptr, i64 }, ptr %7, i32 0, i32 0
  store ptr %2, ptr %14, align 8
  %15 = getelementptr inbounds { ptr, i64 }, ptr %7, i32 0, i32 1
  store i64 %3, ptr %15, align 8
  store i32 0, ptr %8, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %9, i8 0, i64 8, i1 false)
  %16 = getelementptr inbounds [2 x i32], ptr %9, i64 0, i64 0
  call void @stbtt__dict_get_ints(ptr noundef %7, i32 noundef 18, i32 noundef 2, ptr noundef %16) #5
  %17 = getelementptr inbounds [2 x i32], ptr %9, i64 0, i64 1
  %18 = load i32, ptr %17, align 4
  %19 = icmp ne i32 %18, 0
  br i1 %19, label %20, label %24

20:                                               ; preds = %4
  %21 = getelementptr inbounds [2 x i32], ptr %9, i64 0, i64 0
  %22 = load i32, ptr %21, align 4
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %30, label %24

24:                                               ; preds = %20, %4
  %25 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %26 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0
  %27 = extractvalue { ptr, i64 } %25, 0
  store ptr %27, ptr %26, align 8
  %28 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1
  %29 = extractvalue { ptr, i64 } %25, 1
  store i64 %29, ptr %28, align 8
  br label %58

30:                                               ; preds = %20
  %31 = getelementptr inbounds [2 x i32], ptr %9, i64 0, i64 1
  %32 = load i32, ptr %31, align 4
  %33 = getelementptr inbounds [2 x i32], ptr %9, i64 0, i64 0
  %34 = load i32, ptr %33, align 4
  %35 = call { ptr, i64 } @stbtt__buf_range(ptr noundef %6, i32 noundef %32, i32 noundef %34) #5
  %36 = getelementptr inbounds { ptr, i64 }, ptr %11, i32 0, i32 0
  %37 = extractvalue { ptr, i64 } %35, 0
  store ptr %37, ptr %36, align 8
  %38 = getelementptr inbounds { ptr, i64 }, ptr %11, i32 0, i32 1
  %39 = extractvalue { ptr, i64 } %35, 1
  store i64 %39, ptr %38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 %11, i64 16, i1 false)
  call void @stbtt__dict_get_ints(ptr noundef %10, i32 noundef 19, i32 noundef 1, ptr noundef %8) #5
  %40 = load i32, ptr %8, align 4
  %41 = icmp ne i32 %40, 0
  br i1 %41, label %48, label %42

42:                                               ; preds = %30
  %43 = call { ptr, i64 } @stbtt__new_buf(ptr noundef null, i64 noundef 0) #5
  %44 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0
  %45 = extractvalue { ptr, i64 } %43, 0
  store ptr %45, ptr %44, align 8
  %46 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1
  %47 = extractvalue { ptr, i64 } %43, 1
  store i64 %47, ptr %46, align 8
  br label %58

48:                                               ; preds = %30
  %49 = getelementptr inbounds [2 x i32], ptr %9, i64 0, i64 1
  %50 = load i32, ptr %49, align 4
  %51 = load i32, ptr %8, align 4
  %52 = add i32 %50, %51
  call void @stbtt__buf_seek(ptr noundef %6, i32 noundef %52) #5
  %53 = call { ptr, i64 } @stbtt__cff_get_index(ptr noundef %6) #5
  %54 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0
  %55 = extractvalue { ptr, i64 } %53, 0
  store ptr %55, ptr %54, align 8
  %56 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1
  %57 = extractvalue { ptr, i64 } %53, 1
  store i64 %57, ptr %56, align 8
  br label %58

58:                                               ; preds = %48, %42, %24
  %59 = load { ptr, i64 }, ptr %5, align 8
  ret { ptr, i64 } %59
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__dict_get_ints(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca %struct.stbtt__buf, align 8
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store ptr %3, ptr %8, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = load i32, ptr %6, align 4
  %13 = call { ptr, i64 } @stbtt__dict_get(ptr noundef %11, i32 noundef %12) #5
  %14 = getelementptr inbounds { ptr, i64 }, ptr %10, i32 0, i32 0
  %15 = extractvalue { ptr, i64 } %13, 0
  store ptr %15, ptr %14, align 8
  %16 = getelementptr inbounds { ptr, i64 }, ptr %10, i32 0, i32 1
  %17 = extractvalue { ptr, i64 } %13, 1
  store i64 %17, ptr %16, align 8
  store i32 0, ptr %9, align 4
  br label %18

18:                                               ; preds = %36, %4
  %19 = load i32, ptr %9, align 4
  %20 = load i32, ptr %7, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %22, label %28

22:                                               ; preds = %18
  %23 = getelementptr inbounds %struct.stbtt__buf, ptr %10, i32 0, i32 1
  %24 = load i32, ptr %23, align 8
  %25 = getelementptr inbounds %struct.stbtt__buf, ptr %10, i32 0, i32 2
  %26 = load i32, ptr %25, align 4
  %27 = icmp slt i32 %24, %26
  br label %28

28:                                               ; preds = %22, %18
  %29 = phi i1 [ false, %18 ], [ %27, %22 ]
  br i1 %29, label %30, label %39

30:                                               ; preds = %28
  %31 = call i32 @stbtt__cff_int(ptr noundef %10) #5
  %32 = load ptr, ptr %8, align 8
  %33 = load i32, ptr %9, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds i32, ptr %32, i64 %34
  store i32 %31, ptr %35, align 4
  br label %36

36:                                               ; preds = %30
  %37 = load i32, ptr %9, align 4
  %38 = add nsw i32 %37, 1
  store i32 %38, ptr %9, align 4
  br label %18, !llvm.loop !68

39:                                               ; preds = %28
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__cff_get_index(ptr noundef %0) #0 {
  %2 = alloca %struct.stbtt__buf, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = getelementptr inbounds %struct.stbtt__buf, ptr %7, i32 0, i32 1
  %9 = load i32, ptr %8, align 8
  store i32 %9, ptr %5, align 4
  %10 = load ptr, ptr %3, align 8
  %11 = call i32 @stbtt__buf_get(ptr noundef %10, i32 noundef 2) #5
  store i32 %11, ptr %4, align 4
  %12 = load i32, ptr %4, align 4
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %14, label %27

14:                                               ; preds = %1
  %15 = load ptr, ptr %3, align 8
  %16 = call zeroext i8 @stbtt__buf_get8(ptr noundef %15) #5
  %17 = zext i8 %16 to i32
  store i32 %17, ptr %6, align 4
  %18 = load ptr, ptr %3, align 8
  %19 = load i32, ptr %6, align 4
  %20 = load i32, ptr %4, align 4
  %21 = mul nsw i32 %19, %20
  call void @stbtt__buf_skip(ptr noundef %18, i32 noundef %21) #5
  %22 = load ptr, ptr %3, align 8
  %23 = load ptr, ptr %3, align 8
  %24 = load i32, ptr %6, align 4
  %25 = call i32 @stbtt__buf_get(ptr noundef %23, i32 noundef %24) #5
  %26 = sub i32 %25, 1
  call void @stbtt__buf_skip(ptr noundef %22, i32 noundef %26) #5
  br label %27

27:                                               ; preds = %14, %1
  %28 = load ptr, ptr %3, align 8
  %29 = load i32, ptr %5, align 4
  %30 = load ptr, ptr %3, align 8
  %31 = getelementptr inbounds %struct.stbtt__buf, ptr %30, i32 0, i32 1
  %32 = load i32, ptr %31, align 8
  %33 = load i32, ptr %5, align 4
  %34 = sub nsw i32 %32, %33
  %35 = call { ptr, i64 } @stbtt__buf_range(ptr noundef %28, i32 noundef %29, i32 noundef %34) #5
  %36 = getelementptr inbounds { ptr, i64 }, ptr %2, i32 0, i32 0
  %37 = extractvalue { ptr, i64 } %35, 0
  store ptr %37, ptr %36, align 8
  %38 = getelementptr inbounds { ptr, i64 }, ptr %2, i32 0, i32 1
  %39 = extractvalue { ptr, i64 } %35, 1
  store i64 %39, ptr %38, align 8
  %40 = load { ptr, i64 }, ptr %2, align 8
  ret { ptr, i64 } %40
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { ptr, i64 } @stbtt__dict_get(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca %struct.stbtt__buf, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %9 = load ptr, ptr %4, align 8
  call void @stbtt__buf_seek(ptr noundef %9, i32 noundef 0) #5
  br label %10

10:                                               ; preds = %58, %2
  %11 = load ptr, ptr %4, align 8
  %12 = getelementptr inbounds %struct.stbtt__buf, ptr %11, i32 0, i32 1
  %13 = load i32, ptr %12, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds %struct.stbtt__buf, ptr %14, i32 0, i32 2
  %16 = load i32, ptr %15, align 4
  %17 = icmp slt i32 %13, %16
  br i1 %17, label %18, label %59

18:                                               ; preds = %10
  %19 = load ptr, ptr %4, align 8
  %20 = getelementptr inbounds %struct.stbtt__buf, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 8
  store i32 %21, ptr %6, align 4
  br label %22

22:                                               ; preds = %27, %18
  %23 = load ptr, ptr %4, align 8
  %24 = call zeroext i8 @stbtt__buf_peek8(ptr noundef %23) #5
  %25 = zext i8 %24 to i32
  %26 = icmp sge i32 %25, 28
  br i1 %26, label %27, label %29

27:                                               ; preds = %22
  %28 = load ptr, ptr %4, align 8
  call void @stbtt__cff_skip_operand(ptr noundef %28) #5
  br label %22, !llvm.loop !69

29:                                               ; preds = %22
  %30 = load ptr, ptr %4, align 8
  %31 = getelementptr inbounds %struct.stbtt__buf, ptr %30, i32 0, i32 1
  %32 = load i32, ptr %31, align 8
  store i32 %32, ptr %7, align 4
  %33 = load ptr, ptr %4, align 8
  %34 = call zeroext i8 @stbtt__buf_get8(ptr noundef %33) #5
  %35 = zext i8 %34 to i32
  store i32 %35, ptr %8, align 4
  %36 = load i32, ptr %8, align 4
  %37 = icmp eq i32 %36, 12
  br i1 %37, label %38, label %43

38:                                               ; preds = %29
  %39 = load ptr, ptr %4, align 8
  %40 = call zeroext i8 @stbtt__buf_get8(ptr noundef %39) #5
  %41 = zext i8 %40 to i32
  %42 = or i32 %41, 256
  store i32 %42, ptr %8, align 4
  br label %43

43:                                               ; preds = %38, %29
  %44 = load i32, ptr %8, align 4
  %45 = load i32, ptr %5, align 4
  %46 = icmp eq i32 %44, %45
  br i1 %46, label %47, label %58

47:                                               ; preds = %43
  %48 = load ptr, ptr %4, align 8
  %49 = load i32, ptr %6, align 4
  %50 = load i32, ptr %7, align 4
  %51 = load i32, ptr %6, align 4
  %52 = sub nsw i32 %50, %51
  %53 = call { ptr, i64 } @stbtt__buf_range(ptr noundef %48, i32 noundef %49, i32 noundef %52) #5
  %54 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 0
  %55 = extractvalue { ptr, i64 } %53, 0
  store ptr %55, ptr %54, align 8
  %56 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 1
  %57 = extractvalue { ptr, i64 } %53, 1
  store i64 %57, ptr %56, align 8
  br label %66

58:                                               ; preds = %43
  br label %10, !llvm.loop !70

59:                                               ; preds = %10
  %60 = load ptr, ptr %4, align 8
  %61 = call { ptr, i64 } @stbtt__buf_range(ptr noundef %60, i32 noundef 0, i32 noundef 0) #5
  %62 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 0
  %63 = extractvalue { ptr, i64 } %61, 0
  store ptr %63, ptr %62, align 8
  %64 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 1
  %65 = extractvalue { ptr, i64 } %61, 1
  store i64 %65, ptr %64, align 8
  br label %66

66:                                               ; preds = %59, %47
  %67 = load { ptr, i64 }, ptr %3, align 8
  ret { ptr, i64 } %67
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @stbtt__buf_peek8(ptr noundef %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds %struct.stbtt__buf, ptr %4, i32 0, i32 1
  %6 = load i32, ptr %5, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = getelementptr inbounds %struct.stbtt__buf, ptr %7, i32 0, i32 2
  %9 = load i32, ptr %8, align 4
  %10 = icmp sge i32 %6, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %1
  store i8 0, ptr %2, align 1
  br label %22

12:                                               ; preds = %1
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds %struct.stbtt__buf, ptr %13, i32 0, i32 0
  %15 = load ptr, ptr %14, align 8
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds %struct.stbtt__buf, ptr %16, i32 0, i32 1
  %18 = load i32, ptr %17, align 8
  %19 = sext i32 %18 to i64
  %20 = getelementptr inbounds i8, ptr %15, i64 %19
  %21 = load i8, ptr %20, align 1
  store i8 %21, ptr %2, align 1
  br label %22

22:                                               ; preds = %12, %11
  %23 = load i8, ptr %2, align 1
  ret i8 %23
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__cff_skip_operand(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = call zeroext i8 @stbtt__buf_peek8(ptr noundef %5) #5
  %7 = zext i8 %6 to i32
  store i32 %7, ptr %4, align 4
  %8 = load i32, ptr %4, align 4
  %9 = icmp eq i32 %8, 30
  br i1 %9, label %10, label %34

10:                                               ; preds = %1
  %11 = load ptr, ptr %2, align 8
  call void @stbtt__buf_skip(ptr noundef %11, i32 noundef 1) #5
  br label %12

12:                                               ; preds = %32, %10
  %13 = load ptr, ptr %2, align 8
  %14 = getelementptr inbounds %struct.stbtt__buf, ptr %13, i32 0, i32 1
  %15 = load i32, ptr %14, align 8
  %16 = load ptr, ptr %2, align 8
  %17 = getelementptr inbounds %struct.stbtt__buf, ptr %16, i32 0, i32 2
  %18 = load i32, ptr %17, align 4
  %19 = icmp slt i32 %15, %18
  br i1 %19, label %20, label %33

20:                                               ; preds = %12
  %21 = load ptr, ptr %2, align 8
  %22 = call zeroext i8 @stbtt__buf_get8(ptr noundef %21) #5
  %23 = zext i8 %22 to i32
  store i32 %23, ptr %3, align 4
  %24 = load i32, ptr %3, align 4
  %25 = and i32 %24, 15
  %26 = icmp eq i32 %25, 15
  br i1 %26, label %31, label %27

27:                                               ; preds = %20
  %28 = load i32, ptr %3, align 4
  %29 = ashr i32 %28, 4
  %30 = icmp eq i32 %29, 15
  br i1 %30, label %31, label %32

31:                                               ; preds = %27, %20
  br label %33

32:                                               ; preds = %27
  br label %12, !llvm.loop !71

33:                                               ; preds = %31, %12
  br label %37

34:                                               ; preds = %1
  %35 = load ptr, ptr %2, align 8
  %36 = call i32 @stbtt__cff_int(ptr noundef %35) #5
  br label %37

37:                                               ; preds = %34, %33
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__cff_index_count(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @stbtt__buf_seek(ptr noundef %3, i32 noundef 0) #5
  %4 = load ptr, ptr %2, align 8
  %5 = call i32 @stbtt__buf_get(ptr noundef %4, i32 noundef 2) #5
  ret i32 %5
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__close_shape(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9) #0 {
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  store ptr %0, ptr %11, align 8
  store i32 %1, ptr %12, align 4
  store i32 %2, ptr %13, align 4
  store i32 %3, ptr %14, align 4
  store i32 %4, ptr %15, align 4
  store i32 %5, ptr %16, align 4
  store i32 %6, ptr %17, align 4
  store i32 %7, ptr %18, align 4
  store i32 %8, ptr %19, align 4
  store i32 %9, ptr %20, align 4
  %21 = load i32, ptr %14, align 4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %23, label %52

23:                                               ; preds = %10
  %24 = load i32, ptr %13, align 4
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %26, label %42

26:                                               ; preds = %23
  %27 = load ptr, ptr %11, align 8
  %28 = load i32, ptr %12, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, ptr %12, align 4
  %30 = sext i32 %28 to i64
  %31 = getelementptr inbounds %struct.stbtt_vertex, ptr %27, i64 %30
  %32 = load i32, ptr %19, align 4
  %33 = load i32, ptr %17, align 4
  %34 = add nsw i32 %32, %33
  %35 = ashr i32 %34, 1
  %36 = load i32, ptr %20, align 4
  %37 = load i32, ptr %18, align 4
  %38 = add nsw i32 %36, %37
  %39 = ashr i32 %38, 1
  %40 = load i32, ptr %19, align 4
  %41 = load i32, ptr %20, align 4
  call void @stbtt_setvertex(ptr noundef %31, i8 noundef zeroext 3, i32 noundef %35, i32 noundef %39, i32 noundef %40, i32 noundef %41) #5
  br label %42

42:                                               ; preds = %26, %23
  %43 = load ptr, ptr %11, align 8
  %44 = load i32, ptr %12, align 4
  %45 = add nsw i32 %44, 1
  store i32 %45, ptr %12, align 4
  %46 = sext i32 %44 to i64
  %47 = getelementptr inbounds %struct.stbtt_vertex, ptr %43, i64 %46
  %48 = load i32, ptr %15, align 4
  %49 = load i32, ptr %16, align 4
  %50 = load i32, ptr %17, align 4
  %51 = load i32, ptr %18, align 4
  call void @stbtt_setvertex(ptr noundef %47, i8 noundef zeroext 3, i32 noundef %48, i32 noundef %49, i32 noundef %50, i32 noundef %51) #5
  br label %74

52:                                               ; preds = %10
  %53 = load i32, ptr %13, align 4
  %54 = icmp ne i32 %53, 0
  br i1 %54, label %55, label %65

55:                                               ; preds = %52
  %56 = load ptr, ptr %11, align 8
  %57 = load i32, ptr %12, align 4
  %58 = add nsw i32 %57, 1
  store i32 %58, ptr %12, align 4
  %59 = sext i32 %57 to i64
  %60 = getelementptr inbounds %struct.stbtt_vertex, ptr %56, i64 %59
  %61 = load i32, ptr %15, align 4
  %62 = load i32, ptr %16, align 4
  %63 = load i32, ptr %19, align 4
  %64 = load i32, ptr %20, align 4
  call void @stbtt_setvertex(ptr noundef %60, i8 noundef zeroext 3, i32 noundef %61, i32 noundef %62, i32 noundef %63, i32 noundef %64) #5
  br label %73

65:                                               ; preds = %52
  %66 = load ptr, ptr %11, align 8
  %67 = load i32, ptr %12, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %12, align 4
  %69 = sext i32 %67 to i64
  %70 = getelementptr inbounds %struct.stbtt_vertex, ptr %66, i64 %69
  %71 = load i32, ptr %15, align 4
  %72 = load i32, ptr %16, align 4
  call void @stbtt_setvertex(ptr noundef %70, i8 noundef zeroext 2, i32 noundef %71, i32 noundef %72, i32 noundef 0, i32 noundef 0) #5
  br label %73

73:                                               ; preds = %65, %55
  br label %74

74:                                               ; preds = %73, %42
  %75 = load i32, ptr %12, align 4
  ret i32 %75
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetCoverageIndex(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i16, align 2
  %7 = alloca i16, align 2
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i16, align 2
  %15 = alloca i16, align 2
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca ptr, align 8
  %24 = alloca i16, align 2
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %25 = load ptr, ptr %4, align 8
  %26 = call zeroext i16 @ttUSHORT(ptr noundef %25) #5
  store i16 %26, ptr %6, align 2
  %27 = load i16, ptr %6, align 2
  %28 = zext i16 %27 to i32
  switch i32 %28, label %131 [
    i32 1, label %29
    i32 2, label %74
  ]

29:                                               ; preds = %2
  %30 = load ptr, ptr %4, align 8
  %31 = getelementptr inbounds i8, ptr %30, i64 2
  %32 = call zeroext i16 @ttUSHORT(ptr noundef %31) #5
  store i16 %32, ptr %7, align 2
  store i32 0, ptr %8, align 4
  %33 = load i16, ptr %7, align 2
  %34 = zext i16 %33 to i32
  %35 = sub nsw i32 %34, 1
  store i32 %35, ptr %9, align 4
  %36 = load i32, ptr %5, align 4
  store i32 %36, ptr %12, align 4
  br label %37

37:                                               ; preds = %72, %29
  %38 = load i32, ptr %8, align 4
  %39 = load i32, ptr %9, align 4
  %40 = icmp sle i32 %38, %39
  br i1 %40, label %41, label %73

41:                                               ; preds = %37
  %42 = load ptr, ptr %4, align 8
  %43 = getelementptr inbounds i8, ptr %42, i64 4
  store ptr %43, ptr %13, align 8
  %44 = load i32, ptr %8, align 4
  %45 = load i32, ptr %9, align 4
  %46 = add nsw i32 %44, %45
  %47 = ashr i32 %46, 1
  store i32 %47, ptr %10, align 4
  %48 = load ptr, ptr %13, align 8
  %49 = load i32, ptr %10, align 4
  %50 = mul nsw i32 2, %49
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i8, ptr %48, i64 %51
  %53 = call zeroext i16 @ttUSHORT(ptr noundef %52) #5
  store i16 %53, ptr %14, align 2
  %54 = load i16, ptr %14, align 2
  %55 = zext i16 %54 to i32
  store i32 %55, ptr %11, align 4
  %56 = load i32, ptr %12, align 4
  %57 = load i32, ptr %11, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %62

59:                                               ; preds = %41
  %60 = load i32, ptr %10, align 4
  %61 = sub nsw i32 %60, 1
  store i32 %61, ptr %9, align 4
  br label %72

62:                                               ; preds = %41
  %63 = load i32, ptr %12, align 4
  %64 = load i32, ptr %11, align 4
  %65 = icmp sgt i32 %63, %64
  br i1 %65, label %66, label %69

66:                                               ; preds = %62
  %67 = load i32, ptr %10, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %8, align 4
  br label %71

69:                                               ; preds = %62
  %70 = load i32, ptr %10, align 4
  store i32 %70, ptr %3, align 4
  br label %133

71:                                               ; preds = %66
  br label %72

72:                                               ; preds = %71, %59
  br label %37, !llvm.loop !72

73:                                               ; preds = %37
  br label %132

74:                                               ; preds = %2
  %75 = load ptr, ptr %4, align 8
  %76 = getelementptr inbounds i8, ptr %75, i64 2
  %77 = call zeroext i16 @ttUSHORT(ptr noundef %76) #5
  store i16 %77, ptr %15, align 2
  %78 = load ptr, ptr %4, align 8
  %79 = getelementptr inbounds i8, ptr %78, i64 4
  store ptr %79, ptr %16, align 8
  store i32 0, ptr %17, align 4
  %80 = load i16, ptr %15, align 2
  %81 = zext i16 %80 to i32
  %82 = sub nsw i32 %81, 1
  store i32 %82, ptr %18, align 4
  %83 = load i32, ptr %5, align 4
  store i32 %83, ptr %22, align 4
  br label %84

84:                                               ; preds = %129, %74
  %85 = load i32, ptr %17, align 4
  %86 = load i32, ptr %18, align 4
  %87 = icmp sle i32 %85, %86
  br i1 %87, label %88, label %130

88:                                               ; preds = %84
  %89 = load i32, ptr %17, align 4
  %90 = load i32, ptr %18, align 4
  %91 = add nsw i32 %89, %90
  %92 = ashr i32 %91, 1
  store i32 %92, ptr %19, align 4
  %93 = load ptr, ptr %16, align 8
  %94 = load i32, ptr %19, align 4
  %95 = mul nsw i32 6, %94
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds i8, ptr %93, i64 %96
  store ptr %97, ptr %23, align 8
  %98 = load ptr, ptr %23, align 8
  %99 = call zeroext i16 @ttUSHORT(ptr noundef %98) #5
  %100 = zext i16 %99 to i32
  store i32 %100, ptr %20, align 4
  %101 = load ptr, ptr %23, align 8
  %102 = getelementptr inbounds i8, ptr %101, i64 2
  %103 = call zeroext i16 @ttUSHORT(ptr noundef %102) #5
  %104 = zext i16 %103 to i32
  store i32 %104, ptr %21, align 4
  %105 = load i32, ptr %22, align 4
  %106 = load i32, ptr %20, align 4
  %107 = icmp slt i32 %105, %106
  br i1 %107, label %108, label %111

108:                                              ; preds = %88
  %109 = load i32, ptr %19, align 4
  %110 = sub nsw i32 %109, 1
  store i32 %110, ptr %18, align 4
  br label %129

111:                                              ; preds = %88
  %112 = load i32, ptr %22, align 4
  %113 = load i32, ptr %21, align 4
  %114 = icmp sgt i32 %112, %113
  br i1 %114, label %115, label %118

115:                                              ; preds = %111
  %116 = load i32, ptr %19, align 4
  %117 = add nsw i32 %116, 1
  store i32 %117, ptr %17, align 4
  br label %128

118:                                              ; preds = %111
  %119 = load ptr, ptr %23, align 8
  %120 = getelementptr inbounds i8, ptr %119, i64 4
  %121 = call zeroext i16 @ttUSHORT(ptr noundef %120) #5
  store i16 %121, ptr %24, align 2
  %122 = load i16, ptr %24, align 2
  %123 = zext i16 %122 to i32
  %124 = load i32, ptr %5, align 4
  %125 = add nsw i32 %123, %124
  %126 = load i32, ptr %20, align 4
  %127 = sub nsw i32 %125, %126
  store i32 %127, ptr %3, align 4
  br label %133

128:                                              ; preds = %115
  br label %129

129:                                              ; preds = %128, %108
  br label %84, !llvm.loop !73

130:                                              ; preds = %84
  br label %132

131:                                              ; preds = %2
  store i32 -1, ptr %3, align 4
  br label %133

132:                                              ; preds = %130, %73
  store i32 -1, ptr %3, align 4
  br label %133

133:                                              ; preds = %132, %131, %118, %69
  %134 = load i32, ptr %3, align 4
  ret i32 %134
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__GetGlyphClass(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i16, align 2
  %7 = alloca i16, align 2
  %8 = alloca i16, align 2
  %9 = alloca ptr, align 8
  %10 = alloca i16, align 2
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %19 = load ptr, ptr %4, align 8
  %20 = call zeroext i16 @ttUSHORT(ptr noundef %19) #5
  store i16 %20, ptr %6, align 2
  %21 = load i16, ptr %6, align 2
  %22 = zext i16 %21 to i32
  switch i32 %22, label %108 [
    i32 1, label %23
    i32 2, label %56
  ]

23:                                               ; preds = %2
  %24 = load ptr, ptr %4, align 8
  %25 = getelementptr inbounds i8, ptr %24, i64 2
  %26 = call zeroext i16 @ttUSHORT(ptr noundef %25) #5
  store i16 %26, ptr %7, align 2
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds i8, ptr %27, i64 4
  %29 = call zeroext i16 @ttUSHORT(ptr noundef %28) #5
  store i16 %29, ptr %8, align 2
  %30 = load ptr, ptr %4, align 8
  %31 = getelementptr inbounds i8, ptr %30, i64 6
  store ptr %31, ptr %9, align 8
  %32 = load i32, ptr %5, align 4
  %33 = load i16, ptr %7, align 2
  %34 = zext i16 %33 to i32
  %35 = icmp sge i32 %32, %34
  br i1 %35, label %36, label %55

36:                                               ; preds = %23
  %37 = load i32, ptr %5, align 4
  %38 = load i16, ptr %7, align 2
  %39 = zext i16 %38 to i32
  %40 = load i16, ptr %8, align 2
  %41 = zext i16 %40 to i32
  %42 = add nsw i32 %39, %41
  %43 = icmp slt i32 %37, %42
  br i1 %43, label %44, label %55

44:                                               ; preds = %36
  %45 = load ptr, ptr %9, align 8
  %46 = load i32, ptr %5, align 4
  %47 = load i16, ptr %7, align 2
  %48 = zext i16 %47 to i32
  %49 = sub nsw i32 %46, %48
  %50 = mul nsw i32 2, %49
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i8, ptr %45, i64 %51
  %53 = call zeroext i16 @ttUSHORT(ptr noundef %52) #5
  %54 = zext i16 %53 to i32
  store i32 %54, ptr %3, align 4
  br label %110

55:                                               ; preds = %36, %23
  br label %109

56:                                               ; preds = %2
  %57 = load ptr, ptr %4, align 8
  %58 = getelementptr inbounds i8, ptr %57, i64 2
  %59 = call zeroext i16 @ttUSHORT(ptr noundef %58) #5
  store i16 %59, ptr %10, align 2
  %60 = load ptr, ptr %4, align 8
  %61 = getelementptr inbounds i8, ptr %60, i64 4
  store ptr %61, ptr %11, align 8
  store i32 0, ptr %12, align 4
  %62 = load i16, ptr %10, align 2
  %63 = zext i16 %62 to i32
  %64 = sub nsw i32 %63, 1
  store i32 %64, ptr %13, align 4
  %65 = load i32, ptr %5, align 4
  store i32 %65, ptr %17, align 4
  br label %66

66:                                               ; preds = %106, %56
  %67 = load i32, ptr %12, align 4
  %68 = load i32, ptr %13, align 4
  %69 = icmp sle i32 %67, %68
  br i1 %69, label %70, label %107

70:                                               ; preds = %66
  %71 = load i32, ptr %12, align 4
  %72 = load i32, ptr %13, align 4
  %73 = add nsw i32 %71, %72
  %74 = ashr i32 %73, 1
  store i32 %74, ptr %14, align 4
  %75 = load ptr, ptr %11, align 8
  %76 = load i32, ptr %14, align 4
  %77 = mul nsw i32 6, %76
  %78 = sext i32 %77 to i64
  %79 = getelementptr inbounds i8, ptr %75, i64 %78
  store ptr %79, ptr %18, align 8
  %80 = load ptr, ptr %18, align 8
  %81 = call zeroext i16 @ttUSHORT(ptr noundef %80) #5
  %82 = zext i16 %81 to i32
  store i32 %82, ptr %15, align 4
  %83 = load ptr, ptr %18, align 8
  %84 = getelementptr inbounds i8, ptr %83, i64 2
  %85 = call zeroext i16 @ttUSHORT(ptr noundef %84) #5
  %86 = zext i16 %85 to i32
  store i32 %86, ptr %16, align 4
  %87 = load i32, ptr %17, align 4
  %88 = load i32, ptr %15, align 4
  %89 = icmp slt i32 %87, %88
  br i1 %89, label %90, label %93

90:                                               ; preds = %70
  %91 = load i32, ptr %14, align 4
  %92 = sub nsw i32 %91, 1
  store i32 %92, ptr %13, align 4
  br label %106

93:                                               ; preds = %70
  %94 = load i32, ptr %17, align 4
  %95 = load i32, ptr %16, align 4
  %96 = icmp sgt i32 %94, %95
  br i1 %96, label %97, label %100

97:                                               ; preds = %93
  %98 = load i32, ptr %14, align 4
  %99 = add nsw i32 %98, 1
  store i32 %99, ptr %12, align 4
  br label %105

100:                                              ; preds = %93
  %101 = load ptr, ptr %18, align 8
  %102 = getelementptr inbounds i8, ptr %101, i64 4
  %103 = call zeroext i16 @ttUSHORT(ptr noundef %102) #5
  %104 = zext i16 %103 to i32
  store i32 %104, ptr %3, align 4
  br label %110

105:                                              ; preds = %97
  br label %106

106:                                              ; preds = %105, %90
  br label %66, !llvm.loop !74

107:                                              ; preds = %66
  br label %109

108:                                              ; preds = %2
  store i32 -1, ptr %3, align 4
  br label %110

109:                                              ; preds = %107, %55
  store i32 0, ptr %3, align 4
  br label %110

110:                                              ; preds = %109, %108, %100, %44
  %111 = load i32, ptr %3, align 4
  ret i32 %111
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__add_point(ptr noundef %0, i32 noundef %1, float noundef %2, float noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store float %2, ptr %7, align 4
  store float %3, ptr %8, align 4
  %9 = load ptr, ptr %5, align 8
  %10 = icmp ne ptr %9, null
  br i1 %10, label %12, label %11

11:                                               ; preds = %4
  br label %25

12:                                               ; preds = %4
  %13 = load float, ptr %7, align 4
  %14 = load ptr, ptr %5, align 8
  %15 = load i32, ptr %6, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds %struct.stbtt__point, ptr %14, i64 %16
  %18 = getelementptr inbounds %struct.stbtt__point, ptr %17, i32 0, i32 0
  store float %13, ptr %18, align 4
  %19 = load float, ptr %8, align 4
  %20 = load ptr, ptr %5, align 8
  %21 = load i32, ptr %6, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds %struct.stbtt__point, ptr %20, i64 %22
  %24 = getelementptr inbounds %struct.stbtt__point, ptr %23, i32 0, i32 1
  store float %19, ptr %24, align 4
  br label %25

25:                                               ; preds = %12, %11
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__tesselate_curve(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9) #0 {
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca i32, align 4
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca float, align 4
  %25 = alloca float, align 4
  store ptr %0, ptr %12, align 8
  store ptr %1, ptr %13, align 8
  store float %2, ptr %14, align 4
  store float %3, ptr %15, align 4
  store float %4, ptr %16, align 4
  store float %5, ptr %17, align 4
  store float %6, ptr %18, align 4
  store float %7, ptr %19, align 4
  store float %8, ptr %20, align 4
  store i32 %9, ptr %21, align 4
  %26 = load float, ptr %14, align 4
  %27 = load float, ptr %16, align 4
  %28 = call float @llvm.fmuladd.f32(float 2.000000e+00, float %27, float %26)
  %29 = load float, ptr %18, align 4
  %30 = fadd float %28, %29
  %31 = fdiv float %30, 4.000000e+00
  store float %31, ptr %22, align 4
  %32 = load float, ptr %15, align 4
  %33 = load float, ptr %17, align 4
  %34 = call float @llvm.fmuladd.f32(float 2.000000e+00, float %33, float %32)
  %35 = load float, ptr %19, align 4
  %36 = fadd float %34, %35
  %37 = fdiv float %36, 4.000000e+00
  store float %37, ptr %23, align 4
  %38 = load float, ptr %14, align 4
  %39 = load float, ptr %18, align 4
  %40 = fadd float %38, %39
  %41 = fdiv float %40, 2.000000e+00
  %42 = load float, ptr %22, align 4
  %43 = fsub float %41, %42
  store float %43, ptr %24, align 4
  %44 = load float, ptr %15, align 4
  %45 = load float, ptr %19, align 4
  %46 = fadd float %44, %45
  %47 = fdiv float %46, 2.000000e+00
  %48 = load float, ptr %23, align 4
  %49 = fsub float %47, %48
  store float %49, ptr %25, align 4
  %50 = load i32, ptr %21, align 4
  %51 = icmp sgt i32 %50, 16
  br i1 %51, label %52, label %53

52:                                               ; preds = %10
  store i32 1, ptr %11, align 4
  br label %110

53:                                               ; preds = %10
  %54 = load float, ptr %24, align 4
  %55 = load float, ptr %24, align 4
  %56 = load float, ptr %25, align 4
  %57 = load float, ptr %25, align 4
  %58 = fmul float %56, %57
  %59 = call float @llvm.fmuladd.f32(float %54, float %55, float %58)
  %60 = load float, ptr %20, align 4
  %61 = fcmp ogt float %59, %60
  br i1 %61, label %62, label %99

62:                                               ; preds = %53
  %63 = load ptr, ptr %12, align 8
  %64 = load ptr, ptr %13, align 8
  %65 = load float, ptr %14, align 4
  %66 = load float, ptr %15, align 4
  %67 = load float, ptr %14, align 4
  %68 = load float, ptr %16, align 4
  %69 = fadd float %67, %68
  %70 = fdiv float %69, 2.000000e+00
  %71 = load float, ptr %15, align 4
  %72 = load float, ptr %17, align 4
  %73 = fadd float %71, %72
  %74 = fdiv float %73, 2.000000e+00
  %75 = load float, ptr %22, align 4
  %76 = load float, ptr %23, align 4
  %77 = load float, ptr %20, align 4
  %78 = load i32, ptr %21, align 4
  %79 = add nsw i32 %78, 1
  %80 = call i32 @stbtt__tesselate_curve(ptr noundef %63, ptr noundef %64, float noundef %65, float noundef %66, float noundef %70, float noundef %74, float noundef %75, float noundef %76, float noundef %77, i32 noundef %79) #5
  %81 = load ptr, ptr %12, align 8
  %82 = load ptr, ptr %13, align 8
  %83 = load float, ptr %22, align 4
  %84 = load float, ptr %23, align 4
  %85 = load float, ptr %16, align 4
  %86 = load float, ptr %18, align 4
  %87 = fadd float %85, %86
  %88 = fdiv float %87, 2.000000e+00
  %89 = load float, ptr %17, align 4
  %90 = load float, ptr %19, align 4
  %91 = fadd float %89, %90
  %92 = fdiv float %91, 2.000000e+00
  %93 = load float, ptr %18, align 4
  %94 = load float, ptr %19, align 4
  %95 = load float, ptr %20, align 4
  %96 = load i32, ptr %21, align 4
  %97 = add nsw i32 %96, 1
  %98 = call i32 @stbtt__tesselate_curve(ptr noundef %81, ptr noundef %82, float noundef %83, float noundef %84, float noundef %88, float noundef %92, float noundef %93, float noundef %94, float noundef %95, i32 noundef %97) #5
  br label %109

99:                                               ; preds = %53
  %100 = load ptr, ptr %12, align 8
  %101 = load ptr, ptr %13, align 8
  %102 = load i32, ptr %101, align 4
  %103 = load float, ptr %18, align 4
  %104 = load float, ptr %19, align 4
  call void @stbtt__add_point(ptr noundef %100, i32 noundef %102, float noundef %103, float noundef %104) #5
  %105 = load ptr, ptr %13, align 8
  %106 = load i32, ptr %105, align 4
  %107 = add nsw i32 %106, 1
  %108 = load ptr, ptr %13, align 8
  store i32 %107, ptr %108, align 4
  br label %109

109:                                              ; preds = %99, %62
  store i32 1, ptr %11, align 4
  br label %110

110:                                              ; preds = %109, %52
  %111 = load i32, ptr %11, align 4
  ret i32 %111
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__tesselate_cubic(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, i32 noundef %11) #0 {
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca i32, align 4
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
  %43 = alloca float, align 4
  %44 = alloca float, align 4
  %45 = alloca float, align 4
  %46 = alloca float, align 4
  %47 = alloca float, align 4
  store ptr %0, ptr %13, align 8
  store ptr %1, ptr %14, align 8
  store float %2, ptr %15, align 4
  store float %3, ptr %16, align 4
  store float %4, ptr %17, align 4
  store float %5, ptr %18, align 4
  store float %6, ptr %19, align 4
  store float %7, ptr %20, align 4
  store float %8, ptr %21, align 4
  store float %9, ptr %22, align 4
  store float %10, ptr %23, align 4
  store i32 %11, ptr %24, align 4
  %48 = load float, ptr %17, align 4
  %49 = load float, ptr %15, align 4
  %50 = fsub float %48, %49
  store float %50, ptr %25, align 4
  %51 = load float, ptr %18, align 4
  %52 = load float, ptr %16, align 4
  %53 = fsub float %51, %52
  store float %53, ptr %26, align 4
  %54 = load float, ptr %19, align 4
  %55 = load float, ptr %17, align 4
  %56 = fsub float %54, %55
  store float %56, ptr %27, align 4
  %57 = load float, ptr %20, align 4
  %58 = load float, ptr %18, align 4
  %59 = fsub float %57, %58
  store float %59, ptr %28, align 4
  %60 = load float, ptr %21, align 4
  %61 = load float, ptr %19, align 4
  %62 = fsub float %60, %61
  store float %62, ptr %29, align 4
  %63 = load float, ptr %22, align 4
  %64 = load float, ptr %20, align 4
  %65 = fsub float %63, %64
  store float %65, ptr %30, align 4
  %66 = load float, ptr %21, align 4
  %67 = load float, ptr %15, align 4
  %68 = fsub float %66, %67
  store float %68, ptr %31, align 4
  %69 = load float, ptr %22, align 4
  %70 = load float, ptr %16, align 4
  %71 = fsub float %69, %70
  store float %71, ptr %32, align 4
  %72 = load float, ptr %25, align 4
  %73 = load float, ptr %25, align 4
  %74 = load float, ptr %26, align 4
  %75 = load float, ptr %26, align 4
  %76 = fmul float %74, %75
  %77 = call float @llvm.fmuladd.f32(float %72, float %73, float %76)
  %78 = fpext float %77 to double
  %79 = call double @sqrt(double noundef %78) #5
  %80 = load float, ptr %27, align 4
  %81 = load float, ptr %27, align 4
  %82 = load float, ptr %28, align 4
  %83 = load float, ptr %28, align 4
  %84 = fmul float %82, %83
  %85 = call float @llvm.fmuladd.f32(float %80, float %81, float %84)
  %86 = fpext float %85 to double
  %87 = call double @sqrt(double noundef %86) #5
  %88 = fadd double %79, %87
  %89 = load float, ptr %29, align 4
  %90 = load float, ptr %29, align 4
  %91 = load float, ptr %30, align 4
  %92 = load float, ptr %30, align 4
  %93 = fmul float %91, %92
  %94 = call float @llvm.fmuladd.f32(float %89, float %90, float %93)
  %95 = fpext float %94 to double
  %96 = call double @sqrt(double noundef %95) #5
  %97 = fadd double %88, %96
  %98 = fptrunc double %97 to float
  store float %98, ptr %33, align 4
  %99 = load float, ptr %31, align 4
  %100 = load float, ptr %31, align 4
  %101 = load float, ptr %32, align 4
  %102 = load float, ptr %32, align 4
  %103 = fmul float %101, %102
  %104 = call float @llvm.fmuladd.f32(float %99, float %100, float %103)
  %105 = fpext float %104 to double
  %106 = call double @sqrt(double noundef %105) #5
  %107 = fptrunc double %106 to float
  store float %107, ptr %34, align 4
  %108 = load float, ptr %33, align 4
  %109 = load float, ptr %33, align 4
  %110 = load float, ptr %34, align 4
  %111 = load float, ptr %34, align 4
  %112 = fmul float %110, %111
  %113 = fneg float %112
  %114 = call float @llvm.fmuladd.f32(float %108, float %109, float %113)
  store float %114, ptr %35, align 4
  %115 = load i32, ptr %24, align 4
  %116 = icmp sgt i32 %115, 16
  br i1 %116, label %117, label %118

117:                                              ; preds = %12
  br label %207

118:                                              ; preds = %12
  %119 = load float, ptr %35, align 4
  %120 = load float, ptr %23, align 4
  %121 = fcmp ogt float %119, %120
  br i1 %121, label %122, label %197

122:                                              ; preds = %118
  %123 = load float, ptr %15, align 4
  %124 = load float, ptr %17, align 4
  %125 = fadd float %123, %124
  %126 = fdiv float %125, 2.000000e+00
  store float %126, ptr %36, align 4
  %127 = load float, ptr %16, align 4
  %128 = load float, ptr %18, align 4
  %129 = fadd float %127, %128
  %130 = fdiv float %129, 2.000000e+00
  store float %130, ptr %37, align 4
  %131 = load float, ptr %17, align 4
  %132 = load float, ptr %19, align 4
  %133 = fadd float %131, %132
  %134 = fdiv float %133, 2.000000e+00
  store float %134, ptr %38, align 4
  %135 = load float, ptr %18, align 4
  %136 = load float, ptr %20, align 4
  %137 = fadd float %135, %136
  %138 = fdiv float %137, 2.000000e+00
  store float %138, ptr %39, align 4
  %139 = load float, ptr %19, align 4
  %140 = load float, ptr %21, align 4
  %141 = fadd float %139, %140
  %142 = fdiv float %141, 2.000000e+00
  store float %142, ptr %40, align 4
  %143 = load float, ptr %20, align 4
  %144 = load float, ptr %22, align 4
  %145 = fadd float %143, %144
  %146 = fdiv float %145, 2.000000e+00
  store float %146, ptr %41, align 4
  %147 = load float, ptr %36, align 4
  %148 = load float, ptr %38, align 4
  %149 = fadd float %147, %148
  %150 = fdiv float %149, 2.000000e+00
  store float %150, ptr %42, align 4
  %151 = load float, ptr %37, align 4
  %152 = load float, ptr %39, align 4
  %153 = fadd float %151, %152
  %154 = fdiv float %153, 2.000000e+00
  store float %154, ptr %43, align 4
  %155 = load float, ptr %38, align 4
  %156 = load float, ptr %40, align 4
  %157 = fadd float %155, %156
  %158 = fdiv float %157, 2.000000e+00
  store float %158, ptr %44, align 4
  %159 = load float, ptr %39, align 4
  %160 = load float, ptr %41, align 4
  %161 = fadd float %159, %160
  %162 = fdiv float %161, 2.000000e+00
  store float %162, ptr %45, align 4
  %163 = load float, ptr %42, align 4
  %164 = load float, ptr %44, align 4
  %165 = fadd float %163, %164
  %166 = fdiv float %165, 2.000000e+00
  store float %166, ptr %46, align 4
  %167 = load float, ptr %43, align 4
  %168 = load float, ptr %45, align 4
  %169 = fadd float %167, %168
  %170 = fdiv float %169, 2.000000e+00
  store float %170, ptr %47, align 4
  %171 = load ptr, ptr %13, align 8
  %172 = load ptr, ptr %14, align 8
  %173 = load float, ptr %15, align 4
  %174 = load float, ptr %16, align 4
  %175 = load float, ptr %36, align 4
  %176 = load float, ptr %37, align 4
  %177 = load float, ptr %42, align 4
  %178 = load float, ptr %43, align 4
  %179 = load float, ptr %46, align 4
  %180 = load float, ptr %47, align 4
  %181 = load float, ptr %23, align 4
  %182 = load i32, ptr %24, align 4
  %183 = add nsw i32 %182, 1
  call void @stbtt__tesselate_cubic(ptr noundef %171, ptr noundef %172, float noundef %173, float noundef %174, float noundef %175, float noundef %176, float noundef %177, float noundef %178, float noundef %179, float noundef %180, float noundef %181, i32 noundef %183) #5
  %184 = load ptr, ptr %13, align 8
  %185 = load ptr, ptr %14, align 8
  %186 = load float, ptr %46, align 4
  %187 = load float, ptr %47, align 4
  %188 = load float, ptr %44, align 4
  %189 = load float, ptr %45, align 4
  %190 = load float, ptr %40, align 4
  %191 = load float, ptr %41, align 4
  %192 = load float, ptr %21, align 4
  %193 = load float, ptr %22, align 4
  %194 = load float, ptr %23, align 4
  %195 = load i32, ptr %24, align 4
  %196 = add nsw i32 %195, 1
  call void @stbtt__tesselate_cubic(ptr noundef %184, ptr noundef %185, float noundef %186, float noundef %187, float noundef %188, float noundef %189, float noundef %190, float noundef %191, float noundef %192, float noundef %193, float noundef %194, i32 noundef %196) #5
  br label %207

197:                                              ; preds = %118
  %198 = load ptr, ptr %13, align 8
  %199 = load ptr, ptr %14, align 8
  %200 = load i32, ptr %199, align 4
  %201 = load float, ptr %21, align 4
  %202 = load float, ptr %22, align 4
  call void @stbtt__add_point(ptr noundef %198, i32 noundef %200, float noundef %201, float noundef %202) #5
  %203 = load ptr, ptr %14, align 8
  %204 = load i32, ptr %203, align 4
  %205 = add nsw i32 %204, 1
  %206 = load ptr, ptr %14, align 8
  store i32 %205, ptr %206, align 4
  br label %207

207:                                              ; preds = %117, %197, %122
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__sort_edges(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr %4, align 4
  call void @stbtt__sort_edges_quicksort(ptr noundef %5, i32 noundef %6) #5
  %7 = load ptr, ptr %3, align 8
  %8 = load i32, ptr %4, align 4
  call void @stbtt__sort_edges_ins_sort(ptr noundef %7, i32 noundef %8) #5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__rasterize_sorted_edges(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca %struct.stbtt__hheap, align 8
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca [129 x float], align 16
  %21 = alloca ptr, align 8
  %22 = alloca ptr, align 8
  %23 = alloca float, align 4
  %24 = alloca float, align 4
  %25 = alloca ptr, align 8
  %26 = alloca ptr, align 8
  %27 = alloca ptr, align 8
  %28 = alloca float, align 4
  %29 = alloca float, align 4
  %30 = alloca i32, align 4
  %31 = alloca ptr, align 8
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  store ptr %6, ptr %14, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %15, i8 0, i64 24, i1 false)
  store ptr null, ptr %16, align 8
  store i32 0, ptr %18, align 4
  %32 = load ptr, ptr %8, align 8
  %33 = getelementptr inbounds %struct.stbtt__bitmap, ptr %32, i32 0, i32 0
  %34 = load i32, ptr %33, align 8
  %35 = icmp sgt i32 %34, 64
  br i1 %35, label %36, label %46

36:                                               ; preds = %7
  %37 = load ptr, ptr %14, align 8
  %38 = load ptr, ptr %8, align 8
  %39 = getelementptr inbounds %struct.stbtt__bitmap, ptr %38, i32 0, i32 0
  %40 = load i32, ptr %39, align 8
  %41 = mul nsw i32 %40, 2
  %42 = add nsw i32 %41, 1
  %43 = sext i32 %42 to i64
  %44 = mul i64 %43, 4
  %45 = call ptr @malloc(i64 noundef %44) #5
  store ptr %45, ptr %21, align 8
  br label %48

46:                                               ; preds = %7
  %47 = getelementptr inbounds [129 x float], ptr %20, i64 0, i64 0
  store ptr %47, ptr %21, align 8
  br label %48

48:                                               ; preds = %46, %36
  %49 = load ptr, ptr %21, align 8
  %50 = load ptr, ptr %8, align 8
  %51 = getelementptr inbounds %struct.stbtt__bitmap, ptr %50, i32 0, i32 0
  %52 = load i32, ptr %51, align 8
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds float, ptr %49, i64 %53
  store ptr %54, ptr %22, align 8
  %55 = load i32, ptr %13, align 4
  store i32 %55, ptr %17, align 4
  %56 = load i32, ptr %13, align 4
  %57 = load ptr, ptr %8, align 8
  %58 = getelementptr inbounds %struct.stbtt__bitmap, ptr %57, i32 0, i32 1
  %59 = load i32, ptr %58, align 4
  %60 = add nsw i32 %56, %59
  %61 = sitofp i32 %60 to float
  %62 = fadd float %61, 1.000000e+00
  %63 = load ptr, ptr %9, align 8
  %64 = load i32, ptr %10, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds %struct.stbtt__edge, ptr %63, i64 %65
  %67 = getelementptr inbounds %struct.stbtt__edge, ptr %66, i32 0, i32 1
  store float %62, ptr %67, align 4
  br label %68

68:                                               ; preds = %250, %48
  %69 = load i32, ptr %18, align 4
  %70 = load ptr, ptr %8, align 8
  %71 = getelementptr inbounds %struct.stbtt__bitmap, ptr %70, i32 0, i32 1
  %72 = load i32, ptr %71, align 4
  %73 = icmp slt i32 %69, %72
  br i1 %73, label %74, label %255

74:                                               ; preds = %68
  %75 = load i32, ptr %17, align 4
  %76 = sitofp i32 %75 to float
  %77 = fadd float %76, 0.000000e+00
  store float %77, ptr %23, align 4
  %78 = load i32, ptr %17, align 4
  %79 = sitofp i32 %78 to float
  %80 = fadd float %79, 1.000000e+00
  store float %80, ptr %24, align 4
  store ptr %16, ptr %25, align 8
  %81 = load ptr, ptr %21, align 8
  %82 = load ptr, ptr %8, align 8
  %83 = getelementptr inbounds %struct.stbtt__bitmap, ptr %82, i32 0, i32 0
  %84 = load i32, ptr %83, align 8
  %85 = sext i32 %84 to i64
  %86 = mul i64 %85, 4
  %87 = call ptr @memset(ptr noundef %81, i32 noundef 0, i64 noundef %86) #5
  %88 = load ptr, ptr %22, align 8
  %89 = load ptr, ptr %8, align 8
  %90 = getelementptr inbounds %struct.stbtt__bitmap, ptr %89, i32 0, i32 0
  %91 = load i32, ptr %90, align 8
  %92 = add nsw i32 %91, 1
  %93 = sext i32 %92 to i64
  %94 = mul i64 %93, 4
  %95 = call ptr @memset(ptr noundef %88, i32 noundef 0, i64 noundef %94) #5
  br label %96

96:                                               ; preds = %120, %74
  %97 = load ptr, ptr %25, align 8
  %98 = load ptr, ptr %97, align 8
  %99 = icmp ne ptr %98, null
  br i1 %99, label %100, label %121

100:                                              ; preds = %96
  %101 = load ptr, ptr %25, align 8
  %102 = load ptr, ptr %101, align 8
  store ptr %102, ptr %26, align 8
  %103 = load ptr, ptr %26, align 8
  %104 = getelementptr inbounds %struct.stbtt__active_edge, ptr %103, i32 0, i32 6
  %105 = load float, ptr %104, align 4
  %106 = load float, ptr %23, align 4
  %107 = fcmp ole float %105, %106
  br i1 %107, label %108, label %116

108:                                              ; preds = %100
  %109 = load ptr, ptr %26, align 8
  %110 = getelementptr inbounds %struct.stbtt__active_edge, ptr %109, i32 0, i32 0
  %111 = load ptr, ptr %110, align 8
  %112 = load ptr, ptr %25, align 8
  store ptr %111, ptr %112, align 8
  %113 = load ptr, ptr %26, align 8
  %114 = getelementptr inbounds %struct.stbtt__active_edge, ptr %113, i32 0, i32 4
  store float 0.000000e+00, ptr %114, align 4
  %115 = load ptr, ptr %26, align 8
  call void @stbtt__hheap_free(ptr noundef %15, ptr noundef %115) #5
  br label %120

116:                                              ; preds = %100
  %117 = load ptr, ptr %25, align 8
  %118 = load ptr, ptr %117, align 8
  %119 = getelementptr inbounds %struct.stbtt__active_edge, ptr %118, i32 0, i32 0
  store ptr %119, ptr %25, align 8
  br label %120

120:                                              ; preds = %116, %108
  br label %96, !llvm.loop !75

121:                                              ; preds = %96
  br label %122

122:                                              ; preds = %167, %121
  %123 = load ptr, ptr %9, align 8
  %124 = getelementptr inbounds %struct.stbtt__edge, ptr %123, i32 0, i32 1
  %125 = load float, ptr %124, align 4
  %126 = load float, ptr %24, align 4
  %127 = fcmp ole float %125, %126
  br i1 %127, label %128, label %170

128:                                              ; preds = %122
  %129 = load ptr, ptr %9, align 8
  %130 = getelementptr inbounds %struct.stbtt__edge, ptr %129, i32 0, i32 1
  %131 = load float, ptr %130, align 4
  %132 = load ptr, ptr %9, align 8
  %133 = getelementptr inbounds %struct.stbtt__edge, ptr %132, i32 0, i32 3
  %134 = load float, ptr %133, align 4
  %135 = fcmp une float %131, %134
  br i1 %135, label %136, label %167

136:                                              ; preds = %128
  %137 = load ptr, ptr %9, align 8
  %138 = load i32, ptr %12, align 4
  %139 = load float, ptr %23, align 4
  %140 = load ptr, ptr %14, align 8
  %141 = call ptr @stbtt__new_active(ptr noundef %15, ptr noundef %137, i32 noundef %138, float noundef %139, ptr noundef %140) #5
  store ptr %141, ptr %27, align 8
  %142 = load ptr, ptr %27, align 8
  %143 = icmp ne ptr %142, null
  br i1 %143, label %144, label %166

144:                                              ; preds = %136
  %145 = load i32, ptr %18, align 4
  %146 = icmp eq i32 %145, 0
  br i1 %146, label %147, label %161

147:                                              ; preds = %144
  %148 = load i32, ptr %13, align 4
  %149 = icmp ne i32 %148, 0
  br i1 %149, label %150, label %161

150:                                              ; preds = %147
  %151 = load ptr, ptr %27, align 8
  %152 = getelementptr inbounds %struct.stbtt__active_edge, ptr %151, i32 0, i32 6
  %153 = load float, ptr %152, align 4
  %154 = load float, ptr %23, align 4
  %155 = fcmp olt float %153, %154
  br i1 %155, label %156, label %160

156:                                              ; preds = %150
  %157 = load float, ptr %23, align 4
  %158 = load ptr, ptr %27, align 8
  %159 = getelementptr inbounds %struct.stbtt__active_edge, ptr %158, i32 0, i32 6
  store float %157, ptr %159, align 4
  br label %160

160:                                              ; preds = %156, %150
  br label %161

161:                                              ; preds = %160, %147, %144
  %162 = load ptr, ptr %16, align 8
  %163 = load ptr, ptr %27, align 8
  %164 = getelementptr inbounds %struct.stbtt__active_edge, ptr %163, i32 0, i32 0
  store ptr %162, ptr %164, align 8
  %165 = load ptr, ptr %27, align 8
  store ptr %165, ptr %16, align 8
  br label %166

166:                                              ; preds = %161, %136
  br label %167

167:                                              ; preds = %166, %128
  %168 = load ptr, ptr %9, align 8
  %169 = getelementptr inbounds %struct.stbtt__edge, ptr %168, i32 1
  store ptr %169, ptr %9, align 8
  br label %122, !llvm.loop !76

170:                                              ; preds = %122
  %171 = load ptr, ptr %16, align 8
  %172 = icmp ne ptr %171, null
  br i1 %172, label %173, label %182

173:                                              ; preds = %170
  %174 = load ptr, ptr %21, align 8
  %175 = load ptr, ptr %22, align 8
  %176 = getelementptr inbounds float, ptr %175, i64 1
  %177 = load ptr, ptr %8, align 8
  %178 = getelementptr inbounds %struct.stbtt__bitmap, ptr %177, i32 0, i32 0
  %179 = load i32, ptr %178, align 8
  %180 = load ptr, ptr %16, align 8
  %181 = load float, ptr %23, align 4
  call void @stbtt__fill_active_edges_new(ptr noundef %174, ptr noundef %176, i32 noundef %179, ptr noundef %180, float noundef %181) #5
  br label %182

182:                                              ; preds = %173, %170
  store float 0.000000e+00, ptr %28, align 4
  store i32 0, ptr %19, align 4
  br label %183

183:                                              ; preds = %229, %182
  %184 = load i32, ptr %19, align 4
  %185 = load ptr, ptr %8, align 8
  %186 = getelementptr inbounds %struct.stbtt__bitmap, ptr %185, i32 0, i32 0
  %187 = load i32, ptr %186, align 8
  %188 = icmp slt i32 %184, %187
  br i1 %188, label %189, label %232

189:                                              ; preds = %183
  %190 = load ptr, ptr %22, align 8
  %191 = load i32, ptr %19, align 4
  %192 = sext i32 %191 to i64
  %193 = getelementptr inbounds float, ptr %190, i64 %192
  %194 = load float, ptr %193, align 4
  %195 = load float, ptr %28, align 4
  %196 = fadd float %195, %194
  store float %196, ptr %28, align 4
  %197 = load ptr, ptr %21, align 8
  %198 = load i32, ptr %19, align 4
  %199 = sext i32 %198 to i64
  %200 = getelementptr inbounds float, ptr %197, i64 %199
  %201 = load float, ptr %200, align 4
  %202 = load float, ptr %28, align 4
  %203 = fadd float %201, %202
  store float %203, ptr %29, align 4
  %204 = load float, ptr %29, align 4
  %205 = fpext float %204 to double
  %206 = call double @fabs(double noundef %205) #5
  %207 = fptrunc double %206 to float
  %208 = call float @llvm.fmuladd.f32(float %207, float 2.550000e+02, float 5.000000e-01)
  store float %208, ptr %29, align 4
  %209 = load float, ptr %29, align 4
  %210 = fptosi float %209 to i32
  store i32 %210, ptr %30, align 4
  %211 = load i32, ptr %30, align 4
  %212 = icmp sgt i32 %211, 255
  br i1 %212, label %213, label %214

213:                                              ; preds = %189
  store i32 255, ptr %30, align 4
  br label %214

214:                                              ; preds = %213, %189
  %215 = load i32, ptr %30, align 4
  %216 = trunc i32 %215 to i8
  %217 = load ptr, ptr %8, align 8
  %218 = getelementptr inbounds %struct.stbtt__bitmap, ptr %217, i32 0, i32 3
  %219 = load ptr, ptr %218, align 8
  %220 = load i32, ptr %18, align 4
  %221 = load ptr, ptr %8, align 8
  %222 = getelementptr inbounds %struct.stbtt__bitmap, ptr %221, i32 0, i32 2
  %223 = load i32, ptr %222, align 8
  %224 = mul nsw i32 %220, %223
  %225 = load i32, ptr %19, align 4
  %226 = add nsw i32 %224, %225
  %227 = sext i32 %226 to i64
  %228 = getelementptr inbounds i8, ptr %219, i64 %227
  store i8 %216, ptr %228, align 1
  br label %229

229:                                              ; preds = %214
  %230 = load i32, ptr %19, align 4
  %231 = add nsw i32 %230, 1
  store i32 %231, ptr %19, align 4
  br label %183, !llvm.loop !77

232:                                              ; preds = %183
  store ptr %16, ptr %25, align 8
  br label %233

233:                                              ; preds = %237, %232
  %234 = load ptr, ptr %25, align 8
  %235 = load ptr, ptr %234, align 8
  %236 = icmp ne ptr %235, null
  br i1 %236, label %237, label %250

237:                                              ; preds = %233
  %238 = load ptr, ptr %25, align 8
  %239 = load ptr, ptr %238, align 8
  store ptr %239, ptr %31, align 8
  %240 = load ptr, ptr %31, align 8
  %241 = getelementptr inbounds %struct.stbtt__active_edge, ptr %240, i32 0, i32 2
  %242 = load float, ptr %241, align 4
  %243 = load ptr, ptr %31, align 8
  %244 = getelementptr inbounds %struct.stbtt__active_edge, ptr %243, i32 0, i32 1
  %245 = load float, ptr %244, align 8
  %246 = fadd float %245, %242
  store float %246, ptr %244, align 8
  %247 = load ptr, ptr %25, align 8
  %248 = load ptr, ptr %247, align 8
  %249 = getelementptr inbounds %struct.stbtt__active_edge, ptr %248, i32 0, i32 0
  store ptr %249, ptr %25, align 8
  br label %233, !llvm.loop !78

250:                                              ; preds = %233
  %251 = load i32, ptr %17, align 4
  %252 = add nsw i32 %251, 1
  store i32 %252, ptr %17, align 4
  %253 = load i32, ptr %18, align 4
  %254 = add nsw i32 %253, 1
  store i32 %254, ptr %18, align 4
  br label %68, !llvm.loop !79

255:                                              ; preds = %68
  %256 = load ptr, ptr %14, align 8
  call void @stbtt__hheap_cleanup(ptr noundef %15, ptr noundef %256) #5
  %257 = load ptr, ptr %21, align 8
  %258 = getelementptr inbounds [129 x float], ptr %20, i64 0, i64 0
  %259 = icmp ne ptr %257, %258
  br i1 %259, label %260, label %263

260:                                              ; preds = %255
  %261 = load ptr, ptr %14, align 8
  %262 = load ptr, ptr %21, align 8
  call void @free(ptr noundef %262) #5
  br label %263

263:                                              ; preds = %260, %255
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__sort_edges_quicksort(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %struct.stbtt__edge, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  br label %13

13:                                               ; preds = %190, %2
  %14 = load i32, ptr %4, align 4
  %15 = icmp sgt i32 %14, 12
  br i1 %15, label %16, label %191

16:                                               ; preds = %13
  %17 = load i32, ptr %4, align 4
  %18 = ashr i32 %17, 1
  store i32 %18, ptr %9, align 4
  %19 = load ptr, ptr %3, align 8
  %20 = getelementptr inbounds %struct.stbtt__edge, ptr %19, i64 0
  %21 = getelementptr inbounds %struct.stbtt__edge, ptr %20, i32 0, i32 1
  %22 = load float, ptr %21, align 4
  %23 = load ptr, ptr %3, align 8
  %24 = load i32, ptr %9, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds %struct.stbtt__edge, ptr %23, i64 %25
  %27 = getelementptr inbounds %struct.stbtt__edge, ptr %26, i32 0, i32 1
  %28 = load float, ptr %27, align 4
  %29 = fcmp olt float %22, %28
  %30 = zext i1 %29 to i32
  store i32 %30, ptr %6, align 4
  %31 = load ptr, ptr %3, align 8
  %32 = load i32, ptr %9, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds %struct.stbtt__edge, ptr %31, i64 %33
  %35 = getelementptr inbounds %struct.stbtt__edge, ptr %34, i32 0, i32 1
  %36 = load float, ptr %35, align 4
  %37 = load ptr, ptr %3, align 8
  %38 = load i32, ptr %4, align 4
  %39 = sub nsw i32 %38, 1
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds %struct.stbtt__edge, ptr %37, i64 %40
  %42 = getelementptr inbounds %struct.stbtt__edge, ptr %41, i32 0, i32 1
  %43 = load float, ptr %42, align 4
  %44 = fcmp olt float %36, %43
  %45 = zext i1 %44 to i32
  store i32 %45, ptr %7, align 4
  %46 = load i32, ptr %6, align 4
  %47 = load i32, ptr %7, align 4
  %48 = icmp ne i32 %46, %47
  br i1 %48, label %49, label %88

49:                                               ; preds = %16
  %50 = load ptr, ptr %3, align 8
  %51 = getelementptr inbounds %struct.stbtt__edge, ptr %50, i64 0
  %52 = getelementptr inbounds %struct.stbtt__edge, ptr %51, i32 0, i32 1
  %53 = load float, ptr %52, align 4
  %54 = load ptr, ptr %3, align 8
  %55 = load i32, ptr %4, align 4
  %56 = sub nsw i32 %55, 1
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds %struct.stbtt__edge, ptr %54, i64 %57
  %59 = getelementptr inbounds %struct.stbtt__edge, ptr %58, i32 0, i32 1
  %60 = load float, ptr %59, align 4
  %61 = fcmp olt float %53, %60
  %62 = zext i1 %61 to i32
  store i32 %62, ptr %8, align 4
  %63 = load i32, ptr %8, align 4
  %64 = load i32, ptr %7, align 4
  %65 = icmp eq i32 %63, %64
  br i1 %65, label %66, label %67

66:                                               ; preds = %49
  br label %70

67:                                               ; preds = %49
  %68 = load i32, ptr %4, align 4
  %69 = sub nsw i32 %68, 1
  br label %70

70:                                               ; preds = %67, %66
  %71 = phi i32 [ 0, %66 ], [ %69, %67 ]
  store i32 %71, ptr %12, align 4
  %72 = load ptr, ptr %3, align 8
  %73 = load i32, ptr %12, align 4
  %74 = sext i32 %73 to i64
  %75 = getelementptr inbounds %struct.stbtt__edge, ptr %72, i64 %74
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %75, i64 20, i1 false)
  %76 = load ptr, ptr %3, align 8
  %77 = load i32, ptr %12, align 4
  %78 = sext i32 %77 to i64
  %79 = getelementptr inbounds %struct.stbtt__edge, ptr %76, i64 %78
  %80 = load ptr, ptr %3, align 8
  %81 = load i32, ptr %9, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds %struct.stbtt__edge, ptr %80, i64 %82
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %79, ptr align 4 %83, i64 20, i1 false)
  %84 = load ptr, ptr %3, align 8
  %85 = load i32, ptr %9, align 4
  %86 = sext i32 %85 to i64
  %87 = getelementptr inbounds %struct.stbtt__edge, ptr %84, i64 %86
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %87, ptr align 4 %5, i64 20, i1 false)
  br label %88

88:                                               ; preds = %70, %16
  %89 = load ptr, ptr %3, align 8
  %90 = getelementptr inbounds %struct.stbtt__edge, ptr %89, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %90, i64 20, i1 false)
  %91 = load ptr, ptr %3, align 8
  %92 = getelementptr inbounds %struct.stbtt__edge, ptr %91, i64 0
  %93 = load ptr, ptr %3, align 8
  %94 = load i32, ptr %9, align 4
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds %struct.stbtt__edge, ptr %93, i64 %95
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %92, ptr align 4 %96, i64 20, i1 false)
  %97 = load ptr, ptr %3, align 8
  %98 = load i32, ptr %9, align 4
  %99 = sext i32 %98 to i64
  %100 = getelementptr inbounds %struct.stbtt__edge, ptr %97, i64 %99
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %100, ptr align 4 %5, i64 20, i1 false)
  store i32 1, ptr %10, align 4
  %101 = load i32, ptr %4, align 4
  %102 = sub nsw i32 %101, 1
  store i32 %102, ptr %11, align 4
  br label %103

103:                                              ; preds = %144, %88
  br label %104

104:                                              ; preds = %118, %103
  %105 = load ptr, ptr %3, align 8
  %106 = load i32, ptr %10, align 4
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds %struct.stbtt__edge, ptr %105, i64 %107
  %109 = getelementptr inbounds %struct.stbtt__edge, ptr %108, i32 0, i32 1
  %110 = load float, ptr %109, align 4
  %111 = load ptr, ptr %3, align 8
  %112 = getelementptr inbounds %struct.stbtt__edge, ptr %111, i64 0
  %113 = getelementptr inbounds %struct.stbtt__edge, ptr %112, i32 0, i32 1
  %114 = load float, ptr %113, align 4
  %115 = fcmp olt float %110, %114
  br i1 %115, label %117, label %116

116:                                              ; preds = %104
  br label %121

117:                                              ; preds = %104
  br label %118

118:                                              ; preds = %117
  %119 = load i32, ptr %10, align 4
  %120 = add nsw i32 %119, 1
  store i32 %120, ptr %10, align 4
  br label %104

121:                                              ; preds = %116
  br label %122

122:                                              ; preds = %136, %121
  %123 = load ptr, ptr %3, align 8
  %124 = getelementptr inbounds %struct.stbtt__edge, ptr %123, i64 0
  %125 = getelementptr inbounds %struct.stbtt__edge, ptr %124, i32 0, i32 1
  %126 = load float, ptr %125, align 4
  %127 = load ptr, ptr %3, align 8
  %128 = load i32, ptr %11, align 4
  %129 = sext i32 %128 to i64
  %130 = getelementptr inbounds %struct.stbtt__edge, ptr %127, i64 %129
  %131 = getelementptr inbounds %struct.stbtt__edge, ptr %130, i32 0, i32 1
  %132 = load float, ptr %131, align 4
  %133 = fcmp olt float %126, %132
  br i1 %133, label %135, label %134

134:                                              ; preds = %122
  br label %139

135:                                              ; preds = %122
  br label %136

136:                                              ; preds = %135
  %137 = load i32, ptr %11, align 4
  %138 = add nsw i32 %137, -1
  store i32 %138, ptr %11, align 4
  br label %122

139:                                              ; preds = %134
  %140 = load i32, ptr %10, align 4
  %141 = load i32, ptr %11, align 4
  %142 = icmp sge i32 %140, %141
  br i1 %142, label %143, label %144

143:                                              ; preds = %139
  br label %165

144:                                              ; preds = %139
  %145 = load ptr, ptr %3, align 8
  %146 = load i32, ptr %10, align 4
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds %struct.stbtt__edge, ptr %145, i64 %147
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %5, ptr align 4 %148, i64 20, i1 false)
  %149 = load ptr, ptr %3, align 8
  %150 = load i32, ptr %10, align 4
  %151 = sext i32 %150 to i64
  %152 = getelementptr inbounds %struct.stbtt__edge, ptr %149, i64 %151
  %153 = load ptr, ptr %3, align 8
  %154 = load i32, ptr %11, align 4
  %155 = sext i32 %154 to i64
  %156 = getelementptr inbounds %struct.stbtt__edge, ptr %153, i64 %155
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %152, ptr align 4 %156, i64 20, i1 false)
  %157 = load ptr, ptr %3, align 8
  %158 = load i32, ptr %11, align 4
  %159 = sext i32 %158 to i64
  %160 = getelementptr inbounds %struct.stbtt__edge, ptr %157, i64 %159
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %160, ptr align 4 %5, i64 20, i1 false)
  %161 = load i32, ptr %10, align 4
  %162 = add nsw i32 %161, 1
  store i32 %162, ptr %10, align 4
  %163 = load i32, ptr %11, align 4
  %164 = add nsw i32 %163, -1
  store i32 %164, ptr %11, align 4
  br label %103

165:                                              ; preds = %143
  %166 = load i32, ptr %11, align 4
  %167 = load i32, ptr %4, align 4
  %168 = load i32, ptr %10, align 4
  %169 = sub nsw i32 %167, %168
  %170 = icmp slt i32 %166, %169
  br i1 %170, label %171, label %181

171:                                              ; preds = %165
  %172 = load ptr, ptr %3, align 8
  %173 = load i32, ptr %11, align 4
  call void @stbtt__sort_edges_quicksort(ptr noundef %172, i32 noundef %173) #5
  %174 = load ptr, ptr %3, align 8
  %175 = load i32, ptr %10, align 4
  %176 = sext i32 %175 to i64
  %177 = getelementptr inbounds %struct.stbtt__edge, ptr %174, i64 %176
  store ptr %177, ptr %3, align 8
  %178 = load i32, ptr %4, align 4
  %179 = load i32, ptr %10, align 4
  %180 = sub nsw i32 %178, %179
  store i32 %180, ptr %4, align 4
  br label %190

181:                                              ; preds = %165
  %182 = load ptr, ptr %3, align 8
  %183 = load i32, ptr %10, align 4
  %184 = sext i32 %183 to i64
  %185 = getelementptr inbounds %struct.stbtt__edge, ptr %182, i64 %184
  %186 = load i32, ptr %4, align 4
  %187 = load i32, ptr %10, align 4
  %188 = sub nsw i32 %186, %187
  call void @stbtt__sort_edges_quicksort(ptr noundef %185, i32 noundef %188) #5
  %189 = load i32, ptr %11, align 4
  store i32 %189, ptr %4, align 4
  br label %190

190:                                              ; preds = %181, %171
  br label %13, !llvm.loop !80

191:                                              ; preds = %13
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__sort_edges_ins_sort(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %struct.stbtt__edge, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store i32 1, ptr %5, align 4
  br label %11

11:                                               ; preds = %63, %2
  %12 = load i32, ptr %5, align 4
  %13 = load i32, ptr %4, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %15, label %66

15:                                               ; preds = %11
  %16 = load ptr, ptr %3, align 8
  %17 = load i32, ptr %5, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds %struct.stbtt__edge, ptr %16, i64 %18
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %7, ptr align 4 %19, i64 20, i1 false)
  store ptr %7, ptr %8, align 8
  %20 = load i32, ptr %5, align 4
  store i32 %20, ptr %6, align 4
  br label %21

21:                                               ; preds = %41, %15
  %22 = load i32, ptr %6, align 4
  %23 = icmp sgt i32 %22, 0
  br i1 %23, label %24, label %53

24:                                               ; preds = %21
  %25 = load ptr, ptr %3, align 8
  %26 = load i32, ptr %6, align 4
  %27 = sub nsw i32 %26, 1
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds %struct.stbtt__edge, ptr %25, i64 %28
  store ptr %29, ptr %9, align 8
  %30 = load ptr, ptr %8, align 8
  %31 = getelementptr inbounds %struct.stbtt__edge, ptr %30, i32 0, i32 1
  %32 = load float, ptr %31, align 4
  %33 = load ptr, ptr %9, align 8
  %34 = getelementptr inbounds %struct.stbtt__edge, ptr %33, i32 0, i32 1
  %35 = load float, ptr %34, align 4
  %36 = fcmp olt float %32, %35
  %37 = zext i1 %36 to i32
  store i32 %37, ptr %10, align 4
  %38 = load i32, ptr %10, align 4
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %41, label %40

40:                                               ; preds = %24
  br label %53

41:                                               ; preds = %24
  %42 = load ptr, ptr %3, align 8
  %43 = load i32, ptr %6, align 4
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds %struct.stbtt__edge, ptr %42, i64 %44
  %46 = load ptr, ptr %3, align 8
  %47 = load i32, ptr %6, align 4
  %48 = sub nsw i32 %47, 1
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds %struct.stbtt__edge, ptr %46, i64 %49
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %45, ptr align 4 %50, i64 20, i1 false)
  %51 = load i32, ptr %6, align 4
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %6, align 4
  br label %21, !llvm.loop !81

53:                                               ; preds = %40, %21
  %54 = load i32, ptr %5, align 4
  %55 = load i32, ptr %6, align 4
  %56 = icmp ne i32 %54, %55
  br i1 %56, label %57, label %62

57:                                               ; preds = %53
  %58 = load ptr, ptr %3, align 8
  %59 = load i32, ptr %6, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds %struct.stbtt__edge, ptr %58, i64 %60
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %61, ptr align 4 %7, i64 20, i1 false)
  br label %62

62:                                               ; preds = %57, %53
  br label %63

63:                                               ; preds = %62
  %64 = load i32, ptr %5, align 4
  %65 = add nsw i32 %64, 1
  store i32 %65, ptr %5, align 4
  br label %11, !llvm.loop !82

66:                                               ; preds = %11
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__hheap_free(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stbtt__hheap, ptr %5, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  store ptr %7, ptr %8, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds %struct.stbtt__hheap, ptr %10, i32 0, i32 1
  store ptr %9, ptr %11, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @stbtt__new_active(ptr noundef %0, ptr noundef %1, i32 noundef %2, float noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca float, align 4
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca float, align 4
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store float %3, ptr %10, align 4
  store ptr %4, ptr %11, align 8
  %14 = load ptr, ptr %7, align 8
  %15 = load ptr, ptr %11, align 8
  %16 = call ptr @stbtt__hheap_alloc(ptr noundef %14, i64 noundef 32, ptr noundef %15) #5
  store ptr %16, ptr %12, align 8
  %17 = load ptr, ptr %8, align 8
  %18 = getelementptr inbounds %struct.stbtt__edge, ptr %17, i32 0, i32 2
  %19 = load float, ptr %18, align 4
  %20 = load ptr, ptr %8, align 8
  %21 = getelementptr inbounds %struct.stbtt__edge, ptr %20, i32 0, i32 0
  %22 = load float, ptr %21, align 4
  %23 = fsub float %19, %22
  %24 = load ptr, ptr %8, align 8
  %25 = getelementptr inbounds %struct.stbtt__edge, ptr %24, i32 0, i32 3
  %26 = load float, ptr %25, align 4
  %27 = load ptr, ptr %8, align 8
  %28 = getelementptr inbounds %struct.stbtt__edge, ptr %27, i32 0, i32 1
  %29 = load float, ptr %28, align 4
  %30 = fsub float %26, %29
  %31 = fdiv float %23, %30
  store float %31, ptr %13, align 4
  %32 = load ptr, ptr %12, align 8
  %33 = icmp ne ptr %32, null
  br i1 %33, label %36, label %34

34:                                               ; preds = %5
  %35 = load ptr, ptr %12, align 8
  store ptr %35, ptr %6, align 8
  br label %89

36:                                               ; preds = %5
  %37 = load float, ptr %13, align 4
  %38 = load ptr, ptr %12, align 8
  %39 = getelementptr inbounds %struct.stbtt__active_edge, ptr %38, i32 0, i32 2
  store float %37, ptr %39, align 4
  %40 = load float, ptr %13, align 4
  %41 = fcmp une float %40, 0.000000e+00
  br i1 %41, label %42, label %45

42:                                               ; preds = %36
  %43 = load float, ptr %13, align 4
  %44 = fdiv float 1.000000e+00, %43
  br label %46

45:                                               ; preds = %36
  br label %46

46:                                               ; preds = %45, %42
  %47 = phi float [ %44, %42 ], [ 0.000000e+00, %45 ]
  %48 = load ptr, ptr %12, align 8
  %49 = getelementptr inbounds %struct.stbtt__active_edge, ptr %48, i32 0, i32 3
  store float %47, ptr %49, align 8
  %50 = load ptr, ptr %8, align 8
  %51 = getelementptr inbounds %struct.stbtt__edge, ptr %50, i32 0, i32 0
  %52 = load float, ptr %51, align 4
  %53 = load float, ptr %13, align 4
  %54 = load float, ptr %10, align 4
  %55 = load ptr, ptr %8, align 8
  %56 = getelementptr inbounds %struct.stbtt__edge, ptr %55, i32 0, i32 1
  %57 = load float, ptr %56, align 4
  %58 = fsub float %54, %57
  %59 = call float @llvm.fmuladd.f32(float %53, float %58, float %52)
  %60 = load ptr, ptr %12, align 8
  %61 = getelementptr inbounds %struct.stbtt__active_edge, ptr %60, i32 0, i32 1
  store float %59, ptr %61, align 8
  %62 = load i32, ptr %9, align 4
  %63 = sitofp i32 %62 to float
  %64 = load ptr, ptr %12, align 8
  %65 = getelementptr inbounds %struct.stbtt__active_edge, ptr %64, i32 0, i32 1
  %66 = load float, ptr %65, align 8
  %67 = fsub float %66, %63
  store float %67, ptr %65, align 8
  %68 = load ptr, ptr %8, align 8
  %69 = getelementptr inbounds %struct.stbtt__edge, ptr %68, i32 0, i32 4
  %70 = load i32, ptr %69, align 4
  %71 = icmp ne i32 %70, 0
  %72 = zext i1 %71 to i64
  %73 = select i1 %71, float 1.000000e+00, float -1.000000e+00
  %74 = load ptr, ptr %12, align 8
  %75 = getelementptr inbounds %struct.stbtt__active_edge, ptr %74, i32 0, i32 4
  store float %73, ptr %75, align 4
  %76 = load ptr, ptr %8, align 8
  %77 = getelementptr inbounds %struct.stbtt__edge, ptr %76, i32 0, i32 1
  %78 = load float, ptr %77, align 4
  %79 = load ptr, ptr %12, align 8
  %80 = getelementptr inbounds %struct.stbtt__active_edge, ptr %79, i32 0, i32 5
  store float %78, ptr %80, align 8
  %81 = load ptr, ptr %8, align 8
  %82 = getelementptr inbounds %struct.stbtt__edge, ptr %81, i32 0, i32 3
  %83 = load float, ptr %82, align 4
  %84 = load ptr, ptr %12, align 8
  %85 = getelementptr inbounds %struct.stbtt__active_edge, ptr %84, i32 0, i32 6
  store float %83, ptr %85, align 4
  %86 = load ptr, ptr %12, align 8
  %87 = getelementptr inbounds %struct.stbtt__active_edge, ptr %86, i32 0, i32 0
  store ptr null, ptr %87, align 8
  %88 = load ptr, ptr %12, align 8
  store ptr %88, ptr %6, align 8
  br label %89

89:                                               ; preds = %46, %34
  %90 = load ptr, ptr %6, align 8
  ret ptr %90
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__fill_active_edges_new(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, float noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca float, align 4
  %27 = alloca float, align 4
  %28 = alloca float, align 4
  %29 = alloca float, align 4
  %30 = alloca float, align 4
  %31 = alloca float, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca float, align 4
  %35 = alloca float, align 4
  %36 = alloca float, align 4
  %37 = alloca float, align 4
  %38 = alloca float, align 4
  %39 = alloca float, align 4
  %40 = alloca float, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store i32 %2, ptr %8, align 4
  store ptr %3, ptr %9, align 8
  store float %4, ptr %10, align 4
  %41 = load float, ptr %10, align 4
  %42 = fadd float %41, 1.000000e+00
  store float %42, ptr %11, align 4
  br label %43

43:                                               ; preds = %557, %5
  %44 = load ptr, ptr %9, align 8
  %45 = icmp ne ptr %44, null
  br i1 %45, label %46, label %561

46:                                               ; preds = %43
  %47 = load ptr, ptr %9, align 8
  %48 = getelementptr inbounds %struct.stbtt__active_edge, ptr %47, i32 0, i32 2
  %49 = load float, ptr %48, align 4
  %50 = fcmp oeq float %49, 0.000000e+00
  br i1 %50, label %51, label %91

51:                                               ; preds = %46
  %52 = load ptr, ptr %9, align 8
  %53 = getelementptr inbounds %struct.stbtt__active_edge, ptr %52, i32 0, i32 1
  %54 = load float, ptr %53, align 8
  store float %54, ptr %12, align 4
  %55 = load float, ptr %12, align 4
  %56 = load i32, ptr %8, align 4
  %57 = sitofp i32 %56 to float
  %58 = fcmp olt float %55, %57
  br i1 %58, label %59, label %90

59:                                               ; preds = %51
  %60 = load float, ptr %12, align 4
  %61 = fcmp oge float %60, 0.000000e+00
  br i1 %61, label %62, label %81

62:                                               ; preds = %59
  %63 = load ptr, ptr %6, align 8
  %64 = load float, ptr %12, align 4
  %65 = fptosi float %64 to i32
  %66 = load ptr, ptr %9, align 8
  %67 = load float, ptr %12, align 4
  %68 = load float, ptr %10, align 4
  %69 = load float, ptr %12, align 4
  %70 = load float, ptr %11, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %63, i32 noundef %65, ptr noundef %66, float noundef %67, float noundef %68, float noundef %69, float noundef %70) #5
  %71 = load ptr, ptr %7, align 8
  %72 = getelementptr inbounds float, ptr %71, i64 -1
  %73 = load float, ptr %12, align 4
  %74 = fptosi float %73 to i32
  %75 = add nsw i32 %74, 1
  %76 = load ptr, ptr %9, align 8
  %77 = load float, ptr %12, align 4
  %78 = load float, ptr %10, align 4
  %79 = load float, ptr %12, align 4
  %80 = load float, ptr %11, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %72, i32 noundef %75, ptr noundef %76, float noundef %77, float noundef %78, float noundef %79, float noundef %80) #5
  br label %89

81:                                               ; preds = %59
  %82 = load ptr, ptr %7, align 8
  %83 = getelementptr inbounds float, ptr %82, i64 -1
  %84 = load ptr, ptr %9, align 8
  %85 = load float, ptr %12, align 4
  %86 = load float, ptr %10, align 4
  %87 = load float, ptr %12, align 4
  %88 = load float, ptr %11, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %83, i32 noundef 0, ptr noundef %84, float noundef %85, float noundef %86, float noundef %87, float noundef %88) #5
  br label %89

89:                                               ; preds = %81, %62
  br label %90

90:                                               ; preds = %89, %51
  br label %557

91:                                               ; preds = %46
  %92 = load ptr, ptr %9, align 8
  %93 = getelementptr inbounds %struct.stbtt__active_edge, ptr %92, i32 0, i32 1
  %94 = load float, ptr %93, align 8
  store float %94, ptr %13, align 4
  %95 = load ptr, ptr %9, align 8
  %96 = getelementptr inbounds %struct.stbtt__active_edge, ptr %95, i32 0, i32 2
  %97 = load float, ptr %96, align 4
  store float %97, ptr %14, align 4
  %98 = load float, ptr %13, align 4
  %99 = load float, ptr %14, align 4
  %100 = fadd float %98, %99
  store float %100, ptr %15, align 4
  %101 = load ptr, ptr %9, align 8
  %102 = getelementptr inbounds %struct.stbtt__active_edge, ptr %101, i32 0, i32 3
  %103 = load float, ptr %102, align 8
  store float %103, ptr %20, align 4
  %104 = load ptr, ptr %9, align 8
  %105 = getelementptr inbounds %struct.stbtt__active_edge, ptr %104, i32 0, i32 5
  %106 = load float, ptr %105, align 8
  %107 = load float, ptr %10, align 4
  %108 = fcmp ogt float %106, %107
  br i1 %108, label %109, label %121

109:                                              ; preds = %91
  %110 = load float, ptr %13, align 4
  %111 = load float, ptr %14, align 4
  %112 = load ptr, ptr %9, align 8
  %113 = getelementptr inbounds %struct.stbtt__active_edge, ptr %112, i32 0, i32 5
  %114 = load float, ptr %113, align 8
  %115 = load float, ptr %10, align 4
  %116 = fsub float %114, %115
  %117 = call float @llvm.fmuladd.f32(float %111, float %116, float %110)
  store float %117, ptr %16, align 4
  %118 = load ptr, ptr %9, align 8
  %119 = getelementptr inbounds %struct.stbtt__active_edge, ptr %118, i32 0, i32 5
  %120 = load float, ptr %119, align 8
  store float %120, ptr %18, align 4
  br label %124

121:                                              ; preds = %91
  %122 = load float, ptr %13, align 4
  store float %122, ptr %16, align 4
  %123 = load float, ptr %10, align 4
  store float %123, ptr %18, align 4
  br label %124

124:                                              ; preds = %121, %109
  %125 = load ptr, ptr %9, align 8
  %126 = getelementptr inbounds %struct.stbtt__active_edge, ptr %125, i32 0, i32 6
  %127 = load float, ptr %126, align 4
  %128 = load float, ptr %11, align 4
  %129 = fcmp olt float %127, %128
  br i1 %129, label %130, label %142

130:                                              ; preds = %124
  %131 = load float, ptr %13, align 4
  %132 = load float, ptr %14, align 4
  %133 = load ptr, ptr %9, align 8
  %134 = getelementptr inbounds %struct.stbtt__active_edge, ptr %133, i32 0, i32 6
  %135 = load float, ptr %134, align 4
  %136 = load float, ptr %10, align 4
  %137 = fsub float %135, %136
  %138 = call float @llvm.fmuladd.f32(float %132, float %137, float %131)
  store float %138, ptr %17, align 4
  %139 = load ptr, ptr %9, align 8
  %140 = getelementptr inbounds %struct.stbtt__active_edge, ptr %139, i32 0, i32 6
  %141 = load float, ptr %140, align 4
  store float %141, ptr %19, align 4
  br label %145

142:                                              ; preds = %124
  %143 = load float, ptr %15, align 4
  store float %143, ptr %17, align 4
  %144 = load float, ptr %11, align 4
  store float %144, ptr %19, align 4
  br label %145

145:                                              ; preds = %142, %130
  %146 = load float, ptr %16, align 4
  %147 = fcmp oge float %146, 0.000000e+00
  br i1 %147, label %148, label %356

148:                                              ; preds = %145
  %149 = load float, ptr %17, align 4
  %150 = fcmp oge float %149, 0.000000e+00
  br i1 %150, label %151, label %356

151:                                              ; preds = %148
  %152 = load float, ptr %16, align 4
  %153 = load i32, ptr %8, align 4
  %154 = sitofp i32 %153 to float
  %155 = fcmp olt float %152, %154
  br i1 %155, label %156, label %356

156:                                              ; preds = %151
  %157 = load float, ptr %17, align 4
  %158 = load i32, ptr %8, align 4
  %159 = sitofp i32 %158 to float
  %160 = fcmp olt float %157, %159
  br i1 %160, label %161, label %356

161:                                              ; preds = %156
  %162 = load float, ptr %16, align 4
  %163 = fptosi float %162 to i32
  %164 = load float, ptr %17, align 4
  %165 = fptosi float %164 to i32
  %166 = icmp eq i32 %163, %165
  br i1 %166, label %167, label %200

167:                                              ; preds = %161
  %168 = load float, ptr %16, align 4
  %169 = fptosi float %168 to i32
  store i32 %169, ptr %22, align 4
  %170 = load float, ptr %19, align 4
  %171 = load float, ptr %18, align 4
  %172 = fsub float %170, %171
  %173 = load ptr, ptr %9, align 8
  %174 = getelementptr inbounds %struct.stbtt__active_edge, ptr %173, i32 0, i32 4
  %175 = load float, ptr %174, align 4
  %176 = fmul float %172, %175
  store float %176, ptr %21, align 4
  %177 = load float, ptr %21, align 4
  %178 = load float, ptr %16, align 4
  %179 = load i32, ptr %22, align 4
  %180 = sitofp i32 %179 to float
  %181 = fadd float %180, 1.000000e+00
  %182 = load float, ptr %17, align 4
  %183 = load i32, ptr %22, align 4
  %184 = sitofp i32 %183 to float
  %185 = fadd float %184, 1.000000e+00
  %186 = call float @stbtt__position_trapezoid_area(float noundef %177, float noundef %178, float noundef %181, float noundef %182, float noundef %185) #5
  %187 = load ptr, ptr %6, align 8
  %188 = load i32, ptr %22, align 4
  %189 = sext i32 %188 to i64
  %190 = getelementptr inbounds float, ptr %187, i64 %189
  %191 = load float, ptr %190, align 4
  %192 = fadd float %191, %186
  store float %192, ptr %190, align 4
  %193 = load float, ptr %21, align 4
  %194 = load ptr, ptr %7, align 8
  %195 = load i32, ptr %22, align 4
  %196 = sext i32 %195 to i64
  %197 = getelementptr inbounds float, ptr %194, i64 %196
  %198 = load float, ptr %197, align 4
  %199 = fadd float %198, %193
  store float %199, ptr %197, align 4
  br label %355

200:                                              ; preds = %161
  %201 = load float, ptr %16, align 4
  %202 = load float, ptr %17, align 4
  %203 = fcmp ogt float %201, %202
  br i1 %203, label %204, label %228

204:                                              ; preds = %200
  %205 = load float, ptr %11, align 4
  %206 = load float, ptr %18, align 4
  %207 = load float, ptr %10, align 4
  %208 = fsub float %206, %207
  %209 = fsub float %205, %208
  store float %209, ptr %18, align 4
  %210 = load float, ptr %11, align 4
  %211 = load float, ptr %19, align 4
  %212 = load float, ptr %10, align 4
  %213 = fsub float %211, %212
  %214 = fsub float %210, %213
  store float %214, ptr %19, align 4
  %215 = load float, ptr %18, align 4
  store float %215, ptr %31, align 4
  %216 = load float, ptr %19, align 4
  store float %216, ptr %18, align 4
  %217 = load float, ptr %31, align 4
  store float %217, ptr %19, align 4
  %218 = load float, ptr %17, align 4
  store float %218, ptr %31, align 4
  %219 = load float, ptr %16, align 4
  store float %219, ptr %17, align 4
  %220 = load float, ptr %31, align 4
  store float %220, ptr %16, align 4
  %221 = load float, ptr %14, align 4
  %222 = fneg float %221
  store float %222, ptr %14, align 4
  %223 = load float, ptr %20, align 4
  %224 = fneg float %223
  store float %224, ptr %20, align 4
  %225 = load float, ptr %13, align 4
  store float %225, ptr %31, align 4
  %226 = load float, ptr %15, align 4
  store float %226, ptr %13, align 4
  %227 = load float, ptr %31, align 4
  store float %227, ptr %15, align 4
  br label %228

228:                                              ; preds = %204, %200
  %229 = load float, ptr %16, align 4
  %230 = fptosi float %229 to i32
  store i32 %230, ptr %24, align 4
  %231 = load float, ptr %17, align 4
  %232 = fptosi float %231 to i32
  store i32 %232, ptr %25, align 4
  %233 = load float, ptr %10, align 4
  %234 = load float, ptr %20, align 4
  %235 = load i32, ptr %24, align 4
  %236 = add nsw i32 %235, 1
  %237 = sitofp i32 %236 to float
  %238 = load float, ptr %13, align 4
  %239 = fsub float %237, %238
  %240 = call float @llvm.fmuladd.f32(float %234, float %239, float %233)
  store float %240, ptr %26, align 4
  %241 = load float, ptr %10, align 4
  %242 = load float, ptr %20, align 4
  %243 = load i32, ptr %25, align 4
  %244 = sitofp i32 %243 to float
  %245 = load float, ptr %13, align 4
  %246 = fsub float %244, %245
  %247 = call float @llvm.fmuladd.f32(float %242, float %246, float %241)
  store float %247, ptr %27, align 4
  %248 = load float, ptr %26, align 4
  %249 = load float, ptr %11, align 4
  %250 = fcmp ogt float %248, %249
  br i1 %250, label %251, label %253

251:                                              ; preds = %228
  %252 = load float, ptr %11, align 4
  store float %252, ptr %26, align 4
  br label %253

253:                                              ; preds = %251, %228
  %254 = load ptr, ptr %9, align 8
  %255 = getelementptr inbounds %struct.stbtt__active_edge, ptr %254, i32 0, i32 4
  %256 = load float, ptr %255, align 4
  store float %256, ptr %29, align 4
  %257 = load float, ptr %29, align 4
  %258 = load float, ptr %26, align 4
  %259 = load float, ptr %18, align 4
  %260 = fsub float %258, %259
  %261 = fmul float %257, %260
  store float %261, ptr %30, align 4
  %262 = load float, ptr %30, align 4
  %263 = load i32, ptr %24, align 4
  %264 = add nsw i32 %263, 1
  %265 = sitofp i32 %264 to float
  %266 = load float, ptr %16, align 4
  %267 = fsub float %265, %266
  %268 = call float @stbtt__sized_triangle_area(float noundef %262, float noundef %267) #5
  %269 = load ptr, ptr %6, align 8
  %270 = load i32, ptr %24, align 4
  %271 = sext i32 %270 to i64
  %272 = getelementptr inbounds float, ptr %269, i64 %271
  %273 = load float, ptr %272, align 4
  %274 = fadd float %273, %268
  store float %274, ptr %272, align 4
  %275 = load float, ptr %27, align 4
  %276 = load float, ptr %11, align 4
  %277 = fcmp ogt float %275, %276
  br i1 %277, label %278, label %294

278:                                              ; preds = %253
  %279 = load i32, ptr %25, align 4
  %280 = load i32, ptr %24, align 4
  %281 = add nsw i32 %280, 1
  %282 = sub nsw i32 %279, %281
  store i32 %282, ptr %32, align 4
  %283 = load float, ptr %11, align 4
  store float %283, ptr %27, align 4
  %284 = load i32, ptr %32, align 4
  %285 = icmp ne i32 %284, 0
  br i1 %285, label %286, label %293

286:                                              ; preds = %278
  %287 = load float, ptr %27, align 4
  %288 = load float, ptr %26, align 4
  %289 = fsub float %287, %288
  %290 = load i32, ptr %32, align 4
  %291 = sitofp i32 %290 to float
  %292 = fdiv float %289, %291
  store float %292, ptr %20, align 4
  br label %293

293:                                              ; preds = %286, %278
  br label %294

294:                                              ; preds = %293, %253
  %295 = load float, ptr %29, align 4
  %296 = load float, ptr %20, align 4
  %297 = fmul float %295, %296
  %298 = fmul float %297, 1.000000e+00
  store float %298, ptr %28, align 4
  %299 = load i32, ptr %24, align 4
  %300 = add nsw i32 %299, 1
  store i32 %300, ptr %23, align 4
  br label %301

301:                                              ; preds = %319, %294
  %302 = load i32, ptr %23, align 4
  %303 = load i32, ptr %25, align 4
  %304 = icmp slt i32 %302, %303
  br i1 %304, label %305, label %322

305:                                              ; preds = %301
  %306 = load float, ptr %30, align 4
  %307 = load float, ptr %28, align 4
  %308 = fdiv float %307, 2.000000e+00
  %309 = fadd float %306, %308
  %310 = load ptr, ptr %6, align 8
  %311 = load i32, ptr %23, align 4
  %312 = sext i32 %311 to i64
  %313 = getelementptr inbounds float, ptr %310, i64 %312
  %314 = load float, ptr %313, align 4
  %315 = fadd float %314, %309
  store float %315, ptr %313, align 4
  %316 = load float, ptr %28, align 4
  %317 = load float, ptr %30, align 4
  %318 = fadd float %317, %316
  store float %318, ptr %30, align 4
  br label %319

319:                                              ; preds = %305
  %320 = load i32, ptr %23, align 4
  %321 = add nsw i32 %320, 1
  store i32 %321, ptr %23, align 4
  br label %301, !llvm.loop !83

322:                                              ; preds = %301
  %323 = load float, ptr %30, align 4
  %324 = load float, ptr %29, align 4
  %325 = load float, ptr %19, align 4
  %326 = load float, ptr %27, align 4
  %327 = fsub float %325, %326
  %328 = load i32, ptr %25, align 4
  %329 = sitofp i32 %328 to float
  %330 = load i32, ptr %25, align 4
  %331 = sitofp i32 %330 to float
  %332 = fadd float %331, 1.000000e+00
  %333 = load float, ptr %17, align 4
  %334 = load i32, ptr %25, align 4
  %335 = sitofp i32 %334 to float
  %336 = fadd float %335, 1.000000e+00
  %337 = call float @stbtt__position_trapezoid_area(float noundef %327, float noundef %329, float noundef %332, float noundef %333, float noundef %336) #5
  %338 = call float @llvm.fmuladd.f32(float %324, float %337, float %323)
  %339 = load ptr, ptr %6, align 8
  %340 = load i32, ptr %25, align 4
  %341 = sext i32 %340 to i64
  %342 = getelementptr inbounds float, ptr %339, i64 %341
  %343 = load float, ptr %342, align 4
  %344 = fadd float %343, %338
  store float %344, ptr %342, align 4
  %345 = load float, ptr %29, align 4
  %346 = load float, ptr %19, align 4
  %347 = load float, ptr %18, align 4
  %348 = fsub float %346, %347
  %349 = load ptr, ptr %7, align 8
  %350 = load i32, ptr %25, align 4
  %351 = sext i32 %350 to i64
  %352 = getelementptr inbounds float, ptr %349, i64 %351
  %353 = load float, ptr %352, align 4
  %354 = call float @llvm.fmuladd.f32(float %345, float %348, float %353)
  store float %354, ptr %352, align 4
  br label %355

355:                                              ; preds = %322, %167
  br label %556

356:                                              ; preds = %156, %151, %148, %145
  store i32 0, ptr %33, align 4
  br label %357

357:                                              ; preds = %552, %356
  %358 = load i32, ptr %33, align 4
  %359 = load i32, ptr %8, align 4
  %360 = icmp slt i32 %358, %359
  br i1 %360, label %361, label %555

361:                                              ; preds = %357
  %362 = load float, ptr %10, align 4
  store float %362, ptr %34, align 4
  %363 = load i32, ptr %33, align 4
  %364 = sitofp i32 %363 to float
  store float %364, ptr %35, align 4
  %365 = load i32, ptr %33, align 4
  %366 = add nsw i32 %365, 1
  %367 = sitofp i32 %366 to float
  store float %367, ptr %36, align 4
  %368 = load float, ptr %15, align 4
  store float %368, ptr %37, align 4
  %369 = load float, ptr %11, align 4
  store float %369, ptr %38, align 4
  %370 = load i32, ptr %33, align 4
  %371 = sitofp i32 %370 to float
  %372 = load float, ptr %13, align 4
  %373 = fsub float %371, %372
  %374 = load float, ptr %14, align 4
  %375 = fdiv float %373, %374
  %376 = load float, ptr %10, align 4
  %377 = fadd float %375, %376
  store float %377, ptr %39, align 4
  %378 = load i32, ptr %33, align 4
  %379 = add nsw i32 %378, 1
  %380 = sitofp i32 %379 to float
  %381 = load float, ptr %13, align 4
  %382 = fsub float %380, %381
  %383 = load float, ptr %14, align 4
  %384 = fdiv float %382, %383
  %385 = load float, ptr %10, align 4
  %386 = fadd float %384, %385
  store float %386, ptr %40, align 4
  %387 = load float, ptr %13, align 4
  %388 = load float, ptr %35, align 4
  %389 = fcmp olt float %387, %388
  br i1 %389, label %390, label %416

390:                                              ; preds = %361
  %391 = load float, ptr %37, align 4
  %392 = load float, ptr %36, align 4
  %393 = fcmp ogt float %391, %392
  br i1 %393, label %394, label %416

394:                                              ; preds = %390
  %395 = load ptr, ptr %6, align 8
  %396 = load i32, ptr %33, align 4
  %397 = load ptr, ptr %9, align 8
  %398 = load float, ptr %13, align 4
  %399 = load float, ptr %34, align 4
  %400 = load float, ptr %35, align 4
  %401 = load float, ptr %39, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %395, i32 noundef %396, ptr noundef %397, float noundef %398, float noundef %399, float noundef %400, float noundef %401) #5
  %402 = load ptr, ptr %6, align 8
  %403 = load i32, ptr %33, align 4
  %404 = load ptr, ptr %9, align 8
  %405 = load float, ptr %35, align 4
  %406 = load float, ptr %39, align 4
  %407 = load float, ptr %36, align 4
  %408 = load float, ptr %40, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %402, i32 noundef %403, ptr noundef %404, float noundef %405, float noundef %406, float noundef %407, float noundef %408) #5
  %409 = load ptr, ptr %6, align 8
  %410 = load i32, ptr %33, align 4
  %411 = load ptr, ptr %9, align 8
  %412 = load float, ptr %36, align 4
  %413 = load float, ptr %40, align 4
  %414 = load float, ptr %37, align 4
  %415 = load float, ptr %38, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %409, i32 noundef %410, ptr noundef %411, float noundef %412, float noundef %413, float noundef %414, float noundef %415) #5
  br label %551

416:                                              ; preds = %390, %361
  %417 = load float, ptr %37, align 4
  %418 = load float, ptr %35, align 4
  %419 = fcmp olt float %417, %418
  br i1 %419, label %420, label %446

420:                                              ; preds = %416
  %421 = load float, ptr %13, align 4
  %422 = load float, ptr %36, align 4
  %423 = fcmp ogt float %421, %422
  br i1 %423, label %424, label %446

424:                                              ; preds = %420
  %425 = load ptr, ptr %6, align 8
  %426 = load i32, ptr %33, align 4
  %427 = load ptr, ptr %9, align 8
  %428 = load float, ptr %13, align 4
  %429 = load float, ptr %34, align 4
  %430 = load float, ptr %36, align 4
  %431 = load float, ptr %40, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %425, i32 noundef %426, ptr noundef %427, float noundef %428, float noundef %429, float noundef %430, float noundef %431) #5
  %432 = load ptr, ptr %6, align 8
  %433 = load i32, ptr %33, align 4
  %434 = load ptr, ptr %9, align 8
  %435 = load float, ptr %36, align 4
  %436 = load float, ptr %40, align 4
  %437 = load float, ptr %35, align 4
  %438 = load float, ptr %39, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %432, i32 noundef %433, ptr noundef %434, float noundef %435, float noundef %436, float noundef %437, float noundef %438) #5
  %439 = load ptr, ptr %6, align 8
  %440 = load i32, ptr %33, align 4
  %441 = load ptr, ptr %9, align 8
  %442 = load float, ptr %35, align 4
  %443 = load float, ptr %39, align 4
  %444 = load float, ptr %37, align 4
  %445 = load float, ptr %38, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %439, i32 noundef %440, ptr noundef %441, float noundef %442, float noundef %443, float noundef %444, float noundef %445) #5
  br label %550

446:                                              ; preds = %420, %416
  %447 = load float, ptr %13, align 4
  %448 = load float, ptr %35, align 4
  %449 = fcmp olt float %447, %448
  br i1 %449, label %450, label %469

450:                                              ; preds = %446
  %451 = load float, ptr %37, align 4
  %452 = load float, ptr %35, align 4
  %453 = fcmp ogt float %451, %452
  br i1 %453, label %454, label %469

454:                                              ; preds = %450
  %455 = load ptr, ptr %6, align 8
  %456 = load i32, ptr %33, align 4
  %457 = load ptr, ptr %9, align 8
  %458 = load float, ptr %13, align 4
  %459 = load float, ptr %34, align 4
  %460 = load float, ptr %35, align 4
  %461 = load float, ptr %39, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %455, i32 noundef %456, ptr noundef %457, float noundef %458, float noundef %459, float noundef %460, float noundef %461) #5
  %462 = load ptr, ptr %6, align 8
  %463 = load i32, ptr %33, align 4
  %464 = load ptr, ptr %9, align 8
  %465 = load float, ptr %35, align 4
  %466 = load float, ptr %39, align 4
  %467 = load float, ptr %37, align 4
  %468 = load float, ptr %38, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %462, i32 noundef %463, ptr noundef %464, float noundef %465, float noundef %466, float noundef %467, float noundef %468) #5
  br label %549

469:                                              ; preds = %450, %446
  %470 = load float, ptr %37, align 4
  %471 = load float, ptr %35, align 4
  %472 = fcmp olt float %470, %471
  br i1 %472, label %473, label %492

473:                                              ; preds = %469
  %474 = load float, ptr %13, align 4
  %475 = load float, ptr %35, align 4
  %476 = fcmp ogt float %474, %475
  br i1 %476, label %477, label %492

477:                                              ; preds = %473
  %478 = load ptr, ptr %6, align 8
  %479 = load i32, ptr %33, align 4
  %480 = load ptr, ptr %9, align 8
  %481 = load float, ptr %13, align 4
  %482 = load float, ptr %34, align 4
  %483 = load float, ptr %35, align 4
  %484 = load float, ptr %39, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %478, i32 noundef %479, ptr noundef %480, float noundef %481, float noundef %482, float noundef %483, float noundef %484) #5
  %485 = load ptr, ptr %6, align 8
  %486 = load i32, ptr %33, align 4
  %487 = load ptr, ptr %9, align 8
  %488 = load float, ptr %35, align 4
  %489 = load float, ptr %39, align 4
  %490 = load float, ptr %37, align 4
  %491 = load float, ptr %38, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %485, i32 noundef %486, ptr noundef %487, float noundef %488, float noundef %489, float noundef %490, float noundef %491) #5
  br label %548

492:                                              ; preds = %473, %469
  %493 = load float, ptr %13, align 4
  %494 = load float, ptr %36, align 4
  %495 = fcmp olt float %493, %494
  br i1 %495, label %496, label %515

496:                                              ; preds = %492
  %497 = load float, ptr %37, align 4
  %498 = load float, ptr %36, align 4
  %499 = fcmp ogt float %497, %498
  br i1 %499, label %500, label %515

500:                                              ; preds = %496
  %501 = load ptr, ptr %6, align 8
  %502 = load i32, ptr %33, align 4
  %503 = load ptr, ptr %9, align 8
  %504 = load float, ptr %13, align 4
  %505 = load float, ptr %34, align 4
  %506 = load float, ptr %36, align 4
  %507 = load float, ptr %40, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %501, i32 noundef %502, ptr noundef %503, float noundef %504, float noundef %505, float noundef %506, float noundef %507) #5
  %508 = load ptr, ptr %6, align 8
  %509 = load i32, ptr %33, align 4
  %510 = load ptr, ptr %9, align 8
  %511 = load float, ptr %36, align 4
  %512 = load float, ptr %40, align 4
  %513 = load float, ptr %37, align 4
  %514 = load float, ptr %38, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %508, i32 noundef %509, ptr noundef %510, float noundef %511, float noundef %512, float noundef %513, float noundef %514) #5
  br label %547

515:                                              ; preds = %496, %492
  %516 = load float, ptr %37, align 4
  %517 = load float, ptr %36, align 4
  %518 = fcmp olt float %516, %517
  br i1 %518, label %519, label %538

519:                                              ; preds = %515
  %520 = load float, ptr %13, align 4
  %521 = load float, ptr %36, align 4
  %522 = fcmp ogt float %520, %521
  br i1 %522, label %523, label %538

523:                                              ; preds = %519
  %524 = load ptr, ptr %6, align 8
  %525 = load i32, ptr %33, align 4
  %526 = load ptr, ptr %9, align 8
  %527 = load float, ptr %13, align 4
  %528 = load float, ptr %34, align 4
  %529 = load float, ptr %36, align 4
  %530 = load float, ptr %40, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %524, i32 noundef %525, ptr noundef %526, float noundef %527, float noundef %528, float noundef %529, float noundef %530) #5
  %531 = load ptr, ptr %6, align 8
  %532 = load i32, ptr %33, align 4
  %533 = load ptr, ptr %9, align 8
  %534 = load float, ptr %36, align 4
  %535 = load float, ptr %40, align 4
  %536 = load float, ptr %37, align 4
  %537 = load float, ptr %38, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %531, i32 noundef %532, ptr noundef %533, float noundef %534, float noundef %535, float noundef %536, float noundef %537) #5
  br label %546

538:                                              ; preds = %519, %515
  %539 = load ptr, ptr %6, align 8
  %540 = load i32, ptr %33, align 4
  %541 = load ptr, ptr %9, align 8
  %542 = load float, ptr %13, align 4
  %543 = load float, ptr %34, align 4
  %544 = load float, ptr %37, align 4
  %545 = load float, ptr %38, align 4
  call void @stbtt__handle_clipped_edge(ptr noundef %539, i32 noundef %540, ptr noundef %541, float noundef %542, float noundef %543, float noundef %544, float noundef %545) #5
  br label %546

546:                                              ; preds = %538, %523
  br label %547

547:                                              ; preds = %546, %500
  br label %548

548:                                              ; preds = %547, %477
  br label %549

549:                                              ; preds = %548, %454
  br label %550

550:                                              ; preds = %549, %424
  br label %551

551:                                              ; preds = %550, %394
  br label %552

552:                                              ; preds = %551
  %553 = load i32, ptr %33, align 4
  %554 = add nsw i32 %553, 1
  store i32 %554, ptr %33, align 4
  br label %357, !llvm.loop !84

555:                                              ; preds = %357
  br label %556

556:                                              ; preds = %555, %355
  br label %557

557:                                              ; preds = %556, %90
  %558 = load ptr, ptr %9, align 8
  %559 = getelementptr inbounds %struct.stbtt__active_edge, ptr %558, i32 0, i32 0
  %560 = load ptr, ptr %559, align 8
  store ptr %560, ptr %9, align 8
  br label %43, !llvm.loop !85

561:                                              ; preds = %43
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__hheap_cleanup(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = getelementptr inbounds %struct.stbtt__hheap, ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  store ptr %9, ptr %5, align 8
  br label %10

10:                                               ; preds = %13, %2
  %11 = load ptr, ptr %5, align 8
  %12 = icmp ne ptr %11, null
  br i1 %12, label %13, label %20

13:                                               ; preds = %10
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds %struct.stbtt__hheap_chunk, ptr %14, i32 0, i32 0
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr %6, align 8
  %17 = load ptr, ptr %4, align 8
  %18 = load ptr, ptr %5, align 8
  call void @free(ptr noundef %18) #5
  %19 = load ptr, ptr %6, align 8
  store ptr %19, ptr %5, align 8
  br label %10, !llvm.loop !86

20:                                               ; preds = %10
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @stbtt__hheap_alloc(ptr noundef %0, i64 noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store i64 %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds %struct.stbtt__hheap, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = icmp ne ptr %13, null
  br i1 %14, label %15, label %24

15:                                               ; preds = %3
  %16 = load ptr, ptr %5, align 8
  %17 = getelementptr inbounds %struct.stbtt__hheap, ptr %16, i32 0, i32 1
  %18 = load ptr, ptr %17, align 8
  store ptr %18, ptr %8, align 8
  %19 = load ptr, ptr %8, align 8
  %20 = load ptr, ptr %19, align 8
  %21 = load ptr, ptr %5, align 8
  %22 = getelementptr inbounds %struct.stbtt__hheap, ptr %21, i32 0, i32 1
  store ptr %20, ptr %22, align 8
  %23 = load ptr, ptr %8, align 8
  store ptr %23, ptr %4, align 8
  br label %78

24:                                               ; preds = %3
  %25 = load ptr, ptr %5, align 8
  %26 = getelementptr inbounds %struct.stbtt__hheap, ptr %25, i32 0, i32 2
  %27 = load i32, ptr %26, align 8
  %28 = icmp eq i32 %27, 0
  br i1 %28, label %29, label %62

29:                                               ; preds = %24
  %30 = load i64, ptr %6, align 8
  %31 = icmp ult i64 %30, 32
  br i1 %31, label %32, label %33

32:                                               ; preds = %29
  br label %38

33:                                               ; preds = %29
  %34 = load i64, ptr %6, align 8
  %35 = icmp ult i64 %34, 128
  %36 = zext i1 %35 to i64
  %37 = select i1 %35, i32 800, i32 100
  br label %38

38:                                               ; preds = %33, %32
  %39 = phi i32 [ 2000, %32 ], [ %37, %33 ]
  store i32 %39, ptr %9, align 4
  %40 = load ptr, ptr %7, align 8
  %41 = load i64, ptr %6, align 8
  %42 = load i32, ptr %9, align 4
  %43 = sext i32 %42 to i64
  %44 = mul i64 %41, %43
  %45 = add i64 8, %44
  %46 = call ptr @malloc(i64 noundef %45) #5
  store ptr %46, ptr %10, align 8
  %47 = load ptr, ptr %10, align 8
  %48 = icmp eq ptr %47, null
  br i1 %48, label %49, label %50

49:                                               ; preds = %38
  store ptr null, ptr %4, align 8
  br label %78

50:                                               ; preds = %38
  %51 = load ptr, ptr %5, align 8
  %52 = getelementptr inbounds %struct.stbtt__hheap, ptr %51, i32 0, i32 0
  %53 = load ptr, ptr %52, align 8
  %54 = load ptr, ptr %10, align 8
  %55 = getelementptr inbounds %struct.stbtt__hheap_chunk, ptr %54, i32 0, i32 0
  store ptr %53, ptr %55, align 8
  %56 = load ptr, ptr %10, align 8
  %57 = load ptr, ptr %5, align 8
  %58 = getelementptr inbounds %struct.stbtt__hheap, ptr %57, i32 0, i32 0
  store ptr %56, ptr %58, align 8
  %59 = load i32, ptr %9, align 4
  %60 = load ptr, ptr %5, align 8
  %61 = getelementptr inbounds %struct.stbtt__hheap, ptr %60, i32 0, i32 2
  store i32 %59, ptr %61, align 8
  br label %62

62:                                               ; preds = %50, %24
  %63 = load ptr, ptr %5, align 8
  %64 = getelementptr inbounds %struct.stbtt__hheap, ptr %63, i32 0, i32 2
  %65 = load i32, ptr %64, align 8
  %66 = add nsw i32 %65, -1
  store i32 %66, ptr %64, align 8
  %67 = load ptr, ptr %5, align 8
  %68 = getelementptr inbounds %struct.stbtt__hheap, ptr %67, i32 0, i32 0
  %69 = load ptr, ptr %68, align 8
  %70 = getelementptr inbounds i8, ptr %69, i64 8
  %71 = load i64, ptr %6, align 8
  %72 = load ptr, ptr %5, align 8
  %73 = getelementptr inbounds %struct.stbtt__hheap, ptr %72, i32 0, i32 2
  %74 = load i32, ptr %73, align 8
  %75 = sext i32 %74 to i64
  %76 = mul i64 %71, %75
  %77 = getelementptr inbounds i8, ptr %70, i64 %76
  store ptr %77, ptr %4, align 8
  br label %78

78:                                               ; preds = %62, %49, %15
  %79 = load ptr, ptr %4, align 8
  ret ptr %79
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbtt__handle_clipped_edge(ptr noundef %0, i32 noundef %1, ptr noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store ptr %2, ptr %10, align 8
  store float %3, ptr %11, align 4
  store float %4, ptr %12, align 4
  store float %5, ptr %13, align 4
  store float %6, ptr %14, align 4
  %15 = load float, ptr %12, align 4
  %16 = load float, ptr %14, align 4
  %17 = fcmp oeq float %15, %16
  br i1 %17, label %18, label %19

18:                                               ; preds = %7
  br label %175

19:                                               ; preds = %7
  %20 = load float, ptr %12, align 4
  %21 = load ptr, ptr %10, align 8
  %22 = getelementptr inbounds %struct.stbtt__active_edge, ptr %21, i32 0, i32 6
  %23 = load float, ptr %22, align 4
  %24 = fcmp ogt float %20, %23
  br i1 %24, label %25, label %26

25:                                               ; preds = %19
  br label %175

26:                                               ; preds = %19
  %27 = load float, ptr %14, align 4
  %28 = load ptr, ptr %10, align 8
  %29 = getelementptr inbounds %struct.stbtt__active_edge, ptr %28, i32 0, i32 5
  %30 = load float, ptr %29, align 8
  %31 = fcmp olt float %27, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %26
  br label %175

33:                                               ; preds = %26
  %34 = load float, ptr %12, align 4
  %35 = load ptr, ptr %10, align 8
  %36 = getelementptr inbounds %struct.stbtt__active_edge, ptr %35, i32 0, i32 5
  %37 = load float, ptr %36, align 8
  %38 = fcmp olt float %34, %37
  br i1 %38, label %39, label %58

39:                                               ; preds = %33
  %40 = load float, ptr %13, align 4
  %41 = load float, ptr %11, align 4
  %42 = fsub float %40, %41
  %43 = load ptr, ptr %10, align 8
  %44 = getelementptr inbounds %struct.stbtt__active_edge, ptr %43, i32 0, i32 5
  %45 = load float, ptr %44, align 8
  %46 = load float, ptr %12, align 4
  %47 = fsub float %45, %46
  %48 = fmul float %42, %47
  %49 = load float, ptr %14, align 4
  %50 = load float, ptr %12, align 4
  %51 = fsub float %49, %50
  %52 = fdiv float %48, %51
  %53 = load float, ptr %11, align 4
  %54 = fadd float %53, %52
  store float %54, ptr %11, align 4
  %55 = load ptr, ptr %10, align 8
  %56 = getelementptr inbounds %struct.stbtt__active_edge, ptr %55, i32 0, i32 5
  %57 = load float, ptr %56, align 8
  store float %57, ptr %12, align 4
  br label %58

58:                                               ; preds = %39, %33
  %59 = load float, ptr %14, align 4
  %60 = load ptr, ptr %10, align 8
  %61 = getelementptr inbounds %struct.stbtt__active_edge, ptr %60, i32 0, i32 6
  %62 = load float, ptr %61, align 4
  %63 = fcmp ogt float %59, %62
  br i1 %63, label %64, label %83

64:                                               ; preds = %58
  %65 = load float, ptr %13, align 4
  %66 = load float, ptr %11, align 4
  %67 = fsub float %65, %66
  %68 = load ptr, ptr %10, align 8
  %69 = getelementptr inbounds %struct.stbtt__active_edge, ptr %68, i32 0, i32 6
  %70 = load float, ptr %69, align 4
  %71 = load float, ptr %14, align 4
  %72 = fsub float %70, %71
  %73 = fmul float %67, %72
  %74 = load float, ptr %14, align 4
  %75 = load float, ptr %12, align 4
  %76 = fsub float %74, %75
  %77 = fdiv float %73, %76
  %78 = load float, ptr %13, align 4
  %79 = fadd float %78, %77
  store float %79, ptr %13, align 4
  %80 = load ptr, ptr %10, align 8
  %81 = getelementptr inbounds %struct.stbtt__active_edge, ptr %80, i32 0, i32 6
  %82 = load float, ptr %81, align 4
  store float %82, ptr %14, align 4
  br label %83

83:                                               ; preds = %64, %58
  %84 = load float, ptr %11, align 4
  %85 = load i32, ptr %9, align 4
  %86 = sitofp i32 %85 to float
  %87 = fcmp oeq float %84, %86
  br i1 %87, label %88, label %89

88:                                               ; preds = %83
  br label %113

89:                                               ; preds = %83
  %90 = load float, ptr %11, align 4
  %91 = load i32, ptr %9, align 4
  %92 = add nsw i32 %91, 1
  %93 = sitofp i32 %92 to float
  %94 = fcmp oeq float %90, %93
  br i1 %94, label %95, label %96

95:                                               ; preds = %89
  br label %112

96:                                               ; preds = %89
  %97 = load float, ptr %11, align 4
  %98 = load i32, ptr %9, align 4
  %99 = sitofp i32 %98 to float
  %100 = fcmp ole float %97, %99
  br i1 %100, label %101, label %102

101:                                              ; preds = %96
  br label %111

102:                                              ; preds = %96
  %103 = load float, ptr %11, align 4
  %104 = load i32, ptr %9, align 4
  %105 = add nsw i32 %104, 1
  %106 = sitofp i32 %105 to float
  %107 = fcmp oge float %103, %106
  br i1 %107, label %108, label %109

108:                                              ; preds = %102
  br label %110

109:                                              ; preds = %102
  br label %110

110:                                              ; preds = %109, %108
  br label %111

111:                                              ; preds = %110, %101
  br label %112

112:                                              ; preds = %111, %95
  br label %113

113:                                              ; preds = %112, %88
  %114 = load float, ptr %11, align 4
  %115 = load i32, ptr %9, align 4
  %116 = sitofp i32 %115 to float
  %117 = fcmp ole float %114, %116
  br i1 %117, label %118, label %136

118:                                              ; preds = %113
  %119 = load float, ptr %13, align 4
  %120 = load i32, ptr %9, align 4
  %121 = sitofp i32 %120 to float
  %122 = fcmp ole float %119, %121
  br i1 %122, label %123, label %136

123:                                              ; preds = %118
  %124 = load ptr, ptr %10, align 8
  %125 = getelementptr inbounds %struct.stbtt__active_edge, ptr %124, i32 0, i32 4
  %126 = load float, ptr %125, align 4
  %127 = load float, ptr %14, align 4
  %128 = load float, ptr %12, align 4
  %129 = fsub float %127, %128
  %130 = load ptr, ptr %8, align 8
  %131 = load i32, ptr %9, align 4
  %132 = sext i32 %131 to i64
  %133 = getelementptr inbounds float, ptr %130, i64 %132
  %134 = load float, ptr %133, align 4
  %135 = call float @llvm.fmuladd.f32(float %126, float %129, float %134)
  store float %135, ptr %133, align 4
  br label %175

136:                                              ; preds = %118, %113
  %137 = load float, ptr %11, align 4
  %138 = load i32, ptr %9, align 4
  %139 = add nsw i32 %138, 1
  %140 = sitofp i32 %139 to float
  %141 = fcmp oge float %137, %140
  br i1 %141, label %142, label %149

142:                                              ; preds = %136
  %143 = load float, ptr %13, align 4
  %144 = load i32, ptr %9, align 4
  %145 = add nsw i32 %144, 1
  %146 = sitofp i32 %145 to float
  %147 = fcmp oge float %143, %146
  br i1 %147, label %148, label %149

148:                                              ; preds = %142
  br label %174

149:                                              ; preds = %142, %136
  %150 = load ptr, ptr %10, align 8
  %151 = getelementptr inbounds %struct.stbtt__active_edge, ptr %150, i32 0, i32 4
  %152 = load float, ptr %151, align 4
  %153 = load float, ptr %14, align 4
  %154 = load float, ptr %12, align 4
  %155 = fsub float %153, %154
  %156 = fmul float %152, %155
  %157 = load float, ptr %11, align 4
  %158 = load i32, ptr %9, align 4
  %159 = sitofp i32 %158 to float
  %160 = fsub float %157, %159
  %161 = load float, ptr %13, align 4
  %162 = load i32, ptr %9, align 4
  %163 = sitofp i32 %162 to float
  %164 = fsub float %161, %163
  %165 = fadd float %160, %164
  %166 = fdiv float %165, 2.000000e+00
  %167 = fsub float 1.000000e+00, %166
  %168 = load ptr, ptr %8, align 8
  %169 = load i32, ptr %9, align 4
  %170 = sext i32 %169 to i64
  %171 = getelementptr inbounds float, ptr %168, i64 %170
  %172 = load float, ptr %171, align 4
  %173 = call float @llvm.fmuladd.f32(float %156, float %167, float %172)
  store float %173, ptr %171, align 4
  br label %174

174:                                              ; preds = %149, %148
  br label %175

175:                                              ; preds = %18, %25, %32, %174, %123
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stbtt__position_trapezoid_area(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4) #0 {
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  store float %0, ptr %6, align 4
  store float %1, ptr %7, align 4
  store float %2, ptr %8, align 4
  store float %3, ptr %9, align 4
  store float %4, ptr %10, align 4
  %11 = load float, ptr %6, align 4
  %12 = load float, ptr %8, align 4
  %13 = load float, ptr %7, align 4
  %14 = fsub float %12, %13
  %15 = load float, ptr %10, align 4
  %16 = load float, ptr %9, align 4
  %17 = fsub float %15, %16
  %18 = call float @stbtt__sized_trapezoid_area(float noundef %11, float noundef %14, float noundef %17) #5
  ret float %18
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stbtt__sized_triangle_area(float noundef %0, float noundef %1) #0 {
  %3 = alloca float, align 4
  %4 = alloca float, align 4
  store float %0, ptr %3, align 4
  store float %1, ptr %4, align 4
  %5 = load float, ptr %3, align 4
  %6 = load float, ptr %4, align 4
  %7 = fmul float %5, %6
  %8 = fdiv float %7, 2.000000e+00
  ret float %8
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stbtt__sized_trapezoid_area(float noundef %0, float noundef %1, float noundef %2) #0 {
  %4 = alloca float, align 4
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  store float %0, ptr %4, align 4
  store float %1, ptr %5, align 4
  store float %2, ptr %6, align 4
  %7 = load float, ptr %5, align 4
  %8 = load float, ptr %6, align 4
  %9 = fadd float %7, %8
  %10 = fdiv float %9, 2.000000e+00
  %11 = load float, ptr %4, align 4
  %12 = fmul float %10, %11
  ret float %12
}

declare dso_local double @fmod(double noundef, double noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__equal(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds float, ptr %5, i64 0
  %7 = load float, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds float, ptr %8, i64 0
  %10 = load float, ptr %9, align 4
  %11 = fcmp oeq float %7, %10
  br i1 %11, label %12, label %20

12:                                               ; preds = %2
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds float, ptr %13, i64 1
  %15 = load float, ptr %14, align 4
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds float, ptr %16, i64 1
  %18 = load float, ptr %17, align 4
  %19 = fcmp oeq float %15, %18
  br label %20

20:                                               ; preds = %12, %2
  %21 = phi i1 [ false, %2 ], [ %19, %12 ]
  %22 = zext i1 %21 to i32
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__ray_intersect_bezier(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  %23 = alloca i32, align 4
  %24 = alloca float, align 4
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
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store ptr %2, ptr %10, align 8
  store ptr %3, ptr %11, align 8
  store ptr %4, ptr %12, align 8
  store ptr %5, ptr %13, align 8
  %37 = load ptr, ptr %10, align 8
  %38 = getelementptr inbounds float, ptr %37, i64 1
  %39 = load float, ptr %38, align 4
  %40 = load ptr, ptr %9, align 8
  %41 = getelementptr inbounds float, ptr %40, i64 0
  %42 = load float, ptr %41, align 4
  %43 = load ptr, ptr %10, align 8
  %44 = getelementptr inbounds float, ptr %43, i64 0
  %45 = load float, ptr %44, align 4
  %46 = load ptr, ptr %9, align 8
  %47 = getelementptr inbounds float, ptr %46, i64 1
  %48 = load float, ptr %47, align 4
  %49 = fmul float %45, %48
  %50 = fneg float %49
  %51 = call float @llvm.fmuladd.f32(float %39, float %42, float %50)
  store float %51, ptr %14, align 4
  %52 = load ptr, ptr %11, align 8
  %53 = getelementptr inbounds float, ptr %52, i64 1
  %54 = load float, ptr %53, align 4
  %55 = load ptr, ptr %9, align 8
  %56 = getelementptr inbounds float, ptr %55, i64 0
  %57 = load float, ptr %56, align 4
  %58 = load ptr, ptr %11, align 8
  %59 = getelementptr inbounds float, ptr %58, i64 0
  %60 = load float, ptr %59, align 4
  %61 = load ptr, ptr %9, align 8
  %62 = getelementptr inbounds float, ptr %61, i64 1
  %63 = load float, ptr %62, align 4
  %64 = fmul float %60, %63
  %65 = fneg float %64
  %66 = call float @llvm.fmuladd.f32(float %54, float %57, float %65)
  store float %66, ptr %15, align 4
  %67 = load ptr, ptr %12, align 8
  %68 = getelementptr inbounds float, ptr %67, i64 1
  %69 = load float, ptr %68, align 4
  %70 = load ptr, ptr %9, align 8
  %71 = getelementptr inbounds float, ptr %70, i64 0
  %72 = load float, ptr %71, align 4
  %73 = load ptr, ptr %12, align 8
  %74 = getelementptr inbounds float, ptr %73, i64 0
  %75 = load float, ptr %74, align 4
  %76 = load ptr, ptr %9, align 8
  %77 = getelementptr inbounds float, ptr %76, i64 1
  %78 = load float, ptr %77, align 4
  %79 = fmul float %75, %78
  %80 = fneg float %79
  %81 = call float @llvm.fmuladd.f32(float %69, float %72, float %80)
  store float %81, ptr %16, align 4
  %82 = load ptr, ptr %8, align 8
  %83 = getelementptr inbounds float, ptr %82, i64 1
  %84 = load float, ptr %83, align 4
  %85 = load ptr, ptr %9, align 8
  %86 = getelementptr inbounds float, ptr %85, i64 0
  %87 = load float, ptr %86, align 4
  %88 = load ptr, ptr %8, align 8
  %89 = getelementptr inbounds float, ptr %88, i64 0
  %90 = load float, ptr %89, align 4
  %91 = load ptr, ptr %9, align 8
  %92 = getelementptr inbounds float, ptr %91, i64 1
  %93 = load float, ptr %92, align 4
  %94 = fmul float %90, %93
  %95 = fneg float %94
  %96 = call float @llvm.fmuladd.f32(float %84, float %87, float %95)
  store float %96, ptr %17, align 4
  %97 = load float, ptr %14, align 4
  %98 = load float, ptr %15, align 4
  %99 = call float @llvm.fmuladd.f32(float -2.000000e+00, float %98, float %97)
  %100 = load float, ptr %16, align 4
  %101 = fadd float %99, %100
  store float %101, ptr %18, align 4
  %102 = load float, ptr %15, align 4
  %103 = load float, ptr %14, align 4
  %104 = fsub float %102, %103
  store float %104, ptr %19, align 4
  %105 = load float, ptr %14, align 4
  %106 = load float, ptr %17, align 4
  %107 = fsub float %105, %106
  store float %107, ptr %20, align 4
  store float 0.000000e+00, ptr %21, align 4
  store float 0.000000e+00, ptr %22, align 4
  store i32 0, ptr %23, align 4
  %108 = load float, ptr %18, align 4
  %109 = fpext float %108 to double
  %110 = fcmp une double %109, 0.000000e+00
  br i1 %110, label %111, label %169

111:                                              ; preds = %6
  %112 = load float, ptr %19, align 4
  %113 = load float, ptr %19, align 4
  %114 = load float, ptr %18, align 4
  %115 = load float, ptr %20, align 4
  %116 = fmul float %114, %115
  %117 = fneg float %116
  %118 = call float @llvm.fmuladd.f32(float %112, float %113, float %117)
  store float %118, ptr %24, align 4
  %119 = load float, ptr %24, align 4
  %120 = fpext float %119 to double
  %121 = fcmp ogt double %120, 0.000000e+00
  br i1 %121, label %122, label %168

122:                                              ; preds = %111
  %123 = load float, ptr %18, align 4
  %124 = fdiv float -1.000000e+00, %123
  store float %124, ptr %25, align 4
  %125 = load float, ptr %24, align 4
  %126 = fpext float %125 to double
  %127 = call double @sqrt(double noundef %126) #5
  %128 = fptrunc double %127 to float
  store float %128, ptr %26, align 4
  %129 = load float, ptr %19, align 4
  %130 = load float, ptr %26, align 4
  %131 = fadd float %129, %130
  %132 = load float, ptr %25, align 4
  %133 = fmul float %131, %132
  store float %133, ptr %21, align 4
  %134 = load float, ptr %19, align 4
  %135 = load float, ptr %26, align 4
  %136 = fsub float %134, %135
  %137 = load float, ptr %25, align 4
  %138 = fmul float %136, %137
  store float %138, ptr %22, align 4
  %139 = load float, ptr %21, align 4
  %140 = fpext float %139 to double
  %141 = fcmp oge double %140, 0.000000e+00
  br i1 %141, label %142, label %147

142:                                              ; preds = %122
  %143 = load float, ptr %21, align 4
  %144 = fpext float %143 to double
  %145 = fcmp ole double %144, 1.000000e+00
  br i1 %145, label %146, label %147

146:                                              ; preds = %142
  store i32 1, ptr %23, align 4
  br label %147

147:                                              ; preds = %146, %142, %122
  %148 = load float, ptr %26, align 4
  %149 = fpext float %148 to double
  %150 = fcmp ogt double %149, 0.000000e+00
  br i1 %150, label %151, label %167

151:                                              ; preds = %147
  %152 = load float, ptr %22, align 4
  %153 = fpext float %152 to double
  %154 = fcmp oge double %153, 0.000000e+00
  br i1 %154, label %155, label %167

155:                                              ; preds = %151
  %156 = load float, ptr %22, align 4
  %157 = fpext float %156 to double
  %158 = fcmp ole double %157, 1.000000e+00
  br i1 %158, label %159, label %167

159:                                              ; preds = %155
  %160 = load i32, ptr %23, align 4
  %161 = icmp eq i32 %160, 0
  br i1 %161, label %162, label %164

162:                                              ; preds = %159
  %163 = load float, ptr %22, align 4
  store float %163, ptr %21, align 4
  br label %164

164:                                              ; preds = %162, %159
  %165 = load i32, ptr %23, align 4
  %166 = add nsw i32 %165, 1
  store i32 %166, ptr %23, align 4
  br label %167

167:                                              ; preds = %164, %155, %151, %147
  br label %168

168:                                              ; preds = %167, %111
  br label %183

169:                                              ; preds = %6
  %170 = load float, ptr %20, align 4
  %171 = load float, ptr %19, align 4
  %172 = fmul float -2.000000e+00, %171
  %173 = fdiv float %170, %172
  store float %173, ptr %21, align 4
  %174 = load float, ptr %21, align 4
  %175 = fpext float %174 to double
  %176 = fcmp oge double %175, 0.000000e+00
  br i1 %176, label %177, label %182

177:                                              ; preds = %169
  %178 = load float, ptr %21, align 4
  %179 = fpext float %178 to double
  %180 = fcmp ole double %179, 1.000000e+00
  br i1 %180, label %181, label %182

181:                                              ; preds = %177
  store i32 1, ptr %23, align 4
  br label %182

182:                                              ; preds = %181, %177, %169
  br label %183

183:                                              ; preds = %182, %168
  %184 = load i32, ptr %23, align 4
  %185 = icmp eq i32 %184, 0
  br i1 %185, label %186, label %187

186:                                              ; preds = %183
  store i32 0, ptr %7, align 4
  br label %310

187:                                              ; preds = %183
  %188 = load ptr, ptr %9, align 8
  %189 = getelementptr inbounds float, ptr %188, i64 0
  %190 = load float, ptr %189, align 4
  %191 = load ptr, ptr %9, align 8
  %192 = getelementptr inbounds float, ptr %191, i64 0
  %193 = load float, ptr %192, align 4
  %194 = load ptr, ptr %9, align 8
  %195 = getelementptr inbounds float, ptr %194, i64 1
  %196 = load float, ptr %195, align 4
  %197 = load ptr, ptr %9, align 8
  %198 = getelementptr inbounds float, ptr %197, i64 1
  %199 = load float, ptr %198, align 4
  %200 = fmul float %196, %199
  %201 = call float @llvm.fmuladd.f32(float %190, float %193, float %200)
  %202 = fdiv float 1.000000e+00, %201
  store float %202, ptr %27, align 4
  %203 = load ptr, ptr %9, align 8
  %204 = getelementptr inbounds float, ptr %203, i64 0
  %205 = load float, ptr %204, align 4
  %206 = load float, ptr %27, align 4
  %207 = fmul float %205, %206
  store float %207, ptr %28, align 4
  %208 = load ptr, ptr %9, align 8
  %209 = getelementptr inbounds float, ptr %208, i64 1
  %210 = load float, ptr %209, align 4
  %211 = load float, ptr %27, align 4
  %212 = fmul float %210, %211
  store float %212, ptr %29, align 4
  %213 = load ptr, ptr %10, align 8
  %214 = getelementptr inbounds float, ptr %213, i64 0
  %215 = load float, ptr %214, align 4
  %216 = load float, ptr %28, align 4
  %217 = load ptr, ptr %10, align 8
  %218 = getelementptr inbounds float, ptr %217, i64 1
  %219 = load float, ptr %218, align 4
  %220 = load float, ptr %29, align 4
  %221 = fmul float %219, %220
  %222 = call float @llvm.fmuladd.f32(float %215, float %216, float %221)
  store float %222, ptr %30, align 4
  %223 = load ptr, ptr %11, align 8
  %224 = getelementptr inbounds float, ptr %223, i64 0
  %225 = load float, ptr %224, align 4
  %226 = load float, ptr %28, align 4
  %227 = load ptr, ptr %11, align 8
  %228 = getelementptr inbounds float, ptr %227, i64 1
  %229 = load float, ptr %228, align 4
  %230 = load float, ptr %29, align 4
  %231 = fmul float %229, %230
  %232 = call float @llvm.fmuladd.f32(float %225, float %226, float %231)
  store float %232, ptr %31, align 4
  %233 = load ptr, ptr %12, align 8
  %234 = getelementptr inbounds float, ptr %233, i64 0
  %235 = load float, ptr %234, align 4
  %236 = load float, ptr %28, align 4
  %237 = load ptr, ptr %12, align 8
  %238 = getelementptr inbounds float, ptr %237, i64 1
  %239 = load float, ptr %238, align 4
  %240 = load float, ptr %29, align 4
  %241 = fmul float %239, %240
  %242 = call float @llvm.fmuladd.f32(float %235, float %236, float %241)
  store float %242, ptr %32, align 4
  %243 = load ptr, ptr %8, align 8
  %244 = getelementptr inbounds float, ptr %243, i64 0
  %245 = load float, ptr %244, align 4
  %246 = load float, ptr %28, align 4
  %247 = load ptr, ptr %8, align 8
  %248 = getelementptr inbounds float, ptr %247, i64 1
  %249 = load float, ptr %248, align 4
  %250 = load float, ptr %29, align 4
  %251 = fmul float %249, %250
  %252 = call float @llvm.fmuladd.f32(float %245, float %246, float %251)
  store float %252, ptr %33, align 4
  %253 = load float, ptr %31, align 4
  %254 = load float, ptr %30, align 4
  %255 = fsub float %253, %254
  store float %255, ptr %34, align 4
  %256 = load float, ptr %32, align 4
  %257 = load float, ptr %30, align 4
  %258 = fsub float %256, %257
  store float %258, ptr %35, align 4
  %259 = load float, ptr %30, align 4
  %260 = load float, ptr %33, align 4
  %261 = fsub float %259, %260
  store float %261, ptr %36, align 4
  %262 = load float, ptr %36, align 4
  %263 = load float, ptr %21, align 4
  %264 = load float, ptr %21, align 4
  %265 = call float @llvm.fmuladd.f32(float -2.000000e+00, float %264, float 2.000000e+00)
  %266 = fmul float %263, %265
  %267 = load float, ptr %34, align 4
  %268 = call float @llvm.fmuladd.f32(float %266, float %267, float %262)
  %269 = load float, ptr %21, align 4
  %270 = load float, ptr %21, align 4
  %271 = fmul float %269, %270
  %272 = load float, ptr %35, align 4
  %273 = call float @llvm.fmuladd.f32(float %271, float %272, float %268)
  %274 = load ptr, ptr %13, align 8
  %275 = getelementptr inbounds [2 x float], ptr %274, i64 0
  %276 = getelementptr inbounds [2 x float], ptr %275, i64 0, i64 0
  store float %273, ptr %276, align 4
  %277 = load float, ptr %18, align 4
  %278 = load float, ptr %21, align 4
  %279 = load float, ptr %19, align 4
  %280 = call float @llvm.fmuladd.f32(float %277, float %278, float %279)
  %281 = load ptr, ptr %13, align 8
  %282 = getelementptr inbounds [2 x float], ptr %281, i64 0
  %283 = getelementptr inbounds [2 x float], ptr %282, i64 0, i64 1
  store float %280, ptr %283, align 4
  %284 = load i32, ptr %23, align 4
  %285 = icmp sgt i32 %284, 1
  br i1 %285, label %286, label %309

286:                                              ; preds = %187
  %287 = load float, ptr %36, align 4
  %288 = load float, ptr %22, align 4
  %289 = load float, ptr %22, align 4
  %290 = call float @llvm.fmuladd.f32(float -2.000000e+00, float %289, float 2.000000e+00)
  %291 = fmul float %288, %290
  %292 = load float, ptr %34, align 4
  %293 = call float @llvm.fmuladd.f32(float %291, float %292, float %287)
  %294 = load float, ptr %22, align 4
  %295 = load float, ptr %22, align 4
  %296 = fmul float %294, %295
  %297 = load float, ptr %35, align 4
  %298 = call float @llvm.fmuladd.f32(float %296, float %297, float %293)
  %299 = load ptr, ptr %13, align 8
  %300 = getelementptr inbounds [2 x float], ptr %299, i64 1
  %301 = getelementptr inbounds [2 x float], ptr %300, i64 0, i64 0
  store float %298, ptr %301, align 4
  %302 = load float, ptr %18, align 4
  %303 = load float, ptr %22, align 4
  %304 = load float, ptr %19, align 4
  %305 = call float @llvm.fmuladd.f32(float %302, float %303, float %304)
  %306 = load ptr, ptr %13, align 8
  %307 = getelementptr inbounds [2 x float], ptr %306, i64 1
  %308 = getelementptr inbounds [2 x float], ptr %307, i64 0, i64 1
  store float %305, ptr %308, align 4
  store i32 2, ptr %7, align 4
  br label %310

309:                                              ; preds = %187
  store i32 1, ptr %7, align 4
  br label %310

310:                                              ; preds = %309, %286, %186
  %311 = load i32, ptr %7, align 4
  ret i32 %311
}

; Function Attrs: noinline nounwind optnone uwtable
define internal float @stbtt__cuberoot(float noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca float, align 4
  store float %0, ptr %3, align 4
  %4 = load float, ptr %3, align 4
  %5 = fcmp olt float %4, 0.000000e+00
  br i1 %5, label %6, label %13

6:                                                ; preds = %1
  %7 = load float, ptr %3, align 4
  %8 = fneg float %7
  %9 = fpext float %8 to double
  %10 = call double @pow(double noundef %9, double noundef 0x3FD5555560000000) #5
  %11 = fptrunc double %10 to float
  %12 = fneg float %11
  store float %12, ptr %2, align 4
  br label %18

13:                                               ; preds = %1
  %14 = load float, ptr %3, align 4
  %15 = fpext float %14 to double
  %16 = call double @pow(double noundef %15, double noundef 0x3FD5555560000000) #5
  %17 = fptrunc double %16 to float
  store float %17, ptr %2, align 4
  br label %18

18:                                               ; preds = %13, %6
  %19 = load float, ptr %2, align 4
  ret float %19
}

declare dso_local double @acos(double noundef) #1

declare dso_local double @cos(double noundef) #1

declare dso_local double @pow(double noundef, double noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__isfont(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds i8, ptr %4, i64 0
  %6 = load i8, ptr %5, align 1
  %7 = zext i8 %6 to i32
  %8 = icmp eq i32 %7, 49
  br i1 %8, label %9, label %28

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds i8, ptr %10, i64 1
  %12 = load i8, ptr %11, align 1
  %13 = zext i8 %12 to i32
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %28

15:                                               ; preds = %9
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds i8, ptr %16, i64 2
  %18 = load i8, ptr %17, align 1
  %19 = zext i8 %18 to i32
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %21, label %28

21:                                               ; preds = %15
  %22 = load ptr, ptr %3, align 8
  %23 = getelementptr inbounds i8, ptr %22, i64 3
  %24 = load i8, ptr %23, align 1
  %25 = zext i8 %24 to i32
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %27, label %28

27:                                               ; preds = %21
  store i32 1, ptr %2, align 4
  br label %153

28:                                               ; preds = %21, %15, %9, %1
  %29 = load ptr, ptr %3, align 8
  %30 = getelementptr inbounds i8, ptr %29, i64 0
  %31 = load i8, ptr %30, align 1
  %32 = zext i8 %31 to i32
  %33 = load i8, ptr @.str.5, align 1
  %34 = sext i8 %33 to i32
  %35 = icmp eq i32 %32, %34
  br i1 %35, label %36, label %61

36:                                               ; preds = %28
  %37 = load ptr, ptr %3, align 8
  %38 = getelementptr inbounds i8, ptr %37, i64 1
  %39 = load i8, ptr %38, align 1
  %40 = zext i8 %39 to i32
  %41 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.5, i64 0, i64 1), align 1
  %42 = sext i8 %41 to i32
  %43 = icmp eq i32 %40, %42
  br i1 %43, label %44, label %61

44:                                               ; preds = %36
  %45 = load ptr, ptr %3, align 8
  %46 = getelementptr inbounds i8, ptr %45, i64 2
  %47 = load i8, ptr %46, align 1
  %48 = zext i8 %47 to i32
  %49 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.5, i64 0, i64 2), align 1
  %50 = sext i8 %49 to i32
  %51 = icmp eq i32 %48, %50
  br i1 %51, label %52, label %61

52:                                               ; preds = %44
  %53 = load ptr, ptr %3, align 8
  %54 = getelementptr inbounds i8, ptr %53, i64 3
  %55 = load i8, ptr %54, align 1
  %56 = zext i8 %55 to i32
  %57 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.5, i64 0, i64 3), align 1
  %58 = sext i8 %57 to i32
  %59 = icmp eq i32 %56, %58
  br i1 %59, label %60, label %61

60:                                               ; preds = %52
  store i32 1, ptr %2, align 4
  br label %153

61:                                               ; preds = %52, %44, %36, %28
  %62 = load ptr, ptr %3, align 8
  %63 = getelementptr inbounds i8, ptr %62, i64 0
  %64 = load i8, ptr %63, align 1
  %65 = zext i8 %64 to i32
  %66 = load i8, ptr @.str.6, align 1
  %67 = sext i8 %66 to i32
  %68 = icmp eq i32 %65, %67
  br i1 %68, label %69, label %94

69:                                               ; preds = %61
  %70 = load ptr, ptr %3, align 8
  %71 = getelementptr inbounds i8, ptr %70, i64 1
  %72 = load i8, ptr %71, align 1
  %73 = zext i8 %72 to i32
  %74 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.6, i64 0, i64 1), align 1
  %75 = sext i8 %74 to i32
  %76 = icmp eq i32 %73, %75
  br i1 %76, label %77, label %94

77:                                               ; preds = %69
  %78 = load ptr, ptr %3, align 8
  %79 = getelementptr inbounds i8, ptr %78, i64 2
  %80 = load i8, ptr %79, align 1
  %81 = zext i8 %80 to i32
  %82 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.6, i64 0, i64 2), align 1
  %83 = sext i8 %82 to i32
  %84 = icmp eq i32 %81, %83
  br i1 %84, label %85, label %94

85:                                               ; preds = %77
  %86 = load ptr, ptr %3, align 8
  %87 = getelementptr inbounds i8, ptr %86, i64 3
  %88 = load i8, ptr %87, align 1
  %89 = zext i8 %88 to i32
  %90 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.6, i64 0, i64 3), align 1
  %91 = sext i8 %90 to i32
  %92 = icmp eq i32 %89, %91
  br i1 %92, label %93, label %94

93:                                               ; preds = %85
  store i32 1, ptr %2, align 4
  br label %153

94:                                               ; preds = %85, %77, %69, %61
  %95 = load ptr, ptr %3, align 8
  %96 = getelementptr inbounds i8, ptr %95, i64 0
  %97 = load i8, ptr %96, align 1
  %98 = zext i8 %97 to i32
  %99 = icmp eq i32 %98, 0
  br i1 %99, label %100, label %119

100:                                              ; preds = %94
  %101 = load ptr, ptr %3, align 8
  %102 = getelementptr inbounds i8, ptr %101, i64 1
  %103 = load i8, ptr %102, align 1
  %104 = zext i8 %103 to i32
  %105 = icmp eq i32 %104, 1
  br i1 %105, label %106, label %119

106:                                              ; preds = %100
  %107 = load ptr, ptr %3, align 8
  %108 = getelementptr inbounds i8, ptr %107, i64 2
  %109 = load i8, ptr %108, align 1
  %110 = zext i8 %109 to i32
  %111 = icmp eq i32 %110, 0
  br i1 %111, label %112, label %119

112:                                              ; preds = %106
  %113 = load ptr, ptr %3, align 8
  %114 = getelementptr inbounds i8, ptr %113, i64 3
  %115 = load i8, ptr %114, align 1
  %116 = zext i8 %115 to i32
  %117 = icmp eq i32 %116, 0
  br i1 %117, label %118, label %119

118:                                              ; preds = %112
  store i32 1, ptr %2, align 4
  br label %153

119:                                              ; preds = %112, %106, %100, %94
  %120 = load ptr, ptr %3, align 8
  %121 = getelementptr inbounds i8, ptr %120, i64 0
  %122 = load i8, ptr %121, align 1
  %123 = zext i8 %122 to i32
  %124 = load i8, ptr @.str.7, align 1
  %125 = sext i8 %124 to i32
  %126 = icmp eq i32 %123, %125
  br i1 %126, label %127, label %152

127:                                              ; preds = %119
  %128 = load ptr, ptr %3, align 8
  %129 = getelementptr inbounds i8, ptr %128, i64 1
  %130 = load i8, ptr %129, align 1
  %131 = zext i8 %130 to i32
  %132 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.7, i64 0, i64 1), align 1
  %133 = sext i8 %132 to i32
  %134 = icmp eq i32 %131, %133
  br i1 %134, label %135, label %152

135:                                              ; preds = %127
  %136 = load ptr, ptr %3, align 8
  %137 = getelementptr inbounds i8, ptr %136, i64 2
  %138 = load i8, ptr %137, align 1
  %139 = zext i8 %138 to i32
  %140 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.7, i64 0, i64 2), align 1
  %141 = sext i8 %140 to i32
  %142 = icmp eq i32 %139, %141
  br i1 %142, label %143, label %152

143:                                              ; preds = %135
  %144 = load ptr, ptr %3, align 8
  %145 = getelementptr inbounds i8, ptr %144, i64 3
  %146 = load i8, ptr %145, align 1
  %147 = zext i8 %146 to i32
  %148 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.7, i64 0, i64 3), align 1
  %149 = sext i8 %148 to i32
  %150 = icmp eq i32 %147, %149
  br i1 %150, label %151, label %152

151:                                              ; preds = %143
  store i32 1, ptr %2, align 4
  br label %153

152:                                              ; preds = %143, %135, %127, %119
  store i32 0, ptr %2, align 4
  br label %153

153:                                              ; preds = %152, %151, %118, %93, %60, %27
  %154 = load i32, ptr %2, align 4
  ret i32 %154
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ttLONG(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds i8, ptr %3, i64 0
  %5 = load i8, ptr %4, align 1
  %6 = zext i8 %5 to i32
  %7 = shl i32 %6, 24
  %8 = load ptr, ptr %2, align 8
  %9 = getelementptr inbounds i8, ptr %8, i64 1
  %10 = load i8, ptr %9, align 1
  %11 = zext i8 %10 to i32
  %12 = shl i32 %11, 16
  %13 = add nsw i32 %7, %12
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds i8, ptr %14, i64 2
  %16 = load i8, ptr %15, align 1
  %17 = zext i8 %16 to i32
  %18 = shl i32 %17, 8
  %19 = add nsw i32 %13, %18
  %20 = load ptr, ptr %2, align 8
  %21 = getelementptr inbounds i8, ptr %20, i64 3
  %22 = load i8, ptr %21, align 1
  %23 = zext i8 %22 to i32
  %24 = add nsw i32 %19, %23
  ret i32 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__matches(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  %13 = load ptr, ptr %8, align 8
  %14 = call i64 @strlen(ptr noundef %13) #5
  %15 = trunc i64 %14 to i32
  store i32 %15, ptr %10, align 4
  %16 = load ptr, ptr %6, align 8
  %17 = load i32, ptr %7, align 4
  %18 = zext i32 %17 to i64
  %19 = getelementptr inbounds i8, ptr %16, i64 %18
  %20 = call i32 @stbtt__isfont(ptr noundef %19) #5
  %21 = icmp ne i32 %20, 0
  br i1 %21, label %23, label %22

22:                                               ; preds = %4
  store i32 0, ptr %5, align 4
  br label %104

23:                                               ; preds = %4
  %24 = load i32, ptr %9, align 4
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %26, label %43

26:                                               ; preds = %23
  %27 = load ptr, ptr %6, align 8
  %28 = load i32, ptr %7, align 4
  %29 = call i32 @stbtt__find_table(ptr noundef %27, i32 noundef %28, ptr noundef @.str.10) #5
  store i32 %29, ptr %12, align 4
  %30 = load ptr, ptr %6, align 8
  %31 = load i32, ptr %12, align 4
  %32 = zext i32 %31 to i64
  %33 = getelementptr inbounds i8, ptr %30, i64 %32
  %34 = getelementptr inbounds i8, ptr %33, i64 44
  %35 = call zeroext i16 @ttUSHORT(ptr noundef %34) #5
  %36 = zext i16 %35 to i32
  %37 = and i32 %36, 7
  %38 = load i32, ptr %9, align 4
  %39 = and i32 %38, 7
  %40 = icmp ne i32 %37, %39
  br i1 %40, label %41, label %42

41:                                               ; preds = %26
  store i32 0, ptr %5, align 4
  br label %104

42:                                               ; preds = %26
  br label %43

43:                                               ; preds = %42, %23
  %44 = load ptr, ptr %6, align 8
  %45 = load i32, ptr %7, align 4
  %46 = call i32 @stbtt__find_table(ptr noundef %44, i32 noundef %45, ptr noundef @.str.2) #5
  store i32 %46, ptr %11, align 4
  %47 = load i32, ptr %11, align 4
  %48 = icmp ne i32 %47, 0
  br i1 %48, label %50, label %49

49:                                               ; preds = %43
  store i32 0, ptr %5, align 4
  br label %104

50:                                               ; preds = %43
  %51 = load i32, ptr %9, align 4
  %52 = icmp ne i32 %51, 0
  br i1 %52, label %53, label %78

53:                                               ; preds = %50
  %54 = load ptr, ptr %6, align 8
  %55 = load i32, ptr %11, align 4
  %56 = load ptr, ptr %8, align 8
  %57 = load i32, ptr %10, align 4
  %58 = call i32 @stbtt__matchpair(ptr noundef %54, i32 noundef %55, ptr noundef %56, i32 noundef %57, i32 noundef 16, i32 noundef -1) #5
  %59 = icmp ne i32 %58, 0
  br i1 %59, label %60, label %61

60:                                               ; preds = %53
  store i32 1, ptr %5, align 4
  br label %104

61:                                               ; preds = %53
  %62 = load ptr, ptr %6, align 8
  %63 = load i32, ptr %11, align 4
  %64 = load ptr, ptr %8, align 8
  %65 = load i32, ptr %10, align 4
  %66 = call i32 @stbtt__matchpair(ptr noundef %62, i32 noundef %63, ptr noundef %64, i32 noundef %65, i32 noundef 1, i32 noundef -1) #5
  %67 = icmp ne i32 %66, 0
  br i1 %67, label %68, label %69

68:                                               ; preds = %61
  store i32 1, ptr %5, align 4
  br label %104

69:                                               ; preds = %61
  %70 = load ptr, ptr %6, align 8
  %71 = load i32, ptr %11, align 4
  %72 = load ptr, ptr %8, align 8
  %73 = load i32, ptr %10, align 4
  %74 = call i32 @stbtt__matchpair(ptr noundef %70, i32 noundef %71, ptr noundef %72, i32 noundef %73, i32 noundef 3, i32 noundef -1) #5
  %75 = icmp ne i32 %74, 0
  br i1 %75, label %76, label %77

76:                                               ; preds = %69
  store i32 1, ptr %5, align 4
  br label %104

77:                                               ; preds = %69
  br label %103

78:                                               ; preds = %50
  %79 = load ptr, ptr %6, align 8
  %80 = load i32, ptr %11, align 4
  %81 = load ptr, ptr %8, align 8
  %82 = load i32, ptr %10, align 4
  %83 = call i32 @stbtt__matchpair(ptr noundef %79, i32 noundef %80, ptr noundef %81, i32 noundef %82, i32 noundef 16, i32 noundef 17) #5
  %84 = icmp ne i32 %83, 0
  br i1 %84, label %85, label %86

85:                                               ; preds = %78
  store i32 1, ptr %5, align 4
  br label %104

86:                                               ; preds = %78
  %87 = load ptr, ptr %6, align 8
  %88 = load i32, ptr %11, align 4
  %89 = load ptr, ptr %8, align 8
  %90 = load i32, ptr %10, align 4
  %91 = call i32 @stbtt__matchpair(ptr noundef %87, i32 noundef %88, ptr noundef %89, i32 noundef %90, i32 noundef 1, i32 noundef 2) #5
  %92 = icmp ne i32 %91, 0
  br i1 %92, label %93, label %94

93:                                               ; preds = %86
  store i32 1, ptr %5, align 4
  br label %104

94:                                               ; preds = %86
  %95 = load ptr, ptr %6, align 8
  %96 = load i32, ptr %11, align 4
  %97 = load ptr, ptr %8, align 8
  %98 = load i32, ptr %10, align 4
  %99 = call i32 @stbtt__matchpair(ptr noundef %95, i32 noundef %96, ptr noundef %97, i32 noundef %98, i32 noundef 3, i32 noundef -1) #5
  %100 = icmp ne i32 %99, 0
  br i1 %100, label %101, label %102

101:                                              ; preds = %94
  store i32 1, ptr %5, align 4
  br label %104

102:                                              ; preds = %94
  br label %103

103:                                              ; preds = %102, %77
  store i32 0, ptr %5, align 4
  br label %104

104:                                              ; preds = %103, %101, %93, %85, %76, %68, %60, %49, %41, %22
  %105 = load i32, ptr %5, align 4
  ret i32 %105
}

declare dso_local i64 @strlen(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__matchpair(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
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
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store ptr %2, ptr %10, align 8
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store i32 %5, ptr %13, align 4
  %25 = load ptr, ptr %8, align 8
  %26 = load i32, ptr %9, align 4
  %27 = zext i32 %26 to i64
  %28 = getelementptr inbounds i8, ptr %25, i64 %27
  %29 = getelementptr inbounds i8, ptr %28, i64 2
  %30 = call zeroext i16 @ttUSHORT(ptr noundef %29) #5
  %31 = zext i16 %30 to i32
  store i32 %31, ptr %15, align 4
  %32 = load i32, ptr %9, align 4
  %33 = load ptr, ptr %8, align 8
  %34 = load i32, ptr %9, align 4
  %35 = zext i32 %34 to i64
  %36 = getelementptr inbounds i8, ptr %33, i64 %35
  %37 = getelementptr inbounds i8, ptr %36, i64 4
  %38 = call zeroext i16 @ttUSHORT(ptr noundef %37) #5
  %39 = zext i16 %38 to i32
  %40 = add i32 %32, %39
  store i32 %40, ptr %16, align 4
  store i32 0, ptr %14, align 4
  br label %41

41:                                               ; preds = %244, %6
  %42 = load i32, ptr %14, align 4
  %43 = load i32, ptr %15, align 4
  %44 = icmp slt i32 %42, %43
  br i1 %44, label %45, label %247

45:                                               ; preds = %41
  %46 = load i32, ptr %9, align 4
  %47 = add i32 %46, 6
  %48 = load i32, ptr %14, align 4
  %49 = mul nsw i32 12, %48
  %50 = add i32 %47, %49
  store i32 %50, ptr %17, align 4
  %51 = load ptr, ptr %8, align 8
  %52 = load i32, ptr %17, align 4
  %53 = zext i32 %52 to i64
  %54 = getelementptr inbounds i8, ptr %51, i64 %53
  %55 = getelementptr inbounds i8, ptr %54, i64 6
  %56 = call zeroext i16 @ttUSHORT(ptr noundef %55) #5
  %57 = zext i16 %56 to i32
  store i32 %57, ptr %18, align 4
  %58 = load i32, ptr %18, align 4
  %59 = load i32, ptr %12, align 4
  %60 = icmp eq i32 %58, %59
  br i1 %60, label %61, label %243

61:                                               ; preds = %45
  %62 = load ptr, ptr %8, align 8
  %63 = load i32, ptr %17, align 4
  %64 = zext i32 %63 to i64
  %65 = getelementptr inbounds i8, ptr %62, i64 %64
  %66 = getelementptr inbounds i8, ptr %65, i64 0
  %67 = call zeroext i16 @ttUSHORT(ptr noundef %66) #5
  %68 = zext i16 %67 to i32
  store i32 %68, ptr %19, align 4
  %69 = load ptr, ptr %8, align 8
  %70 = load i32, ptr %17, align 4
  %71 = zext i32 %70 to i64
  %72 = getelementptr inbounds i8, ptr %69, i64 %71
  %73 = getelementptr inbounds i8, ptr %72, i64 2
  %74 = call zeroext i16 @ttUSHORT(ptr noundef %73) #5
  %75 = zext i16 %74 to i32
  store i32 %75, ptr %20, align 4
  %76 = load ptr, ptr %8, align 8
  %77 = load i32, ptr %17, align 4
  %78 = zext i32 %77 to i64
  %79 = getelementptr inbounds i8, ptr %76, i64 %78
  %80 = getelementptr inbounds i8, ptr %79, i64 4
  %81 = call zeroext i16 @ttUSHORT(ptr noundef %80) #5
  %82 = zext i16 %81 to i32
  store i32 %82, ptr %21, align 4
  %83 = load i32, ptr %19, align 4
  %84 = icmp eq i32 %83, 0
  br i1 %84, label %97, label %85

85:                                               ; preds = %61
  %86 = load i32, ptr %19, align 4
  %87 = icmp eq i32 %86, 3
  br i1 %87, label %88, label %91

88:                                               ; preds = %85
  %89 = load i32, ptr %20, align 4
  %90 = icmp eq i32 %89, 1
  br i1 %90, label %97, label %91

91:                                               ; preds = %88, %85
  %92 = load i32, ptr %19, align 4
  %93 = icmp eq i32 %92, 3
  br i1 %93, label %94, label %242

94:                                               ; preds = %91
  %95 = load i32, ptr %20, align 4
  %96 = icmp eq i32 %95, 10
  br i1 %96, label %97, label %242

97:                                               ; preds = %94, %88, %61
  %98 = load ptr, ptr %8, align 8
  %99 = load i32, ptr %17, align 4
  %100 = zext i32 %99 to i64
  %101 = getelementptr inbounds i8, ptr %98, i64 %100
  %102 = getelementptr inbounds i8, ptr %101, i64 8
  %103 = call zeroext i16 @ttUSHORT(ptr noundef %102) #5
  %104 = zext i16 %103 to i32
  store i32 %104, ptr %22, align 4
  %105 = load ptr, ptr %8, align 8
  %106 = load i32, ptr %17, align 4
  %107 = zext i32 %106 to i64
  %108 = getelementptr inbounds i8, ptr %105, i64 %107
  %109 = getelementptr inbounds i8, ptr %108, i64 10
  %110 = call zeroext i16 @ttUSHORT(ptr noundef %109) #5
  %111 = zext i16 %110 to i32
  store i32 %111, ptr %23, align 4
  %112 = load ptr, ptr %10, align 8
  %113 = load i32, ptr %11, align 4
  %114 = load ptr, ptr %8, align 8
  %115 = load i32, ptr %16, align 4
  %116 = sext i32 %115 to i64
  %117 = getelementptr inbounds i8, ptr %114, i64 %116
  %118 = load i32, ptr %23, align 4
  %119 = sext i32 %118 to i64
  %120 = getelementptr inbounds i8, ptr %117, i64 %119
  %121 = load i32, ptr %22, align 4
  %122 = call i32 @stbtt__CompareUTF8toUTF16_bigendian_prefix(ptr noundef %112, i32 noundef %113, ptr noundef %120, i32 noundef %121) #5
  store i32 %122, ptr %24, align 4
  %123 = load i32, ptr %24, align 4
  %124 = icmp sge i32 %123, 0
  br i1 %124, label %125, label %241

125:                                              ; preds = %97
  %126 = load i32, ptr %14, align 4
  %127 = add nsw i32 %126, 1
  %128 = load i32, ptr %15, align 4
  %129 = icmp slt i32 %127, %128
  br i1 %129, label %130, label %234

130:                                              ; preds = %125
  %131 = load ptr, ptr %8, align 8
  %132 = load i32, ptr %17, align 4
  %133 = zext i32 %132 to i64
  %134 = getelementptr inbounds i8, ptr %131, i64 %133
  %135 = getelementptr inbounds i8, ptr %134, i64 12
  %136 = getelementptr inbounds i8, ptr %135, i64 6
  %137 = call zeroext i16 @ttUSHORT(ptr noundef %136) #5
  %138 = zext i16 %137 to i32
  %139 = load i32, ptr %13, align 4
  %140 = icmp eq i32 %138, %139
  br i1 %140, label %141, label %234

141:                                              ; preds = %130
  %142 = load ptr, ptr %8, align 8
  %143 = load i32, ptr %17, align 4
  %144 = zext i32 %143 to i64
  %145 = getelementptr inbounds i8, ptr %142, i64 %144
  %146 = getelementptr inbounds i8, ptr %145, i64 12
  %147 = call zeroext i16 @ttUSHORT(ptr noundef %146) #5
  %148 = zext i16 %147 to i32
  %149 = load i32, ptr %19, align 4
  %150 = icmp eq i32 %148, %149
  br i1 %150, label %151, label %234

151:                                              ; preds = %141
  %152 = load ptr, ptr %8, align 8
  %153 = load i32, ptr %17, align 4
  %154 = zext i32 %153 to i64
  %155 = getelementptr inbounds i8, ptr %152, i64 %154
  %156 = getelementptr inbounds i8, ptr %155, i64 12
  %157 = getelementptr inbounds i8, ptr %156, i64 2
  %158 = call zeroext i16 @ttUSHORT(ptr noundef %157) #5
  %159 = zext i16 %158 to i32
  %160 = load i32, ptr %20, align 4
  %161 = icmp eq i32 %159, %160
  br i1 %161, label %162, label %234

162:                                              ; preds = %151
  %163 = load ptr, ptr %8, align 8
  %164 = load i32, ptr %17, align 4
  %165 = zext i32 %164 to i64
  %166 = getelementptr inbounds i8, ptr %163, i64 %165
  %167 = getelementptr inbounds i8, ptr %166, i64 12
  %168 = getelementptr inbounds i8, ptr %167, i64 4
  %169 = call zeroext i16 @ttUSHORT(ptr noundef %168) #5
  %170 = zext i16 %169 to i32
  %171 = load i32, ptr %21, align 4
  %172 = icmp eq i32 %170, %171
  br i1 %172, label %173, label %234

173:                                              ; preds = %162
  %174 = load ptr, ptr %8, align 8
  %175 = load i32, ptr %17, align 4
  %176 = zext i32 %175 to i64
  %177 = getelementptr inbounds i8, ptr %174, i64 %176
  %178 = getelementptr inbounds i8, ptr %177, i64 12
  %179 = getelementptr inbounds i8, ptr %178, i64 8
  %180 = call zeroext i16 @ttUSHORT(ptr noundef %179) #5
  %181 = zext i16 %180 to i32
  store i32 %181, ptr %22, align 4
  %182 = load ptr, ptr %8, align 8
  %183 = load i32, ptr %17, align 4
  %184 = zext i32 %183 to i64
  %185 = getelementptr inbounds i8, ptr %182, i64 %184
  %186 = getelementptr inbounds i8, ptr %185, i64 12
  %187 = getelementptr inbounds i8, ptr %186, i64 10
  %188 = call zeroext i16 @ttUSHORT(ptr noundef %187) #5
  %189 = zext i16 %188 to i32
  store i32 %189, ptr %23, align 4
  %190 = load i32, ptr %22, align 4
  %191 = icmp eq i32 %190, 0
  br i1 %191, label %192, label %198

192:                                              ; preds = %173
  %193 = load i32, ptr %24, align 4
  %194 = load i32, ptr %11, align 4
  %195 = icmp eq i32 %193, %194
  br i1 %195, label %196, label %197

196:                                              ; preds = %192
  store i32 1, ptr %7, align 4
  br label %248

197:                                              ; preds = %192
  br label %233

198:                                              ; preds = %173
  %199 = load i32, ptr %24, align 4
  %200 = load i32, ptr %11, align 4
  %201 = icmp slt i32 %199, %200
  br i1 %201, label %202, label %232

202:                                              ; preds = %198
  %203 = load ptr, ptr %10, align 8
  %204 = load i32, ptr %24, align 4
  %205 = sext i32 %204 to i64
  %206 = getelementptr inbounds i8, ptr %203, i64 %205
  %207 = load i8, ptr %206, align 1
  %208 = zext i8 %207 to i32
  %209 = icmp eq i32 %208, 32
  br i1 %209, label %210, label %232

210:                                              ; preds = %202
  %211 = load i32, ptr %24, align 4
  %212 = add nsw i32 %211, 1
  store i32 %212, ptr %24, align 4
  %213 = load ptr, ptr %10, align 8
  %214 = load i32, ptr %24, align 4
  %215 = sext i32 %214 to i64
  %216 = getelementptr inbounds i8, ptr %213, i64 %215
  %217 = load i32, ptr %11, align 4
  %218 = load i32, ptr %24, align 4
  %219 = sub nsw i32 %217, %218
  %220 = load ptr, ptr %8, align 8
  %221 = load i32, ptr %16, align 4
  %222 = sext i32 %221 to i64
  %223 = getelementptr inbounds i8, ptr %220, i64 %222
  %224 = load i32, ptr %23, align 4
  %225 = sext i32 %224 to i64
  %226 = getelementptr inbounds i8, ptr %223, i64 %225
  %227 = load i32, ptr %22, align 4
  %228 = call i32 @stbtt_CompareUTF8toUTF16_bigendian_internal(ptr noundef %216, i32 noundef %219, ptr noundef %226, i32 noundef %227) #5
  %229 = icmp ne i32 %228, 0
  br i1 %229, label %230, label %231

230:                                              ; preds = %210
  store i32 1, ptr %7, align 4
  br label %248

231:                                              ; preds = %210
  br label %232

232:                                              ; preds = %231, %202, %198
  br label %233

233:                                              ; preds = %232, %197
  br label %240

234:                                              ; preds = %162, %151, %141, %130, %125
  %235 = load i32, ptr %24, align 4
  %236 = load i32, ptr %11, align 4
  %237 = icmp eq i32 %235, %236
  br i1 %237, label %238, label %239

238:                                              ; preds = %234
  store i32 1, ptr %7, align 4
  br label %248

239:                                              ; preds = %234
  br label %240

240:                                              ; preds = %239, %233
  br label %241

241:                                              ; preds = %240, %97
  br label %242

242:                                              ; preds = %241, %94, %91
  br label %243

243:                                              ; preds = %242, %45
  br label %244

244:                                              ; preds = %243
  %245 = load i32, ptr %14, align 4
  %246 = add nsw i32 %245, 1
  store i32 %246, ptr %14, align 4
  br label %41, !llvm.loop !87

247:                                              ; preds = %41
  store i32 0, ptr %7, align 4
  br label %248

248:                                              ; preds = %247, %238, %230, %196
  %249 = load i32, ptr %7, align 4
  ret i32 %249
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbtt__CompareUTF8toUTF16_bigendian_prefix(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i16, align 2
  %12 = alloca i32, align 4
  %13 = alloca i16, align 2
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  store i32 0, ptr %10, align 4
  br label %14

14:                                               ; preds = %244, %4
  %15 = load i32, ptr %9, align 4
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %17, label %249

17:                                               ; preds = %14
  %18 = load ptr, ptr %8, align 8
  %19 = getelementptr inbounds i8, ptr %18, i64 0
  %20 = load i8, ptr %19, align 1
  %21 = zext i8 %20 to i32
  %22 = mul nsw i32 %21, 256
  %23 = load ptr, ptr %8, align 8
  %24 = getelementptr inbounds i8, ptr %23, i64 1
  %25 = load i8, ptr %24, align 1
  %26 = zext i8 %25 to i32
  %27 = add nsw i32 %22, %26
  %28 = trunc i32 %27 to i16
  store i16 %28, ptr %11, align 2
  %29 = load i16, ptr %11, align 2
  %30 = zext i16 %29 to i32
  %31 = icmp slt i32 %30, 128
  br i1 %31, label %32, label %50

32:                                               ; preds = %17
  %33 = load i32, ptr %10, align 4
  %34 = load i32, ptr %7, align 4
  %35 = icmp sge i32 %33, %34
  br i1 %35, label %36, label %37

36:                                               ; preds = %32
  store i32 -1, ptr %5, align 4
  br label %251

37:                                               ; preds = %32
  %38 = load ptr, ptr %6, align 8
  %39 = load i32, ptr %10, align 4
  %40 = add nsw i32 %39, 1
  store i32 %40, ptr %10, align 4
  %41 = sext i32 %39 to i64
  %42 = getelementptr inbounds i8, ptr %38, i64 %41
  %43 = load i8, ptr %42, align 1
  %44 = zext i8 %43 to i32
  %45 = load i16, ptr %11, align 2
  %46 = zext i16 %45 to i32
  %47 = icmp ne i32 %44, %46
  br i1 %47, label %48, label %49

48:                                               ; preds = %37
  store i32 -1, ptr %5, align 4
  br label %251

49:                                               ; preds = %37
  br label %244

50:                                               ; preds = %17
  %51 = load i16, ptr %11, align 2
  %52 = zext i16 %51 to i32
  %53 = icmp slt i32 %52, 2048
  br i1 %53, label %54, label %89

54:                                               ; preds = %50
  %55 = load i32, ptr %10, align 4
  %56 = add nsw i32 %55, 1
  %57 = load i32, ptr %7, align 4
  %58 = icmp sge i32 %56, %57
  br i1 %58, label %59, label %60

59:                                               ; preds = %54
  store i32 -1, ptr %5, align 4
  br label %251

60:                                               ; preds = %54
  %61 = load ptr, ptr %6, align 8
  %62 = load i32, ptr %10, align 4
  %63 = add nsw i32 %62, 1
  store i32 %63, ptr %10, align 4
  %64 = sext i32 %62 to i64
  %65 = getelementptr inbounds i8, ptr %61, i64 %64
  %66 = load i8, ptr %65, align 1
  %67 = zext i8 %66 to i32
  %68 = load i16, ptr %11, align 2
  %69 = zext i16 %68 to i32
  %70 = ashr i32 %69, 6
  %71 = add nsw i32 192, %70
  %72 = icmp ne i32 %67, %71
  br i1 %72, label %73, label %74

73:                                               ; preds = %60
  store i32 -1, ptr %5, align 4
  br label %251

74:                                               ; preds = %60
  %75 = load ptr, ptr %6, align 8
  %76 = load i32, ptr %10, align 4
  %77 = add nsw i32 %76, 1
  store i32 %77, ptr %10, align 4
  %78 = sext i32 %76 to i64
  %79 = getelementptr inbounds i8, ptr %75, i64 %78
  %80 = load i8, ptr %79, align 1
  %81 = zext i8 %80 to i32
  %82 = load i16, ptr %11, align 2
  %83 = zext i16 %82 to i32
  %84 = and i32 %83, 63
  %85 = add nsw i32 128, %84
  %86 = icmp ne i32 %81, %85
  br i1 %86, label %87, label %88

87:                                               ; preds = %74
  store i32 -1, ptr %5, align 4
  br label %251

88:                                               ; preds = %74
  br label %243

89:                                               ; preds = %50
  %90 = load i16, ptr %11, align 2
  %91 = zext i16 %90 to i32
  %92 = icmp sge i32 %91, 55296
  br i1 %92, label %93, label %182

93:                                               ; preds = %89
  %94 = load i16, ptr %11, align 2
  %95 = zext i16 %94 to i32
  %96 = icmp slt i32 %95, 56320
  br i1 %96, label %97, label %182

97:                                               ; preds = %93
  %98 = load ptr, ptr %8, align 8
  %99 = getelementptr inbounds i8, ptr %98, i64 2
  %100 = load i8, ptr %99, align 1
  %101 = zext i8 %100 to i32
  %102 = mul nsw i32 %101, 256
  %103 = load ptr, ptr %8, align 8
  %104 = getelementptr inbounds i8, ptr %103, i64 3
  %105 = load i8, ptr %104, align 1
  %106 = zext i8 %105 to i32
  %107 = add nsw i32 %102, %106
  %108 = trunc i32 %107 to i16
  store i16 %108, ptr %13, align 2
  %109 = load i32, ptr %10, align 4
  %110 = add nsw i32 %109, 3
  %111 = load i32, ptr %7, align 4
  %112 = icmp sge i32 %110, %111
  br i1 %112, label %113, label %114

113:                                              ; preds = %97
  store i32 -1, ptr %5, align 4
  br label %251

114:                                              ; preds = %97
  %115 = load i16, ptr %11, align 2
  %116 = zext i16 %115 to i32
  %117 = sub nsw i32 %116, 55296
  %118 = shl i32 %117, 10
  %119 = load i16, ptr %13, align 2
  %120 = zext i16 %119 to i32
  %121 = sub nsw i32 %120, 56320
  %122 = add nsw i32 %118, %121
  %123 = add nsw i32 %122, 65536
  store i32 %123, ptr %12, align 4
  %124 = load ptr, ptr %6, align 8
  %125 = load i32, ptr %10, align 4
  %126 = add nsw i32 %125, 1
  store i32 %126, ptr %10, align 4
  %127 = sext i32 %125 to i64
  %128 = getelementptr inbounds i8, ptr %124, i64 %127
  %129 = load i8, ptr %128, align 1
  %130 = zext i8 %129 to i32
  %131 = load i32, ptr %12, align 4
  %132 = lshr i32 %131, 18
  %133 = add i32 240, %132
  %134 = icmp ne i32 %130, %133
  br i1 %134, label %135, label %136

135:                                              ; preds = %114
  store i32 -1, ptr %5, align 4
  br label %251

136:                                              ; preds = %114
  %137 = load ptr, ptr %6, align 8
  %138 = load i32, ptr %10, align 4
  %139 = add nsw i32 %138, 1
  store i32 %139, ptr %10, align 4
  %140 = sext i32 %138 to i64
  %141 = getelementptr inbounds i8, ptr %137, i64 %140
  %142 = load i8, ptr %141, align 1
  %143 = zext i8 %142 to i32
  %144 = load i32, ptr %12, align 4
  %145 = lshr i32 %144, 12
  %146 = and i32 %145, 63
  %147 = add i32 128, %146
  %148 = icmp ne i32 %143, %147
  br i1 %148, label %149, label %150

149:                                              ; preds = %136
  store i32 -1, ptr %5, align 4
  br label %251

150:                                              ; preds = %136
  %151 = load ptr, ptr %6, align 8
  %152 = load i32, ptr %10, align 4
  %153 = add nsw i32 %152, 1
  store i32 %153, ptr %10, align 4
  %154 = sext i32 %152 to i64
  %155 = getelementptr inbounds i8, ptr %151, i64 %154
  %156 = load i8, ptr %155, align 1
  %157 = zext i8 %156 to i32
  %158 = load i32, ptr %12, align 4
  %159 = lshr i32 %158, 6
  %160 = and i32 %159, 63
  %161 = add i32 128, %160
  %162 = icmp ne i32 %157, %161
  br i1 %162, label %163, label %164

163:                                              ; preds = %150
  store i32 -1, ptr %5, align 4
  br label %251

164:                                              ; preds = %150
  %165 = load ptr, ptr %6, align 8
  %166 = load i32, ptr %10, align 4
  %167 = add nsw i32 %166, 1
  store i32 %167, ptr %10, align 4
  %168 = sext i32 %166 to i64
  %169 = getelementptr inbounds i8, ptr %165, i64 %168
  %170 = load i8, ptr %169, align 1
  %171 = zext i8 %170 to i32
  %172 = load i32, ptr %12, align 4
  %173 = and i32 %172, 63
  %174 = add i32 128, %173
  %175 = icmp ne i32 %171, %174
  br i1 %175, label %176, label %177

176:                                              ; preds = %164
  store i32 -1, ptr %5, align 4
  br label %251

177:                                              ; preds = %164
  %178 = load ptr, ptr %8, align 8
  %179 = getelementptr inbounds i8, ptr %178, i64 2
  store ptr %179, ptr %8, align 8
  %180 = load i32, ptr %9, align 4
  %181 = sub nsw i32 %180, 2
  store i32 %181, ptr %9, align 4
  br label %242

182:                                              ; preds = %93, %89
  %183 = load i16, ptr %11, align 2
  %184 = zext i16 %183 to i32
  %185 = icmp sge i32 %184, 56320
  br i1 %185, label %186, label %191

186:                                              ; preds = %182
  %187 = load i16, ptr %11, align 2
  %188 = zext i16 %187 to i32
  %189 = icmp slt i32 %188, 57344
  br i1 %189, label %190, label %191

190:                                              ; preds = %186
  store i32 -1, ptr %5, align 4
  br label %251

191:                                              ; preds = %186, %182
  %192 = load i32, ptr %10, align 4
  %193 = add nsw i32 %192, 2
  %194 = load i32, ptr %7, align 4
  %195 = icmp sge i32 %193, %194
  br i1 %195, label %196, label %197

196:                                              ; preds = %191
  store i32 -1, ptr %5, align 4
  br label %251

197:                                              ; preds = %191
  %198 = load ptr, ptr %6, align 8
  %199 = load i32, ptr %10, align 4
  %200 = add nsw i32 %199, 1
  store i32 %200, ptr %10, align 4
  %201 = sext i32 %199 to i64
  %202 = getelementptr inbounds i8, ptr %198, i64 %201
  %203 = load i8, ptr %202, align 1
  %204 = zext i8 %203 to i32
  %205 = load i16, ptr %11, align 2
  %206 = zext i16 %205 to i32
  %207 = ashr i32 %206, 12
  %208 = add nsw i32 224, %207
  %209 = icmp ne i32 %204, %208
  br i1 %209, label %210, label %211

210:                                              ; preds = %197
  store i32 -1, ptr %5, align 4
  br label %251

211:                                              ; preds = %197
  %212 = load ptr, ptr %6, align 8
  %213 = load i32, ptr %10, align 4
  %214 = add nsw i32 %213, 1
  store i32 %214, ptr %10, align 4
  %215 = sext i32 %213 to i64
  %216 = getelementptr inbounds i8, ptr %212, i64 %215
  %217 = load i8, ptr %216, align 1
  %218 = zext i8 %217 to i32
  %219 = load i16, ptr %11, align 2
  %220 = zext i16 %219 to i32
  %221 = ashr i32 %220, 6
  %222 = and i32 %221, 63
  %223 = add nsw i32 128, %222
  %224 = icmp ne i32 %218, %223
  br i1 %224, label %225, label %226

225:                                              ; preds = %211
  store i32 -1, ptr %5, align 4
  br label %251

226:                                              ; preds = %211
  %227 = load ptr, ptr %6, align 8
  %228 = load i32, ptr %10, align 4
  %229 = add nsw i32 %228, 1
  store i32 %229, ptr %10, align 4
  %230 = sext i32 %228 to i64
  %231 = getelementptr inbounds i8, ptr %227, i64 %230
  %232 = load i8, ptr %231, align 1
  %233 = zext i8 %232 to i32
  %234 = load i16, ptr %11, align 2
  %235 = zext i16 %234 to i32
  %236 = and i32 %235, 63
  %237 = add nsw i32 128, %236
  %238 = icmp ne i32 %233, %237
  br i1 %238, label %239, label %240

239:                                              ; preds = %226
  store i32 -1, ptr %5, align 4
  br label %251

240:                                              ; preds = %226
  br label %241

241:                                              ; preds = %240
  br label %242

242:                                              ; preds = %241, %177
  br label %243

243:                                              ; preds = %242, %88
  br label %244

244:                                              ; preds = %243, %49
  %245 = load ptr, ptr %8, align 8
  %246 = getelementptr inbounds i8, ptr %245, i64 2
  store ptr %246, ptr %8, align 8
  %247 = load i32, ptr %9, align 4
  %248 = sub nsw i32 %247, 2
  store i32 %248, ptr %9, align 4
  br label %14, !llvm.loop !88

249:                                              ; preds = %14
  %250 = load i32, ptr %10, align 4
  store i32 %250, ptr %5, align 4
  br label %251

251:                                              ; preds = %249, %239, %225, %210, %196, %190, %176, %163, %149, %135, %113, %87, %73, %59, %48, %36
  %252 = load i32, ptr %5, align 4
  ret i32 %252
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nobuiltin "no-builtins" }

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
