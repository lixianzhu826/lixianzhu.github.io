+++
title = "Three-Valued Logic of missing: A Data Cleaning Trap"
date = Date(2026, 12, 24)
descr = "How missing propagates through comparisons and aggregation, and when to use coalesce or skipmissing."
+++

~~~
<div class="container main-content"><article class="article">
  <a class="back-link" href="/en/blog/">← Back to Julia Notes</a>
  <div class="article-header">
    <span class="post-date">2026-12-24</span>
    <h1>Three-Valued Logic of <code>missing</code>: A Data Cleaning Trap</h1>
    <div class="article-meta">Julia · Data Processing</div>
  </div>
  <div class="prose">
~~~

When reading amounts from a spreadsheet, empty cells often become Julia's `missing`. It is not `0`: `0` is a known value, while `missing` means "unknown". Comparisons involving `missing` usually return `missing` instead of `true` or `false` — that is **three-valued logic**.

A small example showing comparisons, filling, and aggregation:

```julia:./missing_en.jl
amounts = [120.0, missing, 80.0, 150.0]

println("missing == 0          -> ", missing == 0)
println("ismissing.(amounts)   -> ", ismissing.(amounts))
println("sum after coalesce    -> ", sum(coalesce.(amounts, 0.0)))
println("sum(skipmissing)      -> ", sum(skipmissing(amounts)))
println("count(skipmissing)    -> ", count(!ismissing, amounts))
```

~~~
<div class="code-caption">↑ Executed by Julia when this site was built</div>
~~~

~~~
<span class="output-label">Build-time output</span>
~~~

\output{./missing_en.jl}

## Two practical rules

1. **Decide the policy first, then pick the tool**: if blanks mean zero, make it explicit with `coalesce.(amounts, 0.0)`; if only known amounts should be aggregated, use `skipmissing(amounts)` so blanks do not silently drag down the average.
2. **Never test with `== missing`**: the result is still `missing` and cannot branch. Use `ismissing(x)` or `ismissing.(array)`.

~~~
  </div>
</article></div>
~~~
