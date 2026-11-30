from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src34';td.mkdir(exist_ok=True)
base=(r/'t/src33/deep.ex').read_text();lines=base.splitlines();lines=[line.replace('let l','var l').replace('let d','var d') for line in lines]
lines.insert(0,'vim9script')
lines=[line for line in lines if not line.startswith('set encoding=')]
(td/'deep9.ex').write_text('\n'.join(lines)+'\n')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','deep9.ex'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=45)
(r/'logs/deep9-standalone.console').write_bytes(p.stdout)
print('exit',p.returncode);print((td/'deep-progress.txt').read_text());print((td/'deep-errors.txt').read_text() if (td/'deep-errors.txt').exists() else 'no errors file')
