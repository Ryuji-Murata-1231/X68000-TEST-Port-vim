from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir'
(td/'SYS.EX').write_text('''set nomore
let output=system('echo SYSTEM_OK')
call writefile([json_encode({'output':output,'error':v:shell_error,'redir':&shellredir,'quote':shellescape('space name'),'tmp':tempname()})],'SYS.TXT')
qa!
''')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-V1SYS.LOG','-S','SYS.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=10)
print('exit',p.returncode,p.stdout.decode('cp932',errors='replace')[-1500:]);print((td/'SYS.TXT').read_text() if(td/'SYS.TXT').exists() else 'NO RESULT')
