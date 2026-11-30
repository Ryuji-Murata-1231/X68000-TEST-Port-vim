from pathlib import Path
import subprocess
r=Path('E:/X68_DEV/projects/vim');td=Path('Q:/src15/testdir')
if not td.exists():td=r/'build/columns';td.mkdir(exist_ok=True)
(td/'COL.EX').write_text('set encoding=utf-8\nset columns=10000\nqa!\n')
args=[str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-S','COL.EX']
p=subprocess.run(args,cwd=td,input=b'reg\ndump a7\nquit\n',stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
(r/'logs/columns-debug.log').write_bytes(p.stdout)
print(p.stdout.decode('cp932',errors='replace')[-4500:])
p=subprocess.run([str(r/'tools/run68.exe'),'-d',str(r/'vim.x'),'--version'],cwd=td,input=b'reg\nquit\n',stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
(r/'logs/load-base.log').write_bytes(p.stdout)
print(p.stdout.decode('cp932',errors='replace')[:1800])
