using JuMP
import HiGHS

include("data.jl")
include("model.jl")
model, x = build_transport_model(suppliers, airports, supply, demand, cost)
optimize!(model)

if termination_status(model) == MOI.OPTIMAL
    println("Minimalny koszt: ", objective_value(model))
    for j in suppliers
        shipped = sum(value(x[i, j]) for i in airports)
        println("Firma $j — wysłano: $shipped / $(supply[j])")
    end
    for i in airports, j in suppliers
        v = value(x[i, j])
        v > 1e-6 && println("  Lotnisko $i <- Firma $j: $v gal")
    end
else
    println("Brak optimum: ", termination_status(model))
end