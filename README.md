# Lightweight Vim Setup

Lightweight Vim configuration for editing on local machines and shared servers.

## Features

- Vim-only configuration with no LSP or background completion server
- Fast search through `rg`
- Manual syntax checking through `:Check`
- Lightweight cursor-word highlight on `CursorHold`
- Fortran templates such as `if - end if`, `subroutine name()`, and `function name() result(r)`

## Install

1. Clone this repository to `~/.vim`
2. Link or copy `vimrc` to `~/.vimrc`
3. Start Vim

Example:

```sh
git clone <your-repo-url> ~/.vim
ln -sf ~/.vim/vimrc ~/.vimrc
```

## Optional Tools

- `rg` for `:Rg`
- `gfortran` for Fortran `:Check`
- `python3` for Python `:Check`
- `bash` or `zsh` for shell `:Check`

## Notes

- This setup avoids background services and heavy plugins.
- `state/` is ignored by Git because it contains undo, swap, backup, and viminfo files.
