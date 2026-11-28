#include "program.h"

void s283991_podprogram(void)
{
    printf("Jakub Początek, nr indeksu: 283991\n");
    printf("Program oblicza silnie liczby calkowitej od 0 do 20.\n");
    printf("Zakres do 20 pozwala uniknac przepelnienia typu.\n");

    int n;
    unsigned long long wynik = 1;

    printf("Podaj n: ");

    if (scanf("%d", &n) != 1) {
        printf("Blad: nalezy podac liczbe calkowita.\n");
        return;
    }

    if (n < 0 || n > 20) {
        printf("Blad: liczba musi byc z zakresu 0-20.\n");
        return;
    }

    for (int i = 2; i <= n; i++) {
        wynik *= i;
    }

    printf("%d! = %llu\n", n, wynik);
}
