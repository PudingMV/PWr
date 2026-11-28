# Szymon Stasieńko

include("rootMethods.jl")
using .rootMethods

f = x -> sin(x) - (x/2)^2
pf = x -> cos(x) - x/2
r_true = 1.9337537628270213

# zadanie 1 bisekcji dla [1.5,2] i δ = ϵ = 1/2 * 10^-5
println("Funkcja: f(x) = sin(x) - (x/2)^2\n")
println("Bisekcja dla [1.5,2] i δ = ϵ = 1/2 * 10^-5, 100")
r, v, it, err = rootMethods.mBisection(f, 1.5, 2.0, 0.5*1e-5, 0.5*1e-5, 100)
println("pierwiastek: $r")
println("wartosc funkcji w pierwiastku: $v")
println("liczba iteracji: $it")
println("Error: $(abs(r - r_true))")
println()

# zadanie 2 Newtona dla x0 = 1.5 i δ = ϵ = 1/2 * 10^-5
println("Newtona dla x0 = 1.5 i δ = ϵ = 1/2 * 10^-5, 100")
r, v, it, err = rootMethods.mstycznych(f, pf, 1.5, 0.5*1e-5, 0.5*1e-5, 100)
println("pierwiastek: $r")
println("wartosc funkcji w pierwiastku: $v")
println("liczba iteracji: $it")
println("Error: $(abs(r - r_true))")
println()

# zadanie 3 siecznych dla x0 = 1 i x1 = 2 i δ = ϵ = 1/2 * 10^-5
println("Siecznych dla x0 = 1 i x1 = 2 i δ = ϵ = 1/2 * 10^-5, 100")
r, v, it, err = rootMethods.msiecznych(f, 1.0, 2.0, 0.5*1e-5, 0.5*1e-5, 100)
println("pierwiastek: $r")
println("wartosc funkcji w pierwiastku: $v")
println("liczba iteracji: $it")
println("Error: $(abs(r - r_true))")
println()