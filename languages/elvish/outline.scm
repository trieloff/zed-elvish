(function_definition
  (identifier) @name) @item

(variable_declaration
  (lhs (identifier) @name)) @item

(variable_assignment
  (lhs (identifier) @name)) @item

(temporary_assignment
  (lhs (identifier) @name)) @item

(import
  (_) @name) @item

(variable_declaration
  (lhs (identifier) @name)
  (rhs (lambda))) @item

(variable_assignment
  (lhs (identifier) @name)
  (rhs (lambda))) @item

(if) @item

(while) @item

(for
  var: (identifier) @name) @item

(try) @item

((comment) @item
 (#match? @item "^#\\s*(TODO|FIXME|NOTE|BUG|HACK|XXX)"))