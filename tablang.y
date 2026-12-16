%{
int yylex();
void yyerror(const char* msg);
%}

%define parse.error verbose

%token TYPE_INT TYPE_FLOAT TYPE_STRING TYPE_BOOL
%token KW_RECORD KW_TABLE KW_VOID KW_RUN KW_NEW KW_RETURN
%token LIT_TRUE LIT_FALSE LIT_INT LIT_FLOAT LIT_STRING
%token ID

%start program

%%

program
    : global_list run_def
    ;

global_list
    : %empty
    | global_list global_item
    ;

global_item
    : record_def
    | type ID ';'
    | type ID '(' params ')' body
    | KW_VOID ID '(' params ')' body
    ;

record_def
    : KW_RECORD ID '{' field_list '}'
    ;

field_list
    : field
    | field_list field
    ;

field
    : basic_type ID ';'
    ;

basic_type
    : TYPE_INT
    | TYPE_FLOAT
    | TYPE_STRING
    | TYPE_BOOL
    ;

type
    : basic_type
    | ID
    | KW_TABLE '<' ID '>'
    ;

params
    : %empty
    | param_list
    ;

param_list
    : param
    | param_list ',' param
    ;

param
    : type ID
    ;

run_def
    : KW_RUN body
    ;

body
    : '{' '}'
    | '{' stmt_list '}'
    | '{' decl_list '}'
    | '{' decl_list stmt_list '}'
    ;

decl_list
    : decl
    | decl_list decl
    ;

decl
    : type ID ';'
    ;

stmt_list
    : stmt
    | stmt_list stmt
    ;

stmt
    : ID '=' expr ';'
    | KW_RETURN expr ';'
    | KW_RETURN ';'
    ;

expr
    : LIT_INT
    | LIT_FLOAT
    | LIT_STRING
    | LIT_TRUE
    | LIT_FALSE
    | ID
    | expr '.' ID
    | KW_NEW ID '{' field_init_list '}'
    ;

field_init_list
    : field_init
    | field_init_list ',' field_init
    ;

field_init
    : ID ':' expr
    ;

%%
