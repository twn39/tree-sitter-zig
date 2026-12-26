; Type definitions
(
  (comment)* @doc
  .
  (variable_declaration
    name: (identifier) @name
    value: [
      (struct_declaration)
      (enum_declaration)
      (union_declaration)
      (opaque_declaration)
      (error_set_declaration)
    ]) @definition.class
  (#strip! @doc "^///?\\s*")
  (#select-adjacent! @doc @definition.class)
)

; Method definitions inside container declarations
(struct_declaration
  (comment)* @doc
  .
  (function_declaration
    name: (identifier) @name) @definition.method
  (#strip! @doc "^///?\\s*")
  (#select-adjacent! @doc @definition.method)
)

(enum_declaration
  (comment)* @doc
  .
  (function_declaration
    name: (identifier) @name) @definition.method
  (#strip! @doc "^///?\\s*")
  (#select-adjacent! @doc @definition.method)
)

(union_declaration
  (comment)* @doc
  .
  (function_declaration
    name: (identifier) @name) @definition.method
  (#strip! @doc "^///?\\s*")
  (#select-adjacent! @doc @definition.method)
)

(opaque_declaration
  (comment)* @doc
  .
  (function_declaration
    name: (identifier) @name) @definition.method
  (#strip! @doc "^///?\\s*")
  (#select-adjacent! @doc @definition.method)
)

; Function definitions
(
  (comment)* @doc
  .
  (function_declaration
    name: (identifier) @name) @definition.function
  (#strip! @doc "^///?\\s*")
  (#select-adjacent! @doc @definition.function)
)

; Function and method calls
(call_expression
  function: [
    (identifier) @name
    (field_expression
      member: (identifier) @name)
  ]) @reference.call
