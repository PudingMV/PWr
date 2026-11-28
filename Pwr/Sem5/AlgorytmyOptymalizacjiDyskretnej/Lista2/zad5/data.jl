# data.jl — zadanie 5, radiowozy
districts = 1:3
shifts    = 1:3

# wiersz = dzielnica, kolumna = zmiana
lower = [
    2 4 3
    3 6 5
    5 7 6
]
upper = [
    3  7  5
    5  7 10
    8 12 10
]

shift_min    = [10, 20, 18]
district_min = [10, 14, 13]