#include <stdio.h>
#include <stdlib.h>
#include "analisador.h"

extern FILE *yyin;

int yylex(void);

int main(int argc, char *argv[])
{

    if (argc > 2)
    {
        fprintf(stderr, "Uso: %s [arquivo.html]\n", argv[0]);
        return 1;
    }

    if (argc == 2)
    {
        yyin = fopen(argv[1], "r");

        if (yyin == NULL)
        {
            perror("Erro ao abrir arquivo");
            return 1;
        }
    }
    else
    {
        yyin = stdin;
    }

    yylex();

    printf("\nEstatísticas:\n");
    printf("Quantidade de pares de tags HTML: %ld\n",
           total_pares);
    printf("Quantidade de linhas: %ld\n",
           total_linhas);
    printf("Quantidade de caracteres do conteúdo: %ld\n",
           total_caracteres);

    if (argc == 2)
    {
        fclose(yyin);
    }

    return 0;
}