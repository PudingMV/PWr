#include "program.h"
#include <ctype.h>
#include <errno.h>
#include <limits.h>

void s283992_podprogram(void)
{
    char wejscie[128];
    char cyfry[sizeof(long long) * CHAR_BIT];
    char *koniec;
    long long liczba;
    int ile = 0;

    printf("Piotr Korpus, numer indeksu: 283992\n");
    printf("Program zamienia liczbę dziesiętną na system piątkowy.\n");
    printf("Podaj nieujemną liczbę całkowitą: ");

    /* Wczytujemy wiersz i sprawdzamy poprawność liczby. */

    if (fgets(wejscie, sizeof(wejscie), stdin) == NULL)
    {
        printf("Błąd: nie odczytano danych.\n");
        return;
    }

    if (strchr(wejscie, '\n') == NULL && !feof(stdin))
    {
        printf("Błąd: zbyt długi wiersz wejściowy.\n");
        return;
    }

    errno = 0;
    liczba = strtoll(wejscie, &koniec, 10);

    if (koniec == wejscie || errno == ERANGE || liczba < 0)
    {
        printf("Błąd: oczekiwano nieujemnej liczby całkowitej w zakresie long long.\n");
        return;
    }

    while (isspace((unsigned char)*koniec))
        koniec++;

    if (*koniec != '\0')
    {
        printf("Błąd: po liczbie znajdują się niepoprawne znaki.\n");
        return;
    }

    /* Pętla wykona się także dla zera, zapisując cyfrę 0. */

    do
    {
        cyfry[ile++] = (char)('0' + liczba % 5);
        liczba /= 5;
    }
    while (liczba > 0);

    /* Odwracamy kolejność cyfr przy wypisywaniu wyniku. */

    printf("Zapis w systemie piątkowym: ");

    for (int i = ile - 1; i >= 0; i--)
        putchar(cyfry[i]);

    putchar('\n');
}
