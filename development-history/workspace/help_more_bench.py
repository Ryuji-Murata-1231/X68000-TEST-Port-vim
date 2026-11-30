from pathlib import Path
import subprocess,shutil
p=Path('E:/X68_DEV/projects/vim');d=p/'tests/help-performance'
w=d/'profile-optimized';w.mkdir(exist_ok=True)
shutil.copy2(p/'tools/run68.exe',w/'run68.exe')
shutil.copy2(d/'profile/run68.ini',w/'run68.ini')
s=(d/'profile/BENCH.EX').read_text().replace('let &runtimepath=$VIMRUNTIME', "let &runtimepath='E:/X68_DEV/projects/vim/runtime,'.$VIMRUNTIME")
s=s.replace('redir > SYN.LOG','redir! > SYN.LOG')
(w/'BENCH.EX').write_text(s)
r=subprocess.run([str(w/'run68.exe'),str(d/'profile.x'),'-N','-u','NONE','-i','NONE','-n','-S','BENCH.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=90)
(w/'console.log').write_bytes(r.stdout)
print((w/'STATE.TXT').read_text());print((w/'SYN.LOG').read_text()[:2700])

