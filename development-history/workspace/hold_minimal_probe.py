from pathlib import Path
import subprocess
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p11'
with (td/'HOLD.LOG').open('wb') as log:
 p=subprocess.Popen([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','MIN.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT)
 (td/'PID.TXT').write_text(str(p.pid));print(p.pid,flush=True)
 try:p.wait(timeout=60)
 except subprocess.TimeoutExpired:p.kill();p.wait()
