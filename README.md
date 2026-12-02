# Trabalho de Compiladores II

Este trabalho consiste em um analisador léxico feito com Flex para reconhecer a linguagem HTML e retornar alguns parâmetros da entrada.

## Como executar

Para executar manualmente, copie os seguintes comandos:

```bash
flex -o lex.yy.c analisador.l
gcc -Wall -Wextra main.c lex.yy.c -o analisador -lfl
./analisador testes/teste1.html
```

O que cada linha faz:

1. Transforma o arquivo `analisador.l` em código C.
2. Compila o código gerado junto com `main.c`, criando o executável.
3. Executa o analisador utilizando o arquivo `teste1.html` como entrada.

## Como utilizar o Makefile

Também é possível utilizar o Makefile para facilitar a compilação do projeto.

Para compilar, basta executar:

```bash
make
```

Esse comando executa automaticamente os comandos necessários para gerar o executável `analisador`.

Para executar:

```bash
./analisador testes/teste1.html
```

Caso queira remover os arquivos gerados durante a compilação, utilize:

```bash
make clean
```

## Arquivos de teste

Na pasta `testes/` estão alguns arquivos HTML utilizados para testar o funcionamento do analisador.

Para executar outros testes, basta substituir o arquivo de entrada pelo nome do arquivo desejado. Por exemplo:

```bash
./analisador testes/teste2.html
```

Os arquivos podem ser utilizados para verificar o reconhecimento das tags, dos textos e o funcionamento das demais funcionalidades do analisador.