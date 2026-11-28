#include "program.h"

void s283943_podprogram()
{
  printf("Filip Szemelak, nr indeksu: 283943\n");
  printf("Program wczytuje liczbe calkowita nieujemna i sprawdza, czy jest palindromem\n");
  long n;
  printf("Podaj liczbe n: ");
  if (scanf("%ld", &n) != 1 || n < 0) {
    printf("Blad: podaj liczbe calkowita nieujemna\n");
    return;
  }
  long orig = n, rev = 0;
  while (n > 0) {
    rev = rev * 10 + n % 10;
    n /= 10;
  }
  if (rev == orig)
    printf("Liczba %ld jest palindromem\n", orig);
  else
    printf("Liczba %ld nie jest palindromem\n", orig);
}
