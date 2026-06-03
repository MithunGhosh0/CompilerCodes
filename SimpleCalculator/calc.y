%{
#include <stdio.h>
#include <stdlib.h>

/* Function prototypes */
void yyerror(char *);
int yylex(void);

/* Symbol table to store values for variables 'a' through 'z' */
int sym[26];
%}

%token INTEGER VARIABLE             //defines the terminal tokens expected from Lex.

/* Operator precedence and associativity declarations */
%left '+' '-'
%left '*' '/'
//the order of declaration determines the precedence level
%%

program:
    program statement '\n'      //left-recursive rule ending with \n

    | /* empty */
    ;

statement:
    expr                { printf("%d\n", $1); }
    | VARIABLE '=' expr { sym[$1] = $3; }
    ;

expr:
    INTEGER             { $$ = $1; }    //$$ represents the return value of the current rule.

    | VARIABLE          { $$ = sym[$1]; }
    | expr '+' expr     { $$ = $1 + $3; }
    | expr '-' expr     { $$ = $1 - $3; }

    | expr '*' expr     { $$ = $1 * $3; }
    | expr '/' expr     { 
                            if ($3 == 0) {
                                yyerror("Error: Division by zero");
                                $$ = 0;
                            } else {
                                $$ = $1 / $3; 
                            }
                        }
    | '(' expr ')'      { $$ = $2; }
    ;

%%

void yyerror(char *s) {
    fprintf(stderr, "%s\n", s);
}

int main(void) {
    yyparse();//which continuously pulls tokens from Lex and evaluates expressions using Yacc.
    return 0;
}
