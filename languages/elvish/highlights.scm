(comment) @comment
(string) @string
(number) @number

;; Control flow keywords
(if "if" @keyword.conditional)
(if (elif "elif" @keyword.conditional))
(if (else "else" @keyword.conditional))

(while "while" @keyword.repeat)
(while (else "else" @keyword.repeat))
(for "for" @keyword.repeat)
(for (else "else" @keyword.repeat))

;; Exception handling
(try "try" @keyword.exception)
(try (catch "catch" @keyword.exception))
(try (else "else" @keyword.exception))
(try (finally "finally" @keyword.exception))

;; Import statements
(import "use" @keyword.import)
(import (bareword) @string.special)

;; Function definitions
(function_definition
  "fn" @keyword.function
  (identifier) @function)

;; Variable declarations and assignments
(variable_declaration
  "var" @keyword
  (lhs (identifier) @variable))

(variable_assignment
  "set" @keyword
  (lhs (identifier) @variable))

;; Variables
(variable (identifier) @variable)

;; Built-in boolean and null constants
((variable (identifier) @boolean)
 (#any-of? @boolean "true" "false"))

((variable (identifier) @constant.builtin)
 (#any-of? @constant.builtin "nil" "ok"))

;; Basic operators
"=" @operator
(pipeline "|" @operator)

;; Arithmetic and comparison operators  
((command head: _ @operator)
 (#any-of? @operator
  "+" "-" "*" "/" "%" 
  "==" "!=" ">" "<" ">=" "<="))

;; Special punctuation
["$" "@"] @punctuation.special

;; Brackets and delimiters
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
";" @punctuation.delimiter