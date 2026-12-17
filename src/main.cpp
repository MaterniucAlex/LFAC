#include <cstdio>

extern FILE* yyin;
extern int yylineno;
int yyparse();

void yyerror(const char* message) {
    std::fprintf(stderr, "Line %d: %s\n",yylineno,message );
}

int main(int argc, char** argv){
    if(argc>1){
        yyin = std::fopen(argv[1],"r");
        if(!yyin){
            std::perror(argv[1]);
            return 1;
        }
    }
    int result = yyparse();
    if(result == 0){
        std::puts("Syntax OK");
    }
    return result;
}
