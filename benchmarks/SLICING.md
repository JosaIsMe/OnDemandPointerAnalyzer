# 后向切片与指针分析基准

切片器的输入是单过程、单出口的规范化 CFG。切片准则是指令 ID，输出是与它有传递数据或控制依赖的指令 ID 集合，包含准则自身。节点可表示任意粒度的 IR 指令，示例中每个节点表示一个操作。

```powershell
python -B slicing.py benchmarks/slicing-example.json read --backend demand
python -B slicing.py benchmarks/slicing-example.json read --backend eager
python -B -m benchmarks.slicing_baselines --repeat 15
python -B -m unittest -v
```

## 输入

- `entry` 和 `exit` 指定入口和唯一出口。每个指令都必须从入口可达且存在通往出口的路径。多个返回点可各自连到一个合成出口。
- `instructions` 以指令 ID 为键。每条记录可声明 `successors`、用到的 SSA 值所对应的 `scalar_defs` 指令 ID，以及内存访问地址 `reads` 和 `writes`。用于计算内存地址或控制谓词的 SSA 值也应包含在 `scalar_defs` 中。
- `pointer_nodes`、`objects` 和 `constraints` 描述对应的 Andersen 模型。对象也是节点，内存地址必须是已声明的节点。约束形式为 `addr p o`、`copy p q`、`load p q` 和 `store p q`，最后一种表示 `*p = q`。

切片层以 SSA 定义、CFG 控制依赖和沿 CFG 可到达读取点的可能别名写入为依赖。内存采用对象级弱更新，分支和循环中的潜在写入都保留。当前输入由规范化 IR 或生成器提供，调用图、外部调用摘要、源语言前端及字节范围强更新尚未接入。

## 对照方法

两种模式共享 CFG、控制依赖、内存回溯、切片遍历和依赖缓存。Eager 用增量事实队列事先求完整 Andersen 解，Demand 建索引后随切片查询求解。每种模式在一次工作负载内复用同一会话，每轮重复重新起一对独立会话。七种工作负载的每个准则均逐项检查完整切片节点集合，预期值来自用例构造。测试还将两个指针求解器的结果与独立约束扫描求解器比较。

| 工作负载 | 查询形态 | Eager 唯一指针事实 | Demand 唯一指针事实 |
| --- | --- | ---: | ---: |
| loop_merge | 循环前和循环体都可能写入 | 2 | 2 |
| scalar_only | 无内存访问的准则 | 1,024 | 0 |
| local_small | 16 个独立区域里查一个 | 256 | 16 |
| local_large | 256 个独立区域里查一个 | 4,096 | 16 |
| quarter_coverage | 同一会话查询 16/64 个区域 | 1,024 | 256 |
| full_coverage | 同一会话查询 64/64 个区域 | 1,024 | 1,024 |
| shared_slot | 单个准则触发共享指针单元 | 5,056 | 961 |

`unique_pointer_facts` 统计去重后的 `(节点, 对象)` 对，正向与反向表里的相同事实只计一次。`demand_table_entries` 统计实际表项，可包含正反向重复。`points_to_requests` 统计切片器发出的请求次数，包含缓存命中。`memory_candidates` 统计切片过程中检查的候选写地址次数。两种模式的后两项必须一致。

CSV 的毫秒数为单机重复运行的中位数。计时包含各后端建索引或预求解，以及运行该批切片准则的成本。公共 CFG 和控制依赖构建、输入生成、结果验证与统计在计时区间之外。事实数反映已物化分析结果的规模，反向查询、记录订阅和传播都另外耗时。完全覆盖时，两种模式物化的唯一事实数相同，按需模式还涉及反向表和查询调度。共享单元使单个局部准则也可能触发跨区域传播。
