# OnDemandPointerAnalyzer

[课程项目报告](REPORT.md) · [安装](#安装) · [运行](#运行) · [读取结果](#读取结果)

对单个 LLVM IR 函数执行 Hybrid Strong 静态后向切片。输入一条或多条目标指令，输出每条目标对应的指令集合。默认启用按需双向指针查询和路径局部的完整覆写截断。

## 安装

以下命令在 Python 3.14.3 和 llvmlite 0.46.0 上验证。

```sh
git clone https://github.com/JosaIsMe/OnDemandPointerAnalyzer.git
cd OnDemandPointerAnalyzer
python -m pip install -r requirements-llvm.txt
python llvm_slicing.py --help
```

## 运行

准备文本格式的 LLVM IR 文件。以下最小输入可保存为 `input.ll`。

```llvm
define i32 @read_value() {
entry:
  %x = alloca i32
  store i32 1, ptr %x
  store i32 2, ptr %x
  %value = load i32, ptr %x
  ret i32 %value
}
```

在 PowerShell 或 Bash 中运行以下命令。

```sh
python llvm_slicing.py input.ll read_value '%value'
python llvm_slicing.py input.ll read_value '%value' b0.5 --threshold 4
```

- 第一个参数是文件路径，第二个参数是函数名，省略 `@`。
- 后续参数为一个或多个切片目标。命名指令可用 `%value`。无名指令或没有返回值的指令用 `b块号.指令号`，基本块按出现顺序从 0 开始，块内指令从 1 开始。上例的 `b0.5` 是 `ret`。
- `--threshold` 为非负整数，默认 4。回溯时遇到的不同候选写入地址数超过该值，就切换到按对象反查。

## 读取结果

程序将 JSON 写到标准输出。第一条命令的 `slices["%value"]` 应包含 `b0.1`、`b0.3`、`b0.4`。写入 2 完全覆盖了写入 1，因此保留后一次写入。每个切片按原 IR 顺序列出指令 ID 和文本，供检查依赖，不能直接作为可运行的 LLVM 模块。

- `unique_pointer_facts` 为去重后的指针与对象配对数。
- `cfg_visits` 为查找内存写入时访问的控制流节点次数。
- `cutoffs` 为确认完整覆写并停止回溯当前路径的次数。当前仅识别直接访问入口块同一 alloca 且访问类型相同的情况。

一次调用中的多个目标共享缓存，计数为该次调用的合计。如需各目标独立的统计，请分开运行。

输入限于支持的单函数 IR 子集，包括整数运算、默认地址空间指针、普通 load/store、inbounds GEP、phi、select 和分支。字段合并处理，外部指针参数可能互相别名。不支持函数调用、全局地址、原子或 volatile 访问等。若输入超出范围，程序会报告错误。
