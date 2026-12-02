" ============================================================
" INTERACTIVE BUFFERLINE + ACTION NOTIFICATIONS
" ============================================================

set showtabline=2

highlight TabLine     guifg=#7f8799 guibg=#252a34
highlight TabLineSel  guifg=#1a1b26 guibg=#7aa2f7 gui=NONE
highlight TabLineFill guibg=#1a1b26

" Notification highlights: Stage 0 (flash), Stage 1 (settle), Stage 2 (fade)
highlight TabLineNotifyFlash_ok   guifg=#1a1b26 guibg=#9ece6a gui=NONE
highlight TabLineNotifyFlash_nav  guifg=#1a1b26 guibg=#7aa2f7 gui=NONE
highlight TabLineNotifyFlash_edit guifg=#1a1b26 guibg=#bb9af7 gui=NONE
highlight TabLineNotifyFlash_warn guifg=#1a1b26 guibg=#f7768e gui=NONE
highlight TabLineNotifyFlash_run  guifg=#1a1b26 guibg=#e0af68 gui=NONE

highlight TabLineNotify_ok        guifg=#9ece6a guibg=#252a34 gui=NONE
highlight TabLineNotify_nav       guifg=#7aa2f7 guibg=#252a34 gui=NONE
highlight TabLineNotify_edit      guifg=#bb9af7 guibg=#252a34 gui=NONE
highlight TabLineNotify_warn      guifg=#f7768e guibg=#252a34 gui=NONE
highlight TabLineNotify_run       guifg=#e0af68 guibg=#252a34 gui=NONE

highlight TabLineNotifyDim        guifg=#565f89 guibg=#1a1b26

" Reset cleanly on config reload (<leader>sv)
if get(g:, 'bl_notify_timer', -1) != -1
    call timer_stop(g:bl_notify_timer)
endif
let g:bl_notify_timer = -1
let g:bl_notify_msg   = ''
let g:bl_notify_kind  = 'nav'
let g:bl_notify_stage = 0

function! BufferNotify(icon, text, ...) abort
    let l:kind = a:0 >= 1 ? a:1 : 'nav'

    if get(g:, 'bl_notify_timer', -1) != -1
        call timer_stop(g:bl_notify_timer)
    endif

    let g:bl_notify_msg   = a:icon . ' ' . a:text
    let g:bl_notify_kind  = l:kind
    let g:bl_notify_stage = 0
    redrawtabline

    let g:bl_notify_timer = timer_start(220, function('BufferNotifyAdvance'))
endfunction

function! BufferNotifyAdvance(timer_id) abort
    if a:timer_id != get(g:, 'bl_notify_timer', -1)
        return
    endif

    let g:bl_notify_stage = get(g:, 'bl_notify_stage', 0) + 1

    if g:bl_notify_stage == 1
        redrawtabline
        let g:bl_notify_timer = timer_start(1100, function('BufferNotifyAdvance'))
    elseif g:bl_notify_stage == 2
        redrawtabline
        let g:bl_notify_timer = timer_start(350, function('BufferNotifyAdvance'))
    else
        let g:bl_notify_msg   = ''
        let g:bl_notify_timer = -1
        redrawtabline
    endif
endfunction

function! BufferSave() abort
    if &modified
        update
        call BufferNotify('💾', 'file saved', 'ok')
    else
        call BufferNotify('✅', 'no changes', 'ok')
    endif
endfunction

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

    let l:msg = get(g:, 'bl_notify_msg', '')
    if !empty(l:msg)
        let l:safe  = substitute(l:msg, '%', '%%', 'g')
        let l:stage = get(g:, 'bl_notify_stage', 0)
        let l:kind  = get(g:, 'bl_notify_kind', 'nav')
        if l:stage == 0
            let l:hl = 'TabLineNotifyFlash_' . l:kind
        elseif l:stage == 1
            let l:hl = 'TabLineNotify_' . l:kind
        else
            let l:hl = 'TabLineNotifyDim'
        endif
        let l:result .= '%#TabLineFill#%=%#' . l:hl . '# ' . l:safe . ' %#TabLineFill#'
    else
        let l:result .= '%#TabLineFill#'
    endif

    return l:result
endfunction

set tabline=%!BufferLine()

function! BufferCycle(step) abort
    let l:buffers = BufferPickerList()
    if empty(l:buffers)
        return
    endif

    let l:index = index(l:buffers, bufnr('%'))
    if l:index < 0
        let l:next = a:step > 0 ? 0 : len(l:buffers) - 1
    elseif len(l:buffers) == 1
        call BufferNotify('📂', 'only buffer', 'nav')
        return
    else
        let l:next = (l:index + a:step + len(l:buffers)) % len(l:buffers)
    endif

    execute 'buffer ' . l:buffers[l:next]
    let l:arrow = a:step > 0 ? '→' : '←'
    call BufferNotify(l:arrow, 'buffer ' . (l:next + 1) . '/' . len(l:buffers), 'nav')
endfunction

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
                    call BufferNotify('❌', 'buffer closed', 'warn')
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
        call BufferNotify('📂', 'buffer opened', 'nav')
    endif
endfunction

nnoremap <silent> <leader>b :call BufferPicker()<CR>
nnoremap <silent> <Tab>     :call BufferCycle(1)<CR>
nnoremap <silent> <S-Tab>   :call BufferCycle(-1)<CR>
