" Talon language — file detection.
" Runs once at Vim startup so `:setf` isn't needed inside files.
autocmd BufNewFile,BufRead *.talon       set filetype=talon
autocmd BufNewFile,BufRead *.talon.test  set filetype=talon
