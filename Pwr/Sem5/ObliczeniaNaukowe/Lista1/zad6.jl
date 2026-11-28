# Szymon Stasieńko

"""Funkcja z zadania."""
function f(x::Float64)
    return sin(x) + cos(3.0 * x)
end

"""Dokładna pochodna: f'(x) = cos(x) - 3 sin(3x)."""
function f_derivative(x::Float64)
    return cos(x) - 3.0 * sin(3.0 * x)
end

"""Eksperymentalna pochodna."""
function experimental_derivative(x::Float64, h::Float64)
    return (f(x + h) - f(x)) / h
end

const x0 = 1.0
const f_derive_exact = f_derivative(x0)

"""
Dla i = 0..n: h = 2^{-i}, porównanie przybliżenia pochodnej z f'(x0).
Dla i > 40 dodatkowo wypisuje fl(1+h) (x0 = 1).
"""
function compare_derivatives(n::Int)
    for i in 0:n
        h = 2.0^-i
        f_derive_experimental = experimental_derivative(x0, h)
        println("i: ", i)
        println("h: ", h)
        println("f_derive_exact: ", f_derive_exact)
        println("f_derive_experimental: ", f_derive_experimental)
        println("error: ", abs(f_derive_exact - f_derive_experimental))
        if i > 40
            println("1 + h: ", 1 + h)
        end
        println()
    end
end

compare_derivatives(54)
