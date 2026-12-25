+++
title = "多重分派在折旧计算中的应用"
date = Date(2026, 12, 25)
descr = "用直线法与双倍余额递减法两个例子，看 Julia 如何按类型组合选择方法。"
+++

~~~
<div class="container main-content"><article class="article">
  <a class="back-link" href="/blog/">← 返回 Julia 笔记</a>
  <div class="article-header">
    <span class="post-date">2026-12-25</span>
    <h1>多重分派在折旧计算中的应用</h1>
    <div class="article-meta">Julia · 类型与函数</div>
  </div>
  <div class="prose">
~~~

在会计里，同一项「计算年折旧额」的操作，会随着折旧方法不同而改变公式。Julia 的**多重分派**允许我们为不同的参数类型分别定义同名函数 `annual`，调用时由参数类型自动决定走哪一版实现，不需要在函数体里写一堆 `if-else`。

下面定义两种折旧方法，并分别计算首年折旧额：

```julia:./depreciation.jl
abstract type DepreciationMethod end

struct StraightLine{T<:Real} <: DepreciationMethod
    cost::T
    salvage::T
    life::Int
end

struct DoubleDeclining{T<:Real} <: DepreciationMethod
    cost::T
    life::Int
    rate::T
end

annual(m::StraightLine) = (m.cost - m.salvage) / m.life
annual(m::DoubleDeclining) = m.cost * m.rate

a = StraightLine(10000.0, 1000.0, 5)
b = DoubleDeclining(10000.0, 5, 2.0 / 5)
println("直线法年折旧额:            ", round(annual(a); digits = 2))
println("双倍余额递减法首年折旧额:  ", round(annual(b); digits = 2))
```

~~~
<div class="code-caption">↑ 这段代码在站点构建时由 Julia 真实执行</div>
~~~

~~~
<span class="output-label">构建时输出</span>
~~~

\output{./depreciation.jl}

## 为什么这样写更稳妥

- **扩展无需改动旧代码**：新增「工作量法」时，只要再定义一个 `struct` 和对应的 `annual` 方法，原有调用处完全不用修改。
- **类型约束把错误挡在运行前**：`StraightLine` 的 `cost`、`salvage` 要求是 `Real`，`life` 要求是 `Int`，传错类型会直接报错，而不是悄悄算出错误金额。
- **输出可复现**：这段结果是在构建网页时算出来的，页面一旦生成便固定下来，读者看到的与作者当时验证的是同一份结果。

~~~
  </div>
</article></div>
~~~
