"
" Relaxed — a Neovim colorscheme inspired by Relaxed Theme for iTerm2
" Palette sampled from the supplied ANSI color chart; UI tuned to the
" slate background in the supplied terminal screenshot.
"
" Install: ~/.config/nvim/colors/relaxed.vim
" Enable:  colorscheme relaxed
"
" Requires: termguicolors recommended. Works in 256-color terminals too.

hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "relaxed"
set background=dark

let s:p = {
\ 'bg':       ['#353A43', 236],
\ 'bg_alt':   ['#303640', 236],
\ 'bg_deep':  ['#252A32', 234],
\ 'bg_float': ['#3B424E', 237],
\ 'bg_select':['#46515E', 239],
\ 'fg':       ['#E1E1E1', 254],
\ 'fg_soft':  ['#D1D4D8', 188],
\ 'muted':    ['#A8ADB5', 145],
\ 'subtle':   ['#868D97', 245],
\ 'black':    ['#151515', 232],
\ 'red':      ['#C77A78', 174],
\ 'green':    ['#A6B085', 144],
\ 'yellow':   ['#EDCD99', 222],
\ 'blue':     ['#899FAD', 109],
\ 'magenta':  ['#BF86AC', 139],
\ 'cyan':     ['#D5E5FE', 189],
\ 'white':    ['#E1E1E1', 254],
\ 'orange':   ['#CAA583', 180],
\ 'blue_soft':['#A0BACE', 146],
\ 'green_soft':['#B3BC94', 144],
\ 'red_soft': ['#D39491', 174],
\ 'yellow_soft':['#EDD9B7', 223],
\ 'purple_soft':['#CDA5BF', 181]
\ }

function! s:hi(group, fg, bg, attr) abort
  let l:cmd = 'highlight ' . a:group . ' '
  if !empty(a:fg) && has_key(s:p, a:fg)
    let l:cmd .= 'guifg=' . s:p[a:fg][0] . ' ctermfg=' . s:p[a:fg][1] . ' '
  endif
  if !empty(a:bg) && has_key(s:p, a:bg)
    let l:cmd .= 'guibg=' . s:p[a:bg][0] . ' ctermbg=' . s:p[a:bg][1] . ' '
  elseif a:bg ==# 'NONE'
    let l:cmd .= 'guibg=NONE ctermbg=NONE '
  endif
  if !empty(a:attr)
    let l:cmd .= 'gui=' . a:attr . ' cterm=' . a:attr
  else
    let l:cmd .= 'gui=NONE cterm=NONE'
  endif
  execute l:cmd
endfunction

" Core editor
call s:hi('Normal', 'fg', 'bg', '')
call s:hi('NormalNC', 'fg_soft', 'bg', '')
call s:hi('EndOfBuffer', 'bg', 'bg', '')
call s:hi('Cursor', 'black', 'cyan', 'bold')
call s:hi('CursorIM', 'black', 'cyan', 'bold')
call s:hi('CursorLine', '', 'bg_float', '')
call s:hi('CursorColumn', '', 'bg_float', '')
call s:hi('ColorColumn', '', 'bg_float', '')
call s:hi('LineNr', 'subtle', 'bg', '')
call s:hi('CursorLineNr', 'yellow', 'bg', 'bold')
call s:hi('SignColumn', 'fg', 'bg', '')
call s:hi('FoldColumn', 'muted', 'bg', '')
call s:hi('Folded', 'muted', 'bg_float', '')
call s:hi('VertSplit', 'subtle', 'bg', '')
call s:hi('WinSeparator', 'subtle', 'bg', '')
call s:hi('Visual', '', 'bg_select', '')
call s:hi('VisualNOS', '', 'bg_select', '')
call s:hi('Search', 'black', 'yellow', 'bold')
call s:hi('IncSearch', 'black', 'cyan', 'bold')
call s:hi('CurSearch', 'black', 'cyan', 'bold')
call s:hi('MatchParen', 'yellow', 'bg_select', 'bold')
call s:hi('NonText', 'subtle', 'bg', '')
call s:hi('Whitespace', 'subtle', 'bg', '')
call s:hi('SpecialKey', 'subtle', 'bg', '')
call s:hi('Directory', 'blue_soft', '', 'bold')
call s:hi('Title', 'cyan', '', 'bold')
call s:hi('Question', 'green_soft', '', 'bold')
call s:hi('MoreMsg', 'green_soft', '', 'bold')
call s:hi('ModeMsg', 'yellow', '', 'bold')
call s:hi('WarningMsg', 'yellow', '', 'bold')
call s:hi('ErrorMsg', 'red_soft', '', 'bold')
call s:hi('WildMenu', 'black', 'cyan', 'bold')

" Statusline / tabline
call s:hi('StatusLine', 'fg', 'bg_float', 'bold')
call s:hi('StatusLineNC', 'muted', 'bg_deep', '')
call s:hi('TabLine', 'muted', 'bg_deep', '')
call s:hi('TabLineFill', 'muted', 'bg_deep', '')
call s:hi('TabLineSel', 'black', 'cyan', 'bold')

" Popup menu
call s:hi('Pmenu', 'fg', 'bg_float', '')
call s:hi('PmenuSel', 'black', 'cyan', 'bold')
call s:hi('PmenuSbar', '', 'bg_select', '')
call s:hi('PmenuThumb', '', 'muted', '')
call s:hi('FloatBorder', 'subtle', 'bg_float', '')
call s:hi('NormalFloat', 'fg', 'bg_float', '')
call s:hi('FloatTitle', 'cyan', 'bg_float', 'bold')

" Syntax: deliberately muted, pastel and low-drama
call s:hi('Comment', 'muted', '', 'italic')
call s:hi('Constant', 'yellow_soft', '', '')
call s:hi('String', 'green_soft', '', '')
call s:hi('Character', 'green_soft', '', '')
call s:hi('Number', 'orange', '', '')
call s:hi('Boolean', 'yellow', '', '')
call s:hi('Float', 'orange', '', '')
call s:hi('Identifier', 'blue_soft', '', '')
call s:hi('Function', 'cyan', '', '')
call s:hi('Statement', 'magenta', '', '')
call s:hi('Conditional', 'magenta', '', '')
call s:hi('Repeat', 'magenta', '', '')
call s:hi('Label', 'purple_soft', '', '')
call s:hi('Operator', 'fg_soft', '', '')
call s:hi('Keyword', 'magenta', '', '')
call s:hi('Exception', 'red_soft', '', '')
call s:hi('PreProc', 'blue_soft', '', '')
call s:hi('Include', 'blue_soft', '', '')
call s:hi('Define', 'blue_soft', '', '')
call s:hi('Macro', 'purple_soft', '', '')
call s:hi('PreCondit', 'blue_soft', '', '')
call s:hi('Type', 'yellow_soft', '', '')
call s:hi('StorageClass', 'magenta', '', '')
call s:hi('Structure', 'yellow_soft', '', '')
call s:hi('Typedef', 'yellow_soft', '', '')
call s:hi('Special', 'blue_soft', '', '')
call s:hi('SpecialChar', 'orange', '', '')
call s:hi('Tag', 'red_soft', '', '')
call s:hi('Delimiter', 'fg_soft', '', '')
call s:hi('Underlined', 'cyan', '', 'underline')
call s:hi('Ignore', 'subtle', '', '')
call s:hi('Error', 'white', 'red', 'bold')
call s:hi('Todo', 'yellow', 'bg_select', 'bold')

" Diagnostics / LSP
call s:hi('DiagnosticError', 'red_soft', '', '')
call s:hi('DiagnosticWarn', 'yellow', '', '')
call s:hi('DiagnosticInfo', 'blue_soft', '', '')
call s:hi('DiagnosticHint', 'green_soft', '', '')
call s:hi('DiagnosticOk', 'green', '', '')
call s:hi('DiagnosticUnderlineError', 'red_soft', '', 'undercurl')
call s:hi('DiagnosticUnderlineWarn', 'yellow', '', 'undercurl')
call s:hi('DiagnosticUnderlineInfo', 'blue_soft', '', 'undercurl')
call s:hi('DiagnosticUnderlineHint', 'green_soft', '', 'undercurl')
call s:hi('LspReferenceText', '', 'bg_select', '')
call s:hi('LspReferenceRead', '', 'bg_select', '')
call s:hi('LspReferenceWrite', '', 'bg_select', 'bold')
call s:hi('InlayHint', 'muted', 'bg_float', 'italic')
call s:hi('SnippetTabstop', '', 'bg_select', '')

" Treesitter captures
hi! link @comment Comment
hi! link @string String
hi! link @character Character
hi! link @number Number
hi! link @boolean Boolean
hi! link @constant Constant
hi! link @constant.builtin Constant
hi! link @function Function
hi! link @function.call Function
hi! link @method Function
hi! link @constructor Type
hi! link @keyword Keyword
hi! link @keyword.function Keyword
hi! link @keyword.return Keyword
hi! link @conditional Conditional
hi! link @repeat Repeat
hi! link @operator Operator
hi! link @type Type
hi! link @type.builtin Type
hi! link @variable Identifier
hi! link @variable.builtin Special
hi! link @parameter Identifier
hi! link @property Identifier
hi! link @field Identifier
hi! link @namespace PreProc
hi! link @punctuation.delimiter Delimiter
hi! link @punctuation.bracket Delimiter
hi! link @tag Tag
hi! link @tag.attribute Type
hi! link @tag.delimiter Delimiter

" Git signs / diffs
call s:hi('DiffAdd', 'green_soft', 'bg_deep', '')
call s:hi('DiffChange', 'yellow_soft', 'bg_float', '')
call s:hi('DiffDelete', 'red_soft', 'bg_deep', '')
call s:hi('DiffText', 'white', 'bg_select', 'bold')
call s:hi('Added', 'green_soft', '', '')
call s:hi('Changed', 'yellow', '', '')
call s:hi('Removed', 'red_soft', '', '')
call s:hi('GitSignsAdd', 'green_soft', '', '')
call s:hi('GitSignsChange', 'yellow', '', '')
call s:hi('GitSignsDelete', 'red_soft', '', '')

" Telescope / common plugin groups
call s:hi('TelescopeNormal', 'fg', 'bg_float', '')
call s:hi('TelescopeBorder', 'subtle', 'bg_float', '')
call s:hi('TelescopeSelection', 'fg', 'bg_select', 'bold')
call s:hi('TelescopeMatching', 'cyan', '', 'bold')
call s:hi('NeoTreeNormal', 'fg', 'bg', '')
call s:hi('NeoTreeNormalNC', 'fg_soft', 'bg', '')
call s:hi('WhichKey', 'cyan', '', 'bold')
call s:hi('WhichKeyGroup', 'green_soft', '', '')
call s:hi('WhichKeyDesc', 'fg', '', '')
call s:hi('NotifyERRORBorder', 'red_soft', '', '')
call s:hi('NotifyWARNBorder', 'yellow', '', '')
call s:hi('NotifyINFOBorder', 'blue_soft', '', '')
call s:hi('NotifyDEBUGBorder', 'muted', '', '')
call s:hi('NotifyTRACEBorder', 'purple_soft', '', '')

" Spell
call s:hi('SpellBad', 'red_soft', '', 'undercurl')
call s:hi('SpellCap', 'yellow', '', 'undercurl')
call s:hi('SpellLocal', 'blue_soft', '', 'undercurl')
call s:hi('SpellRare', 'purple_soft', '', 'undercurl')

" Clear temporary palette helper
unlet s:p
delfunction s:hi
