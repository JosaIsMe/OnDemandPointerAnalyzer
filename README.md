# OnDemandPointerAnalyzer

单过程 LLVM IR 静态后向切片原型。切片器遇到内存读取时，沿控制流图回溯写入，按需查询 Andersen 指针关系。Hybrid 统计不同写地址，默认在遇到第 5 个地址时切换到对象反查。

[实验报告](REPORT.md) · [10 分钟讲稿](PRESENTATION.md) · [结账示例](checkout.c) · [算法讨论](MENTAL-MODEL.md)

## 从一个问题开始

打开 demand-slicing.html 可以离线交互演示。要看实际 LLVM 分析，在本目录运行 python -B demo.py。

先问 result 读到的数从哪里来。看 benchmarks/slicing-example.ll 的最后几行，result 从 q 读取。沿两条分支往回看，a 和 p 都指向 x，所以两次写入 1、2 都要保留。写入 9 的目标是独立的 y，可以排除。flag 决定执行哪次写入，也要保留。分析器会保留用于找到地址的指令。

切片回答哪些指令可能影响结果。指针分析帮我们判断两个地址是否可能指向同一块内存。按需算法在倒查遇到这类问题时才求解相关指针关系，算过的答案可以复用。仍需先读取整个函数并建立索引。

## 运行

克隆后在项目目录运行以下命令（验证环境为 Python 3.14.3）。完整 LLVM 测试需要安装 llvmlite。

    python -m pip install -r requirements-llvm.txt
    python -B demo.py
    python -B -m unittest

结账程序使用手工构造的 C 行级模型，输出每一步的 JSON 记录并与全量基线核对。无需 LLVM 依赖。

    python -B checkout_trace.py

若本地另有 .local-deps 目录，使用其中的依赖执行测试时可以在 PowerShell 当前窗口执行以下命令。

    $env:PYTHONPATH="$PWD\.local-deps"
    python -B -m unittest

## 代码入口

- llvm_slicing.py 读取支持的 LLVM IR 子集，定位切片目标。
- slicing.py 计算切片，points_to.py 回答指针问题。
- benchmarks/ 含输入、实验脚本和结果。已有 stb IR，重新编译才需另备 Zig 0.14.1。
- REPORT.md 说明实验结果和限制。MENTAL-MODEL.md 用于讨论算法。

## 数据来源

- [LLVM 20.1.8 回归测试](https://github.com/llvm/llvm-project/tree/llvmorg-20.1.8/llvm/test) 的选取范围见 benchmarks/fetch_llvm.py，随附 [LLVM 许可](benchmarks/llvm-inputs/LICENSE.TXT)。
- [stb 固定版本](https://github.com/nothings/stb/tree/21866938dc8288aec83f31bb02e655a0d3847cd7) 的许可随源码保留。对应的 .ll 文件由 benchmarks/compile_stb.py 生成。
