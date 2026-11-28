# data.jl — zadanie 2, plan produkcji
products = 1:4
machines = 1:3

# czas obróbki [min/kg]: time[maszyna, wyrób]
time = [
    5  3  4  4   # M1
    10 6  5  2   # M2
    6  4  3  1   # M3
]

price    = [9, 7, 6, 5]          # $/kg
material = [4, 1, 1, 1]          # $/kg
rate     = [2, 2, 3]             # $/h dla M1, M2, M3
demand   = [400, 100, 150, 500] # kg/tydzień
hours    = 60                    # dostępność każdej maszyny