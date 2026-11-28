# Szymon Stasieńko — zad. 3
using Plots

function f(x)
    exp(x) * log(1 + exp(-x))
end


xs = range(-10, 50; length=500)
plot(xs, f.(xs), label="f(x)", legend=:topleft)
hline!([1.0], label="granica = 1", linestyle=:dot)
xlabel!("x"); ylabel!("f(x)")
savefig("zad3_wykres.png")

for x in 34.0:0.05:40.0
    f_val = f(x)
    println("$x,$f_val")
end