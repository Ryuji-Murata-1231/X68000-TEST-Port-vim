set nocompatible
set encoding=cp932 fileformat=dos fileformats=dos,unix showmode noswapfile nomore
nnoremap s <Cmd>write! A:\JPSAVE.TXT<CR>
nnoremap p <Cmd>write! A:\JPEDIT.TXT<CR>
nnoremap r <Cmd>edit! A:\JPEDIT.TXT<CR>
nnoremap q <Cmd>qa!<CR>
autocmd VimLeavePre * call writefile([v:errmsg, &encoding], 'A:\JPSTATE.LOG')
let v:errmsg=''
startinsert
