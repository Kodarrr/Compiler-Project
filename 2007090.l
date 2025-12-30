%{
#include "2007090.tab.h"
#include <stdio.h>
#include <string.h>
%}

%%
[ \t\n]+    ;
"while"     {return WHILE;}
"for"       { return FOR; }
"int"       { return INT; }
"float"     { return FLOAT; }
"double"    { return DOUBLE; }
"if"        { return IF; }
"else"      { return ELSE; }
"else if"   { return ELSE_IF; }
"func"      { return FUNC; }
"main"      { return MAIN; }

[0-9]+      { yylval.integer = atoi(yytext); return number; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.str = strdup(yytext); return IDENTIFIER; }

"++"        { return INCREMENT; }
"--"        { return DECREMENT; }
"=="        { return EQEQ; }
"!="        { return NEQ; }
"<="        { return LEQ; }
">="        { return GEQ; }
"<"         { return LT; }
">"         { return GT; }
"="         { return ASSIGN; }

"{"         { return '{'; }
"}"         { return '}'; }
"("         { return '('; }
")"         { return ')'; }
";"         { return SEMICOLON; }
","         { return ','; }
"+"         { return '+'; }
"-"         { return '-'; }
"*"         { return '*'; }
"/"         { return '/'; }
[\{\}]      { return yytext[0]; }  /* Handle curly braces explicitly */
.           { printf("Unexpected character: %s\n", yytext); }

%%

int yywrap(void) {
    return 1;
}
