CC = gcc
FLEX = flex

CFLAGS = -Wall -Wextra -std=c11

TARGET = analisador

all: $(TARGET)

lex.yy.c: analisador.l analisador.h
	$(FLEX) -o lex.yy.c analisador.l

$(TARGET): main.c lex.yy.c analisador.h
	$(CC) $(CFLAGS) main.c lex.yy.c -o $(TARGET) -lfl

clean:
	-rm -f $(TARGET) lex.yy.c

.PHONY: all clean