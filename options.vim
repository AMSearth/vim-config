set encoding=utf-8
set number
set relativenumber
set laststatus=2
set hidden

filetype plugin indent on
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4
set autoindent

set backspace=indent,eol,start

" Disable netrw directory history persistence to avoid leaking local paths
let g:netrw_dirhistmax = 0

" Avoid freezes and LSP/syntax overhead when opening files larger than 5 MB
augroup LargeFile
    autocmd!
    autocmd BufReadPre *
          \ let s:fsize = getfsize(expand('<afile>')) |
          \ if s:fsize > 5242880 || s:fsize == -2 |
          \   let b:large_file = 1 |
          \   setlocal noswapfile noundofile bufhidden=unload norelativenumber |
          \ else |
          \   unlet! b:large_file |
          \ endif
    autocmd FileType *
          \ if get(b:, 'large_file', 0) |
          \   setlocal filetype= syntax=OFF |
          \ endif
    autocmd BufReadPost *
          \ if get(b:, 'large_file', 0) |
          \   setlocal syntax=OFF |
          \ endif
augroup END

syntax on
