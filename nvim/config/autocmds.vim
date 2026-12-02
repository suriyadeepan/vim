" ============================================================
" AUTOCOMMANDS
" ============================================================

augroup auto_python
    autocmd!
    autocmd FileType python iabbrev <buffer> iff if:<left>
    autocmd FileType python nnoremap <buffer> <localleader>c I#<esc>
    autocmd FileType python nnoremap <leader>e <esc>:w<cr>:!clear;python3 %<cr>
augroup END

augroup auto_adoc
    autocmd!
    autocmd BufNewFile,BufRead *.adoc :vsplit template.adoc | Nread https://raw.githubusercontent.com/asciidoctor/asciidoctor.org/master/docs/_includes/asciidoc-article-template.adoc
    autocmd FileType asciidoc iabbrev <buffer> src [source,bash]<cr>----<cr># your code goes here<cr>----<esc>
    autocmd FileType asciidoc iabbrev <buffer> quote [____<cr>I think; Therefore I am<cr>____<esc>
augroup END

augroup auto_templates
    autocmd!
    autocmd BufNewFile *.gitignore :call PullGitignore() | :e!
    autocmd BufNewFile LICENSE :call PullLicense() | :e!
    autocmd BufNewFile main.py :call PullPythonMain() | :e!
    autocmd BufNewFile train.py :call PullPythonTrain() | :e!
augroup END

augroup auto_vimrc
    autocmd!
    autocmd FileType vim iabbrev <buffer> aug augroup auto_<name><cr>autocmd!<cr>autocmd <FileType/BufNewFile,BufRead> * :echom <command> \| <command><cr>augroup END
    autocmd FileType vim nnoremap <buffer> <localleader>c I" <esc>
    autocmd FileType vim nnoremap <leader>e :w<cr>:so %<cr>
augroup END

augroup auto_requirements
    autocmd!
    autocmd BufNewFile requirements.txt :%!pip freeze
augroup END

augroup auto_ssh
    autocmd!
    autocmd BufRead scp://* nnoremap <buffer> <leader>sp :!ssh saama < .remote<cr>
    autocmd BufRead scp://* nnoremap <buffer> <leader>s <nop>
    autocmd BufRead scp://* nnoremap <buffer> <leader>ss :update<cr>
augroup END

augroup auto_term
    autocmd!
    autocmd TermOpen * tnoremap <buffer> jk <C-w>N
    autocmd TermOpen * tnoremap <buffer> Q <C-w>N:quit!<cr>
augroup END

augroup auto_bash
    autocmd!
    autocmd FileType sh,bash nnoremap <leader>e <esc>:w<cr>:!clear;bash %<cr>
    autocmd FileType sh,bash nnoremap <buffer> <localleader>c I#<esc>
augroup END

augroup auto_rsync
    autocmd!
    autocmd BufRead .rsync nnoremap <leader>rs <esc>:wa<cr>:term ++close bash .rsync<cr>
    autocmd BufRead .rsync nnoremap <leader>rd <esc>:wa<cr>:term bash .rsync --dry-run<cr>
    autocmd BufRead .rsync nnoremap <leader>rt <esc>:wa<cr>:term bash run train<cr>
    autocmd BufRead .rsync nnoremap <leader>re <esc>:wa<cr>:term bash run evaluate<cr>
    autocmd BufRead .rsync nnoremap <leader>rp <esc>:wa<cr>:term bash run predict<cr>
    autocmd BufRead .rsync nnoremap <leader>ro <esc>:wa<cr>:term bash run other<cr>
    autocmd BufRead .rsync nnoremap <leader>rl <esc>:wa<cr>:term bash run local<cr>
augroup END
