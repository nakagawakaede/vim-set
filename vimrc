if &compatible
  set nocompatible
endif

let mapleader = " "
let maplocalleader = " "

let s:config_root = expand('~/.vim')
execute 'set runtimepath^=' . fnameescape(s:config_root)

syntax on
filetype plugin indent on

if has('termguicolors')
  set termguicolors
endif

set background=dark
set number
set cursorline
set signcolumn=yes
set nowrap
set scrolloff=4
set sidescrolloff=6
set splitbelow
set splitright
set ignorecase
set smartcase
set hlsearch
set incsearch
set hidden
set wildmenu
set wildmode=longest:full,full
set updatetime=300
set timeoutlen=500
set lazyredraw
set ttyfast
set noshowmode
set laststatus=2
set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2
set smartindent
set path+=**

if executable('rg')
  set grepprg=rg\ --vimgrep\ --smart-case\ --hidden
  command! -nargs=+ Rg silent grep! <args> | copen
endif

set statusline=%f
set statusline+=%m%r%h%w
set statusline+=%=
set statusline+=%y
set statusline+=\ [%{&fileencoding!=''?&fileencoding:&encoding}]
set statusline+=\ %p%%
set statusline+=\ %l:%c

colorscheme vscode_clean

nnoremap <silent> <Esc> :nohlsearch<CR>
nnoremap <silent> <leader>w :write<CR>
nnoremap <silent> <leader>q :quit<CR>
nnoremap <leader>ff :find<Space>

if executable('rg')
  nnoremap <leader>fg :Rg<Space>
endif
