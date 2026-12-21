# OnDemandPointerAnalyzer 课程项目报告

## 1. 工具解决什么问题

排查一个函数的返回值时，沿 SSA 定义能找到参与计算的操作数。遇到 `load` 后，定义链只能告诉我们读取了哪个地址。要找出值的来源，还需要判断此前哪些写入可能访问同一位置，以及哪些分支决定了这些写入是否执行。

OnDemandPointerAnalyzer 是一个面向 LLVM IR 的命令行静态分析工具。用户指定函数和关心的指令，工具从该指令出发，沿标量、控制和内存依赖向后追踪，输出可能影响目标的 IR 指令集合。整个过程无需运行被分析的程序。

项目的主要设计目标是减少单次切片需要求解的指针关系。工具先为函数建立索引，等切片器遇到需要判断别名的读写操作时，再向指针求解器发起查询。

## 2. 如何使用和检查结果

安装依赖并准备文本格式的 `.ll` 文件。完整的可运行输入见 [README 的运行说明](README.md#运行)。命令格式如下。

```sh
python -m pip install -r requirements-llvm.txt
python llvm_slicing.py input.ll read_value '%value' b0.5 --threshold 4
```

第一个参数是 IR 文件，第二个参数是函数名，后面可以指定多个切片目标。命名指令可直接写 SSA 名称。无名指令使用 `b块号.指令号`，块号从 0 开始，块内指令号从 1 开始。程序按输入文件中的指令顺序输出 JSON。

使用 README 中的输入，可从三个方面检查工具行为。

| 检查项 | 预期结果 | 原因 |
|---|---|---|
| 以读取指令 `%value` 为目标 | 保留 `b0.1`、`b0.3`、`b0.4` | 保留地址定义、最后一次写入和读取本身 |
| 以返回指令 `b0.5` 为目标 | 在上述集合中增加 `b0.5` | 返回指令使用了读取结果 |
| 查看统计字段 | `cutoffs = 1`，`cfg_visits = 1`，`unique_pointer_facts = 0` | 可直接确认完整覆写，两个目标共享同一条读取的分析结果 |

查看 `slices` 时，先找到目标，再根据指令 ID 对照原函数。输出保留了每条指令的 IR 文本。它是供检查依赖的指令列表，省去了重新构造可执行函数所需的基本块和分支修补。

## 3. 工具内部如何工作

**图 1　从 LLVM IR 到后向切片**　实线表示分析流程，虚线表示按需调用指针求解器。图中的函数名与源码一致。

![图 1　从 LLVM IR 到后向切片的函数调用与分析流程](analysis-flow.svg)

沿实线看，`slice()` 每次取出一条指令，`dependencies()` 返回它的直接依赖。遇到内存读取时，`_reaching_writes()` 先检查能否截断当前路径。其余路径按需查询读地址指向的对象，再选择正向检查或反查。虚线上的查询结果返回调用处，只有筛选出的相关写入才作为内存依赖进入切片队列。

### 3.1 模块分工

| 源文件 | 主要入口 | 职责 |
|---|---|---|
| [llvm_slicing.py](llvm_slicing.py) | [main](llvm_slicing.py#L158-L183) · [lower_llvm 与 _lower_function](llvm_slicing.py#L35-L155) | 用 llvmlite 解析和验证 IR，定位目标，输出 JSON |
| [slicing.py](slicing.py) | [SliceGraph](slicing.py#L20-L105) · [slice 与 dependencies](slicing.py#L136-L155) · [_reaching_writes](slicing.py#L157-L206) · [两种查询策略](slicing.py#L208-L219) | 建立控制流和控制依赖，回溯写入，计算切片 |
| [points_to.py](points_to.py) | [points_to 与 pointed_by](points_to.py#L76-L84) · [_solve](points_to.py#L86-L96) · [_expand](points_to.py#L120-L136) | 保存指针约束，按需回答正向和反向查询 |

`main()` 在创建 `BackwardSlicer` 时传入 `solver.points_to` 和 `solver.pointed_by`。在 [切片器构造函数](slicing.py#L111-L134) 中，这两个方法分别保存为 `self._points_to` 和 `self._pointed_by`，对应图中的两个查询方向。

### 3.2 分析框架：后向切片与可达写入

给定函数和目标指令 `c`，工具执行两层搜索。外层 `Slice` 沿依赖关系寻找影响 `c` 的指令。内层 `ReachingWrites` 从一次内存读取出发，沿控制流图（CFG）反向寻找可能提供这次读取值的写入。内层返回的写入作为直接依赖，交给外层继续展开。

**预处理**　每个函数建立一次下列索引，供所有切片目标共享。指针求解器同时索引取址、复制、间接读取和间接写入四类约束，等收到查询后再传播指针关系。

| 记号 | 含义 |
|---|---|
| `Scalar[i]` | 操作数的 SSA 定义。对 `phi` 还包括各输入边的前驱终结指令 |
| `Control[i]` | 根据后支配关系计算出的、控制指令 i 是否执行的分支 |
| `Pred[i]`、`AfterStore` | i 的 CFG 前驱集合，以及从任一写入沿至少一条 CFG 边可达的节点集合 |
| `Reads[i]`、`Writes[i]` | i 读取、写入的地址操作数集合 |
| `Stores[b]` | 以 b 为写地址的指令集合 |

#### 算法 1　Slice：从目标指令展开依赖

输入为目标指令 `c` 和切换阈值 `k`（默认 4）。输出为包含 `c` 且对直接依赖封闭的最小指令集合 `S`。以下合并展示 [slice 和 dependencies](slicing.py#L136-L155) 的逻辑。

```text
Slice(c, k):
    S ← ∅
    work ← [c]
    while work 非空:
        i ← pop(work)
        if i ∈ S: continue
        S ← S ∪ {i}

        if i 不在依赖缓存中:
            D ← Scalar[i] ∪ Control[i]
            for r in Reads[i]:
                D ← D ∪ ReachingWrites(i, r, k)
            缓存[i] ← D
        将 缓存[i] − S 加入 work
    return S
```

只有读取内存的指令才会触发内层搜索。找到写入后，外层继续追踪这条写入的地址、写入值和控制条件。每个目标单独维护 `S` 和 `work`，同一次运行的多个目标共享直接依赖缓存和指针查询结果。

#### 算法 2　ReachingWrites：为一次读取寻找可达写入

输入为读取指令 `i`、读地址 `r` 和阈值 `k`。输出 `W` 是对这次读取有贡献的候选写入集合。`Pt(r)` 返回 r 可能指向的对象，`Rev(o)` 返回可能指向对象 o 的指针。两者分别对应 [points_to 和 pointed_by](points_to.py#L76-L84)。

```text
ReachingWrites(i, r, k):
    todo ← copy(Pred[i])
    visited, W, pending, addresses ← ∅, ∅, ∅, ∅
    targets, candidates ← 未查询, 未建立

    while todo 非空:
        w ← pop(todo)
        if w ∈ visited: continue
        visited ← visited ∪ {w}

        if w 确定完整覆写 i 读取的位置:
            W ← W ∪ {w}
            if candidates 已建立且 candidates ⊆ W: break
            continue
        if w ∈ AfterStore: 将 Pred[w] 加入 todo
        if Writes[w] = ∅: continue

        if targets 未查询:
            targets ← Pt(r)
            if targets = ∅: return W
        pending ← pending ∪ {w}
        if candidates 未建立:
            addresses ← addresses ∪ Writes[w]
            if |addresses| ≤ k: continue
            candidates ← ⋃ { Stores[b] | o ∈ targets, b ∈ Rev(o) }

        W ← W ∪ (pending ∩ candidates)
        pending ← ∅
        if candidates ⊆ W: break

    for w in pending:
        if 存在 b ∈ Writes[w] 使 Pt(b) ∩ targets ≠ ∅:
            W ← W ∪ {w}
    return W
```

这里的 `visited` 只对当前读取有效。同一条写入可能影响多个读取点，因此每次调用都要重新判断可达性。确定完整覆写时，算法先把写入加入 `W`，再跳过扩展前驱的步骤，保留 `todo` 中的其他路径。

`pending` 保存已遇到但尚未判定的写入，`addresses` 只统计不同写地址。若回溯结束时仍有暂存写入，就调用 [\_check_addresses](slicing.py#L208-L212) 逐个检查。若中途超过阈值，算法通过 [\_object_stores](slicing.py#L214-L219) 得到候选集合，先筛选全部暂存写入，再用同一集合筛选后续写入。[源码](slicing.py#L157-L206) 会从候选集合中移除已找到的写入，集合为空就可停止搜索，对应伪代码中的 `candidates ⊆ W`。

### 3.3 写入多、对象共享范围大时，如何查找相关写入

对于一次读取，工具要判断此前的写入是否可能访问同一内存对象。两种程序结构会带来不同的查询开销。

**写地址很多时，从对象找写入。** 如果逐个检查写地址，工具可能花费大量工作来排除无关写入。`_object_stores()` 从读取可能访问的对象出发，通过 `pointed_by()` 查出哪些指针可能指向这些对象，再用写入索引找到候选指令。回溯时只保留出现在候选集合中的写入。

**同一对象被大量指针共享时，从写入查对象。** 如果只有少数写地址能到达读取点，反查却可能列出全函数中共享该对象的许多指针。`_check_addresses()` 只对回溯遇到的写地址调用 `points_to()`，检查读写两端的指向集合是否相交。

**如何选择？** 工具为每个读取点暂存遇到的写入，按不同写地址计数。对同一地址写入多次只计一次。默认阈值为 4。若回溯结束时最多有 4 个不同地址，工具逐个检查。遇到第 5 个不同地址时，工具转为按对象反查，同时检查已经暂存和后续遇到的写入。整个过程只统计写地址数，无需先枚举对象的全部使用者。

### 3.4 如何排除已被覆写的旧值

沿一条路径回溯时，如果某次写入确定覆盖了读取所需的全部字节，那么该路径上更早的写入就无法直接为这次读取提供值。`_reaching_writes()` 保留这次写入，并跳过它的前驱。其他分支留在工作队列中继续搜索，因此只在部分分支发生的覆写不会排除其他分支上的值来源。

工具在判断别名之前检查覆写条件。读写必须直接使用入口基本块中的同一个 `alloca`，且访问类型相同。若只写入了更窄的值，或两个地址仅仅可能指向同一对象，工具仍会继续回溯。

## 4. 测试与结果

我们在 Python 3.14.3 和 llvmlite 0.46.0 环境下测试了 530 个切片目标，覆盖 LLVM 20.1.8 回归测试中的 106 个函数、12 个合成长函数，以及 [stb](https://github.com/nothings/stb/tree/21866938dc8288aec83f31bb02e655a0d3847cd7) 中的 40 个函数。

为检查按需求解是否遗漏依赖，我们使用全量指针分析作为参照，保持相同的覆写判定和控制流回溯规则。在全部 530 个目标上，工具返回的切片指令集合及每条切片指令的直接依赖均与参照结果一致。

下表统计求出的不同指针关系数。每个目标使用独立缓存，同一对指针节点和内存对象只计一次，再按测试组汇总。

| 测试输入 | 目标数 | 全量分析 | 本工具 | 指针关系减少比例 |
|---|---:|---:|---:|---:|
| LLVM 回归 | 331 | 1,606 | 336 | 79.08% |
| 合成长函数 | 39 | 484,407 | 23,490 | 95.15% |
| stb | 160 | 4,260 | 1,803 | 57.68% |

在 stb 的 160 个目标上，工具比全量分析少求了 2,457 条指针关系。若要查看查询方向对某个目标的影响，可以调整 `--threshold`，分次运行并比较 `unique_pointer_facts` 和 `cfg_visits`。前者记录求出的指针关系数，后者记录内存回溯访问的控制流节点次数。

## 5. 支持范围与后续改进

工具支持单函数范围内的整数运算、普通指针读写、分支、`phi`、`select` 和 `inbounds getelementptr` 等操作。函数调用、全局地址、原子和 volatile 访问会触发错误。工具把同一分配对象的字段及数组元素合并处理，指针形参共享外部对象，因此切片可能保留额外的写入。

后续可为常见函数调用增加读写摘要，让工具能够追踪调用前后的内存依赖。
