; ------------------------------------------------------------------
; Identifiers (hand-tuned — not inferred from the grammar)
;   - dunder names      → @function.builtin
;   - known primitives  → @type.builtin  (non-keyword builtins)
;   - capitalized names → @type
;   - everything else   → @variable
;
; Intrinsic type spellings (`i32`, `f64`, …) and `true`/`false` are
; reserved keywords in the grammar (CstIntrinsicType / CstLitBool), so
; they never appear as CstIdentifier_name.
; ------------------------------------------------------------------

((CstIdentifier_name) @function.builtin
  (#match? @function.builtin "^__.*__$"))

((CstIdentifier_name) @type.builtin
  (#any-of? @type.builtin
    "unit" "isize" "struct" "enum" "Fn" "Ten"))

((CstIdentifier_name) @type
  (#match? @type "^[A-Z]"))

(CstIdentifier_name) @variable
