from pathlib import Path
import shutil,subprocess,os
r=Path('/e/X68_DEV/projects/vim');src=r/'../../sources/vim/src';out=r/'build/host-reference'
out.mkdir(exist_ok=True)
for p in src.iterdir():
 if p.is_file():shutil.copy2(p,out/p.name)
for name in ['proto','xdiff','auto','xxd']:
 shutil.copytree(src/name,out/name,dirs_exist_ok=True)
env=dict(os.environ,PATH='/mingw64/bin:/usr/bin:'+os.environ['PATH'])
cmd=['make','-j4','-f','Make_ming.mak','GUI=no','FEATURES=NORMAL','TERMINAL=no','CHANNEL=no','NETBEANS=no','CSCOPE=no','vim.exe']
with (r/'logs/build-host-reference.log').open('wb') as log:p=subprocess.run(cmd,cwd=out,env=env,stdout=log,stderr=subprocess.STDOUT)
raise SystemExit(p.returncode)
