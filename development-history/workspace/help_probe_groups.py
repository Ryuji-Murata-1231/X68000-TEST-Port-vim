from pathlib import Path
import subprocess
p=Path('E:/X68_DEV/projects/vim');w=p/'tests/work'
s=(w/'help.ex').read_text()
s=s.replace('call assert_equal(\'x68HelpStatement\'', "call assert_equal('x68HelpStatement'")
idx=s.index('if len(v:errors)')
s=s[:idx]+"call writefile([json_encode({'lines':getline(1,'$'),'stacks':map(range(1,6),{_,n->map(synstack(n,3),{_,id->synIDattr(id,'name')})}),'syntax':execute('syntax list helpExample'),'code':execute('syntax list @x68HelpCode')})], 'GROUPS.TXT')\nqa!\n"
(w/'HGR.EX').write_text(s)
r=subprocess.run([str(p/'tools/run68.exe'),str(p/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','HGR.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
print(r.returncode);print((w/'GROUPS.TXT').read_text())
