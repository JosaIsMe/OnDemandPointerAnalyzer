; ModuleID = 'stb_rect_pack.h'
source_filename = "stb_rect_pack.h"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux4.19.0-musl"

%struct.stbrp_context = type { i32, i32, i32, i32, i32, i32, ptr, ptr, [2 x %struct.stbrp_node] }
%struct.stbrp_node = type { i32, i32, ptr }
%struct.stbrp__findresult = type { i32, i32, ptr }
%struct.stbrp_rect = type { i32, i32, i32, i32, i32, i32 }

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbrp_setup_heuristic(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stbrp_context, ptr %5, i32 0, i32 3
  %7 = load i32, ptr %6, align 4
  switch i32 %7, label %12 [
    i32 1, label %8
  ]

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds %struct.stbrp_context, ptr %10, i32 0, i32 4
  store i32 %9, ptr %11, align 8
  br label %13

12:                                               ; preds = %2
  br label %13

13:                                               ; preds = %12, %8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbrp_setup_allow_out_of_mem(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %7, label %10

7:                                                ; preds = %2
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds %struct.stbrp_context, ptr %8, i32 0, i32 2
  store i32 1, ptr %9, align 8
  br label %25

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds %struct.stbrp_context, ptr %11, i32 0, i32 0
  %13 = load i32, ptr %12, align 8
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds %struct.stbrp_context, ptr %14, i32 0, i32 5
  %16 = load i32, ptr %15, align 4
  %17 = add nsw i32 %13, %16
  %18 = sub nsw i32 %17, 1
  %19 = load ptr, ptr %3, align 8
  %20 = getelementptr inbounds %struct.stbrp_context, ptr %19, i32 0, i32 5
  %21 = load i32, ptr %20, align 4
  %22 = sdiv i32 %18, %21
  %23 = load ptr, ptr %3, align 8
  %24 = getelementptr inbounds %struct.stbrp_context, ptr %23, i32 0, i32 2
  store i32 %22, ptr %24, align 8
  br label %25

25:                                               ; preds = %10, %7
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbrp_init_target(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3, i32 noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store ptr %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  store i32 0, ptr %11, align 4
  br label %12

12:                                               ; preds = %28, %5
  %13 = load i32, ptr %11, align 4
  %14 = load i32, ptr %10, align 4
  %15 = sub nsw i32 %14, 1
  %16 = icmp slt i32 %13, %15
  br i1 %16, label %17, label %31

17:                                               ; preds = %12
  %18 = load ptr, ptr %9, align 8
  %19 = load i32, ptr %11, align 4
  %20 = add nsw i32 %19, 1
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds %struct.stbrp_node, ptr %18, i64 %21
  %23 = load ptr, ptr %9, align 8
  %24 = load i32, ptr %11, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds %struct.stbrp_node, ptr %23, i64 %25
  %27 = getelementptr inbounds %struct.stbrp_node, ptr %26, i32 0, i32 2
  store ptr %22, ptr %27, align 8
  br label %28

28:                                               ; preds = %17
  %29 = load i32, ptr %11, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, ptr %11, align 4
  br label %12, !llvm.loop !5

31:                                               ; preds = %12
  %32 = load ptr, ptr %9, align 8
  %33 = load i32, ptr %11, align 4
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds %struct.stbrp_node, ptr %32, i64 %34
  %36 = getelementptr inbounds %struct.stbrp_node, ptr %35, i32 0, i32 2
  store ptr null, ptr %36, align 8
  %37 = load ptr, ptr %6, align 8
  %38 = getelementptr inbounds %struct.stbrp_context, ptr %37, i32 0, i32 3
  store i32 1, ptr %38, align 4
  %39 = load ptr, ptr %6, align 8
  %40 = getelementptr inbounds %struct.stbrp_context, ptr %39, i32 0, i32 4
  store i32 0, ptr %40, align 8
  %41 = load ptr, ptr %9, align 8
  %42 = getelementptr inbounds %struct.stbrp_node, ptr %41, i64 0
  %43 = load ptr, ptr %6, align 8
  %44 = getelementptr inbounds %struct.stbrp_context, ptr %43, i32 0, i32 7
  store ptr %42, ptr %44, align 8
  %45 = load ptr, ptr %6, align 8
  %46 = getelementptr inbounds %struct.stbrp_context, ptr %45, i32 0, i32 8
  %47 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %46, i64 0, i64 0
  %48 = load ptr, ptr %6, align 8
  %49 = getelementptr inbounds %struct.stbrp_context, ptr %48, i32 0, i32 6
  store ptr %47, ptr %49, align 8
  %50 = load i32, ptr %7, align 4
  %51 = load ptr, ptr %6, align 8
  %52 = getelementptr inbounds %struct.stbrp_context, ptr %51, i32 0, i32 0
  store i32 %50, ptr %52, align 8
  %53 = load i32, ptr %8, align 4
  %54 = load ptr, ptr %6, align 8
  %55 = getelementptr inbounds %struct.stbrp_context, ptr %54, i32 0, i32 1
  store i32 %53, ptr %55, align 4
  %56 = load i32, ptr %10, align 4
  %57 = load ptr, ptr %6, align 8
  %58 = getelementptr inbounds %struct.stbrp_context, ptr %57, i32 0, i32 5
  store i32 %56, ptr %58, align 4
  %59 = load ptr, ptr %6, align 8
  call void @stbrp_setup_allow_out_of_mem(ptr noundef %59, i32 noundef 0) #2
  %60 = load ptr, ptr %6, align 8
  %61 = getelementptr inbounds %struct.stbrp_context, ptr %60, i32 0, i32 8
  %62 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %61, i64 0, i64 0
  %63 = getelementptr inbounds %struct.stbrp_node, ptr %62, i32 0, i32 0
  store i32 0, ptr %63, align 8
  %64 = load ptr, ptr %6, align 8
  %65 = getelementptr inbounds %struct.stbrp_context, ptr %64, i32 0, i32 8
  %66 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %65, i64 0, i64 0
  %67 = getelementptr inbounds %struct.stbrp_node, ptr %66, i32 0, i32 1
  store i32 0, ptr %67, align 4
  %68 = load ptr, ptr %6, align 8
  %69 = getelementptr inbounds %struct.stbrp_context, ptr %68, i32 0, i32 8
  %70 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %69, i64 0, i64 1
  %71 = load ptr, ptr %6, align 8
  %72 = getelementptr inbounds %struct.stbrp_context, ptr %71, i32 0, i32 8
  %73 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %72, i64 0, i64 0
  %74 = getelementptr inbounds %struct.stbrp_node, ptr %73, i32 0, i32 2
  store ptr %70, ptr %74, align 8
  %75 = load i32, ptr %7, align 4
  %76 = load ptr, ptr %6, align 8
  %77 = getelementptr inbounds %struct.stbrp_context, ptr %76, i32 0, i32 8
  %78 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %77, i64 0, i64 1
  %79 = getelementptr inbounds %struct.stbrp_node, ptr %78, i32 0, i32 0
  store i32 %75, ptr %79, align 8
  %80 = load ptr, ptr %6, align 8
  %81 = getelementptr inbounds %struct.stbrp_context, ptr %80, i32 0, i32 8
  %82 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %81, i64 0, i64 1
  %83 = getelementptr inbounds %struct.stbrp_node, ptr %82, i32 0, i32 1
  store i32 1073741824, ptr %83, align 4
  %84 = load ptr, ptr %6, align 8
  %85 = getelementptr inbounds %struct.stbrp_context, ptr %84, i32 0, i32 8
  %86 = getelementptr inbounds [2 x %struct.stbrp_node], ptr %85, i64 0, i64 1
  %87 = getelementptr inbounds %struct.stbrp_node, ptr %86, i32 0, i32 2
  store ptr null, ptr %87, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbrp_pack_rects(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca %struct.stbrp__findresult, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  store i32 1, ptr %8, align 4
  store i32 0, ptr %7, align 4
  br label %10

10:                                               ; preds = %21, %3
  %11 = load i32, ptr %7, align 4
  %12 = load i32, ptr %6, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %14, label %24

14:                                               ; preds = %10
  %15 = load i32, ptr %7, align 4
  %16 = load ptr, ptr %5, align 8
  %17 = load i32, ptr %7, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds %struct.stbrp_rect, ptr %16, i64 %18
  %20 = getelementptr inbounds %struct.stbrp_rect, ptr %19, i32 0, i32 5
  store i32 %15, ptr %20, align 4
  br label %21

21:                                               ; preds = %14
  %22 = load i32, ptr %7, align 4
  %23 = add nsw i32 %22, 1
  store i32 %23, ptr %7, align 4
  br label %10, !llvm.loop !7

24:                                               ; preds = %10
  %25 = load ptr, ptr %5, align 8
  %26 = load i32, ptr %6, align 4
  %27 = sext i32 %26 to i64
  call void @qsort(ptr noundef %25, i64 noundef %27, i64 noundef 24, ptr noundef @rect_height_compare) #2
  store i32 0, ptr %7, align 4
  br label %28

28:                                               ; preds = %109, %24
  %29 = load i32, ptr %7, align 4
  %30 = load i32, ptr %6, align 4
  %31 = icmp slt i32 %29, %30
  br i1 %31, label %32, label %112

32:                                               ; preds = %28
  %33 = load ptr, ptr %5, align 8
  %34 = load i32, ptr %7, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds %struct.stbrp_rect, ptr %33, i64 %35
  %37 = getelementptr inbounds %struct.stbrp_rect, ptr %36, i32 0, i32 1
  %38 = load i32, ptr %37, align 4
  %39 = icmp eq i32 %38, 0
  br i1 %39, label %48, label %40

40:                                               ; preds = %32
  %41 = load ptr, ptr %5, align 8
  %42 = load i32, ptr %7, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds %struct.stbrp_rect, ptr %41, i64 %43
  %45 = getelementptr inbounds %struct.stbrp_rect, ptr %44, i32 0, i32 2
  %46 = load i32, ptr %45, align 4
  %47 = icmp eq i32 %46, 0
  br i1 %47, label %48, label %59

48:                                               ; preds = %40, %32
  %49 = load ptr, ptr %5, align 8
  %50 = load i32, ptr %7, align 4
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds %struct.stbrp_rect, ptr %49, i64 %51
  %53 = getelementptr inbounds %struct.stbrp_rect, ptr %52, i32 0, i32 4
  store i32 0, ptr %53, align 4
  %54 = load ptr, ptr %5, align 8
  %55 = load i32, ptr %7, align 4
  %56 = sext i32 %55 to i64
  %57 = getelementptr inbounds %struct.stbrp_rect, ptr %54, i64 %56
  %58 = getelementptr inbounds %struct.stbrp_rect, ptr %57, i32 0, i32 3
  store i32 0, ptr %58, align 4
  br label %108

59:                                               ; preds = %40
  %60 = load ptr, ptr %4, align 8
  %61 = load ptr, ptr %5, align 8
  %62 = load i32, ptr %7, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds %struct.stbrp_rect, ptr %61, i64 %63
  %65 = getelementptr inbounds %struct.stbrp_rect, ptr %64, i32 0, i32 1
  %66 = load i32, ptr %65, align 4
  %67 = load ptr, ptr %5, align 8
  %68 = load i32, ptr %7, align 4
  %69 = sext i32 %68 to i64
  %70 = getelementptr inbounds %struct.stbrp_rect, ptr %67, i64 %69
  %71 = getelementptr inbounds %struct.stbrp_rect, ptr %70, i32 0, i32 2
  %72 = load i32, ptr %71, align 4
  %73 = call { i64, ptr } @stbrp__skyline_pack_rectangle(ptr noundef %60, i32 noundef %66, i32 noundef %72) #2
  %74 = getelementptr inbounds { i64, ptr }, ptr %9, i32 0, i32 0
  %75 = extractvalue { i64, ptr } %73, 0
  store i64 %75, ptr %74, align 8
  %76 = getelementptr inbounds { i64, ptr }, ptr %9, i32 0, i32 1
  %77 = extractvalue { i64, ptr } %73, 1
  store ptr %77, ptr %76, align 8
  %78 = getelementptr inbounds %struct.stbrp__findresult, ptr %9, i32 0, i32 2
  %79 = load ptr, ptr %78, align 8
  %80 = icmp ne ptr %79, null
  br i1 %80, label %81, label %96

81:                                               ; preds = %59
  %82 = getelementptr inbounds %struct.stbrp__findresult, ptr %9, i32 0, i32 0
  %83 = load i32, ptr %82, align 8
  %84 = load ptr, ptr %5, align 8
  %85 = load i32, ptr %7, align 4
  %86 = sext i32 %85 to i64
  %87 = getelementptr inbounds %struct.stbrp_rect, ptr %84, i64 %86
  %88 = getelementptr inbounds %struct.stbrp_rect, ptr %87, i32 0, i32 3
  store i32 %83, ptr %88, align 4
  %89 = getelementptr inbounds %struct.stbrp__findresult, ptr %9, i32 0, i32 1
  %90 = load i32, ptr %89, align 4
  %91 = load ptr, ptr %5, align 8
  %92 = load i32, ptr %7, align 4
  %93 = sext i32 %92 to i64
  %94 = getelementptr inbounds %struct.stbrp_rect, ptr %91, i64 %93
  %95 = getelementptr inbounds %struct.stbrp_rect, ptr %94, i32 0, i32 4
  store i32 %90, ptr %95, align 4
  br label %107

96:                                               ; preds = %59
  %97 = load ptr, ptr %5, align 8
  %98 = load i32, ptr %7, align 4
  %99 = sext i32 %98 to i64
  %100 = getelementptr inbounds %struct.stbrp_rect, ptr %97, i64 %99
  %101 = getelementptr inbounds %struct.stbrp_rect, ptr %100, i32 0, i32 4
  store i32 2147483647, ptr %101, align 4
  %102 = load ptr, ptr %5, align 8
  %103 = load i32, ptr %7, align 4
  %104 = sext i32 %103 to i64
  %105 = getelementptr inbounds %struct.stbrp_rect, ptr %102, i64 %104
  %106 = getelementptr inbounds %struct.stbrp_rect, ptr %105, i32 0, i32 3
  store i32 2147483647, ptr %106, align 4
  br label %107

107:                                              ; preds = %96, %81
  br label %108

108:                                              ; preds = %107, %48
  br label %109

109:                                              ; preds = %108
  %110 = load i32, ptr %7, align 4
  %111 = add nsw i32 %110, 1
  store i32 %111, ptr %7, align 4
  br label %28, !llvm.loop !8

112:                                              ; preds = %28
  %113 = load ptr, ptr %5, align 8
  %114 = load i32, ptr %6, align 4
  %115 = sext i32 %114 to i64
  call void @qsort(ptr noundef %113, i64 noundef %115, i64 noundef 24, ptr noundef @rect_original_order) #2
  store i32 0, ptr %7, align 4
  br label %116

116:                                              ; preds = %154, %112
  %117 = load i32, ptr %7, align 4
  %118 = load i32, ptr %6, align 4
  %119 = icmp slt i32 %117, %118
  br i1 %119, label %120, label %157

120:                                              ; preds = %116
  %121 = load ptr, ptr %5, align 8
  %122 = load i32, ptr %7, align 4
  %123 = sext i32 %122 to i64
  %124 = getelementptr inbounds %struct.stbrp_rect, ptr %121, i64 %123
  %125 = getelementptr inbounds %struct.stbrp_rect, ptr %124, i32 0, i32 3
  %126 = load i32, ptr %125, align 4
  %127 = icmp eq i32 %126, 2147483647
  br i1 %127, label %128, label %136

128:                                              ; preds = %120
  %129 = load ptr, ptr %5, align 8
  %130 = load i32, ptr %7, align 4
  %131 = sext i32 %130 to i64
  %132 = getelementptr inbounds %struct.stbrp_rect, ptr %129, i64 %131
  %133 = getelementptr inbounds %struct.stbrp_rect, ptr %132, i32 0, i32 4
  %134 = load i32, ptr %133, align 4
  %135 = icmp eq i32 %134, 2147483647
  br label %136

136:                                              ; preds = %128, %120
  %137 = phi i1 [ false, %120 ], [ %135, %128 ]
  %138 = xor i1 %137, true
  %139 = zext i1 %138 to i32
  %140 = load ptr, ptr %5, align 8
  %141 = load i32, ptr %7, align 4
  %142 = sext i32 %141 to i64
  %143 = getelementptr inbounds %struct.stbrp_rect, ptr %140, i64 %142
  %144 = getelementptr inbounds %struct.stbrp_rect, ptr %143, i32 0, i32 5
  store i32 %139, ptr %144, align 4
  %145 = load ptr, ptr %5, align 8
  %146 = load i32, ptr %7, align 4
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds %struct.stbrp_rect, ptr %145, i64 %147
  %149 = getelementptr inbounds %struct.stbrp_rect, ptr %148, i32 0, i32 5
  %150 = load i32, ptr %149, align 4
  %151 = icmp ne i32 %150, 0
  br i1 %151, label %153, label %152

152:                                              ; preds = %136
  store i32 0, ptr %8, align 4
  br label %153

153:                                              ; preds = %152, %136
  br label %154

154:                                              ; preds = %153
  %155 = load i32, ptr %7, align 4
  %156 = add nsw i32 %155, 1
  store i32 %156, ptr %7, align 4
  br label %116, !llvm.loop !9

157:                                              ; preds = %116
  %158 = load i32, ptr %8, align 4
  ret i32 %158
}

declare dso_local void @qsort(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @rect_height_compare(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  store ptr %8, ptr %6, align 8
  %9 = load ptr, ptr %5, align 8
  store ptr %9, ptr %7, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = getelementptr inbounds %struct.stbrp_rect, ptr %10, i32 0, i32 2
  %12 = load i32, ptr %11, align 4
  %13 = load ptr, ptr %7, align 8
  %14 = getelementptr inbounds %struct.stbrp_rect, ptr %13, i32 0, i32 2
  %15 = load i32, ptr %14, align 4
  %16 = icmp sgt i32 %12, %15
  br i1 %16, label %17, label %18

17:                                               ; preds = %2
  store i32 -1, ptr %3, align 4
  br label %65

18:                                               ; preds = %2
  %19 = load ptr, ptr %6, align 8
  %20 = getelementptr inbounds %struct.stbrp_rect, ptr %19, i32 0, i32 2
  %21 = load i32, ptr %20, align 4
  %22 = load ptr, ptr %7, align 8
  %23 = getelementptr inbounds %struct.stbrp_rect, ptr %22, i32 0, i32 2
  %24 = load i32, ptr %23, align 4
  %25 = icmp slt i32 %21, %24
  br i1 %25, label %26, label %27

26:                                               ; preds = %18
  store i32 1, ptr %3, align 4
  br label %65

27:                                               ; preds = %18
  %28 = load ptr, ptr %6, align 8
  %29 = getelementptr inbounds %struct.stbrp_rect, ptr %28, i32 0, i32 1
  %30 = load i32, ptr %29, align 4
  %31 = load ptr, ptr %7, align 8
  %32 = getelementptr inbounds %struct.stbrp_rect, ptr %31, i32 0, i32 1
  %33 = load i32, ptr %32, align 4
  %34 = icmp sgt i32 %30, %33
  br i1 %34, label %35, label %36

35:                                               ; preds = %27
  store i32 -1, ptr %3, align 4
  br label %65

36:                                               ; preds = %27
  %37 = load ptr, ptr %6, align 8
  %38 = getelementptr inbounds %struct.stbrp_rect, ptr %37, i32 0, i32 1
  %39 = load i32, ptr %38, align 4
  %40 = load ptr, ptr %7, align 8
  %41 = getelementptr inbounds %struct.stbrp_rect, ptr %40, i32 0, i32 1
  %42 = load i32, ptr %41, align 4
  %43 = icmp slt i32 %39, %42
  br i1 %43, label %44, label %45

44:                                               ; preds = %36
  store i32 1, ptr %3, align 4
  br label %65

45:                                               ; preds = %36
  %46 = load ptr, ptr %6, align 8
  %47 = getelementptr inbounds %struct.stbrp_rect, ptr %46, i32 0, i32 5
  %48 = load i32, ptr %47, align 4
  %49 = load ptr, ptr %7, align 8
  %50 = getelementptr inbounds %struct.stbrp_rect, ptr %49, i32 0, i32 5
  %51 = load i32, ptr %50, align 4
  %52 = icmp slt i32 %48, %51
  br i1 %52, label %53, label %54

53:                                               ; preds = %45
  br label %63

54:                                               ; preds = %45
  %55 = load ptr, ptr %6, align 8
  %56 = getelementptr inbounds %struct.stbrp_rect, ptr %55, i32 0, i32 5
  %57 = load i32, ptr %56, align 4
  %58 = load ptr, ptr %7, align 8
  %59 = getelementptr inbounds %struct.stbrp_rect, ptr %58, i32 0, i32 5
  %60 = load i32, ptr %59, align 4
  %61 = icmp sgt i32 %57, %60
  %62 = zext i1 %61 to i32
  br label %63

63:                                               ; preds = %54, %53
  %64 = phi i32 [ -1, %53 ], [ %62, %54 ]
  store i32 %64, ptr %3, align 4
  br label %65

65:                                               ; preds = %63, %44, %35, %26, %17
  %66 = load i32, ptr %3, align 4
  ret i32 %66
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { i64, ptr } @stbrp__skyline_pack_rectangle(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca %struct.stbrp__findresult, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %13 = load ptr, ptr %5, align 8
  %14 = load i32, ptr %6, align 4
  %15 = load i32, ptr %7, align 4
  %16 = call { i64, ptr } @stbrp__skyline_find_best_pos(ptr noundef %13, i32 noundef %14, i32 noundef %15) #2
  %17 = getelementptr inbounds { i64, ptr }, ptr %4, i32 0, i32 0
  %18 = extractvalue { i64, ptr } %16, 0
  store i64 %18, ptr %17, align 8
  %19 = getelementptr inbounds { i64, ptr }, ptr %4, i32 0, i32 1
  %20 = extractvalue { i64, ptr } %16, 1
  store ptr %20, ptr %19, align 8
  %21 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 2
  %22 = load ptr, ptr %21, align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %38, label %24

24:                                               ; preds = %3
  %25 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 1
  %26 = load i32, ptr %25, align 4
  %27 = load i32, ptr %7, align 4
  %28 = add nsw i32 %26, %27
  %29 = load ptr, ptr %5, align 8
  %30 = getelementptr inbounds %struct.stbrp_context, ptr %29, i32 0, i32 1
  %31 = load i32, ptr %30, align 4
  %32 = icmp sgt i32 %28, %31
  br i1 %32, label %38, label %33

33:                                               ; preds = %24
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds %struct.stbrp_context, ptr %34, i32 0, i32 7
  %36 = load ptr, ptr %35, align 8
  %37 = icmp eq ptr %36, null
  br i1 %37, label %38, label %40

38:                                               ; preds = %33, %24, %3
  %39 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 2
  store ptr null, ptr %39, align 8
  br label %174

40:                                               ; preds = %33
  %41 = load ptr, ptr %5, align 8
  %42 = getelementptr inbounds %struct.stbrp_context, ptr %41, i32 0, i32 7
  %43 = load ptr, ptr %42, align 8
  store ptr %43, ptr %8, align 8
  %44 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 0
  %45 = load i32, ptr %44, align 8
  %46 = load ptr, ptr %8, align 8
  %47 = getelementptr inbounds %struct.stbrp_node, ptr %46, i32 0, i32 0
  store i32 %45, ptr %47, align 8
  %48 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 1
  %49 = load i32, ptr %48, align 4
  %50 = load i32, ptr %7, align 4
  %51 = add nsw i32 %49, %50
  %52 = load ptr, ptr %8, align 8
  %53 = getelementptr inbounds %struct.stbrp_node, ptr %52, i32 0, i32 1
  store i32 %51, ptr %53, align 4
  %54 = load ptr, ptr %8, align 8
  %55 = getelementptr inbounds %struct.stbrp_node, ptr %54, i32 0, i32 2
  %56 = load ptr, ptr %55, align 8
  %57 = load ptr, ptr %5, align 8
  %58 = getelementptr inbounds %struct.stbrp_context, ptr %57, i32 0, i32 7
  store ptr %56, ptr %58, align 8
  %59 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 2
  %60 = load ptr, ptr %59, align 8
  %61 = load ptr, ptr %60, align 8
  store ptr %61, ptr %9, align 8
  %62 = load ptr, ptr %9, align 8
  %63 = getelementptr inbounds %struct.stbrp_node, ptr %62, i32 0, i32 0
  %64 = load i32, ptr %63, align 8
  %65 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 0
  %66 = load i32, ptr %65, align 8
  %67 = icmp slt i32 %64, %66
  br i1 %67, label %68, label %76

68:                                               ; preds = %40
  %69 = load ptr, ptr %9, align 8
  %70 = getelementptr inbounds %struct.stbrp_node, ptr %69, i32 0, i32 2
  %71 = load ptr, ptr %70, align 8
  store ptr %71, ptr %10, align 8
  %72 = load ptr, ptr %8, align 8
  %73 = load ptr, ptr %9, align 8
  %74 = getelementptr inbounds %struct.stbrp_node, ptr %73, i32 0, i32 2
  store ptr %72, ptr %74, align 8
  %75 = load ptr, ptr %10, align 8
  store ptr %75, ptr %9, align 8
  br label %80

76:                                               ; preds = %40
  %77 = load ptr, ptr %8, align 8
  %78 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 2
  %79 = load ptr, ptr %78, align 8
  store ptr %77, ptr %79, align 8
  br label %80

80:                                               ; preds = %76, %68
  br label %81

81:                                               ; preds = %99, %80
  %82 = load ptr, ptr %9, align 8
  %83 = getelementptr inbounds %struct.stbrp_node, ptr %82, i32 0, i32 2
  %84 = load ptr, ptr %83, align 8
  %85 = icmp ne ptr %84, null
  br i1 %85, label %86, label %97

86:                                               ; preds = %81
  %87 = load ptr, ptr %9, align 8
  %88 = getelementptr inbounds %struct.stbrp_node, ptr %87, i32 0, i32 2
  %89 = load ptr, ptr %88, align 8
  %90 = getelementptr inbounds %struct.stbrp_node, ptr %89, i32 0, i32 0
  %91 = load i32, ptr %90, align 8
  %92 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 0
  %93 = load i32, ptr %92, align 8
  %94 = load i32, ptr %6, align 4
  %95 = add nsw i32 %93, %94
  %96 = icmp sle i32 %91, %95
  br label %97

97:                                               ; preds = %86, %81
  %98 = phi i1 [ false, %81 ], [ %96, %86 ]
  br i1 %98, label %99, label %112

99:                                               ; preds = %97
  %100 = load ptr, ptr %9, align 8
  %101 = getelementptr inbounds %struct.stbrp_node, ptr %100, i32 0, i32 2
  %102 = load ptr, ptr %101, align 8
  store ptr %102, ptr %11, align 8
  %103 = load ptr, ptr %5, align 8
  %104 = getelementptr inbounds %struct.stbrp_context, ptr %103, i32 0, i32 7
  %105 = load ptr, ptr %104, align 8
  %106 = load ptr, ptr %9, align 8
  %107 = getelementptr inbounds %struct.stbrp_node, ptr %106, i32 0, i32 2
  store ptr %105, ptr %107, align 8
  %108 = load ptr, ptr %9, align 8
  %109 = load ptr, ptr %5, align 8
  %110 = getelementptr inbounds %struct.stbrp_context, ptr %109, i32 0, i32 7
  store ptr %108, ptr %110, align 8
  %111 = load ptr, ptr %11, align 8
  store ptr %111, ptr %9, align 8
  br label %81, !llvm.loop !10

112:                                              ; preds = %97
  %113 = load ptr, ptr %9, align 8
  %114 = load ptr, ptr %8, align 8
  %115 = getelementptr inbounds %struct.stbrp_node, ptr %114, i32 0, i32 2
  store ptr %113, ptr %115, align 8
  %116 = load ptr, ptr %9, align 8
  %117 = getelementptr inbounds %struct.stbrp_node, ptr %116, i32 0, i32 0
  %118 = load i32, ptr %117, align 8
  %119 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 0
  %120 = load i32, ptr %119, align 8
  %121 = load i32, ptr %6, align 4
  %122 = add nsw i32 %120, %121
  %123 = icmp slt i32 %118, %122
  br i1 %123, label %124, label %131

124:                                              ; preds = %112
  %125 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 0
  %126 = load i32, ptr %125, align 8
  %127 = load i32, ptr %6, align 4
  %128 = add nsw i32 %126, %127
  %129 = load ptr, ptr %9, align 8
  %130 = getelementptr inbounds %struct.stbrp_node, ptr %129, i32 0, i32 0
  store i32 %128, ptr %130, align 8
  br label %131

131:                                              ; preds = %124, %112
  %132 = load ptr, ptr %5, align 8
  %133 = getelementptr inbounds %struct.stbrp_context, ptr %132, i32 0, i32 6
  %134 = load ptr, ptr %133, align 8
  store ptr %134, ptr %9, align 8
  br label %135

135:                                              ; preds = %143, %131
  %136 = load ptr, ptr %9, align 8
  %137 = getelementptr inbounds %struct.stbrp_node, ptr %136, i32 0, i32 0
  %138 = load i32, ptr %137, align 8
  %139 = load ptr, ptr %5, align 8
  %140 = getelementptr inbounds %struct.stbrp_context, ptr %139, i32 0, i32 0
  %141 = load i32, ptr %140, align 8
  %142 = icmp slt i32 %138, %141
  br i1 %142, label %143, label %147

143:                                              ; preds = %135
  %144 = load ptr, ptr %9, align 8
  %145 = getelementptr inbounds %struct.stbrp_node, ptr %144, i32 0, i32 2
  %146 = load ptr, ptr %145, align 8
  store ptr %146, ptr %9, align 8
  br label %135, !llvm.loop !11

147:                                              ; preds = %135
  store i32 0, ptr %12, align 4
  %148 = load ptr, ptr %5, align 8
  %149 = getelementptr inbounds %struct.stbrp_context, ptr %148, i32 0, i32 6
  %150 = load ptr, ptr %149, align 8
  store ptr %150, ptr %9, align 8
  br label %151

151:                                              ; preds = %154, %147
  %152 = load ptr, ptr %9, align 8
  %153 = icmp ne ptr %152, null
  br i1 %153, label %154, label %160

154:                                              ; preds = %151
  %155 = load ptr, ptr %9, align 8
  %156 = getelementptr inbounds %struct.stbrp_node, ptr %155, i32 0, i32 2
  %157 = load ptr, ptr %156, align 8
  store ptr %157, ptr %9, align 8
  %158 = load i32, ptr %12, align 4
  %159 = add nsw i32 %158, 1
  store i32 %159, ptr %12, align 4
  br label %151, !llvm.loop !12

160:                                              ; preds = %151
  %161 = load ptr, ptr %5, align 8
  %162 = getelementptr inbounds %struct.stbrp_context, ptr %161, i32 0, i32 7
  %163 = load ptr, ptr %162, align 8
  store ptr %163, ptr %9, align 8
  br label %164

164:                                              ; preds = %167, %160
  %165 = load ptr, ptr %9, align 8
  %166 = icmp ne ptr %165, null
  br i1 %166, label %167, label %173

167:                                              ; preds = %164
  %168 = load ptr, ptr %9, align 8
  %169 = getelementptr inbounds %struct.stbrp_node, ptr %168, i32 0, i32 2
  %170 = load ptr, ptr %169, align 8
  store ptr %170, ptr %9, align 8
  %171 = load i32, ptr %12, align 4
  %172 = add nsw i32 %171, 1
  store i32 %172, ptr %12, align 4
  br label %164, !llvm.loop !13

173:                                              ; preds = %164
  br label %174

174:                                              ; preds = %173, %38
  %175 = load { i64, ptr }, ptr %4, align 8
  ret { i64, ptr } %175
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @rect_original_order(ptr noundef %0, ptr noundef %1) #0 {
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
  %10 = getelementptr inbounds %struct.stbrp_rect, ptr %9, i32 0, i32 5
  %11 = load i32, ptr %10, align 4
  %12 = load ptr, ptr %6, align 8
  %13 = getelementptr inbounds %struct.stbrp_rect, ptr %12, i32 0, i32 5
  %14 = load i32, ptr %13, align 4
  %15 = icmp slt i32 %11, %14
  br i1 %15, label %16, label %17

16:                                               ; preds = %2
  br label %26

17:                                               ; preds = %2
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds %struct.stbrp_rect, ptr %18, i32 0, i32 5
  %20 = load i32, ptr %19, align 4
  %21 = load ptr, ptr %6, align 8
  %22 = getelementptr inbounds %struct.stbrp_rect, ptr %21, i32 0, i32 5
  %23 = load i32, ptr %22, align 4
  %24 = icmp sgt i32 %20, %23
  %25 = zext i1 %24 to i32
  br label %26

26:                                               ; preds = %17, %16
  %27 = phi i32 [ -1, %16 ], [ %25, %17 ]
  ret i32 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal { i64, ptr } @stbrp__skyline_find_best_pos(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca %struct.stbrp__findresult, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store i32 1073741824, ptr %8, align 4
  store i32 1073741824, ptr %10, align 4
  store ptr null, ptr %14, align 8
  %20 = load i32, ptr %6, align 4
  %21 = load ptr, ptr %5, align 8
  %22 = getelementptr inbounds %struct.stbrp_context, ptr %21, i32 0, i32 2
  %23 = load i32, ptr %22, align 8
  %24 = add nsw i32 %20, %23
  %25 = sub nsw i32 %24, 1
  store i32 %25, ptr %6, align 4
  %26 = load i32, ptr %6, align 4
  %27 = load ptr, ptr %5, align 8
  %28 = getelementptr inbounds %struct.stbrp_context, ptr %27, i32 0, i32 2
  %29 = load i32, ptr %28, align 8
  %30 = srem i32 %26, %29
  %31 = load i32, ptr %6, align 4
  %32 = sub nsw i32 %31, %30
  store i32 %32, ptr %6, align 4
  %33 = load i32, ptr %6, align 4
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds %struct.stbrp_context, ptr %34, i32 0, i32 0
  %36 = load i32, ptr %35, align 8
  %37 = icmp sgt i32 %33, %36
  br i1 %37, label %44, label %38

38:                                               ; preds = %3
  %39 = load i32, ptr %7, align 4
  %40 = load ptr, ptr %5, align 8
  %41 = getelementptr inbounds %struct.stbrp_context, ptr %40, i32 0, i32 1
  %42 = load i32, ptr %41, align 4
  %43 = icmp sgt i32 %39, %42
  br i1 %43, label %44, label %48

44:                                               ; preds = %38, %3
  %45 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 2
  store ptr null, ptr %45, align 8
  %46 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 1
  store i32 0, ptr %46, align 4
  %47 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 0
  store i32 0, ptr %47, align 8
  br label %226

48:                                               ; preds = %38
  %49 = load ptr, ptr %5, align 8
  %50 = getelementptr inbounds %struct.stbrp_context, ptr %49, i32 0, i32 6
  %51 = load ptr, ptr %50, align 8
  store ptr %51, ptr %12, align 8
  %52 = load ptr, ptr %5, align 8
  %53 = getelementptr inbounds %struct.stbrp_context, ptr %52, i32 0, i32 6
  store ptr %53, ptr %11, align 8
  br label %54

54:                                               ; preds = %110, %48
  %55 = load ptr, ptr %12, align 8
  %56 = getelementptr inbounds %struct.stbrp_node, ptr %55, i32 0, i32 0
  %57 = load i32, ptr %56, align 8
  %58 = load i32, ptr %6, align 4
  %59 = add nsw i32 %57, %58
  %60 = load ptr, ptr %5, align 8
  %61 = getelementptr inbounds %struct.stbrp_context, ptr %60, i32 0, i32 0
  %62 = load i32, ptr %61, align 8
  %63 = icmp sle i32 %59, %62
  br i1 %63, label %64, label %116

64:                                               ; preds = %54
  %65 = load ptr, ptr %5, align 8
  %66 = load ptr, ptr %12, align 8
  %67 = load ptr, ptr %12, align 8
  %68 = getelementptr inbounds %struct.stbrp_node, ptr %67, i32 0, i32 0
  %69 = load i32, ptr %68, align 8
  %70 = load i32, ptr %6, align 4
  %71 = call i32 @stbrp__skyline_find_min_y(ptr noundef %65, ptr noundef %66, i32 noundef %69, i32 noundef %70, ptr noundef %16) #2
  store i32 %71, ptr %15, align 4
  %72 = load ptr, ptr %5, align 8
  %73 = getelementptr inbounds %struct.stbrp_context, ptr %72, i32 0, i32 4
  %74 = load i32, ptr %73, align 8
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %76, label %84

76:                                               ; preds = %64
  %77 = load i32, ptr %15, align 4
  %78 = load i32, ptr %10, align 4
  %79 = icmp slt i32 %77, %78
  br i1 %79, label %80, label %83

80:                                               ; preds = %76
  %81 = load i32, ptr %15, align 4
  store i32 %81, ptr %10, align 4
  %82 = load ptr, ptr %11, align 8
  store ptr %82, ptr %14, align 8
  br label %83

83:                                               ; preds = %80, %76
  br label %110

84:                                               ; preds = %64
  %85 = load i32, ptr %15, align 4
  %86 = load i32, ptr %7, align 4
  %87 = add nsw i32 %85, %86
  %88 = load ptr, ptr %5, align 8
  %89 = getelementptr inbounds %struct.stbrp_context, ptr %88, i32 0, i32 1
  %90 = load i32, ptr %89, align 4
  %91 = icmp sle i32 %87, %90
  br i1 %91, label %92, label %109

92:                                               ; preds = %84
  %93 = load i32, ptr %15, align 4
  %94 = load i32, ptr %10, align 4
  %95 = icmp slt i32 %93, %94
  br i1 %95, label %104, label %96

96:                                               ; preds = %92
  %97 = load i32, ptr %15, align 4
  %98 = load i32, ptr %10, align 4
  %99 = icmp eq i32 %97, %98
  br i1 %99, label %100, label %108

100:                                              ; preds = %96
  %101 = load i32, ptr %16, align 4
  %102 = load i32, ptr %8, align 4
  %103 = icmp slt i32 %101, %102
  br i1 %103, label %104, label %108

104:                                              ; preds = %100, %92
  %105 = load i32, ptr %15, align 4
  store i32 %105, ptr %10, align 4
  %106 = load i32, ptr %16, align 4
  store i32 %106, ptr %8, align 4
  %107 = load ptr, ptr %11, align 8
  store ptr %107, ptr %14, align 8
  br label %108

108:                                              ; preds = %104, %100, %96
  br label %109

109:                                              ; preds = %108, %84
  br label %110

110:                                              ; preds = %109, %83
  %111 = load ptr, ptr %12, align 8
  %112 = getelementptr inbounds %struct.stbrp_node, ptr %111, i32 0, i32 2
  store ptr %112, ptr %11, align 8
  %113 = load ptr, ptr %12, align 8
  %114 = getelementptr inbounds %struct.stbrp_node, ptr %113, i32 0, i32 2
  %115 = load ptr, ptr %114, align 8
  store ptr %115, ptr %12, align 8
  br label %54, !llvm.loop !14

116:                                              ; preds = %54
  %117 = load ptr, ptr %14, align 8
  %118 = icmp eq ptr %117, null
  br i1 %118, label %119, label %120

119:                                              ; preds = %116
  br label %125

120:                                              ; preds = %116
  %121 = load ptr, ptr %14, align 8
  %122 = load ptr, ptr %121, align 8
  %123 = getelementptr inbounds %struct.stbrp_node, ptr %122, i32 0, i32 0
  %124 = load i32, ptr %123, align 8
  br label %125

125:                                              ; preds = %120, %119
  %126 = phi i32 [ 0, %119 ], [ %124, %120 ]
  store i32 %126, ptr %9, align 4
  %127 = load ptr, ptr %5, align 8
  %128 = getelementptr inbounds %struct.stbrp_context, ptr %127, i32 0, i32 4
  %129 = load i32, ptr %128, align 8
  %130 = icmp eq i32 %129, 1
  br i1 %130, label %131, label %219

131:                                              ; preds = %125
  %132 = load ptr, ptr %5, align 8
  %133 = getelementptr inbounds %struct.stbrp_context, ptr %132, i32 0, i32 6
  %134 = load ptr, ptr %133, align 8
  store ptr %134, ptr %13, align 8
  %135 = load ptr, ptr %5, align 8
  %136 = getelementptr inbounds %struct.stbrp_context, ptr %135, i32 0, i32 6
  %137 = load ptr, ptr %136, align 8
  store ptr %137, ptr %12, align 8
  %138 = load ptr, ptr %5, align 8
  %139 = getelementptr inbounds %struct.stbrp_context, ptr %138, i32 0, i32 6
  store ptr %139, ptr %11, align 8
  br label %140

140:                                              ; preds = %146, %131
  %141 = load ptr, ptr %13, align 8
  %142 = getelementptr inbounds %struct.stbrp_node, ptr %141, i32 0, i32 0
  %143 = load i32, ptr %142, align 8
  %144 = load i32, ptr %6, align 4
  %145 = icmp slt i32 %143, %144
  br i1 %145, label %146, label %150

146:                                              ; preds = %140
  %147 = load ptr, ptr %13, align 8
  %148 = getelementptr inbounds %struct.stbrp_node, ptr %147, i32 0, i32 2
  %149 = load ptr, ptr %148, align 8
  store ptr %149, ptr %13, align 8
  br label %140, !llvm.loop !15

150:                                              ; preds = %140
  br label %151

151:                                              ; preds = %214, %150
  %152 = load ptr, ptr %13, align 8
  %153 = icmp ne ptr %152, null
  br i1 %153, label %154, label %218

154:                                              ; preds = %151
  %155 = load ptr, ptr %13, align 8
  %156 = getelementptr inbounds %struct.stbrp_node, ptr %155, i32 0, i32 0
  %157 = load i32, ptr %156, align 8
  %158 = load i32, ptr %6, align 4
  %159 = sub nsw i32 %157, %158
  store i32 %159, ptr %17, align 4
  br label %160

160:                                              ; preds = %168, %154
  %161 = load ptr, ptr %12, align 8
  %162 = getelementptr inbounds %struct.stbrp_node, ptr %161, i32 0, i32 2
  %163 = load ptr, ptr %162, align 8
  %164 = getelementptr inbounds %struct.stbrp_node, ptr %163, i32 0, i32 0
  %165 = load i32, ptr %164, align 8
  %166 = load i32, ptr %17, align 4
  %167 = icmp sle i32 %165, %166
  br i1 %167, label %168, label %174

168:                                              ; preds = %160
  %169 = load ptr, ptr %12, align 8
  %170 = getelementptr inbounds %struct.stbrp_node, ptr %169, i32 0, i32 2
  store ptr %170, ptr %11, align 8
  %171 = load ptr, ptr %12, align 8
  %172 = getelementptr inbounds %struct.stbrp_node, ptr %171, i32 0, i32 2
  %173 = load ptr, ptr %172, align 8
  store ptr %173, ptr %12, align 8
  br label %160, !llvm.loop !16

174:                                              ; preds = %160
  %175 = load ptr, ptr %5, align 8
  %176 = load ptr, ptr %12, align 8
  %177 = load i32, ptr %17, align 4
  %178 = load i32, ptr %6, align 4
  %179 = call i32 @stbrp__skyline_find_min_y(ptr noundef %175, ptr noundef %176, i32 noundef %177, i32 noundef %178, ptr noundef %19) #2
  store i32 %179, ptr %18, align 4
  %180 = load i32, ptr %18, align 4
  %181 = load i32, ptr %7, align 4
  %182 = add nsw i32 %180, %181
  %183 = load ptr, ptr %5, align 8
  %184 = getelementptr inbounds %struct.stbrp_context, ptr %183, i32 0, i32 1
  %185 = load i32, ptr %184, align 4
  %186 = icmp sle i32 %182, %185
  br i1 %186, label %187, label %214

187:                                              ; preds = %174
  %188 = load i32, ptr %18, align 4
  %189 = load i32, ptr %10, align 4
  %190 = icmp sle i32 %188, %189
  br i1 %190, label %191, label %213

191:                                              ; preds = %187
  %192 = load i32, ptr %18, align 4
  %193 = load i32, ptr %10, align 4
  %194 = icmp slt i32 %192, %193
  br i1 %194, label %207, label %195

195:                                              ; preds = %191
  %196 = load i32, ptr %19, align 4
  %197 = load i32, ptr %8, align 4
  %198 = icmp slt i32 %196, %197
  br i1 %198, label %207, label %199

199:                                              ; preds = %195
  %200 = load i32, ptr %19, align 4
  %201 = load i32, ptr %8, align 4
  %202 = icmp eq i32 %200, %201
  br i1 %202, label %203, label %212

203:                                              ; preds = %199
  %204 = load i32, ptr %17, align 4
  %205 = load i32, ptr %9, align 4
  %206 = icmp slt i32 %204, %205
  br i1 %206, label %207, label %212

207:                                              ; preds = %203, %195, %191
  %208 = load i32, ptr %17, align 4
  store i32 %208, ptr %9, align 4
  %209 = load i32, ptr %18, align 4
  store i32 %209, ptr %10, align 4
  %210 = load i32, ptr %19, align 4
  store i32 %210, ptr %8, align 4
  %211 = load ptr, ptr %11, align 8
  store ptr %211, ptr %14, align 8
  br label %212

212:                                              ; preds = %207, %203, %199
  br label %213

213:                                              ; preds = %212, %187
  br label %214

214:                                              ; preds = %213, %174
  %215 = load ptr, ptr %13, align 8
  %216 = getelementptr inbounds %struct.stbrp_node, ptr %215, i32 0, i32 2
  %217 = load ptr, ptr %216, align 8
  store ptr %217, ptr %13, align 8
  br label %151, !llvm.loop !17

218:                                              ; preds = %151
  br label %219

219:                                              ; preds = %218, %125
  %220 = load ptr, ptr %14, align 8
  %221 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 2
  store ptr %220, ptr %221, align 8
  %222 = load i32, ptr %9, align 4
  %223 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 0
  store i32 %222, ptr %223, align 8
  %224 = load i32, ptr %10, align 4
  %225 = getelementptr inbounds %struct.stbrp__findresult, ptr %4, i32 0, i32 1
  store i32 %224, ptr %225, align 4
  br label %226

226:                                              ; preds = %219, %44
  %227 = load { i64, ptr }, ptr %4, align 8
  ret { i64, ptr } %227
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbrp__skyline_find_min_y(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store ptr %1, ptr %7, align 8
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  %17 = load ptr, ptr %7, align 8
  store ptr %17, ptr %11, align 8
  %18 = load i32, ptr %8, align 4
  %19 = load i32, ptr %9, align 4
  %20 = add nsw i32 %18, %19
  store i32 %20, ptr %12, align 4
  store i32 0, ptr %13, align 4
  store i32 0, ptr %15, align 4
  store i32 0, ptr %14, align 4
  br label %21

21:                                               ; preds = %106, %5
  %22 = load ptr, ptr %11, align 8
  %23 = getelementptr inbounds %struct.stbrp_node, ptr %22, i32 0, i32 0
  %24 = load i32, ptr %23, align 8
  %25 = load i32, ptr %12, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %27, label %110

27:                                               ; preds = %21
  %28 = load ptr, ptr %11, align 8
  %29 = getelementptr inbounds %struct.stbrp_node, ptr %28, i32 0, i32 1
  %30 = load i32, ptr %29, align 4
  %31 = load i32, ptr %13, align 4
  %32 = icmp sgt i32 %30, %31
  br i1 %32, label %33, label %74

33:                                               ; preds = %27
  %34 = load i32, ptr %14, align 4
  %35 = load ptr, ptr %11, align 8
  %36 = getelementptr inbounds %struct.stbrp_node, ptr %35, i32 0, i32 1
  %37 = load i32, ptr %36, align 4
  %38 = load i32, ptr %13, align 4
  %39 = sub nsw i32 %37, %38
  %40 = mul nsw i32 %34, %39
  %41 = load i32, ptr %15, align 4
  %42 = add nsw i32 %41, %40
  store i32 %42, ptr %15, align 4
  %43 = load ptr, ptr %11, align 8
  %44 = getelementptr inbounds %struct.stbrp_node, ptr %43, i32 0, i32 1
  %45 = load i32, ptr %44, align 4
  store i32 %45, ptr %13, align 4
  %46 = load ptr, ptr %11, align 8
  %47 = getelementptr inbounds %struct.stbrp_node, ptr %46, i32 0, i32 0
  %48 = load i32, ptr %47, align 8
  %49 = load i32, ptr %8, align 4
  %50 = icmp slt i32 %48, %49
  br i1 %50, label %51, label %61

51:                                               ; preds = %33
  %52 = load ptr, ptr %11, align 8
  %53 = getelementptr inbounds %struct.stbrp_node, ptr %52, i32 0, i32 2
  %54 = load ptr, ptr %53, align 8
  %55 = getelementptr inbounds %struct.stbrp_node, ptr %54, i32 0, i32 0
  %56 = load i32, ptr %55, align 8
  %57 = load i32, ptr %8, align 4
  %58 = sub nsw i32 %56, %57
  %59 = load i32, ptr %14, align 4
  %60 = add nsw i32 %59, %58
  store i32 %60, ptr %14, align 4
  br label %73

61:                                               ; preds = %33
  %62 = load ptr, ptr %11, align 8
  %63 = getelementptr inbounds %struct.stbrp_node, ptr %62, i32 0, i32 2
  %64 = load ptr, ptr %63, align 8
  %65 = getelementptr inbounds %struct.stbrp_node, ptr %64, i32 0, i32 0
  %66 = load i32, ptr %65, align 8
  %67 = load ptr, ptr %11, align 8
  %68 = getelementptr inbounds %struct.stbrp_node, ptr %67, i32 0, i32 0
  %69 = load i32, ptr %68, align 8
  %70 = sub nsw i32 %66, %69
  %71 = load i32, ptr %14, align 4
  %72 = add nsw i32 %71, %70
  store i32 %72, ptr %14, align 4
  br label %73

73:                                               ; preds = %61, %51
  br label %106

74:                                               ; preds = %27
  %75 = load ptr, ptr %11, align 8
  %76 = getelementptr inbounds %struct.stbrp_node, ptr %75, i32 0, i32 2
  %77 = load ptr, ptr %76, align 8
  %78 = getelementptr inbounds %struct.stbrp_node, ptr %77, i32 0, i32 0
  %79 = load i32, ptr %78, align 8
  %80 = load ptr, ptr %11, align 8
  %81 = getelementptr inbounds %struct.stbrp_node, ptr %80, i32 0, i32 0
  %82 = load i32, ptr %81, align 8
  %83 = sub nsw i32 %79, %82
  store i32 %83, ptr %16, align 4
  %84 = load i32, ptr %16, align 4
  %85 = load i32, ptr %14, align 4
  %86 = add nsw i32 %84, %85
  %87 = load i32, ptr %9, align 4
  %88 = icmp sgt i32 %86, %87
  br i1 %88, label %89, label %93

89:                                               ; preds = %74
  %90 = load i32, ptr %9, align 4
  %91 = load i32, ptr %14, align 4
  %92 = sub nsw i32 %90, %91
  store i32 %92, ptr %16, align 4
  br label %93

93:                                               ; preds = %89, %74
  %94 = load i32, ptr %16, align 4
  %95 = load i32, ptr %13, align 4
  %96 = load ptr, ptr %11, align 8
  %97 = getelementptr inbounds %struct.stbrp_node, ptr %96, i32 0, i32 1
  %98 = load i32, ptr %97, align 4
  %99 = sub nsw i32 %95, %98
  %100 = mul nsw i32 %94, %99
  %101 = load i32, ptr %15, align 4
  %102 = add nsw i32 %101, %100
  store i32 %102, ptr %15, align 4
  %103 = load i32, ptr %16, align 4
  %104 = load i32, ptr %14, align 4
  %105 = add nsw i32 %104, %103
  store i32 %105, ptr %14, align 4
  br label %106

106:                                              ; preds = %93, %73
  %107 = load ptr, ptr %11, align 8
  %108 = getelementptr inbounds %struct.stbrp_node, ptr %107, i32 0, i32 2
  %109 = load ptr, ptr %108, align 8
  store ptr %109, ptr %11, align 8
  br label %21, !llvm.loop !18

110:                                              ; preds = %21
  %111 = load i32, ptr %15, align 4
  %112 = load ptr, ptr %10, align 8
  store i32 %111, ptr %112, align 4
  %113 = load i32, ptr %13, align 4
  ret i32 %113
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #2 = { nobuiltin "no-builtins" }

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
