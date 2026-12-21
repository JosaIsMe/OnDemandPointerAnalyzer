define i32 @demo(i1 %flag) {
entry:
  %x = alloca i32
  %y = alloca i32
  %unused = alloca i32
  %slot = alloca ptr
  store ptr %x, ptr %slot
  %p = load ptr, ptr %slot
  br i1 %flag, label %left, label %right

left:
  %a = getelementptr inbounds i32, ptr %x, i64 0
  store i32 1, ptr %a
  br label %join

right:
  store i32 2, ptr %p
  br label %join

join:
  %q = phi ptr [ %a, %left ], [ %p, %right ]
  store i32 9, ptr %y
  %result = load i32, ptr %q
  ret i32 %result
}
