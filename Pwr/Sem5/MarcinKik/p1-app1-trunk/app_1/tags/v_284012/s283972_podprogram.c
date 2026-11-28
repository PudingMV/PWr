#include "program.h"

void s283972_podprogram(void)
{

  printf("Maciej Szymkowicz, nr indeksu: 283972\n");
  printf("Program wczytuje liczbę n i drukuje n-ty wyraz ciągu Fibonacciego\n");
  int n;
  printf("Podaj liczbę n (0-93): ");

  if (scanf("%d", &n) != 1 || n < 0 || n > 93) {
    printf("Niepoprawna liczba n\n");
    return;
  }

  unsigned long long a = 0, b = 1;
  for (int i = 0; i < n; i++) {
    unsigned long long t = a + b;
    a = b;
    b = t;
  }

  printf("F(%d) = %llu\n", n, a);

}
