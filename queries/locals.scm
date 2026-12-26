; Definitions
(function_declaration
  name: (identifier) @local.definition)

(parameter
  name: (identifier) @local.definition)

(variable_declaration
  name: (identifier) @local.definition)

(container_field
  type: (identifier) @local.definition)

(container_field
  name: (identifier) @local.definition)

(payload
  (identifier) @local.definition)

(block_label
  (identifier) @local.definition)

; References
(identifier) @local.reference

; Scopes
[
  (for_statement)
  (if_statement)
  (while_statement)
  (function_declaration)
  (block)
  (source_file)
  (enum_declaration)
  (struct_declaration)
  (union_declaration)
  (opaque_declaration)
] @local.scope
