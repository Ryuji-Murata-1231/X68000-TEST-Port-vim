from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src33';td.mkdir(exist_ok=True)
src=(r/'../../sources/vim/src/testdir/test_listdict.vim').read_text()
a=src.index('func Test_deep_nested_listdict_compare()');b=src.index('\nendfunc',a)
part=src[a:b];chunks=[]
for block in part.split('let lines =<< trim END')[1:]:
 block=block.split('\n  END',1)[0]
 lines=[line[4:] if line.startswith('    ') else line for line in block.strip('\n').splitlines()]
 lines=[line.replace('VAR ','let ').replace('#"','"') for line in lines]
 chunks+=lines
cmds=['set encoding=utf-8 nomore','call writefile(["start"], "deep-progress.txt")']
for i,line in enumerate(chunks):
 cmds.append(line)
 if line.lstrip().startswith(('let l','let d','call assert')):cmds.append(f'call writefile(["line {i+1}"] + v:errors, "deep-progress.txt", "a")')
cmds+=['call writefile(v:errors,"deep-errors.txt")','qa!']
(td/'deep.ex').write_text('\n'.join(cmds)+'\n')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','deep.ex'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=60)
(r/'logs/deep-standalone.console').write_bytes(p.stdout)
print('exit',p.returncode);print((td/'deep-progress.txt').read_text());print((td/'deep-errors.txt').read_text() if (td/'deep-errors.txt').exists() else 'no final errors file')
