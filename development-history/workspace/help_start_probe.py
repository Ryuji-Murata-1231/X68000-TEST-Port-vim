from pathlib import Path
import subprocess
p=Path('E:/X68_DEV/projects/vim');w=p/'tests/work'
s=(w/'HGR.EX').read_text().replace("'lines':getline(1,'$')",r"'literal':matchstr('example >vim','>\%(\%(^\| \)>\)\@2<=[a-z0-9]*$'),'lines':getline(1,'$')")
(w/'HGR.EX').write_text(s)
r=subprocess.run([str(p/'tools/run68.exe'),str(p/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','HGR.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
print((w/'GROUPS.TXT').read_text())
