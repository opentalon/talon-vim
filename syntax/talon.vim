" Talon language — syntax highlighting.
" Mirrors the keyword list in talon-language/internal/lexer/lexer.go.
" When the upstream language adds a new keyword, mirror it here.

if exists("b:current_syntax")
  finish
endif

" ─── Block types ─────────────────────────────────────────────────────────────
syntax keyword talonBlock detect rule recommend combine define workflow
syntax keyword talonBlock predict forecast cluster classify find
syntax keyword talonBlock on constraint test

" ─── Block modifiers ─────────────────────────────────────────────────────────
syntax keyword talonModifier strict overrides

" ─── Clauses + actions ───────────────────────────────────────────────────────
syntax keyword talonClause for where when and or not in is has
syntax keyword talonClause attr type category status
syntax keyword talonClause flag label priority reason
syntax keyword talonClause block allow requires approval from role
syntax keyword talonClause action suggest invoke
syntax keyword talonClause before after every step depends_on mcp
syntax keyword talonClause return best minimize maximize select subject_to
syntax keyword talonClause seed sequence coordinates solver linear
syntax keyword talonClause tune against require source

" ─── ML / data primitives ────────────────────────────────────────────────────
syntax keyword talonML anomaly using compared_to series over within
syntax keyword talonML same similar related calculate
syntax keyword talonML threshold learned_threshold trained_on features confidence
syntax keyword talonML import

" ─── Units, time, list helpers ──────────────────────────────────────────────
syntax keyword talonSpecial days weeks months years km
syntax keyword talonSpecial last next today matching records items each
syntax keyword talonSpecial changed_to

" ─── String predicates + temporal predicates ────────────────────────────────
syntax keyword talonOperator contains starts_with ends_with
syntax keyword talonOperator older_than newer_than

" ─── Priority + booleans ────────────────────────────────────────────────────
syntax keyword talonPriority LOW MEDIUM HIGH CRITICAL
syntax keyword talonConstant true false

" ─── Misc reserved identifiers ──────────────────────────────────────────────
syntax keyword talonConstant context category_tree
syntax keyword talonClause test given expect flagged record

" ─── Literals ───────────────────────────────────────────────────────────────
syntax region  talonString  start=/"/ skip=/\\./ end=/"/ contains=talonTemplate
syntax match   talonTemplate /{[^}]*}/ contained
syntax match   talonNumber  /\<-\=\d\+\(\.\d\+\)\=\>/

" ─── Operators ──────────────────────────────────────────────────────────────
syntax match talonOpSym /==\|!=\|<=\|>=\|\~=\|[+\-*\/<>=]/

" ─── Comments ───────────────────────────────────────────────────────────────
syntax match  talonComment "//.*"
syntax region talonComment start="/\*" end="\*/"

" ─── Link to standard highlight groups ──────────────────────────────────────
highlight default link talonBlock     Keyword
highlight default link talonModifier  StorageClass
highlight default link talonClause    Statement
highlight default link talonML        Function
highlight default link talonSpecial   Special
highlight default link talonOperator  Operator
highlight default link talonOpSym     Operator
highlight default link talonPriority  Type
highlight default link talonConstant  Constant
highlight default link talonString    String
highlight default link talonTemplate  Special
highlight default link talonNumber    Number
highlight default link talonComment   Comment

let b:current_syntax = "talon"
