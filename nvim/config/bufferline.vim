" ============================================================
" INTERACTIVE BUFFERLINE
" ============================================================

set showtabline=2

highlight TabLine guifg=#7f8799 guibg=#252a34
highlight TabLineSel guifg=#1a1b26 guibg=#7aa2f7 gui=bold
highlight TabLineFill guibg=#1a1b26

function! BufferPickerList() abort
    let l:result = []
    for l:b in getbufinfo({'buflisted': 1})
        if !empty(l:b.name)
            call add(l:result, l:b.bufnr)
        endif
    endfor
    return l:result
endfunction

function! BufferLine() abort
    let l:result = ' '
    let l:buffers = BufferPickerList()

    for l:buf in l:buffers
        let l:name = fnamemodify(bufname(l:buf), ':t')
        let l:name = substitute(l:name, '%', '%%', 'g')

        if get(g:, 'buffer_picker_active', 0)
            let l:result .= (l:buf == get(g:, 'buffer_picker_target', -1))
                        \ ? '%#TabLineSel# '
                        \ : '%#TabLine# '
        elseif l:buf == bufnr('%')
            let l:result .= '%#TabLineSel# '
        else
            let l:result .= '%#TabLine# '
        endif

        if getbufvar(l:buf, '&modified')
            let l:name .= ' [+]'
        endif

        let l:result .= l:buf . ':' . l:name . ' '
    endfor

    return l:result . '%#TabLineFill#'
endfunction

set tabline=%!BufferLine()

function! BufferPicker() abort
    let l:buffers = BufferPickerList()

    if empty(l:buffers)
        return
    endif

    let l:prompt = strcharpart('Buffer picker: h/l navigate | d close | Enter open | Esc cancel', 0, &columns - 1)
    let g:buffer_picker_active = 1
    let g:buffer_picker_target = bufnr('%')
    let l:target = -1
    let l:has_error = 0

    try
        redraw
        echo l:prompt

        while 1
            let l:buffers = BufferPickerList()

            if empty(l:buffers)
                let g:buffer_picker_target = -1
                break
            endif

            let l:index = index(l:buffers, g:buffer_picker_target)

            if l:index < 0
                let l:index = 0
                let g:buffer_picker_target = l:buffers[0]
            endif

            redrawtabline
            let l:key = getcharstr()

            if l:key ==# 'l'
                let g:buffer_picker_target = l:buffers[(l:index + 1) % len(l:buffers)]
                if l:has_error
                    redraw
                    echo l:prompt
                    let l:has_error = 0
                endif

            elseif l:key ==# 'h'
                let g:buffer_picker_target = l:buffers[(l:index - 1 + len(l:buffers)) % len(l:buffers)]
                if l:has_error
                    redraw
                    echo l:prompt
                    let l:has_error = 0
                endif

            elseif l:key ==# 'd'
                let l:next = len(l:buffers) > 1
                            \ ? l:buffers[(l:index + 1 < len(l:buffers)) ? l:index + 1 : l:index - 1]
                            \ : -1
                try
                    execute 'bdelete ' . g:buffer_picker_target
                    let g:buffer_picker_target = l:next
                    let l:has_error = 0
                    redraw
                    echo l:prompt
                catch
                    let l:has_error = 1
                    redraw
                    echohl WarningMsg
                    echo strcharpart('Cannot close buffer: ' . v:exception, 0, &columns - 1)
                    echohl None
                endtry

            elseif l:key ==# "\r" || l:key ==# "\n"
                let l:target = g:buffer_picker_target
                break

            elseif l:key ==# "\<Esc>" || l:key ==# 'q'
                break
            endif
        endwhile
    finally
        unlet! g:buffer_picker_active
        unlet! g:buffer_picker_target
        redraw
        echo ''
    endtry

    if l:target > 0 && bufexists(l:target)
        execute 'buffer ' . l:target
        redrawtabline
    endif
endfunction

nnoremap <leader>b :call BufferPicker()<CR>
