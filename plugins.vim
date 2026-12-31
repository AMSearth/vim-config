let s:plugin_dir = expand('~/.vim/plugged')

function! s:ensure(repo, commit) abort
    if a:repo !~# '^[A-Za-z0-9_.-]\+/[A-Za-z0-9_.-]\+$'
        echohl WarningMsg
        echom 'Invalid plugin repository: ' . a:repo
        echohl None
        return
    endif
    if a:commit !~# '^[0-9a-f]\{40\}$'
        echohl WarningMsg
        echom 'Invalid pinned commit for ' . a:repo
        echohl None
        return
    endif

    let l:name = split(a:repo, '/')[-1]
    let l:path = s:plugin_dir . '/' . l:name

    if !isdirectory(l:path)
        if !isdirectory(s:plugin_dir)
            call mkdir(s:plugin_dir, 'p')
        endif
        let l:url = 'https://github.com/' . a:repo . '.git'
        let l:steps = [
              \ ['git', '-C', l:path, 'init', '-q'],
              \ ['git', '-C', l:path, 'remote', 'add', 'origin', l:url],
              \ ['git', '-C', l:path, 'fetch', '-q', '--depth=1', 'origin', a:commit],
              \ ['git', '-C', l:path, 'checkout', '-q', '--detach', 'FETCH_HEAD'],
              \ ]
        call mkdir(l:path, 'p')
        for l:cmd in l:steps
            let l:out = system(l:cmd)
            if v:shell_error != 0
                call delete(l:path, 'rf')
                echohl WarningMsg
                echom 'Failed to install ' . a:repo . ': ' . trim(l:out)
                echohl None
                return
            endif
        endfor
    endif

    execute 'set runtimepath+=' . fnameescape(l:path)
    if isdirectory(l:path . '/after')
        execute 'set runtimepath+=' . fnameescape(l:path . '/after')
    endif
endfunction

call s:ensure('ghifarit53/tokyonight-vim', '4e82e0f0452a6ce8f387828ec71013015515035a')
call s:ensure('junegunn/fzf', 'f344eab223f217f3ab2bad8005c4eedb19a96634')
call s:ensure('junegunn/fzf.vim', 'fe5f1fd45418c1a4d905f44a59357008058cc789')
call s:ensure('yegappan/lsp', '04fa7de0fe50183aea6c9b1f513a1b5c972622b0')
