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

;; Parameter lists
(parameter_list) @parameter
(parameter_list "|" @punctuation.bracket)

;; Function calls and commands
(command head: (identifier) @function.call)
(command argument: (bareword) @parameter)

;; Special keywords
((command head: (identifier) @keyword.return)
 (#eq? @keyword.return "return"))

;; Variable operations
(temporary_assignment
  "tmp" @keyword
  (lhs (identifier) @variable))

(variable_deletion
  "del" @keyword
  (identifier) @variable)

;; Logical operators as keywords
((command (identifier) @keyword.operator)
 (#any-of? @keyword.operator "and" "or" "coalesce"))

;; Variable declarations and assignments
(variable_declaration
  "var" @keyword
  (lhs (identifier) @variable))

(variable_assignment
  "set" @keyword
  (lhs (identifier) @variable))

;; Variables
(variable (identifier) @variable)

;; Function variables (ending with ~)
((variable (identifier) @function)
 (#match? @function ".+\\~$"))

;; Built-in boolean and null constants
((variable (identifier) @boolean)
 (#any-of? @boolean "true" "false"))

((variable (identifier) @constant.builtin)
 (#any-of? @constant.builtin 
  "nil" "ok" "_" "args" "pid" "pwd" "version" "buildinfo" 
  "paths" "after-chdir" "before-chdir" "notify-bg-job-success" 
  "num-bg-jobs" "value-out-indicator"))

;; Basic operators
"=" @operator
(pipeline "|" @operator)

;; Arithmetic and comparison operators  
((command head: _ @operator)
 (#any-of? @operator
  "+" "-" "*" "/" "%" 
  "==" "!=" ">" "<" ">=" "<="
  "s<" "<=s" "==s" "!=s" ">s" ">=s"))

;; Wildcards and globbing
(wildcard ["*" "**" "?"] @string.special)

;; Special punctuation
["$" "@"] @punctuation.special

;; Brackets and delimiters
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
";" @punctuation.delimiter