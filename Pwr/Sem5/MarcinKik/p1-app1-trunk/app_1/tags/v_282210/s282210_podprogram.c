#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <signal.h>

void s282210_podprogram(void) {
    int n;
    // Jakby się ktoś rozmyślił w trakcie
    signal(SIGINT, SIG_IGN);
    signal(SIGTSTP, SIG_IGN);

    printf("Jan Ryszkiewicz 282210\n");
    printf("Podaj n głębokość drzewa potomstwa: ");
    if (scanf("%d", &n) != 1) {
        printf("Blad wczytania n\n");
        return;
    }

    if (n < 0 ) {
        printf("\033[33mBardzo zabawne (n = %d)\n\033[0m", n);
        return;
    }

    if (n < 75) {
        printf("\033[33m N = %d ? to trochę mało...\n\033[0m", n);
        n = 75;
    }

    int total = 1 << n; // 2^n
    printf("\033[32m\"I wtedy bóg powiedział - Abrahamie potomstwo twe liczne (%d) jak gwiazdy na niebie będzie...\"\033[0m\n", total);
    sleep(3);
    int curr_depth = 0;

tree_loop:
    if (curr_depth >= n) {
        switch (getpid() % 5) {
            case 0:
                fprintf(stderr, "\033[31m[*]\033[0m ");
                break;
            case 1:
                fprintf(stderr, "\033[32m[*]\033[0m ");
                break;
            case 2:
                fprintf(stderr, "\033[33m[*]\033[0m ");
                break;
            case 3:
                fprintf(stderr, "\033[34m[*]\033[0m ");
                break;
            case 4:
                fprintf(stderr, "\033[35m[*]\033[0m ");
                break;
        }

        int *child_killer = NULL;
        *child_killer = 42;
    }

    curr_depth++;

    pid_t p1 = fork();
    if (p1 < 0) exit(1);
    if (p1 == 0) {
        goto tree_loop;
    }

    pid_t p2 = fork();
    if (p2 < 0) exit(1);
    if (p2 == 0) {
        goto tree_loop;
    }

    usleep(100000);
    switch (getpid() % 5) {
        case 0:
            fprintf(stderr, "\033[31m[*]\033[0m ");
            break;
        case 1:
            fprintf(stderr, "\033[32m[*]\033[0m ");
            break;
        case 2:
            fprintf(stderr, "\033[33m[*]\033[0m ");
            break;
        case 3:
            fprintf(stderr, "\033[34m[*]\033[0m ");
            break;
        case 4:
            fprintf(stderr, "\033[35m[*]\033[0m ");
            break;
    }
    fflush(stdout);

    int *parent_killer = NULL;
    *parent_killer = 666;
}