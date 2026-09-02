%{
#include "calc.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
[0-9]+\.[0-9]+          { yylval.num = atof(yytext); return NUMERO; }
[0-9]+                  { yylval.num = atof(yytext); return NUMERO; }
">>>"                   { return ATRIB; }
"printar_variaveis"     { return PRINTVARS; }
"**"                    { return POTENCIA; }
[a-zA-Z_][a-zA-Z0-9_]*  { yylval.str = strdup(yytext); return ID; }
[+\-*/(){}\n]           { return yytext[0]; }
[ \t]                   ; /* ignora espacos */
.                       ;
%%

int yywrap(void) { return 1; }
