" Tln language — syntax highlighting.
" Mirrors the keyword list in tln-language/internal/lexer/lexer.go.
" When the upstream language adds a new keyword, mirror it here.

if exists("b:current_syntax")
  finish
endif

" ─── Block types ─────────────────────────────────────────────────────────────
syntax keyword tlnBlock detect rule recommend combine define workflow
syntax keyword tlnBlock predict forecast cluster classify find
syntax keyword tlnBlock on constraint test

" ─── Block modifiers ─────────────────────────────────────────────────────────
syntax keyword tlnModifier strict overrides

" ─── Clauses + actions ───────────────────────────────────────────────────────
syntax keyword tlnClause for where when and or not in is has
syntax keyword tlnClause attr type category status
syntax keyword tlnClause flag label priority reason
syntax keyword tlnClause block allow requires approval from role
syntax keyword tlnClause action suggest invoke
syntax keyword tlnClause before after every step depends_on mcp
syntax keyword tlnClause return best minimize maximize select subject_to
syntax keyword tlnClause seed sequence coordinates solver linear
syntax keyword tlnClause tune against require source

" ─── ML / data primitives ────────────────────────────────────────────────────
syntax keyword tlnML anomaly using compared_to series over within
syntax keyword tlnML same similar related calculate
syntax keyword tlnML threshold learned_threshold trained_on features confidence
syntax keyword tlnML import

" ─── Units, time, list helpers ──────────────────────────────────────────────
syntax keyword tlnSpecial days weeks months years km
syntax keyword tlnSpecial last next today matching records items each
syntax keyword tlnSpecial changed_to

" ─── String predicates + temporal predicates ────────────────────────────────
syntax keyword tlnOperator contains starts_with ends_with
syntax keyword tlnOperator older_than newer_than

" ─── Priority + booleans ────────────────────────────────────────────────────
syntax keyword tlnPriority LOW MEDIUM HIGH CRITICAL
syntax keyword tlnConstant true false

" ─── Misc reserved identifiers ──────────────────────────────────────────────
syntax keyword tlnConstant context category_tree
syntax keyword tlnClause test given expect flagged record

" ─── Literals ───────────────────────────────────────────────────────────────
syntax region  tlnString  start=/"/ skip=/\\./ end=/"/ contains=tlnTemplate
syntax match   tlnTemplate /{[^}]*}/ contained
syntax match   tlnNumber  /\<-\=\d\+\(\.\d\+\)\=\>/

" ─── Operators ──────────────────────────────────────────────────────────────
syntax match tlnOpSym /==\|!=\|<=\|>=\|\~=\|[+\-*\/<>=]/

" ─── Comments ───────────────────────────────────────────────────────────────
syntax match  tlnComment "//.*"
syntax region tlnComment start="/\*" end="\*/"

" ─── Link to standard highlight groups ──────────────────────────────────────
highlight default link tlnBlock     Keyword
highlight default link tlnModifier  StorageClass
highlight default link tlnClause    Statement
highlight default link tlnML        Function
highlight default link tlnSpecial   Special
highlight default link tlnOperator  Operator
highlight default link tlnOpSym     Operator
highlight default link tlnPriority  Type
highlight default link tlnConstant  Constant
highlight default link tlnString    String
highlight default link tlnTemplate  Special
highlight default link tlnNumber    Number
highlight default link tlnComment   Comment

let b:current_syntax = "tln"
