#include "program.h"

int my_pow(int n, int exp)
    {
        int result = 1;
        int x_cpy = n;
        while (exp > 0)
        {
            if (exp % 2 == 1)
            {
                result = result * x_cpy;
            }
            x_cpy *= x_cpy;
            exp /= 2;
        }
        return result;
}

void s283954_podprogram(){
  printf("Student Krzesimir Makowski, indeks: 283954\n");
  printf("Program wczytuje liczbę dodatnią i wypisuje wynik funkji Eulera (liczbę liczb względnie pierwszych).\n");
  int n;
  printf("Podaj liczbę dodatnia n: ");
  if (scanf("%d", &n) < 0)
  {
      printf("\nTo nie jest liczba dodatnia\n");
      return;
    }
    int n_cpy = n;
    int result,d,counter;

    result = 1;
    d=2;
    while(n>1){ // we use equation totient(nm) = totient (n) * totient(m), where n and m are primes (2, 3, 5 ...)
        if(d<=n){
            counter=0;
            while (n%d == 0)
            {
                counter = counter + 1;
                n = n/d;
            }
            if(counter != 0 && n != 1){
                if (counter == 1){
                    // printf("%d*",d);
                    result = result*(d-1);
                }else{
                    // printf("%d^%d*",d,counter);
                    result = result*(d-1)*(my_pow(d,counter-1));
                }
            }
            if(counter != 0 && n == 1){
                if(counter == 1){
                    // printf("%d\n",d);
                    result = result*(d-1);
                }else{
                    // printf("%d^%d\n",d,counter);
                    result = result*(d-1)*my_pow(d,counter-1);
                }
            }
        }
        else{
            n=1; // the end of loop
        }
        d= d+1;
    }
    printf("\nLiczba %d ma %d liczb względnie pierwszych\n", n_cpy, result);
}
