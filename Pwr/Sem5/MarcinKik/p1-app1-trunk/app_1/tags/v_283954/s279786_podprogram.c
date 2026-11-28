#include "program.h"

void s279786_podprogram()
{
  printf("Student Piotr Ginał, nr indeksu: 279786\n");
  printf("Program wczytuje liczbę całkowitą i sprawdza, czy jest pierwsza\n");
  int x;
  printf("Podaj liczbę x: ");
  if (scanf("%d", &x) != 1)
    {
      printf("\nTo nie jest liczba całkowita\n");
      return;
    }

  int pierwsza = x > 1;
  for (int d = 2; pierwsza && d <= x / d; d++)
    if (x % d == 0)
      pierwsza = 0;

  printf("\nLiczba %d %s liczbą pierwszą\n", x, pierwsza ? "jest" : "nie jest");
}
