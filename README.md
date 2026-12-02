# Trabalho de  Compiladores II

Estre trabalho consiste em um analisador lexico feito com flex para reconhecer a linguagem html e retornar alguns parametros da entrada.

## Como executar

Para executar copie o seguinte código:
```bash
flex -o lex.yy.c analisador.l
gcc -Wall -Wextra main.c lex.yy.c -o analisador -lfl
./analisador testes/teste1.html
```
O que cada linha faz:
1. Transforma o analisador.l em código c
2. Compila ele para um executável
3. Executa o teste com a entrada em testes/