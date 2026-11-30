from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir'
(td/'FS.EX').write_text('''set encoding=utf-8
function Probe()
  let result=mkdir('Xcdaway/other','pR')
  call writefile([json_encode({'mkdir':result,'cwd':getcwd(),'dir':isdirectory('Xcdaway'),'child':isdirectory('Xcdaway/other'),'glob':glob('Xcd*',0,1),'help':&helpfile,'env':$VIMRUNTIME})], 'FS.TXT')
  call writefile([json_encode({'cdpath':&cdpath,'found':finddir('Xcdaway'),'fullglob':glob(getcwd().'/Xcdaway',0,1),'allglob':glob(getcwd().'/*',0,1)})], 'FIND.TXT')
  let save_cwd=getcwd()
  defer chdir(save_cwd)
  cd Xcdaway
  call writefile([getcwd()], '../CD.TXT')
endfunction
call Probe()
qa!
''')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-V1FS.LOG','-S','FS.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
print(p.returncode,p.stdout.decode('cp932',errors='replace')[-1800:]);print((td/'FS.TXT').read_text() if(td/'FS.TXT').exists() else 'NO RESULT');print((td/'FIND.TXT').read_text() if(td/'FIND.TXT').exists() else 'NO FIND')
