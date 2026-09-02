%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

char *tabela[100];
int n = 0;
char *tipo_atual;

void declarar(char *nome) {
    int duplicado = 0;
    for (int i = 0; i < n; i++) {
        char nome_existente[64];
        sscanf(tabela[i], "%*s %s", nome_existente);
        if (strcmp(nome_existente, nome) == 0) { duplicado = 1; break; }
    }
    if (duplicado) {
        printf("erro: %s ja foi declarada\n", nome);
    } else {
        char buf[64];
        snprintf(buf, sizeof(buf), "%s %s", tipo_atual, nome);
        tabela[n++] = strdup(buf);
        printf("%s\n", buf);
    }
}

int yylex(void);
void yyerror(const char *s) { fprintf(stderr, "erro de sintaxe: %s\n", s); }
%}

%union {
    char *str;
}

%token <str> TIPO ID
%token VIRGULA PONTOVIRGULA

%%

programa:
    /* vazio */
  | programa declaracao
  ;

declaracao:
    TIPO { tipo_atual = $1; } lista_nomes PONTOVIRGULA
  ;

lista_nomes:
    ID                     { declarar($1); }
  | lista_nomes VIRGULA ID { declarar($3); }
  ;

%%

int main(int argc, char **argv) {
    extern FILE *yyin;
    if (argc > 1) yyin = fopen(argv[1], "r");
    yyparse();
    printf("+++++ %d variaveis declaradas\n", n);
    return 0;
}
