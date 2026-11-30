set nocompatible
set encoding=cp932 fileformat=dos showmode noswapfile nomore
nnoremap s :write! A:\JPSAVE.TXT<CR>
nnoremap p :write! A:\JPEDIT.TXT<CR>
nnoremap r :edit! A:\JPEDIT.TXT<CR>
nnoremap q :qa!<CR>
autocmd VimLeavePre * call writefile([v:errmsg, &encoding], 'A:\JPSTATE.LOG')
startinsert
