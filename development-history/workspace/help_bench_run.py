from pathlib import Path
import subprocess,time,json,sys
from concurrent.futures import ThreadPoolExecutor
p=Path('E:/X68_DEV/projects/vim')
d=p/'tests/help-performance'
binary=d/'before.x'
def run(name):
    work=d/name
    t=time.monotonic()
    r=subprocess.run([str(work/'run68.exe'),str(binary),'-N','-u','NONE','-i','NONE','-n','-S','BENCH.EX'],cwd=work,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=180)
    (work/'console.log').write_bytes(r.stdout)
    print(name,'exit',r.returncode,'wall',round(time.monotonic()-t,3),flush=True)
    if (work/'STATE.TXT').exists():print((work/'STATE.TXT').read_text(),flush=True)
with ThreadPoolExecutor(max_workers=3) as pool:list(pool.map(run,['default','no_examples','utf8']))
