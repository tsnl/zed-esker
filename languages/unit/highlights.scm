; ------------------------------------------------------------------
; Keywords
; ------------------------------------------------------------------

(CstIfExpr__if)   @keyword.conditional
(CstIfExpr__else) @keyword.conditional
(CstPubKw__pub)   @keyword
(CstVarKw__var)   @keyword

; ------------------------------------------------------------------
; Operators
; ------------------------------------------------------------------

(CstLambdaExpr__arrow)  @operator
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

(CstLitBool)   @boolean
(CstLitNumber) @number
(CstLitString) @string
(CstLitType)   @type.builtin
(Comment)      @comment

; ------------------------------------------------------------------
; Identifiers
;   - dunder names      → @function.builtin
;   - known primitives  → @type.builtin  (non-keyword builtins)
;   - capitalized names → @type
;   - everything else   → @variable
;
; Primitive type spellings (`int`, `f64`, …) and `true`/`false` are
; reserved keywords in the grammar (CstLitType / CstLitBool), so they
; never appear as CstIdent_name.
; ------------------------------------------------------------------

((CstIdent_name) @function.builtin
  (#match? @function.builtin "^__.*__$"))

((CstIdent_name) @type.builtin
  (#any-of? @type.builtin
    "unit" "isize" "struct" "enum" "Fn" "Ten"))

((CstIdent_name) @type
  (#match? @type "^[A-Z]"))

(CstIdent_name) @variable

; ------------------------------------------------------------------
; Punctuation — delimiters
; ------------------------------------------------------------------

(CstBindDef__semi)    @punctuation.delimiter
(CstLetExpr__semi)    @punctuation.delimiter
(CstMetavarDef__semi) @punctuation.delimiter
(CstBind__colon)      @punctuation.delimiter
(CstField__colon)     @punctuation.delimiter
(CstTypeAnno__colon)  @punctuation.delimiter
(CstTypedName__colon) @punctuation.delimiter

; ------------------------------------------------------------------
; Punctuation — brackets
; ------------------------------------------------------------------

(CstParenExpr__lp)     @punctuation.bracket
(CstParenExpr__rp)     @punctuation.bracket
(CstIfExpr__lp)        @punctuation.bracket
(CstIfExpr__rp)        @punctuation.bracket
(CstArrayExpr__lb)     @punctuation.bracket
(CstArrayExpr__rb)     @punctuation.bracket
(CstRecordExpr__lb)    @punctuation.bracket
(CstRecordExpr__rb)    @punctuation.bracket
(CstLambdaExpr__lpipe) @punctuation.bracket
(CstLambdaExpr__rpipe) @punctuation.bracket
