setlocal expandtab
setlocal tabstop=2
setlocal shiftwidth=2
setlocal softtabstop=2
setlocal commentstring=!\ %s

if executable('gfortran')
  compiler gcc
  let &l:makeprg = exepath('gfortran') . ' -fsyntax-only -Wall %'
endif

let s:fortran_templates = [
      \ {'word': 'if () then',               'abbr': 'if () then',               'menu': '[block]', 'triggers': ['if']},
      \ {'word': '__fortran_if_block__',     'abbr': 'if - end if',              'menu': '[snip]',  'triggers': ['if', 'ifb']},
      \ {'word': 'end if',                   'abbr': 'end if',                   'menu': '[block]', 'triggers': ['if', 'endif', 'end if', 'end']},
      \ {'word': 'do i = 1, n',              'abbr': 'do i = 1, n',              'menu': '[loop]',  'triggers': ['do']},
      \ {'word': 'end do',                   'abbr': 'end do',                   'menu': '[loop]',  'triggers': ['do', 'enddo', 'end']},
      \ {'word': 'subroutine name()',        'abbr': 'subroutine name()',        'menu': '[def]',   'triggers': ['sub', 'subroutine']},
      \ {'word': 'end subroutine name',      'abbr': 'end subroutine name',      'menu': '[def]',   'triggers': ['sub', 'endsub', 'end']},
      \ {'word': 'function name() result(r)','abbr': 'function name() result(r)','menu': '[def]',   'triggers': ['fun', 'function']},
      \ {'word': 'end function name',        'abbr': 'end function name',        'menu': '[def]',   'triggers': ['fun', 'endfun', 'end']},
      \ {'word': 'module name',              'abbr': 'module name',              'menu': '[unit]',  'triggers': ['mod', 'module']},
      \ {'word': 'end module name',          'abbr': 'end module name',          'menu': '[unit]',  'triggers': ['mod', 'endmodule', 'end']},
      \ {'word': 'program name',             'abbr': 'program name',             'menu': '[unit]',  'triggers': ['pro', 'program']},
      \ {'word': 'end program name',         'abbr': 'end program name',         'menu': '[unit]',  'triggers': ['pro', 'endprogram', 'end']},
      \ {'word': 'select case ()',           'abbr': 'select case ()',           'menu': '[cond]',  'triggers': ['sel', 'select']},
      \ {'word': 'end select',               'abbr': 'end select',               'menu': '[cond]',  'triggers': ['sel', 'endselect', 'end']},
      \ {'word': 'type :: name',             'abbr': 'type :: name',             'menu': '[type]',  'triggers': ['typ', 'type']},
      \ {'word': 'end type name',            'abbr': 'end type name',            'menu': '[type]',  'triggers': ['typ', 'endtype', 'end']},
      \ {'word': 'contains',                 'abbr': 'contains',                 'menu': '[unit]',  'triggers': ['con', 'contains']},
      \ ]

let s:fortran_snippets = {
      \ '__fortran_if_block__': 'if_block',
      \ }

function! s:fortran_template_matches(base, item) abort
  if empty(a:base)
    return 1
  endif

  for l:trigger in a:item.triggers
    if stridx(l:trigger, a:base) == 0
      return 1
    endif
  endfor

  return 0
endfunction

function! s:fortran_complete(findstart, base) abort
  if a:findstart
    let l:line = getline('.')
    let l:col = col('.') - 1
    while l:col > 0 && l:line[l:col - 1] =~# '\k'
      let l:col -= 1
    endwhile
    return l:col
  endif

  let l:base = tolower(a:base)
  let l:matches = []
  for l:item in s:fortran_templates
    if s:fortran_template_matches(l:base, l:item)
      call add(l:matches, {
            \ 'word': l:item.word,
            \ 'abbr': l:item.abbr,
            \ 'menu': l:item.menu,
            \ })
    endif
  endfor
  return l:matches
endfunction

function! s:fortran_has_templates(base) abort
  for l:item in s:fortran_templates
    if s:fortran_template_matches(a:base, l:item)
      return 1
    endif
  endfor
  return 0
endfunction

function! s:fortran_expand_if_block() abort
  let l:token = '__fortran_if_block__'
  let l:line = getline('.')
  let l:col = col('.')
  let l:start = strridx(strpart(l:line, 0, l:col - 1), l:token)
  if l:start < 0
    let l:start = stridx(l:line, l:token)
  endif
  if l:start < 0
    return
  endif

  let l:before = strpart(l:line, 0, l:start)
  let l:after = strpart(l:line, l:start + strlen(l:token))
  let l:base_indent = matchstr(l:before, '^\s*')
  let l:body_indent = l:base_indent . repeat(' ', shiftwidth())
  call setline('.', [
        \ l:before . 'if () then',
        \ l:body_indent,
        \ l:base_indent . 'end if' . l:after,
        \ ])
  call cursor(line('.') + 1, strlen(l:body_indent) + 1)
endfunction

function! s:fortran_complete_done() abort
  let l:item = get(v:, 'completed_item', {})
  if empty(l:item)
    return
  endif

  if get(s:fortran_snippets, get(l:item, 'word', ''), '') ==# 'if_block'
    call s:fortran_expand_if_block()
  endif
endfunction

function! s:fortran_tab() abort
  let l:col = col('.') - 1
  if pumvisible()
    return "\<C-n>"
  endif
  if l:col <= 0 || getline('.')[l:col - 1] =~# '\s'
    return "\<Tab>"
  endif

  let l:start = l:col - 1
  let l:line = getline('.')
  while l:start > 0 && l:line[l:start - 1] =~# '\k'
    let l:start -= 1
  endwhile
  let l:base = tolower(strpart(l:line, l:start, l:col - l:start))
  return s:fortran_has_templates(l:base) ? "\<C-x>\<C-u>" : "\<C-n>"
endfunction

let &l:completefunc = expand('<SID>') . 'fortran_complete'
inoremap <buffer> <expr> <Tab> <SID>fortran_tab()

augroup rich_editor_fortran_complete
  autocmd! * <buffer>
  autocmd CompleteDone <buffer> call <SID>fortran_complete_done()
augroup END
