scriptencoding utf-8

let s:lspOpts = #{
      \   autoHighlightDiags: v:true,
      \   diagSignErrorText: '✘',
      \   diagSignWarningText: '▲',
      \   diagSignInfoText: '»',
      \   diagSignHintText: '⚑',
      \ }

let s:lspServers = [
      \ #{
      \   name: 'rust-analyzer',
      \   filetype: ['rust'],
      \   path: 'rust-analyzer',
      \   args: [],
      \   syncInit: v:true
      \ },
      \ #{
      \   name: 'pyright',
      \   filetype: ['python'],
      \   path: 'pyright-langserver',
      \   args: ['--stdio']
      \ },
      \ #{
      \   name: 'clangd',
      \   filetype: ['c', 'cpp', 'objc', 'objcpp'],
      \   path: 'clangd',
      \   args: ['--background-index']
      \ },
      \ #{
      \   name: 'jdtls',
      \   filetype: ['java'],
      \   path: 'jdtls',
      \   args: []
      \ },
      \ #{
      \   name: 'typescript-language-server',
      \   filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'],
      \   path: 'typescript-language-server',
      \   args: ['--stdio']
      \ },
      \ #{
      \   name: 'gopls',
      \   filetype: ['go', 'gomod'],
      \   path: 'gopls',
      \   args: ['serve'],
      \   syncInit: v:true
      \ }
      \ ]

function! s:OnLspAttached() abort
    setlocal complete+=o
    nnoremap <buffer> gd :LspGotoDefinition<CR>
    nnoremap <buffer> gr :LspShowReferences<CR>
    nnoremap <buffer> K  :LspHover<CR>
    nnoremap <buffer> gl :LspDiag current<CR>
    nnoremap <buffer> <leader>nd :LspDiag next \| LspDiag current<CR>
    nnoremap <buffer> <leader>pd :LspDiag prev \| LspDiag current<CR>
    inoremap <buffer> <silent> <C-Space> <C-x><C-o>
    inoremap <buffer> <silent> <C-@> <C-x><C-o>
endfunction

augroup UserLspConfig
    autocmd!
    autocmd User LspSetup call LspOptionsSet(s:lspOpts)
    autocmd User LspSetup call LspAddServer(filter(copy(s:lspServers), {_, srv -> executable(srv.path)}))
    autocmd User LspAttached call s:OnLspAttached()
augroup END
