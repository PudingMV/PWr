# Szymon Stasieńko
using LinearAlgebra

include("hilb.jl")
include("matcond.jl")


# Hilber z rosnącym stopniem
println("Hilber z rosnącym stopniem")
for n in 2:15
    A = Matrix{Float64}(hilb(n))
    x = ones(n)
    b = A * x

    x1 = A \ b
    x2 = inv(A) * b

    er1 = norm(x1 - x) / norm(x)
    er2 = norm(x2 - x) / norm(x)

    println("x:")
    println(x)
    println("x1:")
    println(x1)
    println("x2:")
    println(x2)
    println("n = $n")
    println("er1 = $er1")
    println("er2 = $er2")
    println("cond(A) = $(cond(A))")
    println()
end

# losowa macierz z rosnącym n i c
println("Losowa macierz z rosnącym n i c")
for n in (5, 10, 20)
    for c in (1.0, 10.0, 1e3, 1e7, 1e12, 1e16)
        A = matcond(n, c)
        x = ones(n)
        b = A * x

        x1 = A \ b
        x2 = inv(A) * b

        er1 = norm(x1 - x) / norm(x)
        er2 = norm(x2 - x) / norm(x)

        println("x:")
        println(x)
        println("x1:")
        println(x1)
        println("x2:")
        println(x2)
        println("n = $n")
        println("c = $c")
        println("er1 = $er1")
        println("er2 = $er2")
        println()
    end
end