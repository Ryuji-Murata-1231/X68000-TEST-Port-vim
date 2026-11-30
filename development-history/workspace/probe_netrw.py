import sys,subprocess,json
from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'));import upstream_tests as u
u.OUT=r/'tests/iteration-netrw-probe';(u.OUT/'logs').mkdir(parents=True,exist_ok=True)
u.prepare_helpers();td=u.WORK/'src';u.write_init(td)
script='''let d={'home':$HOME,'home_exists':isdirectory($HOME),'expanded':expand('~'),'runtime':$VIMRUNTIME,'rtp':&rtp,'pp':&pp,'absolute':isabsolutepath($HOME),'full':fnamemodify($HOME,':p')}
call mkdir($HOME,'p')
packadd netrw
let d.afterpack={'loaded':exists('g:loaded_netrw'),'plugin':exists('g:loaded_netrwPlugin'),'cmd':exists(':Explore')}
Explore ~
let d.after={'file':expand('%'),'lines':getline(1,8),'error':v:errmsg,'loaded':get(g:,'loaded_netrw','MISSING'),'msgs':execute('messages'),'curdir':get(b:,'netrw_curdir','MISSING'),'home':get(g:,'netrw_home','MISSING')}
call writefile([json_encode(d)],'NPROBE.TXT')
qa!
'''
(td/'NPROBE.EX').write_text(script)
p=subprocess.run([str(u.RUN68_TARGET),str(u.VIM_TARGET),'-N','-u','portinit.vim','-i','NONE','-n','-es','-V15','-S','NPROBE.EX'],cwd=td,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=40)
(u.OUT/'probe.console').write_bytes(p.stdout)
print(p.returncode,(td/'NPROBE.TXT').read_text() if (td/'NPROBE.TXT').exists() else p.stdout[-3000:])
