from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=Path('/j/src27/testdir')
(td/'diagft.ex').write_text('''set encoding=utf-8
let $HOME=getcwd() .. '/XfakeHOME'
call mkdir($HOME, 'p')
let before=[$HOME,expand('~'),expand('~/.xinitrc')]
filetype on
let cmds=execute('autocmd filetypedetect BufNewFile')
autocmd BufNewFile * call writefile([expand('<amatch>'), string(match(expand('<amatch>'), glob2regpat(expand('~') .. '/.x{init,server}rc')))], 'diagmatch.txt')
edit ~/.xinitrc
call writefile(before + [expand('%:p'), &filetype, &isfname], 'diagft.txt')
call writefile(split(cmds,"\\n"), 'diagftau.txt')
qa!
''')
p=subprocess.run([str(r/'tests/upstream-suite/engine/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-S','diagft.ex'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=90)
print('exit',p.returncode);(r/'logs/diagft.console').write_bytes(p.stdout)
for n in ['diagft.txt','diagftau.txt','diagmatch.txt']:(r/'logs'/n).write_bytes((td/n).read_bytes())
