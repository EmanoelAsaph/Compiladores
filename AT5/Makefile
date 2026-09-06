CC = gcc
CFLAGS = -Wall

all: valida

valida: valida.tab.c lex.yy.c
	$(CC) $(CFLAGS) -o valida valida.tab.c lex.yy.c -lfl

valida.tab.c valida.tab.h: valida.y
	bison -d valida.y

lex.yy.c: valida.l valida.tab.h
	flex valida.l

clean:
	rm -f valida valida.tab.c valida.tab.h lex.yy.c
