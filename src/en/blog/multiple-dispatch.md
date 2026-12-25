+++
title = "Multiple Dispatch in Depreciation Calculations"
date = Date(2026, 12, 25)
descr = "Straight-line and double-declining examples showing how Julia selects a method by argument types."
+++

~~~
<div class="container main-content"><article class="article">
  <a class="back-link" href="/en/blog/">← Back to Julia Notes</a>
  <div class="article-header">
    <span class="post-date">2026-12-25</span>
    <h1>Multiple Dispatch in Depreciation Calculations</h1>
    <div class="article-meta">Julia · Types &amp; Functions</div>
  </div>
  <div class="prose">
~~~

In accounting, the formula for annual depreciation depends on the method. Julia's **multiple dispatch** lets us define several methods with the same name `annual`, one per argument type, and have Julia pick the right one automatically — no long `if-else` chain.

Below are two depreciation methods and their first-year results:

```julia:./depreciation_en.jl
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
println("Straight-line annual depreciation:        ", round(annual(a); digits = 2))
println("Double-declining first-year depreciation: ", round(annual(b); digits = 2))
```

~~~
<div class="code-caption">↑ Executed by Julia when this site was built</div>
~~~

~~~
<span class="output-label">Build-time output</span>
~~~

\output{./depreciation_en.jl}

## Why this scales

- **Extending needs no edits to old code**: add a `struct` and an `annual` method for a new method; callers stay untouched.
- **Type constraints catch mistakes early**: `cost` and `salvage` must be `Real`, `life` must be `Int`, so wrong inputs fail loudly instead of producing silent errors.
- **Reproducible output**: the result was computed during the build, so what you read is exactly what the author verified.

~~~
  </div>
</article></div>
~~~
