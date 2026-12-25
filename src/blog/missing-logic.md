+++
title = "missing 的三值逻辑：会计数据清洗的陷阱"
date = Date(2026, 12, 24)
descr = "缺失值在比较与聚合中的传播规则，以及 coalesce / skipmissing 的正确用法。"
+++

~~~
<div class="container main-content"><article class="article">
  <a class="back-link" href="/blog/">← 返回 Julia 笔记</a>
  <div class="article-header">
    <span class="post-date">2026-12-24</span>
    <h1>missing 的三值逻辑：会计数据清洗的陷阱</h1>
    <div class="article-meta">Julia · 数据处理</div>
  </div>
  <div class="prose">
~~~

从 Excel 读入一列金额时，空白单元格常会变成 Julia 的 `missing`。它和 `0` 不是一回事：`0` 是「金额为零」这个已知事实，`missing` 表示「不知道」。因此参与比较时，结果往往还是 `missing`，而不是 `true` 或 `false`——这就是**三值逻辑**。

用一个小例子观察比较、填充与聚合的行为：

```julia:./missing_demo.jl
amounts = [120.0, missing, 80.0, 150.0]

println("missing == 0          -> ", missing == 0)
println("ismissing.(amounts)   -> ", ismissing.(amounts))
println("coalesce 填充后求和   -> ", sum(coalesce.(amounts, 0.0)))
println("skipmissing 求和      -> ", sum(skipmissing(amounts)))
println("skipmissing 有效条数  -> ", count(!ismissing, amounts))
```

~~~
<div class="code-caption">↑ 这段代码在站点构建时由 Julia 真实执行</div>
~~~

~~~
<span class="output-label">构建时输出</span>
~~~

\output{./missing_demo.jl}

## 清洗时的两条经验

1. **先决定口径，再选工具**：如果「空白」应按 0 处理，用 `coalesce.(amounts, 0.0)` 显式填充；如果只统计已知金额，用 `skipmissing(amounts)` 把它排除，避免把缺失值悄悄当成 0 拉低均值。
2. **别用 `== missing` 判断缺失**：比较的结果仍是 `missing`，无法作为条件分支。应使用 `ismissing(x)` 或 `ismissing.(array)`。

~~~
  </div>
</article></div>
~~~
