#include "program.h"


int main(int argc, char *argv[])
{

  if(argc!=2)
    {
      program_usage();
      exit(EXIT_FAILURE);
    }

  {
    int idx=atoi(argv[1]);
    switch( idx ) {
      case 0:
        s0_podprogram() ; // podprogram studenta o numerze indeksu 0
        break;
      case 999:
	      s999_podprogram() ; // podprogram studenta o numerze indeksu 999
	      break;
      case 282210:
        s282210_podprogram() ; // podprogram studenta o numerze indeksu 282210
        break;
      case 283942:
        s283942_podprogram() ; // podprogram studenta o numerze indeksu 283942
        break;
      case 283992:
        s283992_podprogram();
        break;
      case 279786:
        s279786_podprogram() ; // podprogram studenta o numerze indeksu 279786
        break;
      case 283939:
        s283939_podprogram(); // podprogram studenta o numerze indeksu 283939
        break;
      case 283943:
        s283943_podprogram(); // podprogram studenta o numerze indeksu 283943
        break;
      case 283986:
        s283986_podprogram(); // podprogram studenta o numerze indeksu 283986
        break;
      case 283972:
        s283972_podprogram(); // podprogram studenta o numerze indeksu 283972
        break;
      case 283950:
        s283950_podprogram(); // podprogram studenta o numerze indeksu 283950
        break;
      case 283954:
        s283954_podprogram(); // podprogram studenta o numerze indeksu 283954
        break;
      case 283991:
        s283991_podprogram();
        break;
      case 283993:
        s283993_podprogram();
        break;
      case 284012:
        s284012_podprogram(); // podprogram studenta o numerze indeksu 284012
        break;
      case 283981:
        s283981_podprogram(); // podprogram studenta o numerze indeksu 283981
        break;
      default:
	      printf("\nStudent o numerze indeksu %d nie wykonał jeszcze zadania\n\n",idx); 
        break;
      }
  }
  exit(EXIT_SUCCESS);
}
