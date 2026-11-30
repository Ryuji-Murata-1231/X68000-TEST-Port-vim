from pathlib import Path
import subprocess
p=Path('E:/X68_DEV/projects/vim')
for t in [p/'tests/check.py',p/'tests/work/help.ex']:
 s=t.read_text().replace("call setline(1,['example >vim']", "new\nsetlocal filetype=help syntax=help\ncall setline(1,['example >vim']")
 t.write_bytes(s.encode('utf-8' if t.suffix=='.py' else 'cp932'))
w=p/'tests/work';(w/'errors.txt').unlink(missing_ok=True)
r=subprocess.run([str(p/'tools/run68.exe'),str(p/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','help.ex'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
print('exit',r.returncode);print((w/'errors.txt').read_text() if (w/'errors.txt').exists() else 'no assertion errors')
