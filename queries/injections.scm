((comment) @injection.content
  (#set! injection.language "comment"))

(asm_expression
  .
  (string
    (string_content) @injection.content)
  (#set! injection.language "asm"))

(asm_expression
  .
  (multiline_string) @injection.content
  (#set! injection.language "asm"))
