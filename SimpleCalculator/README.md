# Simple Calculator

A simple interactive command-line calculator built using Lex (Flex) and Yacc (Bison). It supports:

- Basic arithmetic: `+`, `-`, `*`, `/`
- Operator precedence and parentheses
- Single-letter lowercase variable storage (`a` through `z`)
- Error handling for division by zero and invalid characters

## File Structure

- `calc.y`: the Yacc grammar file defining parser rules, operator precedence, symbol table, and error handling.
- `calc.l`: the Lex lexer file tokenizing numbers, variables, operators, and whitespace.

## Prerequisites

Make sure the following tools are installed:

- `gcc`
- `flex`
- `bison`

### Ubuntu / Debian

```bash
sudo apt-get update
sudo apt-get install build-essential flex bison
```

### macOS

```bash
brew install flex bison
```

## Compilation and Execution

Run these commands from the `SimpleCalculator` directory:

```bash
# Generate parser files from the Yacc grammar
bison -d calc.y

# Generate the lexical analyzer from the Lex specification
flex calc.l

# Compile the generated C files together
gcc -o calculator y.tab.c lex.yy.c

# Run the calculator
./calculator
```

## Usage Examples

Enter expressions at the prompt and press Enter to evaluate them.

### Basic arithmetic

```text
5 + 3 * 2
11
(5 + 3) * 2
16
```

### Variable assignment and retrieval

```text
a = 10
b = 20
a + b
30
```

### Error handling

```text
10 / 0
Error: Division by zero
0
```

## Technical Details

### Tokenization (`calc.l`)

- `[0-9]+`: converts digits into integers using `atoi()` and passes them via `yylval`.
- `[a-z]`: maps letters to array indices (`0` to `25`) for variable tracking.
- `[-+()=/*\n]`: returns each operator or newline directly as a token.

### Grammar and evaluation (`calc.y`)

- Uses a `sym[26]` integer array as a basic symbol table for variables.
- Uses `%left` declarations to enforce operator precedence and left associativity.
- Detects division by zero and reports it via `yyerror()`.
