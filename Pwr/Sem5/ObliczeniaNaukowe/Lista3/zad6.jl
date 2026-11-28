# Szymon Stasieńko

include("rootMethods.jl")
using .rootMethods
using Printf

f  = x -> (x - 1)^3 * cos(x)
pf = x -> 3*(x - 1)^2 * cos(x) - (x - 1)^3 * sin(x)
r  = 1.0
x0 = 1.2
maxit = 100

# tabela: n, x_n, e_n = x_n - r, iloraz |e_{n+1}| / |e_n|^p
function wypisz_tabele(nazwa, xs, r, p, etykieta)
    println(nazwa)
    @printf("%3s %22s %15s %18s\n", "n", "x_n", "e_n = x_n - r", etykieta)
    es = xs .- r
    for n in 1:length(es)
        if n < length(es) && es[n] != 0
            iloraz = abs(es[n+1]) / abs(es[n])^p
            @printf("%3d %22.16f %15.6e %18.6f\n", n - 1, xs[n], es[n], iloraz)
        else
            @printf("%3d %22.16f %15.6e %18s\n", n - 1, xs[n], es[n], "---")
        end
    end
    println()
end

# a)
delta_a = epsilon_a = 1e-20
ra, va, ita, erra, xs_a = rootMethods.mstycznych_wielokr_hist(f, pf, 1, x0, delta_a, epsilon_a, maxit; dfmin = 0.0)
println("r = $ra, f(r) = $va, it = $ita, err = $erra")
wypisz_tabele("Newton klasyczny, m = 1", xs_a, r, 1, "|e_{n+1}|/|e_n|")
println("teoria: C = 1 - 1/m = ", 1 - 1/3)
println()

# b)
delta_b = epsilon_b = 1e-30
rb, vb, itb, errb, xs_b = rootMethods.mstycznych_wielokr_hist(f, pf, 3, x0, delta_b, epsilon_b, maxit; dfmin = 0.0)
println("r = $rb, f(r) = $vb, it = $itb, err = $errb")
wypisz_tabele("Newton zmodyfikowany, m = 3", xs_b, r, 2, "|e_{n+1}|/|e_n|^2")
println("teoria: C_mod = |g'(r)/(m g(r))| = ", abs(-sin(1.0) / (3 * cos(1.0))))