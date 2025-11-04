/* calc.y (Interpreter Version with ABORT) */
%{
#include <stdio.h>
#include <ctype.h>
int yylex(void);
void yyerror(char *s);

/* This is our "memory" for variables a-z */
int memory[26];
%}

/* Tell Bison that some tokens have an integer value.
  'ival' is just a name we choose.
*/
%union {
    int ival; 
}

/* Tokens that have a value */
%token <ival> NUMBER
%token <ival> ID

/* Tokens that are just symbols */
%token PRINT
%token PLUS MINUS MUL DIV ASSIGN
%token LPAREN RPAREN SEMICOLON

/* Rules that will produce a value */
%type <ival> expression
%type <ival> term
%type <ival> factor

/* Operator precedence (same as before) */
%left PLUS MINUS
%left MUL DIV

%%
/* Grammar rules with NEW semantic actions */

program:
    statement_list 
    {
        printf("Parsing Successful!\n");
    }
    ;

statement_list:
    statement
    | statement_list statement
    ;

statement:
    assign_statement
    | print_statement
    ;

assign_statement:
    /* $1 is ID, $3 is expression */
    ID ASSIGN expression SEMICOLON
    {
        /* Store the expression's result ($3) in our memory array */
        memory[$1] = $3;
        printf("Assigned variable %c = %d\n", $1 + 'a', $3);
    }
    ;

print_statement:
    /* $2 is the expression */
    PRINT expression SEMICOLON
    {
        /* Instead of parsing, PRINT the result of the expression! */
        printf("==> Output: %d\n", $2);
    }
    ;

expression:
    term
    { $$ = $1; } /* The result of this expression is the term's result */
    | expression PLUS term
    { $$ = $1 + $3; } /* The result is the sum */
    | expression MINUS term
    { $$ = $1 - $3; } /* The result is the difference */
    ;

term:
    factor
    { $$ = $1; }
    | term MUL factor
    { $$ = $1 * $3; } /* The result is the product */
    | term DIV factor
    { 
        if ($3 == 0) {
            fprintf(stderr, "Runtime Error: Division by zero.\n"); 
            YYABORT; /* Abort all parsing immediately */
        } else {
            $$ = $1 / $3; 
        }
    }
    ;

factor:
    NUMBER
    { $$ = $1; } /* The result is the number's value */
    | ID
    { $$ = memory[$1]; } /* The result is the value from memory */
    | LPAREN expression RPAREN
    { $$ = $2; } /* The result is the expression inside the parens */
    ;

%%
/* C code section */
void yyerror(char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main(void) {
    printf("Enter CALC-L code. Press Ctrl+D when done.\n");
    yyparse();
    return 0;
}