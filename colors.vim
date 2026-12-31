if has('termguicolors')
    if &term =~# '^\%(screen\|tmux\)'
        let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
        let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
    endif
    set termguicolors
endif

let g:tokyonight_style = 'night' " available: night, storm
let g:tokyonight_enable_italic = 1
let g:tokyonight_transparent_background = 1

try
    colorscheme tokyonight
catch /^Vim\%((\a\+)\)\=:E185/
    echohl WarningMsg
    echom 'Colorscheme "tokyonight" not found; using default'
    echohl None
endtry
