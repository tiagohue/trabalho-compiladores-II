%option noyywrap

%x COMENTARIO

%{
#include <stdio.h>
%}

NOME [a-zA-Z][a-zA-Z0-9:_-]*

ASPAS_DUPLAS \"[^"]*\"
ASPAS_SIMPLES \'[^']*\'

VALOR ({ASPAS_DUPLAS}|{ASPAS_SIMPLES}|[^[:space:]"'=<>]+)

ATRIBUTO [[:space:]]+[a-zA-Z_:][a-zA-Z0-9:._-]*([[:space:]]*=[[:space:]]*{VALOR})?

TAG_ABERTURA <{NOME}({ATRIBUTO})*[[:space:]]*\/?>
TAG_FECHAMENTO <\/{NOME}[[:space:]]*>

TEXTO [^<]+

%%

"<!--" {
    BEGIN(COMENTARIO);
}

<COMENTARIO>"-->" {
    BEGIN(INITIAL);
}

<COMENTARIO>\n {
}

<COMENTARIO>. {
}

"<!"[Dd][Oo][Cc][Tt][Yy][Pp][Ee][^>]*> {
}

{TAG_ABERTURA} {
    printf("ABERTURA: %s\n", yytext);
}

{TAG_FECHAMENTO} {
    printf("FECHAMENTO: %s\n", yytext);
}

{TEXTO} {
    printf("TEXTO: ");
    fwrite(yytext, 1, yyleng, stdout);
    printf("\n");
}

"<" {
}

%%