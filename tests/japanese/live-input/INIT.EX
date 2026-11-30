set nocompatible
set encoding=cp932 fileencoding=cp932 fileformat=dos fileformats=dos,unix nomore showmode ruler noswapfile
file A:\JPINPUT\OUTPUT.TXT
let g:jp_step=0
function! JPLiveSnap()
  let g:jp_step+=1
  call writefile(map(getline(1,'$'), {_,v -> v . "\r"}), printf('A:\JPINPUT\IS%02d.TXT',g:jp_step))
  call writefile([json_encode({'step':g:jp_step,'cursor':getcurpos(),'lines':line('$'),'modified':&modified,'undo':undotree().seq_cur,'encoding':&encoding,'fileencoding':&fileencoding,'fileformat':&fileformat,'errmsg':v:errmsg})], 'A:\JPINPUT\META.LOG','a')
endfunction
nnoremap v <Cmd>call JPLiveSnap()<CR>
nnoremap w :write
nnoremap r :edit! ++enc=cp932 A:\JPINPUT\OUTPUT.TXT
nnoremap q :qa!
autocmd VimLeavePre * call writefile([v:errmsg,&encoding,&fileencoding,&fileformat], 'A:\JPINPUT\EXIT.LOG')
let v:errmsg=''
call JPLiveSnap()
startinsert
