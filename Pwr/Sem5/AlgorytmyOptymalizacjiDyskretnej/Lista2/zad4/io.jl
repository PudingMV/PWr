# io.jl — wczytanie egzemplarza RCSP z pliku tekstowego
function load_instance(path)
    lines = [strip(l) for l in readlines(path)
             if !isempty(strip(l)) && !startswith(strip(l), '#')]
    n, src, dst, T = parse.(Int, split(lines[1]))
    rows = [parse.(Int, split(l)) for l in lines[2:end]]
    from = [r[1] for r in rows]
    to   = [r[2] for r in rows]
    cost = [r[3] for r in rows]
    dur  = [r[4] for r in rows]
    return n, src, dst, T, from, to, cost, dur
end