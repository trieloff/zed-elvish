; Indentation rules for Elvish language
; Based on tree-sitter grammar analysis and Elvish syntax patterns

; =============================================================================
; BASIC BRACKET INDENTATION
; =============================================================================

; Opening brackets increase indentation
[
  "{"
  "["
  "("
] @indent

; Closing brackets decrease indentation
[
  "}"
  "]"
  ")"
] @outdent

; =============================================================================
; CONTROL FLOW STRUCTURES
; =============================================================================

; Function definitions - indent the body
(function_definition
  (lambda)) @indent

; Lambda expressions - indent the body
(lambda) @indent

; Conditional statements - indent each block
(if) @indent
(elif) @indent
(else) @indent

; Loops - indent the body
(while) @indent
(for) @indent

; Exception handling - indent each block
(try) @indent
(catch) @indent
(finally) @indent

; Code chunks (statement blocks inside braces)
(chunk) @indent

; =============================================================================
; DATA STRUCTURES
; =============================================================================

; Lists and maps
(list) @indent
(map) @indent
(braced_list) @indent

; Captures
(output_capture) @indent
(exception_capture) @indent

; =============================================================================
; SPECIAL CASES
; =============================================================================

; Pipeline continuation - indent next line when pipe is at end
(pipeline "|") @indent

; Assignment continuation - indent RHS when on new line
(variable_assignment "=") @indent
(variable_declaration "=") @indent
(temporary_assignment "=") @indent

; Parameter lists in functions
(parameter_list) @indent

; Multi-line commands with arguments
(command) @indent

; =============================================================================
; BLOCK TRANSITIONS
; =============================================================================

; elif, else, catch, finally both outdent from previous block and indent for new block
(elif) @outdent @indent
(else) @outdent @indent
(catch) @outdent @indent
(finally) @outdent @indent

; =============================================================================
; ZERO-INDENT CASES
; =============================================================================

; These elements should not affect indentation
[
  (comment)
  (identifier)
  (string)
  (bareword)
  (number)
  (variable)
] @indent.zero

; Semicolon terminators don't affect indentation
";" @indent.zero

; Redirection operators don't affect indentation
(redirection) @indent.zero