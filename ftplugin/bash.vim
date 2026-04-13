setlocal expandtab
setlocal tabstop=2
setlocal shiftwidth=2
setlocal softtabstop=2
setlocal commentstring=#\ %s

if executable('bash')
  let &l:makeprg = exepath('bash') . ' -n %'
  setlocal errorformat=%f:\ line\ %l:\ %m,%-G%.%#
endif
