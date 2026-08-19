; ------------------------------------------------------------------
; Identifiers (hand-tuned — not inferred from the grammar)
;   - dunder names      → @function.builtin
;   - named intrinsics  → @function.builtin
;   - label names       → @constructor
;   - capitalized names → @type
;   - everything else   → @variable
;
; Atom type spellings (`int64`, `bool`, `unit`, `type`, …) and
; `true`/`false` are reserved leaves in the grammar (CstAtomType /
; CstLitBool), so they never appear as CstIdentifier_name.
;
; The named intrinsics are ordinary shadowable identifiers that ir_gen
; resolves to an Intrinsic — keep in sync with `builtin_intrinsic`.
; ------------------------------------------------------------------

((CstIdentifier_name) @function.builtin
  (#match? @function.builtin "^__.*__$"))

((CstIdentifier_name) @function.builtin
  (#any-of? @function.builtin
    "array" "bitwise_and" "bitwise_or" "bitwise_xor"
    "enum" "import" "match" "newtype" "panic" "union"))

((CstIdentifier_name) @type
  (#match? @type "^[A-Z]"))

(CstLabelName_name) @constructor

(CstIdentifier_name) @variable
