tablang: tablang.y tablang.l main.cpp
	bison -Wcounterexamples --header=tablang.tab.h -o tablang.tab.cpp tablang.y
	flex -o lex.yy.cpp tablang.l
	g++ -std=c++17 tablang.tab.cpp lex.yy.cpp main.cpp -o tablang

clean:
	rm -f tablang tablang.tab.cpp tablang.tab.h lex.yy.cpp