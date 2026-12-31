if executable('rg') && empty($FZF_DEFAULT_COMMAND)
    let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --glob "!.git"'
endif

if empty($FZF_PREVIEW_COMMAND)
    let $FZF_PREVIEW_COMMAND = 'sh -c ''f="$1"; if [ -d "$f" ]; then ls -la --color=always "$f"; exit 0; fi; size=$(wc -c < "$f" 2>/dev/null || echo 0); if [ "$size" -gt 1048576 ]; then printf "[Preview truncated: %d MB file]\n" "$((size / 1048576))"; head -n 200 "$f" | cut -c 1-300; elif command -v batcat >/dev/null 2>&1; then batcat --style=numbers --color=always --pager=never -- "$f"; else head -n 500 "$f"; fi'' _ {}'
endif

let s:rg_preview = 'sh -c ''f="$1"; l="${2:-1}"; case "$l" in ""|*[!0-9]*) l=1 ;; esac; [ -r "$f" ] || exit 0; size=$(wc -c < "$f" 2>/dev/null || echo 0); if [ "$size" -gt 1048576 ]; then s=$((l > 20 ? l - 20 : 1)); e=$((l + 20)); q=$((e + 1)); printf "[Large file preview: lines %d-%d of %d MB]\n" "$s" "$e" "$((size / 1048576))"; sed -n "${s},${e}p;${q}q" "$f" | nl -v "$s" -w 6 -s " " | cut -c 1-300; elif command -v batcat >/dev/null 2>&1; then batcat --style=numbers --color=always --pager=never --highlight-line="$l" -- "$f"; else sed -n "1,500p" "$f"; fi'' _ {1} {2}'

command! -bang -nargs=* Rg call fzf#vim#grep(
      \ 'rg --column --line-number --no-heading --color=always --smart-case --max-columns=300 --max-columns-preview -- ' . fzf#shellescape(<q-args>),
      \ fzf#vim#with_preview({'placeholder': '', 'options': ['--preview', s:rg_preview]}), <bang>0)

nnoremap <leader>ff :Files<CR>
nnoremap <leader>fh :History<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fg :Rg<Space>
