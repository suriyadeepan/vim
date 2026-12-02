" ============================================================
" APPEARANCE
" ============================================================

syntax on

set termguicolors
set background=dark
colorscheme relaxed

" Line numbers
set number
set numberwidth=5

" Highlight keywords
match Todo /NOTE/

" Status line
set statusline=%f\ -\ FileType:\ %y
set statusline+=%=
set statusline+=%l/%L
