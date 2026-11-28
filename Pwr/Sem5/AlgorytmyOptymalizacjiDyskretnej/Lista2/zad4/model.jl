# model.jl — RCSP: najtańsza ścieżka z ograniczeniem na czas
using JuMP
import HiGHS

function build_rcsp_model(n, src, dst, T, from, to, cost, dur;
                          integer=true, use_time=true, silent=true)
    model = Model(HiGHS.Optimizer)
    silent && set_silent(model)

    N = 1:n
    A = 1:length(from)          # łuk a = (from[a], to[a])

    # bilans: +1 w źródle, -1 w ujściu, 0 w pozostałych
    b = zeros(Int, n)
    b[src] = 1
    b[dst] = -1

    # x[a] = 1, gdy łuk a leży na ścieżce
    @variable(model, 0 <= x[a in A] <= 1)
    if integer
        for a in A
            set_integer(x[a])
        end
    end

    @objective(model, Min, sum(cost[a] * x[a] for a in A))

    # outflow(v) - inflow(v) = b(v)
    @constraint(model, con_flow[v in N],
        sum(x[a] for a in A if from[a] == v) -
        sum(x[a] for a in A if to[a] == v) == b[v])

    # łączny czas przejazdu nie większy niż T
    if use_time
        @constraint(model, con_time, sum(dur[a] * x[a] for a in A) <= T)
    end

    return model, x
end