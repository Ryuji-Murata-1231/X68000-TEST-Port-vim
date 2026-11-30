from pathlib import Path
import json
import subprocess

root=Path('/e/X68_DEV/projects/vim')
out=root/'tests/upstream-suite'
td=root/'t'
script='''call writefile([json_encode({'unix':has('unix'),'reltime':has('reltime'),'reltimefloat_function':exists('*reltimefloat'),'timers':has('timers'),'job':has('job'),'channel':has('channel'),'terminal':has('terminal'),'gui':has('gui'),'xxd_executable':executable('src/xxd.x')})], 'CAPS.TXT')
qa!
'''
(td/'CAPS.EX').write_text(script)
run=[str(root/'tools/run68.exe'),str(root/'vim.x')]
proc=subprocess.run(run+['-N','-u','NONE','-i','NONE','-n','-es','-S','CAPS.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
assert proc.returncode==0,(proc.returncode,proc.stdout)
caps=json.loads((td/'CAPS.TXT').read_text())
(out/'capabilities.json').write_text(json.dumps(caps,indent=2)+'\n')
version=subprocess.run(run+['--version'],cwd=td,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20,check=True)
(out/'version.txt').write_bytes(version.stdout)
print(json.dumps(caps,indent=2))
