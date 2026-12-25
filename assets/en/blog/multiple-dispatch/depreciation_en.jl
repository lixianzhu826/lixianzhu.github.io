# This file was generated, do not modify it. # hide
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