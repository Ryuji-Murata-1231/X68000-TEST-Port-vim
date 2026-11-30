from pathlib import Path
import sys,subprocess,json,shutil
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u
u.OUT=r/'tests/stderr-probe';(u.OUT/'logs').mkdir(parents=True,exist_ok=True);u.prepare_helpers()
td=u.WORK/'src18/testdir';td.mkdir(parents=True,exist_ok=True);u.write_init(td)
shutil.copy2(r/'vim.x',td.parent/'vim.x')
(td/'ERR.C').write_text('#include <stdio.h>\nint main(void){puts("OUT"); fputs("ERR\\n",stderr);return 0;}\n')
subprocess.run(['m68k-xelf-gcc','-m68000','-O2',str(td/'ERR.C'),'-o',str(u.WORK/'src/err.x')],check=True)
(td/'PROBE.EX').write_text('''let reports=[]
for redir in ['>']
 let &shellredir=redir
 for cmd in ['err','..\\vim.x -u NONE -i NONE -n -V -es -c "echo rand()" -c qa!']
  try
   let output=system(cmd)
   call add(reports,json_encode({'cmd':cmd,'output':output,'error':v:shell_error,'redir':&shellredir}))
  catch
   call add(reports,json_encode({'cmd':cmd,'exception':v:exception,'redir':&shellredir}))
  endtry
 endfor
endfor
call writefile(reports,'RESULT.TXT')
qa!
''')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-V1PROBE.LOG','-S','PROBE.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
print('exit',p.returncode,p.stdout.decode('cp932',errors='replace')[-2000:])
print((td/'RESULT.TXT').read_text(errors='replace') if(td/'RESULT.TXT').exists() else 'NO RESULT')
(u.OUT/'result.jsonl').write_bytes((td/'RESULT.TXT').read_bytes())
