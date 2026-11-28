# run.jl
using JuMP

include("data.jl")
include("model.jl")

model, x = build_patrol_model(districts, shifts, lower, upper, shift_min, district_min)
optimize!(model)

if termination_status(model) != MOI.OPTIMAL
    error("Brak optimum: $(termination_status(model))")
end

println("Liczba radiowozów: ", objective_value(model))
for i in districts
    row = [value(x[i, j]) for j in shifts]
    println("p$i: ", row, "  suma ", sum(row))
end
for j in shifts
    println("zmiana $j: ", sum(value(x[i, j]) for i in districts))
end