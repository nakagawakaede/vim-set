if exists('g:loaded_rich_editor')
  finish
endif
let g:loaded_rich_editor = 1

function! s:ensure_dir(path) abort
  if !isdirectory(a:path)
    call mkdir(a:path, 'p')
  endif
endfunction

let s:state_root = expand('~/.vim/state')
call s:ensure_dir(s:state_root)
call s:ensure_dir(s:state_root . '/undo')
call s:ensure_dir(s:state_root . '/backup')
call s:ensure_dir(s:state_root . '/swap')

set mouse=a
set relativenumber
set ruler
set showtabline=2
set confirm
set autoread
set undofile
set completeopt=menuone,noinsert,noselect,popuphidden
set complete+=kspell
set shortmess+=c
set pumheight=12
set switchbuf=useopen,usetab,newtab
set wildignorecase
set wildignore+=.git,.DS_Store
set wildignore+=*/.git/*,*/node_modules/*,*/dist/*,*/build/*,*/target/*
set sessionoptions+=globals,terminal

if has('clipboard')
  set clipboard=unnamed
endif

let &undodir = s:state_root . '/undo'
let &backupdir = s:state_root . '/backup//'
let &directory = s:state_root . '/swap//'
if exists('&viminfofile')
  let &viminfofile = s:state_root . '/viminfo'
endif

set statusline=%#StatusLine#
set statusline+=\ %{mode()}
set statusline+=\ %<%f
set statusline+=%m%r%h%w
set statusline+=%=
set statusline+=%{&filetype!=''?&filetype:'noft'}
set statusline+=\ [%{&fileencoding!=''?&fileencoding:&encoding}]
set statusline+=\ %p%%
set statusline+=\ %l:%c

highlight default link CursorWord Search

function! s:smart_tab() abort
  let l:col = col('.') - 1
  if pumvisible()
    return "\<C-n>"
  endif
  if l:col <= 0 || getline('.')[l:col - 1] =~# '\s'
    return "\<Tab>"
  endif
  return "\<C-n>"
endfunction

function! s:smart_s_tab() abort
  return pumvisible() ? "\<C-p>" : "\<BS>"
endfunction

function! s:pair(open, close) abort
  if pumvisible()
    return a:open
  endif
  return a:open . a:close . "\<Left>"
endfunction

function! s:close_pair(char) abort
  let l:next = getline('.')[col('.') - 1]
  return l:next ==# a:char ? "\<Right>" : a:char
endfunction

function! s:clear_cursorword() abort
  if exists('w:cursorword_match_id')
    call matchdelete(w:cursorword_match_id)
    unlet w:cursorword_match_id
  endif
  if exists('w:cursorword_text')
    unlet w:cursorword_text
  endif
endfunction

function! s:can_highlight_cursorword() abort
  if mode() !=# 'n' || &buftype !=# '' || &previewwindow
    return 0
  endif
  if line('$') > get(g:, 'rich_editor_cursorword_max_lines', 5000)
    return 0
  endif

  let l:path = expand('%:p')
  if !empty(l:path)
    let l:size = getfsize(l:path)
    if l:size > get(g:, 'rich_editor_cursorword_max_bytes', 1024 * 1024)
      return 0
    endif
  endif

  return 1
endfunction

function! s:highlight_cursorword() abort
  call s:clear_cursorword()
  if !s:can_highlight_cursorword()
    return
  endif

  let l:word = expand('<cword>')
  if empty(l:word) || strlen(l:word) < 2 || l:word !~# '^\k\+$'
    return
  endif

  let w:cursorword_text = l:word
  let w:cursorword_match_id = matchadd('CursorWord', '\V\<'.escape(l:word, '\').'\>', 10)
endfunction

function! s:project_root() abort
  let l:start = expand('%:p:h')
  if empty(l:start)
    let l:start = getcwd()
  endif
  let l:git_dir = finddir('.git', l:start . ';')
  if !empty(l:git_dir)
    return fnamemodify(l:git_dir, ':h')
  endif
  return getcwd()
endfunction

function! s:run_rg(args) abort
  let l:cwd = getcwd()
  let l:root = s:project_root()
  try
    execute 'silent lcd ' . fnameescape(l:root)
    execute 'silent grep! ' . a:args
  finally
    execute 'silent lcd ' . fnameescape(l:cwd)
  endtry
  copen
endfunction

function! s:check_buffer() abort
  silent make!
  cwindow
endfunction

function! s:toggle_quickfix() abort
  for l:win in getwininfo()
    if get(l:win, 'quickfix', 0)
      cclose
      return
    endif
  endfor
  copen
endfunction

command! -nargs=+ Rg call s:run_rg(<q-args>)
command! Check call s:check_buffer()
command! Ctoggle call s:toggle_quickfix()

nnoremap <silent> <leader>e :Lexplore<CR>
nnoremap <silent> <leader>tt :botright 12split <Bar> terminal<CR>
nnoremap <silent> <leader>bd :bdelete<CR>
nnoremap <silent> <leader>bn :bnext<CR>
nnoremap <silent> <leader>bp :bprevious<CR>
nnoremap <silent> <leader>tn :set relativenumber!<CR>
nnoremap <silent> <leader>tl :set list!<CR>
nnoremap <silent> <leader>ts :setlocal spell!<CR>
nnoremap <silent> <leader>co :Ctoggle<CR>
nnoremap <silent> <leader>cc :Check<CR>
nnoremap <silent> <leader>= gg=G<C-o>
nnoremap <silent> <C-j> <C-e>
nnoremap <silent> <C-k> <C-y>
nnoremap <silent> ]b :bnext<CR>
nnoremap <silent> [b :bprevious<CR>
nnoremap <silent> ]q :cnext<CR>
nnoremap <silent> [q :cprevious<CR>
nnoremap <silent> ]t :tabnext<CR>
nnoremap <silent> [t :tabprevious<CR>
xnoremap <silent> <leader>= =

inoremap <expr> <Tab> <SID>smart_tab()
inoremap <expr> <S-Tab> <SID>smart_s_tab()
inoremap <expr> ( <SID>pair('(', ')')
inoremap <expr> [ <SID>pair('[', ']')
inoremap <expr> { <SID>pair('{', '}')
inoremap <expr> ) <SID>close_pair(')')
inoremap <expr> ] <SID>close_pair(']')
inoremap <expr> } <SID>close_pair('}')

tnoremap <Esc> <C-\><C-n>

augroup rich_editor
  autocmd!
  autocmd BufReadPost *
        \ if line("'\"") > 0 && line("'\"") <= line('$') |
        \   execute 'normal! g`"' |
        \ endif
  autocmd CursorHold * call <SID>highlight_cursorword()
  autocmd InsertEnter,BufLeave,WinLeave * call <SID>clear_cursorword()
  autocmd TerminalOpen * setlocal nonumber norelativenumber signcolumn=no
  autocmd FileType netrw setlocal bufhidden=wipe
augroup END
