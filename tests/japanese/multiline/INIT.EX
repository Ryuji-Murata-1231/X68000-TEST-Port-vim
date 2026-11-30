set nocompatible
set encoding=cp932 fileformats=dos,unix nomore showmode ruler
edit ++enc=cp932 A:\JPMULTI\INPUT.TXT
set fileformat=dos noswapfile
normal! gg0
let g:jp_step=0
function! JPMultiSnap()
  let g:jp_step+=1
  let f=printf('A:\JPMULTI\MS%02d.TXT', g:jp_step)
  call writefile(map(getline(1,'$'), {_,v -> v . "\r"}), f)
  let m={'step':g:jp_step,'cursor':getcurpos(),'virtcol':virtcol('.'),'lines':line('$'),'modified':&modified,'encoding':&encoding,'fileencoding':&fileencoding,'fileformat':&fileformat,'undo':undotree().seq_cur,'errmsg':v:errmsg}
  call writefile([json_encode(m)], 'A:\JPMULTI\META.LOG', 'a')
endfunction
nnoremap v <Cmd>call JPMultiSnap()<CR>
nnoremap f /ì˙ñ{åÍ
nnoremap s :%s/ì˙ñ{åÍ/çëåÍ/g
nnoremap w :write! A:\JPMULTI\OUTPUT.TXT
nnoremap r :edit! A:\JPMULTI\OUTPUT.TXT
nnoremap q :qa!
autocmd VimLeavePre * call writefile([v:errmsg, &encoding, &fileencoding, &fileformat], 'A:\JPMULTI\EXIT.LOG')
let v:errmsg=''
