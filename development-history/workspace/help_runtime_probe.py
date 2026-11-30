from pathlib import Path
import subprocess
p=Path('E:/X68_DEV/projects/vim');w=p/'tests/help-performance/bench-after';s=(w/'BENCH.EX').read_text().replace("{'startup':g:startup", "{'scripts':execute('scriptnames'),'rtp':&rtp,'found':globpath(&rtp,'syntax/help.vim',0,1),'startup':g:startup")
(w/'BRT.EX').write_text(s)
for binary in [p/'tests/help-performance/before.x',p/'vim.x']:
 r=subprocess.run([str(w/'run68.exe'),str(binary),'-N','-u','NONE','-i','NONE','-n','-S','BRT.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=90)
 print(binary.name, (w/'STATE.TXT').read_text(),flush=True)
