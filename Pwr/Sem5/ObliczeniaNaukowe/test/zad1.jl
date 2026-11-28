# Szymon Stasieńko

# zmiana 0.5772156649 na 0.577215664
# zmiana 0.3010299957 na 0.301029995
const X64 = [
    2.718281828,
    -3.141592654,
    1.414213562,
    0.577215664,
    0.301029995,
]
const Y64 = [
    1486.2497,
    878366.9879,
    -22.37492,
    4773714.647,
    0.000185049,
]

REF = -0.004296343103468664973426605624836585420043881283661513895535724437552443542246566

# wektor X32 w postaci Float32
const X32 = Float32.(X64)
# wektor Y32 w postaci Float32
const Y32 = Float32.(Y64)

# funkcja skalar_w_przod(x, y) = suma t_i = x[i]*y[i] dla i = 1..n.
function skalar_w_przod(x::Vector{T}, y::Vector{T}) where T<:AbstractFloat
    s = zero(T)
    for i in 1:length(x)
        s += x[i] * y[i]
    end
    return s
end

# funkcja skalar_w_tyl(x, y) = suma t_i = x[i]*y[i] dla i = n..1.
function skalar_w_tyl(x::Vector{T}, y::Vector{T}) where T<:AbstractFloat
    s = zero(T)
    for i in length(x):-1:1
        s += x[i] * y[i]
    end
    return s
end

# funkcja split_by_sign(x, y) = zwraca wektory składników dodatnich i ujemnych t_i = x[i]*y[i].
function split_by_sign(x::Vector{T}, y::Vector{T}) where T<:AbstractFloat
    t = [x[i] * y[i] for i in 1:length(x)]
    pos = [t[i] for i in 1:length(t) if t[i] >= 0]
    neg = [t[i] for i in 1:length(t) if t[i] < 0]
    return pos, neg
end

# funkcja split_skalar_malejacy(x, y) = dodatnie od największego, ujemne od najmniejsego (najbardziej ujemnego);
function split_skalar_malejacy(x::Vector{T}, y::Vector{T}) where T<:AbstractFloat
    a, b = split_by_sign(x, y)
    a = sort(a, rev=true)
    b = sort(b)
    S_pos = zero(T)
    S_neg = zero(T)
    for i in 1:length(a)
        S_pos += a[i]
    end
    for i in 1:length(b)
        S_neg += b[i]
    end
    return S_pos + S_neg
end

# funkcja split_skalar_rosnacy(x, y) = przeciwnie do split_skalar_malejacy(x, y) — sortowanie odwrotne w obu grupach.
function split_skalar_rosnacy(x::Vector{T}, y::Vector{T}) where T<:AbstractFloat
    a, b = split_by_sign(x, y)
    a = sort(a)
    b = sort(b, rev=true)
    S_pos = zero(T)
    S_neg = zero(T)
    for i in 1:length(a)
        S_pos += a[i]
    end
    for i in 1:length(b)
        S_neg += b[i]
    end
    return S_pos + S_neg
end
println("REF: ", REF)
println()
println("Skalar w przod (Float64): ", skalar_w_przod(X64, Y64))
println("Error: ", abs(skalar_w_przod(X64, Y64) - REF))
println()
println("Skalar w tył (Float64): ", skalar_w_tyl(X64, Y64))
println("Error: ", abs(skalar_w_tyl(X64, Y64) - REF))
println()
println("Skalar w przod (Float32): ", skalar_w_przod(X32, Y32))
println("Error: ", abs(skalar_w_przod(X32, Y32) - REF))
println("Skalar w tył (Float32): ", skalar_w_tyl(X32, Y32))
println("Error: ", abs(skalar_w_tyl(X32, Y32) - REF))
println()
println("Skalar ze względu na znak (Float64, malejący): ", split_skalar_malejacy(X64, Y64))
println("Error: ", abs(split_skalar_malejacy(X64, Y64) - REF))
println()
println("Skalar ze względu na znak (Float64, rosnący): ", split_skalar_rosnacy(X64, Y64))
println("Error: ", abs(split_skalar_rosnacy(X64, Y64) - REF))
println()
println("Skalar ze względu na znak (Float32, malejący): ", split_skalar_malejacy(X32, Y32))
println("Error: ", abs(split_skalar_malejacy(X32, Y32) - REF))
println()
println("Skalar ze względu na znak (Float32, rosnący): ", split_skalar_rosnacy(X32, Y32))
println("Error: ", abs(split_skalar_rosnacy(X32, Y32) - REF))
