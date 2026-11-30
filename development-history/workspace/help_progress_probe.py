from pathlib import Path
import subprocess
p=Path('E:/X68_DEV/projects/vim');w=p/'tests/work'
s=(w/'help.ex').read_text();lines=s.splitlines();(w/'HPROG.EX').write_text('\n'.join("call writefile(['%d'], 'HPROG.TXT')\n%s"%(i,line) for i,line in enumerate(lines[:33]))+'\nqa!\n')
try:
 r=subprocess.run([str(p/'tools/run68.exe'),str(p/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','HPROG.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=25)
 print(r.returncode)
except subprocess.TimeoutExpired:print('timeout')
print((w/'HPROG.TXT').read_text())
