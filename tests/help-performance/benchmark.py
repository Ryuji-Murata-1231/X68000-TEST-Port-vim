from pathlib import Path
import subprocess,shutil,json,time
p=Path(__file__).resolve().parents[2];out=p/'tests/help-performance'
records=[]
for name in ['before','after']:
 w=out/('bench-'+name);w.mkdir(exist_ok=True)
 shutil.copy2(p/'tools/run68.exe',w/'run68.exe')
 (w/'run68.ini').write_text('[environment]\nVIMRUNTIME=E:/X68_DEV/sources/vim/runtime\nVIM=E:/X68_DEV/sources/vim/runtime\n')
 rt='E:/X68_DEV/sources/vim/runtime' if name=='before' else 'E:/X68_DEV/projects/vim/runtime,E:/X68_DEV/sources/vim/runtime'
 s=(out/'default/BENCH.EX').read_text().replace('let &runtimepath=$VIMRUNTIME',"let &runtimepath='"+rt+"'")
 (w/'BENCH.EX').write_text(s)
 binary=out/'before.x' if name=='before' else p/'vim.x'
 started=time.monotonic()
 r=subprocess.run([str(w/'run68.exe'),str(binary),'-N','-u','NONE','-i','NONE','-n','-S','BENCH.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=90)
 (w/'console.log').write_bytes(r.stdout)
 data=json.loads((w/'STATE.TXT').read_text());records.append(dict(case=name,wall=time.monotonic()-started,exit=r.returncode,state=data));print(records[-1],flush=True)
 (out/'benchmark.json').write_text(json.dumps(records,indent=2)+'\n')
