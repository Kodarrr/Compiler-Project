%{
#include <stdio.h>
#include <stdlib.h>
#include<string.h>
#include<math.h>

char arr[1000][1000];
int storgae[100];
int idx=0;
struct Variable {
    char name[1000];
    int value;
    int isInitialized;
} variables[1000];

int varCount = 0;  // Track number of variables
void yyerror(const char *s);
int yylex(void);
int initialAssignment(char *s);
int isDeclared(const char *name);

%}

%union{
    int integer;
    char *str;
}
%token <str> IDENTIFIER
%type <str> type
%token <integer> number
%type <integer> expression
%type <integer> IF 
%type <integer> func_call


%token INT FOR WHILE FLOAT DOUBLE SEMICOLON IF ELSE ELSE_IF GT LT GEQ LEQ EQEQ NEQ FUNC MAIN ASSIGN INCREMENT DECREMENT

%left LT GT GEQ LEQ EQEQ NEQ
%left '+' '-'
%left '*' '/' MOD
%right '^'

%%

program:
    statements
    | /* empty */
    ;

statements:
    statement
    | statements statement
    ;

statement:
    declaration
    | expression
    |if_statement
    | func
    | func_call 
    | for_statement
    | while_statement
    | '\n'    /* Handle newlines as valid statements */
    ;

for_statement:
    FOR '(' declaration condition  ')' '{' statement '}'
    {
        // Example implementation of the for loop
        printf("For loop executed.\n");
    }
    ;
while_statement:
    WHILE '(' expression ')' '{' statement '}'
    {
        printf("While loop executed.\n");
    }
    ;
condition:
    IDENTIFIER GT expression
    | IDENTIFIER LT expression
    | IDENTIFIER GEQ expression
    | IDENTIFIER LEQ expression
    | IDENTIFIER EQEQ expression
    | IDENTIFIER NEQ expression
    ;


expression:
    number
    {
        $$ = $1;
    }
    | IDENTIFIER
    {
        $$ = $1;
    }
    | expression '+' expression
    { 
        $$ = $1 + $3;
        printf("Result of addition: %d\n", $$);
    }
    | expression '-' expression
    { 
        $$ = $1 - $3;
        printf("Result of subtraction: %d\n", $$);
    }
    | expression EQEQ expression
    { 
        $$ = $1 == $3;
        printf("Result of equality: %d\n", $$);
    }
    |expression NEQ expression
    {
        $$ = $1 != $3;
        printf("Result of inequality: %d\n", $$);
    }
    | expression GT expression
    {
        $$ = $1 > $3;
        printf("Result of greater than:");
    }
    | expression LT expression
    {
        $$ = $1 < $3;
        printf("Less Than Called");
    }
    ;

if_statement:
    IF '(' expression ')' '{' IDENTIFIER '}'
    {
        if( $3 >= 1)
        {
            printf("If condition executed.\n");
        }
    }
    | ELSE_IF '(' expression ')' '{' IDENTIFIER '}' 
    {
        if( $3 >= 1)
        {
            printf("Else If condition executed.\n");
        }
    }
    | ELSE '{' IDENTIFIER '}'
    {
        if( $3 >= 1)
        {
            printf("Else condition executed.\n");
        }
    }
    ;

func: 
    FUNC IDENTIFIER '(' param ')' '{' statement '}' 
    {
        printf("A function has been declared!\n\n");        
    }
    ;

param:
    param ',' type IDENTIFIER
    { 
        printf("Function parameter has been declared.\n"); 
    } 
    | type IDENTIFIER
    { 
        printf("Function parameter has been declared.\n"); 
    }
    ;

values:
    values ',' expression
    | expression
    ;

func_call:
    IDENTIFIER '(' values ')'
    {
        if(checkIfDeclared($1) == 1)
        {
            printf("already declared");
            exit(1);
        }
        else
        {
            initialAssignment($1);
        }
        // Call the function and return its value
        printf("Function '%s' called.\n", $1);
        // $$ = 42; // Example return value
    }
    ;

declaration:
    type IDENTIFIER SEMICOLON
    {
        if(checkIfDeclared($2) == 1) {
            printf("Error: Variable %s already declared\n", $2);
            exit(1);
        }
        strcpy(variables[varCount].name, $2);
        variables[varCount].value = 0;  // Default value
        variables[varCount].isInitialized = 1;
        printf("Declared variable %s with default value 0\n", $2);
        varCount++;
    }
    | type IDENTIFIER ASSIGN expression SEMICOLON
    {
        if(checkIfDeclared($2) == 1) {
            printf("Error: Variable %s already declared\n", $2);
            exit(1);
        }
        strcpy(variables[varCount].name, $2);
        variables[varCount].value = $4;
        variables[varCount].isInitialized = 1;
        printf("Declared variable %s with value %d\n", $2, $4);
        varCount++;
    }
    ;

type:
    INT
    {
        $$ = strdup("int");
    }
    | FLOAT
    {
        $$ = strdup("float");
    }
    | DOUBLE
    {
        $$ = strdup("double");
    }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int checkIfDeclared(const char *s) {
    for (int i = 0; i < idx; i++) {
        if (strcmp(arr[i], s) == 0) {
            return 1;
        }
    }
    return 0; // Variable not found
}

// int setValue(const char *s, int val) {
//     int mew = s - 'a';
//     printf("%d", mew);
//     // storgae[s-'a'] = val;
//     return 1; // Variable not found
// }

int initialAssignment(char *s) {
    if (idx >= 100) {
        printf("Error: Variable limit reached.\n");
        return 0; // Declaration failed
    }
    strcpy(arr[idx], s);
    idx++;
    return 1; // Declaration successful
}

int main(void) {
    return yyparse();
}
