; ------------------------------------------------------------------
; Identifiers (hand-tuned — not inferred from the grammar)
;   - dunder names      → @function.builtin
;   - named intrinsics  → @function.builtin
;   - label names       → @constructor
;   - capitalized names → @type
;   - everything else   → @variable
;
; Atom type spellings (`int64`, `unit`, `type`, …) are reserved CstAtomType
; leaves. `bool`, `never`, `true`, and `false` are shadowable identifiers.
;
; Named builtins are ordinary shadowable identifiers recognized after
; lexical lookup.
; ------------------------------------------------------------------

((CstIdentifier_name) @function.builtin
  (#match? @function.builtin "^__.*__$"))

((CstIdentifier_name) @function.builtin
  (#any-of? @function.builtin
    "deref" "get" "import" "len" "panic" "tuple"))

((CstIdentifier_name) @type.builtin
  (#any-of? @type.builtin "bool" "never"))

((CstIdentifier_name) @boolean
  (#any-of? @boolean "false" "true"))

((CstIdentifier_name) @type
  (#match? @type "^[A-Z]"))

(CstLabelName_name) @constructor

(CstIdentifier_name) @variable
