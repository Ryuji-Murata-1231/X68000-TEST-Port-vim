set nocompatible
set encoding=cp932 fileencoding=cp932 fileformat=dos fileformats=dos,unix nomore showmode ruler noswapfile
file A:\JPUNDO\OUTPUT.TXT
let g:jp_step=0
function! JPRedoSnap()
  let g:jp_step+=1
  call writefile(map(getline(1,'$'), {_,v -> v . "\r"}), printf('A:\JPUNDO\IS%02d.TXT',g:jp_step))
  call writefile([json_encode({'step':g:jp_step,'cursor':getcurpos(),'lines':line('$'),'modified':&modified,'undo':undotree().seq_cur,'encoding':&encoding,'fileencoding':&fileencoding,'fileformat':&fileformat,'errmsg':v:errmsg})], 'A:\JPUNDO\META.LOG','a')
endfunction
nnoremap v <Cmd>call JPRedoSnap()<CR>
nnoremap f /ì˙ñ{åÍ
nnoremap s :%s/ì˙ñ{åÍ/çëåÍ/g
nnoremap w :write
nnoremap r :edit! ++enc=cp932 A:\JPUNDO\OUTPUT.TXT
nnoremap q :qa!
autocmd VimLeavePre * call writefile([v:errmsg,&encoding,&fileencoding,&fileformat], 'A:\JPUNDO\EXIT.LOG')
let v:errmsg=''
call JPRedoSnap()
startinsert
