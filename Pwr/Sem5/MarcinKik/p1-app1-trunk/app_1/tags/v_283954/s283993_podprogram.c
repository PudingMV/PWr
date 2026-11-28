#include <stdio.h>
#include <limits.h>
#include "program.h"

void s283993_podprogram(void)
{
    long long n;
    unsigned long long a;
    unsigned long long b;
    unsigned long long suma;

    printf("\nImię i nazwisko: Kornelia Hanulak\n");
    printf("Numer indeksu: 283993\n");

    printf("Program oblicza sumę liczb od 1 do n.\n");
    printf("Podaj nieujemną liczbę n: ");

    if (scanf("%lld", &n) != 1) {
        printf("Błąd: nie podano poprawnej liczby.\n");
        return;
    }

    if (n < 0) {
        printf("Błąd: liczba n musi być nieujemna.\n");
        return;
    }

    a = (unsigned long long)n;
    b = a + 1ULL;

    // dzielenie jednego czynnika przez 2 przed mnożeniem
    if (a % 2ULL == 0) {
        a /= 2ULL;
    } else {
        b /= 2ULL;
    }

    // sprawdzenie, czy wynik zmieści się w typie
    if (a != 0ULL && b > ULLONG_MAX / a) {
        printf("Błąd: wynik jest zbyt duży.\n");
        return;
    }

    suma = a * b;

    printf("Suma liczb od 1 do %lld wynosi: %llu\n", n, suma);
}
