import sys,subprocess
from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'));import upstream_tests as u
u.OUT=r/'tests/iteration-pipe-probe';(u.OUT/'logs').mkdir(parents=True,exist_ok=True);u.prepare_helpers();td=u.WORK/'src';u.write_init(td)
(td/'PIPE.EX').write_text('''let a=system('printf "123456" | xxd.x -b1')
call writefile([string(a),string(v:shell_error)],'PIPE.OUT')
qa!
''')
p=subprocess.run([str(u.RUN68_TARGET),'-f',str(u.VIM_TARGET),'-N','-u','portinit.vim','-i','NONE','-n','-es','-S','PIPE.EX'],cwd=td,env=u.guest_environment(td),stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
(u.OUT/'trace.log').write_bytes(p.stdout)
print(p.returncode,(td/'PIPE.OUT').read_text())
