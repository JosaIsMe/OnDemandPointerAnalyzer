# 按需 Andersen 分析与 LLVM IR 后向切片

输入为单个 LLVM 函数和一个指令级切片准则，输出为切片中的原始 IR 指令。Eager 与 Demand 使用相同的对象抽象、控制依赖和内存依赖规则，并可逐条比较结果。

## 1. 后向切片

```text
BACKWARD-SLICE(function, criterion, mode):
    cfg, scalarDefs, reads, writes, constraints ← LOWER-LLVM(function)
    controlDefs ← CONTROL-DEPENDENCE(POSTDOMINATORS(cfg))
    pointsTo ← EAGER-FIXPOINT(constraints) if mode = eager
               else DEMAND-SESSION(INDEX(constraints))
    pending ← [criterion]
    slice ← ∅

    while pending is not empty:
        i ← POP(pending)
        if i ∈ slice: continue
        slice.add(i)
        deps ← scalarDefs[i] ∪ controlDefs[i]
        for r in reads[i]:
            deps ← deps ∪ REACHING-WRITES(i, r, pointsTo)
        pending.push-all(deps − slice)
    return slice

REACHING-WRITES(i, r, pointsTo):
    pending ← predecessors(i)
    visited ← ∅
    result ← ∅
    readTargets ← NOT-QUERIED
    while pending is not empty:
        j ← POP(pending)
        if j ∈ visited: continue
        visited.add(j)
        for w in writes[j]:
            if readTargets = NOT-QUERIED: readTargets ← pointsTo(r)
            if readTargets ≠ ∅ and readTargets ∩ pointsTo(w) ≠ ∅:
                result.add(j)
                break
        pending.push-all(predecessors(j))
    return result
```

内存层采用对象级弱更新。找到候选写入后仍回溯更早的前驱。某个静态 store 在回边上的上一次执行可以影响当前读取。实现按指令缓存已计算的依赖，同一会话中的多个准则可以复用。

## 2. 按需指针分析

`Pt(n)` 返回节点指向的对象集合，`Rev(o)` 返回可能指向对象 `o` 的节点集合。对象也可以作为指针值的存储单元，`Pt(o)` 表示该单元包含的可能指针值。启动时按约束操作数建索引。

```text
POINTS-TO(n):
    if Pt(n) is cached: return cache[Pt(n)]
    DEMAND(Pt(n))
    while events is not empty:
        DISPATCH(POP(events))
    freeze all reached tables into cache
    clear temporary tables and subscriptions
    return cache[Pt(n)]

DEMAND(table):
    if table is neither cached nor active:
        create an empty active table
        enqueue EXPAND(table)

SUBSCRIBE(table, callback):
    DEMAND(table)
    enqueue callback for each existing answer
    if table is active: register callback for future answers

ADD(table, answer):
    if answer is new:
        insert answer
        enqueue each subscriber with answer

EXPAND(Pt(n)):
    for n = &o: ADD(Pt(n), o)
    for n = s: SUBSCRIBE(Pt(s), o → ADD(Pt(n), o))
    for n = *b:
        SUBSCRIBE(Pt(b), c → SUBSCRIBE(Pt(c), o → ADD(Pt(n), o)))
    if n is a memory object and the program contains pointer stores:
        SUBSCRIBE(Rev(n), b →
            for *b = v: SUBSCRIBE(Pt(v), o → ADD(Pt(n), o)))

EXPAND(Rev(o)):
    for n = &o: ADD(Rev(o), n)
    SUBSCRIBE(Rev(o), n →
        for d = n: ADD(Rev(o), d)
        for *b = n: SUBSCRIBE(Pt(b), c → ADD(Rev(o), c))
        if n is a memory object:
            SUBSCRIBE(Rev(n), b → for d = *b: ADD(Rev(o), d)))
```

例如 `%p = load ptr, ptr %slot` 会先求 `Pt(%slot)`。若得到对象 `o_slot`，再求 `Pt(o_slot)`，并用 `Rev(o_slot)` 找到可对它执行间接 store 的基址。正反向查询使用同一事实关系的行和列。每条推导都来自 Andersen 的四条规则，且索引与订阅会枚举每个已触发查询的全部相关前提。对有限全量推导树的高度做归纳，可得相关表在队列清空时与全量最小不动点一致。

## 3. LLVM IR 降低规则

首先用 LLVM 解析并验证 `.ll`。基本块内连接相邻指令，`br` 和 `switch` 连接其目标块首指令，各 `ret` 连接到统一的合成出口。SSA 操作数直接连接到定义指令。对 `phi`，还加入各可达输入边的前驱终结指令，使仅含常量输入的 phi 也能追踪到选择输入的控制条件。[LLVM LangRef](https://llvm.org/docs/LangRef.html)

| LLVM IR | 指针约束 | 内存依赖记录 |
| --- | --- | --- |
| `%p = alloca T` | `addr(p, object_at_alloca)` | |
| `%q = getelementptr inbounds ..., ptr %p, ...` | `copy(q, p)`，同一分配对象 | |
| 指针 `bitcast`、`phi`、`select` | 每个指针输入各生成一个 `copy` | |
| `%v = load ptr, ptr %p` | `load(v, p)` | 读 `p` |
| `store ptr %v, ptr %p` | `store(p, v)` | 写 `p` |
| 整数 load / store | | 读 / 写其地址 |

原型覆盖单过程、默认地址空间、局部栈对象、整数和普通指针访问。所有指针参数共享一个外部对象，该对象初始指向自身，以覆盖从外部内存读取的指针。GEP 按分配点合并字段与数组元素。分析语义假定输入在所观察的路径上有定义，指针内存通过指针 load/store 传递。把整数字节重新解释为有效指针、未初始化指针或超出对象的地址计算超出当前模型。全局地址、调用、异常、原子及 volatile 访问等当前会报告不支持。函数 CFG 需从入口可达且所有节点存在到正常出口的路径。输出是保留指令列表，保留控制流结构与 PHI 合法性的 LLVM 重写属于另一层。

## 4. 运行示例

```powershell
python -m pip install -r requirements-llvm.txt
python -B llvm_slicing.py benchmarks/slicing-example.ll demo '%result' --backend demand
python -B llvm_slicing.py benchmarks/slicing-example.ll demo '%result' --backend eager
```

准则可用命名 SSA 值如 `%result`，也可用 `b2.3` 这类内部 ID，表示按 IR 顺序编号的块与块内指令。示例中两支写入同一对象，均进入切片。写入独立栈对象 `%y` 的指令可排除。
