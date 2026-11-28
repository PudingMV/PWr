#include "program.h"

/* Podprogram studenta 284012: zamiana liczby na system dwójkowy */

void s284012_podprogram(void)
{
  long long n;
  unsigned long long x;
  char bity[64];
  int i = 0;

  printf("Wiktoria Boćko, nr indeksu: 284012\n");
  printf("Program wczytuje nieujemną liczbę całkowitą i wypisuje ją w systemie dwójkowym\n");
  printf("Podaj liczbę n: ");
  if (scanf("%lld", &n) != 1 || n < 0) {
    printf("Błąd: oczekiwano nieujemnej liczby całkowitej\n");
    return;
  }
  x = (unsigned long long) n;
  do {
    bity[i++] = (x % 2) ? '1' : '0';
    x /= 2;
  } while (x > 0);
  printf("Liczba %lld w systemie dwójkowym: ", n);
  while (i > 0)
    putchar(bity[--i]);
  putchar('\n');
}
