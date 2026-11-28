# run.jl
# julia run.jl ex_a.txt [--relax] [--notime]
using JuMP

include("io.jl")
include("model.jl")

args  = filter(a -> !startswith(a, "--"), ARGS)
path  = isempty(args) ? "ex_b.txt" : args[1]
integer  = !("--relax" in ARGS)    # --relax: brak całkowitoliczbowości (LP)
use_time = !("--notime" in ARGS)   # --notime: bez ograniczenia na czas

n, src, dst, T, from, to, cost, dur = load_instance(path)
model, x = build_rcsp_model(n, src, dst, T, from, to, cost, dur;
                            integer=integer, use_time=use_time)
optimize!(model)

if termination_status(model) != MOI.OPTIMAL
    error("Brak optimum: $(termination_status(model))")
end

println("Koszt: ", objective_value(model))
println("Czas:  ", sum(dur[a] * value(x[a]) for a in eachindex(from)), "  (T = $T)")

println("Łuki z x > 0:")
for a in eachindex(from)
    v = value(x[a])
    v > 1e-6 && println("  ($(from[a]), $(to[a]))  c=$(cost[a])  t=$(dur[a])  x=$v")
end