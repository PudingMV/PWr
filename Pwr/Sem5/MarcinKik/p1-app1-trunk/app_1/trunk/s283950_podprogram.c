#include "program.h"

/* Podprogram studenta 283950: najwiekszy wspolny dzielnik (NWD) dwoch liczb */

static long long s283950_nwd(long long a, long long b)
{
  while (b != 0) {
    long long t = a % b;
    a = b;
    b = t;
  }
  return a < 0 ? -a : a;
}

void s283950_podprogram(void)
{
  long long a, b;

  printf("Student nr indeksu: 283950\n");
  printf("Program wczytuje dwie liczby calkowite i drukuje ich NWD\n");
  printf("Podaj liczby a i b: ");
  if (scanf("%lld %lld", &a, &b) != 2) {
    printf("Blad: oczekiwano dwoch liczb calkowitych\n");
    return;
  }
  if (a == 0 && b == 0) {
    printf("NWD(0, 0) nie jest okreslony\n");
    return;
  }
  printf("NWD(%lld, %lld) = %lld\n", a, b, s283950_nwd(a, b));
}
