# Szymon Stasieńko
"""
    epsilon(T) -> Float

Najmniejsze `e > 0`, dla którego `fl(1 + e) > 1` w typie `T`.
"""
function epsilon(T::Type{<:AbstractFloat})
    one_T = one(T)
    e = one_T
    while one_T + e / 2 > one_T
        e = e / 2
    end
    return e
end

"""
    eta(T) -> Float

Najmniejsza dodatnia liczba maszynowa.
Zgodna z `nextfloat(zero(T))` (subnormal, MINsub).
"""
function eta(T::Type{<:AbstractFloat})
    zero_T = zero(T)
    et = one(T)
    while et / 2 > zero_T
        et = et / 2
    end
    return et
end

"""
    MAX(T) -> Float

Ostatnia potęga 2 przed przepełnieniem (`×2` aż `isinf`); ≈ połowa `floatmax(T)`.
"""
function MAX(T::Type{<:AbstractFloat})
    one_T = one(T)
    max_T = one_T
    while !isinf(max_T * 2)
        max_T = max_T * 2
    end
    return max_T
end

println("Experimental machine epsilon:")
println("Float64:")
println("Experimental: ", epsilon(Float64))
println("Theoretical: ", eps(Float64))
println("Float32:")
println("Experimental: ", epsilon(Float32))
println("Theoretical: ", eps(Float32))
println("Float16:")
println("Experimental: ", epsilon(Float16))
println("Theoretical: ", eps(Float16))

println("Experimental machine eta:")
println("Float64:")
println("Experimental: ", eta(Float64))
println("Theoretical: ", nextfloat(Float64(0.0)))
println("FloatMin64: ", floatmin(Float64))
println("Float32:")
println("Experimental: ", eta(Float32))
println("Theoretical: ", nextfloat(Float32(0.0)))
println("FloatMin32: ", floatmin(Float32))
println("Float16:")
println("Experimental: ", eta(Float16))
println("Theoretical: ", nextfloat(Float16(0.0)))
println("FloatMin16: ", floatmin(Float16))

println("Experimental machine MAX:")
println("Float64:")
println("Experimental: ", MAX(Float64))
println("Theoretical: ", floatmax(Float64))
println("Float32:")
println("Experimental: ", MAX(Float32))
println("Theoretical: ", floatmax(Float32))
println("Float16:")
println("Experimental: ", MAX(Float16))
println("Theoretical: ", floatmax(Float16))
