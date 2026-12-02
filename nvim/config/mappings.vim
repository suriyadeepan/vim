" ============================================================
" KEY MAPPINGS
" ============================================================

" Line manipulation
noremap <c-d> dd
noremap - ddp
noremap _ :m -2<cr>

" Case conversion
vnoremap \ U
inoremap <c-d> <esc>ddi
inoremap <c-u> <esc>lviwUi
nnoremap <c-u> viwU

" Config editing & reloading
nnoremap <leader>ev :vsplit $MYVIMRC<cr>
nnoremap <leader>sv :source $MYVIMRC<cr>

" Window navigation
nnoremap <leader>h <c-w>h
nnoremap <leader>l <c-w>l
nnoremap <leader>k <c-w>k
nnoremap <leader>j <c-w>j

" Save, quit & splits
nnoremap s <nop>
nnoremap <leader>s :update<cr>
nnoremap <leader>a :wa<cr>
nnoremap <leader>qq :qa!<cr>
nnoremap <leader>q :q<cr>
nnoremap <leader>v :execute "rightbelow vsplit " . bufname('#')<cr>

" Buffers & terminal
nnoremap <leader>n :bn<cr>
nnoremap <leader>ls :ls<cr>
nnoremap <leader>t :vert term<cr>

" Editing helpers
nnoremap <leader>d d$
nnoremap <leader>' viw<esc>a'<esc>bi'<esc>lel
nnoremap <leader>no :noh<cr>

" Clipboard
nnoremap <leader>Y "+Y
nnoremap <leader>yy vggG"+y
vnoremap <leader>y "+y
nnoremap <leader>p "+p

" Navigation & scrolling
nnoremap <leader>z Gzz
nnoremap <leader>zz 20jzz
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
