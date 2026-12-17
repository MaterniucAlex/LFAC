tablang: src/tablang.y src/tablang.l src/main.cpp
	mkdir -p tmp/ build/
	bison -Wcounterexamples --header=tmp/tablang.tab.h -o tmp/tablang.tab.cpp src/tablang.y
	flex -o tmp/lex.yy.cpp src/tablang.l
	g++ -std=c++17 tmp/tablang.tab.cpp tmp/lex.yy.cpp src/main.cpp -o build/tablang

clean:
	rm -f tmp/*
