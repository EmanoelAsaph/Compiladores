decl: decl.tab.c lex.yy.c
	gcc -o decl decl.tab.c lex.yy.c

decl.tab.c decl.tab.h: decl.y
	bison -d decl.y

lex.yy.c: decl.l decl.tab.h
	flex decl.l

clean:
	rm -f decl decl.tab.c decl.tab.h lex.yy.c
