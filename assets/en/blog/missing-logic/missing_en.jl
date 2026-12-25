# This file was generated, do not modify it. # hide
amounts = [120.0, missing, 80.0, 150.0]

println("missing == 0          -> ", missing == 0)
println("ismissing.(amounts)   -> ", ismissing.(amounts))
println("sum after coalesce    -> ", sum(coalesce.(amounts, 0.0)))
println("sum(skipmissing)      -> ", sum(skipmissing(amounts)))
println("count(skipmissing)    -> ", count(!ismissing, amounts))