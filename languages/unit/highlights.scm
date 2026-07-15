; ------------------------------------------------------------------
; Keywords
; ------------------------------------------------------------------

(CstIfExpr__if)   @keyword.conditional
(CstIfExpr__else) @keyword.conditional

; ------------------------------------------------------------------
; Operators
; ------------------------------------------------------------------

(CstLambdaExpr__lead)   @operator
(CstArrowBinary__arrow) @operator
(CstDotExpr__dot)       @operator
(CstAddOp)              @operator
(CstMulOp)              @operator
(CstCmpOp)              @operator
(CstShiftOp)            @operator
(CstUnaryOp)            @operator

; ------------------------------------------------------------------
; Literals
; ------------------------------------------------------------------

(CstLitBool)       @boolean
(CstLitNumber)     @number
(CstLitString)     @string
(CstIntrinsicType) @type.builtin
(Comment)          @comment

; ------------------------------------------------------------------
; Identifiers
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

; ------------------------------------------------------------------
; Punctuation — delimiters
; ------------------------------------------------------------------

(CstBindDef__semi)           @punctuation.delimiter
(CstLetExpr__semi)           @punctuation.delimiter
(CstBind__colon)             @punctuation.delimiter
(CstField__colon)            @punctuation.delimiter
(CstTypeAnnotation__colon)   @punctuation.delimiter
(CstTypedName__colon)        @punctuation.delimiter

; ------------------------------------------------------------------
; Punctuation — brackets
; ------------------------------------------------------------------

(CstParenExpr__lp)           @punctuation.bracket
(CstParenExpr__rp)           @punctuation.bracket
(CstIfExpr__lp)              @punctuation.bracket
(CstIfExpr__rp)              @punctuation.bracket
(CstArrayExpr__lb)           @punctuation.bracket
(CstArrayExpr__rb)           @punctuation.bracket
(CstRecordExpr__lb)          @punctuation.bracket
(CstRecordExpr__rb)          @punctuation.bracket
(CstQuantifierList__lb)      @punctuation.bracket
(CstQuantifierList__rb)      @punctuation.bracket
(CstLambdaParams__lpipe)     @punctuation.bracket
(CstLambdaParams__rpipe)     @punctuation.bracket
