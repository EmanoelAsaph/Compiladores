%{
#include <stdio.h>

int linha = 1;

void token(const char* tipo, const char* lexema) {
    printf("LINHA %d: %s (%s)\n", linha, tipo, lexema);
}

void erro(const char* msg) {
    printf("LINHA %d: ERRO_LEXICO (%s)\n", linha, msg);
}
%}

%option noyywrap
%x COMENT_BLOCO

%%

[ \t\r]+             { /* ignora espacos */ }
\n                   { linha++; }

    /* Comentarios */
#coment.*            { /* comentario de linha */ }

"{\-\-\-"            { BEGIN(COMENT_BLOCO); }
<COMENT_BLOCO>"---\}" { BEGIN(INITIAL); }
<COMENT_BLOCO>\n     { linha++; }
<COMENT_BLOCO>.      { /* conteudo do bloco */ }
<COMENT_BLOCO><<EOF>> { erro("comentario_sem_fechamento"); BEGIN(INITIAL); }

    /* Palavras Reservadas */
"inicio"|"fim"|"inteiro"|"real"|"texto"|"booleano"|"se"|"faz"|"senao"|"repita_enquanto"|"para"|"de"|"ate"|"faca"|"leia"|"mostre"|"sim"|"nao"|"retorne"|"funcao" { token("KEYWORD", yytext); }

    /* Operadores Relacionais */
"=="|"!="|"<="|">="|"<"|">" { token("REL_OP", yytext); }

    /* Operadores Logicos */
"&&"|"||"|"!"        { token("LOGIC_OP", yytext); }

    /* Operadores Aritmeticos */
"+"|"-"|"*"|"/"|"%"  { token("ARITH_OP", yytext); }

    /* Atribuicao e Delimitadores */
"="                  { token("ASSIGN", yytext); }
"$"                  { token("DOLLAR", yytext); }
";"                  { token("SEMICOLON", yytext); }
"("                  { token("LPAREN", yytext); }
")"                  { token("RPAREN", yytext); }
"["                  { token("LBRACKET", yytext); }
"]"                  { token("RBRACKET", yytext); }
"{"                  { token("LBRACE", yytext); }
"}"                  { token("RBRACE", yytext); }

    /* Numeros e Identificadores */
[0-9]+,[0-9]+        { token("REAL", yytext); }
[0-9]+               { token("INTEGER", yytext); }
[a-zA-Z_][a-zA-Z0-9_]* { token("IDENTIFIER", yytext); }

    /* Strings com aspas simples */
'[^'\n]*'            { token("STRING", yytext); }
'[^'\n]*$            { erro("string_nao_terminada"); }

    /* Erro lexico generico */
.                    { erro(yytext); }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            perror("Erro ao abrir arquivo");
            return 1;
        }
        yyin = fp;
    }
    yylex();
    return 0;
}