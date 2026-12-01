% option noyywrap

% {
#include <stdio.h>
% }

% %

"<html>"
{
    printf("Tag encontrada: %s\n", yytext);
}

.|\n{
    /* Ignora os demais caracteres */
}

% %