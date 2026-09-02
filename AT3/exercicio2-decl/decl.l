%{
#include "decl.tab.h"
#include <string.h>
%}

%%
"int"|"double"|"char"   { yylval.str = strdup(yytext); return TIPO; }
[a-zA-Z_][a-zA-Z0-9_]*  { yylval.str = strdup(yytext); return ID; }
","                     { return VIRGULA; }
";"                     { return PONTOVIRGULA; }
[ \t\n]                 ; /* ignora espacos e quebras de linha */
.                       ;
%%

int yywrap(void) { return 1; }
