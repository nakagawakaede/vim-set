setlocal expandtab
setlocal tabstop=2
setlocal shiftwidth=2
setlocal softtabstop=2
setlocal commentstring=#\ %s

if executable('zsh')
  let &l:makeprg = exepath('zsh') . ' -n %'
  setlocal errorformat=%f:%l:\ %m,%f:\ line\ %l:\ %m,%-G%.%#
endif
