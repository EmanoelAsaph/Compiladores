%{
#include "valida.tab.h"
%}

%%

[ \t\r\n]+              ; /* espaços, tabs e quebras de linha: ignorados */

"true"                  { return T_TRUE; }
"false"                 { return T_FALSE; }
"null"                  { return T_NULL; }

-?(0|[1-9][0-9]*)(\.[0-9]+)?   { return NUMBER; }

\"[^"\n]*\"             { return STRING; }

"{"                     { return '{'; }
"}"                     { return '}'; }
"["                     { return '['; }
"]"                     { return ']'; }
":"                     { return ':'; }
","                     { return ','; }

.                       { return ERRO_LEX; }

%%

int yywrap(void) {
    return 1;
}
