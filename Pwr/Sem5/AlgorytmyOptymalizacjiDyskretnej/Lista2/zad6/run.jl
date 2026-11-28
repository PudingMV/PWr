# run.jl
using JuMP

include("data.jl")
include("model.jl")

for k in ks
    model, y, cells = build_camera_model(m, n, containers, k)
    optimize!(model)
    termination_status(model) == MOI.OPTIMAL || error("Brak optimum dla k=$k")

    println("\nk = $k, kamer: ", objective_value(model))
    placed = Set(cell for cell in cells if value(y[cell]) > 0.5)
    for i in 1:m
        println(join((
            (i, j) in Set(containers) ? "C" :
            (i, j) in placed ? "K" : "."
            for j in 1:n
        ), " "))
    end
end