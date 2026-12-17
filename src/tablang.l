%option noyywrap yylineno

%{
#include "tablang.tab.h"
%}

%%
"record"      return RECORD;
"var"         return VAR;
"table"       return TABLE;
"int"         return INT_TYPE;
"float"       return FLOAT_TYPE;
"string"      return STRING_TYPE;
"bool"        return BOOL_TYPE;
"true"|"false" return BOOL_LIT;
"function"    return FUNCTION;
"return"      return RETURN;
"run"         return RUN;
"if"          return IF;
"else"        return ELSE;
"foreach"     return FOREACH;
"in"          return IN;
"insert"      return INSERT;
"into"        return INTO;
"update"      return UPDATE;
"set"         return SET;
"delete"      return DELETE;
"from"        return FROM;
"select"      return SELECT;
"where"       return WHERE;
"Print"       return PRINT;
"Show"        return SHOW;
":="          return ASSIGN;
"=="          return EQ;
"!="          return NEQ;
"<="          return LE;
">="          return GE;
"&&"          return AND;
"||"          return OR;
"!"           return NOT;
[0-9]+"."[0-9]+          return FLOAT_LIT;
[0-9]+                   return INT_LIT;
\"[^\"\n]*\"             return STRING_LIT;
[a-zA-Z_][a-zA-Z0-9_]*   return ID;
[ \t\r\n]+    ;
.             return yytext[0];
%%
