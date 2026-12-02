" ============================================================
" AUTOCOMMANDS
" ============================================================

augroup auto_python
    autocmd!
    autocmd FileType python iabbrev <buffer> iff if:<left>
    autocmd FileType python nnoremap <buffer> <silent> <localleader>c I#<Esc><Cmd>call BufferNotify('💬', 'line commented', 'edit')<CR>
    autocmd FileType python nnoremap <buffer> <leader>e <Cmd>w <Bar> call BufferNotify('🐍', 'running python', 'run')<CR>:!clear;python3 %<CR>
augroup END

augroup auto_adoc
    autocmd!
    autocmd BufNewFile,BufRead *.adoc :vsplit template.adoc | Nread https://raw.githubusercontent.com/asciidoctor/asciidoctor.org/master/docs/_includes/asciidoc-article-template.adoc
    autocmd FileType asciidoc iabbrev <buffer> src [source,bash]<cr>----<cr># your code goes here<cr>----<esc>
    autocmd FileType asciidoc iabbrev <buffer> quote [____<cr>I think; Therefore I am<cr>____<esc>
augroup END

augroup auto_templates
    autocmd!
    autocmd BufNewFile *.gitignore :call PullGitignore() | :e! | call BufferNotify('📥', '.gitignore loaded', 'ok')
    autocmd BufNewFile LICENSE     :call PullLicense()   | :e! | call BufferNotify('📥', 'LICENSE loaded', 'ok')
    autocmd BufNewFile main.py     :call PullPythonMain()  | :e! | call BufferNotify('📥', 'main.py template', 'ok')
    autocmd BufNewFile train.py    :call PullPythonTrain() | :e! | call BufferNotify('📥', 'train.py template', 'ok')
augroup END

augroup auto_vimrc
    autocmd!
    autocmd FileType vim iabbrev <buffer> aug augroup auto_<name><cr>autocmd!<cr>autocmd <FileType/BufNewFile,BufRead> * :echom <command> \| <command><cr>augroup END
    autocmd FileType vim nnoremap <buffer> <silent> <localleader>c I" <Esc><Cmd>call BufferNotify('💬', 'line commented', 'edit')<CR>
    autocmd FileType vim nnoremap <buffer> <silent> <leader>e <Cmd>w <Bar> source % <Bar> call BufferNotify('⚡', 'vim sourced', 'run')<CR>
augroup END

augroup auto_requirements
    autocmd!
    autocmd BufNewFile requirements.txt :%!pip freeze | call BufferNotify('📦', 'pip freeze done', 'run')
augroup END

augroup auto_ssh
    autocmd!
    autocmd BufRead scp://* nnoremap <buffer> <leader>sp <Cmd>call BufferNotify('📡', 'running remote', 'run')<CR>:!ssh saama < .remote<CR>
    autocmd BufRead scp://* nnoremap <buffer> <silent> <leader>s <Cmd>call BufferNotify('🔒', 'use <leader>ss on ssh', 'warn')<CR>
    autocmd BufRead scp://* nnoremap <buffer> <silent> <leader>ss <Cmd>update <Bar> call BufferNotify('💾', 'ssh file saved', 'ok')<CR>
augroup END

augroup auto_term
    autocmd!
    autocmd TermOpen * tnoremap <buffer> jk <C-w>N
    autocmd TermOpen * tnoremap <buffer> Q <C-w>N:quit!<cr>
augroup END

augroup auto_bash
    autocmd!
    autocmd FileType sh,bash nnoremap <buffer> <leader>e <Cmd>w <Bar> call BufferNotify('🐚', 'running bash', 'run')<CR>:!clear;bash %<CR>
    autocmd FileType sh,bash nnoremap <buffer> <silent> <localleader>c I#<Esc><Cmd>call BufferNotify('💬', 'line commented', 'edit')<CR>
augroup END

augroup auto_rsync
    autocmd!
    autocmd BufRead .rsync nnoremap <buffer> <leader>rs <Cmd>wa <Bar> call BufferNotify('🔄', 'rsync started', 'run')<CR>:term ++close bash .rsync<CR>
    autocmd BufRead .rsync nnoremap <buffer> <leader>rd <Cmd>wa <Bar> call BufferNotify('🧪', 'rsync dry-run', 'run')<CR>:term bash .rsync --dry-run<CR>
    autocmd BufRead .rsync nnoremap <buffer> <leader>rt <Cmd>wa <Bar> call BufferNotify('🚀', 'training started', 'run')<CR>:term bash run train<CR>
    autocmd BufRead .rsync nnoremap <buffer> <leader>re <Cmd>wa <Bar> call BufferNotify('📊', 'evaluating', 'run')<CR>:term bash run evaluate<CR>
    autocmd BufRead .rsync nnoremap <buffer> <leader>rp <Cmd>wa <Bar> call BufferNotify('🔮', 'predicting', 'run')<CR>:term bash run predict<CR>
    autocmd BufRead .rsync nnoremap <buffer> <leader>ro <Cmd>wa <Bar> call BufferNotify('🔧', 'running other', 'run')<CR>:term bash run other<CR>
    autocmd BufRead .rsync nnoremap <buffer> <leader>rl <Cmd>wa <Bar> call BufferNotify('💻', 'running local', 'run')<CR>:term bash run local<CR>
augroup END
