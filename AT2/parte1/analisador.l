%{
#include <stdio.h>

int linha = 1;

void imprimir(const char* tipo, const char* lexema) {
    printf("LINHA %d: %s (%s)\n", linha, tipo, lexema);
}
%}

%option noyywrap

%%

[ \t\r]+             { /* ignora espacos e tabulacoes */ }
\n                   { linha++; }

"//".*               { /* ignora comentarios de linha */ }

"int"|"float"|"char"|"return"|"if"|"else"|"while"|"for" { imprimir("KEYWORD", yytext); }

"+"|"-"|"*"|"/"|"="|"=="|"!="|"<"|">"|"<="|">="         { imprimir("OPERATOR", yytext); }

";"|","|"("|")"|"{"|"}"|"["|"]"                        { imprimir("DELIMITER", yytext); }

[0-9]+\.[0-9]+       { imprimir("FLOAT_LITERAL", yytext); }
[0-9]+               { imprimir("INT_LITERAL", yytext); }

\"[^\"]*\"           { imprimir("STRING_LITERAL", yytext); }

[a-zA-Z_][a-zA-Z0-9_]* { imprimir("IDENTIFIER", yytext); }

.                    { printf("LINHA %d: ERROR (%s)\n", linha, yytext); }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            perror("Erro ao abrir ficheiro");
            return 1;
        }
        yyin = fp;
    }
    yylex();
    return 0;
}