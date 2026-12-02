# Trabalho de  Compiladores II

Estre trabalho consiste em um analisador lexico feito com flex para reconhecer a linguagem html e retornar alguns parametros da entrada.

## Como executar
1. Transforme o .l em código c com: `flex -o lex.yy.c analisador.l`
2. Compile com: `gcc -Wall -Wextra main.c lex.yy.c -o analisador -lfl`
3. Execute o teste com: `./analisador teste/teste1.html`