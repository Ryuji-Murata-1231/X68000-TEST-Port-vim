from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=Path('/w/src12/testdir');td.mkdir(parents=True,exist_ok=True)
init=Path('/w/src0/testdir/portinit.vim').read_text().replace('/src0/','/src12/').replace('\\src0\\','\\src12\\')
(td/'portinit.vim').write_text(init)
(td/'PROBE.EX').write_text('''set nomore
let $path=$PATH
call writefile(['line1'], 'A.TXT')
call writefile(['line2'], 'B.TXT')
let reports=[]
for cmd in ['set','path','diff -a --binary A.TXT B.TXT','diff.x -a A.TXT B.TXT','W:\\src\\diff.x -a A.TXT B.TXT']
 let output=system(cmd)
 call add(reports,json_encode({'cmd':cmd,'output':output,'error':v:shell_error,'path':$PATH,'exe':exepath('diff'),'shell':&shell}))
endfor
call writefile(reports,'RESULT.TXT')
set diffopt-=internal
new A.TXT
vsplit B.TXT
diffthis
wincmd w
diffthis
call writefile([execute('messages')],'MSGS.TXT')
qa!
''')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-V1PROBE.LOG','-S','PROBE.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
print('exit',p.returncode,p.stdout.decode('cp932',errors='replace')[-1000:])
for name in ['RESULT.TXT','MSGS.TXT']:print(name,(td/name).read_text(errors='replace') if (td/name).exists() else 'absent')
