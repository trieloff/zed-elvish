# Elvish Indentation Support

This document describes the automatic indentation support provided by the Zed Elvish extension.

## Overview

The Elvish extension includes comprehensive indentation rules in the `languages/elvish/indents.scm` file that automatically handle proper code formatting for all major Elvish language constructs.

## Supported Indentation Patterns

### Basic Bracket Indentation

The extension automatically indents content within:
- Braces `{}` - used for code blocks, lambdas, and braced lists
- Square brackets `[]` - used for lists and maps
- Parentheses `()` - used for output capture and grouping

### Control Flow Structures

All Elvish control flow structures are properly indented:

```elvish
if (> $x 5) {
    echo "x is greater than 5"
    if (< $x 10) {
        echo "x is also less than 10"
    }
} elif (== $x 5) {
    echo "x equals 5"
} else {
    echo "x is less than 5"
}
```

#### Supported Control Structures:
- `if` / `elif` / `else` statements
- `while` loops with optional `else` blocks
- `for` loops with optional `else` blocks
- `try` / `catch` / `finally` exception handling

### Function Definitions

Function definitions and lambda expressions are automatically indented:

```elvish
fn my-function [param1 param2] {
    var result = (+ $param1 $param2)
    echo "Result: "$result
    put $result
}

var lambda = [x] {
    * $x $x
}
```

### Data Structures

Multi-line data structures are properly formatted:

```elvish
var config = [
    &name="elvish"
    &version=0.20
    &settings=[
        &debug=$true
        &verbose=$false
    ]
]

var items = [
    "first"
    "second"
    "third"
]
```

### Pipeline Operations

Multi-line pipelines maintain proper indentation:

```elvish
echo $data |
    each [item] {
        process $item
    } |
    sort |
    uniq
```

### Assignment Continuation

Multi-line assignments are indented appropriately:

```elvish
var complex-value = (very-long-function-call
    $arg1
    $arg2
    $arg3)

set config = [
    &key1="value1"
    &key2="value2"
]
```

## Block Transitions

The indentation system correctly handles block transitions where one control structure ends and another begins:

```elvish
if $condition {
    echo "if block"
} elif $other-condition {    # Correctly outdented from if, indented for elif
    echo "elif block"
} else {                     # Correctly outdented from elif, indented for else
    echo "else block"
}
```

## Special Cases

### Comments
Comments maintain the current indentation level and don't affect surrounding code indentation.

### Variable References and Literals
Variables (`$var`), strings, numbers, and other literals don't affect indentation.

### Semicolon Terminators
Semicolons used as statement terminators don't change indentation.

### Redirection Operators
IO redirection operators (`>`, `<`, `>>`, etc.) don't affect indentation.

## Configuration

The indentation rules are defined in `languages/elvish/indents.scm` using tree-sitter query syntax. The rules are organized into several categories:

1. **Basic Bracket Indentation** - Handles `{}`, `[]`, `()` pairs
2. **Control Flow Structures** - Manages if/while/for/try blocks
3. **Data Structures** - Handles lists, maps, and braced lists
4. **Special Cases** - Pipeline continuations, assignments, etc.
5. **Block Transitions** - Manages elif/else/catch/finally transitions
6. **Zero-Indent Cases** - Elements that don't affect indentation

## Testing

The `indent-test.elv` file contains comprehensive examples of all supported indentation patterns and can be used to verify that the indentation rules work correctly in your editor.

## Troubleshooting

If you encounter indentation issues:

1. Ensure your Zed editor has the latest version of the Elvish extension
2. Check that the `indents.scm` file is present in `languages/elvish/`
3. Verify that the tree-sitter grammar is properly compiled
4. Test with the provided `indent-test.elv` file

For more complex indentation scenarios or edge cases, please refer to the Elvish language documentation or file an issue in the extension repository.