from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir'
(td/'BK.EX').write_text('''set backup backupdir=. backupskip=
new
call setline(1,['one'])
file Xbackup.txt
write!
call setline(1,['two'])
write!
call writefile(glob('Xbackup*',0,1),'BK.TXT')
qa!
''')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-S','BK.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
print('exit',p.returncode);print((td/'BK.TXT').read_text())
