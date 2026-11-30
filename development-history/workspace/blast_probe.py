from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir'
(td/'BLAST.EX').write_text('''source util/check.vim
source util/shared.vim
let after =<< trim END
  au BufNew,BufAdd,BufWinEnter,BufEnter,BufLeave,BufWinLeave,BufUnload,VimEnter foo* blast
  edit foo1
  au BufNew,BufAdd,BufWinEnter,BufEnter,BufLeave,BufWinLeave,BufUnload,VimEnter foo* ball
  edit foo2
  call writefile(['OK'],'BLAST.OK')
  qall
END
call RunVim([],after,'--clean')
qa!
''')
(td/'TRACE.LOG').unlink(missing_ok=True)
try:
 p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-S','BLAST.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=300)
 print('exit',p.returncode,p.stdout.decode('cp932',errors='replace')[-1000:])
except subprocess.TimeoutExpired:print('TIMEOUT')
if (td/'TRACE.LOG').exists(): print((td/'TRACE.LOG').read_text(errors='replace')[-3000:])
