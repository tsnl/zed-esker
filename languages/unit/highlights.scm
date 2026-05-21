; ------------------------------------------------------------------
; Keywords
; ------------------------------------------------------------------

(IfExpr__if)   @keyword.conditional
(IfExpr__else) @keyword.conditional
(PubKw__pub)   @keyword
(VarKw__var)   @keyword

; ------------------------------------------------------------------
; Operators
; ------------------------------------------------------------------

(LambdaExpr__arrow)  @operator
(ArrowBinary__arrow) @operator
(DotExpr__dot)       @operator
(AddOp)              @operator
(MulOp)              @operator
(CmpOp)              @operator
(ShiftOp)            @operator
(UnaryOp)            @operator

; ------------------------------------------------------------------
; Literals
; ------------------------------------------------------------------

(LitBool)   @boolean
(LitNumber) @number
(LitString) @string
(Comment)   @comment

; ------------------------------------------------------------------
; Identifiers
;   - dunder names      → @function.builtin
;   - known primitives  → @type.builtin
;   - capitalized names → @type
;   - everything else   → @variable
; ------------------------------------------------------------------

((Ident_name) @function.builtin
  (#match? @function.builtin "^__.*__$"))

((Ident_name) @type.builtin
  (#any-of? @type.builtin
    "type" "unit" "bool" "int" "float" "usize" "isize" "string"
    "struct" "enum" "Fn" "Ten"))

((Ident_name) @type
  (#match? @type "^[A-Z]"))

(Ident_name) @variable

; ------------------------------------------------------------------
; Punctuation — delimiters
; ------------------------------------------------------------------

(BindDef__semi)    @punctuation.delimiter
(LetExpr__semi)    @punctuation.delimiter
(MetavarDef__semi) @punctuation.delimiter
(Bind__colon)      @punctuation.delimiter
(Field__colon)     @punctuation.delimiter
(TypeAnno__colon)  @punctuation.delimiter
(TypedName__colon) @punctuation.delimiter

; ------------------------------------------------------------------
; Punctuation — brackets
; ------------------------------------------------------------------

(ParenExpr__lp)     @punctuation.bracket
(ParenExpr__rp)     @punctuation.bracket
(IfExpr__lp)        @punctuation.bracket
(IfExpr__rp)        @punctuation.bracket
(ArrayExpr__lb)     @punctuation.bracket
(ArrayExpr__rb)     @punctuation.bracket
(RecordExpr__lb)    @punctuation.bracket
(RecordExpr__rb)    @punctuation.bracket
(LambdaExpr__lpipe) @punctuation.bracket
(LambdaExpr__rpipe) @punctuation.bracket
