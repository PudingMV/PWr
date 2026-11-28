%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>

long long stack[1024];
int sp = 0;
int error = 0;
int saw_token = 0;

void fail(const char *msg) {
    if (!error)
        printf("Błąd: %s\n", msg);
    error = 1;
}

void push(long long v) {
    if (sp >= 1024) {
        fail("zbyt wiele liczb na stosie");
        return;
    }
    stack[sp++] = v;
}

int pop2(long long *a, long long *b) {
    if (sp < 2) {
        fail("za mała liczba argumentów");
        return 0;
    }
    *b = stack[--sp];
    *a = stack[--sp];
    return 1;
}

void apply_op(char op) {
    long long a, b, r = 0;
    if (error)
        return;
    saw_token = 1;
    if (!pop2(&a, &b))
        return;
    switch (op) {
    case '+': r = a + b; break;
    case '-': r = a - b; break;
    case '*': r = a * b; break;
    case '/':
        if (b == 0) { fail("dzielenie przez zero"); return; }
        r = a / b;
        break;
    case '%':
        if (b == 0) { fail("dzielenie modulo przez zero"); return; }
        r = a % b;
        break;
    case '^':
        if (b < 0) { fail("ujemny wykładnik"); return; }
        r = 1;
        for (long long i = 0; i < b; i++)
            r *= a;
        break;
    }
    push(r);
}

void finish_line(void) {
    if (!error && saw_token) {
        if (sp == 1)
            printf("= %lld\n", stack[0]);
        else if (sp > 1)
            printf("Błąd: za mała liczba operatorów\n");
    }
    sp = 0;
    error = 0;
    saw_token = 0;
}
%}
%%
[ \t\r]+                  { }

-?[0-9]+                  {
                             if (!error) {
                                 errno = 0;
                                 char *end = NULL;
                                 long long v = strtoll(yytext, &end, 10);
                                 if (errno == ERANGE)
                                     fail("liczba poza zakresem");
                                 else {
                                     saw_token = 1;
                                     push(v);
                                 }
                             }
                          }

"+"|"-"|"*"|"/"|"%"|"^"  { apply_op(yytext[0]); }

\n                        { finish_line(); }

.                         {
                             if (!error) {
                                 char buf[64];
                                 snprintf(buf, sizeof buf,
                                          "zły symbol \"%c\"", yytext[0]);
                                 fail(buf);
                             }
                          }

<<EOF>>                   { finish_line(); return 0; }
%%
int main(void) {
    yylex();
    return 0;
}