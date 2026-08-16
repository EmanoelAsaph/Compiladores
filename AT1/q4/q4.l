%{
#include <stdio.h>
%}

%%

"if"        { printf("IF\n"); }
"else"      { printf("ELSE\n"); }
"while"     { printf("WHILE\n"); }
"return"    { printf("RETURN\n"); }

[a-zA-Z_][a-zA-Z0-9_]*     { printf("ID %s\n", yytext); }

[0-9]+\.[0-9]+      { printf("NUMBER %s\n", yytext); }
[0-9]+              { printf("NUMBER %s\n", yytext); }

"//"[^\n]*      ;

[ \t\n]         ;

.           { printf("SIMBOLO %s\n", yytext); }

%%

int yywrap(void) {
    return 1;
}

int main(int argc, char **argv) {

    if (argc < 2) {
        fprintf(stderr, "Erro: nenhum arquivo foi informado.\n");
        fprintf(stderr, "Uso: %s <arquivo>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");

    if (yyin == NULL) {
        fprintf(stderr, "Erro: nao foi possivel abrir o arquivo '%s'.\n", argv[1]);
        return 1;
    }

    yylex();

    fclose(yyin);
    return 0;
}