from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src33'
with (r/'logs/deep-errors-trace.console').open('wb') as log:
 p=subprocess.Popen([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','deep-helper.ex'],cwd=td,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT)
 print('PID',p.pid,flush=True)
 try:code=p.wait(timeout=40)
 except subprocess.TimeoutExpired:p.kill();p.wait();code='timeout'
 print('exit',code,flush=True)
