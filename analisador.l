%option noyywrap

%x COMENTARIO

%{

#include <stdio.h>
#include <ctype.h>

#define PROFUNDIDADE_MAX 100
#define TAM_NOME_TAG 100
#define YY_USER_ACTION registrar_linhas(yytext, yyleng);

char pilha[PROFUNDIDADE_MAX][TAM_NOME_TAG];

int topo = -1;
int total_pares = 0;
long total_caracteres = 0;
int linha_tem_conteudo = 0;
int total_linhas = 0;

void imprimir_indentacao(int nivel);
void extrair_nome_tag(const char *tag, char *nome);
void processar_abertura(const char *tag);
void processar_fechamento(const char *tag);
void processar_texto(const char *texto, int tamanho);
long contar_caracteres_utf8(const char *texto, int tamanho);
void registrar_linhas(const char *texto, int tamanho);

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
    processar_abertura(yytext);
}

{TAG_FECHAMENTO} {
    processar_fechamento(yytext);
}

{TEXTO} {
    processar_texto(yytext, yyleng);
}

"<" {
}

<INITIAL,COMENTARIO><<EOF>> {
    if (linha_tem_conteudo) {
        total_linhas++;
    }

    return 0;
}

%%

void imprimir_indentacao(int nivel) {
    for (int i = 0; i < nivel; i++) {
        printf("    ");
    }
}

void extrair_nome_tag(const char *tag, char *nome) {
    const char *p = tag + 1;

    if (*p == '/') {
        p++;
    }

    int i = 0;
    while (*p && (isalnum((unsigned char)*p) || *p == ':' || *p == '_' || *p == '-')) {
        if (i < TAM_NOME_TAG - 1) {
            nome[i++] = tolower((unsigned char)*p);
        }

        p++;
    }

    nome[i] = '\0';
}

void processar_abertura(const char *tag) {
    char nome[TAM_NOME_TAG];
    extrair_nome_tag(tag, nome);
    imprimir_indentacao(topo + 1);
    printf("%s\n", tag);

    total_pares++;

}

void processar_fechamento(const char *tag) {
    char nome[TAM_NOME_TAG];
    extrair_nome_tag(tag, nome);
}

void processar_texto(const char *texto, int tamanho) {
    int tem_conteudo = 0;

    for (int i = 0; i < tamanho; i++) {
        if (!isspace((unsigned char)texto[i])) {
            tem_conteudo = 1;
            break;
        }
    }

    if (tem_conteudo) {
        imprimir_indentacao(topo + 1);
        total_caracteres += contar_caracteres_utf8(texto, tamanho);
        fwrite(texto, 1, tamanho, stdout);
        printf("\n");
    }
}

long contar_caracteres_utf8(const char *texto, int tamanho) {
    long quantidade = 0;

    for (int i = 0; i < tamanho; i++) {
        unsigned char c = (unsigned char)texto[i];

        if ((c & 0xC0) != 0x80) {
            quantidade++;
        }

    }

    return quantidade;
}

void registrar_linhas(const char *texto, int tamanho) {
    for (int i = 0; i < tamanho; i++) {
        if (texto[i] == '\n') {
            total_linhas++;
            linha_tem_conteudo = 0;
        } else {
            linha_tem_conteudo = 1;
        }
    }
}