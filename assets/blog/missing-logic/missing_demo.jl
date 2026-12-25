# This file was generated, do not modify it. # hide
amounts = [120.0, missing, 80.0, 150.0]

println("missing == 0          -> ", missing == 0)
println("ismissing.(amounts)   -> ", ismissing.(amounts))
println("coalesce 填充后求和   -> ", sum(coalesce.(amounts, 0.0)))
println("skipmissing 求和      -> ", sum(skipmissing(amounts)))
println("skipmissing 有效条数  -> ", count(!ismissing, amounts))