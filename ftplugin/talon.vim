" Per-buffer settings for .talon files.
if exists("b:did_ftplugin") | finish | endif
let b:did_ftplugin = 1

setlocal commentstring=//\ %s
setlocal expandtab
setlocal shiftwidth=2
setlocal softtabstop=2
setlocal autoindent

" Convenience motions: ]] jumps to the next block, [[ to the previous.
" Block headers are any of the top-level keywords followed by a "quoted
" name". `find similar` / `find related` aren't covered here — the
" search just matches `find` as a head; the user can fall through.
nnoremap <buffer> <silent> ]] /^\(detect\|rule\|recommend\|combine\|define\|workflow\|on\|constraint\|predict\|forecast\|cluster\|classify\|find\|test\|strict\)\s\+<CR>
nnoremap <buffer> <silent> [[ ?^\(detect\|rule\|recommend\|combine\|define\|workflow\|on\|constraint\|predict\|forecast\|cluster\|classify\|find\|test\|strict\)\s\+<CR>
