" ============================================================
" PLUGINS
" ============================================================

" Plugins are Neovim native packages (no plugin manager), vendored in
" this repo under nvim/pack/plugins/start/{fzf,fzf.vim} and copied to
" ~/.config/nvim/pack/... by scripts/install.sh. The installer only
" git-clones upstream into the site pack if the vendored copy is absent.

" ------------------------------------------------------------
" fzf.vim
" ------------------------------------------------------------
" Bottom-anchored picker; :Files (bound to <leader>f in
" mappings.vim) fuzzy-searches every file under the cwd.
let g:fzf_layout = { 'down': '40%' }

" Fast recursive file listing for :Files / $FZF_DEFAULT_COMMAND.
" fd first (respects .gitignore, skips .git), then rg, then find.
" --hidden includes dotfiles; .git itself is always excluded.
if executable('fd')
    let $FZF_DEFAULT_COMMAND = 'fd --type f --hidden --follow --exclude .git'
elseif executable('rg')
    let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --glob !.git --glob !.git/**'
else
    let $FZF_DEFAULT_COMMAND = 'find . -path ./node_modules -prune -o -path ./.git -prune -o -type f -print'
endif

" Reverse layout + sensible defaults for all fzf invocations.
let $FZF_DEFAULT_OPTS = '--height 40% --layout=reverse --border --info=inline'
