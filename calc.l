/* calc.l (Interpreter Version) */
%{
#include <stdlib.h> /* For atoi() */
#include "calc.tab.h" /* Get union types and token names */
%}

/* Definitions for rules */
DIGIT [0-9]
LETTER [a-z]

%%
"print"     { return PRINT; }
{LETTER}    { 
              /* Send the *index* of the letter.
                'a' = 0, 'b' = 1, etc.
              */
              yylval.ival = yytext[0] - 'a'; 
              return ID; 
            }
{DIGIT}+    { 
              /* Convert the string "123" to the integer 123
                and send it to the parser.
              */
              yylval.ival = atoi(yytext); 
              return NUMBER; 
            }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MUL; }
"/"         { return DIV; }
"="         { return ASSIGN; }
"("         { return LPAREN; }
")"         { return RPAREN; }
";"         { return SEMICOLON; }
[ \t\n]+    { /* Ignore whitespace (with space) */ }
.           { printf("Lexical Error: Unrecognized character %s\n", yytext); }
%%

int yywrap() {
    return 1; // Indicate end of input
}