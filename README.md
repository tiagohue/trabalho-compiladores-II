# Trabalho de  Compiladores II

Estre trabalho consiste em um analisador lexico feito com flex para reconhecer a linguagem html e retornar alguns parametros da entrada.

## Como executar

1. Transforme o analisador.l em código c
2. Compile ele para um executável
3. Execute o teste com a entrada em testes/

Para isso copie o seguinte código:
```bash
flex -o lex.yy.c analisador.l
gcc -Wall -Wextra main.c lex.yy.c -o analisador -lfl
./analisador testes/teste1.html
```
