from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir'
(td/'SWAP.EX').write_text("call writefile([string(glob('*.sw?',0,1)),string(swapfilelist())], 'SWAPS.TXT')\nqa!\n")
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-S','SWAP.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=10)
print('exit',p.returncode);print((td/'SWAPS.TXT').read_text())
