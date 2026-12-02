" ============================================================
" CORE & BOOTSTRAP
" ============================================================

set runtimepath+=~/.vim

let mapleader = " "
let maplocalleader = ";"

if filereadable(expand('$HOME/.vim/templates/templates.vim'))
    source $HOME/.vim/templates/templates.vim
endif

" Editing & indentation
filetype indent on
set tabstop=4 softtabstop=0 expandtab shiftwidth=2 smarttab
set backspace=2

" Search
set hlsearch
set incsearch

" ============================================================
" MODULAR CONFIGS (order matters)
" ============================================================

let s:config_dir = stdpath('config') . '/config'
for s:module in [
            \ 'plugins.vim',
            \ 'appearance.vim',
            \ 'mappings.vim',
            \ 'autocmds.vim',
            \ 'bufferline.vim',
            \ ]
    let s:path = s:config_dir . '/' . s:module
    if filereadable(s:path)
        execute 'source ' . fnameescape(s:path)
    endif
endfor

" Startup greeting
echo ">^.^<"
