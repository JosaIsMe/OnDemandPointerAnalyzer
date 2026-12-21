# 依赖图 Benchmark

这些是 analyzer.py 接受的合成 JSON 图，不是 C/C++ 前端基准。仅需 Python 标准库。对象身份由生成器作为合成模型的精确分配对象证明提供，不代表从变量名推断别名。

在项目根目录运行：

```powershell
python benchmarks/generate.py
python analyzer.py --input benchmarks/inputs/budget_competition.json --budget 1
python benchmarks/run.py
python benchmarks/run.py --budgets 0 1 2 8 128 --repeat 15
```

| 输入 | 检查目标 |
| --- | --- |
| budget_competition | 小分支在前，一次预算下 benefit 应比 ordered 少访问节点 |
| reverse_order | 大分支在前，避免只展示有利输入顺序 |
| shared_regions | 确定依赖仍需要全部分支，benefit 不应查询 |
| unknown_objects | 缺失对象证明，所有依赖保留 |
| same_object | 同一对象，不能删边 |
| cyclic_unknown | 循环终止且未知依赖保留 |
| threshold_equal | probability × summary_work 等于 cost，不触发 benefit 查询 |
| low_probability | 低成功概率下主动放弃查询 |
| wide_fan_in | 128 个候选分支和预算扫描 |
| deep_chain | 10000 节点深链及迭代遍历 |

run.py 对每个模式和预算预热一次、重复运行七次，输出 results.csv。独立可达性遍历分别计算保守切片和删除全部可证明虚假边后的理想切片，检查输出在两者之间、预算上限、工作量，以及充分预算下 ordered 的切片。excess_nodes 为相对理想切片多出的节点数。

计时只覆盖 analyze，排除 JSON 加载、生成和验证；报告中位数。work、cost、probability、summary_work 是抽象合成参数，墙钟时间不能证明真实别名分析的性能优势。循环输入使用未知证明，主要检验遍历；摘要不用于精确循环收益测量。当前 benefit 按 summary_work 排序，并非按收益成本比排序。
