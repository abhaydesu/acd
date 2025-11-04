# CALC-L Interpreter

This is a simple interpreter for CALC-L (Calculator Language), a small procedural language for basic integer arithmetic. It was built using C, Flex, and Bison as part of a compiler design project.

The lexer (`calc.l`) defines the tokens of the language, and the parser (`calc.y`) defines the grammar and contains the C code (semantic actions) to execute the program.

## Features

* Basic integer arithmetic: `+`, `-`, `*`, `/`.
* Single-letter variable assignment (e.g., `a = 10;`).
* A `print` statement to output the results of expressions.
* Correctly handles operator precedence (multiplication and division are evaluated before addition and subtraction).
* Includes runtime error handling for division by zero.

## Requirements

To build this project, you'll need the following tools:
* `flex`: The Fast Lexical Analyzer Generator
* `bison`: The Yacc-compatible Parser Generator
* `gcc`: The C compiler (or any standard C compiler like `clang`)

On a Debian/Ubuntu system, you can install all requirements with:
```bash
sudo apt-get install flex bison build-essential
```

How to Build
From your terminal, run the following commands in order:

Generate the parser:

```Bash

bison -d calc.y
```
(This creates calc.tab.c and calc.tab.h)

Generate the lexer:

```Bash

flex calc.l
```
(This creates lex.yy.c)

Compile and link all C files:

```Bash

gcc calc.tab.c lex.yy.c -o calc
```
(This creates the final executable program named calc)

How to Run
Create a test file for the CALC-L language. For example, create a file named demo.cal:

```C

a = 10;
b = 20;
c = a + b * 2;
print c;
print a + 5;
```
Run the interpreter and use your file as the input:

```Bash

./calc < demo.cal
```
You should see the following output:

Enter CALC-L code. Press Ctrl+D when done.
Assigned variable a = 10
Assigned variable b = 20
Assigned variable c = 50
==> Output: 50
==> Output: 15
Parsing Successful!
Testing Error Handling
You can also test the division-by-zero error handling:

```Bash

echo "a = 10 / 0; print a;" | ./calc
```
This will correctly stop execution and report the error:

```Bash
Enter CALC-L code. Press Ctrl+D when done.
Runtime Error: Division by zero.
```