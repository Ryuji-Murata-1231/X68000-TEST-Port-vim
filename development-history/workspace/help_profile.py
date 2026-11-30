from pathlib import Path
import shutil,subprocess,time
p=Path('E:/X68_DEV/projects/vim');d=p/'tests/help-performance';w=d/'profile'
w.mkdir(exist_ok=True)
shutil.copy2(p/'tools/run68.exe',w/'run68.exe')
(w/'run68.ini').write_text('[environment]\nVIMRUNTIME=E:/X68_DEV/sources/vim/runtime\nVIM=E:/X68_DEV/sources/vim/runtime\n')
s=(d/'default/BENCH.EX').read_text()
s=s.replace('let g:start=reltime()', 'profile start LOAD.LOG\nprofile file *\nlet g:start=reltime()',1)
s=s.replace('\nhelp\n','\nsyntime on\nhelp\n',1)
s=s.replace('call writefile([json_encode', 'redir > SYN.LOG\nsilent syntime report\nredir END\ncall writefile([json_encode',1)
(w/'BENCH.EX').write_text(s)
t=time.monotonic()
r=subprocess.run([str(w/'run68.exe'),str(d/'profile.x'),'-N','-u','NONE','-i','NONE','-n','-S','BENCH.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=180)
(w/'console.log').write_bytes(r.stdout)
print('profile exit',r.returncode,'wall',time.monotonic()-t)
print((w/'STATE.TXT').read_text())
print((w/'SYN.LOG').read_text()[:5500])
print((w/'LOAD.LOG').read_text()[:5500])
