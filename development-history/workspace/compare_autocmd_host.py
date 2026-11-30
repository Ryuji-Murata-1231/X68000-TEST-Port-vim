from pathlib import Path
import subprocess,os
r=Path('/e/X68_DEV/projects/vim');td=r/'build/host-reference/testdir';td.mkdir(exist_ok=True)
script='''set nomore
setlocal buftype=nowrite
let lastbuf=bufnr('$')
augroup test_autocmd_bufunload
  autocmd!
  exe 'autocmd BufUnload <buffer> ' . (lastbuf + 1) . 'bwipeout!'
augroup END
normal! i1
call assert_fails('edit a.txt', 'E517:')
call writefile([string(lastbuf),v:errmsg]+v:errors+split(execute('messages'),"\\n"), 'host-errors.txt')
qa!
'''
(td/'host-probe.vim').write_text(script)
result=subprocess.run([str(r/'build/host-reference/vim.exe'),'-Nu','NONE','-i','NONE','-n','-es','-S','host-probe.vim'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
print('host exit',result.returncode)
print((td/'host-errors.txt').read_text())
(r/'logs/autocmd-host-reference.log').write_text('host exit '+str(result.returncode)+'\n'+(td/'host-errors.txt').read_text())
