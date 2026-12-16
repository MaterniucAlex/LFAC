tablang: tablang.y tablang.l main.cpp
	bison -d -Wcounterexamples tablang.y
	flex tablang.l
	g++ -std=c++17 tablang.tab.c lex.yy.c main.cpp -o tablang
