#include "program.h"
#include <ctype.h>
#include <errno.h>

void s283939_podprogram(void)
{
    enum { LIMIT = 20 };
    char wiersz[512];
    long liczby[LIMIT];
    size_t ile = 0;
    long double suma = 0;

    printf("Student Danylo Rohoza, nr indeksu: 283939\n");
    printf("Program oblicza minimum, maksimum, średnią i medianę.\n");
    printf("Podaj od 1 do %d liczb całkowitych oddzielonych spacjami: ", LIMIT);
    if (!fgets(wiersz, sizeof wiersz, stdin) ||
        (strchr(wiersz, '\n') == NULL && !feof(stdin))) {
        printf("Błąd: pusty lub za długi wiersz.\n");
        return;
    }

    /* Odczytujemy kolejne liczby z jednego wiersza. */
    char *tekst = wiersz;
    while (*tekst != '\0') {
        while (isspace((unsigned char)*tekst))
            tekst++;
        if (*tekst == '\0')
            break;

        char *koniec;
        errno = 0;
        long liczba = strtol(tekst, &koniec, 10);
        if (ile == LIMIT || koniec == tekst || errno == ERANGE ||
            (*koniec != '\0' && !isspace((unsigned char)*koniec))) {
            printf("Błąd: podaj najwyżej %d liczb całkowitych oddzielonych spacjami.\n", LIMIT);
            return;
        }
        liczby[ile++] = liczba;
        suma += liczba;
        tekst = koniec;
    }
    if (ile == 0) {
        printf("Błąd: podaj co najmniej jedną liczbę.\n");
        return;
    }

    /* Sortujemy przez wstawianie, aby znaleźć skrajne i środkowe wartości. */
    for (size_t i = 1; i < ile; i++) {
        long liczba = liczby[i];
        size_t j = i;
        while (j > 0 && liczby[j - 1] > liczba) {
            liczby[j] = liczby[j - 1];
            j--;
        }
        liczby[j] = liczba;
    }

    /* Przy parzystej liczbie danych mediana to średnia dwóch środkowych. */
    long double mediana = liczby[ile / 2];
    if (ile % 2 == 0)
        mediana = ((long double)liczby[ile / 2 - 1] + mediana) / 2;

    printf("Minimum: %ld\n", liczby[0]);
    printf("Maksimum: %ld\n", liczby[ile - 1]);
    printf("Średnia: %.2Lf\n", suma / ile);
    printf("Mediana: %.2Lf\n", mediana);
}
