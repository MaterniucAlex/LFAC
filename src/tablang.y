%{
    int yylex();
    void yyerror(const char* message);

%}

%define parse.error verbose

%token RECORD VAR TABLE INT_TYPE FLOAT_TYPE STRING_TYPE BOOL_TYPE
%token BOOL_LIT INT_LIT FLOAT_LIT STRING_LIT ID
%token FUNCTION RETURN RUN IF ELSE FOREACH IN
%token INSERT INTO UPDATE SET DELETE FROM SELECT WHERE PRINT SHOW
%token ASSIGN EQ NEQ LE GE AND OR NOT

%left OR
%left AND
%nonassoc EQ NEQ
%nonassoc '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%right NOT UMINUS

%start program

%%
program : global_list run_block ;
global_list : %empty | global_list global_item;
global_item : record_def | var_decl | func_def ;
record_def : RECORD ID '{' field_defs '}' ';';
field_defs : type ID ';' | field_defs type ID ';' ;
var_decl : VAR type ID ';' ; 
type : INT_TYPE | FLOAT_TYPE | STRING_TYPE | BOOL_TYPE | ID | TABLE '<' ID '>' ;
func_def : FUNCTION type ID '(' param_list_opt ')' body;
param_list_opt : %empty | param_list;
param_list : param | param_list ',' param ; 
param: type ID;
run_block  :RUN body;
            
body : '{'decl_section  stmt_list'}' ;
decl_section: %empty | decl_section var_decl;
block: '{' stmt_list '}' ;
stmt_list: %empty | stmt_list stmt;
stmt : assign_stmt ';' | call ';' | return_stmt ';' | if_stmt | foreach_stmt | insert_stmt ';' | update_stmt ';' | delete_stmt ';' | print_stmt ';' | show_stmt ';';
assign_stmt : lvalue ASSIGN expr | lvalue ASSIGN select_query ;
return_stmt : RETURN expr;
if_stmt: IF '(' expr ')' block | IF '(' expr ')' block ELSE block | IF '(' expr ')' block ELSE if_stmt; 
foreach_stmt : FOREACH '(' ID IN ID ')' block ; 
insert_stmt : INSERT expr INTO ID;
update_stmt : UPDATE ID SET set_list where_opt;
set_list : set_item | set_list ',' set_item ;
set_item : ID ASSIGN expr;
delete_stmt : DELETE FROM ID where_opt;
select_query : SELECT field_names FROM ID where_opt ;
field_names : ID | field_names ',' ID ;
where_opt : %empty | WHERE expr ;
print_stmt : PRINT '(' expr ')' ;
show_stmt : SHOW '(' ID ')';
lvalue : ID | ID '.' ID ;
call : ID '(' arg_list_opt ')';
arg_list_opt: %empty | arg_list;
arg_list : expr | arg_list ',' expr;   

expr : INT_LIT | FLOAT_LIT | STRING_LIT | BOOL_LIT | lvalue | call | record_literal
     | '(' expr ')'
     | expr '+' expr | expr '-' expr | expr '*' expr | expr '/' expr | expr '%' expr
     | expr EQ expr | expr NEQ expr | expr '<' expr | expr '>' expr | expr LE expr | expr GE expr
     | expr AND expr | expr OR expr
     | NOT expr
     | '-' expr %prec UMINUS ;
record_literal : ID '{' field_inits '}' ;
field_inits : field_init | field_inits ',' field_init ;
field_init : ID ':' expr ;
%%
