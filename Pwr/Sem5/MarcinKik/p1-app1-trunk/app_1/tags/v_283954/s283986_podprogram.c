#include "program.h"
#include <stdlib.h>

void s283986_podprogram()
{
 int n, suma = 0, reszta, temp;
 printf("Student: nr indeksu 283986\n");
 printf("Program wczytuje liczbe calkowita i oblicza sume jej cyfr.\n");
 printf("Podaj liczbe: ");
 if (scanf("%d", &n) == 1) {
  temp = abs(n);
  while (temp != 0) {
   reszta = temp % 10;
   suma += reszta;
   temp /= 10;
  }
  printf("Suma cyfr liczby %d wynosi: %d\n", n, suma);
 } else {
  printf("Blad wczytywania liczby.\n");
 }
}
