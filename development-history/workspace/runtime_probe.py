from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir'
runtime=subprocess.check_output(['cygpath','-m',str((r/'../../sources/vim/runtime').resolve())],text=True).strip()
(td/'RT.EX').write_text("let $VIMRUNTIME='"+runtime+"'\nset runtimepath=$VIMRUNTIME\nfiletype on\nsyntax on\nedit sample.c\ncall assert_equal('c',&filetype)\nedit sample.rs\ncall assert_equal('rust',&filetype)\ncall writefile(v:errors,'RT.TXT')\nqa!\n")
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-V1RT.LOG','-S','RT.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
print('exit',p.returncode,p.stdout.decode('cp932',errors='replace')[-2000:]);print('assertions',repr((td/'RT.TXT').read_text()) if(td/'RT.TXT').exists() else 'NO RESULT')
