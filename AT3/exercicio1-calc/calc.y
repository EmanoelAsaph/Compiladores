%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

typedef struct {
    char *nome;
    double valor;
} Variavel;

Variavel tabela[100];
int n_vars = 0;

double buscar(char *nome) {
    for (int i = 0; i < n_vars; i++)
        if (strcmp(tabela[i].nome, nome) == 0) return tabela[i].valor;
    return 0;
}

void atribuir(char *nome, double valor) {
    for (int i = 0; i < n_vars; i++) {
        if (strcmp(tabela[i].nome, nome) == 0) {
            tabela[i].valor = valor;
            return;
        }
    }
    tabela[n_vars].nome = strdup(nome);
    tabela[n_vars].valor = valor;
    n_vars++;
}

void imprimir_variaveis() {
    for (int i = 0; i < n_vars; i++)
        printf("%s >>> %g\n", tabela[i].nome, tabela[i].valor);
}

int yylex(void);
void yyerror(const char *s) { fprintf(stderr, "erro: %s\n", s); }
%}

%union {
    double num;
    char *str;
}

%token <num> NUMERO
%token <str> ID
%token ATRIB PRINTVARS
%type <num> expr

%left '+' '-'
%left '*' '/'
%right POTENCIA
%precedence UMINUS

%%

programa:
    /* vazio */
  | programa linha
  ;

linha:
    ID ATRIB expr '\n'      { atribuir($1, $3); free($1); }
  | expr '\n'                { printf("= %g\n", $1); }
  | PRINTVARS '\n'           { imprimir_variaveis(); }
  ;

expr:
    NUMERO                  { $$ = $1; }
  | ID                      { $$ = buscar($1); free($1); }
  | expr '+' expr           { $$ = $1 + $3; }
  | expr '-' expr           { $$ = $1 - $3; }
  | expr '*' expr           { $$ = $1 * $3; }
  | expr '/' expr           { $$ = $1 / $3; }
  | expr POTENCIA expr      { $$ = pow($1, $3); }
  | '-' expr %prec UMINUS   { $$ = -$2; }
  | '(' expr ')'            { $$ = $2; }
  ;

%%

int main(int argc, char **argv) {
    extern FILE *yyin;
    if (argc > 1) yyin = fopen(argv[1], "r");
    yyparse();
    return 0;
}

