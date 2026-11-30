from pathlib import Path
import subprocess
r=Path('E:/X68_DEV/projects/vim');td=Path('J:/src18/testdir')
(td/'DRIVE.EX').write_text("""let reports=[]
for cmd in ['J:\\src\\xxd.x -v','..\\xxd.x -v','xxd.x -v']
 try
  let out=system(cmd)
  call add(reports,json_encode({'cmd':cmd,'out':out,'exit':v:shell_error}))
 catch
  call add(reports,v:exception)
 endtry
endfor
call writefile(reports,'DRIVE.TXT')
qa!
""")
p=subprocess.run([str(r/'tools/run68.exe'),'-f',str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-S','DRIVE.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
(r/'logs/drive-via-vim.trace').write_bytes(p.stdout)
text=p.stdout.decode('cp932',errors='replace')
lines=text.splitlines()
for i,line in enumerate(lines):
 if 'ドライブ名' in line: print('\n'.join(lines[max(0,i-38):i+3]))
print((td/'DRIVE.TXT').read_text(errors='replace') if(td/'DRIVE.TXT').exists() else 'no result')
