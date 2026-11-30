from pathlib import Path
import subprocess
r=Path('E:/X68_DEV/projects/vim');td=Path('J:/src18/testdir')
if not td.exists():raise SystemExit('Expected active diagnostic J: drive is absent')
for n,cmd in enumerate(['J:\\src\\xxd.x -v','J:/src/xxd.x -v','..\\xxd.x -v']):
 p=subprocess.run([str(r/'tools/run68.exe'),'-f','J:/src/command.x','/c',cmd],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=15)
 (r/f'logs/command-drive-trace-{n}.log').write_bytes(p.stdout)
 print('command',cmd,'exit',p.returncode)
 print(p.stdout.decode('cp932',errors='replace')[-2600:])
