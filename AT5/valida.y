%{
#include <stdio.h>

int yylex(void);
void yyerror(const char *s);
extern FILE *yyin;

%}

%token STRING NUMBER T_TRUE T_FALSE T_NULL ERRO_LEX

%%

json:
    valor
    ;

valor:
      STRING
    | NUMBER
    | T_TRUE
    | T_FALSE
    | T_NULL
    | objeto
    | array
    ;

objeto:
      '{' '}'
    | '{' pares '}'
    ;

pares:
      par
    | pares ',' par
    ;

par:
    STRING ':' valor
    ;

array:
      '[' ']'
    | '[' elementos ']'
    ;

elementos:
      valor
    | elementos ',' valor
    ;

%%

void yyerror(const char *s) {
    /* silencioso: quem decide OK/ERRO é o main, pelo retorno de yyparse */
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "uso: %s arquivo.json\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (!yyin) {
        fprintf(stderr, "não foi possível abrir %s\n", argv[1]);
        return 1;
    }

    if (yyparse() == 0) {
        printf("JSON OK\n");
    } else {
        printf("JSON COM ERRO\n");
    }

    fclose(yyin);
    return 0;
}
