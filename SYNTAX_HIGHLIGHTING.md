# Elvish Syntax Highlighting Reference

This document describes the comprehensive syntax highlighting implemented for Elvish in the Zed editor extension.

## Overview

The enhanced `highlights.scm` file provides syntax highlighting for all major Elvish language constructs, based on the official tree-sitter-elvish grammar and highlighting queries.

## Highlighting Categories

### Keywords

#### Control Flow
- `if`, `elif`, `else` - Conditional statements
- `while` - While loops with optional else clause
- `for` - For loops with optional else clause

#### Function and Variable Keywords
- `fn` - Function definition
- `var` - Variable declaration
- `set` - Variable assignment
- `tmp` - Temporary variable assignment
- `del` - Variable deletion

#### Exception Handling
- `try` - Exception handling block
- `catch` - Exception catch block
- `finally` - Exception finally block

#### Import and Return
- `use` - Import statement
- `return` - Early return from function

#### Logical Operators as Keywords
- `and`, `or`, `coalesce` - Logical operators

### Operators

#### Arithmetic and Comparison
- `+`, `-`, `*`, `/`, `%` - Arithmetic operators
- `<`, `<=`, `==`, `!=`, `>`, `>=` - Numeric comparison
- `<s`, `<=s`, `==s`, `!=s`, `>s`, `>=s` - String comparison
- `=` - Assignment operator

#### Pipeline and Redirection
- `|` - Pipeline operator
- `>`, `<`, `>>`, `<>` - Redirection operators

#### Special Operators
- `~` - Home directory expansion

### Variables and Identifiers

#### Variable References
- `$variable` - Regular variable reference
- `@variable` - Array expansion
- `$variable[index]` - Indexed access

#### Special Variable Types
- `$true`, `$false` - Boolean values
- `$nil` - Nil value
- Built-in variables: `$_`, `$args`, `$pid`, `$pwd`, `$version`, etc.
- Function variables: Variables ending with `~` (e.g., `$func~`)

### Functions

#### Function Definitions
- Function names in `fn name { }` declarations
- Function calls and command invocations

#### Built-in Functions
- Command heads that are function calls
- Arithmetic and comparison operators used as functions

### Literals

#### Numbers
- Integer literals: `42`, `0`, `-15`
- Floating-point literals: `3.14`, `-0.5`
- IO port numbers: `2>&1`

#### Strings
- Double-quoted strings: `"hello $world"`
- Single-quoted strings: `'literal text'`
- Barewords (unquoted strings): Command arguments and simple values
- Special strings: Import paths, wildcard patterns

### Punctuation and Structure

#### Brackets and Delimiters
- `()` - Command substitution, grouping
- `[]` - Lists, maps, lambda parameters, indexing
- `{}` - Code blocks, compound statements
- `;` - Statement delimiter

#### Special Punctuation
- `$` - Variable prefix
- `@` - Array expansion prefix
- `&` - Map key prefix

### Comments
- `#` - Line comments

### Special Constructs

#### Wildcards and Globbing
- `*` - Single-level wildcard
- `**` - Multi-level wildcard
- `?` - Single character wildcard

#### Lambda Expressions
- `[param]{ body }` - Lambda function syntax
- Parameter lists with `|` separators

#### Maps and Lists
- `[item1 item2]` - List syntax
- `[&key=value]` - Map syntax

## Examples

### Function Definition
```elvish
fn greet [name]{
  echo "Hello, "$name"!"
}
```

### Control Flow
```elvish
if (> $count 0) {
  echo "Positive"
} elif (== $count 0) {
  echo "Zero"
} else {
  echo "Negative"
}
```

### Variable Operations
```elvish
var numbers = [1 2 3 4 5]
set numbers = [$@numbers 6]
tmp temp = "temporary"
del temp
```

### Exception Handling
```elvish
try {
  var result = (dangerous-operation)
} catch e {
  echo "Error: "$e[reason]
} finally {
  cleanup
}
```

### Pipeline Operations
```elvish
echo $numbers | each [x]{ * $x $x } | put
```

### Complex Data Structures
```elvish
var config = [
  &server=[&host="localhost" &port=8080]
  &debug=$true
  &features=["auth" "logging"]
]
```

## Color Mapping

The highlighting uses standard TextMate scopes that map to Zed's theme colors:

- **Keywords**: `@keyword`, `@keyword.conditional`, `@keyword.function`, etc.
- **Operators**: `@operator`
- **Functions**: `@function`, `@function.call`
- **Variables**: `@variable`, `@variable.parameter`
- **Literals**: `@number`, `@string`, `@boolean`
- **Constants**: `@constant.builtin`
- **Comments**: `@comment`
- **Punctuation**: `@punctuation.bracket`, `@punctuation.delimiter`, `@punctuation.special`

## Testing

Use the provided `syntax-test.elv` file to verify that all syntax highlighting features work correctly in your Zed installation.

## Known Issues

### Tilde Highlighting
- Adding `"~" @operator` for home directory expansion breaks the entire syntax highlighting
- This suggests a conflict with existing patterns or tree-sitter grammar parsing
- Needs further investigation to determine root cause
- For now, tilde highlighting is disabled

### Question Mark Wildcards
- In wildcard patterns like `file?.txt`, the `*` and `**` are highlighted but `?` remains plain
- This may be due to tree-sitter parsing the pattern as separate tokens
- The `?` wildcard pattern is included but may not work in all contexts

## Contributing

If you find syntax constructs that aren't properly highlighted, please check the official tree-sitter-elvish grammar and submit improvements to the `highlights.scm` file.