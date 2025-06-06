(comment) @comment
(string) @string
(number) @number

;; Control flow keywords
(if "if" @keyword.conditional)
(if (elif "elif" @keyword.conditional))
(if (else "else" @keyword.conditional))

(while "while" @keyword.repeat)
(for "for" @keyword.repeat)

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