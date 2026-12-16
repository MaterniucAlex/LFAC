all:
	bison -d -o tablang.tab.cpp tablang.y
	flex -o lex.yy.cpp tablang.l
	g++ -o tablang tablang.tab.cpp lex.yy.cpp
run:
	./tablang test.tl
