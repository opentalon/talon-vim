" Tln language — file detection.
" Runs once at Vim startup so `:setf` isn't needed inside files.
autocmd BufNewFile,BufRead *.tln       set filetype=tln
autocmd BufNewFile,BufRead *.tln.test  set filetype=tln
