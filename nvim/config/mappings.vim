" ============================================================
" KEY MAPPINGS
" ============================================================

" Line manipulation
nnoremap <silent> <c-d> dd<Cmd>call BufferNotify('❌', 'line deleted', 'warn')<CR>
nnoremap <silent> -     ddp<Cmd>call BufferNotify('🔽', 'line moved down', 'edit')<CR>
nnoremap <silent> _     <Cmd>m -2 <Bar> call BufferNotify('🔼', 'line moved up', 'edit')<CR>

" Case conversion & insert-mode helpers
vnoremap <silent> \     U<Cmd>call BufferNotify('🔠', 'selection uppercased', 'edit')<CR>
inoremap <silent> <c-d> <Esc>ddi<Cmd>call BufferNotify('❌', 'line deleted', 'warn')<CR>
inoremap <silent> <c-u> <Esc>lviwUi<Cmd>call BufferNotify('🔠', 'word uppercased', 'edit')<CR>
nnoremap <silent> <c-u> viwU<Cmd>call BufferNotify('🔠', 'word uppercased', 'edit')<CR>

" Config editing & reloading
nnoremap <silent> <leader>ev <Cmd>vsplit $MYVIMRC <Bar> call BufferNotify('🔧', 'opened init.vim', 'nav')<CR>
nnoremap <silent> <leader>sv <Cmd>source $MYVIMRC <Bar> call BufferNotify('🔁', 'config reloaded', 'ok')<CR>

" Window navigation
nnoremap <silent> <leader>h <C-w>h<Cmd>call BufferNotify('←', 'window left', 'nav')<CR>
nnoremap <silent> <leader>l <C-w>l<Cmd>call BufferNotify('→', 'window right', 'nav')<CR>
nnoremap <silent> <leader>k <C-w>k<Cmd>call BufferNotify('↑', 'window up', 'nav')<CR>
nnoremap <silent> <leader>j <C-w>j<Cmd>call BufferNotify('↓', 'window down', 'nav')<CR>

" Save, quit & splits
nnoremap s <nop>
nnoremap <silent> <leader>s  <Cmd>call BufferSave()<CR>
nnoremap <silent> <leader>a  <Cmd>wa <Bar> call BufferNotify('💾', 'all files saved', 'ok')<CR>
nnoremap <leader>qq :qa!<cr>
nnoremap <silent> <leader>q  <Cmd>q <Bar> call BufferNotify('❌', 'window closed', 'warn')<CR>
nnoremap <silent> <leader>v  <Cmd>execute "rightbelow vsplit " . bufname('#') <Bar> call BufferNotify('📐', 'vsplit opened', 'nav')<CR>

" Buffers & terminal
nnoremap <silent> <leader>n  <Cmd>bn <Bar> call BufferNotify('→', 'next buffer', 'nav')<CR>
nnoremap <leader>ls          <Cmd>call BufferNotify('📑', 'buffer list', 'nav')<CR>:ls<CR>
nnoremap <silent> <leader>t  <Cmd>vert term <Bar> call BufferNotify('💻', 'terminal opened', 'nav')<CR>

" Fuzzy file finder (fzf.vim :Files)
" <leader>f was audited free: no other global <leader>f or <leader>f*
" mapping exists in config/ (operator-pending f, "find char", is a
" different mode/sequence and is untouched). The guard below keeps it
" that way on reload: refuse to shadow an existing <leader>f / <leader>f*.
let s:existing_leader_f = maparg('<leader>f', 'n', 0, 1)
let s:leader_f_blocked = !empty(s:existing_leader_f)
            \ && get(s:existing_leader_f, 'rhs', '') !~# 'Files'
for s:map in maplist('n')
    let s:lhs = substitute(s:map.lhs, '^<Space>', ' ', '')
    if s:lhs =~# '^ f' && s:lhs !=# ' f'
        let s:leader_f_blocked = 1
    endif
endfor
if s:leader_f_blocked
    echohl WarningMsg
    echom '<leader>f already mapped; not binding :Files'
    echohl None
else
    nnoremap <silent> <leader>f :Files<CR>
endif
unlet s:existing_leader_f s:leader_f_blocked s:map s:lhs

" Editing helpers
nnoremap <silent> <leader>d  d$<Cmd>call BufferNotify('❌', 'deleted to eol', 'warn')<CR>
nnoremap <silent> <leader>'  viw<Esc>a'<Esc>bi'<Esc>lel<Cmd>call BufferNotify('💬', 'word quoted', 'edit')<CR>
nnoremap <silent> <leader>no <Cmd>noh <Bar> call BufferNotify('🧹', 'search cleared', 'edit')<CR>

" Clipboard
nnoremap <silent> <leader>Y  "+Y<Cmd>call BufferNotify('📋', 'line copied', 'ok')<CR>
nnoremap <silent> <leader>yy vggG"+y<Cmd>call BufferNotify('📋', 'file copied', 'ok')<CR>
vnoremap <silent> <leader>y  "+y<Cmd>call BufferNotify('📋', 'selection copied', 'ok')<CR>
nnoremap <silent> <leader>p  "+p<Cmd>call BufferNotify('📌', 'pasted', 'edit')<CR>

" Navigation & scrolling
nnoremap <silent> <leader>z  Gzz<Cmd>call BufferNotify('🎯', 'jumped to bottom', 'nav')<CR>
nnoremap <silent> <leader>zz 20jzz<Cmd>call BufferNotify('🎯', 'scrolled down', 'nav')<CR>
nnoremap $ <nop>
nnoremap L $
nnoremap 0 <nop>
nnoremap H 0w

" Escape & autocomplete
inoremap jk <esc>
vnoremap jk <esc>
inoremap jl <c-n>

" Disable old bindings
inoremap <esc> <nop>
nnoremap <Up> <nop>
inoremap <Up> <nop>
nnoremap <Down> <nop>
nnoremap <Left> <nop>
nnoremap <Right> <nop>
nnoremap , <nop>

" ============================================================
" OPERATOR-PENDING MAPPINGS
" ============================================================

onoremap p i(
onoremap f /return<cr>
onoremap in( :<c-u>normal! f(vi(<cr>
onoremap il( ?(<cr> :<c-u>normal! vi(<cr>
onoremap ih :<c-u>execute "normal! ?^==\\+$\r:nohlsearch\rkvg_"<cr>
