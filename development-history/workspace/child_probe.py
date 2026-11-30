from pathlib import Path
import subprocess,importlib.util,shutil
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src4/testdir';td.mkdir(parents=True,exist_ok=True)
for name in ['vim.x','command.x']:
    shutil.copy2(r/'t/src'/name,td.parent/name)
shutil.copytree(r/'../../sources/vim/src/testdir/util',td/'util',dirs_exist_ok=True)
spec=importlib.util.spec_from_file_location('up',r/'tests/upstream_tests.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
m.write_init(td)
for name in ['CMD.TXT','RESULT.TXT','CHILD.OK','PARENT.LOG','SHELL.LOG']:
    (td/name).unlink(missing_ok=True)
(td/'PROBE.EX').write_text(r'''source util/check.vim
source util/shared.vim
let after =<< trim END
  call feedkeys(":call writefile(['childOK'], 'CHILD.OK')\<CR>", 't')
  call feedkeys(":qa!\<CR>", 't')
END
call writefile([GetVimCommand()], 'CMD.TXT')
call RunVim(["call writefile([$VIMRUNTIME,$VIM,&runtimepath], 'CLEANENV.TXT')"],after,'--clean')
call writefile([string(v:shell_error),string(filereadable('CHILD.OK'))], 'RESULT.TXT')
qa!
''')
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-n','-es','-V1PARENT.LOG','-S','PROBE.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
(r/'logs/child-probe.log').write_bytes(p.stdout)
print('exit',p.returncode,p.stdout.decode('cp932',errors='replace')[-3000:])
for name in ['CMD.TXT','RESULT.TXT','CHILD.OK','CLEANENV.TXT','PARENT.LOG','SHELL.LOG']:
    print(name,(td/name).read_text() if(td/name).exists() else 'MISSING')
