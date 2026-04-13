setlocal expandtab
setlocal tabstop=4
setlocal shiftwidth=4
setlocal softtabstop=4
setlocal colorcolumn=88
setlocal commentstring=#\ %s

if executable('python3')
  compiler pyunit
  let &l:makeprg = exepath('python3') . ' -m py_compile %'
endif
