# LLVM 公开回归用例的切片实验

输入取自 [LLVM 20.1.8](https://github.com/llvm/llvm-project/tree/llvmorg-20.1.8/llvm/test) 的 Analysis/BasicAA、Analysis/MemorySSA、Transforms/Mem2Reg 三个目录直属的全部 231 个 .ll 文件。下载脚本按 Git blob 哈希核验原文件，保留原目录。LLVM 测试输入遵循上游 [许可证](https://github.com/llvm/llvm-project/blob/llvmorg-20.1.8/llvm/LICENSE.TXT)。实验只解析 IR，不执行其中的测试命令。

## 复现

```powershell
python -m pip install -r requirements-llvm.txt
python -B benchmarks/fetch_llvm.py
python -B -m benchmarks.public_llvm
```

已下载输入时可直接运行最后一条。public-coverage.csv 列出每个函数的接入状态及首个失败原因，public-results.csv 按文件、函数、指令 ID 列出逐准则结果。

## 方法

对每个成功转换的函数选择所有 load 和 ret（包括 ret void）。每条准则独立创建冷缓存会话。B2 全量求指针，B3 建索引并按需求指针，两者共用控制依赖、按需内存回溯与弱更新。默认地址空间的指针参数共享自指的外部对象，允许参数间别名。结果相等检查逐项比较指令集合以及切片器发出的指针请求次数。LLVM 自带的测试断言面向其各自的优化或分析，切片正确性检查以 B2 为参照。

每个后端先独立测一次 tracemalloc 峰值，随后关闭追踪，交替次序重复计时 30 次。时间包含后端初始化和切片，排除 IR 解析、CFG 与控制依赖构建、结果校验及统计。时间汇总为每个准则中位数之和。峰值比较取各准则的 Python 分配峰值均值，不含 LLVM 原生分配。事实数为每次查询内去重后跨准则相加。

## 结果

657 个定义中 106 个可分析，分布在 36 个文件内。551 个跳过的函数中，205 个首先遇到不支持的 call，136 个首先遇到缺少 inbounds 的 GEP。成功样本最大为 33 条指令。

| 目录 | 有结果文件 | 准则数 | 触发指针查询 | B2 事实 | B3 事实 |
| --- | ---: | ---: | ---: | ---: | ---: |
| BasicAA | 18 | 226 | 48 | 1278 | 256 |
| MemorySSA | 8 | 43 | 25 | 116 | 58 |
| Mem2Reg | 10 | 62 | 39 | 212 | 61 |

331 个准则的切片均一致。实际触发指针查询的 112 个准则中，78 个减少了事实数，合计从 544 降至 375。三轮复测中，此组耗时增加约 30%，Python 平均峰值增加约 27%。其余 219 个准则省去全部指针事实传播，耗时下降约 35%。总体耗时下降约 4%，结果受两组准则比例影响。微型函数中索引、反向查询和订阅的相对成本可能很高，各项原因仍需独立测量。
