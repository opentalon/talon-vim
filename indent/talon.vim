" Talon indent — brace-driven, C-like.
if exists("b:did_indent") | finish | endif
let b:did_indent = 1

setlocal indentexpr=GetTalonIndent()
setlocal indentkeys+=0{,0},!^F,o,O

function! GetTalonIndent() abort
  let lnum = prevnonblank(v:lnum - 1)
  if lnum == 0
    return 0
  endif
  let ind = indent(lnum)
  " Previous line ended with `{` — indent in.
  if getline(lnum) =~ '{\s*$'
    let ind += shiftwidth()
  endif
  " Current line starts with `}` — outdent.
  if getline(v:lnum) =~ '^\s*}'
    let ind -= shiftwidth()
  endif
  return ind
endfunction
