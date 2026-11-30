from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir'
(td/'TIME.EX').write_text('''set nomore
let g:count=0
function Tick(id)
  let g:count+=1
  call writefile([string(g:count)],'TICK.TXT','a')
  call feedkeys('x','t')
endfunction
call timer_start(100,'Tick')
let g:char=getchar()
call writefile([string(g:char)],'CHAR.TXT')
qa!
''')
for f in ['TICK.TXT','CHAR.TXT']:(td/f).unlink(missing_ok=True)
try:
 p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','--not-a-term','-S','TIME.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=5)
 print('exit',p.returncode,p.stdout.decode('cp932',errors='replace')[-1000:])
except subprocess.TimeoutExpired: print('TIMEOUT')
for f in ['TICK.TXT','CHAR.TXT']:print(f,(td/f).read_text() if(td/f).exists() else 'MISSING')
