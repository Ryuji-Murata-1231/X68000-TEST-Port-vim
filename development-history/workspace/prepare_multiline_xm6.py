from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');s=Path('E:/X68_DEV/shared/JPMULTI');o=r/'tests/japanese/multiline'
s.mkdir(exist_ok=True);o.mkdir(exist_ok=True)
text='日本語の編集テスト。\r\n二行目も日本語です。\r\nかなカナABCと漢字。\r\n最後の行です。\r\n'
assert not (s/'INPUT.TXT').exists(), 'Existing fixture: inspect before replacing'
(s/'INPUT.TXT').write_bytes(text.encode('cp932'))
script=r'''set nocompatible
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
nnoremap f /日本語
nnoremap s :%s/日本語/国語/g
nnoremap w :write! A:\JPMULTI\OUTPUT.TXT
nnoremap r :edit! A:\JPMULTI\OUTPUT.TXT
nnoremap q :qa!
autocmd VimLeavePre * call writefile([v:errmsg, &encoding, &fileencoding, &fileformat], 'A:\JPMULTI\EXIT.LOG')
let v:errmsg=''
'''
(s/'INIT.EX').write_bytes(script.replace('\n','\r\n').encode('cp932'))
Path('E:/X68_DEV/shared/M.BAT').write_bytes(b'VIM.X -u NONE -i NONE -n -S A:\\JPMULTI\\INIT.EX\r\n')
(o/'INPUT.TXT').write_bytes((s/'INPUT.TXT').read_bytes());(o/'INIT.EX').write_bytes((s/'INIT.EX').read_bytes())
print('Prepared four-line CP932/CRLF fixture:',len((s/'INPUT.TXT').read_bytes()),'bytes')
