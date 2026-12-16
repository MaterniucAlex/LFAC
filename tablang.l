%option noyywrap yylineno
%{
#include <cstdio>
#include "tablang.tab.hpp"
void yyerror(const char* msg);
%}

%%

[ \t\r\n]+          ;
"int"               return TYPE_INT;
"float"             return TYPE_FLOAT;
"string"            return TYPE_STRING;
"bool"              return TYPE_BOOL;
"record"            return KW_RECORD;
"table"             return KW_TABLE;
"void"              return KW_VOID;
"run"               return KW_RUN;
"new"               return KW_NEW;
"return"            return KW_RETURN;
"true"              return LIT_TRUE;
"false"             return LIT_FALSE;
[0-9]+\.[0-9]+      return LIT_FLOAT;
[0-9]+              return LIT_INT;
\"[^\"\n]*\"        return LIT_STRING;
[A-Za-z_][A-Za-z0-9_]* return ID;
[{}();,:.<>=]       return yytext[0];
.                   { std::fprintf(stderr, "line %d: bad character '%s'\n", yylineno, yytext); return YYUNDEF; }

%%

void yyerror(const char* msg) {
    std::fprintf(stderr, "line %d: %s\n", yylineno, msg);
}

int main(int argc, char** argv) {
    if (argc > 1 && !(yyin = std::fopen(argv[1], "r"))) {
        std::perror(argv[1]);
        return 1;
    }
    int rc = yyparse();
    if (rc == 0) {
        std::puts("syntax OK");
    }
    return rc;
}
