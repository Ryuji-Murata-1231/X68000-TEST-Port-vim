from pathlib import Path
import subprocess,json
r=Path('E:/X68_DEV/projects/vim');td=r/'build/oomprobe';td.mkdir(exist_ok=True)
(td/'OOM.EX').write_text('''set nomore encoding=utf8
let errors=[]
try
 set columns=10000
catch
 call add(errors,v:exception)
endtry
set columns=96
call setline(1,'editor recovered')
call writefile([json_encode({'errors':errors,'lines':getline(1,'$'),'columns':&columns})],'RESULT.TXT')
qa!
''')
command=[str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','--not-a-term','-S','OOM.EX']
try:
 p=subprocess.run(command,cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
 (r/'logs/screen-oom-probe.log').write_bytes(p.stdout)
 print('exit',p.returncode,'result',(td/'RESULT.TXT').read_text() if(td/'RESULT.TXT').exists() else 'missing')
 print(p.stdout.decode('cp932',errors='replace')[-1200:])
except subprocess.TimeoutExpired as e:
 (r/'logs/screen-oom-probe.log').write_bytes(e.stdout or b'');print('timeout')
