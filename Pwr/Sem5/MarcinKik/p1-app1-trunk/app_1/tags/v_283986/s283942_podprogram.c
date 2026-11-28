#include "program.h"

void s283942_podprogram()
{
  printf("Adam Mzyk, nr indeksu: 283942\n");
  printf("Program wczytuje liczbe calkowita dodatnia i drukuje wszystkie jej dzielniki\n");
  long n;
  printf("Podaj liczbe n: ");
  if (scanf("%ld", &n) != 1 || n <= 0) {
    printf("Blad: podaj liczbe calkowita dodatnia\n");
    return;
  }
  printf("Dzielniki liczby %ld:", n);
  for (long d = 1; d <= n; d++)
    if (n % d == 0)
      printf(" %ld", d);
  printf("\n");
}